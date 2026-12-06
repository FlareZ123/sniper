import R32OrdinaryPackingAgent49
namespace R32Agent49
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem ord_mask_certificate : ordMaskAll = true := by decide +kernel
#print axioms ord_mask_certificate
end R32Agent49
