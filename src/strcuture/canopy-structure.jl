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
    "Solar zenith angles corresponding to leaf inclination angles"
    szas::Vector{FT}

    "Vector of leaf layers in the canopy"
    leaves::Vector{LeafLayer{FT}}
    "Soil layer at the bottom of the canopy"
    soil::TopSoil{FT}
end;


CanopyStructure{FT}(
            n::Int,
            lai::Number = 3.0,
            ci::Number = 1.0;
            laas::Vector = collect(5:10:360),
            lias::Vector = collect(5:10:90),
) where {FT<:AbstractFloat} = (
    nleaves = length(laas) * length(lias);
    laass = repeat(laas, inner=length(lias));
    liass = repeat(lias, outer=length(laas));
    szass = 90 .- liass;
    soil = lambertian_soil(FT[0.25], FT.(szass));
    leaves = [LeafLayer{FT}(lai/n, ci, fill(1/nleaves, nleaves), [0.3], [0.2], deepcopy(soil.p)) for _ in 1:n];

    return CanopyStructure{FT}(n, laass, liass, szass, leaves, soil);
);
