import Std

/-!
Exact rational algebra for the sextic quartic-derivative and covariance-cone
arguments. The list theorems are unrestricted in length. The determinant
lemma assumes precisely column multilinearity and vanishing at two equal
columns, both of which hold for the ordinary determinant. Real separation,
nonnegativity, Gaussian integration, and dimension arguments remain analytic.
-/
namespace QuarticMomentAgent3

def countR : List Rat → Rat
  | [] => 0
  | _ :: xs => 1 + countR xs

def ps (k : Nat) : List Rat → Rat
  | [] => 0
  | x :: xs => x^k + ps k xs

def row (x : Rat) : List Rat → Rat
  | [] => 0
  | y :: ys => (x+y)^6 + (x-y)^6 + row x ys

def pairs : List Rat → Rat
  | [] => 0
  | x :: xs => row x xs + pairs xs

theorem pair_binomial (x y : Rat) :
    (x+y)^6 + (x-y)^6 = 2*x^6 + 30*x^4*y^2 + 30*x^2*y^4 + 2*y^6 := by
  grind

theorem row_formula (x : Rat) (xs : List Rat) :
    row x xs = 2*countR xs*x^6 + 30*x^4*ps 2 xs + 30*x^2*ps 4 xs + 2*ps 6 xs := by
  induction xs with
  | nil => simp [row, countR, ps, Rat.add_zero]
  | cons y ys ih =>
      rw [row, pair_binomial, ih]
      simp only [countR, ps]
      grind

-- The identity is polynomial in arbitrary scalar evaluations of the linear
-- forms u_i, and hence is the exact universal symbol identity after substitution.
theorem sextic_multiplier (xs : List Rat) :
    30 * ps 4 xs * ps 2 xs = 2*(16-countR xs)*ps 6 xs + pairs xs := by
  induction xs with
  | nil => simp [ps, pairs, countR, Rat.add_zero]
  | cons x xs ih =>
      simp only [ps, pairs, countR]
      rw [row_formula]
      grind

-- The endpoint N=16: factorization of a nonnegative binary sextic having
-- projective zeros at s=t and s=-t. This checks every coefficient of the
-- required exact factorized form, not just its values at a few sample points.
theorem binary_factor (a b c s t : Rat) :
    (s^2-t^2)^2*(a*s^2+b*s*t+c*t^2) =
      a*s^6+b*s^5*t+(c-2*a)*s^4*t^2-2*b*s^3*t^3+
      (a-2*c)*s^2*t^4+b*s*t^5+c*t^6 := by
  grind

theorem endpoint_axis_value (a total : Rat)
    (h : 360*a + 24*(15*a-2*(total-a)) = 0) : 16*a=total := by
  grind

theorem endpoint_dependence (c total : Rat) (a : Rat) (ha : 0 < a)
    (h : a*(16*c-total) = 0) : 16*c=total := by
  rcases Rat.mul_eq_zero.mp h with hz | hz
  · grind
  · grind

-- If all coefficients c_i are the same, their weighted sum with strictly
-- positive traces can vanish only when that common value is zero.
def weighted : List (Rat × Rat) → Rat
  | [] => 0
  | (a,b)::xs => a*b + weighted xs

def traceSum : List (Rat × Rat) → Rat
  | [] => 0
  | (_,b)::xs => b + traceSum xs

theorem constant_weighted (c : Rat) (xs : List (Rat × Rat))
    (h : ∀ p ∈ xs, p.1 = c) : weighted xs = c*traceSum xs := by
  induction xs with
  | nil => simp [weighted, traceSum]
  | cons p xs ih =>
      rcases p with ⟨a,b⟩
      have ha := h (a,b) (by simp)
      have ht : ∀ p ∈ xs, p.1 = c := fun p hp => h p (by simp [hp])
      simp only [weighted, traceSum, ih ht]
      grind

theorem traceSum_nonneg (xs : List (Rat × Rat)) (h : ∀ p ∈ xs, 0 ≤ p.2) :
    0 ≤ traceSum xs := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
      rcases p with ⟨a,b⟩
      have hb := h (a,b) (by simp)
      have ht : ∀ p ∈ xs, 0 ≤ p.2 := fun p hp => h p (by simp [hp])
      exact Rat.add_nonneg hb (ih ht)

