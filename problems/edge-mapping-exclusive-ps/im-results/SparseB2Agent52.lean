import Std

namespace SparseB2Agent52

/-- If two sites both have one mutual hole, and the total number of
asymmetric incoming holes is at most one, one of the two sites has
(a,b)=(0,1). The strict A35 profile then forces four tags there; every
other unit site has at least two tags. -/
theorem pair_bound
    (ai aj bi bj ui uj uk ul : Nat)
    (hA : ai+aj <= 1) (hBi : bi=1) (hBj : bj=1)
    (hi : 2<=ui) (hj : 2<=uj) (hk : 2<=uk) (hl : 2<=ul)
    (si : ai=0 -> bi=1 -> 4<=ui)
    (sj : aj=0 -> bj=1 -> 4<=uj) :
    10<=ui+uj+uk+ul := by
  have hz : ai=0 \/ aj=0 := by omega
  rcases hz with hzi | hzj
  · have hi4 := si hzi hBi
    omega
  · have hj4 := sj hzj hBj
    omega

/-- Two mutual edges on four sites have degree sequence either
(1,1,1,1) or a permutation of (2,1,1,0), hence at least two sites
have mutual degree one. -/
theorem sparse_two_mutual_pairs_force_ten_site_tags
    (a0 a1 a2 a3 b0 b1 b2 b3 u0 u1 u2 u3 : Nat)
    (hA : a0+a1+a2+a3 <= 1)
    (hTwoB1 : (b0=1 /\ b1=1) \/ (b0=1 /\ b2=1) \/ (b0=1 /\ b3=1) \/
              (b1=1 /\ b2=1) \/ (b1=1 /\ b3=1) \/ (b2=1 /\ b3=1))
    (h0 : 2 <= u0) (h1 : 2 <= u1) (h2 : 2 <= u2) (h3 : 2 <= u3)
    (s0 : a0=0 -> b0=1 -> 4 <= u0)
    (s1 : a1=0 -> b1=1 -> 4 <= u1)
    (s2 : a2=0 -> b2=1 -> 4 <= u2)
    (s3 : a3=0 -> b3=1 -> 4 <= u3) :
    10 <= u0+u1+u2+u3 := by
  rcases hTwoB1 with ⟨hb0,hb1⟩ | ⟨hb0,hb2⟩ | ⟨hb0,hb3⟩ | ⟨hb1,hb2⟩ | ⟨hb1,hb3⟩ | ⟨hb2,hb3⟩
  · have h10 := pair_bound a0 a1 b0 b1 u0 u1 u2 u3 (by omega) hb0 hb1 h0 h1 h2 h3 s0 s1
    omega
  · have h10 := pair_bound a0 a2 b0 b2 u0 u2 u1 u3 (by omega) hb0 hb2 h0 h2 h1 h3 s0 s2
    omega
  · have h10 := pair_bound a0 a3 b0 b3 u0 u3 u1 u2 (by omega) hb0 hb3 h0 h3 h1 h2 s0 s3
    omega
  · have h10 := pair_bound a1 a2 b1 b2 u1 u2 u0 u3 (by omega) hb1 hb2 h1 h2 h0 h3 s1 s2
    omega
  · have h10 := pair_bound a1 a3 b1 b3 u1 u3 u0 u2 (by omega) hb1 hb3 h1 h3 h0 h2 s1 s3
    omega
  · have h10 := pair_bound a2 a3 b2 b3 u2 u3 u0 u1 (by omega) hb2 hb3 h2 h3 h0 h1 s2 s3
    omega

/-- With B=2 the total actual-tag budget is 24. Since U>=10, at most
14 tags remain at saturated vertices. Four tags are needed per odd
saturated vertex, so O=S+D>=6 forces D>=3 odd sites. -/
theorem two_mutual_pairs_force_three_odd_sites
    (U T S D : Nat)
    (hU : 10 <= U)
    (hTotal : U+T=24)
    (hOddSat : 4*S <= T)
    (hCounterexample : 6 <= S+D) :
    3 <= D := by
  by_cases hD : D <= 2
  · have hS : 4 <= S := by omega
    omega
  · omega

/-- A127's exact projection plus U>=10 gives N<=9+D. -/
theorem two_mutual_pairs_projection
    (N D U : Nat)
    (hProjection : 2*N+U <= 28+2*D)
    (hU : 10 <= U) :
    N <= 9+D := by omega

#print axioms sparse_two_mutual_pairs_force_ten_site_tags
#print axioms two_mutual_pairs_force_three_odd_sites
#print axioms two_mutual_pairs_projection

end SparseB2Agent52
