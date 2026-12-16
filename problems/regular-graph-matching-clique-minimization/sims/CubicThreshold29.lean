import Std

namespace CubicThreshold29
abbrev Poly := List Int

def peval : Poly → Rat → Rat
  | [], _ => 0
  | c :: cs, z => (c : Rat) + z * peval cs z

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: padd p q

def scale (a : Int) (p : Poly) : Poly := p.map (a * ·)

def pmul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => padd (scale a q) (0 :: pmul p q)

def ppow (p : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => pmul p (ppow p n)

def psub (p q : Poly) := padd p (scale (-1) q)

@[simp] theorem eval_add (p q : Poly) (z : Rat) :
  peval (padd p q) z = peval p z + peval q z := by
  induction p generalizing q with
  | nil => simp [padd, peval, Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [padd, peval, Rat.add_zero]
    | cons b q =>
      simp only [padd, peval, ih, Rat.intCast_add]
      grind

@[simp] theorem eval_scale (a : Int) (p : Poly) (z : Rat) :
  peval (scale a p) z = (a : Rat) * peval p z := by
  induction p with
  | nil => simp [scale, peval, Rat.mul_zero]
  | cons b p ih =>
    simp only [scale, List.map_cons, peval, Rat.intCast_mul] at *
    grind

@[simp] theorem eval_mul (p q : Poly) (z : Rat) :
  peval (pmul p q) z = peval p z * peval q z := by
  induction p with
  | nil => simp [pmul, peval, Rat.zero_mul]
  | cons a p ih =>
    simp only [pmul, eval_add, eval_scale, peval, ih, Rat.intCast_zero]
    grind

@[simp] theorem eval_pow (p : Poly) (n : Nat) (z : Rat) :
  peval (ppow p n) z = peval p z ^ n := by
  induction n with
  | zero => simp [ppow, peval, Rat.mul_zero, Rat.add_zero, Rat.intCast_one]
  | succ n ih =>
    simp only [ppow, eval_mul, ih, Rat.pow_succ]
    grind

@[simp] theorem eval_sub (p q : Poly) (z : Rat) :
  peval (psub p q) z = peval p z - peval q z := by
  simp only [psub, eval_add, eval_scale, Rat.intCast_neg, Rat.intCast_one]
  grind

-- Polynomial of degree <= n represented as a nonnegative sum of the
-- unnormalized Bernstein basis z^i (1-z)^(n-i).
def bernstein : Nat → Nat → List Int → Poly
  | _, _, [] => []
  | n, i, c :: cs =>
    padd (scale c (pmul (ppow [0,1] i) (ppow [1,-1] (n-i))))
      (bernstein n (i+1) cs)

theorem bernstein_nonneg (n i : Nat) (cs : List Int) (z : Rat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hc : ∀ c ∈ cs, 0 ≤ c) :
    0 ≤ peval (bernstein n i cs) z := by
  induction cs generalizing i with
  | nil => simp [bernstein, peval]
  | cons c cs ih =>
    have h0 : 0 ≤ c := hc c (by simp)
    have hcs : ∀ d ∈ cs, 0 ≤ d := fun d hd => hc d (by simp [hd])
    have hrest := ih (i+1) hcs
    have hb : 0 ≤ 1-z := by grind
    have hp : 0 ≤ z ^ i := Rat.pow_nonneg hz
    have hq : 0 ≤ (1-z) ^ (n-i) := Rat.pow_nonneg hb
    simp only [bernstein, eval_add, eval_scale, eval_mul, eval_pow]
    have hx : peval [0,1] z = z := by simp [peval, Rat.intCast_zero, Rat.intCast_one]; grind
    have hy : peval [1,-1] z = 1-z := by simp [peval, Rat.intCast_one]; grind
    rw [hx,hy]
    exact Rat.add_nonneg (Rat.mul_nonneg (Rat.intCast_nonneg.mpr h0) (Rat.mul_nonneg hp hq)) hrest

def trim : Poly → Poly
  | [] => []
  | c :: cs => match trim cs with
    | [] => if c = 0 then [] else [c]
    | d :: ds => c :: d :: ds

@[simp] theorem eval_trim (p : Poly) (z : Rat) : peval (trim p) z = peval p z := by
  induction p with
  | nil => rfl
  | cons c cs ih =>
    rw [trim]
    split
    next h =>
      rw [h] at ih
      simp only [peval] at ih
      split
      next hc => simp only [peval, hc, ← ih, Rat.intCast_zero]; grind
      next hc => simp only [peval, ← ih]
    next d ds h =>
      rw [h] at ih
      simp only [peval] at ih ⊢
      grind

def certNonneg (cs : List Int) : Bool := cs.all (fun c => c >= 0)

theorem certified (p : Poly) (n : Nat) (cs : List Int)
    (hcoeff : certNonneg cs = true) (hpoly : trim (bernstein n 0 cs) = trim p)
    (z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1) : 0 ≤ peval p z := by
  rw [← eval_trim p z, ← hpoly, eval_trim]
  apply bernstein_nonneg n 0 cs z hz hz1
  intro c hc
  have hh := List.all_eq_true.mp hcoeff c hc
  simpa using hh

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat := if k ≤ n then fac n / (fac k * fac (n-k)) else 0

def bernCoeffs (p : Poly) (n : Nat) : List Int :=
  (List.range (n+1)).map fun j =>
    ((List.range (j+1)).map fun i => p.getD i 0 * (choose (n-i) (j-i) : Int)).sum

def check (p : Poly) (n : Nat) : Bool :=
  let cs := bernCoeffs p n
  certNonneg cs && decide (trim (bernstein n 0 cs) = trim p)

theorem check_sound (p : Poly) (n : Nat) (hc : check p n = true)
    (z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1) : 0 ≤ peval p z := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq] at hc
  exact certified p n (bernCoeffs p n) hc.1 hc.2 z hz hz1

local infixl:65 " +p " => padd
local infixl:65 " -p " => psub
local infixl:70 " *p " => pmul
local infixr:80 " ^p " => ppow

def B : Poly := [1,3]
def C : Poly := [1,1]
def K : Poly := [1,6,3]
def Z : Poly := [0,1]
def D : Poly := [1,2]
def U : Poly := B ^p 2 +p Z *p (C ^p 2)
def L : Poly := B *p D +p Z *p C
def Q : Poly := K ^p 3 *p (B ^p 8)
def X : Poly := Q -p U ^p 6

def kappaPoly : Poly :=
  scale 46 (B *p D +p scale 3 (Z *p D ^p 2)) -p
  scale 39 (B ^p 2 +p Z *p B *p D +p scale 2 (Z *p D ^p 2))

def betaPoly : Poly :=
  scale 225 (Z *p D) +p scale 15 (B *p [15,13]) -p D *p ([15,13] ^p 2)

def tMaxPoly : Poly := scale 287 ([15,13] ^p 2) -p scale 225000 Z

def deltaPoly : Poly :=
  scale 100 (([15,13] ^p 14) *p X) -p
    scale 4 (Q *p (scale 121 ((scale 225 Z ^p 5) *p ([15,13] ^p 4)) +p
                         scale 1400 (scale 225 Z ^p 7)))

def E0 : Poly := U ^p 2 +p Z ^p 2 *p C ^p 2 *p (B -p C ^p 2)
def E1 : Poly := B ^p 4 +p scale 2 (Z *p B ^p 3) +p Z ^p 2 *p C *p B ^p 2

def oneSingletonPoly : Poly :=
  scale 6 (U ^p 6 *p ((E0 -p U ^p 2) *p L *p E1 +p Z *p C *p (E1 -p E0) *p E0)) -p
  X *p L *p E0 *p E1

def F1 : Poly := U +p Z *p (B -p C ^p 2)
def F2 : Poly := B ^p 2 *p (B +p Z *p C)

def twoSingletonPoly : Poly :=
  scale 12 (U ^p 6 *p (Z *p C *p (F1 -p U) *p L *p F2 +p
     (Z *p C) ^p 2 *p (F2 -p F1 *p C ^p 2) *p F1)) -p
  X *p L ^p 2 *p F1 *p F2

def N : Poly := B ^p 4 +p scale 3 (Z *p C ^p 2 *p B ^p 2) +p
                scale 3 (Z ^p 2 *p C ^p 2 *p B) +p Z ^p 3 *p C ^p 3

def noSingletonPoly : Poly := N ^p 4 -p K ^p 3 *p U ^p 6

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem smallCertificates :
  check kappaPoly 3 = true ∧ check betaPoly 3 = true ∧ check tMaxPoly 2 = true ∧
  check X 18 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem deltaCertificate : check deltaPoly 32 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem oneSingletonCertificate : check oneSingletonPoly 36 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem twoSingletonCertificate : check twoSingletonPoly 32 = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noSingletonCertificate : check noSingletonPoly 24 = true := by decide +kernel

theorem scalar_nonneg (z : Rat) (hz : 0 ≤ z) (hz1 : z ≤ 1) :
  0 ≤ peval kappaPoly z ∧ 0 ≤ peval betaPoly z ∧ 0 ≤ peval tMaxPoly z ∧
  0 ≤ peval X z ∧ 0 ≤ peval deltaPoly z ∧
  0 ≤ peval oneSingletonPoly z ∧ 0 ≤ peval twoSingletonPoly z ∧
  0 ≤ peval noSingletonPoly z := by
  exact ⟨check_sound _ _ smallCertificates.1 z hz hz1,
    check_sound _ _ smallCertificates.2.1 z hz hz1,
    check_sound _ _ smallCertificates.2.2.1 z hz hz1,
    check_sound _ _ smallCertificates.2.2.2 z hz hz1,
    check_sound _ _ deltaCertificate z hz hz1,
    check_sound _ _ oneSingletonCertificate z hz hz1,
    check_sound _ _ twoSingletonCertificate z hz hz1,
    check_sound _ _ noSingletonCertificate z hz hz1⟩

-- Exact arithmetic constants in the odd-cycle estimate.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem constants :
  (46/39 : Rat)^2 ≤ 7/5 ∧ (7/5 : Rat)^2 ≤ 2 ∧
  (7/10 : Rat)^7 * (8/3) ≤ 1 ∧ (8/9 : Rat)^13 * 4 ≤ 1 ∧
  (8/9 : Rat)^21 * 4^3 ≤ (4/3)^7 ∧
  (8/9 : Rat)^36 * 4^4 ≤ (4/3)^9 ∧
  (8/9 : Rat)^55 * 4^5 ≤ (4/3)^11 ∧
  (6/5 : Rat) / (1-(287/1000 : Rat)^5)^2 ≤ 121/100 ∧
  (64/7 : Rat) / ((1-4*(287/1000 : Rat)^2)*(1-(287/1000 : Rat)^7)^2) ≤ 14 := by
  decide +kernel

#print axioms eval_add
#print axioms eval_scale
#print axioms eval_mul
#print axioms eval_pow
#print axioms eval_sub
#print axioms bernstein_nonneg
#print axioms eval_trim
#print axioms check_sound
#print axioms smallCertificates
#print axioms deltaCertificate
#print axioms oneSingletonCertificate
#print axioms twoSingletonCertificate
#print axioms noSingletonCertificate
#print axioms scalar_nonneg
#print axioms constants

end CubicThreshold29
