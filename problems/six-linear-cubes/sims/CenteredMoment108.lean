import Std
set_option warningAsError true

namespace CenteredMoment108

abbrev Atoms := List (Int × Int)

def mass : Atoms → Int
  | [] => 0
  | (w, _) :: rest => w + mass rest

def first : Atoms → Int
  | [] => 0
  | (w, x) :: rest => w*x + first rest

def second : Atoms → Int
  | [] => 0
  | (w, x) :: rest => w*x*x + second rest

def third : Atoms → Int
  | [] => 0
  | (w, x) :: rest => w*x*x*x + third rest

def shift (c : Int) : Atoms → Atoms
  | [] => []
  | (w,x) :: rest => (w,x+c) :: shift c rest

theorem shiftMass (s : Atoms) (c : Int) : mass (shift c s) = mass s := by
  induction s with
  | nil => rfl
  | cons p rest ih =>
    rcases p with ⟨w,x⟩
    simp [shift, mass, ih]

theorem shiftFirst (s : Atoms) (c : Int) :
    first (shift c s) = first s + c * mass s := by
  induction s with
  | nil => simp [shift,first,mass]
  | cons p rest ih =>
    rcases p with ⟨w,x⟩
    simp only [shift, first, mass, ih]
    grind

theorem shiftSecond (s : Atoms) (c : Int) :
    second (shift c s) = second s + 2*c*first s + c*c*mass s := by
  induction s with
  | nil => simp [shift,first,second,mass]
  | cons p rest ih =>
    rcases p with ⟨w,x⟩
    simp only [shift, second, first, mass, ih]
    grind

theorem shiftThird (s : Atoms) (c : Int) :
    third (shift c s) = third s + 3*c*second s + 3*c*c*first s + c*c*c*mass s := by
  induction s with
  | nil => simp [shift,first,second,third,mass]
  | cons p rest ih =>
    rcases p with ⟨w,x⟩
    simp only [shift, third, second, first, mass, ih]
    grind

/-- Adding a zero-valued atom balances the masses without changing the
    first three raw moments. All common shifts then preserve the equality. -/
theorem augmentedShift (h l : Atoms) (delta c : Int)
    (hm : mass h = delta + mass l)
    (h1 : first h = first l)
    (h2 : second h = second l)
    (h3 : third h = third l) :
    mass (shift c h) = mass (shift c ((delta,0)::l)) ∧
    first (shift c h) = first (shift c ((delta,0)::l)) ∧
    second (shift c h) = second (shift c ((delta,0)::l)) ∧
    third (shift c h) = third (shift c ((delta,0)::l)) := by
  simp [shiftMass, shiftFirst, shiftSecond, shiftThird, mass, first, second, third, hm, h1, h2, h3]

/-- The order-two and order-three constraints are the binomial
    coefficient constraints of a pair of integer linear cubes. -/
theorem cubeExpansion (a b x : Int) :
    (a*x+b)^3 = a^3*x^3 + 3*a*a*b*x*x + 3*a*b*b*x + b^3 := by
  grind

/-- Weighted two-value extremal identity: this is the numerator identity
    behind the standardized skewness formula, with variance factored out. -/
theorem twoLevel (q r u v : Int) :
    (q+r)*(q*u*u+r*v*v) - (q*u+r*v)^2 = q*r*(u-v)^2 := by
  grind

theorem twoLevelThird (q r u v : Int) :
    (q+r)^2*(q*u^3+r*v^3) - 3*(q+r)*(q*u+r*v)*(q*u*u+r*v*v)
      + 2*(q*u+r*v)^3 = q*r*(r-q)*(u-v)^3 := by
  grind

/-- The projective roots e_i-e_j over F_3 are the reductions allowed
    by the exceptional-intercept residue theorem. No two independent roots
    have both their sum and difference in the root set. -/
def roots : List (List Nat) := (List.range 6).flatMap fun i =>
  ((List.range 6).filter fun j => j != i).map fun j =>
    (List.range 6).map fun k => if k == i then 1 else if k == j then 2 else 0

def neg3 (x : List Nat) : List Nat := x.map fun t => (3-t)%3

def add3 (x y : List Nat) : List Nat := (x.zip y).map fun (a,b) => (a+b)%3

def independentRootCheck : Bool := roots.all fun x => roots.all fun y =>
  if x == y || x == neg3 y then true
  else !(roots.contains (add3 x y) && roots.contains (add3 x (neg3 y)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem noIndependentRootPlane : independentRootCheck = true := by decide

end CenteredMoment108

#print axioms CenteredMoment108.shiftMass
#print axioms CenteredMoment108.shiftFirst
#print axioms CenteredMoment108.shiftSecond
#print axioms CenteredMoment108.shiftThird
#print axioms CenteredMoment108.augmentedShift
#print axioms CenteredMoment108.cubeExpansion
#print axioms CenteredMoment108.twoLevel
#print axioms CenteredMoment108.twoLevelThird
#print axioms CenteredMoment108.noIndependentRootPlane
