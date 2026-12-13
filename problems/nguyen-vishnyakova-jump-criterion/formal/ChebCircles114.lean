import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ChebCircles114

/-- The polynomial pair (T_n,U_{n-1}), with U_{-1}=0. -/
def pair (x : Rat) : Nat → Rat × Rat
  | 0 => (1,0)
  | n+1 => let (t,u) := pair x n; (x*t-(1-x*x)*u,t+x*u)

def T (x : Rat) (n : Nat) : Rat := (pair x n).1
def U (x : Rat) (n : Nat) : Rat := (pair x n).2

theorem T_succ (x : Rat) (n : Nat) :
    T x (n+1) = x*T x n-(1-x*x)*U x n := by rfl

theorem U_succ (x : Rat) (n : Nat) : U x (n+1) = T x n+x*U x n := by rfl

theorem unit_invariant (x : Rat) (n : Nat) :
    (T x n)^2+(1-x*x)*(U x n)^2=1 := by
  induction n with
  | zero => simp [T,U,pair] <;> grind
  | succ n ih =>
    rw [T_succ, U_succ]
    grind

private theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hh : 0 ≤ -x := by grind
    have hs := Rat.pow_nonneg (n := 2) hh
    grind

theorem T_bounds (x : Rat) (n : Nat) (hl : -1 ≤ x) (hu : x ≤ 1) :
    -1 ≤ T x n ∧ T x n ≤ 1 := by
  have h := unit_invariant x n
  have hx : 0 ≤ (1-x)*(1+x) := Rat.mul_nonneg (by grind) (by grind)
  have hx' : 0 ≤ 1-x*x := by grind
  have hp := Rat.mul_nonneg hx' (square_nonneg (U x n))
  have hsq : (T x n)^2 ≤ 1 := by grind
  constructor
  · by_cases hh : -1 ≤ T x n
    · exact hh
    · have hh1 : 0 < -T x n-1 := by grind
      have hh2 : 0 < -T x n+1 := by grind
      have hc := Rat.mul_pos hh1 hh2
      grind
  · by_cases hh : T x n ≤ 1
    · exact hh
    · have hh1 : 0 < T x n-1 := by grind
      have hh2 : 0 < T x n+1 := by grind
      have hc := Rat.mul_pos hh1 hh2
      grind

/-- Exact general second-kind Chebyshev bound via the unit-circle invariant. -/
theorem U_bounds (x : Rat) (n : Nat) (hl : -1 ≤ x) (hu : x ≤ 1) :
    -(n : Rat) ≤ U x n ∧ U x n ≤ n := by
  induction n with
  | zero => simp [U,pair]
  | succ n ih =>
    obtain ⟨htl,htu⟩ := T_bounds x n hl hu
    obtain ⟨hul,huu⟩ := ih
    have hn : (0 : Rat) ≤ n := by grind
    have hxp : 0 ≤ (1-x) := by grind
    have hxm : 0 ≤ (1+x) := by grind
    rw [U_succ]
    have hb : -(n : Rat) ≤ x*U x n ∧ x*U x n ≤ n := by
      by_cases hx : 0 ≤ x
      · have h1 := Rat.mul_le_mul_of_nonneg_left huu hx
        have h2 := Rat.mul_le_mul_of_nonneg_left hul hx
        have h3 := Rat.mul_le_mul_of_nonneg_right hu hn
        grind
      · have hx' : 0 ≤ -x := by grind
        have h1 := Rat.mul_le_mul_of_nonneg_left huu hx'
        have h2 := Rat.mul_le_mul_of_nonneg_left hul hx'
        have h3 := Rat.mul_le_mul_of_nonneg_right (show -x ≤ 1 by grind) hn
        grind
    simp only [Rat.natCast_add, Rat.natCast_ofNat]
    grind

/-- Formal derivative pair, obtained by applying the polynomial product rule. -/
def dPair (x : Rat) : Nat → Rat × Rat
  | 0 => (0,0)
  | n+1 => let (dt,du) := dPair x n
           let (t,u) := pair x n
           (t+x*dt+2*x*u-(1-x*x)*du,dt+u+x*du)

def DT (x : Rat) (n : Nat) : Rat := (dPair x n).1
def DU (x : Rat) (n : Nat) : Rat := (dPair x n).2

theorem DT_succ (x : Rat) (n : Nat) :
    DT x (n+1) = T x n+x*DT x n+2*x*U x n-(1-x*x)*DU x n := by rfl

theorem DU_succ (x : Rat) (n : Nat) :
    DU x (n+1) = DT x n+U x n+x*DU x n := by rfl

