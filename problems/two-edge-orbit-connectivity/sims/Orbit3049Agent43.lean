import Std

namespace Orbit3049

set_option maxRecDepth 100000

def Allowed (r s b : Nat) : Prop :=
  1 <= b /\\ b <= s /\\ r / Nat.gcd r b <= s - 1

instance (r s b : Nat) : Decidable (Allowed r s b) := by
  unfold Allowed
  infer_instance

-- Trial division through floor(sqrt(3049)) = 55.
theorem prime_divisor_certificate : forall n : Fin 56, 2 <= n.val -> 3049 % n.val != 0 := by decide

theorem witness_factorization : 3 * 3049 - 2 = (3 * 20 - 1) * (3 * 52 - 1) := by decide
theorem witness_degree : 2 * (20 * 52) + (20 - 1) * (52 - 1) = 3049 := by decide
theorem witness_cut : 2 * (20 * 52) = 2080 := by decide
theorem witness_atom_connected_degree_gt_half :
    (20 - 1) * (52 - 1) * 2 > 20 * 52 := by decide

-- If m=2 and the putative cut is below 2080, these are all possible
-- even atom orders after p=3049=2a+r and r+1<=a.
theorem candidate_range (a r : Nat) (hp : 3049 = 2*a+r)
    (hr : r+1 <= a) (heven : a % 2 = 0) (hcut : 2*a < 2080) :
    1018 <= a /\\ a <= 1038 := by omega

theorem candidate_index (a : Nat) (hlo : 1018 <= a) (hhi : a <= 1038)
    (heven : a % 2 = 0) : exists i : Fin 11, a = 1018 + 2*i.val := by
  let j := (a-1018)/2
  have hj : j < 11 := by dsimp [j]; omega
  refine ⟨⟨j,hj⟩, ?_⟩
  dsimp [j]
  omega

-- Exact finite divisibility certificates for every candidate order.
theorem no_orbit_1018 : forall b : Fin 5, ¬ (Allowed 1013 4 b.val) := by decide
theorem no_orbit_1020 : forall b : Fin 11, ¬ (Allowed 1009 10 b.val) := by decide
theorem no_orbit_1022 : forall b : Fin 17, ¬ (Allowed 1005 16 b.val) := by decide
theorem no_orbit_1024 : forall b : Fin 23, ¬ (Allowed 1001 22 b.val) := by decide
theorem no_orbit_1026 : forall b : Fin 29, ¬ (Allowed 997 28 b.val) := by decide
theorem no_orbit_1028 : forall b : Fin 35, ¬ (Allowed 993 34 b.val) := by decide
theorem no_orbit_1030 : forall b : Fin 41, ¬ (Allowed 989 40 b.val) := by decide
theorem no_orbit_1032 : forall b : Fin 47, ¬ (Allowed 985 46 b.val) := by decide
theorem no_orbit_1034 : forall b : Fin 53, ¬ (Allowed 981 52 b.val) := by decide
theorem no_orbit_1036 : forall b : Fin 59, ¬ (Allowed 977 58 b.val) := by decide
theorem no_orbit_1038 : forall b : Fin 65, ¬ (Allowed 973 64 b.val) := by decide

theorem no_orbit_all_candidates : forall i : Fin 11, forall b : Fin (5 + 6 * i.val),
    decide (Allowed (1013 - 4 * i.val) (4 + 6 * i.val) b.val) = false := by decide

theorem no_low_candidate (a r b : Nat) (hp : 3049 = 2*a+r)
    (hr : r+1 <= a) (heven : a % 2 = 0) (hcut : 2*a < 2080)
    (hallowed : Allowed r (3*a-3050) b) : False := by
  obtain ⟨i,hi⟩ := candidate_index a (candidate_range a r hp hr heven hcut).1
    (candidate_range a r hp hr heven hcut).2 heven
  have hr' : r = 1013 - 4*i.val := by omega
  have hs' : 3*a-3050 = 4+6*i.val := by omega
  have hb : b < 5+6*i.val := by have := hallowed.2.1; omega
  have hbad := no_orbit_all_candidates i ⟨b,hb⟩
  have hdec : decide (Allowed (1013 - 4*i.val) (4+6*i.val) b) = false := by
    simpa only [Bool.not_eq_true] using hbad
  have hnot : ¬ (Allowed (1013 - 4*i.val) (4+6*i.val) b) := of_decide_eq_false hdec
  exact hnot (by simpa [hr',hs'] using hallowed)

#print axioms prime_divisor_certificate
#print axioms witness_degree
#print axioms candidate_range
#print axioms candidate_index
#print axioms no_orbit_1018
#print axioms no_orbit_1038
#print axioms no_orbit_all_candidates
#print axioms no_low_candidate

end Orbit3049
