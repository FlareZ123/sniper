import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace FullSignMatched47
variable {K : Type} [Field K]

-- C's means are normalized to 1; m=1, n ≠ 0, l= +/- n.
-- Equations are literal A3 reduced cross equations, with J the cross entry.
theorem oppositeMatched (n al be k D J R : K)
    (hn : n^2 ≠ 1) (hk : k ≠ 0)
    (h0 : al+be=k)
    (h1 : al+n*(D-n*J) = -n*R)
    (h4 : be+J-n*D = n*R)
    (h5 : (1-n^2)*J=0) : False := by
  have j0 : J=0 := by grind
  grind

theorem matchedNormal (n al be k D J B I P R g z : K)
    (hn : n^2 ≠ 1) (hk : k ≠ 0)
    (h0 : al+be=k)
    (h1 : al+n*(D+n*J)=n*R)
    (h2 : al+B+n*I=P)
    (h3 : n*be+I+n*B=n*P)
    (h4 : be+J+n*D=n*R)
    (h5 : (1-n^2)*J=0)
    (h8 : n*g+z=al)
    (h9 : g+n*z=n*be) :
    J=0 ∧ al=be ∧ k=2*al ∧ I=0 ∧ B=P-al ∧
    n*D=n*R-al ∧ g=0 ∧ z=al := by
  have j0 : J=0 := by grind
  have ab : al=be := by grind
  have kk : k=2*al := by grind
  have i0 : I=0 := by grind
  have g0 : g=0 := by grind
  grind

-- All three B mean squares equal, and nonunit. No activity assumptions.
-- The compensating sign translation sets m=n, leaving l^2=m^2.
theorem allEqualSquares (m l al be k B J D I P R : K)
    (hm : m ≠ 0) (hn : m^2 ≠ 1) (hl : l^2=m^2) (hk : k ≠ 0)
    (h0 : al+be=k)
    (h1 : m*al+m*(D+l*J)=l*R)
    (h2 : al+B+l*I=m*P)
    (h3 : m*be+m*(I+l*B)=l*P)
    (h4 : be+J+l*D=m*R)
    (h5 : (1-m^2)*B+(1-m^2)*J=0) : False := by
  have bj : B+J=0 := by grind
  have hb : (1-l^2)*B = -al+l*be := by
    have hb' : m*((1-l^2)*B+al-l*be)=0 := by grind
    grind
  have hj : (1-l^2)*J = -be+l*al := by
    have hj' : m*((1-l^2)*J+be-l*al)=0 := by grind
    grind
  have h : (l-1)*k=0 := by grind
  grind

-- Scalar endpoint of the rank-two geometry, specialized from generic proof.
theorem matchedMetric (n rho e al x xp y r : K)
    (hn : n ≠ 0) (hr : rho ≠ 0) (he : e ≠ 0) (ha : al ≠ 0)
    (h2 : (2:K) ≠ 0)
    (hmean : 2*n^2*rho^2*al+2*al=4*al*n*rho)
    (htransport : y=n*e)
    (hq : x=xp)
    (hc1 : x+r*y= -e)
    (hc2 : y-r*x=0)
    (hmetric : xp= -e) : False := by
  have hh : (n*rho-1)^2=0 := by
    have h : (2*al)*(n*rho-1)^2=0 := by grind
    grind
  have hnrr : n*rho=1 := by grind
  have hy : y≠0 := by grind
  have rr : r=0 := by grind
  grind

#print axioms oppositeMatched
#print axioms matchedNormal
#print axioms allEqualSquares
#print axioms matchedMetric
end FullSignMatched47
