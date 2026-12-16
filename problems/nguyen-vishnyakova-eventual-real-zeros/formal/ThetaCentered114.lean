import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ThetaCentered114

/-- The two products and the sum of factor differences. -/
def leftProd : List (Rat × Rat) → Rat
  | [] => 1
  | (x, _) :: ps => x * leftProd ps

def rightProd : List (Rat × Rat) → Rat
  | [] => 1
  | (_, y) :: ps => y * rightProd ps

def err : List (Rat × Rat) → Rat
  | [] => 0
  | (x, y) :: ps => (x-y).abs + err ps

def admissible (r : Rat) (ps : List (Rat × Rat)) : Prop :=
  ∀ p ∈ ps, 0 ≤ p.1 ∧ p.1 ≤ r ∧ 0 ≤ p.2 ∧ p.2 ≤ r

private theorem abs_le_of_bounds (x b : Rat) (hl : -b ≤ x) (hu : x ≤ b) : x.abs ≤ b := by
  by_cases hx : 0 ≤ x
  · rwa [Rat.abs_of_nonneg hx]
  · rw [Rat.abs_of_nonpos (by grind)]
    grind

private theorem bounds_of_abs_le (x b : Rat) (h : x.abs ≤ b) : -b ≤ x ∧ x ≤ b := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx] at h
    grind
  · rw [Rat.abs_of_nonpos (by grind)] at h
    grind

/-- Uniform nonnegative product majorants, with no numerical sampling. -/
theorem product_bounds (r : Rat) (hr : 0 ≤ r) (ps : List (Rat × Rat))
    (h : admissible r ps) :
    (0 ≤ leftProd ps ∧ leftProd ps ≤ r^ps.length) ∧
    (0 ≤ rightProd ps ∧ rightProd ps ≤ r^ps.length) := by
  induction ps with
  | nil => simp [leftProd, rightProd, Rat.pow_zero]; decide
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : admissible r ps := fun v hv => h v (by simp [hv])
    obtain ⟨⟨hl0, hl⟩, ⟨hr0, hr1⟩⟩ := ih ht
    obtain ⟨hx0, hx, hy0, hy⟩ := hp
    have hl' := Rat.mul_le_mul_of_nonneg_right hx hl0
    have hl'' := Rat.mul_le_mul_of_nonneg_left hl hr
    have hr' := Rat.mul_le_mul_of_nonneg_right hy hr0
    have hr'' := Rat.mul_le_mul_of_nonneg_left hr1 hr
    rcases p with ⟨x,y⟩
    simp only [leftProd, rightProd, List.length_cons, Rat.pow_succ]
    constructor
    · exact ⟨Rat.mul_nonneg hx0 hl0, by rw [Rat.mul_comm (r ^ ps.length) r]; exact Rat.le_trans hl' hl''⟩
    · exact ⟨Rat.mul_nonneg hy0 hr0, by rw [Rat.mul_comm (r ^ ps.length) r]; exact Rat.le_trans hr' hr''⟩

/-- Telescoping perturbation bound for arbitrary nonnegative rational factors.
The real-factor proof uses the identical ordered-field argument. -/
theorem product_perturbation (r : Rat) (hr : 0 ≤ r) (ps : List (Rat × Rat))
    (h : admissible r ps) :
    (leftProd ps-rightProd ps).abs ≤ r^(ps.length-1) * err ps := by
  induction ps with
  | nil => simp [leftProd, rightProd, err, Rat.pow_zero]; decide +kernel
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : admissible r ps := fun v hv => h v (by simp [hv])
    obtain ⟨⟨hl0, hl⟩, ⟨hr0, hr1⟩⟩ := product_bounds r hr ps ht
    obtain ⟨hx0, hx, hy0, hy⟩ := hp
    rcases p with ⟨x,y⟩
    simp only [leftProd, rightProd, err, List.length_cons]
    have hx0' : 0 ≤ x := hx0
    have hy0' : 0 ≤ y := hy0
    have hy' : y ≤ r := hy
    have ha := bounds_of_abs_le (x-y) (x-y).abs Rat.le_refl
    have hda : 0 ≤ (x-y).abs := Rat.abs_nonneg
    have hb := bounds_of_abs_le _ _ (ih ht)
    cases ps with
    | nil =>
      simp [leftProd, rightProd, err, Rat.pow_zero, Rat.mul_one, Rat.one_mul, Rat.add_zero]
    | cons p ps =>
      have hn : (p :: ps).length - 1 + 1 = (p :: ps).length := by simp
      have hm : r ^ ((p :: ps).length - 1) * r = r ^ (p :: ps).length := by rw [← Rat.pow_succ, hn]
      have he : 0 ≤ err (p :: ps) := by
        have he' : 0 ≤ (leftProd (p :: ps)-rightProd (p :: ps)).abs := Rat.abs_nonneg
        -- Independent direct positivity, no need to divide by r.
        clear ih hb he' hl0 hl hr0 hr1
        induction (p :: ps) with
        | nil => decide
        | cons a l ih' =>
          rcases a with ⟨u,v⟩
          simp only [err]
          have h := Rat.abs_nonneg (x := u-v)
          grind
      have hupper1 := Rat.mul_le_mul_of_nonneg_right ha.2 hl0
      have hupper2 := Rat.mul_le_mul_of_nonneg_left hl hda
      have hlower1 := Rat.mul_le_mul_of_nonneg_right ha.1 hl0
      have hlower2 := Rat.neg_le_neg hupper2
      have hupper3 := Rat.mul_le_mul_of_nonneg_left hb.2 hy0'
      have hlower3 := Rat.mul_le_mul_of_nonneg_left hb.1 hy0'
      have hupper4 := Rat.mul_le_mul_of_nonneg_right hy' (Rat.mul_nonneg (Rat.pow_nonneg (n := (p :: ps).length - 1) hr) he)
      have hlower4 := Rat.neg_le_neg hupper4
      have hupper5 : y * (r ^ ((p :: ps).length - 1) * err (p :: ps)) ≤ r ^ (p :: ps).length * err (p :: ps) := by
        calc
          _ ≤ r * (r ^ ((p :: ps).length - 1) * err (p :: ps)) := hupper4
          _ = (r ^ ((p :: ps).length - 1) * r) * err (p :: ps) := by rw [← Rat.mul_assoc, Rat.mul_comm r (r ^ ((p :: ps).length - 1))]
          _ = _ := by rw [hm]
      have hlower5 := Rat.neg_le_neg hupper5
      apply abs_le_of_bounds
      · have : (p :: ps).length + 1 - 1 = (p :: ps).length := by omega
        rw [this]
        grind
      · have : (p :: ps).length + 1 - 1 = (p :: ps).length := by omega
        rw [this]
        grind

