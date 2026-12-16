import Std

/- Algebraic core of a polynomial quantitative BHC degree bound.
   Real-analytic and semialgebraic steps, effective strict Putinar,
   multivariate Taylor estimates, and matrix spectra are in the manuscript. -/
namespace QuantBHC10
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A second-order Taylor jet along any real direction.
structure J2 (R : Type) where
  c0 : R
  c1 : R
  c2 : R

def jm (p q : J2 R) : J2 R :=
  ⟨p.c0*q.c0,p.c1*q.c0+p.c0*q.c1,
   p.c2*q.c0+p.c1*q.c1+p.c0*q.c2⟩
def one : J2 R := ⟨1,0,0⟩
def jp (p : J2 R) : Nat → J2 R
  | 0 => one
  | k+1 => jm p (jp p k)
def sub (p q : J2 R) : J2 R := ⟨p.c0-q.c0,p.c1-q.c1,p.c2-q.c2⟩
def sm (a : R) (p : J2 R) : J2 R := ⟨a*p.c0,a*p.c1,a*p.c2⟩

-- All powers of 1-(g/B)^2 at an active constraint have value 1,
-- first derivative 0. No high-degree damping perturbs the Hessian penalty.
theorem even_base (g : J2 R) (c : R) (hg : g.c0=0) :
  let b := sub one (sm c (jm g g))
  b.c0=1 ∧ b.c1=0 := by
  simp [sub,one,sm,jm,hg]
  grind

theorem power_value_first (p : J2 R) (h0 : p.c0=1) (h1 : p.c1=0) (k : Nat) :
    (jp p k).c0=1 ∧ (jp p k).c1=0 := by
  induction k with
  | zero => simp [jp,one]
  | succ k ih =>
    rcases ih with ⟨h0',h1'⟩
    simp [jp,jm,h0,h1,h0',h1']
    grind

def multiplier (g s : J2 R) (a c : R) (m : Nat) : J2 R :=
  let q := jm (jm s (sub one (sm a g))) (jp (sub one (sm c (jm g g))) m)
  jm g (jm q q)

theorem active_with_jet (g s k : J2 R) (a : R)
    (hg : g.c0=0) (hs : s.c1=0) (hk0 : k.c0=1) (hk1 : k.c1=0) :
  let q := jm (jm s (sub one (sm a g))) k
  let p := jm g (jm q q)
  p.c0=0 ∧ p.c1=s.c0*s.c0*g.c1 ∧
  p.c2=s.c0*s.c0*(g.c2-2*a*g.c1*g.c1) := by
  simp [jm,sub,one,sm,hg,hs,hk0,hk1]
  grind

theorem active_even_damping (g s : J2 R) (a c : R) (m : Nat)
    (hg : g.c0=0) (hs : s.c1=0) :
  let p := multiplier g s a c m
  p.c0=0 ∧ p.c1=s.c0*s.c0*g.c1 ∧
  p.c2=s.c0*s.c0*(g.c2-2*a*g.c1*g.c1) := by
  rcases even_base g c hg with ⟨h0,h1⟩
  rcases power_value_first (sub one (sm c (jm g g))) h0 h1 m with ⟨hp0,hp1⟩
  unfold multiplier
  exact active_with_jet g s (jp (sub one (sm c (jm g g))) m) a hg hs hp0 hp1

theorem inactive_even_damping (g s : J2 R) (a c : R) (m : Nat)
    (h0 : s.c0=0) (h1 : s.c1=0) :
  let p := multiplier g s a c m
  p.c0=0 ∧ p.c1=0 ∧ p.c2=0 := by
  simp [multiplier,jm,h0,h1]
  grind

-- Exact polynomial geometric damping inequality (arbitrary natural power).
-- count is the canonical natural embedding expressed recursively in R.
def count : Nat → R
  | 0 => 0
  | k+1 => count k + 1

def pow (x : R) : Nat → R
  | 0 => 1
  | k+1 => x * pow x k

theorem count_nonneg (k : Nat) : 0 ≤ (count (R := R) k) := by
  induction k with
  | zero => simp [count]
  | succ k ih => simp only [count]; grind

theorem pow_range (x : R) (h0 : 0 ≤ x) (h1 : x ≤ 1) (k : Nat) :
    0 ≤ pow x k ∧ pow x k ≤ 1 := by
  induction k with
  | zero => simp [pow]; grind
  | succ k ih =>
    rcases ih with ⟨hn,hu⟩
    have hp := OrderedRing.mul_nonneg h0 hn
    have hb := OrderedRing.mul_nonneg (show 0 ≤ 1-x by grind) hn
    simp only [pow]
    grind

