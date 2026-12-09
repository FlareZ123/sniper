import Std

/- Scalar algebra underlying the pentagon constructions and obstruction.
   The planar topology and real geometry are proved in the manuscript. -/
namespace Pentagon100

-- The three quadrilateral equalities force the boundary cut and the seam gaps.
theorem star_gaps (a b c d e x y t u v sA sB sC sD sE : Rat)
    (ha : a = sA+sB) (hb : b = sB+sC) (hc : c = sC+sD)
    (hd : d = sD+sE) (he : e = sE+sA)
    (hxy : x+y=e) (h1 : u-t=a-x) (h2 : v-u=c-b)
    (h3 : v-t=d-y) : x=sA ∧ y=sE ∧ u=t+sB ∧ v=t+sD := by
  grind

-- Eliminating the two linear equations for the distances gives the Gram coordinates.
theorem gram_coordinates (a b c r s t l m det a1 a2 b1 b2 : Rat)
    (hd : det = a*c-b*b) (hn : det ≠ 0)
    (h1 : a*l+b*m=(a-r*r)/2-t*r)
    (h2 : b*l+c*m=(c-s*s)/2-t*s)
    (ha1 : det*a1=c*((a-r*r)/2)-b*((c-s*s)/2))
    (ha2 : det*a2=a*((c-s*s)/2)-b*((a-r*r)/2))
    (hb1 : det*b1=c*r-b*s) (hb2 : det*b2=a*s-b*r) :
    det*(l-(a1-t*b1))=0 ∧ det*(m-(a2-t*b2))=0 := by
  constructor <;> grind

-- Squared norm equation for the affine Gram solution.
theorem star_polynomial (a b c l m a1 a2 b1 b2 t C2 C1 C0 : Rat)
    (h1 : l=a1-t*b1) (h2 : m=a2-t*b2)
    (hn : t*t=a*l*l+2*b*l*m+c*m*m)
    (hC2 : C2=1-(a*b1*b1+2*b*b1*b2+c*b2*b2))
    (hC1 : C1=2*(a*a1*b1+b*(a1*b2+a2*b1)+c*a2*b2))
    (hC0 : C0=-(a*a1*a1+2*b*a1*a2+c*a2*a2)) :
    C2*t*t+C1*t+C0=0 := by grind

-- These rational interval bounds exclude the second asymmetric star.
theorem star2_no_root (a2 b2 t m C2 C1 C0 : Rat)
    (ht : 0 < t) (hm : 0 < m) (h : m = a2-t*b2)
    (ha : a2 < 9/100) (hb : 19/100 < b2)
    (hc2 : C2 < 6/100) (hc1 : C1 < 135/100) (hc0 : C0 < -9/10) :
    C2*t*t+C1*t+C0 < 0 := by
  have hp : (b2-19/100)*t ≥ 0 := Rat.mul_nonneg (by grind) (by grind)
  have ht2 : t < 1/2 := by grind
  have hsq : t*t ≤ 1/4 := by
    have H := Rat.mul_nonneg (show 0 ≤ 1/2-t by grind) (show 0 ≤ 1/2+t by grind)
    grind
  have hA := Rat.mul_nonneg (show 0 ≤ 6/100-C2 by grind) (Rat.mul_nonneg (Rat.le_of_lt ht) (Rat.le_of_lt ht))
  have hB := Rat.mul_nonneg (show 0 ≤ 135/100-C1 by grind) (Rat.le_of_lt ht)
  grind

theorem star0_no_positive (a2 b2 t : Rat) (ha : a2 < 0) (hb : 0 < b2) (ht : 0 < t) :
    a2-t*b2 < 0 := by
  have H := Rat.mul_nonneg (Rat.le_of_lt ht) (Rat.le_of_lt hb)
  grind

-- Euler and incidence constraints for the acyclic interior seam graph.
theorem interior_bound (i e k : Nat) (hi : 0 < i) (he : e=i+k-1)
    (hk : 1 ≤ k) (hdeg : 3*i ≤ e+i-1) : i ≤ k-2 := by omega

theorem three_star (i e : Nat) (hi : 0 < i) (he : e=i+3-1) (hdeg : 3*i ≤ e+i-1) :
    i=1 ∧ e=3 := by omega

-- One five-piece block and the remaining three-piece pairs.
theorem odd_bound (j : Nat) : 5+3*j=(3*(7+2*j)-5)/2-3 := by omega

theorem pentagon_block_bound (j : Nat) : 5+3*j=(3*(5+2*j)-5)/2 := by omega

#print axioms star_gaps
#print axioms gram_coordinates
#print axioms star_polynomial
#print axioms star2_no_root
#print axioms star0_no_positive
#print axioms interior_bound
#print axioms three_star
#print axioms pentagon_block_bound
end Pentagon100
