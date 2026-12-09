import Std

namespace ProductCore46

/-- A medico root on a nonbase fiber gives mixed-input closure.
    Projection onto an endpoint-bottom coordinate is downward closed. -/
theorem lower_projection {X P : Type} (F H : X → Prop) (coord : X → P)
    (le : P → P → Prop) (meet : P → P → P)
    (hbase : ∀ u, ∃ y, H y ∧ coord y = u)
    (hmixed : ∀ x y, F x → H y → ∃ z, F z ∧ coord z = meet (coord x) (coord y))
    (hmeet : ∀ p u, le u p → meet p u = u)
    {p u : P} (hp : ∃ x, F x ∧ coord x = p) (hu : le u p) :
    ∃ z, F z ∧ coord z = u := by
  obtain ⟨x, hx, hxp⟩ := hp
  obtain ⟨y, hy, hyu⟩ := hbase u
  obtain ⟨z, hz, hzc⟩ := hmixed x y hx hy
  exact ⟨z, hz, by rw [hzc, hxp, hyu, hmeet p u hu]⟩

/-- The dual endpoint-top statement. -/
theorem upper_projection {X P : Type} (F H : X → Prop) (coord : X → P)
    (le : P → P → Prop) (join : P → P → P)
    (hbase : ∀ u, ∃ y, H y ∧ coord y = u)
    (hmixed : ∀ x y, F x → H y → ∃ z, F z ∧ coord z = join (coord x) (coord y))
    (hjoin : ∀ p u, le p u → join p u = u)
    {p u : P} (hp : ∃ x, F x ∧ coord x = p) (hu : le p u) :
    ∃ z, F z ∧ coord z = u := by
  obtain ⟨x, hx, hxp⟩ := hp
  obtain ⟨y, hy, hyu⟩ := hbase u
  obtain ⟨z, hz, hzc⟩ := hmixed x y hx hy
  exact ⟨z, hz, by rw [hzc, hxp, hyu, hjoin p u hu]⟩

/-- Once a projected sublattice has extrema, a downset or upset cannot fail
    any interval clamp.  The bounds on the clamp are lattice facts. -/
theorem benign_clamp {P : Type} (K : P → Prop) (le : P → P → Prop)
    (l u c : P) (hl : K l) (hu : K u)
    (hcl : le l c) (hcu : le c u)
    (hdir : (∀ x y, K x → le y x → K y) ∨ (∀ x y, K x → le x y → K y)) : K c := by
  rcases hdir with hd | hd
  · exact hd u c hu hcu
  · exact hd l c hl hcl

/-- Omission of benign tags does not change the skeleton passing test. -/
theorem omit_benign {P Q : Type} (intrinsic : P → Prop)
    (passes : P → Q → Prop) (special : Q → Prop)
    (hbenign : ∀ p q, special q → passes p q) (p : P) :
    (intrinsic p ∧ ∀ q, passes p q) ↔
    (intrinsic p ∧ ∀ q, ¬ special q → passes p q) := by
  constructor
  · intro h
    exact ⟨h.1, fun q _ => h.2 q⟩
  · intro h
    refine ⟨h.1, ?_⟩
    intro q
    by_cases hq : special q
    · exact hbenign p q hq
    · exact h.2 q hq

/-- The charge of a factor of a residual product; singleton factors are free. -/
def charge : List Nat → Nat
  | [] => 0
  | x :: xs => (if 2 ≤ x then x else 0) + charge xs

def prod : List Nat → Nat
  | [] => 1
  | x :: xs => x * prod xs

theorem prod_pos (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) : 1 ≤ prod xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : 1 ≤ x := h x (by simp)
    have hxs : ∀ y ∈ xs, 1 ≤ y := fun y hy => h y (by simp [hy])
    have hp := ih hxs
    simp only [prod]
    calc
      1 = 1 * 1 := by decide
      _ ≤ x * prod xs := Nat.mul_le_mul hx hp

theorem charge_zero_or_two (xs : List Nat) : charge xs = 0 ∨ 2 ≤ charge xs := by
  induction xs with
  | nil => exact Or.inl rfl
  | cons x xs ih =>
    simp only [charge]
    split
    · rename_i h
      exact Or.inr (by omega)
    · omega

