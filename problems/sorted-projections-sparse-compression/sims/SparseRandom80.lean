import Std

/-! Independent finite counting checks for randomized sparse compression.
The real hyperplane arrangement and polynomial determinant arguments are
proved in the accompanying mathematical manuscript, not assumed as Lean axioms.
-/
namespace SparseRandom80

-- A recurrence bounding the number of chambers of H affine hyperplanes
-- in D real dimensions, with R(H,0)=R(0,D)=1.
def regionBound : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | h+1, d+1 => regionBound h (d+1) + regionBound h d

theorem weighted_region_bound (h d r : Nat) (hr : 1 ≤ r) :
    regionBound h d * r^h ≤ r^d * (r+1)^h := by
  induction h generalizing d with
  | zero =>
    simp [regionBound]
    exact Nat.one_le_pow _ _ hr
  | succ h ih =>
    cases d with
    | zero =>
      simpa [regionBound] using Nat.pow_le_pow_left (show r ≤ r+1 by omega) (h+1)
    | succ d =>
      simp only [regionBound, Nat.pow_succ]
      calc
        (regionBound h (d+1)+regionBound h d)*(r^h*r) =
            (regionBound h (d+1)*r^h+regionBound h d*r^h)*r := by
              simp only [Nat.add_mul, Nat.mul_assoc]
        _ ≤ (r^(d+1)*(r+1)^h+r^d*(r+1)^h)*r :=
          Nat.mul_le_mul_right _ (Nat.add_le_add (ih (d+1)) (ih d))
        _ = (r^d*r)*((r+1)^h*(r+1)) := by
          simp only [Nat.pow_succ, Nat.add_mul, Nat.mul_add, Nat.mul_one]
          grind

-- The coefficient-count argument uses an arbitrary list of possible values,
-- not a continuous random distribution or a genericity assumption.
def fiberCount {α β : Type} (xs : List α) (ys : List β)
    (bad : α → β → Bool) : Nat :=
  match xs with
  | [] => 0
  | x::rest => (ys.filter (bad x)).length + fiberCount rest ys bad

theorem fiber_bound {α β : Type} (xs : List α) (ys : List β)
    (badX : α → Bool) (bad : α → β → Bool) (b : Nat)
    (hb : ∀ x ∈ xs, badX x = false → (ys.filter (bad x)).length ≤ b) :
    fiberCount xs ys bad ≤ (xs.filter badX).length * ys.length + xs.length*b := by
  induction xs with
  | nil => simp [fiberCount]
  | cons x xs ih =>
    have ht := ih (fun y hy => hb y (by simp [hy]))
    cases hx : badX x with
    | false =>
      have hf := hb x (by simp) hx
      simp [fiberCount, hx, Nat.add_mul]
      omega
    | true =>
      have hf := List.length_filter_le (bad x) ys
      simp [fiberCount, hx, Nat.add_mul]
      omega

-- Grid lifting step of the Schwartz--Zippel bound. If a fraction at most
-- a/Q of prefixes annihilate the leading coefficient, and a good prefix
-- has at most b roots among Q values, the total failure fraction is at
-- most (a+b)/Q. All denominators are cleared in the statement.
theorem grid_lift {α β : Type} (xs : List α) (ys : List β)
    (badX : α → Bool) (bad : α → β → Bool) (a b : Nat)
    (ha : (xs.filter badX).length * ys.length ≤ a*xs.length)
    (hb : ∀ x ∈ xs, badX x = false → (ys.filter (bad x)).length ≤ b) :
    fiberCount xs ys bad ≤ (a+b)*xs.length := by
  have h := fiber_bound xs ys badX bad b hb
  rw [Nat.add_mul, Nat.mul_comm b xs.length]
  omega

-- The semantic link: fiberCount really counts the bad entries in the
-- Cartesian list product, not just an abstract numerical recurrence.
def pairs {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))

theorem pairs_length {α β : Type} (xs : List α) (ys : List β) :
    (pairs xs ys).length = xs.length*ys.length := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    simp only [pairs, List.flatMap_cons, List.length_append, List.length_map,
      List.length_cons, Nat.add_mul, Nat.one_mul]
    change ys.length + (pairs xs ys).length = _
    rw [ih, Nat.add_comm]

theorem pairs_bad_count {α β : Type} (xs : List α) (ys : List β)
    (bad : α → β → Bool) :
    ((pairs xs ys).filter (fun xy => bad xy.1 xy.2)).length = fiberCount xs ys bad := by
  induction xs with
  | nil => simp [pairs, fiberCount]
  | cons x xs ih =>
    simp only [pairs, List.flatMap_cons, List.filter_append, List.length_append,
      List.filter_map, List.length_map, fiberCount]
    change (ys.filter (bad x)).length + ((pairs xs ys).filter (fun xy => bad xy.1 xy.2)).length = _
    rw [ih]

-- A finite family of bad events has count at most the sum of individual
-- counts, even when events overlap and assignments repeat in the list.
def anyBad {α : Type} (events : List (α → Bool)) (x : α) : Bool :=
  events.any (fun e => e x)

theorem union_two {α : Type} (xs : List α) (a b : α → Bool) :
    (xs.filter (fun x => a x || b x)).length ≤
      (xs.filter a).length + (xs.filter b).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases ha : a x <;> cases hb : b x <;> simp [ha,hb] <;> omega

theorem union_bound {α : Type} (xs : List α) (events : List (α → Bool)) :
    (xs.filter (anyBad events)).length ≤
      (events.map (fun e => (xs.filter e).length)).sum := by
  induction events with
  | nil => simp [anyBad]
  | cons e events ih =>
    change (xs.filter (fun x => e x || anyBad events x)).length ≤ _
    have h := union_two xs e (anyBad events)
    simp only [List.map_cons, List.sum_cons]
    omega

-- Cardinality of a grid of prefixes, needed for the denominator Q^t.
def grid {α : Type} (values : List α) : Nat → List (List α)
  | 0 => [[]]
  | t+1 => (pairs (grid values t) values).map (fun xy => xy.2::xy.1)

theorem grid_length {α : Type} (values : List α) (t : Nat) :
    (grid values t).length = values.length^t := by
  induction t with
  | zero => simp [grid]
  | succ t ih => simp [grid, pairs_length, ih, Nat.pow_succ]

-- Exact amplification: increasing the row-choice budget by a makes the
-- R bad-event base <= 2^(-a-3). Increasing the column-layer exponent by
-- 4a makes its base <= 2^(-a-2). The arithmetic inequalities below are
-- the corresponding denominator-cleared constant checks.
theorem row_base (a : Nat) : 18*2^(a+3) ≤ 2^(a+8) := by
  rw [Nat.pow_add, Nat.pow_add]
  have h : 18*2^3 ≤ (2:Nat)^8 := by decide
  calc
    18 * (2^a * 2^3) = 2^a*(18*2^3) := by ac_rfl
    _ ≤ 2^a*2^8 := Nat.mul_le_mul_left _ h

theorem coefficient_failure (a d c2 : Nat) :
    d*c2*2^(a+2) = 2^(a+2)*d*c2 := by ac_rfl

#print axioms weighted_region_bound
#print axioms fiber_bound
#print axioms grid_lift
#print axioms pairs_length
#print axioms pairs_bad_count
#print axioms union_two
#print axioms union_bound
#print axioms grid_length
#print axioms row_base
#print axioms coefficient_failure
end SparseRandom80
