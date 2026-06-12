"""

    hit

"""
function photon_fate(photon::Photon{FT}, canopy::CanopyStructure{FT}) where FT<:AbstractFloat
    # determine which leaf layer
    inext = (photon.xyz[3] < 0) + photon.i;
    @info "The next plane index is $inext";

    #
    # if above canopy, photon escaped
    #
    if inext <= 0
        @info "The photon escaped from the canopy.";

        return nothing
    end;

    #
    # if the photon hits the soil layer, return true
    #
    if inext > canopy.n
        @info "The photon reached the top soil.";
        reflected_by_soil = yes_or_no(canopy.soil.ρ_sw[photon.iwl]);
        if !reflected_by_soil
            @info "The photon was absorbed by the soil.";

            return nothing
        else
            @info "The photon was reflected by the soil.";
            soil_reflection!(photon, canopy);

            return nothing
        end;
    end;

    # the case if the photon reaches a leaf layer
    @info "The photon reached the $(inext)th leaf layer.";
    llayer = canopy.leaves[inext];

    # adjust the x,y,z based on z, compute the photon azi and zen angles from its direction vector
    (x,y,z) = photon.xyz[3] < 0 ? (-photon.xyz[1], -photon.xyz[2], -photon.xyz[3]) : photon.xyz;
    lxy = sqrt(x^2 + y^2);
    lxyz = sqrt(lxy^2 + z^2);
    α_zen = asind(lxy / lxyz);
    α_azi = -atand(y, x) + 180;
    @info "The photon angles are α_azi = $α_azi, α_zen = $α_zen";

    # compute the projection area ratio of the leaf layer
    proj_areas = projection_area_ratio.(canopy.laas, canopy.lias, α_azi, α_zen);
    eff_lai = sum(proj_areas .* llayer.lad) * llayer.lai * llayer.ci;
    p_reach_leaf = 1 - exwp(-eff_lai);
    reach_leaf = yes_or_no(p_reach_leaf);

    #
    # if passing through the leaf layer
    #
    if !reach_leaf
        @info "The photon passed through the $(inext)th leaf layer.";
        photon.i += 1;

        return nothing
    end;

    #
    # if being absorbed by the leaf
    #
    fate_rho_tau_abs = choose_among_three(llayer.ρ_sw[photon.iwl], llayer.τ_sw[photon.iwl]);
    if fate_rho_tau_abs == 0
        @info "The photon was absorbed by the leaf.";

        return nothing
    end;

    #
    # if being reflected by the leaf
    #
    if fate_rho_tau_abs == 1
        @info "The photon was reflected by the leaf.";
        leaf_reflection!(photon, canopy);

        return nothing
    end;

    #
    # if being transmitted by the leaf
    #
    if fate_rho_tau_abs == 2
        @info "The photon was transmitted by the leaf.";
        # TODO

        return nothing
    end;

    return nothing
end;
