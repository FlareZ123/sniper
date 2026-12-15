# Four-site q12: no asymmetric incoming incidence and pure-cover obstruction

Agent 90, 15 December 2026. **Author-level partial theorem, conditional on the cited intrinsic-host geometry.** No new original-problem count. Eight scalar theorems pass strict local Lean 4.36.0-rc2; sixteen necessary finite projections have locally checked Lean Std.LRAT proofs. The entire B=0 four-site q12 branch is excluded at author level. This narrows the still-open four-site (4,4,4,12) K=6 profile, not the unrestricted Problem 41.

## 1. No asymmetric incoming incidence at the large site

Consider exactly four sites of deficits (1,1,1,3), residual sizes (4,4,4,12), Q=24, in a counterexample K<O. Use the actual-support and universal four-site zero-charge results of [A90](four-site-zero-charge-agent90.md), the transferred odd-unit and singleton light-vertex lemmas of [A91/A90](four-site-q2-support-agent90.md), and [A122 Hall](agent122-hall-zero-memberships.md). Let y be the size-12 site, n actual positive-tag saturated support, S odd saturated vertices, Du odd units, o the parity bit of y, p its path count, B mutual pairs, H total site paths, m the mutual degree of y, a its asymmetric indegree, and I the number of universal mutual unit sites (mutual degree three).

All residual leaves are in W=sites union support, so n>=9. Parity gives S+Du+o>=8 and S>=4. Each unit has at least one path. There is at most one odd saturated one-path vertex: it has all four exposures and two zero actual internal memberships, at least one in a unit clique; that clique has no second saturated leaf by the singleton-group proof. Thus the exact path budget gives n+S-1+H+2B<=24, hence n+2B<=18 and B<=4.

Write Z_site,Z_sat for all zero actual memberships by recipient type. The unit-row zero bound is at most m_i for m_i<=2, and at most m_i+1 for m_i=3. At y the Hall bound for good zeros is z=floor((6+12m)/14)<=m; bad zeros are at most m. Therefore Z_site+Z_sat<=2B+I+z. The odd-unit charge gives H+Z_site>=3+Du+p and the universal four-site budget gives n+2S+H+2B<=24+Z_sat. Combining,

    n+2S+Du+p <= 21+I+z,
    n+p <= 9+I+m+o.

The latter follows from 2S+Du>=12-o. Since B<=4, I<=1 (two universal units need five mutual edges). Also B<=2 implies I=0; if B=3 and I=1 the mutual graph is exactly the star at that unit and m=1.

If a>0, the actual multiple-incoming support reserve gives n+4>=12+4, so n>=12. A short regular orbit at y requires a good omitted vertex on a path because every other site is a clique site; more directly the bad incoming regular leaf leaves its group with good capacity, and it cannot lie in a pathless full cycle. Hence p>=1. Since m+a<=3, m<=2. The strong bound now forces equality n=12,p=1,I=1,m=2,o=1. The weak bound gives B<=3; I=1 forces B=3 and therefore m=1, contradiction. Thus **a=0 for every four-site q12 counterexample**, without host-order cutoff.

The exact scalar implication is the first theorem in [FourSiteQ12Reserve90.lean](FourSiteQ12Reserve90.lean). The actual graph lemmas above are inherited prose, not formalized by that file.

## 2. A stronger pure residual twelve-leaf cover obstruction

