import Std.Tactic

/-- Integer obstruction after the direct-sum cycle-rank inequality. -/
theorem general_quarter_count (k r R c : Nat)
    (hr : 1 ≤ r) (hk : 4*r+1 ≤ k) (hR : 1 ≤ R) (hc : 1 ≤ c)
    (h : (k-1-2*r)*R+(k-1)*c ≤ k) : False := by
  have ha : 2 ≤ k-1-2*r := by omega
  have hb : (k-1-2*r) ≤ (k-1-2*r)*R := by
    simpa using Nat.mul_le_mul_left (k-1-2*r) hR
  have hd : (k-1) ≤ (k-1)*c := by
    simpa using Nat.mul_le_mul_left (k-1) hc
  omega

/-- If each of three coordinate pairs agrees with at least two of the
    other triple's coordinates, the presence of a difference in the first
    coordinate forces the other two coordinates to be constant. -/
def agreesTwo {A B C : Type} (x y : A × B × C) : Prop :=
  (x.1 = y.1 ∧ x.2.1 = y.2.1) ∨
  (x.1 = y.1 ∧ x.2.2 = y.2.2) ∨
  (x.2.1 = y.2.1 ∧ x.2.2 = y.2.2)

theorem two_fixed_coordinates {A B C : Type} (x y z : A × B × C)
    (hxy : agreesTwo x y) (hxz : agreesTwo x z)
    (hyz : agreesTwo y z) (hne : x.1 ≠ y.1) :
    z.2.1 = x.2.1 ∧ z.2.2 = x.2.2 := by
  unfold agreesTwo at *
  grind

/-- General rank inequality and pair-component connectivity lower bounds
    leave at most two used unordered pairs when a universal component exists. -/
theorem four_color_budget (n u c e f A : Nat)
    (hn : 4 ≤ n) (hu : 1 ≤ u) (hc : 1 ≤ c)
    (hl : 2*(n-4)+A ≤ e) (hf : 3*u ≤ f)
    (hrank : e+2*f+3*c ≤ 2*n+3*u) :
    u = 1 ∧ c = 1 ∧ A ≤ 2 := by omega

/-- Two used pairs saturate the budget. -/
theorem four_color_equality (n u c e f : Nat)
    (hn : 4 ≤ n) (hu : 1 ≤ u) (hc : 1 ≤ c)
    (hl : 2*(n-4)+2 ≤ e) (hf : 3*u ≤ f)
    (hrank : e+2*f+3*c ≤ 2*n+3*u) :
    u = 1 ∧ c = 1 ∧ f = 3 ∧ e = 2*(n-3) := by omega

/-- Four singleton missing groups violate the nonuniversal degree sum. -/
theorem four_singletons (e f : Nat)
    (hf : 3 ≤ f) (hrank : e+2*f ≤ 8) (hdeg : 12 ≤ 2*e+f) : False := by omega

#print axioms general_quarter_count
#print axioms two_fixed_coordinates
#print axioms four_color_budget
#print axioms four_color_equality
#print axioms four_singletons
