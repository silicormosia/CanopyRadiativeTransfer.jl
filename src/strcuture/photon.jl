
mutable struct Photon{FT<:AbstractFloat}
    "Direction of the photon (unit vector)"
    xyz::Vector{FT}
    "Wavelength bin index of the photon"
    iwl::Int
    "Depth within the canopy (index; 0 for above canopy, 1 for first layer, etc.)"
    i::Int
end
