import Std
open Lean.Grind
namespace MedialTernaryVariableDiagonal63

variable {A : Type} (op : A → A → A)
def Medial : Prop := ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d)

theorem same_diagonal_square (hm : Medial op) (a a' b z t : A)
    (hd : op a a = op a' a') (hz : op a b = z) (ht : op a' b = t) :
    op z z = op t t := by
  have h1 := hm a a b b
  have h2 := hm a' a' b b
  rw [hd, hz] at h1
  rw [ht] at h2
  exact h1.symm.trans h2

theorem same_diagonal_pairs (hm : Medial op) (a a' b c z w t u : A)
    (hd : op a a = op a' a') (hz : op a b = z) (hw : op a c = w)
    (ht : op a' b = t) (hu : op a' c = u) : op z w = op t u := by
  have h1 := hm a a b c
  have h2 := hm a' a' b c
  rw [hd, hz, hw] at h1
  rw [ht, hu] at h2
  exact h1.symm.trans h2

theorem four_vertex_transfer (hm : Medial op) (a b c d z w t u : A)
    (hz : op a b = z) (hw : op c d = w) (ht : op a c = t) (hu : op b d = u) :
    op z w = op t u := by
  simpa only [hz, hw, ht, hu] using hm a b c d

variable {K : Type} [Field K]

theorem mobius_determinant (D B C dx dc : K) :
    (D-B*dx)*(D-C*dc)-(-B*dc)*(-C*dx) = D*(D-B*dx-C*dc) := by grind

theorem mobius_cross (D B C dx dc V W : K) (h : dx*V+dc*W=D) :
    (V-B)*((-C*dx)*V+(D-C*dc)*W) =
    (W-C)*((D-B*dx)*V+(-B*dc)*W) := by
  have h1 : (-C*dx)*V+(D-C*dc)*W = D*(W-C) := by grind
  have h2 : (D-B*dx)*V+(-B*dc)*W = D*(V-B) := by grind
  rw [h1,h2]
  grind

theorem double_cover_relation (s t u v rho sigma P Q R S : K)
    (hr : s*rho*rho = -u) (hs : t*sigma*sigma = -v)
    (hm : t*(R*s+S)=P*s+Q) :
    sigma*sigma*(Q*rho*rho-P*u) = -v*(S*rho*rho-R*u) := by
  have hh : (P*s+Q)*rho*rho=Q*rho*rho-P*u := by grind
  have hj : (R*s+S)*rho*rho=S*rho*rho-R*u := by grind
  rw [← hh, ← hj, ← hm]
  calc
    _ = (t*sigma*sigma)*((R*s+S)*rho*rho) := by grind
    _ = _ := by rw [hs]

def indicator (a : Fin 3) : Nat := if a=0 then 1 else 0

theorem four_trace_forms : ∀ a b : Fin 3,
    indicator a + indicator b + indicator (a+b) + indicator (a-b) =
    (if a=0 ∧ b=0 then 4 else 1) := by decide

#print axioms same_diagonal_square
#print axioms same_diagonal_pairs
#print axioms four_vertex_transfer
#print axioms mobius_determinant
#print axioms mobius_cross
#print axioms double_cover_relation
#print axioms four_trace_forms
end MedialTernaryVariableDiagonal63