/-- Product of positive factor sizes pays the sum of all non-singletons. -/
theorem product_pays_charge (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) : charge xs ≤ prod xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx : 1 ≤ x := h x (by simp)
    have hxs : ∀ y ∈ xs, 1 ≤ y := fun y hy => h y (by simp [hy])
    have hc := ih hxs
    have hp := prod_pos xs hxs
    simp only [charge, prod]
    by_cases h2 : 2 ≤ x
    · rw [if_pos h2]
      rcases charge_zero_or_two xs with hz | ht
      · rw [hz, Nat.add_zero]
        calc
          x = x * 1 := by omega
          _ ≤ x * prod xs := Nat.mul_le_mul_left x hp
      · have hb : 2 ≤ prod xs := by omega
        have hab : x + prod xs ≤ x * prod xs := by
          obtain ⟨a, ha⟩ : ∃ a : Nat, x = 2 + a := ⟨x-2, by omega⟩
          obtain ⟨b, hb'⟩ : ∃ b : Nat, prod xs = 2 + b := ⟨prod xs-2, by omega⟩
          rw [ha, hb']
          simp only [Nat.add_mul, Nat.mul_add]
          omega
        omega
    · rw [if_neg h2]
      have hx1 : x = 1 := by omega
      rw [hx1, Nat.one_mul, Nat.zero_add]
      exact hc

/-- An ordinary singleton fiber cannot saturate the local charge inequality. -/
theorem singleton_not_saturated (xs : List Nat)
    (h : ∀ x ∈ xs, x = 1) : prod xs = 1 ∧ charge xs = 0 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, y = 1 := fun y hy => h y (by simp [hy])
    obtain ⟨hp, hc⟩ := ih hxs
    simp [prod, charge, hx, hp, hc]

/-- Local port cost of the two consecutive weight-two edges. -/
def D (a : Nat) : Nat := if a = 0 then 0 else if a = 1 then 6 else 10

theorem local_two_edge_cost (a X u L : Nat) (ha : a ≤ 2)
    (hbase : 2 + X ≤ a + u) (hport : D a ≤ L + X) :
    10 ≤ 7 * u + L ∧ (7 * u + L = 10 → a = 2 ∧ X = 0 ∧ u = 0 ∧ L = 10) := by
  have cases : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  rcases cases with h | h | h
  · subst a
    simp [D] at hport
    omega
  · subst a
    simp [D] at hport
    omega
  · subst a
    simp [D] at hport
    omega

/-- Global C4 core cost, plus the distinct pendant/rooted-fiber budget. -/
theorem grid_pendant_cost (a b X Y u v L M R : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2)
    (hbase1 : 2 + X ≤ a + u) (hbase2 : 2 + Y ≤ b + v)
    (hp1 : D a ≤ L + X) (hp2 : D b ≤ M + Y) :
    69 + R ≤ (7+u)*(7+v)+L+M+R ∧
    ((7+u)*(7+v)+L+M+R = 69+R →
      a = 2 ∧ b = 2 ∧ X = 0 ∧ Y = 0 ∧ u = 0 ∧ v = 0 ∧ L = 10 ∧ M = 10) := by
  obtain ⟨h1, e1⟩ := local_two_edge_cost a X u L ha hbase1 hp1
  obtain ⟨h2, e2⟩ := local_two_edge_cost b Y v M hb hbase2 hp2
  have hex : (7+u)*(7+v)+L+M+R = 49+(7*u+L)+(7*v+M)+u*v+R := by
    simp only [Nat.add_mul, Nat.mul_add]
    rw [Nat.mul_comm u 7]
    omega
  rw [hex]
  constructor
  · omega
  · intro he
    obtain ⟨ha', hX, hu, hL⟩ := e1 (by omega)
    obtain ⟨hb', hY, hv, hM⟩ := e2 (by omega)
    exact ⟨ha', hb', hX, hY, hu, hv, hL, hM⟩

/-- A singleton special fiber cannot have a higher ordinary fiber attached in
    a saturated decomposition, because nesting would force another singleton. -/
theorem singleton_nesting {P : Type} (F K : P → Prop) (p : P)
    (hF : ∀ x, F x ↔ x = p) (hK : ∃ x, K x)
    (hNest : ∀ x, K x → F x) : ∀ x, K x ↔ x = p := by
  obtain ⟨y, hy⟩ := hK
  have hyp : y = p := (hF y).1 (hNest y hy)
  intro x
  constructor
  · intro hx
    exact (hF x).1 (hNest x hx)
  · intro hx
    rw [hx, ← hyp]
    exact hy

#print axioms lower_projection
#print axioms upper_projection
#print axioms benign_clamp
#print axioms omit_benign
#print axioms product_pays_charge
#print axioms singleton_not_saturated
#print axioms local_two_edge_cost
#print axioms grid_pendant_cost
#print axioms singleton_nesting

end ProductCore46