-- (k+1)u(1-u)^k <= 1 on [0,1], proved without any analytic exponential.
theorem geometric_damping (u : R) (hu0 : 0 ≤ u) (hu1 : u ≤ 1) (k : Nat) :
    (count (R := R) k + 1)*u*pow (1-u) k ≤ 1 := by
  have hbase0 : 0 ≤ 1-u := by grind
  have hbase1 : 1-u ≤ 1 := by grind
  induction k with
  | zero => simp [count,pow]; grind
  | succ k ih =>
    -- Induct the sharper inequality against the geometric telescoping sum below.
    have h := pow_range (1-u) hbase0 hbase1 k
    -- Need the full telescope, not just the preceding weak inequality.
    have hstrong : ∀ j : Nat, (count (R := R) j + 1)*u*pow (1-u) j ≤ 1 - pow (1-u) (j+1) := by
      intro j
      induction j with
      | zero => simp [count,pow]; grind
      | succ j hj =>
        obtain ⟨hjn,hju⟩ := pow_range (1-u) hbase0 hbase1 j
        have hn := count_nonneg (R := R) j
        have hmul := OrderedRing.mul_nonneg (show 0 ≤ u*u by exact OrderedRing.mul_nonneg hu0 hu0) (show 0 ≤ (count (R := R) j+1)*pow (1-u) j by exact OrderedRing.mul_nonneg (by grind) hjn)
        simp only [count,pow] at hj ⊢
        grind
    have hh := hstrong (k+1)
    have hlast := (pow_range (1-u) hbase0 hbase1 (k+2)).1
    grind

-- Two-block normal penalty, a scalar completion of the square.
theorem normal_penalty (beta L t n : R) (hb : 0 < beta) :
    (beta/2)*t*t - 2*L*t*n + (2*L*L/beta)*n*n ≥ 0 := by
  have hsq0 : 0 ≤ (beta*t-2*L*n)^2 := OrderedRing.sq_nonneg
  have hsq : 0 ≤ (beta*t-2*L*n)*(beta*t-2*L*n) := by grind
  have heq : (2*beta)*((beta/2)*t*t-2*L*t*n+(2*L*L/beta)*n*n)=(beta*t-2*L*n)*(beta*t-2*L*n) := by grind
  have hnon : 0 ≤ (2*beta)*((beta/2)*t*t-2*L*t*n+(2*L*L/beta)*n*n) := by rw [heq]; exact hsq
  by_cases hn : (beta/2)*t*t-2*L*t*n+(2*L*L/beta)*n*n ≥ 0
  · exact hn
  · have hb2 : 0 < 2*beta := by grind
    have hn' : 0 < -((beta/2)*t*t-2*L*t*n+(2*L*L/beta)*n*n) := by grind
    have hp := OrderedRing.mul_pos hb2 hn'
    grind

-- Exact diagonal-dominance rank-one decomposition.
theorem matrix_pair (e tau x y : R) :
  ((tau+e)/2)*(x+y)*(x+y)+((tau-e)/2)*(x-y)*(x-y) =
  tau*x*x+2*e*x*y+tau*y*y := by grind

-- Bounding the squared scalar approximation: |u-v|<=delta and
-- 0<=u,v<=L imply |u^2-v^2|<=2L delta.
theorem square_error (u v L delta : R)
    (hu0 : 0 ≤ u) (huL : u ≤ L) (hv0 : 0 ≤ v) (hvL : v ≤ L)
    (hd : 0 ≤ delta) (h1 : u-v ≤ delta) (h2 : v-u ≤ delta) :
    u*u-v*v ≤ 2*L*delta ∧ v*v-u*u ≤ 2*L*delta := by
  have hsum : 0 ≤ u+v := by grind
  have ha := OrderedRing.mul_nonneg (show 0 ≤ delta-(u-v) by grind) hsum
  have hb := OrderedRing.mul_nonneg (show 0 ≤ delta-(v-u) by grind) hsum
  have hc := OrderedRing.mul_nonneg (show 0 ≤ 2*L-u-v by grind) hd
  grind

#print axioms even_base
#print axioms power_value_first
#print axioms active_with_jet
#print axioms active_even_damping
#print axioms inactive_even_damping
#print axioms count_nonneg
#print axioms pow_range
#print axioms geometric_damping
#print axioms normal_penalty
#print axioms matrix_pair
#print axioms square_error
end QuantBHC10
