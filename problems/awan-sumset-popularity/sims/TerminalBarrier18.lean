import Std.Tactic
set_option linter.unusedVariables false
set_option maxHeartbeats 500000
namespace TerminalBarrier18

-- Scaled logarithmic parameters. The bad high-V pair inequality intentionally
-- ignores any near factors in its arrangement and depth-cap constraints.
theorem sparseBadPair (e a b A B d D n N m M c l t : Int)
    (he : 0<=e) (ha : a<=b) (hA : A<=B) (hB : B<=b)
    (hl1 : l<=a) (hl2 : l<=A) (hl : 0<=l)
    (hd : d<=b) (hD : D<=B)
    (hdepth1 : d<=a ∨ d+a<=b) (hdepth2 : D<=A ∨ D+A<=B)
    (hn1 : n<=a+b-l) (hn2 : n+d<=2*b)
    (hN1 : N<=A+B-l) (hN2 : N+D<=2*B)
    (hm1 : m<=6*d) (hm2 : m<=2*a+2*b) (hm3 : m+d<=4*b)
    (hM1 : M<=6*D) (hM2 : M<=2*A+2*B) (hM3 : M+D<=4*B)
    (hc1 : c<=m+M) (hc2 : (D<=d ∧ c<=6*d) ∨ (d<=D ∧ c<=6*D))
    (ht1 : t<=n+N+c)
    (ht2 : t<=4*a+2*b-l+N+M) (ht3 : t<=4*A+2*B-l+n+m)
    (hg : 2*b+l<=2*e) :
    t-2*a-A-B+3*l-2*b<=4*e := by
  rcases hdepth1 with h1|h1 <;> rcases hdepth2 with h2|h2 <;>
    rcases hc2 with h|h <;> rcases h with ⟨h3,h4⟩
  · clear ha hA hB hl1 hl2 hD hN2 hm1 hm2 hm3 hM1 hM2 hM3 hc1 ht2 ht3 h2 h3
    omega
  · clear ha hA hl2 hd hn2 hN1 hm1 hm2 hm3 hM1 hM2 hc1 ht3 h1 h3
    omega
  · clear ha hA hl1 hd hD hn1 hN2 hm1 hm2 hM2 hM3 ht2 h3
    omega
  · clear ha hA hl1 hl2 hd hD hN2 hm3 hM1 hM2 hM3 hc1 ht2 h3
    omega
  · clear ha hA hl2 hd hD hn2 hN1 hm1 hm2 hm3 hc1 ht3 h2 h3
    omega
  · clear ha hA hl2 hd hD hn2 hN1 hm2 hm3 hM1 hM2 ht3 h3
    omega
  · clear ha hA hl1 hl2 hd hD hn2 hm1 hm2 hm3 hM3 hc1 ht3 h3
    omega
  · clear ha hA hl1 hl2 hd hD hN2 hm3 hM1 hM2 hM3 hc1 ht2 h1 h3
    omega

-- Refined near-near pair estimate, retaining both volume factors in the
-- per-leaf arrangement and the joint arrangement.
theorem nearPair (a b A B d D n N m M c l : Int)
    (ha : a<=b) (hA : A<=B) (hB : B<=b)
    (hl1 : l<=a) (hl2 : l<=A) (hl : 0<=l)
    (hd : d<=b) (hD : D<=B)
    (hn1 : n<=a+b-l) (hn2 : n+d<=2*b)
    (hN1 : N<=A+B-l) (hN2 : N+D<=2*B)
    (hm1 : m<=6*d+a-b) (hm2 : m<=2*a+2*b)
    (hM1 : M<=6*D+A-B) (hM2 : M<=2*A+2*B)
    (hc1 : c<=m+M)
    (hc2 : (D<=d ∧ c<=6*d+a-b+A-B) ∨ (d<=D ∧ c<=6*D+a-b+A-B)) :
    6*(n+N-2*a-A-B+c+l)<=33*b+l := by
  rcases hc2 with h|h <;> rcases h with ⟨h1,h2⟩ <;> omega

theorem singleLeaf (a b d n m l : Int)
    (ha : a<=b) (hl : 0<=l) (hla : l<=a) (hd : d<=b)
    (hn1 : n<=a+b-l) (hn2 : n+d<=2*b)
    (hm1 : m<=6*d) (hm2 : m<=2*a+2*b) :
    4*(n+m-2*a)<=14*b-l := by omega

-- Low V, y=3/4-log_h(V), z=max(0,6y+2l-e), w=1-z.
theorem goodLow (e y l g z : Int) (hy : 0<=y) (hl : 0<=l)
    (hg : 0<=g) (hlg : l<=g) (hk : 3*g+2*l<=4*e)
    (hz : 0<=z) (hw : 6*y+2*l-e<=z)
    (h : g<=e+2*y-4*z ∨ 3*g<=3*e+2*y-l-9*z) :
    -14*y+31*g+l<=39*e := by
  rcases h with h|h <;> omega

theorem goodAxis (e x l g : Int) (hx : 0<=x) (hl : 0<=l)
    (hg : 0<=g) (hlmax : l<=2*e) (hk : 3*g+2*l<=4*e)
    (h : g<=e-2*x ∨ 3*g<=3*e-2*x-l) :
    2*(7*x+4*g+8*l)<=39*e := by
  rcases h with h|h <;> omega

theorem goodMixed (e x l g : Int) (hx : 0<=x) (hl : 0<=l)
    (hg : 0<=g) (hlg : l<=g) (hk : 3*g+2*l<=4*e)
    (h : g<=e-2*x ∨ 3*g<=3*e-2*x-l) :
    14*x+27*g+18*l<=39*e := by
  rcases h with h|h <;> omega

-- At e=1/10 the far-terminal contradiction retains a g^(-1/2) factor.
theorem farWithSlack (e x l g : Int) (hg : 0<=g) (hl : l<=2*e)
    (hk : 3*g+2*l<=4*e)
    (h : g<=e-2*x ∨ 3*g<=3*e-2*x-l) :
    2*x+3*g+2*l<=5*e := by
  rcases h with h|h <;> omega

theorem badHighMixedNear (e l b : Int) (hl : 0<=l)
    (hlb : l<=b) (hg : 2*b+l<=2*e) :
    6*l+10*b<=12*e := by omega

theorem badHighMixedSmallAxis (e l g j b : Int) (hl : 0<=l)
    (hlb : l<=b) (hg : 2*g+l<=2*e) (hj : j<=b) (hb : b<=g) :
    4*l+4*j+3*b<=8*e := by omega

theorem badHighSingle (e l b : Int) (hl : 0<=l)
    (hlb : l<=b) (hg : 2*b+l<=2*e) :
    4*l+3*b<=8*e := by omega

theorem badAxisFarIrred (e l g j : Int) (hl : l<=2*e)
    (hg : 2*g+l<=2*e) (hj : j<=g+2*l) :
    3*l+3*j<=18*e := by omega

theorem badAxisNearIrred (e l g j : Int) (hl : l<=2*e)
    (hg : 2*g+l<=2*e) (hj : 2*j<=g+2*l) :
    3*l+5*j<=16*e := by omega

#print axioms sparseBadPair
#print axioms nearPair
#print axioms singleLeaf
#print axioms goodLow
#print axioms goodAxis
#print axioms goodMixed
#print axioms farWithSlack
#print axioms badHighMixedNear
#print axioms badHighMixedSmallAxis
#print axioms badHighSingle
#print axioms badAxisFarIrred
#print axioms badAxisNearIrred
end TerminalBarrier18
