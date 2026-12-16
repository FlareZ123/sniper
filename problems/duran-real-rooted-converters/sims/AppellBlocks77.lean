import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000
open Lean.Grind Std
namespace AppellBlocks77

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast
abbrev Poly (R : Type) := Nat → R

def plus (p q : Poly R) : Poly R := fun k => p k + q k
def scale (a : R) (p : Poly R) : Poly R := fun k => a * p k
def deriv (p : Poly R) : Poly R := fun k => ((k:R)+1) * p (k+1)
def euler (p : Poly R) : Poly R := fun k => (k:R) * p k
def step (a : R) (p : Poly R) : Poly R := fun k => p k - a * deriv p k

def factors : List R → Poly R → Poly R
  | [],p => p
  | a::as,p => step a (factors as p)

-- Sum over factor deletions, with coefficient a_j and D on the remaining product.
def deletionSum : List R → Poly R → Poly R
  | [],_ => fun _ => 0
  | a::as,p => plus (scale a (deriv (factors as p))) (step a (deletionSum as p))

theorem step_plus (a : R) (p q : Poly R) :
    step a (plus p q) = plus (step a p) (step a q) := by
  funext k
  simp [step,plus,deriv]
  grind

theorem step_scale (a b : R) (p : Poly R) :
    step a (scale b p) = scale b (step a p) := by
  funext k
  simp [step,scale,deriv]
  grind

theorem deriv_step (a : R) (p : Poly R) :
    deriv (step a p) = step a (deriv p) := by
  funext k
  simp [deriv,step,Semiring.natCast_succ]
  grind

theorem euler_step (a : R) (p : Poly R) :
    euler (step a p) = plus (step a (euler p)) (scale a (deriv p)) := by
  funext k
  simp [euler,step,plus,scale,deriv,Semiring.natCast_succ]
  grind

theorem factors_scale (as : List R) (a : R) (p : Poly R) :
    factors as (scale a p) = scale a (factors as p) := by
  induction as with
  | nil => rfl
  | cons b bs ih => rw [factors,ih,step_scale,factors]

theorem factors_deriv (as : List R) (p : Poly R) :
    deriv (factors as p) = factors as (deriv p) := by
  induction as with
  | nil => rfl
  | cons b bs ih => rw [factors,deriv_step,ih,factors]

theorem euler_factors (as : List R) (p : Poly R) :
    euler (factors as p) = plus (factors as (euler p)) (deletionSum as p) := by
  induction as with
  | nil => funext k; simp [factors,deletionSum,plus]; grind
  | cons a as ih =>
    rw [factors,euler_step,ih,step_plus]
    funext k
    simp only [plus,factors,deletionSum]
    grind

def monomial (n : Nat) : Poly R := fun k => if k=n then 1 else 0

theorem euler_monomial (n : Nat) : euler (monomial n : Poly R) = scale (n:R) (monomial n) := by
  funext k
  by_cases h : k=n
  · subst k; simp [euler,monomial,scale]
  · simp [euler,monomial,scale,h]; grind

-- Literal arbitrary-degree, arbitrary-list coefficient Euler identity.
theorem block_euler (as : List R) (n k : Nat) :
    (k:R) * factors as (monomial n) k =
      (n:R) * factors as (monomial n) k + deletionSum as (monomial n) k := by
  have h := euler_factors as (monomial n : Poly R)
  rw [euler_monomial,factors_scale] at h
  exact congrFun h k

-- The exact homogeneous positive-residue mass inequality used at critical points.
def weightSum : List (R × R) → R
  | [] => 0
  | (_,w)::ws => w + weightSum ws

def weightedSum : List (R × R) → R
  | [] => 0
  | (a,w)::ws => a*w + weightedSum ws

theorem weightedSum_ge (a : R) (ws : List (R × R))
    (hw : ∀ t ∈ ws, a ≤ t.1 ∧ 0 ≤ t.2) :
    a * weightSum ws ≤ weightedSum ws := by
  induction ws with
  | nil => simp [weightSum,weightedSum]; grind
  | cons t ts ih =>
    have ht := hw t (by simp)
    have htail := ih (fun x hx => hw x (by simp [hx]))
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right ht.1 ht.2
    rcases t with ⟨b,w⟩
    simp [weightSum,weightedSum] at *
    grind

