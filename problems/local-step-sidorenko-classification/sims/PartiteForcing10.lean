import Std

/-! Elementary exact algebra used in the parity and finite-grid forcing theorem.
The measure-theoretic and weak-Hoelder arguments are in the manuscript. -/
namespace PartiteForcing10

def signMoment : List Nat -> Int
  | [] => 1
  | d :: ds => signMoment ds + (-1 : Int)^d * signMoment ds

theorem neg_one_pow_parity (d : Nat) :
    (-1 : Int)^d = if d % 2 = 0 then 1 else -1 := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Int.pow_succ, ih]
    by_cases h : d % 2 = 0
    · have h' : (d + 1) % 2 = 1 := by omega
      simp [h, h']
    · have h' : (d + 1) % 2 = 0 := by omega
      simp [h, h']

-- The exact unnormalized expectation of independent fair vertex signs,
-- after grouping occurrences by vertex degree.
theorem momentSum_eq (ds : List Nat) :
    signMoment ds = if ds.all (fun d => d % 2 == 0) then (2 : Int)^ds.length else 0 := by
  induction ds with
  | nil => decide
  | cons d ds ih =>
    simp only [signMoment, neg_one_pow_parity, ih, List.all_cons, List.length_cons]
    by_cases h : d % 2 = 0
    · simp [h, Int.pow_succ]
      split <;> omega
    · simp [h]
      split <;> omega

-- Four equal cells; the three balanced sign profiles sum to the skew profile.
def skew : List Int := [3,-1,-1,-1]
def sig1 : List Int := [1,1,-1,-1]
def sig2 : List Int := [1,-1,1,-1]
def sig3 : List Int := [1,-1,-1,1]

theorem balanced_sign_decomposition :
    sig1.sum = 0 /\ sig2.sum = 0 /\ sig3.sum = 0 /\
    List.zipWith (· + ·) (List.zipWith (· + ·) sig1 sig2) sig3 = skew := by decide

theorem skew_first_moment : skew.sum = 0 := by decide

theorem skew_higher_moment (d : Nat) (hd : 2 <= d) :
    0 < (skew.map (fun x => x^d)).sum := by
  simp [skew, neg_one_pow_parity]
  have hp : (3 : Int)^2 <= (3 : Int)^d := by
    induction d with
    | zero => omega
    | succ d ih =>
      by_cases h : d < 2
      · have : d = 1 := by omega
        subst d
        decide
      · rw [Int.pow_succ]
        have ht := ih (by omega)
        omega
  split <;> omega

-- Quantitative inequality bridges, with exact rational arithmetic.
theorem convexity_gap_bridge (c delta q mass low high : Rat)
    (hl : c + q * mass <= low) (hm : low <= high)
    (hh : high <= c + delta) : q * mass <= delta := by
  have ht := Rat.le_trans hl (Rat.le_trans hm hh)
  exact Rat.add_le_add_left.mp ht

theorem stepping_gap_bridge (v u mid delta lower : Rat)
    (hmid : v <= mid) (hdelta : delta = (u+v)/2-mid)
    (hlower : lower <= delta) : 2*lower <= u-v := by
  grind

-- If there is exactly one selected edge, a part cannot have even degrees.
-- More generally the total selected edge count in a part is even when its
-- degree list consists of even entries.
theorem even_degree_sum (ds : List Nat) (h : ds.all (fun d => d % 2 == 0) = true) :
    ds.sum % 2 = 0 := by
  induction ds with
  | nil => decide
  | cons d ds ih =>
    simp only [List.all_cons, Bool.and_eq_true, beq_iff_eq] at h
    simp only [List.sum_cons]
    have ht := ih h.2
    omega

#print axioms neg_one_pow_parity
#print axioms momentSum_eq
#print axioms balanced_sign_decomposition
#print axioms skew_first_moment
#print axioms skew_higher_moment
#print axioms convexity_gap_bridge
#print axioms stepping_gap_bridge
#print axioms even_degree_sum
end PartiteForcing10
