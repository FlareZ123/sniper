import Std

namespace VisibilityDomain41

-- A finite atomic version of the exact relaxed projected-mass LP.
-- w is projected mass, r is graph-area / projected-area cost,
-- p is the conditional visible probability (0 <= p <= 1).
structure Atom where
  w : Rat
  r : Rat
  p : Rat
  deriving Repr

def valid (a : Atom) : Prop := 0 ≤ a.w ∧ 0 ≤ a.p ∧ a.p ≤ 1

def low (c r : Rat) : Rat := if r ≤ c then 1 else 0

def high (c r : Rat) : Rat := if c ≤ r then 1 else 0

def mass : List Atom → Rat
  | [] => 0
  | a::xs => a.w*a.p+mass xs

def cost : List Atom → Rat
  | [] => 0
  | a::xs => a.w*a.r*a.p+cost xs

def lowMass (c : Rat) : List Atom → Rat
  | [] => 0
  | a::xs => a.w*low c a.r+lowMass c xs

def lowCost (c : Rat) : List Atom → Rat
  | [] => 0
  | a::xs => a.w*a.r*low c a.r+lowCost c xs

def highMass (c : Rat) : List Atom → Rat
  | [] => 0
  | a::xs => a.w*high c a.r+highMass c xs

def highCost (c : Rat) : List Atom → Rat
  | [] => 0
  | a::xs => a.w*a.r*high c a.r+highCost c xs

-- Sign certificate at each point; no discretization or precision assumption.
theorem lower_atom (c : Rat) (a : Atom) (h : valid a) :
    c*(a.w*a.p-a.w*low c a.r) ≤ a.w*a.r*a.p-a.w*a.r*low c a.r := by
  rcases h with ⟨hw,hp,hp1⟩
  by_cases hr : a.r≤c
  · simp [low,hr]
    have hp' := Rat.mul_nonneg (show 0≤c-a.r by grind) (show 0≤1-a.p by grind)
    have hprod := Rat.mul_nonneg hw (show 0≤(c-a.r)*(1-a.p) by grind)
    grind
  · simp [low,hr]
    have hp' := Rat.mul_nonneg (show 0≤a.r-c by grind) hp
    have hprod := Rat.mul_nonneg hw (show 0≤(a.r-c)*a.p by grind)
    grind

theorem upper_atom (c : Rat) (a : Atom) (h : valid a) :
    a.w*a.r*a.p-a.w*a.r*high c a.r ≤ c*(a.w*a.p-a.w*high c a.r) := by
  rcases h with ⟨hw,hp,hp1⟩
  by_cases hr : c≤a.r
  · simp [high,hr]
    have hp' := Rat.mul_nonneg (show 0≤a.r-c by grind) (show 0≤1-a.p by grind)
    have hprod := Rat.mul_nonneg hw (show 0≤(a.r-c)*(1-a.p) by grind)
    grind
  · simp [high,hr]
    have hp' := Rat.mul_nonneg (show 0≤c-a.r by grind) hp
    have hprod := Rat.mul_nonneg hw (show 0≤(c-a.r)*a.p by grind)
    grind

-- Full finite mass-preserving threshold theorem, for arbitrary support size.
theorem lower_sum (c : Rat) (xs : List Atom) (hv : ∀ a ∈ xs, valid a) :
    c*(mass xs-lowMass c xs) ≤ cost xs-lowCost c xs := by
  induction xs with
  | nil => simp [mass,lowMass,cost,lowCost]; grind
  | cons a xs ih =>
    have ha := lower_atom c a (hv a (by simp))
    have hx := ih (fun x hx => hv x (by simp [hx]))
    simp only [mass,lowMass,cost,lowCost]
    grind

theorem upper_sum (c : Rat) (xs : List Atom) (hv : ∀ a ∈ xs, valid a) :
    cost xs-highCost c xs ≤ c*(mass xs-highMass c xs) := by
  induction xs with
  | nil => simp [mass,highMass,cost,highCost]; grind
  | cons a xs ih =>
    have ha := upper_atom c a (hv a (by simp))
    have hx := ih (fun x hx => hv x (by simp [hx]))
    simp only [mass,highMass,cost,highCost]
    grind

theorem exact_relaxed_lower (c : Rat) (xs : List Atom) (hv : ∀ a ∈ xs, valid a)
    (hm : mass xs=lowMass c xs) : lowCost c xs≤cost xs := by
  have h := lower_sum c xs hv
  rw [hm] at h
  grind

theorem exact_relaxed_upper (c : Rat) (xs : List Atom) (hv : ∀ a ∈ xs, valid a)
    (hm : mass xs=highMass c xs) : cost xs≤highCost c xs := by
  have h := upper_sum c xs hv
  rw [hm] at h
  grind

