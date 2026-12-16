import Std

namespace TutteShadow45

/-- Exponent-vector degree without importing mathlib's Finset. -/
def degree : {n : Nat} → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n+1, f => f 0 + degree (fun i : Fin n => f i.succ)

/-- Two equal-degree exponent vectors that are pointwise ordered coincide. -/
theorem eq_of_le_degree_eq {n : Nat} (a b : Fin n → Nat)
    (hle : ∀ i, a i ≤ b i) (hdeg : degree a = degree b) : a = b := by
  induction n with
  | zero =>
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    have ht : ∀ i : Fin n, a i.succ ≤ b i.succ := fun i => hle i.succ
    have deg_mono : ∀ {k : Nat} (f g : Fin k → Nat), (∀ i, f i ≤ g i) → degree f ≤ degree g := by
      intro k
      induction k with
      | zero => intro f g h; exact Nat.le_refl _
      | succ k ihk =>
        intro f g h
        simp only [degree]
        exact Nat.add_le_add (h 0) (ihk _ _ fun i => h i.succ)
    have hm := deg_mono (fun i : Fin n => a i.succ) (fun i => b i.succ) ht
    have h0 := hle 0
    change a 0 + degree (fun i : Fin n => a i.succ) = b 0 + degree (fun i : Fin n => b i.succ) at hdeg
    have he0 : a 0 = b 0 := by omega
    have het : degree (fun i : Fin n => a i.succ) = degree (fun i : Fin n => b i.succ) := by omega
    have he := ih _ _ ht het
    funext i
    refine Fin.cases he0 (fun j => congrFun he j) i

/-- A distinct previous degree-D monomial has a separating coordinate. -/
theorem separating_coordinate {n : Nat} (a b : Fin n → Nat)
    (hne : a ≠ b) (hdeg : degree a = degree b) : ∃ i, b i < a i := by
  classical
  apply Classical.byContradiction
  intro h
  have hle : ∀ i, a i ≤ b i := by
    intro i
    apply Classical.byContradiction
    intro hi
    exact h ⟨i, by omega⟩
  exact hne (eq_of_le_degree_eq a b hle hdeg)

def Divides {n : Nat} (a b : Fin n → Nat) : Prop := ∀ i, a i ≤ b i

def mul {n : Nat} (a b : Fin n → Nat) : Fin n → Nat := fun i => a i + b i

/-- Zero multiplier in a separating coordinate prevents divisibility. -/
theorem avoids_previous {n : Nat} (a b v : Fin n → Nat) (i : Fin n)
    (hsep : b i < a i) (hz : v i = 0) : ¬ Divides a (mul b v) := by
  intro h
  have hi := h i
  simp [mul, hz] at hi
  omega

/-- Multiplication by a fixed monomial is injective. -/
theorem mul_left_inj {n : Nat} (a v w : Fin n → Nat)
    (h : mul a v = mul a w) : v = w := by
  funext i
  have hi := congrFun h i
  simp [mul] at hi
  omega

/-- Products from a later family cannot coincide with an earlier family. -/
theorem disjoint_families {n : Nat} (a b v w : Fin n → Nat) (i : Fin n)
    (hsep : b i < a i) (hz : w i = 0) : mul a v ≠ mul b w := by
  intro h
  have hi := congrFun h i
  simp [mul, hz] at hi
  omega

/-- Binomial coefficients and the shadow sum: no natural subtraction ambiguity. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def shadow : Nat → Nat → Nat → Nat
  | _, _, 0 => 0
  | 0, _, _+1 => 0
  | m+1, l, s+1 => choose (m+l) l + shadow m l s

theorem choose_one (m : Nat) : choose m 1 = m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [choose, ih, Nat.add_comm]

theorem choose_zero_of_lt (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [choose]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [choose]; rw [ih k (by omega), ih (k+1) (by omega)]

/-- Hockey stick for at most m selected monomials. -/
theorem shadow_hockey (m l s : Nat) (hs : s ≤ m) :
    shadow m l s + choose (m-s+l) (l+1) = choose (m+l) (l+1) := by
  induction s generalizing m with
  | zero => simp [shadow]
  | succ s ih =>
    cases m with
    | zero => omega
    | succ m =>
      have hh := ih m (by omega)
      simp only [shadow, Nat.succ_sub_succ_eq_sub]
      have hma : m+1+l = (m+l)+1 := by omega
      rw [hma]
      simp only [choose]
      omega

/-- At the first defect degree the exact test is b >= min(c,m). -/
theorem threshold_equiv (u b c m : Nat) (hb : b ≤ u) (hs : min c m ≤ u) :
    u-b ≤ u-min c m ↔ min c m ≤ b := by omega

/-- On the excluded-restriction class b<c, the threshold reduces to nullity. -/
theorem excluded_threshold (b c m : Nat) (hbc : b < c) :
    min c m ≤ b ↔ m ≤ b := by omega

/-- Boundary cancellation at i=g-2, under the source convention. -/
theorem boundary_zero (m c : Nat) (_hm : 0 < m) :
    (if c < m then 1 else 0 : Nat) + (if m ≤ c then 1 else 0 : Nat) = 1 := by
  by_cases h : c < m
  · have hn : ¬ m ≤ c := by omega
    simp [h, hn]
  · have hy : m ≤ c := by omega
    simp [h, hy]

#print axioms eq_of_le_degree_eq
#print axioms separating_coordinate
#print axioms avoids_previous
#print axioms mul_left_inj
#print axioms disjoint_families
#print axioms choose_one
#print axioms choose_zero_of_lt
#print axioms shadow_hockey
#print axioms threshold_equiv
#print axioms excluded_threshold
#print axioms boundary_zero

end TutteShadow45
