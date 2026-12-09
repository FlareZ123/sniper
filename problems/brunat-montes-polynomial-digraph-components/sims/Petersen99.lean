import Std

namespace Petersen99

/- Integer pairs represent a+b*w, where w^2=-3. -/
abbrev ZW := Int × Int

def add (u v : ZW) : ZW := (u.1+v.1,u.2+v.2)
def sub (u v : ZW) : ZW := (u.1-v.1,u.2-v.2)
def mul (u v : ZW) : ZW := (u.1*v.1-3*u.2*v.2,u.1*v.2+u.2*v.1)
def scale (n : Int) (u : ZW) : ZW := (n*u.1,n*u.2)
def pow (u : ZW) : Nat → ZW
  | 0 => (1,0)
  | n+1 => mul u (pow u n)

structure Point where
  num : ZW
  den : ZW
  deriving DecidableEq, Repr, Inhabited

def points (i : Fin 10) : Point := #[
  ⟨(1,0),(0,0)⟩, ⟨(0,0),(1,0)⟩, ⟨(1,0),(1,0)⟩, ⟨(-1,0),(1,0)⟩,
  ⟨(0,1),(2,0)⟩, ⟨(0,-1),(2,0)⟩, ⟨(3,1),(2,0)⟩, ⟨(3,-1),(2,0)⟩,
  ⟨(-3,-1),(2,0)⟩, ⟨(-3,1),(2,0)⟩][i.val]!

def move (p : Point) : Point := ⟨p.den,sub p.num (scale 2 p.den)⟩
def cross (p q : Point) : ZW := sub (mul p.num q.den) (mul q.num p.den)
def masks (i : Fin 10) : Nat := #[3,12,20,24,17,18,10,9,5,6][i.val]!

def pc (i j : Nat) : Int :=
  (#[#[-9,0,-12,0],#[0,27,0,-6],#[-12,0,5,0],#[0,-6,0,6]].getD i #[]).getD j 0

def ev (p q : Point) : ZW :=
  (List.range 4).foldl (fun s i => (List.range 4).foldl (fun r j =>
    add r (scale (pc i j) (mul (mul (pow p.num i) (pow p.den (3-i)))
      (mul (pow q.num j) (pow q.den (3-j)))))) s) (0,0)

def adj (i j : Fin 10) : Prop := ev (points i) (points j) = (0,0)
instance (i j : Fin 10) : Decidable (adj i j) := inferInstanceAs (Decidable (_ = _))

-- All exact homogeneous labels remain finite and distinct after x↦1/(x-2).
theorem finite_labels : ∀ i : Fin 10, (move (points i)).den ≠ (0,0) := by decide
theorem distinct_labels : ∀ i j : Fin 10, cross (move (points i)) (move (points j)) = (0,0) ↔ i=j := by decide

theorem exact_petersen : ∀ i j : Fin 10, adj i j ↔ (masks i &&& masks j)=0 := by decide
theorem degree_three : ∀ i : Fin 10, ((List.finRange 10).filter (fun j => decide (adj i j))).length=3 := by decide
theorem loopless : ∀ i : Fin 10, ¬ adj i i := by decide
theorem diameter_two : ∀ i j : Fin 10, i=j ∨ adj i j ∨ ∃ k : Fin 10, adj i k ∧ adj k j := by decide

/- Coefficient certificate for A(x)B(y)-B(x)A(y)=(x-y)P(x,y)R(x,y).
   All degrees in the displayed identity are at most 10 in either variable. -/
def ac (i : Nat) : Int := #[0,27,0,0,0,-36,0,13,0,-4,0].getD i 0
def bc (i : Nat) : Int := #[324,0,1620,0,-1935,0,90,0,220,0,24].getD i 0

def rc (i j : Nat) : Int :=
  (#[#[-972,0,1296,0,-432,0,108],
     #[0,1944,0,-2565,0,1062,0],
     #[1296,0,-2673,0,2151,0,108],
     #[0,-2565,0,3807,0,-66,0],
     #[-432,0,2151,0,-360,0,-36],
     #[0,1062,0,-66,0,-212,0],
     #[108,0,108,0,-36,0,16]].getD i #[]).getD j 0

def pr (i j : Nat) : Int :=
  (List.range 4).foldl (fun s k => (List.range 4).foldl (fun r l =>
    if k≤i ∧ l≤j then r+pc k l*rc (i-k) (j-l) else r) s) 0

def rhs (i j : Nat) : Int :=
  (if i=0 then 0 else pr (i-1) j) - (if j=0 then 0 else pr i (j-1))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem invariant_coefficients : ∀ i j : Fin 11,
  ac i.val*bc j.val-bc i.val*ac j.val=rhs i.val j.val := by decide

def evalHom (cs : Nat → Int) (p : Point) : ZW :=
  (List.range 11).foldl (fun s i =>
    add s (scale (cs i) (mul (pow p.num i) (pow p.den (10-i))))) (0,0)

theorem fiber_zero : ∀ i : Fin 10, evalHom ac (points i) = (0,0) := by decide
theorem denominator_nonzero : ∀ i : Fin 10, evalHom bc (points i) ≠ (0,0) := by decide

#print axioms finite_labels
#print axioms distinct_labels
#print axioms exact_petersen
#print axioms degree_three
#print axioms loopless
#print axioms diameter_two
#print axioms invariant_coefficients
#print axioms fiber_zero
#print axioms denominator_nonzero

end Petersen99
