import Std

/-! Finite algebra supporting the radial Gaussian oscillation construction.
The real Chebyshev/Poisson envelopes, moment integrals, Fourier localization,
and Hardy/Besov estimates are analytic parts of the manuscript. This file
checks the polynomial-degree/atom-budget and confluent-difference structure. -/
namespace RadialGaussian9
open Lean.Grind

variable {F : Type} [Field F]

def eval (x : F) : List F → F
  | [] => 0
  | a :: as => a + x * eval x as

def addP : List F → List F → List F
  | [], bs => bs
  | as, [] => as
  | a :: as, b :: bs => (a+b) :: addP as bs

def scaleP (c : F) (as : List F) := as.map (fun a => c*a)

def mulP : List F → List F → List F
  | [], _ => []
  | a :: as, bs => addP (scaleP a bs) (0 :: mulP as bs)

theorem eval_addP (x : F) (as bs : List F) :
    eval x (addP as bs) = eval x as + eval x bs := by
  induction as generalizing bs with
  | nil => simp [addP, eval]; grind
  | cons a as ih =>
    cases bs with
    | nil => simp [addP, eval]; grind
    | cons b bs => simp [addP, eval, ih]; grind

theorem eval_scaleP (c x : F) (as : List F) :
    eval x (scaleP c as) = c * eval x as := by
  induction as with
  | nil => simp [scaleP, eval]; grind
  | cons a as ih =>
    change c*a + x * eval x (scaleP c as) = c * (a + x * eval x as)
    rw [ih]
    grind

theorem eval_mulP (x : F) (as bs : List F) :
    eval x (mulP as bs) = eval x as * eval x bs := by
  induction as with
  | nil => simp [mulP, eval]; grind
  | cons a as ih => simp [mulP, eval_addP, eval_scaleP, eval, ih]; grind

theorem length_addP (as bs : List F) :
    (addP as bs).length = max as.length bs.length := by
  induction as generalizing bs with
  | nil => simp [addP]
  | cons a as ih =>
    cases bs with
    | nil => simp [addP]
    | cons b bs => simp [addP, ih]

theorem length_scaleP (c : F) (as : List F) : (scaleP c as).length = as.length := by
  simp [scaleP]

theorem length_mulP_le (as bs : List F) (hb : 1 ≤ bs.length) :
    (mulP as bs).length ≤ as.length + bs.length - 1 := by
  induction as with
  | nil => simp [mulP]
  | cons a as ih =>
    simp [mulP, length_addP, length_scaleP]
    omega

def cheb (a b : F) : Nat → List F
  | 0 => [1]
  | 1 => [a,b]
  | n+2 => addP (mulP [2*a,2*b] (cheb a b (n+1))) (scaleP (-1) (cheb a b n))

def chebVal (z : F) : Nat → F
  | 0 => 1
  | 1 => z
  | n+2 => 2*z*chebVal z (n+1) - chebVal z n

theorem eval_cheb (a b x : F) (n : Nat) :
    eval x (cheb a b n) = chebVal (a+b*x) n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [cheb, chebVal, eval]; grind
    | succ n =>
      cases n with
      | zero => simp [cheb, chebVal, eval]; grind
      | succ n =>
        simp [cheb, chebVal, eval_addP, eval_mulP, eval_scaleP, ih (n+1) (by omega), ih n (by omega), eval]
        grind

theorem cheb_length_pos (a b : F) (n : Nat) : 1 ≤ (cheb a b n).length := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [cheb]
    | succ n =>
      cases n with
      | zero => simp [cheb]
      | succ n =>
        simp [cheb, length_addP, length_scaleP]
        have h := ih n (by omega)
        omega

theorem cheb_length_le (a b : F) (n : Nat) : (cheb a b n).length ≤ n+1 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [cheb]
    | succ n =>
      cases n with
      | zero => simp [cheb]
      | succ n =>
        simp [cheb, length_addP, length_scaleP]
        have h := length_mulP_le [2*a, 2*b] (cheb a b (n+1)) (cheb_length_pos a b (n+1))
        have h1 := ih (n+1) (by omega)
        have h0 := ih n (by omega)
        simp at h
        omega

/-- The polynomial in the plateau construction has degree at most 2*m.
The list convention permits leading zeroes, so the length directly bounds
its number of monomial slots. -/
theorem corrected_plateau_budget (a b : F) (m : Nat) (expP correction : List F)
    (he : expP.length ≤ m+1) (hc : correction.length ≤ m+1)
    (hne : 1 ≤ (addP (cheb a b m) (scaleP (-1) correction)).length) :
    (mulP expP (addP (cheb a b m) (scaleP (-1) correction))).length ≤ 2*m+1 := by
  have h := length_mulP_le expP (addP (cheb a b m) (scaleP (-1) correction)) hne
  have hcheb := cheb_length_le a b m
  rw [length_addP, length_scaleP] at h
  omega

/-- A direct polynomial in q=exp(-|x|^2) gives no more than m+1 positive
exponent slots after multiplication by q. -/
theorem direct_positive_budget (a b : F) (m : Nat) :
    (cheb a b m).length ≤ m+1 := cheb_length_le a b m

def diffP (h : F) : Nat → List F
  | 0 => [1]
  | j+1 => mulP [h, -h] (diffP h j)

theorem diffP_pos (h : F) (j : Nat) : 1 ≤ (diffP h j).length := by
  induction j with
  | zero => simp [diffP]
  | succ j ih => simp [diffP, mulP, length_addP, length_scaleP]; omega

theorem diffP_length_le (h : F) (j : Nat) : (diffP h j).length ≤ j+1 := by
  induction j with
  | zero => simp [diffP]
  | succ j ih =>
    have hl := length_mulP_le [h,-h] (diffP h j) (diffP_pos h j)
    simp [diffP] at *
    omega

theorem eval_diffP (h z : F) (j : Nat) :
    eval z (diffP h j) = (h*(1-z))^j := by
  induction j with
  | zero => simp [diffP, eval]; grind
  | succ j ih =>
    simp [diffP, eval_mulP, eval, ih, Semiring.pow_succ]; grind

/-- The largest confluent monomial degree bounds all of its finite-difference
exponential slots. If j<=2m then only indices 0,...,2m can occur. -/
theorem confluent_budget (h : F) (j m : Nat) (hj : j ≤ 2*m) :
    (diffP h j).length ≤ 2*m+1 := by
  have := diffP_length_le h j
  omega

#print axioms eval_addP
#print axioms eval_scaleP
#print axioms eval_mulP
#print axioms length_mulP_le
#print axioms eval_cheb
#print axioms cheb_length_le
#print axioms corrected_plateau_budget
#print axioms eval_diffP
#print axioms confluent_budget
end RadialGaussian9
