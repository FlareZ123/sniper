import Lean

/-! Independent audit of the signed-jet propagation lemma.
The analytic hypotheses (first zero, positive averaging, jet identities) are explicit.
No Real/analysis library is assumed; the theorem is over any ordered commutative ring.
-/
namespace LegendrePropagation59
open Lean.Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast Ring.intCast

def sumUp (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => sumUp f n + f n

theorem sumUp_nonneg (f : Nat → R) (n : Nat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sumUp f n := by
  induction n with
  | zero => simp [sumUp]
  | succ n ih =>
    have hp : 0 ≤ sumUp f n := ih (fun i hi => h i (by omega))
    have hq : 0 ≤ f n := h n (by omega)
    simp only [sumUp]
    grind

theorem sumUp_pos_first (f : Nat → R) (n : Nat) (hn : 0 < n)
    (h0 : 0 < f 0) (h : ∀ i, i < n → 0 ≤ f i) : 0 < sumUp f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simpa [sumUp, AddCommMonoid.zero_add] using h0
    | succ k =>
      have hp := ih (by omega) (fun i hi => h i (by omega))
      have hq := h (k+1) (by omega)
      change 0 < sumUp f (k+1) + f (k+1)
      exact Std.lt_of_lt_of_le hp (by simpa [AddCommMonoid.add_zero] using OrderedAdd.add_le_right (sumUp f (k+1)) hq)

/-- At fixed t, the signed Taylor jets obey the normalized Leibniz identity.
    D_j is (-1)^(j+1) M^(j)/j!, with j>0. -/
def remainder (F A C D : Nat → R) (r : Nat) : R :=
  sumUp (fun k => C (k+1) * A (r-(k+1)) + D (k+1) * F (r-(k+1))) r

theorem coefficient_pos (F A B D : Nat → R) (j : Nat) (hj : 0 < j)
    (hf : 0 < F (j-1)) (ha : 0 < A (j-1)) (hb : 0 ≤ B (j-1))
    (hD : (j : R) * D j = A (j-1) + F (j-1) + B (j-1)) : 0 < D j := by
  have hJ : 0 < (j : R) := OrderedRing.pos_natCast_of_pos j hj
  have hsum : 0 < A (j-1) + F (j-1) + B (j-1) := by grind
  have hprod : 0 < (j : R) * D j := hD ▸ hsum
  rcases OrderedRing.mul_pos_iff.mp hprod with hp | hn
  · exact hp.2
  · exact False.elim (by grind)

theorem remainder_nonneg (F A C D : Nat → R) (r : Nat)
    (hf : ∀ i, i < r → 0 ≤ F i)
    (ha : ∀ i, i < r → 0 ≤ A i)
    (hc : ∀ j, 0 ≤ C j)
    (hd : ∀ j, 0 < j → j ≤ r → 0 ≤ D j) : 0 ≤ remainder F A C D r := by
  apply sumUp_nonneg
  intro k hk
  have hi : r-(k+1) < r := by omega
  have hp := hf _ hi
  have hq := ha _ hi
  have hr := hc (k+1)
  have hs := hd (k+1) (by omega) (by omega)
  have h1 := OrderedRing.mul_nonneg hr hq
  have h2 := OrderedRing.mul_nonneg hs hp
  simpa [AddCommMonoid.zero_add] using OrderedAdd.add_le_add h1 h2

/-- The first-zero obstruction for arbitrary order, not a finite jet test.
    F(r)=0 and F(r+1)>=0 express that the derivative of F(r) is nonpositive. -/
theorem no_first_zero (t M : R) (F A C D : Nat → R) (r : Nat)
    (ht : 0 < t) (hF : F r = 0) (hnext : 0 ≤ F (r+1))
    (hAr : 0 < A r) (hC0 : 0 < C 0)
    (hf : ∀ i, i < r → 0 ≤ F i)
    (ha : ∀ i, i < r → 0 ≤ A i)
    (hc : ∀ j, 0 ≤ C j)
    (hd : ∀ j, 0 < j → j ≤ r → 0 ≤ D j)
    (eq : -(2*t*((r+1 : Nat) : R))*F (r+1) + (2*(r : R)+M)*F r =
      C 0*A r + remainder F A C D r) : False := by
  have hrem := remainder_nonneg F A C D r hf ha hc hd
  have hprod := OrderedRing.mul_pos hC0 hAr
  have hrpos : 0 < C 0*A r + remainder F A C D r :=
    Std.lt_of_lt_of_le hprod (by simpa [AddCommMonoid.add_zero] using OrderedAdd.add_le_right (C 0*A r) hrem)
  have hn : 0 < ((r+1 : Nat) : R) := OrderedRing.pos_natCast_of_pos _ (by omega)
  have htwo : 0 < (2:R) := by grind
  have hcoef := OrderedRing.mul_pos (OrderedRing.mul_pos htwo ht) hn
  have hnegcoef : -(2*t*((r+1 : Nat) : R)) ≤ 0 := by grind
  have hl := OrderedRing.mul_nonpos_of_nonpos_of_nonneg hnegcoef hnext
  rw [hF] at eq
  grind

/-- Strict endpoint signs can alternatively be propagated directly from the
    differentiated equation at zero. d=M(0)=C(0)>0. -/
theorem origin_orders (F A C D B : Nat → R) (d : R)
    (hd : 0 < d) (hF0 : 0 < F 0)
    (av : ∀ (i : Nat), (2*(i : R)+1)*A i = F i)
    (hC : ∀ j, 0 ≤ C j)
    (hB : ∀ j, 0 ≤ B j)
    (dEq : ∀ (j : Nat), 0 < j → (j : R)*D j = A (j-1)+F (j-1)+B (j-1))
    (originEq : ∀ (r : Nat), (2*(r : R)+d)*F r = d*A r + remainder F A C D r) :
    ∀ r, 0 < F r := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    by_cases hr : r = 0
    · simpa [hr] using hF0
    have hrpos : 0 < r := by omega
    have h2 : 0 < (2:R) := by grind
    have hrR := OrderedRing.pos_natCast_of_pos (R := R) r hrpos
    have hK : 0 < 2*(r:R)+1 := by
      have := OrderedRing.mul_pos h2 hrR
      grind
    have hAprev : ∀ i, i < r → 0 < A i := by
      intro i hi
      have hiR : 0 ≤ (i:R) := OrderedRing.natCast_nonneg
      have hK' : 0 < 2*(i:R)+1 := by
        have := OrderedRing.mul_nonneg (Std.le_of_lt h2) hiR
        grind
      have hp : 0 < (2*(i:R)+1)*A i := av i ▸ ih i hi
      rcases OrderedRing.mul_pos_iff.mp hp with hp | hn
      · exact hp.2
      · exact False.elim (by grind)
    have hDpos : ∀ j, 0 < j → j ≤ r → 0 < D j := by
      intro j hj hjr
      have hi : j-1 < r := by omega
      exact coefficient_pos F A B D j hj (ih _ hi) (hAprev _ hi) (hB _) (dEq j hj)
    have hterm : ∀ k, k < r → 0 ≤ C (k+1)*A (r-(k+1)) + D (k+1)*F (r-(k+1)) := by
      intro k hk
      have hi : r-(k+1) < r := by omega
      have h1 := OrderedRing.mul_nonneg (hC (k+1)) (Std.le_of_lt (hAprev _ hi))
      have h2 := OrderedRing.mul_nonneg (Std.le_of_lt (hDpos (k+1) (by omega) (by omega))) (Std.le_of_lt (ih _ hi))
      simpa [AddCommMonoid.zero_add] using OrderedAdd.add_le_add h1 h2
    have hfirst : 0 < C (0+1)*A (r-(0+1)) + D (0+1)*F (r-(0+1)) := by
      have hi : r-(0+1) < r := by omega
      have h1 := OrderedRing.mul_nonneg (hC (0+1)) (Std.le_of_lt (hAprev _ hi))
      have h2 := OrderedRing.mul_pos (hDpos (0+1) (by omega) (by omega)) (ih _ hi)
      grind
    have hrem : 0 < remainder F A C D r := sumUp_pos_first _ r hrpos hfirst hterm
    have hcoef : 0 < 2*(r:R)*(2*(r:R)+1+d) := by
      have h2r := OrderedRing.mul_pos h2 hrR
      exact OrderedRing.mul_pos h2r (by grind)
    have hp : 0 < (2*(r:R)+1)*remainder F A C D r := OrderedRing.mul_pos hK hrem
    have heq : 2*(r:R)*(2*(r:R)+1+d)*F r = (2*(r:R)+1)*remainder F A C D r := by
      have h := originEq r
      have h' := av r
      grind
    rw [← heq] at hp
    rcases OrderedRing.mul_pos_iff.mp hp with hp | hn
    · exact hp.2
    · exact False.elim (by grind)

/-- The actual hierarchy is deduced from first-zero and averaging principles,
    stated as hypotheses rather than axioms about any specific function. -/
theorem all_orders
    (F A C D B : Nat → R → R) (M : R → R)
    (origin : ∀ r, 0 < F r 0)
    (first_zero : ∀ r, 0 < F r 0 → (∃ t, 0 ≤ t ∧ ¬ 0 < F r t) →
      ∃ T, 0 < T ∧ F r T = 0 ∧ 0 ≤ F (r+1) T ∧
        (∀ s, 0 ≤ s → s < T → 0 < F r s))
    (average : ∀ r T, 0 < T → (∀ s, 0 ≤ s → s < T → 0 < F r s) → 0 < A r T)
    (c0 : ∀ t, 0 < t → 0 < C 0 t)
    (cmC : ∀ j t, 0 < t → 0 ≤ C j t)
    (cmB : ∀ j t, 0 < t → 0 ≤ B j t)
    (dEq : ∀ (j : Nat) t, 0 < j → (j : R) * D j t = A (j-1) t + F (j-1) t + B (j-1) t)
    (jetEq : ∀ r t, 0 < t →
      -(2*t*((r+1 : Nat) : R))*F (r+1) t + (2*(r : R)+M t)*F r t =
      C 0 t*A r t + remainder (fun i => F i t) (fun i => A i t)
        (fun i => C i t) (fun i => D i t) r) :
    ∀ r t, 0 ≤ t → 0 < F r t := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    intro t ht
    by_cases hbad : 0 < F r t
    · exact hbad
    exfalso
    obtain ⟨T, hT, hzero, hnext, hprev⟩ := first_zero r (origin r) ⟨t, ht, hbad⟩
    have hAr := average r T hT hprev
    have hFprev : ∀ i, i < r → 0 < F i T := fun i hi => ih i hi T (by grind)
    have hAprev : ∀ i, i < r → 0 < A i T := by
      intro i hi
      exact average i T hT (fun s hs _ => ih i hi s hs)
    have hDpos : ∀ j, 0 < j → j ≤ r → 0 < D j T := by
      intro j hj hjr
      have hi : j-1 < r := by omega
      exact coefficient_pos (fun i => F i T) (fun i => A i T) (fun i => B i T)
        (fun i => D i T) j hj (hFprev _ hi) (hAprev _ hi) (cmB _ _ hT) (dEq j T hj)
    exact no_first_zero T (M T) (fun i => F i T) (fun i => A i T)
      (fun i => C i T) (fun i => D i T) r hT hzero hnext hAr (c0 T hT)
      (fun i hi => by have := hFprev i hi; grind)
      (fun i hi => by have := hAprev i hi; grind)
      (fun j => cmC j T hT)
      (fun j hj hjr => by have := hDpos j hj hjr; grind) (jetEq r T hT)

#print axioms LegendrePropagation59.sumUp_nonneg
#print axioms LegendrePropagation59.sumUp_pos_first
#print axioms LegendrePropagation59.coefficient_pos
#print axioms LegendrePropagation59.remainder_nonneg
#print axioms LegendrePropagation59.no_first_zero
#print axioms LegendrePropagation59.origin_orders
#print axioms LegendrePropagation59.all_orders
end LegendrePropagation59
