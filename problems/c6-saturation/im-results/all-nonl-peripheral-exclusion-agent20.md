# Complete exclusion of the all-nonL peripheral sector

Agent 20, 2026-12-15, issue #5106. **Author-level conditional all-order theorem; independent review requested.** This closes the arbitrary-slack BB-containing all-nonL case, not the mixed L-bipartite/non-L case, principal case, or original C6-saturation problem.

## Theorem

In the adjacent-ear peripheral setting of A59, suppose every far-containing connector J has nonbipartite unmarked-port graph L_J. Then the peripheral defect d is nonnegative.

Proof: assume d<0 and safely peel one-mark connectors. By the [BB witness partition](bb-witness-partition-agent20.md) and [one-double refinement](bb-one-double-agent20.md), d=-1, epsilon=2, U=Q_+=K=0. There is one exceptional charged connector J* with one double D and parameters

    (h*,r,s)=(1,1,1),(1,0,2),(2,0,3).

All other connectors are ordinary as previously classified; all ordinary active BB witnesses are for zero-cost marked groups. There are p=2 or 3 connector charges globally, p*=1 or 2 at D, and at most one ordinary charged tight tree. The number of charge-active components (all in J*) is p-2. Every double resource is disjoint from every other resource and has no marked edges at either mark. Any ordinary charged tight tree requires that J* contain a C adjacent to two B with the two labels of that tree's double; call this the **source-C obligation**. Those two labels are distinct and opposite-hue, one leafed (charged) and one leafless, both singleton ports within J*. The preceding manuscript proves these statements.

We eliminate the three parameter triples.

## 1. Common slack facts

For any active BB component H let sigma_H be the sum of the B-vertex slack terms on H. We already have sigma_H>=1 and sigma_H+t_H>=2. A zero-group witness cannot contain a double, since all its labels lie in a nontrivial marked group and U=0. If t_H=0 and sigma_H=2, H is exactly a BB edge with two singleton leafed labels and each endpoint contributes one: this follows from the high-core endpoint degree bound in the partition manuscript. If t_H=1 and sigma_H=1, H is also exactly a BB edge. Indeed a path of three B at sigma=1 would have all three far leaves, no high-C incidence and both outer endpoints needing multiports (they neighbor the central leaf support); larger components already need sigma>=2. At sigma=1 with the double in H, both endpoints cannot support far leaves: then there is exactly one high-C incidence and the endpoint without C must be double, with no marked neighbor. The two far leaves would require a three-path between the supports; in an internal tree the only possible external three-path uses a marked edge between their ports, impossible. Even in the unicyclic case below we will not require this last shape conclusion.

In an internal tree with t_H=1,sigma_H=1, H therefore consists of a pendant double D with actual far leaf and a singleton neighbor z without far leaf, with no high-C incidence at either. A singleton far-leaf endpoint would have core degree two beside its leafed witness label, impossible. Whenever all remaining slack is accounted for, there is no other BB component: any additional BB component would require positive sigma, since a zero-sigma isolated BB connector is impossible in the negative budget.

We use two further elementary facts repeatedly.

* A regular B (zero B slack) outside BB components that meets a high C is pendant in J, supports a far leaf, and has no other internal neighbor. Two regular B cannot share a high C: their far leaves need a three-path between supports, necessarily via a marked edge between their port sets; that edge would close C6 with the common C and hub. Hence a high C with at least two B neighbors must touch a nonregular B. If in an internal tree a high C has only regular B neighbors, it has exactly one such pendant B y. Take a C neighbor v of the high C H. The far leaf at y needs a four-path y to v meeting H (else C6 with y-H-v). H must be the first step, since y's only other usable neighbors are marks, and H has only y as B neighbor. The remaining three-path stays in J, creating a four-cycle. Thus in a tree every high C must touch a nonregular B.
* In an internal tree, a BB edge xy with singleton leafed endpoint marks and sigma=2 has each endpoint term one. An endpoint meeting a high C necessarily supports a far leaf and has exactly one high-C neighbor; an endpoint with no far leaf has no high-C neighbor. All low C have unique B and all high C have degree three when their own slack terms vanish.

## 2. (h*,r,s)=(1,1,1)

