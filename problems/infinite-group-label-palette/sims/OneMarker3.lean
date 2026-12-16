import Std

namespace OneMarker3

-- Integer incidence differences; no assumption on total degree is needed.
def Primitive (r b g : Int) : Prop :=
  ∀ c : Int, c ∣ r → c ∣ b → c ∣ g → c ∣ 1

theorem unit_green (r b : Int) : Primitive r b 1 := by
  intro c _ _ h
  exact h

theorem unit_blue (r g : Int) : Primitive r 1 g := by
  intro c _ h _
  exact h

theorem unit_neg_green (r b : Int) : Primitive r b (-1) := by
  intro c _ _ h
  exact Int.dvd_neg.mp h

theorem equal_green_reduction (D B : Int) :
    Primitive (D-B) B 0 ↔ D.gcd B = 1 := by
  rw [Int.gcd_eq_one_iff]
  constructor
  · intro h c hD hB
    exact h c (Int.dvd_sub hD hB) hB (Int.dvd_zero c)
  · intro h c hr hb _
    have he : D-B+B=D := by omega
    have hd := Int.dvd_add hr hb
    rw [he] at hd
    exact h c hd hb

theorem hub_edge (du dv bu bv : Int) :
    Primitive ((du-1-bu)-(dv-1-bv)) (bu-bv) 0 ↔
      (du-dv).gcd (bu-bv) = 1 := by
  have he : (du-1-bu)-(dv-1-bv) = (du-dv)-(bu-bv) := by omega
  rw [he, equal_green_reduction]

theorem midpoint_equal_green (d b q : Int) :
    Primitive ((d-1-b)-(1-q)) (b-q) 0 ↔
      (d-2).gcd (b-q) = 1 := by
  have he : (d-1-b)-(1-q) = (d-2)-(b-q) := by omega
  rw [he, equal_green_reduction]

theorem pendant_green (d b : Int) :
    Primitive (d-1-b) b 0 ↔ (d-1).gcd b = 1 := by
  exact equal_green_reduction (d-1) b

theorem direct_binary (du dv : Int) :
    Primitive ((du-1)-(dv-2)) (-1) 0 := by
  intro c _ h _
  exact Int.dvd_neg.mp h

inductive Color where
  | r | b | g
  deriving DecidableEq, Repr

def count (c x : Color) : Int := if c = x then 1 else 0

def adjacentInternal (x y z : Color) : Prop :=
  Primitive (count .r x + count .r y - (count .r y + count .r z))
    (count .b x + count .b y - (count .b y + count .b z))
    (count .g x + count .g y - (count .g y + count .g z))

theorem internal_iff (x y z : Color) : adjacentInternal x y z ↔ x ≠ z := by
  cases x <;> cases y <;> cases z <;>
    simp [adjacentInternal, Primitive, count] <;>
    (exact ⟨2, by decide⟩)

-- Any two endpoint colors have an interpolating color, hence a proper
-- path of any length at least two edges between them.
def third (x y : Color) : Color :=
  if x ≠ .r ∧ y ≠ .r then .r else
  if x ≠ .b ∧ y ≠ .b then .b else .g

theorem third_ok (x y : Color) : third x y ≠ x ∧ third x y ≠ y := by
  cases x <;> cases y <;> decide

def Proper : List Color → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => x ≠ y ∧ Proper (y :: xs)

theorem interpolation (n : Nat) (x y : Color) :
    ∃ zs : List Color, zs.length = n+1 ∧ Proper (x :: (zs ++ [y])) := by
  induction n generalizing x y with
  | zero =>
    refine ⟨[third x y], rfl, ?_⟩
    exact ⟨(third_ok x y).1.symm, (third_ok x y).2, trivial⟩
  | succ n ih =>
    obtain ⟨zs, hz, hp⟩ := ih (third x y) y
    refine ⟨third x y :: zs, ?_, ?_⟩
    · simp [hz, Nat.add_assoc]
    · exact ⟨(third_ok x y).1.symm, hp⟩

#print axioms equal_green_reduction
#print axioms hub_edge
#print axioms midpoint_equal_green
#print axioms pendant_green
#print axioms direct_binary
#print axioms internal_iff
#print axioms third_ok
#print axioms interpolation
end OneMarker3