theorem constant_positive_trace_zero (c : Rat) (p : Rat × Rat) (xs : List (Rat × Rat))
    (h : ∀ q ∈ p::xs, q.1 = c) (hp : 0 < p.2)
    (ht : ∀ q ∈ xs, 0 ≤ q.2) (hz : weighted (p::xs) = 0) : c = 0 := by
  rw [constant_weighted c (p::xs) h] at hz
  have hn := traceSum_nonneg xs ht
  have hpos : 0 < traceSum (p::xs) := by
    rcases p with ⟨a,b⟩
    change 0 < b + traceSum xs
    change 0 < b at hp
    grind
  rcases Rat.mul_eq_zero.mp hz with hc | hzero
  · exact hc
  · grind

-- Rank-one determinant identity for arbitrary finite column lists. The vector
-- operations are explicit pointwise rational operations; no fixed dimension.
abbrev Vec (ι : Type) := ι → Rat
abbrev Cols (ι : Type) := List (Vec ι × Rat)

def addScaled (a b : Vec ι) (c : Rat) : Vec ι := fun i => a i+c*b i

def original (xs : Cols ι) : List (Vec ι) := xs.map Prod.fst

def updated (t : Rat) (u : Vec ι) (xs : Cols ι) : List (Vec ι) :=
  xs.map (fun p => addScaled p.1 u (t*p.2))

def Multilin (D : List (Vec ι) → Rat) : Prop :=
  ∀ (pre post : List (Vec ι)) (a b : Vec ι) (c : Rat),
    D (pre ++ addScaled a b c :: post) =
      D (pre ++ a :: post) + c*D (pre ++ b :: post)

def Alternating (D : List (Vec ι) → Rat) : Prop :=
  ∀ (pre mid post : List (Vec ι)) (u : Vec ι),
    D (pre ++ u :: (mid ++ u :: post)) = 0

def single (D : List (Vec ι) → Rat) (pre : List (Vec ι)) (u : Vec ι) : Cols ι → Rat
  | [] => 0
  | (a,c)::xs => c*D (pre ++ u :: original xs) + single D (pre ++ [a]) u xs

-- Once a common update column is already present, every term with another
-- copy vanishes by alternation, so all remaining updates are invisible.
theorem existing_column (D : List (Vec ι) → Rat) (hm : Multilin D) (ha : Alternating D)
    (t : Rat) (u : Vec ι) (xs : Cols ι) (pre mid : List (Vec ι)) :
    D (pre ++ u :: (mid ++ updated t u xs)) =
      D (pre ++ u :: (mid ++ original xs)) := by
  induction xs generalizing mid with
  | nil => rfl
  | cons p xs ih =>
      rcases p with ⟨a,c⟩
      simp only [updated, original, List.map_cons]
      change D (pre ++ u :: (mid ++ addScaled a u (t*c) :: updated t u xs)) =
        D (pre ++ u :: (mid ++ a :: original xs))
      have h := hm (pre ++ u :: mid) (updated t u xs) a u (t*c)
      have hz := ha pre mid (updated t u xs) u
      have hi := ih (mid ++ [a])
      simp only [List.append_assoc, List.cons_append, List.nil_append] at h hi
      rw [h, hz, Rat.mul_zero, Rat.add_zero, hi]

-- Determinant of A+t*u*v^T is affine in t, with exact coefficient sum.
theorem rank_one_affine (D : List (Vec ι) → Rat) (hm : Multilin D) (ha : Alternating D)
    (t : Rat) (u : Vec ι) (xs : Cols ι) (pre : List (Vec ι)) :
    D (pre ++ updated t u xs) = D (pre ++ original xs) + t*single D pre u xs := by
  induction xs generalizing pre with
  | nil => simp [updated, original, single, Rat.add_zero]
  | cons p xs ih =>
      rcases p with ⟨a,c⟩
      simp only [updated, original, List.map_cons, single]
      change D (pre ++ addScaled a u (t*c) :: updated t u xs) =
        D (pre ++ a :: original xs) + t*(c*D (pre ++ u :: original xs)+single D (pre ++ [a]) u xs)
      rw [hm]
      have h1 := ih (pre ++ [a])
      have h2 := existing_column D hm ha t u xs pre []
      simp only [List.append_assoc, List.cons_append, List.nil_append] at h1 h2
      rw [h1,h2]
      grind

