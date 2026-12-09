import Std

namespace BrunatMontesHolonomyCritic

-- Exact coefficients of the symmetric cubic used for the prism witness.
def c (i j : Nat) : Int :=
  (#[#[36,42,0,-6],#[42,-73,-6,13],#[0,-6,-9,-3],#[-6,13,-3,2]].getD i #[]).getD j 0

def ev (x y : Int) : Int :=
  (List.range 4).foldl (fun s i => (List.range 4).foldl
    (fun r j => r + c i j * x^i * y^j) s) 0

def dx (x y : Int) : Int :=
  (List.range 3).foldl (fun s k => (List.range 4).foldl
    (fun r j => r + (Int.ofNat (k+1)) * c (k+1) j * x^k * y^j) s) 0

def dy (x y : Int) : Int := dx y x

def label (i : Fin 6) : Int := (Int.ofNat i.val)-2

def prism (i j : Fin 6) : Prop :=
  (i.val / 3 = j.val / 3 ∧ i ≠ j) ∨ (i.val % 3 = j.val % 3 ∧ i ≠ j)
instance (i j : Fin 6) : Decidable (prism i j) := by unfold prism; infer_instance

theorem prism_labels : ∀ i j : Fin 6, label i = label j ↔ i = j := by decide

theorem prism_symmetric : ∀ i j : Fin 4, c i.val j.val = c j.val i.val := by decide

theorem prism_exact_edges : ∀ i j : Fin 6, ev (label i) (label j) = 0 ↔ prism i j := by decide

theorem prism_degree : ∀ i : Fin 6, ((List.finRange 6).filter (fun j => decide (prism i j))).length = 3 := by decide

theorem prism_leading : ∀ i : Fin 6,
    (List.range 4).foldl (fun s k => s + c k 3 * (label i)^k) 0 ≠ 0 := by decide

theorem prism_simple_edges : ∀ i j : Fin 6, prism i j →
    dx (label i) (label j) ≠ 0 ∧ dy (label i) (label j) ≠ 0 := by decide

-- The coefficient-column combination 6 C_0 + 3 C_1 - C_2 - 3 C_3
-- is the nonzero constant polynomial 360. Thus no complex universal row.
theorem prism_no_universal_row_identity : ∀ i : Fin 4,
    6*c i.val 0 + 3*c i.val 1 - c i.val 2 - 3*c i.val 3 = (if i.val = 0 then 360 else 0) := by decide

def prismNum : Int := (-dx (-2) (-1)) * (-dx (-1) 0) * (-dx 0 (-2))
def prismDen : Int := dy (-2) (-1) * dy (-1) 0 * dy 0 (-2)
theorem prism_holonomy : prismDen > 0 ∧ prismNum > 0 ∧ 5*prismNum = 4*prismDen := by decide

-- Cayley realization of the same prism: shifts 2,4,3 modulo six.
def cycLabel (i : Fin 6) : Nat := if i.val < 3 then 2*i.val else (2*(i.val-3)+3)%6

def cycAdj (i j : Fin 6) : Prop :=
  (cycLabel j+6-cycLabel i)%6 = 2 ∨ (cycLabel j+6-cycLabel i)%6 = 3 ∨ (cycLabel j+6-cycLabel i)%6 = 4
instance (i j : Fin 6) : Decidable (cycAdj i j) := by unfold cycAdj; infer_instance

theorem prism_cyclic_bijection : ∀ i j : Fin 6,
    cycLabel i < 6 ∧ (cycLabel i = cycLabel j ↔ i=j) := by decide

theorem prism_cyclic_edges : ∀ i j : Fin 6, prism i j ↔ cycAdj i j := by decide

-- The first member (d=4) of the non-vertex-transitive polynomial family.
def a (x : Int) := (x-3)*(x-4)*(x-5)
def b (x : Int) := (x*x-1)*(x*x-4)
def da (x : Int) := (x-4)*(x-5)+(x-3)*(x-5)+(x-3)*(x-4)
def db (x : Int) := 2*x*(x*x-4)+2*x*(x*x-1)
def f (x y : Int) := b x*b y+a x*a y*(x+y)
def fx (x y : Int) := db x*b y+da x*a y*(x+y)+a x*a y
def fy (x y : Int) := fx y x

def label7 (i : Fin 7) : Int := #[3,4,5,-2,-1,1,2][i.val]!
def joinGraph (i j : Fin 7) : Prop :=
  (i.val < 3 ∧ j.val ≥ 3) ∨ (i.val ≥ 3 ∧ j.val < 3) ∨
  (i.val ≥ 3 ∧ j.val ≥ 3 ∧ label7 i = -label7 j)
instance (i j : Fin 7) : Decidable (joinGraph i j) := by unfold joinGraph; infer_instance

theorem join_labels : ∀ i j : Fin 7, label7 i = label7 j ↔ i=j := by decide

theorem join_exact_edges : ∀ i j : Fin 7, f (label7 i) (label7 j)=0 ↔ joinGraph i j := by decide

theorem join_degree : ∀ i : Fin 7, ((List.finRange 7).filter (fun j => decide (joinGraph i j))).length = 4 := by decide

theorem join_leading : ∀ i : Fin 7, b (label7 i)+a (label7 i) ≠ 0 := by decide

theorem join_simple_edges : ∀ i j : Fin 7, joinGraph i j →
    fx (label7 i) (label7 j) ≠ 0 ∧ fy (label7 i) (label7 j) ≠ 0 := by decide

def orderedTriangles (i : Fin 7) : Nat :=
  ((List.finRange 7).flatMap (fun j => (List.finRange 7).map (fun k => (j,k)))).filter
    (fun p => decide (joinGraph i p.1 ∧ joinGraph i p.2 ∧ joinGraph p.1 p.2)) |>.length

theorem join_triangle_invariant : ∀ i : Fin 7, orderedTriangles i = (if i.val < 3 then 4 else 6) := by decide

def joinNum : Int := (-fx 3 1) * (-fx 1 (-1)) * (-fx (-1) 3)
def joinDen : Int := fy 3 1 * fy 1 (-1) * fy (-1) 3

theorem join_holonomy : joinDen ≠ 0 ∧ 5*joinNum = 2*joinDen := by decide

-- The exact final arithmetic gate in the existing Petersen proof.  The
-- premises are the analytic local-degree exhaustion and cubic handshaking.
theorem petersen_no_proper_regular_quotient (m n : Nat)
    (hm : 1 ≤ m) (hn : 4 ≤ n) (he : n % 2 = 0) (h : m*n=10) : m=1 ∧ n=10 := by
  by_cases hm1 : m = 1
  · subst m
    simp at h
    exact ⟨rfl,h⟩
  · have h2 : 2 ≤ m := by omega
    have h3 := Nat.mul_le_mul_right n h2
    rw [h] at h3
    have hn4 : n = 4 := by omega
    rw [hn4] at h
    omega

#print axioms prism_labels
#print axioms prism_symmetric
#print axioms prism_exact_edges
#print axioms prism_degree
#print axioms prism_leading
#print axioms prism_simple_edges
#print axioms prism_no_universal_row_identity
#print axioms prism_holonomy
#print axioms prism_cyclic_bijection
#print axioms prism_cyclic_edges
#print axioms join_labels
#print axioms join_exact_edges
#print axioms join_degree
#print axioms join_leading
#print axioms join_simple_edges
#print axioms join_triangle_invariant
#print axioms join_holonomy
#print axioms petersen_no_proper_regular_quotient

end BrunatMontesHolonomyCritic
