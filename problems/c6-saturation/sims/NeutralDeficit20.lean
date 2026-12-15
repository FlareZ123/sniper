import Std
set_option autoImplicit false
namespace NeutralDeficit20

theorem neutral_budget (d B U Q K eps nF nL : Int)
    (hd : d=B+U+Q+K-eps-nF-nL) (hneg : d<0) :
    B+K+(U+Q-nF) ≤ eps+nL-1 := by omega

theorem resource_rank_bound (U Q n w v : Int)
    (hu : U≥n+2*w-1) (hq : Q≥n+w-v+1) :
    U+Q-n≥n+3*w-v := by omega

theorem pair_contact_bound (U Q n w v : Int)
    (hu : U≥n+2*w-1) (hq : Q≥n+w-v+1)
    (hv1 : v≤2*w+n) (hv2 : v≤4*w) :
    U+Q-n≥w ∧ U+Q-n≥n-w ∧ 2*(U+Q-n)≥n := by omega

theorem two_links_impossible (U Q B K eps n w v : Int)
    (hu : U≥n+2*w-1) (hq : Q≥n+w-v+1)
    (hv : v≤2*w+n) (hw : w≥4)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2)
    (hb : B+K+U+Q-n≤eps+1) : False := by omega

theorem multiple_singletons_caps (U Q B K eps n l w v : Int)
    (hu : U≥n+2*w-1) (hq : Q≥n+w-v+1)
    (hv1 : v≤2*w+n) (hv2 : v≤4*w)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2) (hl : l≤1)
    (hb : B+K+U+Q-n≤eps+l-1) : w≤2 ∧ n≤4 := by omega

theorem four_singletons (U Q B K eps l w v : Int)
    (hu : U≥4+2*w-1) (hq : Q≥4+w-v+1)
    (hv : v≤4*w ∧ v≤8) (hw : 1≤w ∧ w≤2)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2) (hl : l≤1)
    (hb : B+K+U+Q-4≤eps+l-1) : w=2 ∧ v=8 := by omega

theorem three_singletons (U Q B K eps l w v : Int)
    (hu : U≥3+2*w-1) (hq : Q≥3+w-v+1)
    (hv : v≤4*w ∧ v≤6) (hw : 1≤w ∧ w≤2)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2) (hl : l≤1)
    (hb : B+K+U+Q-3≤eps+l-1) :
    w=1 ∧ v=4 ∧ eps=2 ∧ l=1 ∧ B=0 ∧ K=0 ∧ U=4 ∧ Q=1 := by omega

theorem two_singletons_shape (U Q B K eps l w v : Int)
    (hu : U≥2+2*w-1) (hq : Q≥2+w-v+1)
    (hv : v≤4) (hw : w≥1)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2) (hl : l≤1)
    (hb : B+K+U+Q-2≤eps+l-1) :
    w=1 ∧ 3≤v := by omega

theorem two_singletons_exact (U Q B K eps l v : Int)
    (hu : U≥3) (hq : Q≥4-v) (hv : v=4 ∧ l=0 ∨ v=3 ∧ l≤1)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2)
    (hb : B+K+U+Q-2≤eps+l-1) :
    eps=2 ∧ B=0 ∧ K=0 ∧ U=3 ∧ Q=4-v ∧ l=4-v := by omega

theorem two_types_exact (U Q B K eps : Int)
    (hu : U≥2) (hq : Q≥1)
    (hn : 0≤B ∧ 0≤K) (he : eps≤2)
    (hb : B+U+Q+K≤eps+1) :
    U=2 ∧ Q=1 ∧ B=0 ∧ K=0 ∧ eps=2 := by omega

theorem bounded_mixed_budget (B U Q K eps nF nL : Int)
    (hn : 0≤B ∧ 0≤U ∧ 0≤Q ∧ 0≤K)
    (he : eps≤2) (hf : nF≤1) (hl : nL≤1)
    (hb : B+U+Q+K≤eps+nF+nL-1) :
    B+U+Q+K≤3 := by omega

end NeutralDeficit20

#print axioms NeutralDeficit20.neutral_budget
#print axioms NeutralDeficit20.resource_rank_bound
#print axioms NeutralDeficit20.pair_contact_bound
#print axioms NeutralDeficit20.two_links_impossible
#print axioms NeutralDeficit20.multiple_singletons_caps
#print axioms NeutralDeficit20.four_singletons
#print axioms NeutralDeficit20.three_singletons
#print axioms NeutralDeficit20.two_singletons_shape
#print axioms NeutralDeficit20.two_singletons_exact
#print axioms NeutralDeficit20.two_types_exact
#print axioms NeutralDeficit20.bounded_mixed_budget
