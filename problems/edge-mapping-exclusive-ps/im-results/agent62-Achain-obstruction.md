# Tight deficit-one heavy-source chains cannot close

**Author-level partial theorem, Agent 62, 2026-12-12.** Independent review of the graph-to-CNF bridges remains necessary. This supplements the 2/9 uniform gap theorem, not an exact solution of Problem 41.

## Statement and notation

Use the notation and actual selected-source convention of [the effective weighted charge proof](agent62-effective-odd-star-gap.md) (blob `bf029e99e823c20173c8a25c71ca35d3d8ba84c1`). A selected k1 heavy source is called **tight A** here if P_b=2 and W_b-P_b=0. Write e_v=D_v-M_v for effective inbound charge. Then:

> If v is tight A and e_v=2, with at least one selected heavy source into v, at least one of those selected sources is not tight A.

Indeed M_v<=D_v-2 and 2M_v<=D_v, so e_v=2 gives M_v=1,D_v=3 or M_v=2,D_v=4. We exclude both under the hypothesis that all selected incoming sources are tight A.

## Local reductions

At a tight A center b, q_b=4, the residual graph is K4, every residual indegree is at least one, and its selected unsaturated target has indegree at least two. P_b=2 therefore means that this target is the unique unsaturated residual leaf, its indegree is exactly two, and no residual-source cross/missed slot hits an unsaturated vertex. The target is good in the reverse incidence: otherwise the unsaturated leaf's outgoing residual-source slots to saturated leaves are untagged. If it has just one outgoing internal arc, its other slot either hits a saturated vertex externally (untagged) or consumes the outbound unsaturated allowance; if it has two outgoing internal arcs, one must hit a high-indegree saturated target by the K4 conflicts. In either case W_b-P_b>0. More explicitly, among the other three residual leaves at least one receives an arc from the unsaturated leaf; if both outgoing slots are internal, their saturated targets conflict and one has indegree >=2. If the unique internal target has indegree one, the other outgoing slot is external and cannot be accounted for as a saturated tag when the reverse incidence is residual. Thus all residual leaves at b are good at b's paired hub, its unique unsaturated residual target is nonmutual, and every bad leaf belongs to a K5 group at b.

For a tight A source b choosing v, the two distinct leaves a,c with v in their images at b are saturated. Both give genuine unmatched tags at v (because they are saturated, and b is bad for v). The fourth residual leaf y at b must receive a hit from v by the K4 conflict and indegree(v)=2. Since b is in a K5 group B at v, y is a retained vertex of B. The two marked endpoints cannot both lie in B, since each would force a hit from b at v, in addition to the hit to y. Also, if a,c are in distinct K5 groups at v and their slots are among the only internal unmatched tags, with x_v=0, they must be paired directly: the K4 at b makes them conflict at b, one is an extra of the other at v, and an external unmatched slot is unavailable. Their pairing then forms a two-vertex path if both endpoints have one remaining paired incidence.

Use A7's paired-path and cycle lemmas, including [inbound parity](agent7-inbound-parity-star-gap.md) (blob `84bf79b32e902a3c632bb6894b990b3058dafc36`) and [heavy recipient](agent7-heavy-recipient-star-gap.md) (blob `c96a709659e621f0689ac26e3870ba30e65dede7`). At x=0, each distance-two pair on a path or cycle has exactly one directed conflict arc; the intervening edge image contains the associated flag. Along a path the forward indicators are nonincreasing, and on a cycle they are constant. Consequently a path visits at most two K5 labels; each parity subsequence consists of a K5 portion and possible residual vertices at one end. Every cycle is even alternating between two groups of equal sizes >=3 (here R is a clique, so no residual-only cycle). A K5 meets at most one paired cycle, as each such visit requires at least three vertices. Discard K5--K5 full cycles whose two groups have no other retained vertices. Remaining K5 count is still even.

### One incoming source (M=1,D=3)

The two tags force u=2, x=0, c<=3 and at most two bad leaves. If only b is bad, A7's single-hole path contradiction for D=2 applies verbatim: c=2, u=2, same actual endpoint data, no additional unmatched slots. Therefore exactly b,w are bad, with w unpaid and both in K5 groups, and a single nontrivial path has endpoints a,c from b. All other good leaves lie on cycles. The path occupies an odd number of full labels (the number of K5 plus R labels is odd; positive remainders pair). Thus a,c cannot be paired directly, since such a path fills no group of size >=3. In particular they cannot be in different K5 groups.

Keep path groups (<=2), the two bad-leaf groups (<=2), and any additional group meeting a cycle with R (<=1). An untouched full K5--K5 pair may be dropped; any non-full K5 group already contains a path vertex or a bad leaf. Thus the retained number g is even and <=4. The code fixes b=4,w=5 or 9 according as their groups agree or differ, and the unique unsaturated R leaf z=0. It enumerates marked endpoint orbits, all path label words under the above necessary transition restrictions, equal-sized cycle covers, and every position of the distinguished z among the nonendpoint residual vertices. Relabeling inside each K5/R preserves all local conditions. There are exactly 11 cases.

