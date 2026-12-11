import Std

namespace GoldenFacetSix

/- The shifted minimal polynomial is g(t)=t^4-4t^3+9t^2-10t+5.
   These four coordinates are exactly the remainder in Z[t]/(g). -/
structure Rem where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mulT (v : Rem) : Rem := ⟨-5*v.d, v.a+10*v.d, v.b-9*v.d, v.c+4*v.d⟩

def tPow : Nat → Rem
  | 0 => ⟨1,0,0,0⟩
  | n+1 => mulT (tPow n)

example : tPow 4 = ⟨-5,10,-9,4⟩ := by decide
example : tPow 5 = ⟨-20,35,-26,7⟩ := by decide

/- Remainder of a polynomial supported in degrees 0,...,5. -/
def lowRem (a b c d e f : Int) : Rem :=
  ⟨a-5*e-20*f, b+10*e+35*f, c-9*e-26*f, d+4*e+7*f⟩

/- For a specified remainder, sum and derivative, the low coefficients are unique.
   The high tail has four remainder coordinates and two moments. -/
theorem low_unique (a b c d e f : Int)
    (hr : lowRem a b c d e f = ⟨0,0,0,0⟩)
    (hs : a+b+c+d+e+f=0)
    (hd : b+2*c+3*d+4*e+5*f=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  have ha := congrArg Rem.a hr
  have hb := congrArg Rem.b hr
  have hc := congrArg Rem.c hr
  have he := congrArg Rem.d hr
  simp [lowRem] at ha hb hc he
  omega

/- A high tail with remainder (a,b,c,d), value S at 1 and derivative D at 1
   is completed by L=-R+g(t)(u+vt), where R is its remainder,
   v=n-D+b+2c+3d and u=1-S+a+b+c+d-v. -/
theorem low_completion (a b c d S D n : Int) :
    let v := n-D+b+2*c+3*d
    let u := 1-S+a+b+c+d-v
    let l0 := -a+5*u
    let l1 := -b-10*u+5*v
    let l2 := -c+9*u-10*v
    let l3 := -d-4*u+9*v
    let l4 := u-4*v
    let l5 := v
    lowRem l0 l1 l2 l3 l4 l5 = ⟨-a,-b,-c,-d⟩ ∧
      S+l0+l1+l2+l3+l4+l5=1 ∧
      D+l1+2*l2+3*l3+4*l4+5*l5=n := by
  dsimp [lowRem]
  constructor
  · congr <;> omega
  · omega

/- The local positive mass and the negative full-closure coefficient aggregate
   without any assumption about the number of maximal cliques globally. -/
def psum : List (Int × Int) → Int
  | [] => 0
  | p::xs => p.1 + psum xs

def bsum : List (Int × Int) → Int
  | [] => 0
  | p::xs => p.2 + bsum xs

theorem sum_local_bound (xs : List (Int × Int))
    (h : ∀ p ∈ xs, 5*p.1+4*p.2 ≤ 50) :
    5*psum xs+4*bsum xs ≤ 50*(Int.ofNat xs.length) := by
  induction xs with
  | nil => simp [psum, bsum]
  | cons p xs ih =>
    have hp := h p (by simp)
    have hx : ∀ q ∈ xs, 5*q.1+4*q.2 ≤ 50 := by
      intro q hq
      exact h q (by simp [hq])
    have hh := ih hx
    simp [psum, bsum] at *
    omega

theorem global_bound (xs : List (Int × Int)) (A c1 : Int)
    (h : ∀ p ∈ xs, 5*p.1+4*p.2 ≤ 50)
    (hA : A ≤ psum xs) (hc : -c1 ≤ bsum xs) :
    5*A-4*c1 ≤ 50*(Int.ofNat xs.length) := by
  have hh := sum_local_bound xs h
  omega

#print axioms low_unique
#print axioms low_completion
#print axioms sum_local_bound
#print axioms global_bound
end GoldenFacetSix
