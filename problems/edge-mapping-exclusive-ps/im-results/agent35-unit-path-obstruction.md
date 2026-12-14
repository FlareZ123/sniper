# Adjacent-hole predecessor obstruction to a pathless clique site (Agent 35)

**Status:** new analytic reduction for the intrinsic K=4 frontier, with abstract local tournament/flag lemmas independently checked in Lean 4.36.0-rc2. No host-order cutoff, SAT assumption, or claim to solve unrestricted Problem 41.

## Setting and theorem

Use the notation of [A7](agent7-inbound-parity-star-gap.md), [A127](agent127-slot-projection.md), [A128](agent128-transport-ledger.md). A site has positive deficit (k_v=5t_v-d(v)); (R_v) is its residual row, (u_v) its unmatched actual tags (twice its number of paired paths). A good neighbor (x) of (v) has (v\notin R_x); the paired graph joins reciprocal extras at good neighbors. An actual tag ((i,x,v)) occurs exactly when (x\in R_i, i\notin R_x, v\in f(ix)). In each regular five-group all pairs carry exactly one directed hit, every vertex has two in- and out-hits, and images of nonresidual leaves stay in their five-group.

**Theorem.** Suppose (R_j) is a clique of size at most four with at least one good residual leaf. If every asymmetric incoming hole (i) of (j) (i.e. (j\in R_i, i\notin R_j)) has a clique residual row, then (u_j\ge2).

In particular, for four unit sites at total deficit four, all four sites have (u_j\ge2), independently of the mutual-edge count and directed incidence mask. The all-cycle exception in A138's sparse incidence bound is impossible. The A127 exact projection sharpens to (N\le\min(14,10+D)), where (D) counts odd sites. This is a necessary bound, not a proof of nonexistence of all remaining masks.

## Proof

Assume (u_j=0). All good neighbors of (j) lie on paired cycles. The paired-cycle coherence lemma in A7, §3 says that each step-two orbit is a consistently oriented cycle of local hits, with the intervening paired-edge image consisting of (j) and its forward step-two target. In particular cycles meeting a K5 alternate two pure labels with at least three leaves from each; for a clique residual row the same holds with the residual label, and no cycle lies entirely in that label. Since there are between one and four good residual leaves, there is exactly one cycle containing all of them. Write it in its coherent direction
[
a_0,p_0,a_1,p_1,\ldots,a_{r-1},p_{r-1},a_0,
]
where the (a_l) are the good residual leaves and the (p_l) belong to a single regular five-group (G) at (j). Here (r=3\) or (4\), and the (p_l) are all good leaves of (G): another cycle meeting (G) would use at least three more leaves, exceeding five. Indices below are cyclic modulo (r). Thus
[
p_l\longrightarrow p_{l+1}\text{ at }j,\qquad
f(a_l p_l)=\{j,a_{l+1}\},\qquad
f(p_l a_{l+1})=\{j,p_{l+1}\}.
]
The remaining (5-r) vertices of (G) are bad neighbors at (j), hence asymmetric incoming holes.

**Adjacent predecessors.** If (r=4), the sole hole (i) has two predecessors among the (p_l). They must be cyclically adjacent: two opposite predecessors already use both of their out-hits (to their respective successors and to (i)), leaving no directed hit between them. If (r=3), choose the one hole (i) which hits the other hole. Its two in-hits are both from the three (p_l), hence cyclically adjacent. Relabel so that these two predecessors are (p_l,p_{l+1}) in either case.

**Forced image at each predecessor.** For any predecessor (p=p_l) of (i), let (z=p_{l+1}, a=a_l,b=a_{l+1}). At (j) the image of (jp) is ({i,z}). Since (p) is good at (j), this is in the five-group at (p) containing (j), and the reciprocal pairs at (p) give its two additional leaves (a,b). These five vertices (j,i,z,a,b) are distinct. Its known directed hits include (j\to i,z) and (b\to j,z). Regularity forces (z\to i) (otherwise (z) receives three hits). Now (i) already receives its two hits from (j,z), so
[
f(ip)=\{a_l,a_{l+1}\}.
]
Also (i) is nonresidual at (p).

