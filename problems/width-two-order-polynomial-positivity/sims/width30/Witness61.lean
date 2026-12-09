import WitnessCore
namespace Width30
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate61 : (tableDiff 61 (testSeq witness61 61 (fact 61))).head! < 0 := by decide

theorem no_nonnegative61 : ¬ ∃ cs : List Nat, forall t : Nat,
    eval cs t = (fact 61:Int)*(count witness61 t (witness61.m,witness61.n):Int) :=
  negative_certificate witness61 61 (fact 61) (by decide) (by decide) certificate61

#print axioms certificate61
#print axioms no_nonnegative61
end Width30
