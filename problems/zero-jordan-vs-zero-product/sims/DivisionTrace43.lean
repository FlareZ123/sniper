import Lean
open Lean.Grind

namespace DivisionTrace43

/-- The diagonal-class part of the tensor quotient, over an arbitrary
2-divisible additive abelian group. No field characteristic is assumed
by the checker; the application is a vector space in odd characteristic. -/
theorem pairSumDecomp {I V : Type} [DecidableEq I] [IntModule V]
    (P : I → I → V) (half : V → V)
    (hhalf : ∀ x, half x + half x = x)
    (hs : ∀ i j, P i j = P j i)
    (h4 : ∀ i j k l, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
      P i k + P j l = P i l + P j k)
    (a b c : I) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ v : I → V, ∀ i j, i ≠ j → P i j = v i + v j := by
  let w := half (P a b + P a c - P b c)
  let v : I → V := fun i => if i = a then w else P a i - w
  have hw : w + w = P a b + P a c - P b c := hhalf _
  have hvA : v a = w := by simp [v]
  have hvB : v b = P a b - w := by simp [v, Ne.symm hab]
  have hvC : v c = P a c - w := by simp [v, Ne.symm hac]
  have hbase : P b c = v b + v c := by grind
  have hA (i : I) (hi : i ≠ a) : P a i = v a + v i := by
    have hv : v i = P a i - w := by simp [v, hi]
    grind
  have hB (i : I) (hia : i ≠ a) (hib : i ≠ b) : P b i = v b + v i := by
    by_cases hic : i = c
    · subst i; exact hbase
    · have h := h4 b a i c (Ne.symm hab) (Ne.symm hib) hbc (Ne.symm hia) hac hic
      have hv : v i = P a i - w := by simp [v, hia]
      grind
  have hC (i : I) (hia : i ≠ a) (hic : i ≠ c) : P c i = v c + v i := by
    by_cases hib : i = b
    · subst i; have h := hs c b; grind
    · have h := h4 c a i b (Ne.symm hac) (Ne.symm hic) (Ne.symm hbc) (Ne.symm hia) hab hib
      have hv : v i = P a i - w := by simp [v, hia]
      have h' := hs c b
      grind
  refine ⟨v, ?_⟩
  intro i j hij
  by_cases hia : i = a
  · subst i; exact hA j (Ne.symm hij)
  by_cases hja : j = a
  · subst j; have h := hA i hia; have h' := hs i a; grind
  by_cases hib : i = b
  · subst i; exact hB j hja (Ne.symm hij)
  by_cases hjb : j = b
  · subst j; have h := hB i hia hib; have h' := hs i b; grind
  by_cases hic : i = c
  · subst i; exact hC j hja (Ne.symm hij)
  by_cases hjc : j = c
  · subst j; have h := hC i hia hic; have h' := hs i c; grind
  have h := h4 i a j b hia hij hib (Ne.symm hja) hab hjb
  have h' := hB i hia hib
  have h'' := hA j hja
  have h''' := hA b (Ne.symm hab)
  have hs' := hs i b
  grind

/-- A nonzero anticommuting factor is half an additive commutator.
This uses the actual noncommutative ring multiplication. -/
theorem antiCommutator {R : Type} [Ring R] (x y z : R)
    (hyz : y*z = 1) (hzy : z*y = 1) (hanti : x*y + y*x = 0) :
    (x*y)*z - z*(x*y) = x+x := by
  have hxy : x*y = -(y*x) := by grind
  have hzxy : z*(x*y) = -x := by
    rw [hxy, Ring.mul_neg, ← Semiring.mul_assoc, hzy, Semiring.one_mul]
  rw [Semiring.mul_assoc x y z, hyz, Semiring.mul_one, hzxy,
      AddCommGroup.sub_eq_add_neg, AddCommGroup.neg_neg]

/-- Odd powers retain anticommutation. The even two-step identity is
formulated without any assumption of commutativity. -/
theorem antiOddStep {R : Type} [Ring R] (x y a : R)
    (hxy : y*x = -(x*y)) (hya : y*a = -(a*y)) :
    y*(a*x*x) = -((a*x*x)*y) := by
  rw [← Semiring.mul_assoc y (a*x) x, ← Semiring.mul_assoc y a x,
    hya, Ring.neg_mul, Semiring.mul_assoc a y x, hxy, Ring.mul_neg,
    AddCommGroup.neg_neg, ← Semiring.mul_assoc a x y,
    Semiring.mul_assoc (a*x) y x, hxy, Ring.mul_neg, ← Semiring.mul_assoc]

/-- Normalized trace compatibility in a field, after removing a fixed
p-power from the stage degrees. Multiplicity and reduced degrees are
interpreted as field elements, so the lemma includes positive characteristic. -/
theorem normalizedTrace {K : Type} [Field K] (n r t : K)
    (hr : r ≠ 0) : (r*t)/(r*n) = t/n := by
  rw [Field.div_eq_mul_inv, Field.div_eq_mul_inv, Field.inv_mul]
  have h := Field.mul_inv_cancel hr
  grind

/-- A trace-like functional and a separating functional have a nonzero
alternating bilinear evaluation; this contradicts factorization through a
commutative product. -/
theorem traceObstruction {K : Type} [Field K] (tx ty gx gy : K)
    (htx : tx ≠ 0) (hgx : gx = 0) (hgy : gy = 1) : tx*gy ≠ ty*gx := by
  rw [hgx, hgy, Semiring.mul_one, Semiring.mul_zero]
  exact htx

/-- The cocycle carry identity for the cyclic crossed product. -/
theorem carryAssoc (a b c m : Nat) (hm : 0 < m) :
    (a+b)/m + ((a+b)%m+c)/m = (a+b+c)/m := by
  have h := Nat.mod_add_div (a+b) m
  have h' := Nat.mod_add_div ((a+b)%m+c) m
  have h'' : (a+b+c) = ((a+b)%m+c)%m + m*((a+b)/m + ((a+b)%m+c)/m) := by
    rw [Nat.mul_add]
    omega
  have hlt : ((a+b)%m+c)%m < m := Nat.mod_lt _ hm

  rw [h'', Nat.add_mul_div_left _ _ hm, Nat.div_eq_of_lt hlt, Nat.zero_add]

#print axioms pairSumDecomp
#print axioms antiCommutator
#print axioms antiOddStep
#print axioms normalizedTrace
#print axioms traceObstruction
#print axioms carryAssoc

end DivisionTrace43