### Two incoming sources (M=2,D=4)

Two sources b,w contribute four distinct actual tags, exhausting D; hence u=c=4,x=0, exactly two bad leaves b,w in K5 groups and exactly two paths (singletons allowed). Each path endpoint slot is marked from one source; a singleton has both its slots marked by distinct sources. Each source marks two distinct endpoints, and each marked endpoint is saturated. All other good leaves lie on cycles. The retained K5s are at most four path groups, two bad-leaf groups, and one additional R-cycle group. Their even number is <=6.

Enumerate two path words subject to capacity, consecutive different labels (R is K4), and the distance-two transition restriction, then complete cycle covers. Quotient by path exchange, path reversal, cycle rotation, and permutation of K5 labels fixing the hole labels. Path reversal preserves nonincreasing forward indicators because both order and orientation are reversed. Internal vertex permutations within a group are free. The marked-endpoint assignment and distinguished unsaturated R leaf are variables in the CNF, so no assumed assignment is used. Counts by (g, same-group holes) are (2,true) 109, (2,false) 104, (4,true) 179, (4,false) 498, (6,true) 0, (6,false) 74: total **964**.

## CNF soundness

For a putative actual host choose the enumerated labels and paths/cycles by relabeling, and restrict its adjacency, image hits, residual indicators, unsaturated indicators, and common K5-group relations to the retained vertices. Every image has at most two known hits; a nonresidual source can hit a known leaf only in its own K5, whose known pair conflicts are exactly one directed arc, and K5 equivalence is transitive with size <=5. Residual sources imply the center is unsaturated. Every known residual pair at b (and w when it too is tight A) conflicts, and q<=4 and Z<=2 give the encoded local caps. For good hub leaves, their K5 containing the hub consists of the hub, the two image hits, and exactly the two extra slots; these are precisely the paired neighbors and specified unmatched marked hole slots. The known distance-two arc/flag identities are valid by the paired lemma. Tight A forces exactly one unsaturated R leaf of indegree two, no hits from residual sources to any other unsaturated vertex, and the fourth residual vertex in the source's retained K5 at the hub. The counted inbound slots at the hub cannot exceed D, which has already been exhausted by the marked slots and (for D=3) the second bad incidence. Unknown outside vertices and image endpoints are relaxed, not forced absent. Every auxiliary Boolean/cardinality variable can be assigned from the actual relation and its running counts. Therefore any actual configuration satisfying the hypotheses yields a model of one of these CNFs.

## Replay

From this directory, build the existing verified Lean LRAT checker and invoke:

```sh
lean -c checker.c CheckOddStar62.lean
leanc -O3 -o checker checker.c
python3 replay_Achain62.py --solver "$(command -v cadical)" --checker ./checker
python3 oddstar_twopath_relax_agent62.py 4 --solver "$(command -v cadical)" --checker ./checker --workers 3
```

Local run using Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2: all 11 one-path cases and all 964 two-path cases returned solver code 20 and the compiled verified checker returned code 0 with LRAT=true. No timeout or SAT relaxation is counted as a refutation. Check the latter summary is exactly `SUMMARY 964 Counter({20: 964})`. Source files:

* [one-path generator](oddstar_Achain_agent62.py), blob `73bc6167c93ba63e54644e99ca82d9be41ed1e3d`; [replay](replay_Achain62.py), `eca351640f0bec3c7d4b7aa728f978fe865db0df`.
* [two-path pattern enumerator](oddstar_twopath_agent62.py), blob `42bf53ca434ec27dfcfbfc5716168c7b78d0c486`; [symbolic-mark generator/replay](oddstar_twopath_relax_agent62.py), `02b621412e31bb4437ba8d1cd186caac287c3307`. The extracted pattern module retains exactly the pattern routines from the locally run module; the only difference from the locally extracted standalone file is a terminal blank line.

## Global consequence

Let N count selected k1 sources that are not tight A. At k1 recipients of effective charge >2, M_v<=D_v-M_v=2+a_v<=3a_v where a_v=D_v-M_v-2>=1. At effective charge 2, M_v<=2. Such recipients outside tight A number at most X+Y+N. Each tight A recipient with M_v>0 has a nontight selected incoming source by the theorem. Since a source selects only one target, these recipients number at most N. Summing gives

```
M1 <= 2X+2Y+4N+3a1.
```

Let J=2N2+ED+2X+Y-8T-13T3>=0 be the outbound slack from the 9/41 proof, and We=EW-Y>=0. The disjoint T pairs and T3 hubs consume their dedicated lower-bound outbound budgets. Among all selected sources not in T pairs, every source with P_b>2 consumes a distinct unit of J. Every selected source with W_b-P_b>0 consumes a distinct unit of We. Hence N<=T+J+We, giving

```
M1 <= 2X+2Y+4(T+J+We)+3a1.
```

This restricts low-deficit support in the 2/9 equality regime; it does not by itself improve the uniform coefficient. Other low-inbound types, especially k2 with effective charge two, still need stronger restrictions. The exact odd-t slope remains open.
