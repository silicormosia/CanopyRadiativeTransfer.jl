import CanopyRadiativeTransfer as CRT

# create a canopy structure
canopy = CRT.CanopyStructure{Float64}(10,3,1);
photon_1 = CRT.Photon{Float64}([-1,-1,-1], 1, 10);

CRT.photon_fate(photon_1, canopy);
