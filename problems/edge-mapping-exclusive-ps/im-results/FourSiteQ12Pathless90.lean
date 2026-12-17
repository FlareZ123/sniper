import Std

namespace FourSiteQ12Pathless90

/-- Equality in the new pathless charge for n=9+I and m=2. -/
theorem tight_pathless (B I S Du H Zs Zt : Nat)
    (du : Du<=3) (parity : 7<=S+Du)
    (zero : Zs+Zt<=2*B+I+1)
    (site : 5+Du<=H+Zt)
    (sat : 9+I+2*S+H+2*B<=24+Zs) :
    S=4 ∧ Du=3 ∧ Zs+Zt=2*B+I+1 := by omega

/-- All four memberships of a universal unit row are zero. Each of
    its three mutual sources must hit its sole good leaf, leaving one
    slot each to cover the three mutual-pair conflicts. If v hits y,
    y must hit the third mutual source w, not v. -/
theorem universal_bad_cycle (vy yv yw wy vw wv : Bool)
    (edge1 : vy=true ∨ yv=true) (edge2 : yw=true ∨ wy=true)
    (edge3 : vw=true ∨ wv=true)
    (capy : ¬ (yv=true ∧ yw=true))
    (capv : ¬ (vy=true ∧ vw=true))
    (capw : ¬ (wy=true ∧ wv=true))
    (forced : vy=true) : yv=false ∧ yw=true := by
  cases vy <;> cases yv <;> cases yw <;> cases wy <;> cases vw <;> cases wv <;> simp_all

/-- Once the tight pathless configurations are excluded, only the
    slack-one universal-unit configuration remains. -/
theorem pathless_frontier (B I n : Nat)
    (bmin : 3<=B) (bmax : B<=4) (icap : I<=1)
    (nmin : 9<=n) (charge : n<=9+I)
    (triangle : B=3 -> False)
    (cycle : B=4 -> I=0 -> False)
    (univ_tight : B=4 -> I=1 -> n=10 -> False) :
    B=4 ∧ I=1 ∧ n=9 := by
  by_cases b3 : B=3
  · exact False.elim (triangle b3)
  have b4 : B=4 := by omega
  by_cases i0 : I=0
  · exact False.elim (cycle b4 i0)
  have i1 : I=1 := by omega
  by_cases n10 : n=10
  · exact False.elim (univ_tight b4 i1 n10)
  omega

end FourSiteQ12Pathless90
#print axioms FourSiteQ12Pathless90.tight_pathless
#print axioms FourSiteQ12Pathless90.universal_bad_cycle
#print axioms FourSiteQ12Pathless90.pathless_frontier
