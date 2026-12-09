import R32LiftChunk00Agent49
import R32LiftChunk01Agent49
import R32LiftChunk02Agent49
import R32LiftChunk03Agent49
import R32LiftChunk04Agent49
import R32LiftChunk05Agent49
import R32LiftChunk06Agent49
import R32LiftChunk07Agent49
import R32LiftChunk08Agent49
import R32LiftChunk09Agent49
import R32LiftChunk10Agent49
import R32LiftChunk11Agent49
import R32LiftChunk12Agent49
import R32LiftChunk13Agent49
namespace R32Agent49
set_option maxHeartbeats 1000000
theorem lift_reject_chunks : liftRejects = ((liftRejects.drop 0).take 10) ++ ((liftRejects.drop 10).take 10) ++ ((liftRejects.drop 20).take 10) ++ ((liftRejects.drop 30).take 10) ++ ((liftRejects.drop 40).take 10) ++ ((liftRejects.drop 50).take 10) ++ ((liftRejects.drop 60).take 10) ++ ((liftRejects.drop 70).take 10) ++ ((liftRejects.drop 80).take 10) ++ ((liftRejects.drop 90).take 10) ++ ((liftRejects.drop 100).take 10) ++ ((liftRejects.drop 110).take 10) ++ ((liftRejects.drop 120).take 10) ++ ((liftRejects.drop 130).take 10) := by decide +kernel
theorem lift_rejection_certificate : rejectionTest=true := by
  unfold rejectionTest
  rw [lift_reject_chunks]
  simp only [List.all_append,lift_rejection_chunk00,lift_rejection_chunk01,lift_rejection_chunk02,lift_rejection_chunk03,lift_rejection_chunk04,lift_rejection_chunk05,lift_rejection_chunk06,lift_rejection_chunk07,lift_rejection_chunk08,lift_rejection_chunk09,lift_rejection_chunk10,lift_rejection_chunk11,lift_rejection_chunk12,lift_rejection_chunk13,Bool.and_self]
theorem final_lift_classification (b : List Int) (S : Nat → Int) (hb : b∈signedCensus)
    (hlow : ∀ i<42,S i%7=low (sign42 b) 7 i%7)
    (hinc : ∀ y<42, sumN 42 (fun i=>entry (incMat (sign42 b)) y i*S i)%49=(totalN/42*((y:Int)%7))%49) : b∈liftedProfiles :=
  lift_classification b S hb lift_rejection_certificate hlow hinc
#print axioms final_lift_classification
end R32Agent49
