import WitnessCore
namespace Width30
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate43 : (tableDiff 43 (testSeq witness43 43 (fact 43))).head! < 0 := by decide

theorem no_nonnegative43 : ¬ ∃ cs : List Nat, forall t : Nat,
    eval cs t = (fact 43:Int)*(count witness43 t (witness43.m,witness43.n):Int) :=
  negative_certificate witness43 43 (fact 43) (by decide) (by decide) certificate43

#print axioms certificate43
#print axioms no_nonnegative43
end Width30
