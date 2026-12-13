import Std
namespace BeattyOddTwoPrime118

def cut (p q a c : Int) : Int :=
  (q-1)*(a*q+c*p-2*a*c)-a*q*(p-a)-c*p*(q-c)

theorem twin_factor (p a c : Int) :
    cut p (p+2) a c = (c-a-1)*(p*(c-a)-2*a) := by
  unfold cut
  grind

theorem twin_cut (p a c : Int) (hp : 0 <= p) (ha : 0 <= a) (hap : a <= p) :
    0 <= cut p (p+2) a c := by
  rw [twin_factor]
  by_cases h : c-a <= 0
  · have h1 : c-a-1 <= 0 := by omega
    have h2 : p*(c-a) <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos hp h
    have h3 : p*(c-a)-2*a <= 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h1 h3
  · by_cases h1 : c-a=1
    · have h2 : c-a-1=0 := by omega
      rw [h2,Int.zero_mul]
      omega
    · have h2 : 2 <= c-a := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h2 hp
      exact Int.mul_nonneg (by omega) (by omega)

theorem edge_cut (p q c : Int) (hp : 0 <= p) : 0 <= cut p q 0 c := by
  have h : 0 <= c*(c-1) := by
    by_cases hc : c <= 0
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hc (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  have he : cut p q 0 c=p*(c*(c-1)) := by unfold cut; grind
  rw [he]
  exact Int.mul_nonneg hp h

theorem complement_cut (p q a c : Int) :
    cut p q (p-a) (q-c)=cut p q a c := by unfold cut; grind

-- Exact normalized decomposition, avoiding every division.
theorem cut_decompose (p q a c : Int) :
    p*q*cut p q a c =
    (q-p-2)*a*(p-a)*q*q+(q*a-p*c)*(p*q-a*q-c*p)+
    (q-1)*(q*a-p*c)*(q*a-p*c) := by unfold cut; grind

theorem square_nonneg (z : Int) : 0 <= z*z := by
  by_cases hz : 0 <= z
  · exact Int.mul_nonneg hz hz
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Complete the square to pay the absolute-value linear term.
theorem square_pay (K z B D : Int) (hK : 0 < K)
    (hD : B*B <= 4*K*D) : 0 <= D+K*z*z-B*z := by
  have hs : 0 <= (2*K*z-B)*(2*K*z-B) := square_nonneg _
  have he : 4*K*(D+K*z*z-B*z) =
      (2*K*z-B)*(2*K*z-B)+(4*K*D-B*B) := by grind
  have h4 : 0 < 4*K := by omega
  by_cases hn : 0 <= D+K*z*z-B*z
  · exact hn
  · have hl : D+K*z*z-B*z < 0 := by omega
    have hm := Int.mul_neg_of_pos_of_neg h4 hl
    omega

theorem interior_size (p a : Int) (ha : 1 <= a) (hp : a <= p-1) :
    p-1 <= a*(p-a) := by
  have h := Int.mul_nonneg (show 0 <= a-1 by omega) (show 0 <= p-a-1 by omega)
  grind

theorem gap_constant (p q a : Int) (hp : 3 <= p) (hq : p+4 <= q)
    (ha : 1 <= a) (hap : a <= p-1) :
    p*p <= 4*(q-1)*(q-p-2)*a*(p-a) := by
  have h1 := interior_size p a ha hap
  have h2 : 1 <= a*(p-a) := by omega
  have h3 : 1 <= q-p-2 := by omega
  have h4 : p <= q-1 := by omega
  have h5 : p <= 4*(q-1) := by omega
  have h6 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= 4*(q-1)*(q-p-2) by
    exact Int.mul_nonneg (by omega) (by omega))
  have h7 := Int.mul_le_mul_of_nonneg_right h3 (show 0 <= 4*(q-1) by omega)
  have h8 : 4*(q-1) <= 4*(q-1)*(q-p-2) := by grind
  have h9 := Int.mul_le_mul_of_nonneg_right h8 (show 0 <= p-1 by omega)
  have h10 : p <= 4*(p-1) := by omega
  have h11 := Int.mul_le_mul_of_nonneg_left h10 (show 0 <= p by omega)
  have h12 := Int.mul_le_mul_of_nonneg_right h4 (show 0 <= 4*(p-1) by omega)
  grind

