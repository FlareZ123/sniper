import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CPDB11Agent65

/-- The order-eight witness, with indices starting at zero. -/
def witness (i j : Nat) : Int :=
  if i = j + 1 then 1
  else if j = i + 1 ∨ j = i + 2 ∨ j = i + 6 then 2
  else 0

/-- Exact source population, not just a recurrence hypothesis. -/
def InFamily (n : Nat) (H : Nat → Nat → Int) : Prop :=
  ∀ i j : Fin n,
    if i.val = j.val + 1 then H i.val j.val = 1
    else if i.val > j.val + 1 ∨ i.val = j.val then H i.val j.val = 0
    else H i.val j.val = 0 ∨ H i.val j.val = 1 ∨ H i.val j.val = 2

instance (n : Nat) (H : Nat → Nat → Int) : Decidable (InFamily n H) :=
  inferInstanceAs (Decidable (∀ i j : Fin n,
    if i.val = j.val + 1 then H i.val j.val = 1
    else if i.val > j.val + 1 ∨ i.val = j.val then H i.val j.val = 0
    else H i.val j.val = 0 ∨ H i.val j.val = 1 ∨ H i.val j.val = 2))

theorem witness_in_family : InFamily 8 witness := by decide

/-- Ascending coefficient lists. Addition pads shorter polynomials by zero. -/
def polyAdd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: polyAdd p q

def polyScale (a : Int) (p : List Int) : List Int := p.map (a * ·)

def polyShift (p : List Int) : List Int := 0 :: p

/-- Matrix determinant of xI-H by ordinary first-row Laplace expansion.
    `fuel` is the number of remaining rows; `cols` is the ordered list of
    remaining column indices. This computation does not use a Hessenberg
    recurrence, a table of partitions, or the author's Newton checker. -/
def determinant (H : Nat → Nat → Int) (row : Nat) (cols : List Nat) : Nat → List Int
  | 0 => [1]
  | fuel+1 =>
    (cols.zipIdx).foldl (fun acc (j,k) =>
      if row ≠ j ∧ H row j = 0 then acc else
      let minor := determinant H (row+1) (cols.eraseIdx k) fuel
      let constant := polyScale (-H row j) minor
      let entryProduct := if row = j then polyAdd constant (polyShift minor) else constant
      let signed := if k % 2 = 0 then entryProduct else polyScale (-1) entryProduct
      polyAdd acc signed) []

def characteristic (n : Nat) (H : Nat → Nat → Int) : List Int :=
  determinant H 0 (List.range n) n

/-- The full characteristic polynomial, computed directly by cofactors. -/
theorem exact_characteristic : characteristic 8 witness =
    [-8, -100, -56, 80, 60, -12, -14, 0, 1] := by decide

def height (p : List Int) : Nat := p.foldl (fun a b => max a b.natAbs) 0

theorem witness_height : height (characteristic 8 witness) = 100 := by
  rw [exact_characteristic]
  decide

/-- In particular, a universal order-eight height bound of 96 is false. -/
theorem original_counterexample :
    ∃ H : Nat → Nat → Int, InFamily 8 H ∧ height (characteristic 8 H) > 96 := by
  refine ⟨witness, witness_in_family, ?_⟩
  rw [witness_height]
  decide

#print axioms witness_in_family
#print axioms exact_characteristic
#print axioms original_counterexample

end CPDB11Agent65

namespace CPDB11Agent65.Growth

/-- Gaussian integer arithmetic for an exact complex pole certificate. -/
abbrev G := Int × Int

def mul (u v : G) : G := (u.1*v.1-u.2*v.2, u.1*v.2+u.2*v.1)
def add (u v : G) : G := (u.1+v.1,u.2+v.2)
def scale (a : Int) (u : G) : G := (a*u.1,a*u.2)
def pow (u : G) : Nat → G
  | 0 => (1,0)
  | n+1 => mul u (pow u n)
def normSq (u : G) : Int := u.1^2+u.2^2

def A : G := (442,2097)
def B : Int := 1000
def lengths : List Nat := [2,3,6,7,8,11,12]
/-- If lambda=A/B, the Toeplitz characteristic generating function has
    a pole at 1/lambda for z=Z/(B*A^11). -/
def Z : G := lengths.foldl (fun u l => add u (scale (2*B^l) (pow A (12-l)))) (pow A 12)

theorem exact_pole_inside_unit_evaluation : normSq Z < B^2 * (normSq A)^11 := by decide

theorem pole_rate_strictly_exceeds_2143_1000 : 2143^2 < normSq A := by decide

#print axioms exact_pole_inside_unit_evaluation
#print axioms pole_rate_strictly_exceeds_2143_1000

end CPDB11Agent65.Growth
