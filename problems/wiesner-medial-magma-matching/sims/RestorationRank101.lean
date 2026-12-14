import Std

/-!
Scalar and finite min-plus certificates supporting the Agent 101
mixed-support restoration theorem. This file does not formalize the
physical-table/rank/layer bridge. It is intended for Lean 4.36.0-rc2.
-/

namespace RestorationRank101

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

theorem edge_charge (r s : Nat) :
    (r - 5) + (s - 5) ≤ r + s - 5 := by
  omega

theorem diagonal_charge (r : Nat) : r - 5 ≤ r - 1 := by
  omega

theorem nonroot_edge_charge (r s : Nat) (hr : 1 ≤ r) (hs : 1 ≤ s) :
    (r - 4) + (s - 4) ≤ r + s - 5 := by
  omega

theorem nonroot_loop_charge (r : Nat) : r - 4 ≤ r - 1 := by
  omega

theorem star_root_accounting (f q m u : Nat)
    (hq : q ≤ f) (hu : 1 ≤ u) (hm : m ≤ u) :
    f + (u - 1) ≤
      (f - q) + (if m = 0 then 4 else 0) +
        (q + m - 1) + (u - max m 1) := by
  by_cases h : m = 0
  · simp only [h, if_pos rfl]
    omega
  · have hmpos : 1 ≤ m := by omega
    simp only [if_neg h, Nat.max_eq_left hmpos]
    omega

theorem root_negative_omission (selected q m omitted : Nat)
    (hslots : selected + omitted = 5)
    (hcap : selected + q + m ≤ 6) : q + m - 1 ≤ omitted := by
  omega

theorem rank_truncation (r : Nat) : r ≤ (r - 5) + 5 := by
  omega

theorem doubled_triangular_identity :
    ∀ p : Fin 12, ∀ f : Fin 12,
      p.val + f.val ≤ 11 →
      2 * choose2 (p.val + f.val) =
        2 * choose2 p.val + 2 * p.val * f.val + 2 * choose2 f.val := by
  decide

theorem triangular_restoration_gap :
    ∀ p : Fin 12, ∀ f : Fin 12,
      5 ≤ p.val → p.val + f.val ≤ 11 →
      choose2 (p.val + f.val) =
        choose2 p.val + 5 * f.val +
          (f.val * (p.val - 5) + choose2 f.val) := by
  decide

theorem rank_union_bridge (p f uRanks fRanks charge : Nat)
    (hp : 5 ≤ p) (hsize : p + f ≤ 11)
    (hfirst : choose2 p ≤ uRanks)
    (hunion : choose2 (p + f) ≤ uRanks + fRanks)
    (hcharge : fRanks ≤ charge + 5 * f) :
    f * (p - 5) + choose2 f ≤ (uRanks - choose2 p) + charge := by
  have hpBound : p < 12 := by omega
  have hfBound : f < 12 := by omega
  have h := triangular_restoration_gap ⟨p, hpBound⟩ ⟨f, hfBound⟩ hp hsize
  change choose2 (p + f) =
    choose2 p + 5 * f + (f * (p - 5) + choose2 f) at h
  omega

def infinity : Nat := 1000

def restoreCost (e rescued k : Nat) : Nat :=
  k * (6 - e + rescued) + choose2 k

def initial : List Nat := [0, infinity, infinity, infinity, infinity]

def step (dp : List Nat) (spec : Nat × Nat) : List Nat :=
  (List.range 5).map fun total =>
    ((List.range (min total (spec.1 - spec.2) + 1)).map fun k =>
      dp.getD (total - k) infinity + restoreCost spec.1 spec.2 k).foldl min infinity

def minCosts (specs : List (Nat × Nat)) : List Nat :=
  specs.foldl step initial

def profileA : List Nat := [0, 1, 1, 2, 2, 2, 3, 3]
def profileB : List Nat := [1, 1, 1, 1, 1, 3, 3, 3]
def profileC : List Nat := [1, 1, 1, 1, 2, 2, 2, 4]

def noRescue (e : List Nat) : List (Nat × Nat) := e.map fun d => (d, 0)

