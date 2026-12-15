import Std

/-! Independent symbolic arithmetic checks for the two scalar failures.
No external libraries or numerical root tests. The rational inequalities
certify the real inequalities by polynomial continuity and density. -/
namespace RankSix121

def H (x : Rat) : Rat := 1 - 5*x^2 - 3*x^3 + 7*x^4 + 8*x^5 + x^6

def Hom (a b : Rat) : Rat := b^6 - 5*a^2*b^4 - 3*a^3*b^3 + 7*a^4*b^2 + 8*a^5*b + a^6

theorem shifted (t : Rat) : H (1+t) = 9+55*t+123*t^2+125*t^3+62*t^4+14*t^5+t^6 := by
  unfold H
  grind

theorem hom0 (s t : Rat) : Hom t (s+2*t) = s^6+12*s^5*t+55*s^4*t^2+117*s^3*t^3+109*s^2*t^4+32*s*t^5+5*t^6 := by
  unfold Hom
  grind

theorem hom1 (s t : Rat) : Hom (s+3*t) (2*s+4*t) = 5*s^6+26*s^5*t+151*s^4*t^2+1236*s^3*t^3+4795*s^2*t^4+8082*s*t^5+4969*t^6 := by
  unfold Hom
  grind

theorem hom2 (s t : Rat) : Hom (3*s+t) (4*s+t) = 4969*s^6+10866*s^5*t+9730*s^4*t^2+4563*s^3*t^3+1183*s^2*t^4+161*s*t^5+9*t^6 := by
  unfold Hom
  grind

theorem homscale (a b : Rat) : Hom (2*a) (2*b) = 64*Hom a b := by
  unfold Hom
  grind

theorem homat1 (a : Rat) : Hom a 1 = H a := by
  unfold Hom H
  grind

private theorem monomial_nonneg (s t : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) (i j : Nat) : 0 ≤ s^i*t^j :=
  Rat.mul_nonneg (Rat.pow_nonneg hs) (Rat.pow_nonneg ht)

private theorem positiveShift (t : Rat) (ht : 0 ≤ t) : 0 ≤ H (1+t) := by
  rw [shifted]
  have h2 : 0 ≤ t^2 := Rat.pow_nonneg ht
  have h3 : 0 ≤ t^3 := Rat.pow_nonneg ht
  have h4 : 0 ≤ t^4 := Rat.pow_nonneg ht
  have h5 : 0 ≤ t^5 := Rat.pow_nonneg ht
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg ht
  grind

private theorem positive0 (s t : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) : 0 ≤ Hom t (s+2*t) := by
  rw [hom0]
  have h0 : 0 ≤ s^6 := Rat.pow_nonneg hs
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg ht
  have h1 := monomial_nonneg s t hs ht 5 1
  have h2 := monomial_nonneg s t hs ht 4 2
  have h3 := monomial_nonneg s t hs ht 3 3
  have h4 := monomial_nonneg s t hs ht 2 4
  have h5 := monomial_nonneg s t hs ht 1 5
  simp at h1 h5
  grind

private theorem positive1 (s t : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) : 0 ≤ Hom (s+3*t) (2*s+4*t) := by
  rw [hom1]
  have h0 : 0 ≤ s^6 := Rat.pow_nonneg hs
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg ht
  have h1 := monomial_nonneg s t hs ht 5 1
  have h2 := monomial_nonneg s t hs ht 4 2
  have h3 := monomial_nonneg s t hs ht 3 3
  have h4 := monomial_nonneg s t hs ht 2 4
  have h5 := monomial_nonneg s t hs ht 1 5
  simp at h1 h5
  grind

private theorem positive2 (s t : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t) : 0 ≤ Hom (3*s+t) (4*s+t) := by
  rw [hom2]
  have h0 : 0 ≤ s^6 := Rat.pow_nonneg hs
  have h6 : 0 ≤ t^6 := Rat.pow_nonneg ht
  have h1 := monomial_nonneg s t hs ht 5 1
  have h2 := monomial_nonneg s t hs ht 4 2
  have h3 := monomial_nonneg s t hs ht 3 3
  have h4 := monomial_nonneg s t hs ht 2 4
  have h5 := monomial_nonneg s t hs ht 1 5
  simp at h1 h5
  grind

theorem rankSixNonnegative (x : Rat) (hx : 0 ≤ x) : 0 ≤ H x := by
  by_cases h0 : 2*x ≤ 1
  · have hs : 0 ≤ 1-2*x := by grind
    have h := positive0 (1-2*x) x hs hx
    have he : 1-2*x+2*x = 1 := by grind
    rw [he, homat1] at h
    exact h
  by_cases h1 : 4*x ≤ 3
  · have hs : 0 ≤ 3-4*x := by grind
    have ht : 0 ≤ 2*x-1 := by grind
    have h := positive1 (3-4*x) (2*x-1) hs ht
    have ha : 3-4*x+3*(2*x-1) = 2*x := by grind
    have hb : 2*(3-4*x)+4*(2*x-1) = 2*1 := by grind
    rw [ha,hb,homscale,homat1] at h
    grind
  by_cases h2 : x ≤ 1
  · have hs : 0 ≤ 1-x := by grind
    have ht : 0 ≤ 4*x-3 := by grind
    have h := positive2 (1-x) (4*x-3) hs ht
    have ha : 3*(1-x)+(4*x-3) = x := by grind
    have hb : 4*(1-x)+(4*x-3) = 1 := by grind
    rw [ha,hb,homat1] at h
    exact h
  · have ht : 0 ≤ x-1 := by grind
    have h := positiveShift (x-1) ht
    have he : 1+(x-1) = x := by grind
    rwa [he] at h

def H4 (x : Rat) : Rat := 1-x-2*x^2+2*x^3+x^4

theorem rankFourNonnegative (x : Rat) (hx : 0 ≤ x) : 0 ≤ H4 x := by
  by_cases h : x ≤ 1
  · have he : H4 x = (x^2+x-1)^2+x*(1-x) := by unfold H4; grind
    rw [he]
    have hp : 0 ≤ (x^2+x-1)^2 := by
      by_cases hn : 0 ≤ x^2+x-1
      · exact Rat.pow_nonneg hn
      · have hh : 0 ≤ -(x^2+x-1) := by grind
        have hs : 0 ≤ (-(x^2+x-1))^2 := Rat.pow_nonneg hh
        grind
    have h1 : 0 ≤ 1-x := by grind
    have h2 := Rat.mul_nonneg hx h1
    grind
  · have ht : 0 ≤ x-1 := by grind
    let t := x-1
    have ht' : 0 ≤ t := ht
    have he : H4 x = 1+5*t+10*t^2+6*t^3+t^4 := by unfold H4 t; grind
    rw [he]
    have h2 : 0 ≤ t^2 := Rat.pow_nonneg ht'
    have h3 : 0 ≤ t^3 := Rat.pow_nonneg ht'
    have h4 : 0 ≤ t^4 := Rat.pow_nonneg ht'
    grind

#print axioms rankSixNonnegative
#print axioms rankFourNonnegative
end RankSix121