theorem general_gap_cut (p q a c : Int) (hp : 3 <= p) (hq : p+4 <= q)
    (ha : 1 <= a) (hap : a <= p-1) (hc : 0 <= c) (hcq : c <= q) :
    0 <= cut p q a c := by
  let z := q*a-p*c
  let B := p*q
  let K := q-1
  let D := (q-p-2)*a*(p-a)*q*q
  have hK : 0 < K := by dsimp [K]; omega
  have hB : 0 < B := by exact Int.mul_pos (by omega) (by omega)
  have hD0 := gap_constant p q a hp hq ha hap
  have hD1 := Int.mul_le_mul_of_nonneg_right hD0 (square_nonneg q)
  have hD : B*B <= 4*K*D := by dsimp [B,K,D]; grind
  have hupper : p*q-a*q-c*p <= B := by
    dsimp [B]
    have h1 := Int.mul_nonneg (show 0 <= a by omega) (show 0 <= q by omega)
    have h2 := Int.mul_nonneg hc (show 0 <= p by omega)
    omega
  have hlower : -B <= p*q-a*q-c*p := by
    dsimp [B]
    have h1 := Int.mul_le_mul_of_nonneg_right (show a <= p by omega) (show 0 <= q by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right hcq (show 0 <= p by omega)
    rw [Int.mul_comm q p] at h2
    omega
  have hpay : 0 <= D+K*z*z+z*(p*q-a*q-c*p) := by
    by_cases hz : 0 <= z
    · have hs := square_pay K z B D hK hD
      have hm := Int.mul_le_mul_of_nonneg_left hlower hz
      grind
    · have hn : 0 <= -z := by omega
      have hs := square_pay K (-z) B D hK hD
      have hm := Int.mul_le_mul_of_nonneg_left hupper hn
      grind
  have hde := cut_decompose p q a c
  have hde2 : B*cut p q a c=D+K*z*z+z*(p*q-a*q-c*p) := by
    dsimp [B,D,K,z]
    grind
  by_cases hn : 0 <= cut p q a c
  · exact hn
  · have hh : cut p q a c < 0 := by omega
    have hm := Int.mul_neg_of_pos_of_neg hB hh
    omega

theorem unit_cut (p q a c : Int) (hp : 3 <= p) (_hq : p+2 <= q)
    (hgap : q=p+2 ∨ p+4<=q) (ha : 0 <= a) (hap : a <= p)
    (hc : 0 <= c) (hcq : c <= q) : 0 <= cut p q a c := by
  rcases hgap with ht|hg
  · rw [ht]; exact twin_cut p a c (by omega) ha hap
  · by_cases h0 : a=0
    · rw [h0]; exact edge_cut p q c (by omega)
    · by_cases h1 : a=p
      · have he := complement_cut p q a c
        rw [←he]
        have hz : p-a=0 := by omega
        rw [hz]; exact edge_cut p q (q-c) (by omega)
      · exact general_gap_cut p q a c hp hg (by omega) (by omega) hc hcq

-- The U=0 endpoint cut bound is the U=1/2 bound plus a nonnegative term.
theorem first_endpoint (p q a c : Int) (ha : 0 <= a) (hcq : c <= q)
    (hcut : 0 <= cut p q a c) :
    0 <= q*(a*q+c*p-2*a*c)-a*q*(p-a-1)-c*p*(q-c+1) := by
  have h := Int.mul_nonneg ha (show 0 <= q-c by omega)
  unfold cut at hcut
  grind

#print axioms twin_factor
#print axioms twin_cut
#print axioms edge_cut
#print axioms complement_cut
#print axioms cut_decompose
#print axioms square_pay
#print axioms interior_size
#print axioms gap_constant
#print axioms general_gap_cut
#print axioms unit_cut
#print axioms first_endpoint
end BeattyOddTwoPrime118
