"""

    mutable struct TopSoil{FT<:AbstractFloat}

A structure to store the properties of a soil layer, including
- soil reflectance

"""
mutable struct TopSoil{FT<:AbstractFloat}
    "Soil shortwave reflectance"
    ρ_sw::Vector{FT}

    "Probability of reflected photons to each direction (sum to 1)"
    p::Vector{FT}
end;


lambertian_soil(ρ_sw::Vector{FT}, zas::Vector{FT}) where {FT<:AbstractFloat} = (
    ps = sind.(zas) .* cosd.(zas);
    sum_ps = sum(ps);
    p = ps ./ sum_ps;

    return TopSoil{FT}(ρ_sw, p)
);
