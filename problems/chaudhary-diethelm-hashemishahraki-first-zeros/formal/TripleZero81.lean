import Std.Tactic

/- Algebraic core of the signed-cut triple-root construction.
   Analytic integral, covariance, phase and continuity hypotheses remain
   in the accompanying manuscript, rather than being asserted in Lean. -/
namespace TripleZero81

theorem gammaMomentDifferences (a p K : Rat) :
    (p+a)*K-p*K=a*K ∧
    (p+a)*(p+a+1)*K-p*(p+1)*K=a*(2*p+a+1)*K := by
  constructor <;> grind

theorem curvatureIdentity (lam c0 c1 c2 : Rat)
    (hQ : c0-2*lam*c1+c2=0) :
    c0=2*lam*c1-c2 ∧
    lam*c0-c1=(2*lam^2-1)*c1-lam*c2 := by
  constructor <;> grind

theorem cutSigns (lam c0 c1 c2 : Rat)
    (hl : 0 < lam) (hl2 : lam < 1/2)
    (h1 : c1 < 0) (h2 : c2 ≤ 0) (hs : lam*c1 < c2)
    (hQ : c0-2*lam*c1+c2=0) :
    c0 < 0 ∧ 0 < lam*c0-c1 := by
  have hh : lam*c1 < 0 := by
    have hh := Rat.mul_lt_mul_of_pos_right h1 hl
    grind
  have hn : 0 < (1-2*lam^2) := by
    have hprod := Rat.mul_lt_mul_of_pos_right hl2 hl
    grind
  have hp := Rat.mul_pos hn (show 0 < -c1 by grind)
  have hc := Rat.mul_nonneg (Rat.le_of_lt hl) (show 0 ≤ -c2 by grind)
  have he := (curvatureIdentity lam c0 c1 c2 hQ).2
  have he2 : lam*c0-c1 = (1-2*lam^2)*(-c1)+lam*(-c2) := by grind
  constructor <;> grind

theorem amplitudeMatch (h hp w c s : Rat)
    (hw : 0 < w) (hhp : 0 < hp) (hs : 0 ≤ s)
    (hc : c = -h) (hcircle : c^2+s^2=1)
    (hm : w^2*h^2+hp^2=w^2) :
    hp=w*s := by
  have he : hp^2=(w*s)^2 := by grind
  have hnon := Rat.mul_nonneg (Rat.le_of_lt hw) hs
  have hp2 : 0 < hp+w*s := by grind
  have hn : (hp-w*s)*(hp+w*s)=0 := by grind
  rcases Rat.mul_eq_zero.mp hn with hz|hz
  · grind
  · grind

theorem amplitudeSplit (h hp w c s : Rat)
    (hw : 0 < w) (hhp : 0 < hp) (hs : 0 ≤ s)
    (hc : c = -h) (hcircle : c^2+s^2=1)
    (hm : w^2*h^2+hp^2<w^2) :
    hp-w*s<0 := by
  have hnon := Rat.mul_nonneg (Rat.le_of_lt hw) hs
  have hp2 : 0 < hp+w*s := by grind
  have he : w^2*h^2+(w*s)^2=w^2 := by grind
  have hf : (hp-w*s)*(hp+w*s)=hp^2-(w*s)^2 := by grind
  have hneg : (hp-w*s)*(hp+w*s)<0 := by grind
  by_cases h : hp-w*s<0
  · exact h
  · have h1 : 0 ≤ hp-w*s := by grind
    have := Rat.mul_nonneg h1 (Rat.le_of_lt hp2)
    grind

theorem tripleJet (g gp gpp gppp q qp w : Rat)
    (hg : g=0) (hgp : gp=0)
    (hq : q=0) (hqp : 0<qp)
    (hQ : q=gpp+w^2*g) (hQp : qp=gppp+w^2*gp) :
    gpp=0 ∧ 0<gppp := by
  constructor <;> grind

theorem splitJet (g gp gpp gppp q qp w : Rat)
    (hg : g=0) (hgp : gp<0)
    (hq : q=0) (hqp : 0<qp) (hw : 0<w)
    (hQ : q=gpp+w^2*g) (hQp : qp=gppp+w^2*gp) :
    gpp=0 ∧ 0<gppp := by
  have hn := Rat.mul_nonneg (Rat.pow_nonneg (n := 2) (Rat.le_of_lt hw))
    (show 0 ≤ -gp by grind)
  constructor <;> grind

theorem nodeTripleContradiction (s r w b : Rat)
    (hr : 0<r) (hb : w≤b) (hs : s<w*r) : s-r*b<0 := by
  have h := Rat.mul_le_mul_of_nonneg_right hb (Rat.le_of_lt hr)
  grind

#print axioms gammaMomentDifferences
#print axioms curvatureIdentity
#print axioms cutSigns
#print axioms amplitudeMatch
#print axioms amplitudeSplit
#print axioms tripleJet
#print axioms splitJet
#print axioms nodeTripleContradiction

end TripleZero81
