import Std

/-! Arithmetic and pair-sum core of the four-eligible thin-star reduction.
The cyclotomic face estimates and p-adic transfer are analytic dependencies.
No claim is made that this file formalizes those estimates. -/
namespace ForestFourEligible57

/-- Combine actual mass and discounted cost; no division or truncated subtraction. -/
theorem charged_budget (A C O P U : Nat)
    (mass : 3*A = C + 2*O + U)
    (necessary : 2*A + P <= C+O) :
    A+U+2*P <= C := by omega

/-- A strictly positive uncharged remainder forces total incoming cost > A. -/
theorem incoming_cost_gt (A C O P U : Nat)
    (mass : 3*A = C + 2*O + U)
    (necessary : 2*A + P <= C+O) (pos : 0 < U) : A < C := by
  have h := charged_budget A C O P U mass necessary
  omega

/-- The matched private sink costs its mass and twice its discount. -/
theorem matched_sink (A C O P U d : Nat)
    (mass : 3*A = C+2*O+U) (necessary : 2*A+P <= C+O)
    (incoming : C <= A+3*d) (sink : d < U) (discount : d <= P) : False := by
  have h := charged_budget A C O P U mass necessary
  omega

/-- Near-case four eligible sources, two >d uncharged sources: raw slack is < d/2. -/
theorem near_slack (d O U h1 h2 : Nat)
    (mass : 9*d = 6*d+2*O+U) (u : h1+h2 <= U)
    (large1 : d < h1) (large2 : d < h2) : 2*O < d := by omega

/-- No positive multiple of d can be the mass of a center block if two
    uncharged vertices exceed d and the remaining universe has mass 3d.
    `rest` is the part other than the two vertices; the strict upper bound
    expresses positive mass excluded from the center block. -/
theorem near_center_no_multiple (d h1 h2 rest B k : Nat)
    (hd : 0 < d) (large1 : d < h1) (large2 : d < h2)
    (total : h1+h2+rest = 3*d) (positive : 0 < B)
    (upper : B < 3*d)
    (casebound : B <= rest \/ (h1 <= B /\ B <= h1+rest) \/
      (h2 <= B /\ B <= h2+rest) \/ h1+h2 <= B)
    (multiple : B = k*d) : False := by
  have hkpos : 0 < k := by
    by_cases hz : k = 0
    · simp [hz] at multiple
      omega
    · omega
  have hklt : k < 3 := by
    by_cases h : k < 3
    · exact h
    · have hk : 3 <= k := by omega
      have hm := Nat.mul_le_mul_right d hk
      omega
  have hk : k = 1 \/ k = 2 := by omega
  rcases hk with rfl | rfl <;> (try simp at multiple) <;> omega

/-- Four eligible sources without a coarse cost: at least three must have
    the largest allowed cost d=A/3. Here f,e are the two smaller costs. -/
theorem no_coarse_three_max (d e f : Nat)
    (small_e : 3*e <= d) (small_f : 3*f <= d) :
    2*d+e+f <= 3*d := by omega

/-- If the largest fine cost is unique, its total fine cost is < 2d. -/
theorem unique_top_budget (d e f : Nat) (hd : 0<d)
    (small_e : 3*e <= d) (small_f : 3*f <= d) :
    d+e+f < 2*d := by omega

/-- A fine mass of eligible cost d is either exactly d or at least 5d:
    the normalized multiplier is odd and not divisible by three. -/
theorem eligible_multiplier_gap (k : Nat) (pos : 0<k)
    (odd : k % 2 = 1) (prime_to_three : Not (k % 3 = 0)) :
    k = 1 \/ 5 <= k := by omega

/-- The equality gap is decisive under a fine-cost budget of at most 3d. -/
theorem fine_at_cost (a d k W U : Nat)
    (hd : 0<d) (a_eq : a=k*d) (hgap : k=1 \/ 5<=k)
    (mass_charge : a <= d+U) (budget : U <= W) (w : W <= 3*d) :
    a=d := by
  rcases hgap with rfl | hk
  · simpa using a_eq
  · have hm := Nat.mul_le_mul_right d hk
    omega

/-- Unique leading max among pair sums when the two largest of the three
    smallest are strictly separated. -/
theorem pair_min_unique (x y z w : Nat)
    (hxy : x <= y) (hyz : y < z) (hzw : z <= w) :
    x+y < x+z /\ x+y < x+w /\ x+y < y+z /\
    x+y < y+w /\ x+y < z+w := by omega

/-- The nonzero odd pair-sum in the three-small equal case lies below
    the earliest single when the total sinks are <d. -/
theorem triple_small (x w d : Nat) (pos : 0<x) (order : x<w)
    (budget : 3*x+w<d) : 2*x < x+w /\ 2*x < d-w := by omega

/-- The corresponding statement for three large equal sinks. -/
theorem triple_large (x w d : Nat) (pos : 0<x) (order : x<w)
    (budget : x+3*w<d) : x+w < 2*w /\ x+w < d-w := by omega

/-- In the middle-doubleton case the even cross terms cancel, leaving
    only 2y and x+w. If unequal, the smaller precedes every single. -/
theorem middle_double (x y w d : Nat) (_pos : 0<x)
    (hxy : x<y) (hyw : y<w) (budget : x+2*y+w<d)
    (unequal : Not (2*y = x+w)) :
    (2*y < x+w /\ 2*y < d-w) \/ (x+w < 2*y /\ x+w < d-w) := by omega

/-- In the arithmetic-progression exception the largest sink's single
    term has strictly smaller degree than the smallest sink's single. -/
theorem middle_equal_singles (x y w d : Nat) (hxy : x<y)
    (hyw : y<w) (budget : x+2*y+w<d) :
    d-w < d-x /\ d-w < d := by omega

/-- Every ineligible source lies after the pair witness when the total
    uncharged budget is <d and the pair sum is smaller than the sink sum. -/
theorem other_sources_late (a d B t : Nat)
    (budget : a+B<d) (witness : t<B) : t<d-a := by omega

/-- For a middle arithmetic progression, a cross-pair with an ineligible
    source has initial nonconstant degree d-a+x+b. This is later than
    the largest-sink single if a<x+w+b. -/
theorem middle_cross_late (a b x w d : Nat)
    (ha : a<d) (hw : w<d) (strict : a<x+w+b) :
    d-w < d-a+x+b := by omega

#print axioms charged_budget
#print axioms incoming_cost_gt
#print axioms matched_sink
#print axioms near_slack
#print axioms near_center_no_multiple
#print axioms no_coarse_three_max
#print axioms unique_top_budget
#print axioms eligible_multiplier_gap
#print axioms fine_at_cost
#print axioms pair_min_unique
#print axioms triple_small
#print axioms triple_large
#print axioms middle_double
#print axioms middle_equal_singles
#print axioms other_sources_late
#print axioms middle_cross_late
end ForestFourEligible57
