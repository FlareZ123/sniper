import Std
namespace CovarianceAutocorrelationAgent9

def sqsum (xs : List Rat) : Rat := (xs.map (fun x => x*x)).foldr (· + ·) 0
def inner : List Rat → List Rat → Rat
  | x::xs, y::ys => x*y + inner xs ys
  | _, _ => 0

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : x ≤ 0 := by grind
    have hp : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hp hp
    grind

theorem two_product_bounds (x y : Rat) :
    -(x*x+y*y) ≤ 2*x*y ∧ 2*x*y ≤ x*x+y*y := by
  have h₁ := sq_nonneg (x+y)
  have h₂ := sq_nonneg (x-y)
  grind

theorem inner_bounds (xs ys : List Rat) (h : xs.length = ys.length) :
    -(sqsum xs+sqsum ys) ≤ 2*inner xs ys ∧
      2*inner xs ys ≤ sqsum xs+sqsum ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp [sqsum, inner]; grind
    | cons y ys => simp at h
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length=ys.length := by simpa using h
      have h₁ := ih ys hh
      have h₂ := two_product_bounds x y
      simp [sqsum, inner] at *
      grind

theorem equal_norm_bound (xs ys : List Rat) (h : xs.length=ys.length)
    (hn : sqsum xs=sqsum ys) :
    -sqsum xs ≤ inner xs ys ∧ inner xs ys ≤ sqsum xs := by
  have := inner_bounds xs ys h
  grind

theorem autocorrelation_weight_nonneg (d b : Rat) (h : -d ≤ b) : 0 ≤ d+b := by grind

theorem doubled_anchor (d : Rat) : d+d=2*d := by grind

theorem polarization_reserve (r n p : Rat) (h : n*p=2*r) :
    n*(2*(16*p-r))=2*r*(32-n) := by grind

theorem sextic_pair (a b : Rat) :
    (a+b)^6+(a-b)^6=2*a^6+30*a^4*b^2+30*a^2*b^4+2*b^6 := by grind

#print axioms sq_nonneg
#print axioms two_product_bounds
#print axioms inner_bounds
#print axioms equal_norm_bound
#print axioms autocorrelation_weight_nonneg
#print axioms doubled_anchor
#print axioms polarization_reserve
#print axioms sextic_pair
end CovarianceAutocorrelationAgent9
