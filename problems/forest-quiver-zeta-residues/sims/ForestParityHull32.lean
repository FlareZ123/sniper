import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- At a 2r-character, ordinary nonsink hull blocks consume two quanta.
-- At most two source-containing blocks consume one instead.
theorem mass_charge (W r h s : Int) (hr : 0 < r) (hs : s <= 2)
    (hw : (2*(h-1)-s)*r <= W) : 2*r*(h-1) <= W+2*r := by
  have t := Int.mul_nonneg (show 0 <= 2-s by omega) (show 0 <= r by omega)
  grind

-- Scalar majorant for the u <= 4 terminal geometric weight:
-- u*b + (b+1)/(ell-1) < 1, for b < 1/4 - 1/(2f).
-- The following rational-cleared inequalities encode the bound.
theorem four_scales_impossible (f ell u : Int) (hf : 5 <= f)
    (he : 2*f+1 <= ell) (hu : 1 <= u) (hu4 : u <= 4) :
    u*(f-2)*(ell-1)+(5*f-2) < 4*f*(ell-1) := by
  have a := Int.mul_nonneg (show 0 <= 4-u by omega) (show 0 <= f-2 by omega)
  have b := Int.mul_nonneg (show 0 <= (4-u)*(f-2) by grind) (show 0 <= ell-1 by omega)
  have c := Int.mul_nonneg (show 0 <= ell-1-2*f by omega) (show 0 <= (8:Int) by decide)
  grind

-- The first four nonterminal terms are less than 1-3/(2f).
-- If C is the uniform tail cap, the remaining mass is at most
-- C/(ell^4*(ell-1)). This clears the final necessary inequality.
theorem quartic_charge (f ell C : Int) (hf : 5 <= f)
    (he : 2*f+1 <= ell) (hc : 3*ell^4*(ell-1) < 2*f*C) :
    3*ell^4 < C := by
  have a : 0 <= ell := by omega
  have b := Int.mul_nonneg a a
  have c := Int.mul_nonneg (show 0 <= ell^2 by grind) (show 0 <= ell^2 by grind)
  have d := Int.mul_nonneg (show 0 <= 3*ell^4 by grind) (show 0 <= ell-1-2*f by omega)
  by_cases hn : 3*ell^4 < C
  · exact hn
  · have e := Int.mul_nonneg (show 0 <= 2*f by omega) (show 0 <= 3*ell^4-C by omega)
    grind

theorem quartic_monotone (f ell C : Int) (hf : 5 <= f)
    (he : 2*f+1 <= ell) (hc : 3*ell^4 < C) : 3*(2*f+1)^4 < C := by
  have a := Int.mul_nonneg (show 0 <= ell-(2*f+1) by omega) (show 0 <= ell+(2*f+1) by omega)
  have b : 0 <= ell^2-(2*f+1)^2 := by grind
  have c1 := Int.mul_nonneg (show 0 <= ell by omega) (show 0 <= ell by omega)
  have c2 := Int.mul_nonneg (show 0 <= 2*f+1 by omega) (show 0 <= 2*f+1 by omega)
  have c : 0 <= ell^2+(2*f+1)^2 := by grind
  have d := Int.mul_nonneg b c
  grind

-- Unbounded short-arm threshold for the two single inner runs.
theorem single_K (f m N : Int) (hf : 5 <= f) (hm : m <= 64*f^3)
    (hN : 3*(2*f+1)^4-m <= N) : 5*(f*m+4*m+10) <= 12*N := by
  have a := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f by omega)
  have b : 0 <= f^2 := by grind
  have c := Int.mul_nonneg b (show 0 <= f by omega)
  have d : 0 <= f^3 := by grind
  have e := Int.mul_nonneg d (show 0 <= 256*f-896 by omega)
  have g := Int.mul_nonneg (show 0 <= 5*f+32 by omega) (show 0 <= 64*f^3-m by omega)
  have ident : 12*N-5*(f*m+4*m+10) =
      f^3*(256*f-896)+864*f^2+288*f-14 +
      (5*f+32)*(64*f^3-m)+12*(N-(3*(2*f+1)^4-m)) := by grind
  grind

theorem single_range (f m N : Int) (hf : 5 <= f) (hm : m <= 64*f^3)
    (hN : 3*(2*f+1)^4-m <= N) : 2*m+4 <= N := by
  have a := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f by omega)
  have b : 0 <= f^2 := by grind
  have c := Int.mul_nonneg b (show 0 <= f by omega)
  have d : 0 <= f^3 := by grind
  have e := Int.mul_nonneg d (show 0 <= 48*f-96 by omega)
  have ident : 3*(2*f+1)^4-3*64*f^3-4 =
      f^3*(48*f-96)+72*f^2+24*f-1 := by grind
  grind

