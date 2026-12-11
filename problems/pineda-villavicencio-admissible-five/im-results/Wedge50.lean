import Std
set_option warningAsError true
namespace Wedge50

theorem k5_triangle_rigidity (a b c d e f g h i j : Rat)
    (h012 : a+b+e=0) (h013 : a+c+f=0) (h014 : a+d+g=0)
    (h023 : b+c+h=0) (h024 : b+d+i=0) (h034 : c+d+j=0)
    (h123 : e+f+h=0) (h124 : e+g+i=0) (h134 : f+g+j=0)
    (h234 : h+i+j=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0 := by
  grind

-- A rational linear functional on the base affine coordinate space.
def dot {n : Nat} (a x : Fin n → Rat) : Rat := (List.ofFn (fun i => a i * x i)).sum

theorem dot_sub {n : Nat} (a x y : Fin n → Rat) :
    dot a (fun i => x i - y i) = dot a x - dot a y := by
  induction n with
  | zero => simp [dot]; grind
  | succ n ih =>
    simp only [dot, List.ofFn_succ, List.sum_cons]
    have he := ih (fun i => a i.succ) (fun i => x i.succ) (fun i => y i.succ)
    unfold dot at he
    rw [he]
    grind

theorem dot_smul {n : Nat} (a x : Fin n → Rat) (c : Rat) :
    dot a (fun i => c * x i) = c * dot a x := by
  induction n with
  | zero => simp [dot]
  | succ n ih =>
    simp only [dot, List.ofFn_succ, List.sum_cons]
    have he := ih (fun i => a i.succ) (fun i => x i.succ)
    unfold dot at he
    rw [he]
    grind

-- The upper edge has exactly the same scalar as its projected base edge.
theorem upper_edge_parallel {n : Nat} (a x y u v : Fin n → Rat) (c : Rat)
    (h : ∀ i, u i - v i = c * (x i - y i)) :
    dot a u - dot a v = c * (dot a x - dot a y) := by
  rw [← dot_sub, ← dot_sub]
  have he : (fun i => u i - v i) = (fun i => c * (x i - y i)) := funext h
  rw [he, dot_smul]

-- If the lower/upper maps project to one base homothety, and the zero-face
-- vertex pins their vertical translations, the upper map is that same
-- homothety in the height coordinate. No independent vertical scale remains.
theorem pinned_homothety {n : Nat} (a x z fx fz : Fin n → Rat)
    (b c t : Rat) (hz : dot a z + b = 0)
    (h : ∀ i, fx i - fz i = c * (x i - z i)) :
    t + dot a fx - dot a fz = t + c * (dot a x + b) := by
  have he := upper_edge_parallel a x z fx fz c h
  grind

-- The five-dimensional construction is the wedge of R(5) over its pair facet.
-- 10 binary vertices plus 5*(4+1) other vertices, with 3+2*(3+1) on the facet.
theorem five_count : 2 * (10 + 5 * (4 + 1)) - (3 + 2 * (3 + 1)) = (59 : Nat) := by decide

#print axioms k5_triangle_rigidity
#print axioms dot_sub
#print axioms dot_smul
#print axioms upper_edge_parallel
#print axioms pinned_homothety
#print axioms five_count
end Wedge50
