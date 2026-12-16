import Std

namespace LowGenus

theorem one_large (d v : Int) (hd : 23 <= d) (hv : 5 <= v)
    (hfit : v + 2 <= d) :
    0 < 2*(v-4)*(d-1)-v*(v+1) := by
  by_cases hv9 : 9 <= v
  · have h1 := Int.mul_nonneg (by omega : 0 <= v-4) (by omega : 0 <= d-v-2)
    have h2 := Int.mul_pos (by omega : 0 < v+1) (by omega : 0 < v-8)
    have he : 2*(v-4)*(d-1)-v*(v+1) =
        2*((v-4)*(d-v-2))+(v+1)*(v-8) := by grind
    omega
  · have hc : v=5 ∨ v=6 ∨ v=7 ∨ v=8 := by omega
    rcases hc with h|h|h|h <;> subst v <;> omega

theorem two_large (d v s : Int) (hd : 23 <= d) (hv : 4 <= v)
    (hs : 1 <= s) (hfit : d=2+v+s) :
    0 < v*(v-10)+(3*v-8)*s := by
  have h1 := Int.mul_pos (by omega : 0 < v) (by omega : 0 < d-12)
  have h2 := Int.mul_nonneg (by omega : 0 <= 2*(v-4)) (by omega : 0<=s)
  have he : v*(v-10)+(3*v-8)*s = v*(d-12)+2*(v-4)*s := by grind
  omega

theorem both_large (d u v s : Int) (hd : 23 <= d)
    (hu : 3 <= u) (hv : 3 <= v) (hs : 1 <= s) (hfit : d=u+v+s) :
    0 < u*v*(u+v+6*s-14)-8*s*(u+v) := by
  have huv := Int.mul_nonneg (by omega : 0 <= u-3) (by omega : 0<=v-3)
  have hu' : 0 <= u-3 := by omega
  have hv' : 0 <= v-3 := by omega
  have hc : 0 <= 2*u*v-3*(u+v) := by grind
  have hcs := Int.mul_nonneg (by omega : 0<=s) hc
  have huvpos := Int.mul_pos (by omega : 0<u) (by omega : 0<v)
  have ht := Int.mul_pos huvpos (by omega : 0 < 2*d+u+v-42)
  have he : 3*(u*v*(u+v+6*s-14)-8*s*(u+v)) =
      u*v*(2*d+u+v-42)+8*s*(2*u*v-3*(u+v)) := by grind
  have h8 : 0 <= 8*s*(2*u*v-3*(u+v)) :=
    Int.mul_nonneg (by omega : 0 <= 8*s) hc
  have hsum : 0 < u*v*(2*d+u+v-42)+8*s*(2*u*v-3*(u+v)) := by omega
  rw [← he] at hsum
  omega

theorem two_three (d : Int) (hd : 23 <= d) :
    0 < 3*(d-4)+2*(2*d-5)-6*d := by omega

theorem separate_upper (h d c : Int) (hc : c < h) :
    d*h+1 < (d+1)*h+1-c := by grind

theorem separate_lower (h d : Int) (hd : d < h) :
    (d-1)*h+1 < d*h+1-d := by grind

theorem lex_weight (d v m l L x X : Int)
    (hv : 0 <= v) (hm : 1 <= m) (hd : v*(m-1) < d)
    (hl : 0 <= l) (hL : l < L) (hx : 0 <= x) (hX : X <= m-1) :
    d*l-v*x < d*L-v*X := by
  have h0 := Int.mul_nonneg hv hx
  have h1 := Int.mul_nonneg hv (by omega : 0 <= (m-1)-X)
  have h2 := Int.mul_nonneg (by omega : 0 <= L-l-1) (by
    have hm := Int.mul_nonneg hv (by omega : 0 <= m-1)
    omega : 0 <= d)
  grind

#print axioms one_large
#print axioms two_large
#print axioms both_large
#print axioms two_three
#print axioms separate_upper
#print axioms separate_lower
#print axioms lex_weight

end LowGenus