-- The strict improvement under isotropy is not merely another LP bound:
-- p must be the same on two transverse-gradient strata sharing the
-- longitudinal slope. If the full-gradient threshold separates the
-- strata, the grouped conditional law incurs a positive penalty.
theorem grouped_threshold_gap (p w1 w2 r1 r2 c : Rat)
    (hp : 0≤p ∧ p≤1) (hw1 : 0<w1) (hw2 : 0<w2)
    (hr1 : r1<c) (hr2 : c<r2) :
    0 < w1*(c-r1)*(1-p)+w2*(r2-c)*p := by
  have h1 := Rat.mul_pos hw1 (show 0<c-r1 by grind)
  have h2 := Rat.mul_pos hw2 (show 0<r2-c by grind)
  by_cases hz : p=0
  · subst p; grind
  · have hpos := Rat.mul_pos h2 (show 0<p by grind)
    have hnon := Rat.mul_nonneg (show 0≤w1*(c-r1) by grind) (show 0≤1-p by grind)
    grind

-- A two-sided quantitative version: any common p costs at least the
-- smaller of the two positive weighted threshold margins.
theorem grouped_uniform_margin (p l r delta : Rat)
    (hp : 0≤p ∧ p≤1) (hl : delta≤l) (hr : delta≤r) :
    delta≤l*(1-p)+r*p := by
  have h1 := Rat.mul_nonneg (show 0≤l-delta by grind) (show 0≤1-p by grind)
  have h2 := Rat.mul_nonneg (show 0≤r-delta by grind) hp.1
  grind

-- Uniform reduction from area-weighted to base probability: if w>=w0
-- and p∈[0,1], then the signed numerator (w-M)*p has upper bound
-- w-w0 and lower bound -(M-w0). Integrate to get |Q-P|<= (M-w0)/M.
theorem weight_to_probability (w w0 M p : Rat) (hw : w0≤w)
    (hM : w0≤M) (hp : 0≤p ∧ p≤1) :
    -(M-w0)≤(w-M)*p ∧ (w-M)*p≤w-w0 := by
  have h1 := Rat.mul_nonneg (show 0≤w-w0 by grind) hp.1
  have h2 := Rat.mul_nonneg (show 0≤M-w0 by grind) (show 0≤1-p by grind)
  have h3 := Rat.mul_nonneg (show 0≤w-w0 by grind) (show 0≤1-p by grind)
  have h4 := Rat.mul_nonneg (show 0≤M-w0 by grind) hp.1
  grind

-- Gaussian transverse inverse-chi-square estimate gives M>=sigma*r,
-- M-w0<=sigma/(2*r), with r=sqrt(n-3)>0. Eliminate sigma to obtain
-- the O(1/n) error bound in exact multiplication form.
theorem high_dimensional_rate (M w0 sigma r k : Rat)
    (hr : 0<r) (hk : k=r*r) (hM : sigma*r≤M)
    (hgap : 2*r*(M-w0)≤sigma) : 2*k*(M-w0)≤M := by
  subst k
  have h1 := Rat.mul_nonneg (show 0≤r by grind) (show 0≤sigma-2*r*(M-w0) by grind)
  grind

-- Pairing symmetric heights on any contained line interval of length ell.
-- Both projected image lengths dominate the signed endpoint differences.
theorem paired_projected_length (Rplus Rminus delta a ell : Rat)
    (h1 : a*ell-delta≤Rplus) (h2 : a*ell+delta≤Rminus) :
    2*a*ell≤Rplus+Rminus := by grind

-- Domain averages: denominator bounded away from zero and numerator no
-- greater than denominator. Cross-multiplication stability is exactly the
-- inequality behind convergence of conditional area ratios.
theorem ratio_stability (A B a b eA eB : Rat)
    (hB : 1≤B) (hb : 1≤b) (ha : 0≤a ∧ a≤b)
    (hAerr : -eA≤A-a ∧ A-a≤eA) (hBerr : -eB≤B-b ∧ B-b≤eB) :
    -(eA+eB)*B*b≤A*b-a*B ∧ A*b-a*B≤(eA+eB)*B*b := by
  have heA : 0≤eA := by grind
  have heB : 0≤eB := by grind
  have h1 := Rat.mul_nonneg (show 0≤b by grind) (show 0≤eA-(A-a) by grind)
  have h2 := Rat.mul_nonneg ha.1 (show 0≤eB+(B-b) by grind)
  have h3 := Rat.mul_nonneg (show 0≤b by grind) (show 0≤eA+(A-a) by grind)
  have h4 := Rat.mul_nonneg ha.1 (show 0≤eB-(B-b) by grind)
  have h5 := Rat.mul_nonneg (show 0≤b-a by grind) heB
  have h6 := Rat.mul_nonneg (show 0≤B-1 by grind) (show 0≤(eA+eB)*b by
    exact Rat.mul_nonneg (by grind) (by grind))
  grind

end VisibilityDomain41

#print axioms VisibilityDomain41.lower_atom
#print axioms VisibilityDomain41.upper_atom
#print axioms VisibilityDomain41.lower_sum
#print axioms VisibilityDomain41.upper_sum
#print axioms VisibilityDomain41.exact_relaxed_lower
#print axioms VisibilityDomain41.exact_relaxed_upper
#print axioms VisibilityDomain41.grouped_threshold_gap
#print axioms VisibilityDomain41.grouped_uniform_margin
#print axioms VisibilityDomain41.weight_to_probability
#print axioms VisibilityDomain41.high_dimensional_rate
#print axioms VisibilityDomain41.paired_projected_length
#print axioms VisibilityDomain41.ratio_stability
