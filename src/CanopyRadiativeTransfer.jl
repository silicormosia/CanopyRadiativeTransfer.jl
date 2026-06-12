module CanopyRadiativeTransfer

using Revise

using PkgUtility.MathTools: projection_area_ratio


include("strcuture/photon.jl");
include("strcuture/layer-structure.jl");
include("strcuture/soil-structure.jl");
include("strcuture/canopy-structure.jl");

include("general/random.jl");

include("random-photon/leaf-reflection.jl");
include("random-photon/soil-reflection.jl");
include("random-photon/photon-fate.jl");


end # module
