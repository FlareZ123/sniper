import Std

namespace ParityTransfer13

-- The internal transitive phase's mixed difference is independent of
-- the first and fourth cumulative values. Integer weights suffice for
-- the exact finite identity; the real-valued analogue is the same algebra.
theorem internal_mixed (F f1 f2 f3 f4 : Int) :
    (F - 2 * (f2 - f1)) + (F - 2 * (f4 - f3))
      - (F - 2 * (f3 - f1)) - (F - 2 * (f4 - f2)) =
      4 * (f3 - f2) := by omega

def sign (b : Bool) : Int := if b then -1 else 1

def bit (b : Bool) : Int := if b then 1 else 0

-- Exterior single-label corrections cancel exactly, leaving only
-- pair-overlap terms, for every possible realized defect profile.
theorem exterior_mixed (a b c d : Bool) :
    sign a * sign b + sign c * sign d
      - sign a * sign c - sign b * sign d =
    4 * (bit a * bit b + bit c * bit d - bit a * bit c - bit b * bit d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem exterior_factor (a b c d : Bool) :
    sign a * sign b + sign c * sign d
      - sign a * sign c - sign b * sign d =
    (sign a - sign d) * (sign b - sign c) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- A monotone target has nonnegative mixed difference, with support
-- exactly where its threshold falls between the middle ranks.
theorem monotone_mixed (a b c d : Bool)
    (h : (a.toNat <= b.toNat ∧ b.toNat <= c.toNat ∧ c.toNat <= d.toNat) ∨
         (d.toNat <= c.toNat ∧ c.toNat <= b.toNat ∧ b.toNat <= a.toNat)) :
    sign a * sign b + sign c * sign d
      - sign a * sign c - sign b * sign d = (if b != c then 4 else 0) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [sign]

-- Local syndrome restoration: changing a fair alternative adds its
-- XOR difference, independently of the already-fixed contribution.
theorem restore_one (base a b choose : Bool) :
    (base ^^ (if choose then b else a)) =
      ((base ^^ a) ^^ (if choose then a ^^ b else false)) := by
  cases base <;> cases a <;> cases b <;> cases choose <;> decide

def xorAll : List Bool → Bool
  | [] => false
  | x :: xs => x ^^ xorAll xs

def restore (base : Bool) (pairs : List (Bool × Bool × Bool)) : Bool :=
  base ^^ xorAll (pairs.map fun (a,b,c) => if c then b else a)

def baseProfile (base : Bool) (pairs : List (Bool × Bool × Bool)) : Bool :=
  base ^^ xorAll (pairs.map fun (a,_,_) => a)

def deltaProfile (pairs : List (Bool × Bool × Bool)) : Bool :=
  xorAll (pairs.map fun (a,b,c) => if c then a ^^ b else false)

theorem xorAll_restore (pairs : List (Bool × Bool × Bool)) :
    xorAll (pairs.map fun (a,b,c) => if c then b else a) =
      (xorAll (pairs.map fun (a,_,_) => a) ^^ deltaProfile pairs) := by
  induction pairs with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b,c⟩
    simp only [List.map_cons, xorAll, deltaProfile] at ih ⊢
    rw [ih]
    generalize xorAll (List.map (fun x : Bool × Bool × Bool => x.1) ps) = x
    generalize xorAll (List.map (fun x : Bool × Bool × Bool => if x.2.2 then x.1 ^^ x.2.1 else false) ps) = y
    cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> decide

theorem affine_restore (base : Bool) (pairs : List (Bool × Bool × Bool)) :
    restore base pairs = (baseProfile base pairs ^^ deltaProfile pairs) := by
  unfold restore baseProfile
  rw [xorAll_restore]
  generalize xorAll (List.map (fun x : Bool × Bool × Bool => x.1) pairs) = a
  generalize deltaProfile pairs = b
  cases base <;> cases a <;> cases b <;> decide

-- All-off-diagonal ones matrix (I + J): action is XOR-all plus
-- each coordinate. On every even-length bit vector it is an involution.
def oddLen : List Bool → Bool
  | [] => false
  | _ :: xs => !oddLen xs

theorem oddLen_map (q : Bool) (xs : List Bool) :
    oddLen (xs.map (fun b => q ^^ b)) = oddLen xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [oddLen, ih]

theorem xorAll_map (q : Bool) (xs : List Bool) :
    xorAll (xs.map (fun b => q ^^ b)) =
      (xorAll xs ^^ (bif oddLen xs then q else false)) := by
  induction xs with
  | nil => cases q <;> rfl
  | cons x xs ih =>
    simp only [List.map_cons, xorAll, oddLen]
    rw [ih]
    generalize xorAll xs = s
    generalize oddLen xs = t
    cases q <;> cases x <;> cases s <;> cases t <;> decide

def offDiag (xs : List Bool) : List Bool := xs.map (fun b => xorAll xs ^^ b)

theorem offDiag_preserves_xor (xs : List Bool) (he : oddLen xs = false) :
    xorAll (offDiag xs) = xorAll xs := by
  unfold offDiag
  rw [xorAll_map, he]
  cases xorAll xs <;> rfl

theorem offDiag_involution (xs : List Bool) (he : oddLen xs = false) :
    offDiag (offDiag xs) = xs := by
  unfold offDiag at *
  have hx : xorAll (List.map (fun b => xorAll xs ^^ b) xs) = xorAll xs := by
    rw [xorAll_map, he]
    cases xorAll xs <;> rfl
  rw [hx, List.map_map]
  simp [Function.comp_def]

theorem offDiag_injective_even (xs ys : List Bool)
    (hx : oddLen xs = false) (hy : oddLen ys = false)
    (h : offDiag xs = offDiag ys) : xs = ys := by
  calc
    xs = offDiag (offDiag xs) := (offDiag_involution xs hx).symm
    _ = offDiag (offDiag ys) := congrArg offDiag h
    _ = ys := offDiag_involution ys hy

#print axioms internal_mixed
#print axioms exterior_mixed
#print axioms exterior_factor
#print axioms monotone_mixed
#print axioms restore_one
#print axioms affine_restore
#print axioms offDiag_involution
#print axioms offDiag_injective_even

end ParityTransfer13
