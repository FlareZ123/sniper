import Std.Tactic

-- Algebra for the large-weight split-graph tiebreaker.  Integer variables
-- deliberately avoid a real-number library; the inequalities in the prose
-- follow from positive denominators and nonnegative factors.

 theorem ng_mod_two_roots (m : Int) :
   (2*m)^2 - (m-1)*(2*m) - m*(2*m+2) = 0 ∧
   (2*m+1)^2 - m*(2*m+1) - (m+1)*(2*m+1) = 0 := by
  constructor <;> grind

 theorem ng_mod_zero_bracket (m : Int) :
   (2*m-1)^2 - (m-1)*(2*m-1) - m*(2*m) = -m ∧
   (2*m)^2 - (m-1)*(2*m) - m*(2*m) = 2*m := by
  constructor <;> grind

 theorem ng_mod_one_bracket (m : Int) :
   (2*m)^2 - (m-1)*(2*m) - m*(2*m+1) = m := by
  grind

-- For 0 <= c <= m, compare the empty-small coefficients for the two
-- NG extremizers.  After multiplying the positive common denominator
-- 2m(2m-c)(2m+1)(3m+1)(3m+2)(2m+1-c), the difference equals P.
 def E1E2num (m c : Int) : Int :=
   16*c*m^4 + 52*c*m^3 + 49*c*m^2 + 17*c*m + 2*c +
   64*m^5 + 140*m^4 + 106*m^3 + 34*m^2 + 4*m -
   9*c^2*m^2 - 9*c^2*m - 2*c^2

 theorem E1E2num_factor (m c : Int) :
   E1E2num m c =
   c*(16*m^4 + 43*m^3 + 40*m^2 + 15*m + 2) +
   c*(m-c)*(9*m^2+9*m+2) +
   64*m^5 + 140*m^4 + 106*m^3 + 34*m^2 + 4*m := by
  unfold E1E2num
  grind

theorem E1E2num_identity (m c : Int) :
  2*m*(2*m-c)*(3*m+1)*(3*m+2)*(2*m+1-c)*(2*m+2) +
  4*m*(2*m+1)^3*(3*m+2)*(2*m+1-c) -
  (2*m-c)*(2*m+1)^2*(3*m+1)*(3*m+2)*(2*m+1-c) -
  8*m*(2*m-c)*(2*m+1)^2*(3*m+1)*(m+1) = E1E2num m c := by
  unfold E1E2num
  grind

-- Degree moment bound and its strictness in a list of vertex degrees.
theorem degree_square_bound (c : Nat) (ds : List Nat)
    (h : ∀ d ∈ ds, d ≤ c) : (ds.map fun d => d*d).sum ≤ c*ds.sum := by
  induction ds with
  | nil => simp
  | cons d rest ih =>
    have hd : d ≤ c := h d (by simp)
    have hr : ∀ e ∈ rest, e ≤ c := fun e he => h e (by simp [he])
    have hd2 : d*d ≤ c*d := Nat.mul_le_mul_right d hd
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add hd2 (ih hr)

theorem degree_square_strict (c : Nat) (ds : List Nat)
    (h : ∀ d ∈ ds, d ≤ c)
    (hs : ∃ d ∈ ds, 0 < d ∧ d < c) :
    (ds.map fun d => d*d).sum < c*ds.sum := by
  induction ds with
  | nil => simp at hs
  | cons d rest ih =>
    have hd : d ≤ c := h d (by simp)
    have hr : ∀ e ∈ rest, e ≤ c := fun e he => h e (by simp [he])
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    obtain ⟨e, he, he0, hec⟩ := hs
    rcases List.mem_cons.mp he with hde | her
    · subst e
      exact Nat.add_lt_add_of_lt_of_le
        (Nat.mul_lt_mul_of_pos_right hec he0) (degree_square_bound c rest hr)
    · exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_right d hd)
        (ih hr ⟨e, her, he0, hec⟩)

-- If the number of walk extensions is bounded by c per walk,
-- the entire sequence obeys the required geometric bound.
theorem walk_growth (c : Nat) (w : Nat → Nat)
    (h : ∀ k, w (k+1) ≤ c*w k) (k : Nat) :
    w (k+1) ≤ c^k * w 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      w (k+1+1) ≤ c*w (k+1) := h (k+1)
      _ ≤ c*(c^k*w 1) := Nat.mul_le_mul_left c ih
      _ = c^(k+1)*w 1 := by grind

-- Direct positive expression, after cancelling a common denominator.
 theorem E1C2_identity (m c : Int) :
   (2*m+1)^2*(m+1)*(3*m+2) - 2*m*(m+1)*(2*m-c)*(3*m+1) =
   (m+1)*(6*c*m^2+2*c*m+16*m^2+11*m+2) := by
  grind

-- Cleared numerator for CE-E1 at the boundary c=m.
 theorem tie_CE_identity (m : Int) :
   ((3*m+2)*(4*m+1))*(2*m+1)*(3*m+1) -
   ((2*m+2)*m*(3*m+1)^2 + 2*(2*m+1)^3*(3*m+1)) =
   m*(3*m+1)*(2*m^2+2*m+1) := by
  grind

-- Identity for the exact sum-of-coordinates of the split Perron vector.
 theorem split_excess (k l r : Int) :
   (k*r+l)^2 - k*(k*r^2+l) = l*(2*k*r+l-k) := by
  grind

#print axioms ng_mod_two_roots
#print axioms ng_mod_zero_bracket
#print axioms ng_mod_one_bracket
#print axioms E1E2num_factor
#print axioms E1C2_identity
#print axioms tie_CE_identity
#print axioms split_excess

#print axioms E1E2num_identity
#print axioms degree_square_bound
#print axioms degree_square_strict
#print axioms walk_growth