theorem rank_one_second_difference (D : List (Vec ι) → Rat) (hm : Multilin D) (ha : Alternating D)
    (t h : Rat) (u : Vec ι) (xs : Cols ι) :
    D (updated (t+h) u xs) + D (updated (t-h) u xs) = 2*D (updated t u xs) := by
  have h1 := rank_one_affine D hm ha (t+h) u xs []
  have h2 := rank_one_affine D hm ha (t-h) u xs []
  have h3 := rank_one_affine D hm ha t u xs []
  simp only [List.nil_append] at h1 h2 h3
  rw [h1,h2,h3]
  grind

-- The sign in the radial integration-by-parts coefficient is exact. Here d
-- is the dimension of the covariance-coordinate space, r the determinant
-- degree and k the Gaussian moment degree.
theorem radial_coefficient (d r k : Rat) :
    (r+k+d-1)*(r+k+d-2) - (d-1+2*k)*(r+k+d-2) =
      (r-k)*(r+k+d-2) := by grind

theorem radial_negative (d r k : Rat) (hd : 2 ≤ d) (hr : 0 < r) (hk : r < k) :
    (r-k)*(r+k+d-2) < 0 := by
  have h1 : r-k < 0 := by grind
  have h2 : 0 < r+k+d-2 := by grind
  have hp := Rat.mul_pos (show 0 < k-r by grind) h2
  grind

-- Exact weighted square completion behind the SOS dimension threshold.
-- S = sum w_i ||a_i-t/r||^2; C = sum w_i <a_i-t/r,c_i>;
-- V = sum w_i ||c_i||^2 = (1-1/r)||t||^2. The hypotheses are
-- the covariance normalization and the expansion of the squared norm,
-- expressed without divisions to retain an exact polynomial identity.
theorem sos_completion (r S C V T W : Rat)
    (hrV : r*V = (r-1)*T)
    (hW : 9*W = 9*S+6*C+V) :
    3*r*(3*S+2*C)+15*T = 9*r*W+(16-r)*T := by
  grind

theorem sos_nonnegative (r W T E : Rat) (hr : 0 < r) (h16 : r ≤ 16)
    (hW : 0 ≤ W) (hT : 0 ≤ T)
    (hE : 3*r*E = 9*r*W+(16-r)*T) : 0 ≤ E := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 9*r by grind) hW
  have h2 := Rat.mul_nonneg (show 0 ≤ 16-r by grind) hT
  by_cases hn : 0 ≤ E
  · exact hn
  · have h3 := Rat.mul_pos (show 0 < 3*r by grind) (show 0 < -E by grind)
    grind

theorem sos_zero_below_threshold (r W T : Rat) (hr : 0 < r) (h16 : r < 16)
    (hW : 0 ≤ W) (hT : 0 ≤ T) (hz : 9*r*W+(16-r)*T=0) :
    W=0 ∧ T=0 := by
  have h1 : 0 < 9*r := by grind
  have h2 : 0 < 16-r := by grind
  have h3 := Rat.mul_nonneg (Rat.le_of_lt h1) hW
  have h4 := Rat.mul_nonneg (Rat.le_of_lt h2) hT
  constructor
  · by_cases hn : W = 0
    · exact hn
    · have hh := Rat.mul_pos h1 (show 0 < W by grind)
      grind
  · by_cases hn : T = 0
    · exact hn
    · have hh := Rat.mul_pos h2 (show 0 < T by grind)
      grind

-- At r=16 the tensor symmetry forces a zero trace vector: evaluating
-- T(e,e,t)=||t||^2/12 and T(e,t,e)=-||t||^2/6 for e perpendicular to t.
theorem sos_endpoint_symmetry (T : Rat) (h : T/12 = -T/6) : T=0 := by grind

-- The explicit SOS counterexample has pure fourth-power Laplacian
-- coefficient 990-64(m-1), strictly negative at and above m=17.
theorem sos_counterexample_axis (m : Int) (hm : 17 ≤ m) :
    30*33 - 2*32*(m-1) < 0 := by omega

#print axioms sos_completion
#print axioms sos_nonnegative
#print axioms sos_zero_below_threshold
#print axioms sos_endpoint_symmetry
#print axioms sos_counterexample_axis
#print axioms pair_binomial
#print axioms row_formula
#print axioms sextic_multiplier
#print axioms binary_factor
#print axioms endpoint_axis_value
#print axioms endpoint_dependence
#print axioms constant_positive_trace_zero
#print axioms rank_one_affine
#print axioms rank_one_second_difference
#print axioms radial_coefficient
#print axioms radial_negative
end QuarticMomentAgent3