structure RootMass (R : Type) where
  root : R
  invSq : R
  weights : List (R × R)

def energy : List (RootMass R) → R
  | [] => 0
  | t::ts => t.invSq + energy ts

def mass : List (RootMass R) → R
  | [] => 0
  | t::ts => weightedSum t.weights * t.invSq + mass ts

theorem mass_ge (a L : R) (ha : 0 ≤ a) (ts : List (RootMass R))
    (h : ∀ t ∈ ts, L ≤ t.root ∧ 0 ≤ t.invSq ∧
      weightSum t.weights = t.root ∧ (∀ w ∈ t.weights, a ≤ w.1 ∧ 0 ≤ w.2)) :
    a*L*energy ts ≤ mass ts := by
  induction ts with
  | nil => simp [energy,mass]; grind
  | cons t ts ih =>
    obtain ⟨hr,hinv,heq,hw⟩ := h t (by simp)
    have htail := ih (fun x hx => h x (by simp [hx]))
    have h1 := weightedSum_ge a t.weights hw
    rw [heq] at h1
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hr ha
    have h3 : a*L ≤ weightedSum t.weights := by grind
    have h4 := OrderedRing.mul_le_mul_of_nonneg_right h3 hinv
    simp only [energy,mass]
    grind

theorem curvature_gate (a M N : R) (ha : 0 ≤ a) (ts : List (RootMass R))
    (h : ∀ t ∈ ts, a*M/32 ≤ t.root ∧ 0 ≤ t.invSq ∧
      weightSum t.weights = t.root ∧ (∀ w ∈ t.weights, a ≤ w.1 ∧ 0 ≤ w.2))
    (hcritical : mass ts = N) : a^2*M*energy ts ≤ 32*N := by
  have hg := mass_ge a (a*M/32) ha ts h
  rw [hcritical] at hg
  grind

-- Gershgorin lower bound in the equal-factor Laguerre block; square-root
-- inputs are represented by positive numbers with their exact square identities.
theorem laguerre_row_gate (M N i u v s : R)
    (hM : 32 ≤ M) (_hN : 0 ≤ N) (hMN : 2*N ≤ M)
    (_hi : 0 ≤ i) (hiN : i+1 ≤ N)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : 0 ≤ s)
    (hu2 : u^2=i+1) (hv2 : v^2=i+M-N+1) (hs2 : s^2=M) :
    M/32 ≤ 2*i+M-N+1-2*u*v := by
  have hupos : u ≤ s := by
    by_cases hh : s < u
    · have hm := OrderedRing.mul_pos (show 0 < u-s by grind) (show 0 < u+s by grind)
      grind
    · grind
  have hvpos : v ≤ s := by
    by_cases hh : s < v
    · have hm := OrderedRing.mul_pos (show 0 < v-s by grind) (show 0 < v+s by grind)
      grind
    · grind
  have hsum : u+v ≤ 2*s := by grind
  have hgap : 0 ≤ v-u := by
    by_cases hh : v < u
    · have hm := OrderedRing.mul_pos (show 0 < u-v by grind) (show 0 < u+v by grind)
      grind
    · grind
  have hspos : 0 < s := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hsum hgap
  have hgap2 : s/4 ≤ v-u := by
    by_cases hh : v-u < s/4
    · have hm := OrderedRing.mul_pos (show 0 < s/4-(v-u) by grind) hspos
      grind
    · grind
  have hm := OrderedRing.mul_nonneg (show 0 ≤ v-u-s/4 by grind) (show 0 ≤ v-u+s/4 by grind)
  grind

#print axioms euler_step
#print axioms block_euler
#print axioms weightedSum_ge
#print axioms mass_ge
#print axioms curvature_gate
#print axioms laguerre_row_gate
end AppellBlocks77
