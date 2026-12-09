import Std

namespace PaletteCubicDecor47

/-- Edge labels 1,3; any two degree-two adjacent vertices share one edge. -/
theorem internal_step (a b c : Nat) (ha : a < 2) (hb : b < 2) (hc : c < 2) :
    ((1 + 2*a + (1 + 2*b)) % 8 ≠ (1 + 2*b + (1 + 2*c)) % 8) ↔ a ≠ c := by
  omega

/-- A path's bit sequence repeats every four steps: a,b,1-a,1-b. -/
def bitAt (a b i : Nat) : Nat :=
  if i%4=0 then a else if i%4=1 then b else if i%4=2 then 1-a else 1-b

theorem bitAt_range (a b i : Nat) (ha : a < 2) (hb : b < 2) : bitAt a b i < 2 := by
  unfold bitAt
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem bitAt_opposite (a b i : Nat) (ha : a < 2) (hb : b < 2) :
    bitAt a b i + bitAt a b (i+2) = 1 := by
  unfold bitAt
  repeat
    first | omega | split

theorem odd_path_terminal (a b k : Nat) (ha : a < 2) :
    bitAt a b (2*k) = if k % 2 = 0 then a else 1-a := by
  unfold bitAt
  repeat
    first | omega | split

/-- Opposite endpoint bits give contribution four; equal bits give two or six. -/
theorem cycle_contribution (a b : Nat) (ha : a < 2) (hb : b < 2) :
    ((a ≠ b) → (1+2*a)+(1+2*b)=4) ∧
    ((a=b) → ((1+2*a)+(1+2*b)=2 ∨ (1+2*a)+(1+2*b)=6)) := by
  omega

/-- On a cubic star, an even red degree 0 or 2 is feasible for every
    prescribed incident bit, except the combination degree 0, bit 1. -/
theorem even_neighbor (r e : Nat) (hr : r = 0 ∨ r = 2) (he : e < 2) :
    (∃ x y : Nat, x < 2 ∧ y < 2 ∧ e+x+y=r) ↔ e ≤ r := by
  constructor
  · rintro ⟨x,y,hx,hy,h⟩
    omega
  · intro h
    by_cases h0 : r=0
    · exact ⟨0,0,by omega,by omega,by omega⟩
    · exact ⟨1,1-e,by omega,by omega,by omega⟩

/-- Every residual parity can be attained with two free incidences. Toggling
    both free incidences preserves parity and flips the two exterior bits. -/
theorem neighbor_toggle (e p : Nat) (he : e < 2) (hp : p < 2) :
    ∃ x y : Nat, x < 2 ∧ y < 2 ∧ (e+x+y)%2=p ∧
      (e+(1-x)+(1-y))%2=p := by
  refine ⟨0,(p+e)%2,by omega,by omega,?_,?_⟩ <;> omega

/-- Exactly one of the two even degrees supplies the opposite high bit. -/
theorem opposite_high (t w : Nat) (ht : t < 2) (hw : w < 2) :
    ∃ r : Nat, ((r=0 ∨ r=2) ∧ (r+2*t)%4 = 2*(1-w)) ∧
       ∀ y : Nat, ((y=0 ∨ y=2) ∧ (y+2*t)%4 = 2*(1-w)) → y=r := by
  refine ⟨2*((1-w+t)%2),?_,?_⟩
  · omega
  · intro y hy
    omega

/-- A flexible decoration supplies either high bit without changing parity. -/
theorem flexible_high (r a w : Nat) (h : (r+a)%2 = w%2) :
    ∃ s : Nat, s<2 ∧ (r+a+2*s)%4 = w%4 := by
  refine ⟨((w%4 + 4 - (r+a)%4)%4)/2,by omega,?_⟩
  omega

/-- Cubic bipartite closed-star boundary is a multiple of three. -/
theorem cubic_boundary (A B e b : Nat) (hA : 3*A=e+b) (hB : 3*B=e)
    (hb : b>0) : A>B ∧ b%3=0 ∧ b≥3 := by
  omega

/-- If the sum of all remaining incidences has even parity, two singleton
    residual demands either both hold or both need toggling. -/
theorem two_residual (a b p q : Nat) (h : (a+b)%2=(p+q)%2) :
    (a%2=p%2 ∧ b%2=q%2) ∨ (a%2≠p%2 ∧ b%2≠q%2) := by
  omega

/-- In the all-fixed K3,3 exception, both shores are monochromatic and opposite.
    The explicit matrix has row sums 2,3,1 and column sums 2,2,2. -/
def exMatrix : List (List Nat) := [[1,1,0],[1,1,1],[0,0,1]]

theorem K33_matrix : exMatrix.map List.sum = [2,3,1] ∧
    ((List.range 3).map fun i => (exMatrix.map fun row => row[i]!).sum) = [2,2,2] := by decide

end PaletteCubicDecor47

#print axioms PaletteCubicDecor47.internal_step
#print axioms PaletteCubicDecor47.bitAt_opposite
#print axioms PaletteCubicDecor47.odd_path_terminal
#print axioms PaletteCubicDecor47.cycle_contribution
#print axioms PaletteCubicDecor47.even_neighbor
#print axioms PaletteCubicDecor47.neighbor_toggle
#print axioms PaletteCubicDecor47.opposite_high
#print axioms PaletteCubicDecor47.flexible_high
#print axioms PaletteCubicDecor47.cubic_boundary
#print axioms PaletteCubicDecor47.two_residual
#print axioms PaletteCubicDecor47.K33_matrix
