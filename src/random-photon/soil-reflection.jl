
function soil_reflection!(photon::Photon{FT}, canopy::CanopyStructure{FT}) where {FT<:AbstractFloat}
    soil = canopy.soil;

    # assume the soil surface is lambertian, and the reflected photon has a random direction
    idirect = choose_among(soil.p);
    aa = canopy.laas[idirect];
    za = canopy.szas[idirect];
    z = cosd(za);
    x = sind(za) * -cosd(aa);
    y = sind(za) *  sind(aa);

    # update the photon direction and layer index
    photon.xyz .= (x,y,z);
    photon.i += 1;

    return nothing
end;
