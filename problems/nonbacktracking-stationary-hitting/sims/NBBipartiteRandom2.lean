import Std

namespace NBBipartiteRandom2

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

-- Split a rectangular sum according to whether each distinguished index
-- is present.  Here none is the distinguished row or column.
theorem split_rect {I J : Type} (xs : List I) (ys : List J)
    (f : Option I → Option J → Rat) :
    sumOn (none :: xs.map some) (fun i => sumOn (none :: ys.map some) (f i)) =
    f none none + sumOn xs (fun i => f (some i) none) +
      sumOn ys (fun j => f none (some j)) +
      sumOn xs (fun i => sumOn ys (fun j => f (some i) (some j))) := by
  induction xs with
  | nil => simp [sumOn, Function.comp_def] <;> grind
  | cons i xs ih => simp [sumOn, Function.comp_def] at * <;> grind

theorem sum_mul {I : Type} (xs : List I) (f : I → Rat) (a : Rat) :
    sumOn xs (fun i => a*f i) = a*sumOn xs f := by
  induction xs with
  | nil => simp [sumOn]
  | cons i xs ih => simp [sumOn] at * <;> grind

-- Full cubic walk equals the nondegenerate rectangle plus both
-- repeated-endpoint contributions, with the overlap counted once.
theorem cubic_degenerate {I J : Type} (xs : List I) (ys : List J)
    (w : Option I → Option J → Rat) :
    sumOn (none :: xs.map some) (fun i => sumOn (none :: ys.map some)
      (fun j => w none j * w i j * w i none)) =
    w none none * (w none none * w none none +
      sumOn xs (fun i => w (some i) none * w (some i) none) +
      sumOn ys (fun j => w none (some j) * w none (some j))) +
      sumOn xs (fun i => sumOn ys (fun j => w none (some j) * w (some i) (some j) * w (some i) none)) := by
  rw [split_rect]
  have hx : sumOn xs (fun i => w none none * w (some i) none * w (some i) none) =
      w none none * sumOn xs (fun i => w (some i) none * w (some i) none) := by
    induction xs with
    | nil => simp [sumOn]
    | cons i xs ih => simp [sumOn] at * <;> grind
  have hy : sumOn ys (fun j => w none (some j) * w none (some j) * w none none) =
      w none none * sumOn ys (fun j => w none (some j) * w none (some j)) := by
    induction ys with
    | nil => simp [sumOn]
    | cons j ys ih => simp [sumOn] at * <;> grind
  rw [hx, hy]
  grind

-- Bernoulli centered mean and variance, exactly over rationals.
theorem bernoulli_mean (p : Rat) : p*(1-p)+(1-p)*(-p)=0 := by grind
theorem bernoulli_var (p : Rat) : p*(1-p)^2+(1-p)*p^2=p*(1-p) := by grind

-- The covariance argument counts at most seven distinct vertices:
-- edge multiplicity >=2, connected union, and a cycle if a closing
-- centered edge is used.  These are the combinatorial numeric cases.
theorem covariance_vertices (f g e v : Nat)
    (hf : f=6 ∨ f=7) (hg : g=6 ∨ g=7)
    (he : 2*e≤f+g) (hv : v≤e+1)
    (hc : f=7 ∨ g=7 → v≤e) : v≤7 := by omega

-- The constant in the rectangular random limit.
theorem limit_constant_cleared (p : Rat) :
    2*p*(p*(1-p))^3 = p^4*(2*(1-p)^3) := by grind

#print axioms split_rect
#print axioms sum_mul
#print axioms cubic_degenerate
#print axioms bernoulli_mean
#print axioms bernoulli_var
#print axioms covariance_vertices
#print axioms limit_constant_cleared
end NBBipartiteRandom2
