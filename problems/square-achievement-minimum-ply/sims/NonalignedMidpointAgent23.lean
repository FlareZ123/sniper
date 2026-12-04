import Lean

/-! Geometry of midpoint candidates for the square-achievement game.
The point (u,v) is a possible fourth X move in a fork supported by
old nonaxial points (a,b), (c,d). This formulation avoids division. -/
def Mid (a b c d u v : Int) : Prop :=
  ((c-a = 2*(d-b) ∨ c-a = -2*(d-b)) ∧ d ≠ b ∧ 2*u = a+c ∧ (v=b ∨ v=d)) ∨
  ((d-b = 2*(c-a) ∨ d-b = -2*(c-a)) ∧ c ≠ a ∧ 2*v = b+d ∧ (u=a ∨ u=c))

def Nonaligned (p q : Int) : Prop := p ≠ 0 ∧ q ≠ 0 ∧ p ≠ q ∧ p ≠ -q

def OffAxes (p q x y : Int) : Prop := x ≠ 0 ∧ x ≠ p ∧ y ≠ 0 ∧ y ≠ q

def OffIsolated (p q x y : Int) : Prop :=
  ¬ (2*x=p+q ∧ 2*y=p+q) ∧
  ¬ (2*x=p-q ∧ 2*y=q-p) ∧
  ¬ ((p=2*q ∨ p= -2*q) ∧ 2*x=p ∧ (y= -q ∨ y=2*q)) ∧
  ¬ ((q=2*p ∨ q= -2*p) ∧ 2*y=q ∧ (x= -p ∨ x=2*p))

theorem nonaligned_midpoint_disjoint_PQ_PZ (p q x y u v : Int)
    (hn : Nonaligned p q) (ha : OffAxes p q x y)
    (hi : OffIsolated p q x y) :
    ¬ (Mid 0 0 p q u v ∧ Mid 0 0 x y u v) := by
  unfold Nonaligned at hn
  unfold OffAxes at ha
  unfold OffIsolated at hi
  unfold Mid
  intro h
  rcases h with ⟨h1,h2⟩
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

theorem nonaligned_midpoint_disjoint_PQ_QZ (p q x y u v : Int)
    (hn : Nonaligned p q) (ha : OffAxes p q x y)
    (hi : OffIsolated p q x y) :
    ¬ (Mid 0 0 p q u v ∧ Mid p q x y u v) := by
  unfold Nonaligned at hn
  unfold OffAxes at ha
  unfold OffIsolated at hi
  unfold Mid
  intro h
  rcases h with ⟨h1,h2⟩
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

theorem nonaligned_midpoint_disjoint_PZ_QZ (p q x y u v : Int)
    (hn : Nonaligned p q) (ha : OffAxes p q x y) :
    ¬ (Mid 0 0 x y u v ∧ Mid p q x y u v) := by
  unfold Nonaligned at hn
  unfold OffAxes at ha
  unfold Mid
  intro h
  rcases h with ⟨h1,h2⟩
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> omega

theorem nonaligned_one_old_diagonal (p q x y : Int)
    (hn : Nonaligned p q) (hi : OffIsolated p q x y) :
    ¬ ((x=y ∨ x= -y) ∧ (x-p=y-q ∨ x-p= -(y-q))) := by
  unfold Nonaligned at hn
  unfold OffIsolated at hi
  omega

#print axioms nonaligned_midpoint_disjoint_PQ_PZ
#print axioms nonaligned_midpoint_disjoint_PQ_QZ
#print axioms nonaligned_midpoint_disjoint_PZ_QZ
#print axioms nonaligned_one_old_diagonal