/-- Sum of 1,...,n, and its cumulative sum. -/
def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

def tetra : Nat → Nat
  | 0 => 0
  | n+1 => tetra n + tri (n+1)

theorem tri_formula (n : Nat) : 2*tri n = n*(n+1) := by
  induction n with
  | zero => decide
  | succ n ih => simp only [tri]; grind

/-- For j=n+1 the weighted deviation sum is tetra n = binomial(j+1,3).
Its recurrence comes from counting the total increment when j is increased. -/
theorem tetra_formula (n : Nat) : 6*tetra n = n*(n+1)*(n+2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [tetra]
    have ht := tri_formula (n+1)
    grind

/-- The actual weighted offset sum, with m controlling the included offsets. -/
def offsetSum (j : Nat) : Nat → Nat
  | 0 => 0
  | h+1 => offsetSum j h + (h+1)*(j-(h+1))

-- A difference formula with no divisions or rational approximation.
theorem offset_increment (j m : Nat) (hm : m ≤ j) :
    offsetSum (j+1) m = offsetSum j m + tri m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [offsetSum, tri]
    rw [ih (by omega)]
    have h : j+1-(m+1) = j-(m+1)+1 := by omega
    rw [h]
    grind

theorem offset_exact (n : Nat) : offsetSum (n+1) n = tetra n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [offsetSum, tetra]
    have h := offset_increment (n+1) n (by omega)
    rw [h, ih]
    have htri : tri (n+1) = tri n + (n+1) := rfl
    have hs : n+1+1-(n+1) = 1 := by omega
    rw [hs, htri]
    grind

theorem weighted_offsets (n : Nat) :
    6*offsetSum (n+1) n = n*(n+1)*(n+2) := by
  rw [offset_exact, tetra_formula]

/-- Finite product times a union-bound lower bound on the omitted tail. -/
def thetaLower (s : Rat) (N : Nat) : Rat :=
  ((List.range N).map (fun i => (1-s^(2*(i+1)))*(1-s^(2*(i+1)-1))^2)).foldl (·*·) 1 *
  (1-s^(2*N+1)*(s+2)/(1-s^2))

/-- Upper bound on sum j(j^2-1)s^(j^2-2)/6, j>=2.
The geometric ratio for the omitted terms j>=11 is <= 2*s^23. -/
def thetaError (s : Rat) : Rat :=
  ((List.range 9).map (fun i => let j := i+2; (j*(j*j-1) : Nat) / (6 : Rat)*s^(j*j-2))).foldl (·+·) 0 +
  220*s^119/(1-2*s^23)

def omitted (s : Rat) (n : Nat) : Rat := s^((n+1)^2)/(1-s^(2*n+3))

-- All exact arithmetic checks for the explicit global corollaries.
theorem global_9_4 :
    thetaLower (2/3) 20 - 2*(1/128)*thetaError (2/3) > omitted (2/3) 4 := by decide +kernel

theorem global_16_9 :
    thetaLower (3/4) 20 - 2*(1/2200)*thetaError (3/4) > omitted (3/4) 5 := by decide +kernel

theorem finite_tail_domains :
    0 < 1-2*(2/3 : Rat)^23 ∧ 0 < 1-2*(3/4 : Rat)^23 ∧
    0 < 1-(2/3 : Rat)^11 ∧ 0 < 1-(3/4 : Rat)^13 ∧
    0 < 1-(2/3 : Rat)^2 ∧ 0 < 1-(3/4 : Rat)^2 := by decide +kernel

#print axioms product_bounds
#print axioms product_perturbation
#print axioms tri_formula
#print axioms tetra_formula
#print axioms offset_increment
#print axioms offset_exact
#print axioms weighted_offsets
#print axioms global_9_4
#print axioms global_16_9
#print axioms finite_tail_domains
end ThetaCentered114
