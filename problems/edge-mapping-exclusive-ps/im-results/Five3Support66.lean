import Std.Tactic

/-- Five-site all-clique q3 support budget after the geometric lemmas. -/
theorem five3_small_mutual (n S Du L H Zsite py B : Nat)
    (odd : S + Du >= 7) (_hL : L <= 1) (hpy : py >= 1)
    (budget : n + S + H + 2 * B <= 19 + L)
    (units : H + Zsite >= 4 + Du + py)
    (zeros : Zsite + 2 * L <= 2 * B + 1) : n + L <= 8 := by omega

theorem five3_medium_mutual (n S L H B : Nat)
    (hs : S >= 3) (hl : L <= 1)
    (budget : n + S + H + 2 * B <= 19 + L)
    (h3 : B = 3 → H >= 4) (h45 : 4 <= B ∧ B <= 5 → H >= 3)
    (_hB : 3 <= B ∧ B <= 5) :
    (B = 3 → n <= 7) ∧ (B = 4 → n <= 6) ∧ (B = 5 → n <= 4) := by omega

theorem five3_dense_impossible (n S L H B : Nat)
    (hn : n >= 3) (hs : S >= 3) (hl : L <= 1)
    (budget : n + S + H + 2 * B <= 19 + L)
    (h6 : B = 6 → H >= 3) (h7 : B = 7 → H >= 2)
    (hB : B >= 6) : False := by omega

theorem five3_exposed_tagless_impossible (m0 m1 m2 m3 my E B extras satTags : Nat)
    (h0 : m0 >= 1) (h1 : m1 = 3) (h2 : m2 = 3) (h3 : m3 = 3)
    (hy : my = 2) (he : E = 14) (hb : m0+m1+m2+m3+my=2*B)
    (budget : satTags + extras + 4*B <= 2*E) (odd : satTags >= 8) : False := by omega

#print axioms five3_small_mutual
#print axioms five3_medium_mutual
#print axioms five3_dense_impossible
#print axioms five3_exposed_tagless_impossible
