import Std

namespace BridgeAgent6

-- All quantities below are integers. The shell lemma is scaled by four,
-- so the hypothesis A <= 3*c means the boundary is at most 3*c/4.
theorem quadratic_tail (A B C n u : Int)
    (ha : 0 <= A) (hd : 0 <= 2*A*n+B)
    (hp : 0 <= A*n*n+B*n+C) (hu : 0 <= u) :
    0 <= A*(n+u)*(n+u)+B*(n+u)+C := by
  have h1 := Int.mul_nonneg hd hu
  have h2 := Int.mul_nonneg (Int.mul_nonneg ha hu) hu
  have eq : A*(n+u)*(n+u)+B*(n+u)+C =
      (A*n*n+B*n+C)+(2*A*n+B)*u+A*u*u := by grind
  omega

-- Last partial shell: this is the unbounded numerical core, not a sampled
-- set of b,c,t rows. A denotes four times the maximal generator boundary.
theorem faithful_shell (c t r b A : Int)
    (hc : 0 < c) (ht : 3 <= t) (hr : 0 <= r) (hrc : r < c)
    (hb : b = c*t+r) (hA : A <= 3*c) :
    4*b*b < 4*b + 8*c*t*b - c*t*(t+1)*A +
      2*r*max 0 (4*b-(t+1)*A) := by
  have hct : 0 <= c*t := Int.mul_nonneg (by omega) (by omega)
  have hbpos : 0 < b := by
    have h := Int.mul_pos hc (show 0<t by omega)
    omega
  have hctt : 0 <= c*t*(t+1) := Int.mul_nonneg hct (by omega)
  have hbound := Int.mul_le_mul_of_nonneg_left hA hctt
  have hbound2 := Int.mul_le_mul_of_nonneg_left hA (show 0<=t+1 by omega)
  have heq : 4*b + 8*c*t*b - c*t*(t+1)*(3*c) - 4*b*b =
      4*b+c*c*t*(t-3)-4*r*r := by rw [hb]; grind
  have hlower : 4*b + 8*c*t*b - c*t*(t+1)*A - 4*b*b >=
      4*b+c*c*t*(t-3)-4*r*r := by omega
  have hextra : 0 <= 2*r*max 0 (4*b-(t+1)*A) :=
    Int.mul_nonneg (by omega) (by omega)
  have hsq : r*r < c*c := by
    have h1 := Int.mul_pos (show 0<c-r by omega) (show 0<c+r by omega)
    have he : (c-r)*(c+r)=c*c-r*r := by grind
    omega
  by_cases ht4 : 4<=t
  · have hcc : 0 <= c*c := Int.mul_nonneg (by omega) (by omega)
    have htt : 4 <= t*(t-3) := by
      have h := Int.mul_le_mul_of_nonneg_left (show 1<=t-3 by omega) (show 0<=t by omega)
      have h' : t <= t*(t-3) := by simpa using h
      omega
    have hprod := Int.mul_le_mul_of_nonneg_left htt hcc
    have he : c*c*t*(t-3)=c*c*(t*(t-3)) := by grind
    have he2 : c*c*4=4*(c*c) := by grind
    have he3 : 4*r*r=4*(r*r) := by grind
    omega
  · have ht3 : t=3 := by omega
    subst t
    have he : 4*b-(3+1)*A >= 4*r := by omega
    have hmax : max 0 (4*b-(3+1)*A) >= 4*r := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hmax (show 0<=2*r by omega)
    have hrr : 0<=r*r := Int.mul_nonneg hr hr
    have hterm : c*c*3*(3-3)=0 := by grind
    have hmnorm : 2*r*(4*r)=8*(r*r) := by grind
    have hrnorm : 4*r*r=4*(r*r) := by grind
    omega

-- Four distinct output cosets (0,+1,-1,+2) in the index >=5 case.
-- This is exactly the total capped length used in the three-run proof.
theorem capped_lengths (a b h k : Int)
    (ha : 1 <= a) (hb : 1 <= b) (hak : a+2*b=2*k+1)
    (hah : a<h) (hbh : b<h) (hh : k+2<=h) (hk : 37<=k) :
    2*(a+2*b)+1 < min h (2*max a b-1) +
      2*min h (a+b-1) + min h (2*b-1) := by omega

-- The exact noncentral union length forces nearly equal run lengths.
theorem three_run_balance (a b U : Int)
    (hU : U=a+2*b-max a b+1)
    (h1 : a+b-1<=U) (h2 : 2*b-1<=U) :
    a-b<=2 ∧ b-a<=2 := by omega

-- Center discrepancy is expressed in doubled coordinates D=2*delta.
theorem three_run_radius (r b k D : Int)
    (hk : k=r+b)
    (h2 : D+b-(2*r+1)<=4)
    (h3 : 2*r+1-b<=2) :
    3*r<=k+1 ∧ 3*(b-1)+D<=2*(k+1) := by omega

-- These cover the projected interval-union sizes in the ternary kernel.
theorem odd_projection (a b v : Int)
    (h1 : a-b<=2) (h2 : b-a<=2) (hv : v<=max a b) :
    3*v<=a+2*b+4 := by omega

theorem even_projection (a b v : Int)
    (h1 : a-b<=1) (h2 : b-a<=1) (hv : v<=max a (b+1)) :
    3*v<=a+2*b+4 := by omega

