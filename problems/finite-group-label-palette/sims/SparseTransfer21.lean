import Std.Tactic

namespace SparseTransfer21

-- A bundle count is represented by its low bit and a possible high toggle.
theorem normalize_bundle (k j : Nat) (h : j ≤ k) :
    let p := j % 2
    let q := (j % 4) / 2
    p ≤ 1 ∧ q ≤ 1 ∧ j % 4 = p + 2*q ∧ p + 2*q ≤ k := by
  dsimp
  omega

theorem high_toggle_other (k p : Nat) (h : p+2 ≤ k) :
    (k-(p+2)) % 4 = (k-p+2) % 4 := by omega

theorem normalized_complement (k j : Nat) (h : j ≤ k) :
    (k-j) % 4 = (k-(j%4)) % 4 := by omega

structure Entry where
  u : Nat
  v : Nat
  k : Nat
  p : Nat
  q : Nat

def Entry.valid (e : Entry) : Prop := e.p ≤ 1 ∧ e.q ≤ 1 ∧ e.p + 2*e.q ≤ e.k

def contribution (e : Entry) (w j : Nat) : Nat :=
  (if w=e.u then j else 0) + (if w=e.v then e.k-j else 0)

def high (e : Entry) (w : Nat) : Nat :=
  (if w=e.u then e.q else 0) + (if w=e.v then e.q else 0)

theorem local_congruence (e : Entry) (w : Nat) (h : e.valid) :
    contribution e w (e.p+2*e.q) % 4 =
      (contribution e w e.p + 2*high e w) % 4 := by
  unfold Entry.valid at h
  unfold contribution high
  by_cases hu : w=e.u
  · by_cases hv : w=e.v
    · simp only [ite_eq_left hu, ite_eq_left hv] <;> omega
    · simp only [ite_eq_left hu, ite_eq_right hv] <;> omega
  · by_cases hv : w=e.v
    · simp only [ite_eq_right hu, ite_eq_left hv] <;> omega
    · simp only [ite_eq_right hu, ite_eq_right hv] <;> omega

def totalRed : List Entry → Nat → Nat
  | [], _ => 0
  | e::es,w => contribution e w (e.p+2*e.q) + totalRed es w

def totalBase : List Entry → Nat → Nat
  | [], _ => 0
  | e::es,w => contribution e w e.p + totalBase es w

def totalHigh : List Entry → Nat → Nat
  | [], _ => 0
  | e::es,w => high e w + totalHigh es w

-- Unbounded list of bundles: the second layer is exactly incidence parity.
theorem total_congruence (es : List Entry) (w : Nat)
    (h : ∀ e ∈ es, e.valid) :
    totalRed es w % 4 = (totalBase es w + 2*totalHigh es w) % 4 := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have he := local_congruence e w (h e (by simp))
    have hs := ih (fun a ha => h a (by simp [ha]))
    simp only [totalRed, totalBase, totalHigh]
    omega

theorem double_bundle_group_nonzero (j : Nat) (h : j ≤ 2) :
    j+1 > 0 ∧ j+1 < 4 ∧
      j % 4 = (j+1+3) % 4 ∧ (2-j) % 4 = (7-(j+1)) % 4 := by omega

theorem double_bundle_group_inverse (y : Nat) (h1 : 0 < y) (h2 : y < 4) :
    y-1 ≤ 2 ∧ y-1+1 = y := by omega

theorem double_leaf_obstruction (a b : Nat) (ha : a ≤ 2) (hb : b ≤ 2)
    (h : (a+b)%4 = 0) : a%2=0 ∧ b%2=0 := by omega

theorem reserve_pair_toggle (c : Nat) : (c+2)%2=c%2 ∧ (c+2)%4≠c%4 := by omega

theorem reserve_pair_pigeonhole (a b c : Bool) : a=b ∨ b=c ∨ a=c := by decide +revert

#print axioms normalize_bundle
#print axioms total_congruence
#print axioms double_bundle_group_nonzero
#print axioms double_bundle_group_inverse
#print axioms double_leaf_obstruction
#print axioms reserve_pair_toggle
#print axioms reserve_pair_pigeonhole
end SparseTransfer21
