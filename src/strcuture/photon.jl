
mutable struct Photon{FT<:AbstractFloat}
    "Direction of the photon (unit vector)"
    xyz::Tuple{FT, FT, FT}
    "Wavelength bin index of the photon"
    iwl::Int
    "Wavelength of the photon (in nm)"
    λ::FT
end
