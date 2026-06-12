
function leaf_reflection!(photon::Photon{FT}, canopy::CanopyStructure{FT}) where {FT<:AbstractFloat}
    inext = (photon.xyz[3] < 0) + photon.i;
    llyaer = canopy.leaves[inext];

    # choose which leaf being hitted

    # assume the leaf surface is lambertian, and the reflected photon has a random direction
    idirect = choose_among(llyaer.p);
    aa = canopy.laas[idirect];
    za = canopy.szas[idirect];
    z = cosd(za);
    x = sind(za) * -cosd(aa);
    y = sind(za) *  sind(aa);

    # now add the leaf angles to it

    return nothing
end;
