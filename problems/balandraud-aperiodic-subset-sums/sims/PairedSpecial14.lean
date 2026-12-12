import Std
namespace PairedSpecial14

def F (m : Int) : Int := 1 + (m+1)*(m+1)/4

theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  have he : (m+1)*(m+1) = m*m+2*m+1 := by grind
  have hdiv : 4*((m+1)*(m+1)/4) + (m+1)*(m+1)%4 = (m+1)*(m+1) := by omega
  let n := (m+1)/2
  have hr : m+1=2*n ∨ m+1=2*n+1 := by omega
  have hmod : (m+1)*(m+1)%4 <= 1 := by
    rcases hr with h | h
    · have hsq : (m+1)*(m+1)=4*(n*n) := by grind
      omega
    · have hsq : (m+1)*(m+1)=4*(n*n+n)+1 := by grind
      omega
  have hm0 : 0 <= (m+1)*(m+1)%4 := by omega
  unfold F
  omega

private theorem sq_nonneg (a : Int) : 0 <= a*a := by
  by_cases h : 0 <= a
  · exact Int.mul_nonneg h h
  · have h' : 0 <= -a := by omega
    have hp := Int.mul_nonneg h' h'
    grind

/-- An isolated special pair cannot be the only t-pair. -/
theorem isolated_pair (m : Int) (hm : 3 <= m) : F m <= 2*F (m-2)+1 := by
  have h1 := (F_bounds m).2
  have h2 := (F_bounds (m-2)).1
  have he : (m-2)*(m-2)=m*m-4*m+4 := by grind
  have hp := Int.mul_nonneg (show 0 <= m-3 by omega) (show 0 <= m-3 by omega)
  have he' : (m-3)*(m-3)=m*m-6*m+9 := by grind
  omega

/-- A special-pair reserve cannot have a cyclic-four period lift. -/
theorem origin_reserve (m z : Int) (hm : 3 <= m)
    (hz : 16+ (m-2)*(m-2)+8*(m-2) <= 16*z) : F m <= 4*z := by
  have hb := (F_bounds m).2
  have he : (m-2)*(m-2)=m*m-4*m+4 := by grind
  omega

/-- If every projected sign orbit has weight at most three, the
    three-layer bound for the outside reserve contradicts minimality. -/
theorem large_orbit (m z delta : Int) (hm : 14 <= m) (hd : 1 <= delta)
    (hz : 12+(m-4)*(m-4)+6*(m-4) <= 12*z) : F m <= 4*z+3*delta := by
  have hb := (F_bounds m).2
  have hp := Int.mul_nonneg (show 0 <= m-14 by omega) (show 0 <= m by omega)
  have he : (m-14)*m=m*m-14*m := by grind
  have he' : (m-4)*(m-4)=m*m-8*m+16 := by grind
  omega

/-- Four merged sizes have square sum at least a quarter of the total square. -/
theorem four_square (a b c d : Int) :
    (a+b+c+d)*(a+b+c+d) <= 4*(a*a+b*b+c*c+d*d) := by
  have h1 := sq_nonneg (a-b)
  have h2 := sq_nonneg (a-c)
  have h3 := sq_nonneg (a-d)
  have h4 := sq_nonneg (b-c)
  have h5 := sq_nonneg (b-d)
  have h6 := sq_nonneg (c-d)
  have he : 4*(a*a+b*b+c*c+d*d)-(a+b+c+d)*(a+b+c+d) =
      (a-b)*(a-b)+(a-c)*(a-c)+(a-d)*(a-d)+(b-c)*(b-c)+(b-d)*(b-d)+(c-d)*(c-d) := by grind
  omega

/-- Odd triangular bound + three merged ordinary layers pays the
    cyclic-four origin cost, all cardinalities m>=26. -/
theorem four_layer_payment (m u k1 k2 k3 y : Int) (hm : 26 <= m)
    (htotal : m-2=2*u+k1+k2+k3)
    (hy : u*(u+1)+F k1+F k2+F k3-6 <= y) :
    F m <= 4*y+3 := by
  have h1 := (F_bounds k1).1
  have h2 := (F_bounds k2).1
  have h3 := (F_bounds k3).1
  have hmF := (F_bounds m).2
  have hs := four_square (2*u) k1 k2 k3
  have he1 : (2*u+k1+k2+k3)*(2*u+k1+k2+k3)=(m-2)*(m-2) := by rw [← htotal]
  have he2 : (2*u)*(2*u)=4*(u*u) := by grind
  have he3 : u*(u+1)=u*u+u := by grind
  have he4 : (m-2)*(m-2)=m*m-4*m+4 := by grind
  omega

#print axioms F_bounds
#print axioms isolated_pair
#print axioms origin_reserve
#print axioms large_orbit
#print axioms four_square
#print axioms four_layer_payment
end PairedSpecial14
