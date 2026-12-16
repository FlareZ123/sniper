import Std

/-! Exact positive cubature for the ten degree-three monomials on the
three-variable nonnegative orthant. The 15-scaled moment targets are the
restriction of the quartic-moment/diagonal-Laplacian pairing. -/
namespace LocalSexticMomentsAgent35

abbrev Exp := Nat × Nat × Nat
structure Atom where
  w : Nat
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def eval (a : Atom) (e : Exp) : Nat :=
  a.w * a.x ^ e.1 * a.y ^ e.2.1 * a.z ^ e.2.2

def moment (xs : List Atom) (e : Exp) : Nat :=
  (xs.map (fun a => eval a e)).sum

def exps : List Exp :=
  [(3,0,0),(0,3,0),(0,0,3),
   (2,1,0),(1,2,0),(2,0,1),(1,0,2),(0,2,1),(0,1,2),(1,1,1)]

def axes (a b c : Nat) : List Atom :=
  [⟨a,1,0,0⟩,⟨b,0,1,0⟩,⟨c,0,0,1⟩]

def q0 : List Atom := axes 390 390 390 ++
  [⟨30,1,1,0⟩,⟨30,1,0,1⟩,⟨30,0,1,1⟩]

def q1 : List Atom := axes 240 240 420 ++
  [⟨180,1,1,0⟩,⟨30,1,1,1⟩]

def q2 : List Atom := axes 170 170 102 ++
  [⟨30,1,1,2⟩,⟨2,5,0,3⟩,⟨2,0,5,3⟩]

def q3 : List Atom := axes 120 120 120 ++
  [⟨120,1,1,0⟩,⟨120,1,0,1⟩,⟨120,0,1,1⟩,⟨90,1,1,1⟩]

def swap23 (xs : List Atom) : List Atom := xs.map fun a => ⟨a.w,a.x,a.z,a.y⟩
def swap13 (xs : List Atom) : List Atom := xs.map fun a => ⟨a.w,a.z,a.y,a.x⟩

-- Bits are the pairs 12, 13, 23, respectively.
def quad : Bool → Bool → Bool → List Atom
  | false, false, false => q0
  | true, false, false => q1
  | false, true, false => swap23 q1
  | false, false, true => swap13 q1
  | false, true, true => q2
  | true, false, true => swap23 q2
  | true, true, false => swap13 q2
  | true, true, true => q3

def bit (b : Bool) : Nat := if b then 1 else 0

def target (a b c : Bool) : List Nat :=
  [450,450,450,
   30+180*bit a,30+180*bit a,
   30+180*bit b,30+180*bit b,
   30+180*bit c,30+180*bit c,
   30*(bit a + bit b + bit c)]

theorem exact_corner_moments (a b c : Bool) :
    exps.map (moment (quad a b c)) = target a b c := by
  cases a <;> cases b <;> cases c <;> decide

def axisWeight (xs : List Atom) (x y z : Nat) : Nat :=
  ((xs.filter fun a => a.x == x && a.y == y && a.z == z).map Atom.w).sum

theorem all_axes_lower (a b c : Bool) :
    102 ≤ axisWeight (quad a b c) 1 0 0 ∧
    102 ≤ axisWeight (quad a b c) 0 1 0 ∧
    102 ≤ axisWeight (quad a b c) 0 0 1 := by
  cases a <;> cases b <;> cases c <;> decide

theorem all_one_corner_support :
    0 < axisWeight q3 1 0 0 ∧ 0 < axisWeight q3 0 1 0 ∧
    0 < axisWeight q3 0 0 1 ∧ 0 < axisWeight q3 1 1 0 ∧
    0 < axisWeight q3 1 0 1 ∧ 0 < axisWeight q3 0 1 1 ∧
    0 < axisWeight q3 1 1 1 := by decide

-- The real proof uses the same identities over R; these unrestricted
-- rational identities check the interpolation algebra without mathlib.
def lambdas (a b c : Rat) : List Rat :=
  [(1-a)*(1-b)*(1-c),a*(1-b)*(1-c),(1-a)*b*(1-c),(1-a)*(1-b)*c,
   (1-a)*b*c,a*(1-b)*c,a*b*(1-c),a*b*c]

theorem lambda_total (a b c : Rat) : (lambdas a b c).sum = 1 := by
  simp [lambdas, List.sum_cons]
  grind

theorem lambda_edge12 (a b c : Rat) :
    a*(1-b)*(1-c)+a*(1-b)*c+a*b*(1-c)+a*b*c = a := by grind

theorem lambda_edge13 (a b c : Rat) :
    (1-a)*b*(1-c)+(1-a)*b*c+a*b*(1-c)+a*b*c = b := by grind

theorem lambda_edge23 (a b c : Rat) :
    (1-a)*(1-b)*c+(1-a)*b*c+a*(1-b)*c+a*b*c = c := by grind

theorem scaled_pair (s t c : Rat) :
    2*t*(s*s)+12*s*(s*t*c) = s*s*t*(2+12*c) := by grind

theorem scaled_triple (s t u a b c : Rat) :
    2*(s*(t*u*c)+t*(s*u*b)+u*(s*t*a)) = s*t*u*(2*(a+b+c)) := by grind

theorem lambdas_nonnegative (a b c : Rat)
    (ha : 0 ≤ a) (ha' : a ≤ 1) (hb : 0 ≤ b) (hb' : b ≤ 1)
    (hc : 0 ≤ c) (hc' : c ≤ 1) :
    ∀ x ∈ lambdas a b c, 0 ≤ x := by
  have hna : 0 ≤ 1 - a := by grind
  have hnb : 0 ≤ 1 - b := by grind
  have hnc : 0 ≤ 1 - c := by grind
  simp [lambdas]
  exact ⟨Rat.mul_nonneg (Rat.mul_nonneg hna hnb) hnc,
    Rat.mul_nonneg (Rat.mul_nonneg ha hnb) hnc,
    Rat.mul_nonneg (Rat.mul_nonneg hna hb) hnc,
    Rat.mul_nonneg (Rat.mul_nonneg hna hnb) hc,
    Rat.mul_nonneg (Rat.mul_nonneg hna hb) hc,
    Rat.mul_nonneg (Rat.mul_nonneg ha hnb) hc,
    Rat.mul_nonneg (Rat.mul_nonneg ha hb) hnc,
    Rat.mul_nonneg (Rat.mul_nonneg ha hb) hc⟩

#print axioms scaled_pair
#print axioms scaled_triple
#print axioms lambdas_nonnegative
#print axioms exact_corner_moments
#print axioms all_axes_lower
#print axioms all_one_corner_support
#print axioms lambda_total
#print axioms lambda_edge12
#print axioms lambda_edge13
#print axioms lambda_edge23

end LocalSexticMomentsAgent35
