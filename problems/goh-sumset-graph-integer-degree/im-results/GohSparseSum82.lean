import Lean

theorem inverseSparseSumSizes (p H b d u ell : Int)
    (hH : H>=1) (hp : p>=1000*H) (hb : 70*b>3*p)
    (hd : 35*d>3*p) (hu : u>=2*d-H-1) (he : ell<=3*H-1) :
    b>=9*(ell+2) ∧ u>=29*(ell+2) ∧ d>4*H+1 := by omega

theorem inverseSparseSumHull (p m H b d s u : Int)
    (hp : p=2*m-1) (hu : s+u=p) (hd : u>=2*d-H-1)
    (hs : s<=2*b+2*d+H-2) : s-b+1<=m+H := by omega

theorem slightlyLongHull (m H b c d s : Int)
    (hH : H>=1) (hd : d>4*H+1) (hc : c>=2*d-2*H)
    (hhull : b+c+d-1<=m+H)
    (hs : s+2*H>=2*b+c-1+min (b-1) (d-1)) :
    b+2*d<m ∧ (b<d → s>3*b+d-1) ∧ (b>=d → s>2*b+2*d-1) := by omega

theorem largeSumNonmajority (p m H b d s u : Int)
    (hH : H>=1) (hp : p=2*m-1) (hu : s+u=p)
    (hd : u>=2*d-H-1) (hs : s>=2*b+2*d+H-1) :
    b+2*d<=m ∧ (b<d → s>3*b+d-1) ∧ s>2*b+2*d-1 := by omega

theorem shortProduct (b d : Int) : 95*b*d<=4*(2*b+4*d)*(3*b+d) := by
  have h1 : 0<= (48*b-39*d)*(48*b-39*d) := by simpa [Int.pow_succ] using Int.sq_nonneg _
  have h2 : 0<=d*d := by simpa [Int.pow_succ] using Int.sq_nonneg _
  grind

theorem splitProduct (b d : Int) : 95*b*d<=4*(2*b+6*d)*(2*b+d) := by
  have h := shortProduct d b
  grind

theorem shortRobust (p H b d s : Int)
    (hH : H>=1) (hp : p>=1000*H) (hs : 35*s>=12*p)
    (hb : 95*b*d<=4*(p+4*H+1)*(s+1)) : 70*b*d<3*p*s := by
  have hp0 : 0<p := by omega
  have hs0 : 0<s := by omega
  have h1 : 200*(p+4*H+1)<=201*p := by omega
  have h2 : 1000*(s+1)<=1003*s := by omega
  have h3 := Int.mul_nonneg (a := 201*p-200*(p+4*H+1)) (b := 1000*(s+1)) (by omega) (by omega)
  have h4 := Int.mul_nonneg (a := 201*p) (b := 1003*s-1000*(s+1)) (by omega) (by omega)
  have h5 := Int.mul_pos hp0 hs0
  grind

theorem splitRobust (p H b d s : Int)
    (hH : H>=1) (hp : p>=1000*H) (hs : 0<s)
    (hb : 95*b*d<=4*(p+6*H+3)*s) : 70*b*d<3*p*s := by
  have hp0 : 0<p := by omega
  have h1 := Int.mul_nonneg (a := 1009*p-1000*(p+6*H+3)) (b := s) (by omega) (by omega)
  have h2 := Int.mul_pos hp0 hs
  grind

#print axioms inverseSparseSumSizes
#print axioms inverseSparseSumHull
#print axioms slightlyLongHull
#print axioms largeSumNonmajority
#print axioms shortProduct
#print axioms splitProduct
#print axioms shortRobust
#print axioms splitRobust
