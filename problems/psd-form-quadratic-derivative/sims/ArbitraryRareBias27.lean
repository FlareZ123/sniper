import Std

/-
Exact rational endpoint and Schur-budget certificate for the
arbitrary-rare-row-bias separator. The polynomial positivity argument and
q(D) coefficient identities are stated in the accompanying manuscript;
this file kernel-checks the exact scalar inequalities used in the interval
and negative-definiteness bounds.
-/

structure Frac where
  num : Int
  den : Nat
  deriving Repr

def frac (n : Int) (d : Nat := 1) : Frac := ⟨n, d⟩
def fzero : Frac := frac 0
def fone : Frac := frac 1

def fadd (x y : Frac) : Frac :=
  frac (x.num * (y.den : Int) + y.num * (x.den : Int)) (x.den * y.den)

def fneg (x : Frac) : Frac := frac (-x.num) x.den
def fsub (x y : Frac) : Frac := fadd x (fneg y)
def fmul (x y : Frac) : Frac := frac (x.num * y.num) (x.den * y.den)
def finv (x : Frac) : Frac := frac (x.den : Int) x.num.natAbs
def fdiv (x y : Frac) : Frac := fmul x (finv y)
def fscale (n : Int) (x : Frac) : Frac := fmul (frac n) x

def flt (x y : Frac) : Prop :=
  x.num * (y.den : Int) < y.num * (x.den : Int)
def feq (x y : Frac) : Prop :=
  x.num * (y.den : Int) = y.num * (x.den : Int)

-- Fixed separator parameters.
def c : Frac := frac 88277 100000
def alpha : Frac := frac 86838 100000
def capC : Frac := frac 3587985 100000
def dOrig : Frac := frac 3 1000
def dNew : Frac := frac 3 100000
def eps : Frac := frac 1 10000000
def eta : Frac := frac 1 100000
def betaEnd : Frac := frac 13145 100000

def H : Frac := fadd fone (fdiv c (fmul capC alpha))
def beta0 : Frac := fsub betaEnd (fmul H dOrig)

-- H0(d) = h00 + h01*d; H1 is constant; H9(d) = h90+h91*d+h92*d^2.
def h00 : Frac := fsub (fadd (frac 8) (fmul c c)) (fmul (frac 2) (fmul capC beta0))
def h01 : Frac := fmul capC (fsub (frac 6) (fmul (frac 2) H))
def h1 : Frac := fadd (frac (-8)) (fmul (frac 2) (fmul (fmul capC alpha) beta0))
def h90 : Frac := fadd (fscale (-16) c)
  (fmul capC (fadd (fmul (frac 8) (fmul (fsub alpha fone) (fsub alpha fone)))
    (fmul (frac 15) (fmul beta0 beta0))))
def h91 : Frac := fadd (fmul (frac 6) (fmul c c))
  (fmul capC (fmul beta0 (fsub (fmul (frac 30) H) (frac 12))))
def h92 : Frac := fmul capC
  (fsub (fadd fone (fmul (frac 15) (fmul H H))) (fmul (frac 12) (fmul (frac 24) H)))

-- Rare off-diagonal bracket B(d) = b0+b1*d.
def b0 : Frac := fadd (fsub (fmul c c) (fmul (frac 2) (fmul capC beta0)))
  (fmul (frac 3) eps)
def b1 : Frac := fadd (fsub capC (fmul (frac 2) (fmul capC H)))
  (fmul (frac 3) eps)

-- Uniform diagonal bounds after core-scale perturbations and epsilon R^3.
def h0Upper : Frac := fadd (fadd h00 (fmul h01 dNew)) (fmul (frac 324) eps)
def h1Upper : Frac := fadd (fadd h1 (fmul (frac 20) eta)) (fmul (frac 156) eps)
def core9 : Frac := fmul (frac 8)
  (fadd (fmul (frac 36) (fmul eta eta)) (fmul (frac 8) eta))
def h9Upper : Frac := fadd
  (fadd (fadd h90 (fmul h91 dNew)) (fmul h92 (fmul dNew dNew)))
  (fadd core9 (fmul (frac 156) eps))
def bAtNew : Frac := fadd b0 (fmul b1 dNew)

-- Exact Schur-complement budget.
def mainBudget : Frac := fdiv
  (fmul (frac 8) (fmul (fdiv (frac 5) (frac 1000)) (fdiv (frac 5) (frac 1000))))
  (fdiv (frac 3) (frac 4000))
def rareBudget : Frac := fdiv
  (fmul (frac 1156) dNew) (fdiv (frac 7) (frac 25))
def schurBudget : Frac := fadd mainBudget rareBudget

theorem H_positive : flt fzero H := by decide
theorem beta0_positive : flt fzero beta0 := by decide
theorem beta_new_below_beta_end :
  flt (fadd beta0 (fmul H dNew)) betaEnd := by decide
theorem new_scale_below_original_scale : flt dNew dOrig := by decide

-- The choice H = 1+c/(C*alpha) makes H1 independent of d.
theorem h1_slope_zero : feq
  (fadd (fscale (-2) (fadd c (fmul capC alpha)))
    (fmul (frac 2) (fmul (fmul capC alpha) H))) fzero := by decide

theorem h0_slope_positive : flt fzero h01 := by decide
theorem h9_linear_positive : flt fzero h91 := by decide
theorem h9_quadratic_positive : flt fzero h92 := by decide
theorem rare_bracket_decreasing : flt b1 fzero := by decide

theorem h0_endpoint_bound : flt h0Upper (fdiv (frac (-2)) (frac 5)) := by decide
theorem h1_uniform_bound : flt h1Upper (fdiv (frac (-3)) (frac 4000)) := by decide
theorem h9_endpoint_bound : flt h9Upper (fdiv (frac (-7)) (frac 25)) := by decide
theorem rare_bracket_lower : flt (fdiv (frac (-17)) (frac 2)) b0 := by decide
theorem rare_bracket_upper : flt bAtNew (frac (-8)) := by decide

theorem main_schur_budget_exact : feq mainBudget (fdiv (frac 4) (frac 15)) := by decide
theorem rare_schur_budget_exact : feq rareBudget (fdiv (frac 867) (frac 7000)) := by decide
theorem schur_budget_exact : feq schurBudget (fdiv (frac 8201) (frac 21000)) := by decide
theorem schur_budget_below_diagonal : flt schurBudget (fdiv (frac 2) (frac 5)) := by decide
