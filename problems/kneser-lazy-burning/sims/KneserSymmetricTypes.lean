import Std

/- Exact type obstruction for every a,b >= 3 and k < a+b.
   The (0,0) profile is omitted from the list of nonzero profiles.
   The third cell follows from the target being a k-set. -/
namespace KneserSymmetricTypes

inductive Kind where
  | B | C | D | E
  deriving DecidableEq, Repr

def X (a : Nat) : Kind → Nat
  | .B => 0
  | .C => a
  | .D => 1
  | .E => a - 1

def Y (b : Nat) : Kind → Nat
  | .B => b
  | .C => 0
  | .D => b - 1
  | .E => 1

def sx (a : Nat) : List Kind → Nat
  | [] => 0
  | t :: ts => X a t + sx a ts

def sy (b : Nat) : List Kind → Nat
  | [] => 0
  | t :: ts => Y b t + sy b ts

def opp : Kind → Kind
  | .B => .C
  | .C => .B
  | .D => .E
  | .E => .D

theorem complement (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) (t : Kind) :
    X a t + X a (opp t) = a ∧ Y b t + Y b (opp t) = b := by
  cases t <;> simp [X, Y, opp] <;> omega

theorem profile_closed (a b k : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b)
    (hk : k < a+b) (ts : List Kind) (tx ty : Nat)
    (hx : sx a ts + tx = a) (hy : sy b ts + ty = b)
    (hsize : tx + ty ≤ k) :
    (tx = 0 ∧ ty = 0) ∨ ∃ t : Kind, tx = X a t ∧ ty = Y b t := by
  cases ts with
  | nil => simp [sx, sy] at hx hy; omega
  | cons p rest =>
    cases rest with
    | nil =>
      right
      have hc := complement a b ha hb p
      simp [sx, sy] at hx hy
      exact ⟨opp p, by omega, by omega⟩
    | cons q rest =>
      cases rest with
      | nil =>
        left
        cases p <;> cases q <;> simp [sx, sy, X, Y] at hx hy <;> omega
      | cons s tail =>
        cases p <;> cases q <;> cases s <;> simp [sx, sy, X, Y] at hx hy <;> omega

theorem missing_profile (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) :
    ¬ ((0 = 0 ∧ 1 = 0) ∨ ∃ t : Kind, 0 = X a t ∧ 1 = Y b t) := by
  intro h
  rcases h with h | ⟨t, hx, hy⟩
  · omega
  · cases t <;> simp [X, Y] at hx hy <;> omega

/- On a star cut containing one selected center and q outside leaves,
   the sum of the normalized exchange vector is its own-group excess.
   This is independent of r,k and does not assume the tree exists. -/
theorem exchange_cut (a b q t : Int) (ha : a = q*b+1) :
    -a + q*b + t = t-1 := by omega

#print axioms complement
#print axioms profile_closed
#print axioms missing_profile
#print axioms exchange_cut

end KneserSymmetricTypes
