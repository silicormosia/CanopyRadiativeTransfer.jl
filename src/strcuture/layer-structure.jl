"""

    mutable struct LeafLayer{FT<:AbstractFloat}

A structure to store the properties of a canopy layer, including
- leaf area index / clumping index
- leaf angle distribution (sum to 1)
- leaf shortwave reflectance / transmittance
- etc

"""
mutable struct LeafLayer{FT<:AbstractFloat}
    "Leaf area index within the canopy layer"
    lai::FT
    "Clumping index of the canopy layer"
    ci::FT

    "Leaf angle distribution within the canopy layer (sum to 1)"
    lad::Vector{FT}

    "Leaf shortwave reflectance"
    ρ_sw::Vector{FT}
    "Leaf shortwave transmittance"
    τ_sw::Vector{FT}
end;


"""

    mutable struct TopSoil{FT<:AbstractFloat}

A structure to store the properties of a soil layer, including
- soil reflectance

"""
mutable struct TopSoil{FT<:AbstractFloat}
    "Soil shortwave reflectance"
    ρ_sw::Vector{FT}
end
