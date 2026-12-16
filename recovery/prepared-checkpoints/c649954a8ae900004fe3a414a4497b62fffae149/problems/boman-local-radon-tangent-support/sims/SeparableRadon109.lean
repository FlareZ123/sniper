import Std

/-! Algebraic checks for the all-dimensional separable-graph local Radon inverse.
   These are rational polynomial statements; no complex analysis or distributions
   are claimed to be formalized. -/
namespace SeparableRadon109

def h (x : Rat) : Rat := x^2+x^4
def slope (x : Rat) : Rat := 2*x+4*x^3

theorem tangentRemainder (x q : Rat) :
    h x-h q-slope q*(x-q) = (x-q)^2*(1+(x+q)^2+2*q^2) := by
  unfold h slope
  grind

theorem squareNonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    grind

theorem tangentLowerBound (x q : Rat) :
    (x-q)^2 <= h x-h q-slope q*(x-q) := by
  rw [tangentRemainder]
  have hs : 0 <= (x-q)^2 := squareNonneg (x-q)
  have hp : 0 <= (x+q)^2 := squareNonneg (x+q)
  have hq : 0 <= q^2 := squareNonneg q
  have hr : 0 <= (x-q)^2*((x+q)^2+2*q^2) := Rat.mul_nonneg hs (by grind)
  grind

theorem tangentStrict (x q : Rat) (hne : x ≠ q) :
    0 < h x-h q-slope q*(x-q) := by
  have ht := tangentLowerBound x q
  have hs : 0 < (x-q)^2 := by
    by_cases hh : x < q
    · have hp : 0 < (q-x)^2 := Rat.pow_pos (by grind)
      grind
    · have hp : 0 < x-q := by grind
      exact Rat.pow_pos hp
  grind

def normSq (xs : List Rat) : Rat := (xs.map (fun x => x^2)).sum
def dot (xs ys : List Rat) : Rat := (List.zipWith (·*·) xs ys).sum
def shiftSq (xs ys : List Rat) : Rat := (List.zipWith (fun x y => (x-y/2)^2) xs ys).sum

theorem completeSquare (xs ys : List Rat) (hlen : xs.length = ys.length) :
    dot xs ys - normSq xs = normSq ys / 4 - shiftSq xs ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp [dot,normSq,shiftSq]; grind
    | cons y ys => simp at hlen
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hlen' : xs.length = ys.length := by simpa using hlen
      have hi := ih ys hlen'
      simp only [dot, normSq, shiftSq, List.zipWith_cons_cons, List.map_cons, List.sum_cons] at hi ⊢
      grind

theorem liftedGap (x q s : Rat) (ys vs : List Rat) (hlen : ys.length = vs.length) :
    s + slope q*x + dot ys vs - h x - normSq ys =
      (s + normSq vs / 4 - (h q-slope q*q)) -
      (h x-h q-slope q*(x-q)) - shiftSq ys vs := by
  have hc := completeSquare ys vs hlen
  grind

theorem capDistance (x q s : Rat) (ys vs : List Rat) (hlen : ys.length = vs.length)
    (hcap : 0 <= s + slope q*x + dot ys vs - h x - normSq ys) :
    (x-q)^2 + shiftSq ys vs <= s + normSq vs / 4 - (h q-slope q*q) := by
  have hg := liftedGap x q s ys vs hlen
  have hl := tangentLowerBound x q
  grind

-- A quadratic polynomial in (x,z) cannot vanish on z=x^2+x^4.
def evalQ (a b c d e f x z : Rat) : Rat := a*z^2+(b*x+c)*z+d*x^2+e*x+f

theorem noQuadraticAtSeven (a b c d e f : Rat)
    (h0 : evalQ a b c d e f 0 (h 0)=0)
    (h1 : evalQ a b c d e f 1 (h 1)=0)
    (hn1 : evalQ a b c d e f (-1) (h (-1))=0)
    (h2 : evalQ a b c d e f 2 (h 2)=0)
    (hn2 : evalQ a b c d e f (-2) (h (-2))=0)
    (h3 : evalQ a b c d e f 3 (h 3)=0)
    (_hn3 : evalQ a b c d e f (-3) (h (-3))=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  unfold evalQ h at *
  grind

theorem noQuadraticShift (a b c d e f k : Rat)
    (hz : ∀ x : Rat, evalQ a b c d e f x (h x+k)=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  have hg (x : Rat) : evalQ a b (c+2*a*k) d (e+b*k) (f+c*k+a*k^2) x (h x)=0 := by
    have hh := hz x
    unfold evalQ at *
    grind
  obtain ⟨ha,hb,hc,hd,he,hf⟩ := noQuadraticAtSeven a b (c+2*a*k) d (e+b*k) (f+c*k+a*k^2)
    (hg 0) (hg 1) (hg (-1)) (hg 2) (hg (-2)) (hg 3) (hg (-3))
  grind

#print axioms tangentRemainder
#print axioms tangentLowerBound
#print axioms tangentStrict
#print axioms completeSquare
#print axioms liftedGap
#print axioms capDistance
#print axioms noQuadraticAtSeven
#print axioms noQuadraticShift
end SeparableRadon109
