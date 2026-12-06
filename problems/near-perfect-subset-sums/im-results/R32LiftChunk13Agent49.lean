import R32LiftAgent49
namespace R32Agent49
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem lift_rejection_chunk13 : ((liftRejects.drop 130).take 10).all (fun (b,w) => liftRejectTest b w)=true := by decide +kernel
#print axioms lift_rejection_chunk13
end R32Agent49