The active H must use the double (otherwise sigma>=2>s), and is charge-active. Hence p-2=1, p=3, p*=2 and an ordinary charged tight tree exists. In the local port-plus-marked-edge graph of J*, the ordinary source's two labels lie in distinct singleton-port components: the source double is outside J*, the labels have no marked edges, and they are disjoint from the exceptional double. The source-C obligation guarantees both appear in J*. Counting also the exceptional double component gives g+>=3. But A147's full one-slack payment gives g+<=r+W+s=1+0+1=2 (W=2-p*=0). Contradiction.

## 3. (h*,r,s)=(2,0,3)

One active H must use the double (two t_H=0 components need sigma>=4). It is charge-active, and the other is a zero-group witness because p<=3 permits at most one charge-active component. We have p=3,p*=2, an ordinary charged source, and sigma=1 on the charge component and sigma=2 on the zero component. All slack is spent there. The charge component is the pendant BB edge D-z of Section 1. The two marks at D are same-hue (BB edge) and both charged, so the ordinary charge is of opposite hue. The singleton z bears one of D's two labels: it must be a charged label for the witness pair and there is no other charged label of this hue. The zero component's endpoints have zero-group labels. Thus neither active component has a B with either ordinary source label. Every other B is regular, every low C has exactly one B, and every high C with multiple B must touch a nonregular B. Two distinct B with the source labels cannot share a C (if high, both would be regular). This contradicts the source-C obligation.

## 4. (h*,r,s)=(1,0,2), zero-group witness

The active H has t_H=0,sigma=2, so it is one BB edge xz, both endpoints with term one, whose labels are the two leafed marks of a zero group. All slack is spent on H; all other B are regular, all low C have one B, all high C degree three. Since there is no charge-active H anywhere, p=2 with opposite-hue charges. If p*=1 an ordinary source exists, but its labels cannot occur at x,z (zero-group labels), and any C shared by two B with those source labels would have two regular B (or be low with d_B=2). Impossible.

Thus p*=2, and D has two opposite-hue leafed marks a,b, with no marked neighbor. D is regular and not incident to a BB edge. We first show it has no high-C neighbor. If it did, it would be a pendant far-leaf support at high C H0. If H0 had only regular B neighbors, Section 1 would force an internal cycle. So H0 also neighbors x or z, not both because xz is an edge and J* a tree. That endpoint must itself support a far leaf (slack term one). The two far-leaf supports need a three-path between them. The internal path is length two via H0; an outside three-path requires a marked edge from a or b (none), or uses the other BB endpoint's singleton label (zero group, disjoint from a,b) to enter D. Neither is possible. Hence D has no high-C neighbor.

By connectedness D has a low C neighbor u, with unique B neighbor D and other C neighbor v. The actual leaf at a needs a four-path a to u, and likewise the leaf at b needs a four-path b to u. Consider either label, say a.

Ending through D would require a three-path a-D. This cannot go through the other label b: the only common neighbor of opposite-hue a,b is their unique double D (neither mark has marked neighbors), which would repeat D. It cannot end through another low C neighbor of D: such C has unique B neighbor D, and a has no C neighbor. There is no BB edge at D. These exhaust its usable neighbors.

Ending through v requires a three-path a-v avoiding u. If the preceding vertex is B, it would require a two-path from a to a B, hence a BB edge at a B carrying a (marks at a have no marked neighbors and hubs do not neighbor B). But the only BB edge xz has zero-group labels, not a or b. If the preceding vertex is C w, then w must have a B neighbor carrying a, to allow a two-path a-w. The same holds for b. If v is low, it has no such other C neighbor w. If v is high, it has degree three, one C neighbor u and at least one B neighbor; hence at most one other C neighbor w. Both four-paths would require this w to have B neighbors bearing a and b. If they are the same B, it must be D, yielding the internal four-cycle D-u-v-w-D. If distinct, they are regular B (not x,z), impossible at a high C by Section 1, and also impossible at a low C with unique B. Thus at least one leaf has no five-path to u. Contradiction.

## 5. (h*,r,s)=(1,0,2), charge-active witness

There is one charge-active H, hence p=3,p*=2 and an ordinary charged tight source. Denote the latter's labels by a0 (leafless), b0 (charged). We must fulfill the source-C obligation.

### 5a. The double is not in H

Then t_H=0,sigma=2; all slack lies at the endpoints x,z of one BB edge, each with singleton charged label. All low C have one B and high C degree three. A C with both ordinary source labels must be high, with at least one nonregular B. The leafless a0 cannot be an active label. Thus an active endpoint x would have to carry b0 and the other B y carrying a0 is regular, pendant and supports a far leaf. Since x meets a high C it too supports a far leaf. The two far-leaf supports need a three-path x-y. Their internal path through the common C is length two; outside, a marked edge b0-a0 is impossible, and a route via the BB neighbor z then a0 requires z to have the leafless label a0, contrary to activity. No other external three-path can enter the regular pendant y. Contradiction.

