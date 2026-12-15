# Distinct mutual-image charge and complete four-site q12 closure

Agent 90, 15 December 2026. **Author-level conditional theorem:** no intrinsic K<O counterexample with K=6, four deficient sites of deficits (1,1,1,3), residual sizes (4,4,4,12). No host-order cutoff. The distinct-image charge is a new analytic argument, and seven exact necessary formulas close the residual frontier. The inherited host lemmas and graph-to-formula bridge need independent review; this is not a solution of unrestricted Problem 41.

## 1. Distinct recipients of zero memberships

Use the graph and charge laws established in [the q12 reserve proof](four6-q12-reserve-agent90.md), [universal four-site zero charge](four-site-zero-charge-agent90.md), and [A122 Hall](agent122-hall-zero-memberships.md). Let y be the size-12 site, p its path count, B mutual pairs, n positive-tag saturated support, S odd saturated count, Du number of odd units, o oddness bit at y. Every residual leaf is in W, the support plus four sites. Write z_v for the number of zero actual internal residual memberships with recipient v, Z=sum z_v, and T=number of v with z_v>0. All rows are maximal (10k_i-2q_i<=6), so even a singleton bad zero must have a mutual-source witness, by the mixed-zero Hall argument in Section 6 of the reserve proof. Thus every distinct zero recipient is an image of at least one mutual edge and T<=2B.

**If T=2B, then Z<=2B.** The 2B image slots of mutual edges must all contain distinct zero recipients. In particular every zero at a fixed row has a unique mutual-source witness. Suppose two distinct zeros in that row have the same witness u. Neither can be u (an image excludes the edge endpoints). A conflict between them must be a hit from a bad/mutual leaf, since a hit from a good leaf would be a positive actual internal tag at the other. Such a mutual hit would be a second witness, which is impossible. The two zeros are therefore independent. Apply the mixed-zero Hall bound 14|A|<=d+12|N_M(A)|, d<=6, to the pair: 28<=18 is impossible. Hence witnesses are injective in each row, and summing row mutual degrees gives Z<=2B. This proof includes unit rows; there a conflict between two such zeros would already contradict their unique witness. No assumption that mutual images are all represented is made unless the equality T=2B itself forces it.

## 2. Repeat charge

All unit sites and supported saturated vertices have at least one path. For a unit v with oddness bit o_v, p_v+z_v>=1+o_v, and for a supported saturated v, p_v+z_v>=1+2o_v, by the earlier individual path/zero lemmas. Define nonnegative slack c_v by equality in the corresponding lower bound. Put c_y=z_y, and C=sum c_v over W. An odd saturated one-path vertex is called light. There is at most one by the singleton-group proof (one of its two zero rows must be a unit clique, with that vertex its only saturated residual leaf).

The number of repeated zero memberships beyond distinct recipients is R=Z-T=sum max(z_v-1,0). At a unit, max(z_v-1,0)<=c_v. At a supported saturated vertex this is <=c_v except at a light vertex where it equals c_v+1. At y it is <=c_y, strictly less when z_y>0. Consequently R<=1+C. The exact all-center tag identity sum p_v=24-2B gives

    24+Z = 2B+n+2S+3+Du+p+C.

Combining with Z<=T+1+C gives n+p+2S+Du<=22, and equality would force T=2B. Then Z<=2B by Section 1, but the exact identity gives Z>=2B+1, contradiction. Therefore

    n+p+2S+Du <= 21.

This is strictly stronger than the rowwise cap and removes all higher-path and n=10 profiles without shape checks. It is also a reusable count: with U unit-charge sites, other sites charged only by their actual paths of sum p, Q residual sum, at most L>=1 light saturated vertices, and all d<14 with the mixed-pair Hall bound, the same proof gives n+2S+U+Du+p<=Q+L-1. The conclusion depends on the individual charge and singleton Hall assumptions; it is not asserted automatically for other deficits.

## 3. The final q12 shape and exact slack

Section 8 of the reserve proof excludes pathless y and Section 1 excludes asymmetric incoming incidence at y. Thus p>=1, n>=9, S+Du+o>=8, Du<=3, o<=1. The repeat charge forces

    n=9, p=1, S=4, Du=3, o=1, Z=2B+C.

All four sites are odd. Also T>=2B-1 by R<=1+C. If T=2B, then C=0,Z=T, so no light vertex exists and every row reaches exactly its mutual degree by the injective-witness proof. If T=2B-1, then R=1+C and every individual repeat inequality is equality, with exactly one light. Therefore z_y=0 in BOTH cases. Since y has two actual tags and each of its mutual rows now sends at least one internal tag, m_y<=2. In particular all m_y=3 graphs, not just the star, are excluded analytically.