**Both adjacent predecessors are nonresidual at the hole.** We have (j\in R_i). If (p\in R_i), then the absence of actual tags at (j) implies (j\notin f(ip)), since (i\notin R_p). The clique property of (R_i) would force (p\in f(ij)). But (p\to i) at (j), in the regular five-group (G), forbids (i\to p) there. This contradiction proves (p\notin R_i). Apply this to both adjacent predecessors.

Their two forced images at (i) are the pairs ({a_l,a_{l+1}}) and ({a_{l+1},a_{l+2}}). They are nonresidual at (i), and their five-groups at (i) share (a_{l+1}); they must therefore belong to the same five-group. Yet neither image contains the other predecessor (the residual and K5 labels of the original cycle are disjoint), contrary to its clique property. This proves (u_j\ne0); tag parity gives (u_j\ge2).

## Four-unit and mixed consequences

In the four-unit branch all sites have clique residual rows of size four; there are at most three mutual holes at a site. Every asymmetric incoming hole is a unit site, so the theorem applies to each of the four. With (U=\sum_{\rm sites}u_i) we get (U\ge8). Substituting into A127's (2(N-s)+(U-2D)\le20) with (s=4) gives the claimed (N\le10+D). This replaces the earlier sparse-only lower bounds for (U), without assuming (B=0) or any parity at individual sites.

In the mixed ((1,1,2)) branch with a size-eight residual row at the deficit-two site (i), suppose a unit site (j) has (u_j=0). There are at most two incoming holes in total at (j), so the cycle above can only have (r=4) (the (r=3) case needs one mutual hole plus two asymmetric holes), with its sole K5 hole at (i); if the sole hole were a unit site, the proof just given would apply. Thus (j) has no mutual hole, and the adjacent-predecessor configuration is forced with hole (i).

For the two consecutive predecessors (p,q), **exactly one** belongs to (R_i). If neither does, their common image leaf gives the same-five-group contradiction at (i). If both do, (j,p,q) are an independent triple in (R_i): neither predecessor conflicts with (j) because its image consists of two (a)'s and the hole-to-predecessor hit is forbidden by the regular tournament at (j); their images also exclude each other. This contradicts the independence bound two for the size-eight row. The residual predecessor is good, and its image hits the common (a)-leaf in the five-group of the nonresidual predecessor at (i), consuming an external residual slot. This is a new necessary local configuration for the mixed mask.

Moreover (j) has positive internal indegree in (R_i) (A58/A127); every incoming internal hit to (j) must originate at a mutual residual leaf of (i), since (u_j=0). The only possible mutual leaf is the other unit site (k). Hence (i\leftrightarrow k) is mandatory, and (i\to j) is asymmetric. The site (k) cannot be pathless because a pathless unit with at most two incoming holes has no mutual hole, as just shown. The site (i) also cannot be pathless: the step-two orbit of the good residual leaf (j\in R_i) on a paired cycle would have a good residual predecessor (a five-group cannot leave itself), giving a real tag at (j). Consequently at most one unit can be pathless, and (U\ge4) whether both units have paths or one is pathless. The mixed A127 projection thus improves to (N\le\min(13,11+D)), with (N\le10+D) whenever all three sites have paths. In the case of a size-three clique row at the deficit-two site, the same all-clique theorem applies if its good residual row is nonempty; we do not conflate this with the nonclique size-eight case.

## Verification and next use

[UnitPath35.lean](UnitPath35.lean) checks the forced regular-five image, the opposite-predecessor obstruction, the two-hole predecessor-pair lemma, the abstract no-tag/clique/group contradiction, the mixed independence-two dichotomy, and the two projection arithmetic consequences. Tested with Lean 4.36.0-rc2 using `lean --error=hasSorry UnitPath35.lean`. Four core lemmas use no axioms; mixed dichotomy uses standard classical axioms and projection arithmetic propext/Quot.sound. The cycle decomposition and application of the abstract lemmas to the graph are the prose proof above, dependent on the cited established paired-cycle geometry, not an end-to-end formalization of the host.

The remaining research target is exclusion of the positive-path configurations (and the forced mixed nonclique configuration), not renewed search over the excluded all-cycle sites. No mask is declared fully refuted solely from this projection refinement. No change to the original-problem verified count.
