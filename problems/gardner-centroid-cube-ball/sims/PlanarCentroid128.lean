import Std

namespace PlanarCentroid128

/-- The factorisation controlling the degree-six second variation. -/
theorem degreeSixIdentity (p : Rat) :
    (p+2)*(p+4)*(p+6) - (p+34)*(p-2)*(p-4) = 16*(p-1)*(14-p) := by
  grind

theorem degreeSixPositive (p : Rat) (hlo : 4 < p) (hhi : p ≤ 8) :
    (p+34)*(p-2)*(p-4) < (p+2)*(p+4)*(p+6) := by
  have h1 : 0 < p-1 := by grind
  have h2 : 0 < 14-p := by grind
  have h3 := Rat.mul_pos (show (0:Rat) < 16 by decide) h1
  have h4 := Rat.mul_pos h3 h2
  have h5 := degreeSixIdentity p
  grind

/-- For odd m >= 5 the last two Fourier factors alone suffice. -/
theorem largeModeBound (m : Nat) (hm : 5 ≤ m) :
    3*(2*m+4) < m*(2*m+1) := by
  have h := Nat.mul_le_mul_right (2*m+1) hm
  omega

/-- Algebra behind the global lower bound at 1<p<2.
    s=4m^2, x=p-1, A and B bound the two weighted quadratic terms,
    w=|a_m(p)|/p.  Analytic derivation of the premises is separate. -/
theorem lowExponentScalar (s x A B w : Rat)
    (hs : 16 ≤ s) (hx0 : 0 < x) (hx1 : x < 1)
    (hA : A ≤ 1 + 7*x/9) (hB : 1-x ≤ B)
    (hw0 : 0 ≤ w) (hw : w*(s-1) ≤ 1-x) :
    w*(s*A-(1-x)*B) < 1 := by
  have hs0 : 0 ≤ s := by grind
  have hx : 0 ≤ 1-x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hA hs0
  have h2 := Rat.mul_le_mul_of_nonneg_left hB hx
  have h3 : 0 ≤ 2*s/9-3 := by grind
  have h4 := Rat.mul_nonneg h3 (Rat.le_of_lt hx0)
  have h5 := Rat.mul_pos hx0 hx0
  have hid : (s-1)*(1+x) - (s*(1+7*x/9)-(1-x)*(1-x)) = (2*s/9-3)*x+x*x := by grind
  have h6 : s*A-(1-x)*B ≤ (s-1)*(1+x) := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_left h6 hw0
  have h8 := Rat.mul_le_mul_of_nonneg_right hw (show 0 ≤ 1+x by grind)
  have h9 : (1-x)*(1+x) < 1 := by grind
  have h10 : w*((s-1)*(1+x)) = w*(s-1)*(1+x) := by grind
  grind

/-- Recurrence for the absolute Fourier tail beyond the last sign change.
    This exact cross-multiplied one-step identity telescopes. -/
theorem tailStep (m alpha a b : Rat)
    (h : (m+alpha+1)*b = (m-alpha)*a) :
    (m+alpha)*a-(m+alpha+1)*b = 2*alpha*a := by
  grind

/-- A finite nonnegative tail has at most its initial telescoping mass;
    stated for all finite lengths, without an unproved limit operation. -/
theorem tailSum (M alpha : Rat) (t : Nat → Rat)
    (ht : ∀ j, 0 ≤ t j) (hM : 0 ≤ M) (ha : 0 ≤ alpha)
    (rec : ∀ j : Nat, (M+(j:Rat)+alpha+1)*t (j+1) = (M+(j:Rat)-alpha)*t j) :
    ∀ N : Nat, 2*alpha*((List.range N).foldl (fun s j => s+t j) 0)
      ≤ (M+alpha)*t 0 := by
  intro N
  have ident : ∀ k : Nat, 2*alpha*((List.range k).foldl (fun s j => s+t j) 0)
      = (M+alpha)*t 0-(M+(k:Rat)+alpha)*t k := by
    intro k
    induction k with
    | zero => simp <;> grind
    | succ k ih =>
      rw [List.range_succ, List.foldl_append]
      simp only [List.foldl_cons, List.foldl_nil, Rat.natCast_add, Rat.natCast_ofNat]
      have hr := rec k
      have hs := tailStep (M+(k:Rat)) alpha (t k) (t (k+1)) hr
      grind
  rw [ident N]
  have hpos : 0 ≤ M+(N:Rat)+alpha := by
    have hc : 0 ≤ (N:Rat) := Rat.natCast_nonneg
    grind
  have hprod := Rat.mul_nonneg hpos (ht N)
  grind

/-- Final scalar passage from a quadratic deficit q to the tangent bound.
    This is the exact rational factor, not a real-power lemma. -/
theorem positiveGap (x : Rat) (hx : 0 < x) : (1-x)*(1+x) < 1 := by
  have h := Rat.mul_pos hx hx
  grind

#print axioms degreeSixIdentity
#print axioms degreeSixPositive
#print axioms largeModeBound
#print axioms lowExponentScalar
#print axioms tailStep
#print axioms tailSum
#print axioms positiveGap

end PlanarCentroid128
