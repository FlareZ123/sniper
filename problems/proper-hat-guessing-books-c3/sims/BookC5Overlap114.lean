import Std
namespace BookC5Overlap114

def k6 (r : List Nat) := r.count 6
def k5 (r : List Nat) := r.count 5
def k4 (r : List Nat) := r.count 4
def k3 (r : List Nat) := r.count 3

def patterns : List (List Nat) :=
  [[3,6,6,6,6],[4,4,6,6,6],[4,5,5,6,6],[4,5,6,6,6],[4,6,6,6,6],
   [5,5,5,5,6],[5,5,5,6,6],[5,5,6,6,6],[5,6,6,6,6],[6,6,6,6,6]]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem pattern_complete : ∀ a b c d f : Fin 7,
    a.val ≤ b.val → b.val ≤ c.val → c.val ≤ d.val → d.val ≤ f.val →
    3420 ≤ a.val*b.val*c.val*d.val*f.val →
    [a.val,b.val,c.val,d.val,f.val] ∈ patterns := by decide

-- Delta is the number of repeated palette incidences beyond the support.
-- At least 2*Delta incidences have multiplicity >=2. At most the
-- given low count can have slice cardinality below 600.
def overlapLower (s : Nat) (r : List Nat) : Nat :=
  578*(r.sum-s)+311*(2*(r.sum-s)-k6 r-3*k3 r-4*k4 r)

def feasible (e s : Nat) (r : List Nat) : Prop :=
  overlapLower s r + (k6 r+k4 r+2*k3 r)*e+20 ≤ 6320*k6 r ∧
  (k6 r+k5 r=5 → e ≤ 632*k6 r+729*k5 r+1)
instance (e s : Nat) (r : List Nat) : Decidable (feasible e s r) := by
  unfold feasible; infer_instance

theorem no_pattern : ∀ r ∈ patterns, ¬ feasible 3420 19 r := by decide

theorem lower_mono (s t : Nat) (r : List Nat) (h : s ≤ t) :
    overlapLower t r ≤ overlapLower s r := by
  unfold overlapLower
  have h1 : r.sum-t ≤ r.sum-s := Nat.sub_le_sub_left h _
  have h2 := Nat.mul_le_mul_left 2 h1
  omega

theorem residual_impossible (e s a b c d f : Nat)
    (he : 3420 ≤ e) (hE : e+s ≤ 3439)
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) (hdf : d ≤ f) (hf : f ≤ 6)
    (hv : e ≤ a*b*c*d*f) (h : feasible e s [a,b,c,d,f]) : False := by
  have hr := pattern_complete ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ ⟨d,by omega⟩ ⟨f,by omega⟩ hab hbc hcd hdf (show 3420 ≤ a*b*c*d*f from Nat.le_trans he hv)
  let r := [a,b,c,d,f]
  change feasible e s r at h
  have hs : s ≤ 19 := by omega
  have hlow := lower_mono s 19 r hs
  have he' := Nat.mul_le_mul_left (k6 r+k4 r+2*k3 r) he
  have hh : feasible 3420 19 r := by
    unfold feasible at *
    constructor
    · omega
    · intro H; exact Nat.le_trans he (h.2 H)
  exact no_pattern r hr hh

-- For r=3,4, the general fiber majorant for r<=5 can be
-- sharpened by 2e or e respectively.
theorem size3_upgrade (e M : Nat) (h : e ≤ 3*M) :
    2*(3*M-e)+2*e ≤ 4*(5*M-e) := by omega

theorem size4_upgrade (e M : Nat) (h : e ≤ 4*M) :
    3*(4*M-e)+e ≤ 4*(5*M-e) := by omega

theorem small_majorant (e M r : Nat) (hr : r ≤ 5) (h : e ≤ r*M) :
    (r-1)*(r*M-e) ≤ 4*(5*M-e) := by
  have H := Nat.mul_le_mul_right M hr
  exact Nat.mul_le_mul (by omega) (by omega)

-- If one 5^4 full slice occurs and the projection union has <=627
-- points, a label in its 20-color support can lift at most 502
-- points (one coordinate fixes that label in 125 cube points).
theorem outside_core (n M : Nat) (hn : 600 ≤ n) (hM : M ≤ 627)
    (hcore : 625 ≤ M) (hin : n ≤ 500+(M-625)) : False := by omega

theorem equality_cost (e s : Nat) (he : 3414 ≤ e) (hs : 25 ≤ s)
    (h : e+s ≤ 3439) : e=3414 ∧ s=25 := by omega

#print axioms pattern_complete
#print axioms no_pattern
#print axioms lower_mono
#print axioms residual_impossible
#print axioms size3_upgrade
#print axioms size4_upgrade
#print axioms small_majorant
#print axioms outside_core
#print axioms equality_cost
end BookC5Overlap114
