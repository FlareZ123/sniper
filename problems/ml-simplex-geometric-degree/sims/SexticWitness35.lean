import Std

namespace SexticWitness35

structure Term where
  ex : Nat
  ey : Nat
  ez : Nat
  coeff : Rat
  deriving DecidableEq, Repr

def Term.degree (t : Term) : Nat := t.ex + t.ey + t.ez
def Term.exp (t : Term) : Nat × Nat × Nat := (t.ex,t.ey,t.ez)
def Term.eval (t : Term) (x y z : Rat) : Rat := t.coeff * x^t.ex * y^t.ey * z^t.ez

def evaluate (ts : List Term) (x y z : Rat) : Rat := (ts.map (fun t => t.eval x y z)).sum

def Reduced (ts : List Term) : Prop :=
  (ts.map Term.exp).Nodup ∧ (ts.all (fun t => decide (0 < t.coeff ∧ 0 < t.degree))) = true

def Normalized (ts : List Term) : Prop :=
  ∀ x y z : Rat, 0 ≤ x → 0 ≤ y → 0 ≤ z → x+y+z=1 → evaluate ts x y z = 1

def MaxDeg (ts : List Term) : Nat := ts.foldl (fun d t => max d t.degree) 0

def Term.axis (t : Term) (i : Nat) : Nat := if i=0 then t.ex else if i=1 then t.ey else t.ez

def LocalPoints (ts : List Term) (i : Nat) : List (Nat × Nat) :=
  ts.map (fun t => (t.axis i, MaxDeg ts - t.degree))

-- If both intercepts occur, and every exponent point is on or above the
-- segment joining them, the Newton complement has twice-area a*b.
def LocalTriangle (ps : List (Nat × Nat)) (a b : Nat) : Prop :=
  (a,0) ∈ ps ∧ (0,b) ∈ ps ∧
  (ps.all (fun p => decide (b*p.1+a*p.2 ≥ a*b))) = true

-- Base-free cubic and normalized monomial substitution: h - m + m*k.
theorem composition_identity (h m k : Rat) (hh : h=1) (hk : k=1) : h-m+m*k=1 := by
  rw [hh,hk]
  grind

def cubic (x y z : Rat) : Rat := x^3+y^3+z^3+3*x*y+3*x*z+3*y^2*z+3*y*z^2

theorem cubic_norm (x y z : Rat) (h : x+y+z=1) : cubic x y z=1 := by
  unfold cubic
  grind

def n12 : List Term := [
  ⟨0,0,6,1⟩, ⟨0,1,2,3⟩, ⟨0,1,5,3⟩, ⟨0,2,1,3⟩, ⟨0,2,4,3⟩,
  ⟨0,3,0,1⟩, ⟨0,3,3,1⟩, ⟨1,0,1,3⟩, ⟨1,0,4,3⟩, ⟨1,1,0,3⟩,
  ⟨1,1,3,3⟩, ⟨3,0,0,1⟩, ⟨3,0,3,1⟩]

theorem n12_reduced : Reduced n12 := by unfold Reduced; decide

theorem n12_count : n12.length=13 := by decide

theorem n12_maxdeg : MaxDeg n12=6 := by decide

theorem n12_normalized : Normalized n12 := by
  intro x y z _ _ _ h
  have h1 := cubic_norm x y z h
  have hc := composition_identity (cubic x y z) (z^3) (cubic x y z) h1 h1
  simp [evaluate, n12, Term.eval, cubic] at hc ⊢
  grind

theorem n12_x_basefree : (0,0) ∈ LocalPoints n12 0 := by decide

theorem n12_y_basefree : (0,0) ∈ LocalPoints n12 1 := by decide

theorem n12_z_triangle : LocalTriangle (LocalPoints n12 2) 3 3 := by unfold LocalTriangle; decide

theorem n12_degree_arithmetic : 6^2 - 3*3 = (27:Nat) := by decide

-- Split z^5 in a base-free quintic by multiplication with x+y+z.
def quintic (x y z : Rat) : Rat := x^5+(y+z)^5+5*x^3*(y+z)+5*x*(y+z)^2

theorem quintic_norm (x y z : Rat) (h : x+y+z=1) : quintic x y z=1 := by
  unfold quintic
  grind

def n13 : List Term := [
  ⟨0,0,6,1⟩, ⟨0,1,4,5⟩, ⟨0,1,5,1⟩, ⟨0,2,3,10⟩, ⟨0,3,2,10⟩,
  ⟨0,4,1,5⟩, ⟨0,5,0,1⟩, ⟨1,0,2,5⟩, ⟨1,0,5,1⟩, ⟨1,1,1,10⟩,
  ⟨1,2,0,5⟩, ⟨3,0,1,5⟩, ⟨3,1,0,5⟩, ⟨5,0,0,1⟩]

theorem n13_reduced : Reduced n13 := by unfold Reduced; decide

theorem n13_count : n13.length=14 := by decide

theorem n13_maxdeg : MaxDeg n13=6 := by decide

theorem n13_normalized : Normalized n13 := by
  intro x y z _ _ _ h
  have h1 := quintic_norm x y z h
  have hc := composition_identity (quintic x y z) (z^5) (x+y+z) h1 h
  simp [evaluate, n13, Term.eval, quintic] at hc ⊢
  grind

theorem n13_x_basefree : (0,0) ∈ LocalPoints n13 0 := by decide

theorem n13_y_basefree : (0,0) ∈ LocalPoints n13 1 := by decide

theorem n13_z_triangle : LocalTriangle (LocalPoints n13 2) 5 1 := by unfold LocalTriangle; decide

theorem n13_degree_arithmetic : 6^2 - 5*1 = (31:Nat) := by decide

-- Hadamard squared column-norm product for all augmented minors of order <=15.
-- At most one RHS, three degree-one, six degree-two, and five degree-three columns.
theorem sextic_minor_bound : 35169*4653^3*639^6*93^5 < (2:Nat)^141 := by decide

theorem sextic_backsub_bound : 15*(2:Nat)^142 < (2:Nat)^256 := by decide

#print axioms n12_reduced
#print axioms n12_count
#print axioms n12_maxdeg
#print axioms n12_normalized
#print axioms n12_x_basefree
#print axioms n12_y_basefree
#print axioms n12_z_triangle
#print axioms n12_degree_arithmetic
#print axioms n13_reduced
#print axioms n13_count
#print axioms n13_maxdeg
#print axioms n13_normalized
#print axioms n13_x_basefree
#print axioms n13_y_basefree
#print axioms n13_z_triangle
#print axioms n13_degree_arithmetic
#print axioms sextic_minor_bound
#print axioms sextic_backsub_bound
end SexticWitness35
