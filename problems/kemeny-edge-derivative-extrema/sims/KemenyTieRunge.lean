import Lean

def F (r n : Int) : Int := 16*n^4+32*r^2*n^3+(12*r^4-60*r^3-132*r^2-96*r-64)*n^2+(-36*r^5-60*r^4+8*r^3+28*r^2+28*r)*n-3*r^7+13*r^5-10*r^3

def G (r n : Int) : Int := -5191440*n^3*r-16360608*n^3-1882260*n^2*r^3+3671388*n^2*r^2+49556700*n^2*r+32195376*n^2+5689800*n*r^4+24836580*n*r^3-4659840*n*r^2-39646164*n*r+7445676*n+470565*r^6+1378503*r^5-4954575*r^4-3694524*r^3+12564750*r^2-3884300*r-5276724

theorem shift (r x : Int) : F r (r+2+x) = 16*x^4+(32*r^2+64*r+128)*x^3+(12*r^4+36*r^3+156*r^2+288*r+320)*x^2+(-12*r^5-36*r^4-48*r^3+76*r^2+284*r+256)*x-3*r*(r^6+8*r^5+33*r^4+76*r^3+106*r^2+84*r+24) := by
  unfold F
  grind
#print axioms shift

def q (a b c d x : Int) : Int := 16*x^4+a*x^3+b*x^2+c*x-d

theorem crossIdentity (a b c d x y : Int) : x*q a b c d y-y*q a b c d x = (y-x)*(16*x*y*(y^2+x*y+x^2)+a*x*y*(x+y)+b*x*y+d) := by
  unfold q
  grind
#print axioms crossIdentity

theorem strictCross (a b c d x y : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 < d) (hx : 0 ≤ x) (hxy : x < y) : 0 < x*q a b c d y-y*q a b c d x := by
  have hy : 0 ≤ y := by omega
  have h1 : 0 ≤ y^2 := Int.pow_nonneg hy
  have h2 : 0 ≤ x*y := Int.mul_nonneg hx hy
  have h3 : 0 ≤ x^2 := Int.pow_nonneg hx
  have h4 : 0 ≤ y^2+x*y+x^2 := by omega
  have h5 : 0 ≤ 16*x*y*(y^2+x*y+x^2) := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) hx) hy) h4
  have h6 : 0 ≤ a*x*y*(x+y) := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg ha hx) hy) (by omega)
  have h7 : 0 ≤ b*x*y := Int.mul_nonneg (Int.mul_nonneg hb hx) hy
  rw [crossIdentity]
  exact Int.mul_pos (by omega) (by omega)
#print axioms strictCross

theorem afterCross (a b c d x y : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 < d) (hx : 0 ≤ x) (hxy : x < y) (hq : 0 ≤ q a b c d x) : 0 < q a b c d y := by
  have h := strictCross a b c d x y ha hb hd hx hxy
  by_cases hh : 0 < q a b c d y
  · exact hh
  exfalso
  have hp : 0 ≤ y*q a b c d x := Int.mul_nonneg (by omega) hq
  have hq' : x*q a b c d y ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos hx (by omega)
  omega
#print axioms afterCross

theorem integerObstruction (r n : Int) (hlo : 0 < G r n) (hhi : G r n < 1) : False := by omega
#print axioms integerObstruction