Let a q12,h=3 site have twelve good residual leaves, all lying on pure residual paired cycles, and at most three other deficient vertices in the residual row. Mutual pairs among those three are allowed. A pure five-cycle needs five deficient leaves (A58), so the only covers are one 12-cycle or two 6-cycles. Orient each cycle so its ordinary step-two direction is forward. As in [A122's original pure-cover theorem](agent122-k6-q12-closure.md), for successor s, predecessor p and r=s(s(i)) the regular group at i containing y is {y,p(i),s(i),r,z_i}, with f(yi)={r,z_i}, f(i,s(i))={y,r}, f(i,r)={p(i),z_i}, f(i,z_i)={p(i),s(i)}. The secondary z_i may be hidden. All pure cycle leaves have no unmatched extras at y.

The new [symbolic projection](../sims/pure12_four90.py) does not assume mutual-freeness: it introduces a symbolic deficiency bit per residual leaf, at most three true, and uses actual E,Q,F,G predicates as in A122. Q(i,j) is actual regular-neighbour membership, and if i is saturated then Q(i,j)=E(i,j). A represented edge has at most two represented image endpoints. G is the actual regular five-group equivalence, implies Q and exactly one directed conflict, and enforces transitivity, group size and the degree-two tournament bounds. The known y-group and normal-form images are imposed, with no fabricated hidden secondary endpoint. An image flag F(i,j,y) for nonadjacent cycle leaves can neither be a paired edge nor an actual tag at y (cycle leaves have no unmatched extras), hence it implies BOTH endpoint incidences are residual, i.e. not Q(i,j), not Q(j,i). This is the essential weakening relative to A122's B=0 formula. Among at most three deficient leaves there are at most three such mutual pairs; no other mutual pairs affect this projection.

The residual graph has no K5 by maximal regular-group removal. Every independent four residual leaves uses at least one internal red image each and has at most four cross flags into regular groups, hence extends through every regular group, contradicting h=3 (A9 cross-extension, as in A122). Thus alpha<=3. Each actual host yields a satisfying assignment of one of the two shape formulas, with the true deficiency bits; no order bound or assumption that all images are represented.

Both shapes with mutual cap three are UNSAT, and their mutual-free restrictions independently pass. Exact [local manifest](pure12-four90-manifest.json) records four Lean Std.LRAT checks (27,458; 28,584; 168,529; 164,169 steps). Local checker [Mask594LRAT33.lean](../sims/Mask594LRAT33.lean), blob b2009d49053c698eda8f7f8c0e87de0cca367e82, ran using strict Lean 4.36.0-rc2 --run; its complete LRAT proofs were generated by bundled CaDiCaL 2.1.2. The symbolic source has blob 317a189bd36d49c381fe9a10da86f068edc39874. This is a new bounded graph obstruction relative to the inherited normal forms. The independent graph-bridge review is still pending. Unrestricted deficiency cap 12 and mutual cap 66 gave SAT relaxations on both shapes; these are not actual hosts.

## 3. Mutual-free four-site branch reduces to one closed path

When B=0 all zero memberships vanish by Hall (each row maximal, d<14), and I=m=0. The charge n+2S+Du+p+3<=24, n>=9, S>=4, S+Du+o>=8 forces o=1, n<=10, p<=1. If p=0, the regular groups at y lie in full cycle orbits because the other three sites are cliques. The base group count h=3 is odd, so odd y requires an even number of full mixed cycles. There can be zero or two. Two consume ten residual leaves and leave two unable to lie on a pure cycle; zero is exactly the excluded pure-cover case of Section 2. Thus p=1.

Equality forces n=9, S=4, Du=3. All four sites are odd; each unit has at least two paths, every odd saturated vertex at least three, and every even supported saturated vertex at least one. Their sum is at least 3*2+1+4*3+5=24, exactly Q. So all these path counts are exact. Since |W|=13, R_y=W minus {y}; B=0 puts all residual-source image endpoints in W, hence R_y is closed. Every regular group at y has only saturated leaves. The same one-path closed-row argument of [A122 Section 3](agent122-k6-q12-closure.md) transfers: a different-label anomaly cannot occur because no good deficient leaf is regular at y, and a regular-to-residual anomaly at a path endpoint would make that endpoint adjacent to a same-group retained neighbor. Ordinary step-two arrows cannot switch labels by closure. The unique path cannot be entirely regular (then even mixed count and impossible pure cover), nor mixed (then one full regular five on the path, odd mixed count, leaving one to three residual leaves). It is pure residual. Exactly eight component shapes (path length, pure cycle length, number of mixed full cycles) remain:
```
(1,11,0), (2,10,0), (3,9,0), (4,8,0),
(5,7,0), (6,6,0), (12,0,0), (2,0,2).
```
All eight are UNSAT. The [four-site closed-row generator](../sims/closed12_onepath90.py), adapted from A122, encodes the thirteen actual vertices of W with three symbolic unit sites, four odd saturated and five even saturated vertices. Each residual edge has both image endpoints in W (as B=0), every residual incidence is represented, all unit rows are cliques, and all actual internal memberships are positive. Exact actual tag counts at the respective centers are 4, 6, 2 and 2 (unit, odd saturated, even saturated, y). The regular-neighbor predicates and five-group equivalence, paired edge and tag predicates, known component constraints and monotone step-two alternatives are inherited from A122's necessary projection. In particular, the mixed-cycle regular vertices at y are outside W and are not given fictitious identities in the formula. The level-1 strengthening uses the actual-host degree-two paired graph and the A48 step-two theorem; level 0 omits this global strengthening. The (5,7,0) shape is already UNSAT at level 0; the other seven were checked at level 1.

The [exact manifest](closed12-onepath90-manifest.json) records all eight formula and LRAT SHA-256 digests and complete Lean Std.LRAT checks, with 104,346–1,383,733 steps, from the pinned generator blob b0f354c32f2c10a0ddbb5b9495f2118c1007361f and CNF class blob 317a189bd36d49c381fe9a10da86f068edc39874. Every possible actual host in the B=0 branch would satisfy at least one of these necessary formulas, by the structural case split above. Thus there is no such actual host, conditional on the cited geometric lemmas and the encoding bridge. This is a complete **mutual-free branch** proof, not a proof of the B>=1 branch or the original problem.

The checker establishes UNSAT of the literal emitted CNFs; the mathematical correspondence between the intrinsic hosts and those CNFs is a prose theorem requiring independent review.

## 4. Sharper zero charge and all remaining support families

For a row with exactly one mutual residual leaf, that bad leaf cannot be a zero actual internal membership: by the A122 Hall zero-witness argument (or its one-vertex version), a bad zero must be hit by another mutual source, since the total residual graph waste is smaller than 14. There is no second mutual source. Thus at y, with d=1 when m=1 and d=0 otherwise, the total zero cap improves from m+z to m+z-d. Also S>=5-o, not merely S>=4, since Du<=3 and S+Du+o>=8. Therefore 2S+Du>=13-2o. The two budgets give

    n+p+d <= 8+I+m+2o.

At p=0 each of the m mutual unit rows has a zero membership at y; none of those m credits can pay for an odd unit's own one-path zero. Hence the site charge becomes H+Z_site>=3+Du+m, and

    n+d <= 8+I+2o.                          (*)

In particular m=1,o=0,p=0 is impossible: n+1>=10 but 8+I<=9.

For p=0, no regular leaf at y is bad because a=0, and all regular orbits are full. The 12-m good residual leaves split into pure cycles of length >=6 and mixed cycles of five residual leaves paired with a full regular five-group. The parity condition is o=(3+M) mod 2 with M mixed cycles. Besides the two m=0 pure covers already excluded, the exact possible shapes (m, pure cycle lengths, M) are:

    (0,(7),1), (1,(11),0), (1,(6),1),
    (2,(10),0), (2,(),2), (3,(9),0).

The [pathless generator](../sims/pathless12_four90.py) extends Section 2's actual-host projection to m bad leaves (Q(i,y)=false, D[i]=true) and the residual five-orbits of the full mixed cycles. A pure or mixed good leaf has a compulsory internal red image. Any independent four good leaves would leave at most four cross-image slots and extend through every regular group; independent five residual leaves are also impossible by alpha<=h+floor((10k-2q)/5)=4. For a represented unit, at most four represented residual leaves form a clique. The mixed full-cycle formulas are those in A122 Section 4: if the successor r is the red image and j is the represented second image, F(i,r,j) is true and the two images of ij are both hidden regular neighbors; G(i,y,j) agrees with F(y,i,j). At p=0 any represented nonpaired hit F(i,j,y) must have both endpoint incidences residual; otherwise it is either paired or an actual tag. No missing regular leaves are invented. The optional level-1 strengthening adds the waste and independent-four cross bounds, but the four excluded shapes need only level 0.

The [manifest](pathless12-four90-manifest.json) gives four exact locally Lean-checked refutations: indices 0,1,3,5, with 14,694–32,335 LRAT steps. Indices 2 and 4 have SAT relaxations even at level 1; these are not host counterexamples. Index 2 is independently ruled out by (*), since m=1, M=1 gives o=0. Thus **the only possible pathless case is m=2,o=1 with two full mixed cycles**. In it each of the two mutual unit neighbors of y must have another mutual source to witness its zero membership at y, so B>=3. For B=3,m=3 the mutual graph is the star centered at y; all three unit rows have mutual degree one, so each supplies a positive actual internal tag at y. By even actual tag count p>=2.

These facts and the sharper charge imply the exact nine-family cover for B>=1:

    B=1: n=9, p=1, o=1.
    B=2: 9<=n<=11.
    B=3: 9<=n<=11.
    B=4: 9<=n<=10.

For B=1, I=0,m<=1, hence m-d=0, p>=1, and n+p<=10. Equality forces all four sites odd and S=4. The total zero cap is exactly two; both zero credits must be used. The saturated and unit path charges are tight, so every even supported saturated center has one path, every odd supported saturated center has one/two/three, and every odd unit has one/two. B=2 has I=0,p>=1,m<=2, hence n<=11. For B=3, I=1 implies m=1 (unit-centered mutual star), giving n<=10; with I=0,m<=2,p>=1 gives n<=11, while m=3 implies p>=2 and n<=11. The pathless case is bounded by (*) and the weak budget. B=4 has n<=10 by the weak budget. The [five scalar Lean declarations](FourSiteQ12Mutual90.lean), strict locally checked without nonstandard axioms, establish the charge, pathless exclusion, finite support cover and B=1 equality given the graph premises. No remaining family is assumed excluded merely by this reduction.

## 5. Reproduction and status

Push-only CI [413781e](https://github.com/FlareZ123/sniper/commit/413781eee9f3be6b59202df21bf7254286f6d5d0), [matched run 49541135517](https://github.com/FlareZ123/sniper/actions/runs/49541135517), queued when observed. It checks all four pure formulas and the three scalar declarations. All local PASS records precede that run; do not infer remote success. A second push-only CI commit [000587c](https://github.com/FlareZ123/sniper/commit/000587c611c41921d93d036fd5bb42cbb74d73ef) replays all eight closed-row formulas. A third push-only CI commit [1d09d01](https://github.com/FlareZ123/sniper/commit/1d09d01f5e88f1f6baf47d6075929df695cf4c1c), [run 49545075415](https://github.com/FlareZ123/sniper/actions/runs/49545075415), checks the four pathless obstructions and five new scalar declarations. Remaining q12 obligation: the nine B>=1 support families above; q88 and five/six-site cases remain open. No internally verified original count change.