-- Unwrapped signed representatives have small enough total for no wrap.
theorem no_wrap (k : Int) (hk : 2<=k) :
    (k+1)*(k+2) < 2*(k*k+k+1) := by
  have h := Int.mul_pos (show 0<k by omega) (show 0<k-1 by omega)
  grind

-- Exact equivalence to the original conjecture, including both parities.
theorem source_rounding (m z : Nat) :
    m*(m+2)+4 <= 4*z ↔ 1+(m+1)*(m+1)/4 <= z := by
  let r := m/2
  by_cases hm : m%2=0
  · have he : m=2*r := by omega
    rw [he]
    have e1 : (2*r)*(2*r+2)=4*(r*r+r) := by grind
    have e2 : (2*r+1)*(2*r+1)=4*(r*r+r)+1 := by grind
    rw [e1,e2]
    omega
  · have he : m=2*r+1 := by omega
    rw [he]
    have e1 : (2*r+1)*(2*r+1+2)=4*(r*r+2*r)+3 := by grind
    have e2 : (2*r+1+1)*(2*r+1+1)=4*(r*r+2*r+1) := by grind
    rw [e1,e2]
    omega

-- A11's two universal fiber-payment estimates, scaled by four.
theorem saturation_baseline (a c B : Int)
    (hc : 0<=c) (hb : 4+a*a+2*a<=4*B) (hb' : a+1<=B) :
    4+(a+c)*(a+c)+2*(a+c) <= 4*B+c*c+2*B*c := by
  have h := Int.mul_nonneg (show 0<=B-a-1 by omega) hc
  have e : 4*B+c*c+2*B*c-(4+(a+c)*(a+c)+2*(a+c)) =
      (4*B-(4+a*a+2*a))+2*((B-a-1)*c) := by grind
  omega

theorem saturation_max_bin (a c B L r : Int)
    (hc : 0<=c) (hb : 4+a*a+2*a<=4*B) (hb' : a+1<=B)
    (hL : B<=L) (hr : L<=4*(r+1)) :
    4+(a+c)*(a+c)+2*(a+c) <=
      4*L+c*c+2*B*c+(L-B)*(4*r-L) := by
  have h := Int.mul_nonneg (show 0<=B-a-1 by omega) hc
  have h' := Int.mul_nonneg (show 0<=L-B by omega) (show 0<=4+4*r-L by omega)
  have e : 4*L+c*c+2*B*c+(L-B)*(4*r-L)-(4+(a+c)*(a+c)+2*(a+c)) =
      (4*B-(4+a*a+2*a))+2*((B-a-1)*c)+(L-B)*(4+4*r-L) := by grind
  omega

-- Proper-span contradiction in odd order, for a half with >=3 terms.
theorem half_span (v : Int) (hv : 3<=v) :
    4+(2*v+1)*(2*v+3) <= 6*v*(v+1) := by
  have h := Int.mul_nonneg (show 0<=v-3 by omega) (show 0<=2*v+4 by omega)
  have e : 6*v*(v+1)-(4+(2*v+1)*(2*v+3))=(v-3)*(2*v+4)+5 := by grind
  omega

theorem density_correction (u M : Int) (hu : 1<=u) (hM : 2*u*u-2<=M) :
    2*u*u+3*u<=2*M+5 := by
  have h := Int.mul_nonneg (show 0<=2*u-1 by omega) (show 0<=u-1 by omega)
  have e : (2*u-1)*(u-1)=2*u*u-3*u+1 := by grind
  omega

-- Total word-ball slack identities. Parameter u removes all parity rounding.
def wordSlack (k M b r : Int) : Int :=
    (k-1)*(M-1+r*(M+1)-(k+1)*r*(r+1))-b*(M-b)

theorem word_II_even (u : Int) :
    let k := 2*u
    wordSlack k (k*k+k+1) (u*(2*u+1)) u = -2*k := by
  dsimp [wordSlack]
  grind

theorem word_II_odd (u : Int) :
    let k := 2*u+1
    4*wordSlack k (k*k+k+1) ((2*u+1)*(u+1)) u = k*k-12*k+3 := by
  dsimp [wordSlack]
  grind

theorem word_III_odd (u : Int) :
    let k := 2*u+1
    4*wordSlack k (k*(k+2)) ((2*u+1)*(u+1)) u = -(k*k+12*k-5) := by
  dsimp [wordSlack]
  grind

theorem word_II_extra (u : Int) (hu : 1<=u) :
    let k := 2*u+1
    4*wordSlack k (k*k+k+1) ((2*u+1)*(u+1)) u - 8*(k-1)*(u-1) < 0 := by
  have h := word_II_odd u
  dsimp at h ⊢
  have he : (2*u+1)*(2*u+1)-12*(2*u+1)+3-8*(2*u+1-1)*(u-1) =
      -(12*u*u+4*u+8) := by grind
  have hpos : 0<=u*u := Int.mul_nonneg (by omega) (by omega)
  have he' : 12*u*u=12*(u*u) := by grind
  omega

#print axioms quadratic_tail
#print axioms faithful_shell
#print axioms capped_lengths
#print axioms three_run_balance
#print axioms three_run_radius
#print axioms odd_projection
#print axioms even_projection
#print axioms no_wrap
#print axioms source_rounding
#print axioms saturation_baseline
#print axioms saturation_max_bin
#print axioms half_span
#print axioms density_correction
#print axioms word_II_even
#print axioms word_II_odd
#print axioms word_III_odd
#print axioms word_II_extra
end BridgeAgent6
