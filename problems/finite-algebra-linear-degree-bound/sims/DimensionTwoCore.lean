import Std
namespace DimTwo
universe u
variable {F : Type u} [Lean.Grind.CommRing F]
inductive Tree (n : Nat) where
  | var : Fin n → Tree n
  | mul : Tree n → Tree n → Tree n
def quotEval {n : Nat} (a : F) (u : Fin n → F) : Tree n → F
  | .var i => u i
  | .mul l r => a * quotEval a u l * quotEval a u r
def idealEval {n : Nat} (a b d c : F) (u s : Fin n → F) : Tree n → F
  | .var i => s i
  | .mul l r => c * quotEval a u l * quotEval a u r +
      b * quotEval a u l * idealEval a b d c u s r +
      d * idealEval a b d c u s l * quotEval a u r
theorem ideal_add {n : Nat} (a b d c c' : F) (u s s' : Fin n → F) (t : Tree n) :
    idealEval a b d (c+c') u (fun i => s i+s' i) t =
      idealEval a b d c u s t + idealEval a b d c' u s' t := by
  induction t with
  | var i => rfl
  | mul l r ihl ihr =>
    simp only [idealEval, ihl, ihr]
    grind
theorem ideal_scale {n : Nat} (a b d c h : F) (u s : Fin n → F) (t : Tree n) :
    idealEval a b d (h*c) u (fun i => h*s i) t = h * idealEval a b d c u s t := by
  induction t with
  | var i => rfl
  | mul l r ihl ihr =>
    simp only [idealEval, ihl, ihr]
    grind
theorem gauge_line {n : Nat} (a b d h : F) (u : Fin n → F) (t : Tree n) :
    idealEval a b d (h*(a-b-d)) u (fun i => h*u i) t = h * quotEval a u t := by
  induction t with
  | var i => rfl
  | mul l r ihl ihr =>
    simp only [idealEval, quotEval, ihl, ihr]
    grind
theorem gauge_translate {n : Nat} (a b d c h : F) (u s : Fin n → F) (t : Tree n) :
    idealEval a b d (c+h*(a-b-d)) u (fun i => s i+h*u i) t =
      idealEval a b d c u s t + h * quotEval a u t := by
  rw [ideal_add, gauge_line]
def perfectMul (a c δ : F) (x y : F × F) : F × F :=
  (a*x.1*y.1, c*x.1*y.1+δ*x.2*y.1+x.2*y.2)
theorem perfect_defect (a c : F) (x y : F × F) :
    (perfectMul a c 0 x y).2-x.2*y.2 = c*x.1*y.1 := by
  simp [perfectMul]
  grind
theorem square_coeff (a c δ h : F) :
    (perfectMul a c δ (1,h) (1,h)).2-a*h = h*h+(δ-a)*h+c := by
  simp [perfectMul]
  grind
theorem fibre_split (b d c r s t r' s' t' : F) :
    (c*r*r'+b*r*s'+d*s*r')-(c*r*r'+b*r*t'+d*t*r') =
      b*r*(s'-t')+d*(s-t)*r' := by grind
#print axioms ideal_add
#print axioms ideal_scale
#print axioms gauge_line
#print axioms gauge_translate
#print axioms perfect_defect
#print axioms square_coeff
#print axioms fibre_split
end DimTwo
