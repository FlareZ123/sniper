import R32Agent49
namespace R32Agent49
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem final_certificate0 : (match finalData.head? with | some (n,w3,w7,wK) => finalTestOne n w3 w7 wK | none => false) = true := by decide +kernel

#print axioms final_certificate0
end R32Agent49
