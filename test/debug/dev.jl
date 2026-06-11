import CanopyRadiativeTransfer as CRT

# create a canopy structure
canopy = CRT.CanopyStructure{Float64}(3);
photon = CRT.Photon{Float64}((-1,-1,-1), 1, 300);
