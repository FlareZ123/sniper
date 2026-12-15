import Std

/-! Independent exact integer-polynomial certificate. This checks the algebraic
part of the interval proofs, not the analytic Gamma/Stirling coefficient bounds.
All statements concern actual polynomial evaluation, not just computed flags. -/
namespace MLPoly69

def eval (p : List Int) (x : Rat) : Rat :=
  match p with
  | [] => 0
  | a :: as => (a : Rat) + x * eval as x

def iabs (a : Int) : Int := if a < 0 then -a else a

def absSum : List Int → Int
  | [] => 0
  | a :: as => iabs a + absSum as

def lower : List Int → Int
  | [] => 0
  | a :: as => a - absSum as

theorem iabs_bounds (a : Int) : -iabs a ≤ a ∧ a ≤ iabs a := by
  unfold iabs
  split <;> omega

theorem mul_unit_bound (x y b : Rat) (hx : -1 ≤ x) (hx' : x ≤ 1)
    (hy : -b ≤ y) (hy' : y ≤ b) : -b ≤ x*y ∧ x*y ≤ b := by
  rcases (Rat.le_total : (0 : Rat) ≤ y ∨ y ≤ 0) with hp | hn
  · have h1 := Rat.mul_le_mul_of_nonneg_right hx hp
    have h2 := Rat.mul_le_mul_of_nonneg_right hx' hp
    have e1 : (-1 : Rat)*y = -y := by grind
    have e2 : (1 : Rat)*y = y := by grind
    rw [e1] at h1
    rw [e2] at h2
    exact ⟨by grind, by grind⟩
  · have hp : 0 ≤ -y := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hx hp
    have h2 := Rat.mul_le_mul_of_nonneg_right hx' hp
    have e1 : (-1 : Rat)*(-y) = y := by grind
    have e2 : (1 : Rat)*(-y) = -y := by grind
    have e3 : x * (-y) = -(x*y) := by grind
    rw [e1,e3] at h1
    rw [e2,e3] at h2
    exact ⟨by grind, by grind⟩

theorem abs_eval (p : List Int) (x : Rat) (hx : -1 ≤ x) (hx' : x ≤ 1) :
    -(absSum p : Rat) ≤ eval p x ∧ eval p x ≤ (absSum p : Rat) := by
  induction p with
  | nil => simp [eval, absSum]
  | cons a as ih =>
    have hb := iabs_bounds a
    have h₁ : -(iabs a : Rat) ≤ (a : Rat) := by
      rw [← Rat.intCast_neg]; exact Rat.intCast_le_intCast.mpr hb.1
    have h₂ : (a : Rat) ≤ (iabs a : Rat) := Rat.intCast_le_intCast.mpr hb.2
    have hm := mul_unit_bound x (eval as x) (absSum as : Rat) hx hx' ih.1 ih.2
    simp only [absSum, eval, Rat.intCast_add]
    exact ⟨by grind, by grind⟩

theorem lower_eval (p : List Int) (x : Rat) (hx : -1 ≤ x) (hx' : x ≤ 1) :
    (lower p : Rat) ≤ eval p x := by
  cases p with
  | nil => simp [lower, eval]
  | cons a as =>
    have h := abs_eval as x hx hx'
    have hm := mul_unit_bound x (eval as x) (absSum as : Rat) hx hx' h.1 h.2
    simp only [lower, eval, Rat.intCast_sub]
    grind

def addConst (c : Int) : List Int → List Int
  | [] => [c]
  | a :: as => (a+c) :: as

def linear (c d : Int) : List Int → List Int
  | [] => []
  | a :: as => (c*a) :: addConst (d*a) (linear c d as)

theorem eval_addConst (c : Int) (p : List Int) (x : Rat) :
    eval (addConst c p) x = (c : Rat) + eval p x := by
  cases p <;> simp [eval,addConst,Rat.intCast_add] <;> grind

theorem eval_linear (c d : Int) (p : List Int) (x : Rat) :
    eval (linear c d p) x = ((c : Rat) + (d : Rat)*x) * eval p x := by
  induction p with
  | nil => simp [linear,eval]
  | cons a as ih =>
    simp only [linear,eval,Rat.intCast_mul,eval_addConst,ih]
    grind

-- transform p((c+d*x)/s), multiplied by s^p.length.  A slightly
-- redundant factor s avoids special-case degrees for empty polynomials.
def affine (c d s : Int) : List Int → List Int
  | [] => []
  | a :: as => addConst (a*s^(as.length+1)) (linear c d (affine c d s as))

theorem eval_affine (c d s : Int) (p : List Int) (x : Rat) (hs : (s : Rat) ≠ 0) :
    eval (affine c d s p) x = (s : Rat)^p.length *
      eval p (((c : Rat)+(d : Rat)*x)/(s : Rat)) := by
  induction p with
  | nil => simp [affine,eval]
  | cons a as ih =>
    simp only [affine,eval_addConst,eval_linear,ih,eval,List.length_cons,
      Rat.intCast_mul,Rat.intCast_pow,Rat.pow_succ]
    have hdiv := Rat.div_mul_cancel (a := (c : Rat)+(d : Rat)*x) hs
    grind

-- More efficient exact bisection on [-1,1], with a fixed global degree
-- bound carried by the polynomial representation. Every subdivision
-- is a positive integer scaling, so strict positivity is preserved.
def cert (p : List Int) (depth : Nat) : Bool :=
  if lower p > 0 then true else
    match depth with
    | 0 => false
    | n+1 => cert (affine (-1) 1 2 p) n && cert (affine 1 1 2 p) n

theorem cert_sound (depth : Nat) (p : List Int) (h : cert p depth = true)
    (x : Rat) (hx : -1 ≤ x) (hx' : x ≤ 1) : 0 < eval p x := by
  induction depth generalizing p x with
  | zero =>
    simp only [cert] at h
    split at h
    · have hpos : (0 : Rat) < (lower p : Rat) := Rat.intCast_lt_intCast.mpr (by assumption)
      have hh := lower_eval p x hx hx'
      grind
    · contradiction
  | succ n ih =>
    simp only [cert] at h
    split at h
    · have hpos : (0 : Rat) < (lower p : Rat) := Rat.intCast_lt_intCast.mpr (by assumption)
      have hh := lower_eval p x hx hx'
      grind
    · have hc : cert (affine (-1) 1 2 p) n = true ∧ cert (affine 1 1 2 p) n = true := by simpa using h
      have hp : 0 < (2 : Rat)^p.length := Rat.pow_pos (by decide)
      by_cases h0 : x ≤ 0
      · have hy : -1 ≤ 2*x+1 := by grind
        have hy' : 2*x+1 ≤ 1 := by grind
        have hh := ih (affine (-1) 1 2 p) hc.1 (2*x+1) hy hy'
        rw [eval_affine (-1) 1 2 p (2*x+1) (by decide)] at hh
        have he : (((-1 : Int) : Rat)+((1 : Int) : Rat)*(2*x+1))/((2 : Int) : Rat) = x := by grind
        rw [he] at hh
        have hpp : 0 < ((2 : Int) : Rat)^p.length := hp
        by_cases hz : eval p x ≤ 0
        · have hle := Rat.mul_le_mul_of_nonneg_left hz (Rat.le_of_lt hpp)
          have hz' : ((2 : Int) : Rat)^p.length * 0 = 0 := by grind
          rw [hz'] at hle
          grind
        · grind
      · have hy : -1 ≤ 2*x-1 := by grind
        have hy' : 2*x-1 ≤ 1 := by grind
        have hh := ih (affine 1 1 2 p) hc.2 (2*x-1) hy hy'
        rw [eval_affine 1 1 2 p (2*x-1) (by decide)] at hh
        have he : (((1 : Int) : Rat)+((1 : Int) : Rat)*(2*x-1))/((2 : Int) : Rat) = x := by grind
        rw [he] at hh
        have hpp : 0 < ((2 : Int) : Rat)^p.length := hp
        by_cases hz : eval p x ≤ 0
        · have hle := Rat.mul_le_mul_of_nonneg_left hz (Rat.le_of_lt hpp)
          have hz' : ((2 : Int) : Rat)^p.length * 0 = 0 := by grind
          rw [hz'] at hle
          grind
        · grind

theorem interval_sound (p : List Int) (B : Int) (depth : Nat) (hb : 0 < B)
    (hc : cert (affine B B 2 p) depth = true)
    (x : Rat) (hx : 0 ≤ x) (hx' : x ≤ (B : Rat)) : 0 < eval p x := by
  have hB : (0 : Rat) < (B : Rat) := Rat.intCast_lt_intCast.mpr hb
  have hBne : (B : Rat) ≠ 0 := by grind
  have hdiv := Rat.div_mul_cancel (a := 2*x) hBne
  have hy : -1 ≤ 2*x/(B : Rat)-1 := by
    have h : (0 : Rat) ≤ 2*x/(B : Rat) := by
      apply Rat.le_of_mul_le_mul_right (c := (B : Rat)) _ hB
      rw [hdiv]
      grind
    grind
  have hy' : 2*x/(B : Rat)-1 ≤ 1 := by
    have h : 2*x/(B : Rat) ≤ 2 := by
      apply Rat.le_of_mul_le_mul_right (c := (B : Rat)) _ hB
      rw [hdiv]
      grind
    grind
  have hh := cert_sound depth (affine B B 2 p) hc (2*x/(B : Rat)-1) hy hy'
  rw [eval_affine B B 2 p (2*x/(B : Rat)-1) (by decide)] at hh
  have e : ((B : Rat)+(B : Rat)*(2*x/(B : Rat)-1))/((2 : Int) : Rat) = x := by
    grind
  rw [e] at hh
  have hp : (0 : Rat) < ((2 : Int) : Rat)^p.length := Rat.pow_pos (by decide)
  exact Rat.lt_of_mul_lt_mul_left (c := ((2 : Int) : Rat)^p.length) (a := 0) (b := eval p x)
    (by simpa [Rat.mul_zero] using hh) (Rat.le_of_lt hp)

-- Shifting the constant represents subtracting a threshold exactly.
theorem threshold_sound (p : List Int) (B T : Int) (depth : Nat) (hb : 0 < B)
    (hc : cert (affine B B 2 (addConst (-T) p)) depth = true)
    (x : Rat) (hx : 0 ≤ x) (hx' : x ≤ (B : Rat)) : (T : Rat) < eval p x := by
  have hh := interval_sound (addConst (-T) p) B depth hb hc x hx hx'
  rw [eval_addConst,Rat.intCast_neg] at hh
  grind

end MLPoly69
