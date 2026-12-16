import Std

namespace MarkedCut2

-- A change of rank moves u across precisely the vertices in a list.
-- Each interior vertex w of the corner interval has u->w, so its
-- pair contribution to the loss is nonpositive. Other pairs cost <= 1.
def loss (out reverse : Bool) : Int :=
  (if reverse then 1 else 0) - (if out then 1 else 0)

theorem pair_bound (out reverse : Bool) : loss out reverse ≤ 1 := by
  cases out <;> cases reverse <;> decide

theorem interior_bound (reverse : Bool) : loss true reverse ≤ 0 := by
  cases reverse <;> decide

def totalLoss : List (Bool × Bool) → Int
  | [] => 0
  | x :: xs => loss x.1 x.2 + totalLoss xs

def outsiders : List (Bool × Bool) → Nat
  | [] => 0
  | x :: xs => (if x.1 then 0 else 1) + outsiders xs

theorem move_bound (xs : List (Bool × Bool)) : totalLoss xs ≤ (outsiders xs : Int) := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    cases x with
    | mk out rev =>
      cases out <;> cases rev <;> simp [totalLoss, outsiders, loss] <;> omega

-- The cost for q moved vertices of W in the nonrotation family.
-- For 2 <= q <= n-3, q(n-q)-3 >= 2n-7.
-- The difference factors as (q-2)(n-q-2).
theorem rotation_lower {n q : Int} (hq : 2 ≤ q) (hn : q ≤ n-3) :
    2*n-7 ≤ q*(n-q)-3 := by
  have h := Int.mul_nonneg (show 0 ≤ q-2 by omega) (show 0 ≤ n-q-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  omega

-- Interior points of a clone block add q(w-q) crossings, while the
-- external contribution is affine. After multiplying by w, it is
-- bounded below by w times the smaller endpoint crossing count.
theorem clone_interpolation {w q a b m : Int}
    (hq : 0 ≤ q) (hw : q ≤ w) (ha : m ≤ a) (hb : m ≤ b) :
    w*m ≤ (w-q)*a + q*b := by
  have h1 := Int.mul_nonneg (show 0 ≤ w-q by omega) (show 0 ≤ a-m by omega)
  have h2 := Int.mul_nonneg hq (show 0 ≤ b-m by omega)
  simp only [Int.mul_sub, Int.sub_mul] at h1 h2 ⊢
  omega

theorem derivative_scaling {M d c : Nat} (h : 2*d ≤ M) :
    0 ≤ ((M : Int)-2*(d : Int))*(c : Int) := by
  exact Int.mul_nonneg (by omega) (by omega)

-- The three-vertex lower-degree example a=(1,1,2), mark 1->0.
-- Regular arcs: 0->1, 1->2, 2->0, 2->1.
def asc (x y z : Nat) : Nat :=
  (if x<y then 1 else 0) + (if y<z then 1 else 0) +
  (if z<x then 1 else 0) + (if z<y then 1 else 0)

def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | a+1, b+1 => binom a b + binom a (b+1)

def words : List (Nat × Nat × Nat) :=
  (List.range 3).flatMap fun x =>
    (List.range 3).flatMap fun y => (List.range 3).map fun z => (x,y,z)

def coefficient (d : Nat) (marked : Bool) : Nat :=
  (words.map fun (x,y,z) =>
    if x≠y ∧ x≠z ∧ y≠z ∧ (marked=false ∨ y<x)
    then binom (asc x y z) d else 0).sum

theorem lower_degree_bound (x y z : Nat) (h : y<x) : asc x y z ≤ 2 := by
  unfold asc
  split <;> split <;> split <;> split <;> omega

theorem unmarked_degree_bound (x y z : Nat) : asc x y z ≤ 3 := by
  unfold asc
  split <;> split <;> split <;> split <;> omega

-- Not a negative monomial coefficient: the e3 coefficient is negative
-- after triangular basis conversion. The coefficients of m_(2,1) in
-- e1^3 and e1 e2 are 3 and 1; those of m_(1,1,1)
-- coefficients 6,3,1 respectively.
def mono21 (d : Nat) (marked : Bool) : Nat :=
  ([(0,0,1),(0,1,0),(1,0,0)].map fun (x,y,z) =>
    if marked=false ∨ y<x then binom (asc x y z) d else 0).sum

theorem lower_degree_e3 :
    ((coefficient 3 false : Int)-(coefficient 2 true : Int)) -
      3*((mono21 3 false : Int)-(mono21 2 true : Int)) = -1 := by decide

#print axioms move_bound
#print axioms rotation_lower
#print axioms clone_interpolation
#print axioms derivative_scaling
#print axioms lower_degree_bound
#print axioms unmarked_degree_bound
#print axioms lower_degree_e3
end MarkedCut2
