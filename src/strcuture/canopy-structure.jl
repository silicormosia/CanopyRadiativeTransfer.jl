"""

    multable struct CanopyStructure{FT<:AbstractFloat}

A structure to store the properties of a canopy, including
- number of leaf layers
- leaf azimuth / inclination angle vectors
- vector of leaf layers
- soil layer at the bottom of the canopy

"""
mutable struct CanopyStructure{FT<:AbstractFloat}
    "Number of leaf layers in the canopy"
    n::Int

    "Leaf azimuth angles"
    laas::Vector{FT}
    "Leaf inclination angles"
    lias::Vector{FT}

    "Vector of leaf layers in the canopy"
    leaves::Vector{LeafLayer{FT}}
    "Soil layer at the bottom of the canopy"
    soil::TopSoil{FT}
end;
