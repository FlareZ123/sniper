import R32OrdinaryRowsAgent49
namespace R32Agent49
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem ord_row_certificate : ordRowTest = true := by decide +kernel
#print axioms ord_row_certificate
end R32Agent49
