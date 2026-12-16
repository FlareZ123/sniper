import Std

/-! Exact integer certificate for the symmetric bidegree-(3,3) counterexample
    to Brunat--Montes Conjecture 14. The analytic passage from these
    integer equalities to nonsingular complex components is in the manuscript. -/
namespace BrunatMontes99

abbrev GI := Int × Int

def add (u v : GI) : GI := (u.1 + v.1, u.2 + v.2)
def sub (u v : GI) : GI := (u.1 - v.1, u.2 - v.2)
def mul (u v : GI) : GI := (u.1 * v.1 - u.2 * v.2, u.1 * v.2 + u.2 * v.1)
def scale (t : Int) (u : GI) : GI := (t * u.1, t * u.2)

structure Point where
  re : Int
  im : Int
  den : Int
  deriving DecidableEq, Inhabited, Repr

def z (p : Point) : GI := (p.re, p.im)
def same (p q : Point) : Prop := scale q.den (z p) = scale p.den (z q)
instance (p q : Point) : Decidable (same p q) := inferInstanceAs (Decidable (_ = _))

-- Symmetric factor c*x*y - a*(x+y) - 1.
def aa (j : Fin 3) : GI := #[(2,0), (1,0), (2,-1)][j.val]!
def cc (j : Fin 3) : GI := #[(-4,1), (1,0), (-5,4)][j.val]!
def lead (j : Fin 3) (p : Point) : GI := sub (mul (cc j) (z p)) (scale p.den (aa j))
def eval (j : Fin 3) (p q : Point) : GI :=
  sub (sub (mul (cc j) (mul (z p) (z q)))
    (mul (aa j) (add (scale q.den (z p)) (scale p.den (z q)))))
    (p.den * q.den, 0)
def det (j : Fin 3) : GI := sub (0,0) (add (mul (aa j) (aa j)) (cc j))

def pts6 (i : Fin 6) : Point := #[
  ⟨0, 0, 1⟩,
  ⟨-1, 0, 2⟩,
  ⟨-1, 0, 1⟩,
  ⟨-2, -1, 5⟩,
  ⟨-1, 0, 3⟩,
  ⟨-2, 1, 5⟩][i.val]!

def rows6 (i : Fin 6) : Fin 6 × Fin 6 × Fin 6 := #[
  (1, 2, 3),
  (0, 4, 5),
  (3, 0, 4),
  (2, 5, 0),
  (5, 1, 2),
  (4, 3, 1)][i.val]!
def nbr6 (i : Fin 6) (j : Fin 3) : Fin 6 :=
  if j.val = 0 then (rows6 i).1 else if j.val = 1 then (rows6 i).2.1 else (rows6 i).2.2

def pts24 (i : Fin 24) : Point := #[
  ⟨1, 0, 2⟩,
  ⟨-32, -4, 65⟩,
  ⟨-3, 0, 1⟩,
  ⟨-14, -5, 39⟩,
  ⟨-49, 8, 145⟩,
  ⟨-18, 15, 61⟩,
  ⟨-50, -15, 109⟩,
  ⟨-49, -8, 145⟩,
  ⟨-19, 8, 25⟩,
  ⟨-50, 15, 109⟩,
  ⟨-14, 5, 39⟩,
  ⟨-5, 0, 7⟩,
  ⟨-5, 0, 13⟩,
  ⟨-26, -15, 53⟩,
  ⟨-1, 2, 10⟩,
  ⟨-26, 15, 53⟩,
  ⟨-32, 4, 65⟩,
  ⟨-1, -2, 10⟩,
  ⟨-3, 0, 11⟩,
  ⟨-4, 0, 7⟩,
  ⟨-18, -15, 61⟩,
  ⟨-1, 0, 6⟩,
  ⟨-4, 0, 9⟩,
  ⟨-19, -8, 25⟩][i.val]!

def rows24 (i : Fin 24) : Fin 24 × Fin 24 × Fin 24 := #[
  (1, 2, 3),
  (0, 4, 5),
  (6, 0, 7),
  (8, 9, 0),
  (10, 1, 11),
  (12, 13, 1),
  (2, 10, 14),
  (15, 16, 2),
  (3, 17, 12),
  (18, 3, 16),
  (4, 6, 19),
  (20, 21, 4),
  (5, 22, 8),
  (23, 5, 21),
  (22, 23, 6),
  (7, 20, 22),
  (21, 7, 9),
  (19, 8, 20),
  (9, 19, 23),
  (17, 18, 10),
  (11, 15, 17),
  (16, 11, 13),
  (14, 12, 15),
  (13, 14, 18)][i.val]!
def nbr24 (i : Fin 24) (j : Fin 3) : Fin 24 :=
  if j.val = 0 then (rows24 i).1 else if j.val = 1 then (rows24 i).2.1 else (rows24 i).2.2

theorem nonzero_determinants : ∀ j : Fin 3, det j ≠ (0,0) := by decide
theorem distinct_factors : ∀ j k : Fin 3, (aa j, cc j) = (aa k, cc k) → j = k := by decide

def Good {n : Nat} (pts : Fin n → Point) (nbr : Fin n → Fin 3 → Fin n) : Prop :=
  (∀ i, (pts i).den > 0) ∧
  (∀ i k, same (pts i) (pts k) → i = k) ∧
  (∀ i j, lead j (pts i) ≠ (0,0) ∧ eval j (pts i) (pts (nbr i j)) = (0,0) ∧ nbr i j ≠ i) ∧
  (∀ i j k, nbr i j = nbr i k → j = k) ∧
  (∀ i j, nbr (nbr i j) j = i) ∧
  (∀ i, i.val > 0 → ∃ j, (nbr i j).val < i.val)

instance {n : Nat} (pts : Fin n → Point) (nbr : Fin n → Fin 3 → Fin n) : Decidable (Good pts nbr) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_good : Good pts6 nbr6 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem twenty_four_good : Good pts24 nbr24 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem disjoint_points : ∀ i j, ¬ same (pts6 i) (pts24 j) := by decide

#print axioms nonzero_determinants
#print axioms distinct_factors
#print axioms six_good
#print axioms twenty_four_good
#print axioms disjoint_points

end BrunatMontes99