At each unit, its row cap is now at most m_i even when it is universal: in that case its four residual leaves include y, which is not zero. At y the mixed-zero Hall caps are m_y+[m_y=2]. Hence Z<=2B+eps, where eps=[m_y=2], and C<=eps. For T=2B all slack vanishes and individual charges are exact. For T=2B-1, equality in the repeated-recipient charge yields the following exhaustive possibilities, where c_v is 0 or 1, at most one 1 in total:
- Even supported saturated: p_v=1,z_v=0,c_v=0.
- Odd supported saturated: (p_v,z_v)=(1,2+c_v),(2,1+c_v), or (3,0) with c_v=0.
- Unit (all odd): (1,1+c_v), or (2,0) with c_v=0.
- y: z_y=0,c_y=0.
The same list includes T=2B using c_v=0; the light option is then impossible. If T=2B-1 each represented vertex occurs at most twice among the 2B mutual image slots. If T=2B all slots are represented and pairwise distinct. These are bounds on physical image endpoints, not assumptions about a reconstructed host.

[Eleven strict Lean scalar declarations](DistinctMutualImage90.lean) check the individual repeat bounds, equality cases, global charge and its consequences, including the general count. They have only standard axiom dependencies. The set-count and graph arguments above are prose.

## 4. Seven final necessary formulas

Prior Sections 3 and 5–6 of the reserve proof already exclude B=0 and low-mutual/no-universal-unit cases. Since B<=4, up to permutations of the three units (0,1,2), y=3, the only remaining mutual edge graphs are:

    index 0:  03,13
    index 4:  01,02,03
    index 8:  01,03,13
    index 12: 01,03,23
    index 17: 01,02,03,12
    index 22: 01,02,03,13
    index 29: 01,02,13,23

The [base generator](../sims/four_q12_high90.py) enumerates all canonical mutual graphs and scalar profiles; the analytic result selects exactly these seven with n=9,p=1,o=1 and m<=2. [New wrapper](../sims/q12_onepath_high90.py) uses the base at level 3 with no prescribed paired component shape. Its actual-support graph bridge is in [the star proof](q12-star-high90.md), including exact visible tags, regular-group predicates, zero-witness clauses, degree-two paired graph and ordinary/anomaly alternatives. For m=2 the closed-support mixed-path theorem and o=1 exclude mixed cycles (ten good residual leaves cannot contain two full mixed cycles plus a path), so the base may enforce exactly two visible extras on each good y residual leaf. For m=1, the base does not impose that equality because two full mixed cycles could occur. Relabelling the nine saturated vertices by their actual oddness and residual incidence vector is safe because no component order is fixed.

The wrapper imposes the exact charge/equality list of Section 3, z_y=0, four odd saturated vertices, at most eps individual slack credits, T=2B or 2B-1 distinguished by presence of a light vertex, the necessary mutual-slot multiplicity bounds, and row caps/equality when no light. For mutually residual **unit clique** rows, a common saturated residual leaf must be an image of the shared mutual edge (the clique-only overlap lemma in the q7 proof); this is not imposed at y. For m_y=2 each mutual unit supplies exactly one tag at y and all other units none. Every actual counterexample induces a satisfying assignment of its graph formula; no hidden vertices are fabricated and no sufficiency claim is made.

All seven exact formulas pass strict local Lean Std.LRAT (21,756–369,752 checked steps). The [manifest](q12-onepath-high90-manifest.json) records exact CNF and LRAT SHA-256, variable/clauses and step counts. Pinned base blob 3f4aac449497d88415548af023580af01db513d5, wrapper blob f67708f14850bd6ac9f7ac71f9525f96255e41e8, checker blob b2009d49053c698eda8f7f8c0e87de0cca367e82, Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, CaDiCaL 2.1.2. Replay from sims: `python3 q12_onepath_high90.py --index I --root /tmp/replay --cadical cadical --checker /tmp/check --limit 600` for I=0,4,8,12,17,22,29. The seven are whole mutual-graph formulas, not component-by-component enumerations.

**Conclusion:** all four-site (4,4,4,12) K=6 cases are excluded at author level, conditional on the earlier graph lemmas and the encoding bridge. Only (4,4,8,8) remains at four sites, and the five- and six-site profiles and unrestricted Problem 41 remain open. No original verified-count change. Independent graph-bridge review remains required.
