import Std
namespace BookC4Overlap114

-- The two inequalities follow by counting cross-palette appearances.
-- This file checks the residual arithmetic, not the finite-set counting bridge.
def B (e : Nat) : Nat := if e ≤ 295 then 65 else 66

def k5 (r : List Nat) : Nat := r.count 5
def k3 (r : List Nat) : Nat := r.count 3

def product (r : List Nat) : Nat := r.foldl (· * ·) 1

-- Every possible size tuple, after coordinate reordering.
def patterns : List (List Nat) :=
  [[3,4,5,5],[3,5,5,5],[4,4,4,5],[4,4,5,5],[4,5,5,5],[5,5,5,5]]

theorem pattern_complete : ∀ a b c d : Fin 6,
    a.val ≤ b.val → b.val ≤ c.val → c.val ≤ d.val →
    294 ≤ a.val*b.val*c.val*d.val →
    [a.val,b.val,c.val,d.val] ∈ patterns := by decide

-- We write the upper bounds without truncated subtraction.
def allLB (e s : Nat) (r : List Nat) : Prop :=
  66 * r.sum + (k5 r + k3 r) * e + 12 ≤
    66*s + 8*k5 r*B e

def fiveLB (e s : Nat) (r : List Nat) : Prop :=
  66*r.sum + 4*k5 r*e ≤
    66*s + 33*(r.sum - 5*k5 r) + 20*k5 r*B e

-- At least three axes of size five implies at most one other axis.
def feasible (e s : Nat) (r : List Nat) : Prop :=
  allLB e s r ∧ (k5 r ≥ 3 → fiveLB e s r)

instance (e s : Nat) (r : List Nat) : Decidable (allLB e s r) := by
  unfold allLB; infer_instance
instance (e s : Nat) (r : List Nat) : Decidable (fiveLB e s r) := by
  unfold fiveLB; infer_instance
instance (e s : Nat) (r : List Nat) : Decidable (feasible e s r) := by
  unfold feasible; infer_instance

theorem residual_at_budget : ∀ e : Fin 4, ∀ r ∈ patterns,
    ¬ feasible (294+e.val) (11-e.val) r := by decide

theorem allLB_mono (e s t : Nat) (r : List Nat) (h : s ≤ t)
    (H : allLB e s r) : allLB e t r := by
  unfold allLB at *; omega

theorem fiveLB_mono (e s t : Nat) (r : List Nat) (h : s ≤ t)
    (H : fiveLB e s r) : fiveLB e t r := by
  unfold fiveLB at *; omega

theorem residual_impossible (e s a b c d : Nat)
    (he : 294 ≤ e) (hE : e ≤ 297) (hs : e+s ≤ 305)
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) (hd : d ≤ 5)
    (hv : e ≤ a*b*c*d)
    (h : feasible e s [a,b,c,d]) : False := by
  have hr := pattern_complete ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ ⟨d,by omega⟩ hab hbc hcd (show 294 ≤ a*b*c*d from Nat.le_trans he hv)
  let t : Fin 4 := ⟨e-294,by omega⟩
  have het : 294+t.val=e := by dsimp [t]; omega
  have hst : s ≤ 11-t.val := by dsimp [t]; omega
  have hh : feasible (294+t.val) (11-t.val) [a,b,c,d] := by
    rw [het]
    exact ⟨allLB_mono _ _ _ _ hst h.1,fun H => fiveLB_mono _ _ _ _ hst (h.2 H)⟩
  exact residual_at_budget t [a,b,c,d] hr hh

-- Individual color multiplicity inequalities behind the lower bounds.
theorem overlap_count (m : Nat) (hm : 1 ≤ m) :
    2*(m-1) ≤ m*(m-1) := by
  by_cases h : m=1
  · simp [h]
  · exact Nat.mul_le_mul_right _ (by omega)

theorem selected_overlap_count (a delta : Nat) (hd : delta ≤ 1)
    (hm : 1 ≤ a+delta) :
    2*(a+delta) ≤ a*(a-1)+delta*a+delta+2 := by
  have hcases : delta=0 ∨ delta=1 := by omega
  rcases hcases with rfl|rfl
  · have H := overlap_count a (by omega)
    simp at *; omega
  · by_cases h : a=0
    · simp [h]
    · by_cases h1 : a=1
      · simp [h1]
      · have H : 2*a ≤ a*a := Nat.mul_le_mul_right a (by omega)
        have H' : a*(a-1)+a=a*a := by
          rw [← Nat.mul_succ]; congr 1; omega
        simp only [Nat.one_mul] at *
        omega

-- Each projection fiber with h already-used colors has at most r-h
-- possible lifts; its weighted cross-palette appearances cost n*h.
theorem fiber_weight (r h n : Nat) (hc : n+h ≤ r) :
    n*h ≤ (r-1)*h := by
  by_cases hh : h=0
  · simp [hh]
  · exact Nat.mul_le_mul_right _ (by omega)

-- Upgrade a size-three axis's contribution bound to the common size-four
-- majorant, minus e. No nonlinear arithmetic tactic is needed.
theorem size3_upgrade (e M : Nat) (h : e ≤ 3*M) :
    2*(3*M-e)+e ≤ 3*(4*M-e) := by omega

theorem size4_majorant (e M r : Nat) (hr : r ≤ 4) (h : e ≤ r*M) :
    (r-1)*(r*M-e) ≤ 3*(4*M-e) := by
  have H := Nat.mul_le_mul_right M hr
  exact Nat.mul_le_mul (by omega) (by omega)

#print axioms pattern_complete
#print axioms residual_at_budget
#print axioms residual_impossible
#print axioms overlap_count
#print axioms selected_overlap_count
#print axioms fiber_weight
#print axioms size3_upgrade
#print axioms size4_majorant
end BookC4Overlap114
