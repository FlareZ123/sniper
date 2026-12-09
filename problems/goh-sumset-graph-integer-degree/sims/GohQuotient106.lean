import Std
namespace GohQuotient106

theorem edge_budget (tSource tTarget sTarget e : Nat)
    (hsub : tSource ≤ sTarget) (hs : sTarget = tTarget + 1 + e) :
    tSource ≤ tTarget + 1 + e := by omega

def excessSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + excessSum xs

def pathBudget : List Nat → Nat
  | [] => 0
  | [e] => e
  | e :: f :: es => 1 + e + pathBudget (f :: es)

theorem path_budget_nonempty (es : List Nat) (hne : es ≠ []) :
    pathBudget es = es.length - 1 + excessSum es := by
  induction es with
  | nil => contradiction
  | cons e es ih =>
    cases es with
    | nil => simp [pathBudget, excessSum]
    | cons f fs =>
      have h := ih (by simp)
      simp only [pathBudget, excessSum, List.length_cons] at *
      omega

def tri : Nat → Nat
  | 0 => 0
  | k+1 => k + tri k

theorem distance_sum_offset (ds : List Nat) (k : Nat)
    (h : ∀ i, ∀ hi : i < ds.length, ds[i] ≤ i+k) :
    ds.sum ≤ tri ds.length + k * ds.length := by
  induction ds generalizing k with
  | nil => simp [tri]
  | cons d ds ih =>
    have hd := h 0 (by simp)
    have hp : ∀ i, ∀ hi : i < ds.length, ds[i] ≤ i+(k+1) := by
      intro i hi
      have hh := h (i+1) (by simp; omega)
      simp at hh
      omega
    have hb := ih (k+1) hp
    simp only [List.sum_cons, List.length_cons, tri, Nat.add_mul, Nat.mul_add,
      Nat.one_mul, Nat.mul_one] at *
    simp at hd
    omega

theorem distance_sum (ds : List Nat) (h : ∀ i, ∀ hi : i < ds.length, ds[i] ≤ i) :
    ds.sum ≤ tri ds.length := by
  simpa using distance_sum_offset ds 0 (by simpa using h)

theorem triangular_identity (n : Nat) : 2 * tri n = n * (n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [tri, Nat.add_sub_cancel]
    cases n with
    | zero => decide
    | succ k =>
      simp only [Nat.succ_sub_one] at ih
      simp [Nat.add_mul, Nat.mul_add] at ih ⊢
      omega

theorem doubled_cardinality_bound (r g N : Nat)
    (hr : r < g) (hN : 2*N + r*(r+1) ≤ 2*(r*g)) : 2*N ≤ g*(g-1) := by
  have h : (r+1) ≤ g := by omega
  obtain ⟨k, hk⟩ : ∃ k, g = r+1+k := ⟨g-(r+1), by omega⟩
  subst g
  have hsub : r + 1 + k - 1 = r + k := by omega
  rw [hsub]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul, Nat.two_mul] at hN ⊢
  rw [Nat.mul_comm k r]
  omega

theorem three_point_shapes (a L : Nat) (ha : 0 < a) (_haL : a < L)
    (hL : L ≤ 4) (hap : 2*a ≠ L) (href : 2*a ≤ L) :
    a = 1 ∧ (L = 3 ∨ L = 4) := by omega

theorem three_point_full_quotient (N g : Nat) (hg : g = 4) (hN : 7 ≤ N) :
    ¬ 2*N ≤ g*(g-1) := by subst g; omega

#print axioms edge_budget
#print axioms path_budget_nonempty
#print axioms distance_sum_offset
#print axioms distance_sum
#print axioms triangular_identity
#print axioms doubled_cardinality_bound
#print axioms three_point_shapes
#print axioms three_point_full_quotient
end GohQuotient106