/-- Derivative identity and its division-free companion, for every degree. -/
theorem derivative_identity (x : Rat) (n : Nat) :
    DT x n = (n : Rat)*U x n ∧
    (1-x*x)*DU x n = x*U x n-(n : Rat)*T x n := by
  induction n with
  | zero => simp [DT,DU,T,U,dPair,pair] <;> grind
  | succ n ih =>
    obtain ⟨h1,h2⟩ := ih
    rw [DT_succ,DU_succ,T_succ,U_succ]
    simp only [Rat.natCast_add, Rat.natCast_ofNat]
    grind

theorem DT_bounds (x : Rat) (n : Nat) (hl : -1 ≤ x) (hu : x ≤ 1) :
    -((n : Rat)^2) ≤ DT x n ∧ DT x n ≤ (n : Rat)^2 := by
  rw [(derivative_identity x n).1]
  have hn : (0 : Rat) ≤ n := by grind
  obtain ⟨h1,h2⟩ := U_bounds x n hl hu
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 hn
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 hn
  grind

-- All exact constants used for the analytic circle classification.
theorem squared_weights (n : Nat) : (n+4)^2 ≤ 16*2^n := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    have h : (n+5)^2 ≤ 2*(n+4)^2 := by
      simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      grind
    calc
      (n+1+4)^2 = (n+5)^2 := by congr 1 <;> omega
      _ ≤ 2*(n+4)^2 := h
      _ ≤ 2*(16*2^n) := Nat.mul_le_mul_left _ ih
      _ = 16*2^(n+1) := by rw [Nat.pow_succ]; omega

def C : Rat := 45/16
def bMax : Rat := 5963/10000

theorem general_quotient_guard :
    1/C < bMax^2 ∧
    2*bMax/C^4 < 1 ∧
    4*bMax/C+9*bMax^2/C^3+16*bMax^3/C^6/(1-2*bMax/C^4) = 3310776073911329492/3314410482568359375 ∧
    (3310776073911329492/3314410482568359375 : Rat) < 1 := by decide +kernel

theorem monotone_guards :
    (1/3 : Rat) < (7/12)^2 ∧
    (7/12 : Rat)/9 < 1/15 ∧
    (8*(7/12)^3 : Rat) < 28/13 ∧
    (2*(7/12)^4-(14/13)*(2*(7/12)-1) : Rat) > 1/20 ∧
    (1-4*(7/12)/3-(2/9)/9-(2/9)/14 : Rat) > 0 ∧
    (6*(7/12)^3/27/(1-2*(7/12)/27) : Rat) < 1/20 ∧
    ((4/3)*(1/20)-1/20 : Rat) = 1/60 := by decide +kernel

/-- Exact monotonicity of the polynomial giving the lower bound on left-right asymmetry. -/
def asymLower (b : Rat) : Rat := 2*b^4-(14/13)*(2*b-1)

theorem asym_factor (b c : Rat) :
    asymLower b - asymLower c = (c-b)*(28/13-2*(c+b)*(c*c+b*b)) := by
  unfold asymLower
  grind

theorem asymmetry_guard (b : Rat) (hl : 0 ≤ b) (hu : b ≤ 7/12) : 1/20 < asymLower b := by
  have cpos : 0 ≤ (7/12 : Rat) := by decide +kernel
  have hsum : 0 ≤ b+7/12 ∧ b+7/12 ≤ 7/6 := by grind
  have hb2 := Rat.mul_le_mul_of_nonneg_left hu hl
  have hc2 := Rat.mul_le_mul_of_nonneg_right hu cpos
  have hsquares : 0 ≤ b*b+(7/12)*(7/12) ∧ b*b+(7/12)*(7/12) ≤ 2*(7/12)*(7/12) := by
    have hbb := Rat.mul_nonneg hl hl
    grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hsum.2 hsquares.1
  have h2 := Rat.mul_le_mul_of_nonneg_left hsquares.2 (show (0:Rat) ≤ 7/6 by decide +kernel)
  have h3 : 2*(7/12+b)*((7/12)*(7/12)+b*b) < 28/13 := by
    have hh : (2*(7/6)*(2*(7/12)*(7/12)) : Rat) < 28/13 := by decide +kernel
    grind
  have hp := Rat.mul_nonneg (show 0 ≤ 7/12-b by grind) (show 0 ≤ 28/13-2*(7/12+b)*((7/12)*(7/12)+b*b) by grind)
  have hid := asym_factor b (7/12)
  have hc : 1/20 < asymLower (7/12) := by decide +kernel
  grind

#print axioms unit_invariant
#print axioms T_bounds
#print axioms U_bounds
#print axioms derivative_identity
#print axioms DT_bounds
#print axioms squared_weights
#print axioms general_quotient_guard
#print axioms monotone_guards
#print axioms asym_factor
#print axioms asymmetry_guard
end ChebCircles114
