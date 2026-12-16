import Std

/-! Arithmetic of the forbidden singleton-pattern charging lemma.
The rooted-tree distance-polynomial identity and the graph construction are
proved in the companion manuscript. -/
namespace ArmCharge6

def charge : Nat → Nat
  | 0 => 1
  | n+1 => charge n + (n+1)/2

theorem charge_succ (n : Nat) : charge (n+1) = charge n + (n+1)/2 := rfl

theorem charge_ge_radius (n : Nat) : n <= charge n := by
  induction n with
  | zero => simp [charge]
  | succ n ih =>
    rw [charge_succ]
    cases n with
    | zero => decide
    | succ n => omega

theorem charge_except_deepest (r : Nat) (hr : 1 <= r) :
    r-1 <= charge (r-1) := charge_ge_radius (r-1)

theorem charge_ge_two_radius_sub_three (n : Nat) : 2*n-3 <= charge n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [charge_succ]
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n =>
        cases n with
        | zero => decide
        | succ n => omega

theorem extra_deepest_charge (r s : Nat) (hr : 2 <= r)
    (hs : charge (r-1) + r/2 <= s) : r <= s := by
  have h := charge_ge_radius (r-1)
  omega

theorem one_low_pattern_budget (r s a b : Nat)
    (hs : r-1 <= s) (ha : a <= 1) (hb : b <= r) : a+b <= s+2 := by omega

theorem two_mark_endpoint_budget (r s b : Nat)
    (hs : r <= s) (hb : b <= r) : 2+b <= s+2 := by omega

theorem two_distinct_pattern_budget (r s a b : Nat)
    (hr : 1 <= r) (ha : a <= r) (hb : b <= r)
    (hd : a < r ∨ b < r) (hs : 2*r-3 <= s) : a+b <= s+2 := by omega

theorem odd_side_budget (s1 s2 a1 a2 p : Nat)
    (h1 : a1 <= s1+1) (h2 : a2 <= s2) (hp : p <= 1) :
    a1+a2+p <= s1+s2+2 := by omega

theorem two_empty_deepest_sides_budget (s1 s2 p : Nat)
    (hs : 1 <= s1+s2) (hp : p <= 1) : 1+1+p <= s1+s2+2 := by omega

#print axioms charge_ge_radius
#print axioms charge_except_deepest
#print axioms charge_ge_two_radius_sub_three
#print axioms extra_deepest_charge
#print axioms one_low_pattern_budget
#print axioms two_mark_endpoint_budget
#print axioms two_distinct_pattern_budget
#print axioms odd_side_budget
#print axioms two_empty_deepest_sides_budget
end ArmCharge6
