import Std

/- Scalar and rational-arithmetic verification for prime gates in the odd
   two-law near-triple family. Prime cancellation is an explicit hypothesis,
   i.e. the ordinary integral prime property. The analytic moment transform
   and the common-tail inequality are not formalized in this file. -/
namespace DesaiPrimeGatesAgent2
open scoped Rat

 def PrimeCancel (p : Int) : Prop :=
  1 < p ∧ ∀ a b : Int, p ∣ a * b → p ∣ a ∨ p ∣ b

 def IsLocal (p : Int) (x : Rat) : Prop :=
  ∃ a b : Int, b ≠ 0 ∧ ¬ p ∣ b ∧ x = a /. b

 theorem local_add (p : Int) (hp : PrimeCancel p) (x y : Rat)
    (hx : IsLocal p x) (hy : IsLocal p y) : IsLocal p (x+y) := by
  obtain ⟨a,b,hb,hpb,rfl⟩ := hx
  obtain ⟨c,d,hd,hpd,rfl⟩ := hy
  refine ⟨a*d+c*b,b*d,Int.mul_ne_zero hb hd,?_,?_⟩
  · intro h
    exact (hp.2 b d h).elim hpb hpd
  · exact Rat.divInt_add_divInt a c hb hd

 theorem local_zero (p : Int) (hp : PrimeCancel p) : IsLocal p 0 := by
  refine ⟨0,1,by decide,?_,by simp⟩
  intro h
  have := Int.le_of_dvd (by decide : (0:Int)<1) h
  have := hp.1
  omega

 theorem local_sum (p : Int) (hp : PrimeCancel p) (xs : List Rat)
    (h : ∀ x ∈ xs, IsLocal p x) : IsLocal p xs.sum := by
  induction xs with
  | nil => exact local_zero p hp
  | cons a xs ih =>
    rw [List.sum_cons]
    apply local_add p hp
    · exact h a (by simp)
    · exact ih (fun x hx => h x (by simp [hx]))

 theorem fraction_gate (p c : Int) (hp : PrimeCancel p)
    (h : IsLocal p (c /. p)) : p ∣ c := by
  obtain ⟨a,b,hb,hpb,heq⟩ := h
  have hp0 : p ≠ 0 := by have := hp.1; omega
  have he := (Rat.divInt_eq_divInt_iff hp0 hb).1 heq
  have hd : p ∣ c*b := by
    rw [he]
    exact Int.dvd_mul_left a p
  exact (hp.2 c b hd).resolve_right hpb

 theorem isolated_sum_gate (p c : Int) (hp : PrimeCancel p) (xs : List Rat)
    (hl : ∀ x ∈ xs, IsLocal p x)
    (heq : c /. p + xs.sum = 0) : p ∣ c := by
  apply fraction_gate p c hp
  have hsum := local_sum p hp xs hl
  obtain ⟨a,b,hb,hpb,hs⟩ := hsum
  refine ⟨-a,b,hb,hpb,?_⟩
  have he : c /. p + xs.sum = (-xs.sum) + xs.sum := by
    rw [heq, Rat.add_comm (-xs.sum) xs.sum, Rat.add_neg_cancel]
  have hf : c /. p = -xs.sum := by
    apply Rat.add_left_cancel xs.sum
    simpa only [Rat.add_comm xs.sum] using he
  rw [hf, hs, Rat.neg_divInt]

 theorem scaled_fraction_local (p c k g b t : Int)
    (hg : g ≠ 0) (hb : b ≠ 0) (hpb : ¬ p ∣ b) (hk : k = g*t) :
    IsLocal p ((k:Rat) * (c /. (g*b))) := by
  refine ⟨t*c,b,hb,hpb,?_⟩
  have hk' : (k : Rat) = k /. 1 := by simpa using (Rat.num_divInt_den (k : Rat)).symm
  rw [hk', Rat.divInt_mul_divInt, hk]
  have he : g*t*c = g*(t*c) := by grind
  rw [he]
  simpa using Rat.divInt_mul_left (n := t*c) (d := b) hg

 def pa (L e : Int) : Int := L*(L+1)*(L+e+3)
 def pb (L e : Int) : Int := (L+2)^2*(L+e)
 def top (L e h : Int) : Int := 3*L+e+h+3
 def r0 (e h : Int) : Int := (3*e+1)*(e+h+3)-12*e

 theorem product_difference (L e : Int) : pa L e - pb L e = -(3*e+1)*L-4*e := by
  unfold pa pb
  grind

 theorem top_identity (L e h : Int) :
    3*(pa L e-pb L e) = -(3*e+1)*top L e h+r0 e h := by
  rw [product_difference]
  unfold top r0
  grind

 theorem r0_positive (e h : Int) (he : 2 ≤ e) (hh : 0 ≤ h) : 0 < r0 e h := by
  unfold r0
  have h1 := Int.mul_nonneg (by omega : 0 ≤ e-2) (by omega : 0 ≤ 3*e)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ 3*e+1) hh
  grind

 theorem top_gate (p L e h common : Int) (hp : PrimeCancel p)
    (hn : p ∣ top L e h) (hd : p ∣ common*(pa L e-pb L e)) :
    p ∣ common ∨ p ∣ r0 e h := by
  rcases hp.2 common (pa L e-pb L e) hd with hc | hr
  · exact Or.inl hc
  · right
    obtain ⟨k,hk⟩ := hn
    obtain ⟨j,hj⟩ := hr
    refine ⟨3*j+(3*e+1)*k,?_⟩
    have he := top_identity L e h
    rw [hk,hj] at he
    grind

 theorem top_exclusion (L e h common : Int) (hp : PrimeCancel (top L e h))
    (he : 2 ≤ e) (hh : 0 ≤ h) (hr : r0 e h < top L e h)
    (hc : ¬ top L e h ∣ common) :
    ¬ top L e h ∣ common*(pa L e-pb L e) := by
  intro hd
  have hdiv := (top_gate (top L e h) L e h common hp (by simp) hd).resolve_left hc
  exact (Int.not_le.mpr hr) (Int.le_of_dvd (r0_positive e h he hh) hdiv)

 theorem ratio_bound (k : Nat) :
    152*(12*(k+8)+7)*3^(k+8) ≤ 375*5^(k+8) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have ht : 3*(12*(k+1+8)+7) ≤ 5*(12*(k+8)+7) := by omega
    have h1 := Nat.mul_le_mul_right (152*3^(k+8)) ht
    have h2 := Nat.mul_le_mul_right 5 ih
    rw [show k+1+8=k+8+1 by omega, Nat.pow_succ, Nat.pow_succ] at *
    grind

 -- A and X are the positive numerator and denominator-minus-numerator
 -- of the A71 geometric envelope. This proves the precise comparison
 -- used for the top-prime obstruction without a floating approximation.
 theorem envelope_implies_top (L e h C A X : Int)
    (he : 2 ≤ e) (hh : 0 ≤ h) (hhC : h ≤ C)
    (hA : 0 < A) (hX : 0 ≤ X)
    (hbound : 4*(3*e+1)*A ≤ 3*X)
    (henv : (2*e+6+C)*X < 4*(L+1)*A) : r0 e h < top L e h := by
  have hb : 0 ≤ e+h+3 := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show e+h+3 ≤ 2*e+6+C by omega) hX
  have h2 := Int.mul_le_mul_of_nonneg_left hbound hb
  have h3 : ((e+h+3)*(3*e+1))*(4*A) < (3*(L+1))*(4*A) := by grind
  have h4 := Int.lt_of_mul_lt_mul_right h3 (show 0 ≤ 4*A by omega)
  unfold r0 top
  grind

end DesaiPrimeGatesAgent2

#print axioms DesaiPrimeGatesAgent2.local_add
#print axioms DesaiPrimeGatesAgent2.local_sum
#print axioms DesaiPrimeGatesAgent2.fraction_gate
#print axioms DesaiPrimeGatesAgent2.isolated_sum_gate
#print axioms DesaiPrimeGatesAgent2.scaled_fraction_local
#print axioms DesaiPrimeGatesAgent2.product_difference
#print axioms DesaiPrimeGatesAgent2.top_identity
#print axioms DesaiPrimeGatesAgent2.r0_positive
#print axioms DesaiPrimeGatesAgent2.top_gate
#print axioms DesaiPrimeGatesAgent2.top_exclusion
#print axioms DesaiPrimeGatesAgent2.ratio_bound
#print axioms DesaiPrimeGatesAgent2.envelope_implies_top