theorem fifth_power : (5:Nat)^5*2^12 < 27^5 := by decide

-- For the longer inner arm, use C > 48 f^4 and m <= 24 Q f^3.
theorem quartic_lower (f : Int) (hf : 5 <= f) : 48*f^4 < 3*(2*f+1)^4 := by
  have a := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f by omega)
  have b : 0 <= f^2 := by grind
  have c := Int.mul_nonneg b (show 0 <= f by omega)
  grind

theorem long_range (q f m N : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : m <= 24*q*f^3) (hN : 48*f^4-q-m+1 <= N) :
    q+m < N /\ 2*m+2*q-2 <= N /\ 2*q+m <= N /\ q+m+7 <= N := by
  have a := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f by omega)
  have b : 0 <= f^2 := by grind
  have c := Int.mul_nonneg b (show 0 <= f by omega)
  have d : 0 <= f^3 := by grind
  have e := Int.mul_nonneg d (show 0 <= 12*f-24*q by omega)
  have g : m <= 12*f^4 := by grind
  have h := Int.mul_nonneg d (show 0 <= f-1 by omega)
  have i : f^3 <= f^4 := by grind
  have j := Int.mul_nonneg b (show 0 <= f-1 by omega)
  have k : f^2 <= f^3 := by grind
  have l := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f-1 by omega)
  have o : f <= f^2 := by grind
  have z : f <= f^4 := by omega
  omega

theorem long_K (q f m N D : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : m <= 24*q*f^3) (hN : 48*f^4-q-m+1 <= N)
    (hD : D <= q+m-1) : 3*q+m+3+(f+2*q)*D-(2*q-1)*N <= -4 := by
  have a := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f by omega)
  have b : 0 <= f^2 := by grind
  have c := Int.mul_nonneg b (show 0 <= f by omega)
  have d : 0 <= f^3 := by grind
  have e := Int.mul_nonneg d (show 0 <= q by omega)
  have h := Int.mul_nonneg (show 0 <= 2*f-4*q by omega) (show 0 <= 24*q*f^3 by grind)
  have j := Int.mul_nonneg (show 0 <= f+4*q by omega) (show 0 <= 24*q*f^3-m by omega)
  have k := Int.mul_nonneg (show 0 <= 2*q-1 by omega) (show 0 <= N-(48*f^4-q-m+1) by omega)
  have l := Int.mul_nonneg (show 0 <= f+2*q by omega) (show 0 <= q+m-1-D by omega)
  have n := Int.mul_nonneg (show 0 <= q by omega) (show 0 <= f-2*q by omega)
  have o := Int.mul_nonneg d (show 0 <= f-1 by omega)
  have p := Int.mul_nonneg b (show 0 <= f-1 by omega)
  have r := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f-1 by omega)
  have f4 : f^2 <= f^4 := by grind
  have fq : f*q <= f^2 := by
    have t := Int.mul_nonneg (show 0 <= f by omega) (show 0 <= f-q by omega)
    grind
  have fq2 : q <= f^4 := by
    have t : f <= f^2 := by grind
    omega
  have v := Int.mul_nonneg (show 0 <= q-3 by omega) (show 0 <= 24*f^4 by grind)
  have main : 3*q+m+3+(f+2*q)*D-(2*q-1)*N <=
      -24*(q-2)*f^4 + 3*q+3+3*f*q := by grind
  grind

theorem long_G (q f m N k : Int) (hq : 3 <= q) (hf : 2*q+3 <= f)
    (hm : 1 <= m) (hm' : m <= 24*q*f^3) (hN : 48*f^4-q-m+1 <= N)
    (hk : k <= q) : (f+2*q+1)*k+2-(2*q-1)*N <= -4 := by
  have h := long_K q f m N (q+m-1) hq hf hm' hN (by omega)
  have a := Int.mul_nonneg (show 0 <= f+2*q+1 by omega) (show 0 <= q-k by omega)
  have b := Int.mul_nonneg (show 0 <= f+2*q by omega) (show 0 <= m-1 by omega)
  grind

#print axioms mass_charge
#print axioms four_scales_impossible
#print axioms quartic_charge
#print axioms quartic_monotone
#print axioms single_K
#print axioms single_range
#print axioms fifth_power
#print axioms quartic_lower
#print axioms long_range
#print axioms long_K
#print axioms long_G
