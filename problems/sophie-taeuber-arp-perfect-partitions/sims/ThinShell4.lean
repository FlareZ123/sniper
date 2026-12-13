import Std

namespace ThinShell4

-- Five consecutive increasing side lengths violate equiangular closure.
theorem five_increasing_impossible (a b c d e : Int)
    (hc : a-d = -(b-e)) (h1 : a<b) (h2 : b<c)
    (h3 : c<d) (h4 : d<e) : False := by omega

-- Long-side incidence ledger: F = boundary followers, v = H splits,
-- t = full-span interior neighbors, I = internal long sides.
theorem incidence_gate (b q F v t I N : Nat)
    (hlo : b+2*q+F <= I+6+v) (hhi : I+2*v+t <= 3*q)
    (hn : N <= t+v+F) : b+N <= q+6 := by omega

theorem incidence_strong (b q F v t I : Nat)
    (hlo : b+2*q+F <= I+6+v) (hhi : I+2*v+t <= 3*q) :
    b+F+v+t <= q+6 := by omega

theorem small_q_excluded (b q N : Nat) (hq : q<=2) (hb : b>=6)
    (hpos : 0<q -> 7<=b) (hn : 2<=N) (hi : b+N<=q+6) : False := by omega

theorem diamond_gate (F v t : Nat) (ht : 2<=t)
    (h : 7+F+v+t<=3+6) : t=2 /\ F=0 /\ v=0 := by omega

-- From strict gap ordering and area proximity, parent lengths must increase.
theorem singleton_order (S s d e D E : Int)
    (hS : 0<S) (he : 0<e) (hgap : e<d)
    (hgate : D+2*E<2*S)
    (harea : 2*S*d-2*s*e<=D+2*E) : S<s := by
  by_cases hn : S<s
  · exact hn
  · exfalso
    have hse : s<=S := by omega
    have hmul1 : S*(e+1)<=S*d := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    have hmul2 : s*e<=S*e := Int.mul_le_mul_of_nonneg_right hse (by omega)
    rw [Int.mul_add, Int.mul_one] at hmul1
    rw [Int.mul_assoc, Int.mul_assoc] at harea
    omega

-- Integer transverse widths cannot differ by less than one unit.
theorem width_equal (ell w u : Int) (hl : 0<ell)
    (hlo : -(2*ell)<2*ell*(w-u)) (hhi : 2*ell*(w-u)<2*ell) : w=u := by
  by_cases h : w=u
  · exact h
  · have hpos : 0<2*ell := by omega
    by_cases hw : w<u
    · have h := Int.mul_le_mul_of_nonneg_left (show w-u<= -1 by omega) (show 0<=2*ell by omega)
      rw [Int.mul_neg, Int.mul_one] at h
      omega
    · have h := Int.mul_le_mul_of_nonneg_left (show 1<=w-u by omega) (show 0<=2*ell by omega)
      rw [Int.mul_one] at h
      omega

-- Equal-width same-orientation clips: one of the two short sides is small.
theorem small_square (p q D : Int) (hp : 0<p) (hpq : p<q)
    (h : q*q-p*p<=D) : p<=D := by
  have h1 : p+q<=(q-p)*(q+p) := by
    have h' := Int.mul_le_mul_of_nonneg_right (show 1<=q-p by omega) (show 0<=q+p by omega)
    simpa [Int.add_comm] using h'
  have hid : (q-p)*(q+p)=q*q-p*p := by
    rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm p q]
    omega
  rw [hid] at h1
  omega

-- Mixed orientations have error terms of opposite signs.
theorem mixed_gap (w c u : Int) (hw : 0<w) (hc : 0<c)
    (hcw : c<w) (hu : 0<u) : 2*w<=u*u+c*(2*w-c) := by
  have hprod := Int.mul_nonneg (show 0<=c-1 by omega) (show 0<=2*w-c-1 by omega)
  have hid : (c-1)*(2*w-c-1)=c*(2*w-c)-2*w+1 := by
    rw [Int.sub_mul, Int.one_mul, Int.mul_sub, Int.mul_one]
    omega
  rw [hid] at hprod
  have hu2 := Int.mul_le_mul_of_nonneg_right (show 1<=u by omega) (show 0<=u by omega)
  rw [Int.one_mul] at hu2
  omega

-- Divisor identity when a shortened transverse side has length s.
theorem short_side_factor (K L w s : Int)
    (h : K=2*L*w-(w-s)*(w-s)) : K+s*s=w*(2*L-w+2*s) := by
  rw [h]
  grind

-- A long common side dominates the total clipping error.
theorem long_gap (A W D ell : Int) (hW : 1<=W) (hD : 0<=D)
    (hA : 100*W*(D+300*W*W)<A) (hl : A<=24*W*(ell+12*W)) :
    D+288*W*W<2*ell := by
  by_cases hn : D+288*W*W<2*ell
  · exact hn
  · exfalso
    have h : 2*ell<=D+288*W*W := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left h (show 0<=12*W by omega)
    have hid : 12*W*(2*ell)=24*W*ell := by grind
    rw [hid] at hmul
    have hW2 : 0<=W*W := Int.mul_nonneg (by omega) (by omega)
    have hW3 : W*W<=W*(W*W) := by
      have h' := Int.mul_le_mul_of_nonneg_right hW hW2
      simpa using h'
    have hWD : 0<=W*D := Int.mul_nonneg (by omega) hD
    simp only [Int.mul_add, Int.mul_assoc] at hA hl hmul
    have h300 : W*(300*(W*W))=300*(W*(W*W)) := by grind
    have h288 : W*(288*(W*W))=288*(W*(W*W)) := by grind
    have h12 : W*(12*W)=12*(W*W) := by grind
    rw [h300] at hA
    rw [h288] at hmul
    rw [h12] at hl
    omega

#print axioms five_increasing_impossible
#print axioms incidence_gate
#print axioms incidence_strong
#print axioms small_q_excluded
#print axioms diamond_gate
#print axioms singleton_order
#print axioms width_equal
#print axioms small_square
#print axioms mixed_gap
#print axioms short_side_factor
#print axioms long_gap
end ThinShell4