def rescueAt (e : List Nat) (index : Nat) : List (Nat × Nat) :=
  e.zipIdx.map fun item => (item.1, if item.2 = index then 1 else 0)

def starStep (dp : List Nat) (spec : Nat × Nat) : List Nat :=
  (List.range 5).map fun total =>
    ((List.range (min total spec.1 + 1)).map fun k =>
      dp.getD (total - k) infinity + restoreCost spec.1 0 k + spec.2 * k).foldl min infinity

def minStarCosts (e : List Nat) (index : Nat) : List Nat :=
  (e.zipIdx.map fun item => (item.1, if item.2 = index then 1 else 0)).foldl starStep initial

theorem profile_A_minima : minCosts (noRescue profileA) = [0, 3, 6, 10, 14] := by
  decide

theorem profile_B_minima : minCosts (noRescue profileB) = [0, 3, 6, 9, 13] := by
  decide

theorem profile_C_minima : minCosts (noRescue profileC) = [0, 2, 5, 9, 13] := by
  decide

theorem profile_C_big_star_minima : minStarCosts profileC 7 = [0, 3, 7, 11, 15] := by
  decide

theorem profile_C_small_star_minima : minStarCosts profileC 0 = [0, 2, 5, 9, 13] := by
  decide

theorem profile_C_middle_star_minima : minStarCosts profileC 4 = [0, 2, 5, 9, 13] := by
  decide

theorem all_single_rescue_two_costs :
    [(minCosts (rescueAt profileA 1)).getD 2 infinity,
     (minCosts (rescueAt profileA 3)).getD 2 infinity,
     (minCosts (rescueAt profileA 6)).getD 2 infinity,
     (minCosts (rescueAt profileB 0)).getD 2 infinity,
     (minCosts (rescueAt profileB 5)).getD 2 infinity,
     (minCosts (rescueAt profileC 0)).getD 2 infinity,
     (minCosts (rescueAt profileC 4)).getD 2 infinity,
     (minCosts (rescueAt profileC 7)).getD 2 infinity]
    = [6, 6, 7, 6, 6, 5, 5, 7] := by
  decide

theorem cost_thirteen_excludes (c cost : Nat)
    (hlower : 13 ≤ cost) (hbudget : c + cost ≤ 12) : False := by
  omega

theorem cost_nine_cfour_excludes (c cost : Nat)
    (hc : 4 ≤ c) (hlower : 9 ≤ cost) (hbudget : c + cost ≤ 12) : False := by
  omega

theorem cost_five_ceight_excludes (c cost : Nat)
    (hc : 8 ≤ c) (hlower : 5 ≤ cost) (hbudget : c + cost ≤ 12) : False := by
  omega

theorem cost_two_celeven_excludes (c cost : Nat)
    (hc : 11 ≤ c) (hlower : 2 ≤ cost) (hbudget : c + cost ≤ 12) : False := by
  omega

theorem restoration_zero_count (rescued restored zeros : Nat)
    (hcount : zeros + rescued + restored = 14)
    (hrescue : rescued = 0) (hrestore : restored ≤ 3) : 11 ≤ zeros := by
  omega

theorem rescue_zero_count (rescued restored zeros : Nat)
    (hcount : zeros + rescued + restored = 14)
    (hrescue : rescued = 1) (hrestore : restored ≤ 1) : 12 ≤ zeros := by
  omega

#print axioms edge_charge
#print axioms diagonal_charge
#print axioms nonroot_edge_charge
#print axioms nonroot_loop_charge
#print axioms star_root_accounting
#print axioms root_negative_omission
#print axioms rank_truncation
#print axioms doubled_triangular_identity
#print axioms triangular_restoration_gap
#print axioms rank_union_bridge
#print axioms profile_A_minima
#print axioms profile_B_minima
#print axioms profile_C_minima
#print axioms profile_C_big_star_minima
#print axioms profile_C_small_star_minima
#print axioms profile_C_middle_star_minima
#print axioms all_single_rescue_two_costs
#print axioms cost_thirteen_excludes
#print axioms cost_nine_cfour_excludes
#print axioms cost_five_ceight_excludes
#print axioms cost_two_celeven_excludes
#print axioms restoration_zero_count
#print axioms rescue_zero_count

end RestorationRank101
