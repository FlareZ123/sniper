import Std

namespace AwanTriple23

def pos (a : Int) : Int := max a 0

def overlap (a b : Int) : Int := max (max 0 a) (a+b)

-- The two overlaps associated to a unimodular triple p,q,p+q
-- have total weight equal to the sum of its three weights.
theorem overlapIdentity (a b : Int) :
    overlap a b + overlap b a = pos a + pos b + pos (a+b) := by
  simp only [overlap, pos, Int.max_def]
  split <;> split <;> split <;> split <;> split <;> split <;> split <;> omega

-- A polynomial represented by its coefficients in increasing order.
def eval (cs : List Int) (x : Int) : Int :=
  match cs with
  | [] => 0
  | c :: tail => c + x * eval tail x

theorem dvdEvalSub (cs : List Int) (x y : Int) :
    x-y ∣ eval cs x - eval cs y := by
  induction cs with
  | nil => simp [eval]
  | cons c cs ih =>
    have h1 := Int.dvd_mul_of_dvd_right (b := x) ih
    have h2 := Int.dvd_mul_of_dvd_left (c := eval cs y) (Int.dvd_refl (x-y))
    have he : eval (c::cs) x - eval (c::cs) y =
        x*(eval cs x-eval cs y)+(x-y)*eval cs y := by
      simp only [eval, Int.mul_sub, Int.sub_mul]
      omega
    rw [he]
    exact Int.dvd_add h1 h2

-- On an equal-sum fiber, either difference is a divisor of the
-- fixed polynomial-value difference, for ANY integral polynomial.
theorem equalSumDivisor (cs : List Int) (a b c d : Int)
    (h : a+b=c+d) : a-c ∣ eval cs a + eval cs b - eval cs c - eval cs d := by
  have h1 := dvdEvalSub cs a c
  obtain ⟨z,hz⟩ := dvdEvalSub cs b d
  have h2 : a-c ∣ eval cs b - eval cs d := by
    refine ⟨-z, ?_⟩
    rw [hz, Int.mul_neg]
    have he : b-d=-(a-c) := by omega
    rw [he, Int.neg_mul]
  have he : eval cs a + eval cs b - eval cs c - eval cs d =
      (eval cs a-eval cs c)+(eval cs b-eval cs d) := by omega
  rw [he]
  exact Int.dvd_add h1 h2

theorem equalSumDivisors (cs : List Int) (a b c d : Int)
    (h : a+b=c+d) :
    (a-c ∣ eval cs a + eval cs b - eval cs c - eval cs d) ∧
    (a-d ∣ eval cs a + eval cs b - eval cs c - eval cs d) := by
  constructor
  · exact equalSumDivisor cs a b c d h
  · have hs : a+b=d+c := by omega
    have hd := equalSumDivisor cs a b d c hs
    have he : eval cs a + eval cs b - eval cs d - eval cs c =
        eval cs a + eval cs b - eval cs c - eval cs d := by omega
    rw [he] at hd
    exact hd

-- The fixed sum and the two differences determine the four arguments.
theorem reconstructArgs (a b c d x y : Int)
    (hs : a+b=c+d) (hx : x=a-c) (hy : y=a-d) :
    a=b+x+y ∧ c=b+y ∧ d=b+x := by omega

-- Centered sextic is a depressed cubic in 3*x^2-35.
theorem sexticCubic (x : Int) :
    27*((x*x-1)*(x*x-9)*(x*x-25)) =
      (3*x*x-35)^3 - 1344*(3*x*x-35) - 10240 := by
  -- omega recognizes products only as atoms, so expand the polynomial
  -- using the standard `grind` ring normalization.
  grind

#print axioms overlapIdentity
#print axioms dvdEvalSub
#print axioms equalSumDivisor
#print axioms equalSumDivisors
#print axioms reconstructArgs
#print axioms sexticCubic
end AwanTriple23
