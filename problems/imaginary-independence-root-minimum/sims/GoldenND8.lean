import Std

namespace GoldenND8

/-- The final two variables in a weighted clique polynomial. -/
def bilinear (a b c d u v : Int) : Int := a + b*u + c*v + d*u*v

theorem bilinear_factor (a b c d u v : Int) :
    bilinear a b c d u v = (a+b*u)+(c+d*u)*v := by
  simp [bilinear, Int.add_mul, Int.add_assoc]

theorem scale (s a b c d u v : Int) :
    bilinear (s*a) (s*b) (s*c) (s*d) u v = s*bilinear a b c d u v := by
  simp only [bilinear, Int.mul_add, Int.mul_assoc]

theorem modular_necessary (a b c d u v p : Int)
    (h : bilinear a b c d u v = 0) :
    (bilinear a b c d u v) % p = 0 := by simp [h]

theorem modulus_reduction (a b c d u v p : Int) :
    bilinear (a%p) (b%p) (c%p) (d%p) (u%p) (v%p) % p =
      bilinear a b c d u v % p := by
  simp only [bilinear, Int.add_emod, Int.mul_emod, Int.emod_emod]

/-- Multiplication by x in Z[x]/(x^4+3x^2+1). -/
def timesX (a b c d : Int) : Int × Int × Int × Int := (-d,a,b-3*d,c)

def eval (a b c d x : Int) := a + b*x + c*x*x + d*x*x*x

theorem timesX_eval (a b c d x : Int) :
    eval (-d) a (b-3*d) c x - x * eval a b c d x =
       -d*(x*x*x*x+3*x*x+1) := by
  unfold eval
  grind

theorem field_roots :
    (4^4+3*4^2+1 : Nat)%61=0 ∧
    (4412^4+3*4412^2+1 : Nat)%65521=0 := by decide

/-- Clique class of size n contributes the nonempty subset sum (1+x)^n-1.
    Appending a singleton multiplies the full sum by 1+x. -/
def cliqueWeight (x : Int) (n : Nat) := (1+x)^n-1

theorem cliqueWeight_succ (x : Int) (n : Nat) :
    cliqueWeight x (n+1) = cliqueWeight x n + x*(cliqueWeight x n+1) := by
  unfold cliqueWeight
  rw [Int.pow_succ]
  grind

end GoldenND8

namespace GoldenND8

/-- Multiplication by an invertible field scalar cannot hide a nonzero residue. -/
theorem invertible_scale (s t z p : Int) (_hp : 1 < p)
    (hst : (s*t)%p = 1) : (s*z)%p = 0 ↔ z%p=0 := by
  constructor
  · intro h
    have h1 : (t*(s*z))%p=0 := by
      rw [Int.mul_emod, h]
      simp
    have he : t*(s*z)=(s*t)*z := by grind
    rw [he, Int.mul_emod, hst, Int.one_mul, Int.emod_emod] at h1
    exact h1
  · intro h
    rw [Int.mul_emod, h]
    simp

/-- All solutions in a nondegenerate last-pair row must equal its lookup value. -/
theorem final_row_lookup (a b inv v p : Int) (hbinv : (inv*b)%p=1)
    (h : (a+b*v)%p=0) (_hp : 1<p) : v%p=(-inv*a)%p := by
  have hz : (inv*(a+b*v))%p=0 := by rw [Int.mul_emod,h]; simp
  rw [Int.mul_add, ← Int.mul_assoc] at hz
  have h1 : (inv*b*v)%p=v%p := by
    rw [Int.mul_emod,hbinv,Int.one_mul,Int.emod_emod]
  have he : (inv*a + v)%p=0 := by
    rw [Int.add_emod] at hz ⊢
    rw [h1] at hz
    exact hz
  have h2 : (v + inv*a)%p=0 := by simpa [Int.add_comm] using he
  apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
  rw [Int.neg_mul]
  simpa using h2

#print axioms bilinear_factor
#print axioms scale
#print axioms modulus_reduction
#print axioms timesX_eval
#print axioms field_roots
#print axioms cliqueWeight_succ
#print axioms invertible_scale
#print axioms final_row_lookup

end GoldenND8
