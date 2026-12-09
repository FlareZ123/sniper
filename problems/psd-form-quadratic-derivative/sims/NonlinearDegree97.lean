import Std

/-! Rational core for nonlinear-degree reweighting of pair-support moments.
The real measure construction and graph application are proved in the manuscript. -/
namespace NonlinearDegree97
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Use m(1+s)=Ds, Dt=1+s, Dw=s(1+s), all positive.
theorem scales (s D : Rat) (hD : D ≠ 0) (hs : 1+s ≠ 0) :
  let m := D*s/(1+s)
  let t := (1+s)/D
  let w := s*(1+s)/D
  m*t=s ∧ m*t^2=w := by
  dsimp
  grind

theorem reweighted_residual (s D k A : Rat) (hD : D ≠ 0) (hs : 1+s ≠ 0) :
  4*A-(4*D*k-4*D*s/(1+s))*((1+s)/D)=4*(A-k+(1-k)*s) := by grind

-- Exact pure-cost identity under p-q=A-B, for an edge from i to j.
theorem pure_budget (w A B p q : Rat) (h : p-q=A-B) :
  (8*w*A+4*w*p)*q-4*w*p^2 = 4*w*((A+B)*q-(A-B)^2) := by grind

-- Tangent gap for f(s)=s/(1+s) at u: concavity without calculus.
theorem tangent_gap_cleared (s u : Rat) :
  (u*(1+u)+(s-u))*(1+s)-s*(1+u)^2=(s-u)^2 := by grind

theorem tangent_gap (s u : Rat) (hs : 0 ≤ s) (hu : 0 ≤ u) :
  s/(1+s) ≤ u/(1+u)+(s-u)/(1+u)^2 := by
  have h1 : 0 < 1+s := by grind
  have h2 : 0 < 1+u := by grind
  have h3 : 0 ≤ (s-u)^2 := by
    by_cases h : 0 ≤ s-u
    · exact Rat.pow_nonneg h
    · have h' : 0 ≤ u-s := by grind
      have hh := Rat.pow_nonneg (n:=2) h'
      grind
  have h4 := tangent_gap_cleared s u
  let den := (1+s)*(1+u)^2
  have hden : 0 < den := by
    dsimp [den]
    exact Rat.mul_pos h1 (Rat.pow_pos h2)
  apply Rat.le_of_mul_le_mul_right (c := den) _ hden
  have hL : (s/(1+s))*den=s*(1+u)^2 := by dsimp [den]; grind
  have hR : (u/(1+u)+(s-u)/(1+u)^2)*den=(u*(1+u)+(s-u))*(1+s) := by dsimp [den]; grind
  rw [hL, hR]
  grind

-- Uniform balance estimate for an edge with endpoint deviations at most d.
theorem lower_residual (s A k d : Rat) (hs : 0 ≤ s) (hk : k≤1)
    (hA : 1-d≤A) : 1-d-k≤A-k+(1-k)*s := by
  have h := Rat.mul_nonneg (show 0≤1-k by grind) hs
  grind

theorem edge_bound (A B p d k : Rat) (hd : 0≤d) (h1 : 0≤1-d)
    (h2 : 0≤1-d-k) (hA : 1-d≤A) (hB : 1-d≤B)
    (hA' : A≤1+d) (hB' : B≤1+d) (hp : 1-d-k≤p)
    (hgap : 2*(1-d)*(1-d-k)≥4*d^2) :
    (A-B)^2≤(A+B)*p := by
  have hleft := Rat.mul_nonneg (show 0≤2*d-(A-B) by grind) (show 0≤2*d+(A-B) by grind)
  have hright := Rat.mul_nonneg (show 0≤A+B-2*(1-d) by grind) (show 0≤p by grind)
  have hright2 := Rat.mul_nonneg (show 0≤2*(1-d) by grind) (show 0≤p-(1-d-k) by grind)
  grind

theorem balance_gap (k d : Rat) :
  (1-d)*(1-d-k)-2*d^2 = 1-k-(2-k)*d-d^2 := by grind

def rowOK (n d : Rat) : Bool :=
  let k := 2*n/(3*(n-1))
  decide (0<k ∧ k≤1 ∧ 0≤d ∧ 0<1-d-k ∧ 2*(1-d)*(1-d-k)≥4*d^2)

theorem cycle_rows : rowOK 4 (1/12)=true ∧ rowOK 5 (1/8)=true ∧
  rowOK 6 (1/7)=true ∧ rowOK 7 (4/25)=true ∧
  rowOK 8 (1/6)=true ∧ rowOK 9 (7/40)=true := by decide +kernel

theorem cycle_cost (n : Rat) (hn : n≠1) (hn0 : n≠0) :
  n/3/(4*(2*n/(3*(n-1))))=(n-1)/8 := by grind

theorem edge_budget (E d l : Nat) (hl : 1≤l) (hle : l≤E) (h : 2*E+d≤18) :
  (2*l-2)+2*(E-l)+d≤16 := by omega

#print axioms scales
#print axioms reweighted_residual
#print axioms pure_budget
#print axioms tangent_gap_cleared
#print axioms tangent_gap
#print axioms lower_residual
#print axioms edge_bound
#print axioms balance_gap
#print axioms cycle_rows
#print axioms cycle_cost
#print axioms edge_budget
end NonlinearDegree97