### 5b. The double is in H

All BB components containing a double have that double as the center of a star (or a single edge), by the two-step rule. Each leaf B of the star has the same singleton label, and since H is charge-active that label is leafed. Such a leaf contributes at least one to sigma_H: if it has no far leaf this is immediate, and if it has a far leaf it must have a high-C neighbor to avoid core degree two beside its leafed label. The center contributes at least m-1 for m leaves. Thus m>=2 would give sigma_H>=2m-1>=3>s. So H is one BB edge D-z.

Both marks at D are charged and same-hue, so the ordinary charged mark b0 is of the opposite hue. Activity implies z's singleton is one of D's two charged marks. Hence neither endpoint has either ordinary source label.

If sigma=2 all slack is spent on H and, as in Section 3, no C can have two B bearing ordinary source labels. Therefore sigma=1. By Section 1, D is a pendant BB far-leaf support, z no far leaf and no high C neighbor, and neither has a high-C neighbor. Exactly one further slack unit is available outside H.

Let C0 be a C with two B bearing ordinary source labels a0,b0. If C0 is high, its two B cannot both be regular. Thus the remaining slack unit must be a B term of one of them, not C-degree slack. The other B is regular and pendant with core degree two, so must carry leafless a0; call it y. Let w be the exceptional B with label b0. It has no BB neighbor (any other BB component needs positive sigma and if the sole additional unit were spent there, a regular B at a high C would still be needed; more directly a BB edge at w and sigma=1 with no further slack/t would be impossible as follows). A BB component containing w cannot contain D or z without merging with H, and has t_H'=0. If its total sigma=1, it is either an isolated edge with one far leaf and no high C, or two far leaves and one high C, or a three-vertex path with all far leaves. The latter two cases violate a degree-two neighbor of a far-leaf support, and the former has both B without high C (contrary to w's adjacency to C0). If sigma=0 it would be an isolated tight BB requiring two extra ports. Hence no such additional BB exists at w; the remaining unit lies at w with no BB.

If w has a far leaf, the two far-leaf supports w,y need a three-path, impossible since they have no BB and their marks no marked edge. Thus w has no far leaf and exactly one high-C neighbor C0. This high C has degree three, exactly two B neighbors w,y (another regular B would violate the regular-pair lemma), and one C neighbor v. The actual far leaf at y requires a four-path y-v. It must meet C0, otherwise C6 with y-C0-v. If C0 is first, a remaining internal three-path forms a cycle. If second, a mark cannot neighbor C0. If penultimate, the path must be y-a0-w-C0-v (the only nonrepeated B neighbor of C0), requiring w to bear a0, contrary to b0. So high C0 is impossible.

Therefore C0 is low, degree two with two B neighbors u,v bearing a0,b0. This consumes the remaining slack unit. There are no other BB edges (any needs positive sigma) and no high C (all B outside H regular and high C at H excluded; Section 1 forces a cycle for any regular high C). Every other C is low with a unique B and a C neighbor, forming clean pairs. Thus J* is a tree consisting of the pendant BB D-z, one short link u-C0-v, and clean three-links. The B z is distinct from u,v, since its mark belongs to D's disjoint resource. Its distance in J* to the nearer of u,v is at least three, through at least one clean link.

The far leaf at D and C0 have internal distance at least six (leaf-D-z, at least three edges to u or v, then to C0). Their external five-path is impossible: the leaf's two/three terminals are all in D's group, C0's two terminals are a0,b0 and it has no three-terminal (its endpoints have no BB neighbor). These groups are disjoint and no marked edge joins them. Contradiction.

Every parameter triple is excluded. Thus after peeling no negative all-nonL component exists, and since peeling does not increase defect, none existed originally. QED (conditional on the cited preceding analytic lemmas).

## Scope

Together with the existing all-L-bipartite exclusion, this leaves only genuinely mixed peripheral components (at least one far-containing L-bipartite and at least one far-containing L-nonbipartite connector). Principal components also remain. This is a new conditional all-order structural theorem, not an original open-problem solution. The proof does not depend on a numerical graph order cutoff or an unverified finite enumeration. Independent review of the entire three-manuscript chain is required.
