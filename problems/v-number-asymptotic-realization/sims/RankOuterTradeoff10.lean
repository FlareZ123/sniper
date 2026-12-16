import Std

namespace RankOuterTradeoff10

-- Total high-label degree deficits T, excess E, and selected cost Z.
-- The chosen missing face has weight 2*Z <= 2*T+E.
theorem weightedSelection (V W j T E Z R : Int)
    (hv : V <= W-j-T+Z) (hselect : 2*Z <= 2*T+E)
    (hexcess : 6*E <= R) : 12*V <= 12*(W-j)+R := by omega

theorem conditionalThreshold (c s n j : Int)
    (hn : n=c+s) (hj : c-s+1<=j) : 2*(c-j)<=n-j-1 := by omega

theorem cheapSetThreshold (c s n p : Int)
    (hn : n=c+s) (hp : c-s+2<=p) : 2*(c+1-p)<=n-p := by omega

-- u=3+w; X=3(n-1)+e-P. Eps-budget <=(e+w)/6.
theorem largeFewLow (c n e w P p G D : Int)
    (hS : 29*c+73<=21*n) (hw : 0<=w) (he : 5*w<=e)
    (hp : 0<=p) (hP : P<=2*p)
    (hG : 12*G<=12*(3*n+2+e-P+w-p)+e+w)
    (hD : 3*n-c-1+e-P<=D) : 22*G<=29*D := by omega

theorem largeManyLow (c s n e w P p G D : Int)
    (hc : 3<=c) (hn : n=c+s) (hw : 0<=w) (he : 5*w<=e)
    (hp : c<=p) (hps : p<=s-3) (hP : P<=2*p)
    (hG : 12*G<=12*(3*n+2+e-P+w-(c-1))+e+w)
    (hD : 3*n-c-1+e-P<=D) : 22*G<=29*D := by omega

-- If the v-bound is available in the low minimum-weight case, only
-- the increment above the old baseline changes; its slope is 1/12.
theorem lowWeightIncrement (G D D0 t u : Int)
    (hD : D0<=D) (hbase : 22*(t+u+1)<=7*D0)
    (hG : 12*G<=12*(D+t+u+1)+(D-D0)) : 22*G<=29*D := by omega

-- Cap slack when u>=3 and there are too few low vertices to condition.
theorem capFewLowFactor (s t : Int) :
  (2*s+t-1)*(58*(s+t)-45*s-51)-2*(29*(2*s+t-1)-44*s)*t =
  26*s*s+101*s*t-115*s-51*t+51 := by grind

theorem capFewLowNonnegative (s t : Int) (hs : 4<=s) (ht : 0<=t) :
  0<=26*s*s+101*s*t-115*s-51*t+51 := by
  have h0 : 0<=s-4 := by omega
  have h1 : 0<=(s-4)*(s-4) := Int.mul_nonneg h0 h0
  have h2 : 0<=(101*s-51)*t := Int.mul_nonneg (by omega) ht
  have h3 : 26*s*s+101*s*t-115*s-51*t+51 =
      26*((s-4)*(s-4))+93*(s-4)+7+(101*s-51)*t := by grind
  rw [h3]
  omega

theorem capFewLowThree (c : Int) (hc : 4<=c) :
    0<=58*c-45*3-51 := by omega

-- If u<=2 and p<c-s+2, write t=c-p>=s-1. Then cap controls
-- the two coefficient factors from the earlier all-weight proof.
theorem lowCapCoeffs (s t : Int) (hs : 4<=s) (ht : s-1<=t) :
    0<=58*t+7-45*s ∧ 0<=29*t-15*s := by omega

theorem lowCapThreeCoeffs (t : Int) (ht : 3<=t) :
    0<=58*t+7-45*3 ∧ 0<=29*t-15*3 := by omega

theorem lowCapThreeEdge (c : Int) (hc : 4<=c) :
    0<=(3+2)*(58*2+7-45*3)+(c-2-1)*(43*3+58*2+7) := by omega

theorem planeFewLow (X G D : Int) (hX : 15<=X)
    (hG : 5*G<=6*X+5) (hD : X-1<=D) : 14*G<=19*D := by omega

end RankOuterTradeoff10

#print axioms RankOuterTradeoff10.weightedSelection
#print axioms RankOuterTradeoff10.conditionalThreshold
#print axioms RankOuterTradeoff10.cheapSetThreshold
#print axioms RankOuterTradeoff10.largeFewLow
#print axioms RankOuterTradeoff10.largeManyLow
#print axioms RankOuterTradeoff10.lowWeightIncrement
#print axioms RankOuterTradeoff10.capFewLowFactor
#print axioms RankOuterTradeoff10.capFewLowNonnegative
#print axioms RankOuterTradeoff10.capFewLowThree
#print axioms RankOuterTradeoff10.lowCapCoeffs
#print axioms RankOuterTradeoff10.lowCapThreeCoeffs
#print axioms RankOuterTradeoff10.lowCapThreeEdge
#print axioms RankOuterTradeoff10.planeFewLow
