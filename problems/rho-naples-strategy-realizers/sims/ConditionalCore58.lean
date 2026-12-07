import Std

namespace ConditionalCore58

-- A smaller remaining eligible pool has a smaller falling-factor ratio.
theorem factor_cross (r K i : Nat) (hi : i < r) :
    (r - 1 - i) * (r + K) <= (r - i) * (r - 1 + K) := by
  have h1 : r - i = (r - 1 - i) + 1 := by omega
  have h2 : r + K = (r - 1 + K) + 1 := by omega
  rw [h1, h2]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h3 : r - 1 - i <= r - 1 + K := by omega
  omega

theorem factor_cross_strict (r K i : Nat) (hi : i < r) (hk : 0 < K) :
    (r - 1 - i) * (r + K) < (r - i) * (r - 1 + K) := by
  have h1 : r - i = (r - 1 - i) + 1 := by omega
  have h2 : r + K = (r - 1 + K) + 1 := by omega
  rw [h1, h2]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h3 : r - 1 - i < r - 1 + K := by omega
  omega

-- For positive denominator, lowering the correction numerator and raising its
-- denominator can only lower the correction (including the added 1).
theorem correction_cross (B X g H : Nat) :
    (B + H + X) * B <= (B + X + g) * (B + H) := by
  have h : X * B <= (X + g) * (B + H) :=
    Nat.mul_le_mul (by omega) (by omega)
  calc
    (B + H + X) * B = B * (B + H) + X * B := by rw [Nat.add_mul, Nat.mul_comm (B+H) B]
    _ <= B * (B + H) + (X + g) * (B + H) := Nat.add_le_add_left h _
    _ = (B + X + g) * (B + H) := by rw [← Nat.add_mul, Nat.add_assoc]

-- Products preserve the componentwise cross inequality.  This formulation
-- does not need rational division or positivity hypotheses.
theorem product_cross {x y u v x' y' u' v' : Nat}
    (h : x * v <= y * u) (h' : x' * v' <= y' * u') :
    (x * x') * (v * v') <= (y * y') * (u * u') := by
  calc
    (x * x') * (v * v') = (x*v)*(x'*v') := by ac_rfl
    _ <= (y*u)*(y'*u') := Nat.mul_le_mul h h'
    _ = (y*y')*(u*u') := by ac_rfl

-- General finite product of cross inequalities.
theorem list_product_cross (xs : List (Nat × Nat × Nat × Nat))
    (h : ∀ t ∈ xs, t.1 * t.2.2.2 <= t.2.1 * t.2.2.1) :
    (xs.map (·.1)).prod * (xs.map (·.2.2.2)).prod <=
      (xs.map (·.2.1)).prod * (xs.map (·.2.2.1)).prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.prod_cons]
    exact product_cross (h a (by simp)) (ih (by
      intro t ht
      exact h t (by simp [ht])))

-- Four-vertex literal weighted counterexample.  The two roots are 0,1;
-- nonroots 2,3; weights (2,1,3,1).  A core at 0 uses both nonroots;
-- the observed core at 1 may only use vertex 3.
def valid (a b : Nat) : Bool :=
  decide (a < 4 ∧ b < 4 ∧ a ≠ 2 ∧ b ≠ 3 ∧ ¬(a = 3 ∧ b = 2))

def targetWeight (v : Nat) : Nat :=
  if v = 0 then 2 else if v = 2 then 3 else 1

def w (ab : Nat × Nat) : Nat := targetWeight ab.1 * targetWeight ab.2

def sCount (ab : Nat × Nat) : Nat :=
  (if ab.1 = 0 ∨ (ab.1 = 3 ∧ ab.2 = 0) then 1 else 0) +
  (if ab.2 = 0 ∨ (ab.2 = 2 ∧ ab.1 = 0) then 1 else 0)

def forests : List (Nat × Nat) :=
  ((List.range 4).flatMap (fun a => (List.range 4).map (fun b => (a,b)))).filter
    (fun ab => valid ab.1 ab.2)

def mass (c : Nat) : Nat := ((forests.filter (fun ab => sCount ab == c)).map w).sum

def eventMass (c : Nat) : Nat :=
  ((forests.filter (fun ab => sCount ab == c && ab.2 == 1)).map w).sum

theorem literal_forest_count : forests.length = 8 := by decide

theorem weighted_counterexample :
    mass 0 = 5 ∧ eventMass 0 = 2 ∧ mass 1 = 4 ∧ eventMass 1 = 2 ∧
    eventMass 0 * mass 1 < eventMass 1 * mass 0 := by decide

-- General two-nonroot conditional regression failure exactly when the
-- other nonroot outweighs the observed root and its one eligible vertex.
theorem sharp_four_vertex_condition (t a b : Nat) (ht : 0 < t) :
    2 * (t * (t + b)) < t * (t + a + b) ↔ t + b < a := by
  have heq : 2 * (t * (t + b)) = t * (2 * (t+b)) := by ac_rfl
  rw [heq]
  rw [Nat.mul_lt_mul_left ht]
  omega

#print axioms factor_cross
#print axioms factor_cross_strict
#print axioms correction_cross
#print axioms product_cross
#print axioms list_product_cross
#print axioms literal_forest_count
#print axioms weighted_counterexample
#print axioms sharp_four_vertex_condition
end ConditionalCore58
