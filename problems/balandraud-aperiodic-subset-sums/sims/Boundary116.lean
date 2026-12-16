import Std

/-! Scalar core of the superfaithful boundary estimate. The variables s,b
are integers denoting the size of the antisymmetric set and of the smaller
of a subset and its complement. No group-theoretic hypotheses are encoded
in these arithmetic lemmas. -/
namespace Boundary116

def denominator (s b : Int) : Int := (2*b+s+2)^2-8*(s+1)

theorem layer_identity (s r q t : Int) (ht : t=r*(2*s+2)+q) :
    (2*s+2)*(r*(r+1)*(2*s+2)+2*(q+2)*(r+1)-4) =
      t*(t+2*s+6)+q*(2*s-q-2) := by
  subst t
  grind

theorem layer_upper (s b q : Int) :
    (2*b-1)*(2*b-1+2*s+6)+q*(2*s-q-2) ≤ denominator s b := by
  have h : 0 ≤ (q-s+1)*(q-s+1) := by
    by_cases h : 0 ≤ q-s+1
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  unfold denominator
  grind

theorem positive_difference (s b : Int) (hs : 4 ≤ s)
    (hb : s*s-3*s+6 ≤ 2*b) :
    (s-2)*denominator s b < 4*(s+1)*b*b := by
  let u := s-4
  let v := 2*b-(s*s-3*s+6)
  have hu : 0 ≤ u := by dsimp [u]; omega
  have hv : 0 ≤ v := by dsimp [v]; omega
  have h2 := Int.mul_nonneg hu hu
  have h3 := Int.mul_nonneg h2 hu
  have h4 := Int.mul_nonneg h3 hu
  have huv := Int.mul_nonneg hu hv
  have h2v := Int.mul_nonneg h2 hv
  have hv2 := Int.mul_nonneg hv hv
  have hid : 4*(s+1)*b*b-(s-2)*denominator s b =
      u^4+3*u^3+4*u^2*v+5*u^2+14*u*v+16*u+3*v^2+36*v+68 := by
    dsimp [u,v,denominator]
    grind
  grind

theorem boundary_integer (s b q alpha : Int) (hs : 4 ≤ s)
    (hb : s*s-3*s+6 ≤ 2*b) (ha : 0 ≤ alpha)
    (hbound : 4*(s+1)*b*b ≤ alpha *
      ((2*b-1)*(2*b-1+2*s+6)+q*(2*s-q-2))) : s-1 ≤ alpha := by
  have h := layer_upper s b q
  have hpos := positive_difference s b hs hb
  have hh := Int.mul_le_mul_of_nonneg_left h ha
  by_cases hn : s-1 ≤ alpha
  · exact hn
  · have ha' : alpha ≤ s-2 := by omega
    have hd : 0 ≤ denominator s b := by
      have hb' : 0 < b := by
        have hs2 : 0 ≤ (s-4)*(s-4) := Int.mul_nonneg (by omega) (by omega)
        grind
      have hp : 0 < 4*(s+1)*b*b := by
        have hsp : 0 < 4*(s+1) := by omega
        have hspb := Int.mul_pos hsp hb'
        exact Int.mul_pos hspb hb'
      by_cases hneg : 0 ≤ denominator s b
      · exact hneg
      · have hh2 : alpha*denominator s b ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos ha (by omega)
        omega
    have hmul := Int.mul_le_mul_of_nonneg_right ha' hd
    omega

#print axioms layer_identity
#print axioms layer_upper
#print axioms positive_difference
#print axioms boundary_integer
end Boundary116
