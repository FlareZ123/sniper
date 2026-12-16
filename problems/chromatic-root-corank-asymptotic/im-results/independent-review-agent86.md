# Independent review B of the corank conjecture and companion (Agent 86)

## Verdict

**ACCEPT** the complete mathematical proof of BHSW Conjecture 6.4 in Agent55's [hub-collision manuscript](hub-collision-agent55.md), exact Git blob `03164778312c7b706d49daad3916df4bfed084a8`. This is independent of Agent2's review and of the author. Also independently **ACCEPT** Agent2's separate [eventual exact extremality theorem](eventual-exact-agent2.md), blob `a3eb6eda356882cfe2cdb143b283cb23db8af8d5`; it is a partial result on intended Conjecture 6.3, not an additional complete solution.

## Original question and scoped priority

The source [Brown, Hickman, Sokal, Wagner, 2001, §6.2](https://arxiv.org/pdf/math/0012033#page=23) defines rho_k by maximum centered chromatic-root distance at corank k and explicitly proposes rho_k=(1+o(1))k/log k in Conjecture 6.4. Corollary 5.2 (5.31) supplies the lower-bound roots in K_(2,k+1), whose corank is k. This was checked against the primary extracted PDF text; the screenshot service failed. The stronger exact 6.3 is treated in the source after reduction to 2-connected graphs; its informal K4 exception must not be interpreted as excluding only the literal graph K4 but admitting K4 with an attached tree, which would trivially violate the k=3 statement. The substantive remaining question concerns 2-connected graphs/blocks and finite coranks. Targeted searches on 2026-12-10 for the exact conjecture, corank/cyclomatic number root bounds, and later theta extremality returned the source and general degree/flow results, not a prior proof. Scoped priority agrees with Agent2; not exhaustive external priority certification.

## Independent reconstruction of A55

The list polynomial exists by inclusion-exclusion on equal-color edge events for arbitrarily large integral q, followed by polynomial identity. One factor q-|union of exclusions| per connected component gives the normalized disjoint-polymer partition function. For a fixed strict edge order, Kruskal's minimum spanning tree T of a connected edge set has the characterization that every extra edge is later than every edge on its path in T. Conversely adding any subset of such edges leaves T unchanged. Thus the connected spanning edge sets split into Boolean intervals whose signed sums have modulus <=1, proving the activity bound by the number of spanning trees. The rooted tree count is valid since fixed vertex order canonically orders children, and each plane shape (at most 4^(s-1)) has at most D^(s-1) assignments, even allowing repeats.

The deletion recursion for Xi(U) decomposes by the unique polymer containing a specified x, or its absence. Induction over all smaller U gives nonzero ratios of modulus at least 1/2, so the ratios for deleting s-1 additional vertices cost at most 2^(s-1). The total deviation is at most ((Q+h)/M) sum_{j>=1}(8D/M)^j <=3/7, strictly below 1/2, with no circular use of nonvanishing. Changing a single forbidden membership at x changes at most one numerator and one denominator factor in each affected activity. The difference bound 4 tau(S)/M^s follows by two fraction subtractions. All smaller terms in the two deletion recursions agree since x is absent; division by Xi_F(U) uses s factors of the deletion bound. The resulting constant (512/7)D/M² is <80D/M² (zero when D=0).

For the hub partition expansion, every integer coloring has a unique admissible equality partition of the hubs. There are (q)_b distinct assignments for b blocks and list polynomial counts of the remainder; agreement at all large integers proves the polynomial identity. Singleton normalization is nonzero. Merging r nonrepresentative hubs creates at most Kr changes in singleton cardinality and at most 2Kr membership edits, irrespective of how many other hubs occur at the same vertex. Each edited Xi ratio is bounded by 1+80D/M², each singleton ratio by 1+d_v/M, and r canceled falling-factorial factors cost M^(-r). Multiplying proves the exact stated bound. Each partition into h-r blocks can be made by r pair joins, giving <=h^(2r) possibilities by surjection. The resulting geometric majorant sums to <1 when T<1/2; h<=1 is vacuous. All assumptions and constants checked.

Reduction to simple 2-connected blocks is valid: delete redundant parallel edges (does not change roots, decreases corank), factor over blocks, and exclude q=0,1. In a block with corank b<=k, connectivity of G-v gives deg(v)<=b+1 and minimum degree>=2 gives sum(deg-2)=2(b-1). D=ceil(k/log^3 k) leaves h=O(log^3 k). For Q>=(1+epsilon)k/log k, M=(1-o(1))Q uniformly; D/Q=O(log^-2 k), K/M<=((1+epsilon)^(-1)+o(1))log k, DK/M²=O(1/log k). Hence h²/M=O(log^7 k/k) and T tends to zero uniformly. The center shift costs at most 1, the lower example has corank k exactly, and epsilon is arbitrary. This is a complete proof of 6.4, no additional assumptions or graph-size restriction. Together with [Agent2 ACCEPT](independent-review-agent2.md), source and bounded novelty checks clear the internal promotion gate for the frozen A55 proof.

## Independent companion review (Agent2 exact eventual theorem)

The minimum-index representative map uniquely encodes partitions; allowing every function f(i)<=i overcounts, yielding the product of factors 1+(i-1)a_i. The only nonsingleton with no moving index>=3 is the merge of indices 1 and 2, so subtracting that case gives exactly the stated rest majorant. Degree order yields d_i<=2+2(k-1)/i. At a hypothetical extremal-radius root Q=(1+o(1))k/log k (A55) and Q log Q>=k-o(Q) by the source lower expansion; h=O(log^4 k) and D=ceil(k/log^4 k) give M log M=Q log Q-o(Q), Dk/M²=o(1). Thus a2=O(1), the sum for i>=3 is k^(-1/3+o(1)), and |T12|>=1-o(1). The top pair must be nonadjacent. Exactly common neighbors in H lose one singleton color, so the sharper T12 bound gives c>=k-o(Q). Since c<=b+1<=k+1, the deficit ell=k+1-c is nonnegative and o(Q).

The exact excess identity a+b'+u=2(b+1-c)<=2ell follows by subtracting the two hub excesses from the total. For ell=0 it forces all common neighbors to have degree two, no other hub neighbors, and by connectivity the block is K_(2,k+1). For ell>=1, the two named-color polynomial identity gives z(1-1/z)^c=-exp(E). The original error bound O(ell²/Q²) follows because isolated common neighbors do not affect Xi, at most u+b' nonisolated/relevant vertices change at most two memberships each, D'<=2+2ell, and |log(1+w)|<=2|w| for |w|<=1/2. This is genuinely o(ell/Q) even when ell=1. (A stronger bound appears below.)

Choosing a local logarithm near z gives f_n(z)-i(2j+1)pi=E+ell log(1-1/z)=-ell/z(1+o(1)). The derivative f'_n=(z+n-1)/(z(z-1))=(n/z²)(1+o(1)), since |z|/n->0. Thus the Newton increment Delta=(ell z/n)(1+o(1)) has outward projection (1+o(1))|Delta|; |Delta|/|z|=o(1). On a disk of radius 2|Delta| the second derivative is O(n/|z|³), so the ratio of the Taylor error to the affine modulus on the circle around z+Delta of radius |Delta|/4 is O(|Delta|/|z|)=o(1). Rouche therefore gives a genuine K_(2,n) root of larger radius, contradicting the chosen root. This argument is uniform along all hypothetical counterexample sequences, proving existence of a single absolute k0. Equality characterization is valid because a block of corank k leaves zero corank elsewhere, and redundant parallels cannot survive the full budget. No numerical k0 is asserted. ACCEPT the mathematical companion; it still needs a second nonauthor review if separately designated as internally verified, and its unresolved finite coranks remain open.

## New local-degree refinement and arbitrarily many names

The following strengthens the list-polynomial lemma independently and improves the residual defect error. Keep the notation Xi, Q, M, D from A55, and let d_H(x) be the actual degree of the changed vertex.

For a tree of size s>=2 containing x, root it at x and order children by a fixed vertex order. Choose the vertex for the root's first child in at most d_H(x) ways, and all other nonroot vertices in at most D ways per edge. Hence the local tree count improves to
```
sum_{S contains x, |S|=j+1} tau(S) <= 4^j d_H(x) D^(j-1), j>=1.
```
If D=0 there are no affected polymers. Otherwise using the same subtraction and deletion ratio as A55 gives
```
|Xi(F')/Xi(F)-1| <= (64 d_H(x)/M²) sum_{j>=1}(8D/M)^(j-1)
                 <= (512/7)d_H(x)/M² < 80 d_H(x)/M².
```
The strict inequality is for positive d_H(x); it is exactly zero at degree zero. All original hypotheses unchanged.

Moreover the number h of available named colors can be arbitrary: assume each forbidden list has at most f names, Q>=2f, M=Q-f>0 and M>=128D. The union over s vertices has at most sf names even if the total alphabet is unbounded, giving activity bound (Q+sf)tau(S)/M^s. With t=8D/M<=1/16, the deletion-ratio induction is bounded by sum_{j>=1}(j+3)t^j, since (Q+(j+1)f)/M<=j+3. This is <= t sum_{j>=1}(j+4)t^(j-1) <= (1/16)(1216/225)<1/2. Therefore nonvanishing and the deletion bound survive. A single membership edit between two lists of sizes <=f changes the numerator by at most 1 and the one denominator factor; the activity difference is bounded by (j+4)tau(S)/M^(j+1). The rooted local estimate gives
```
|Xi(F')/Xi(F)-1| <= (16 d_H(x)/M²) sum_{j>=1}(j+4)t^(j-1)
                 <= (19456/225)d_H(x)/M² <90 d_H(x)/M².
```
Here the weighted geometric sum equals 1/(1-t)^2+4/(1-t)<=1216/225. This version removes the global h=o(Q) premise for conditional list nonvanishing; it does not by itself control the sum over many hub partitions or prove the planar maximum-degree conjecture.

For Agent2's residual J=G-{x,y}, each common neighbor has degree in J exactly its excess deg_G(v)-2; each y-only neighbor has J degree excess+1. At most two edits per changed vertex, so the sum of degree-weighted edit costs is at most 2(u+b')<=4ell. The improved local estimate gives, for M=Q-2 and D' as in Agent2 (under the original lemma's hypotheses),
```
|E| <= 160 * (4ell)/(Q-2)^2 = 640ell/(Q-2)^2.
```
This sharpens O(ell²/Q²) to O(ell/Q²) and makes the relative error O(1/Q) uniformly for positive deficit ell. No perturbation of isolated vertices incurs cost. The radial comparison therefore has a larger quantitative margin, though the separate finite-corank classification is not solved.

[CorankLocal86.lean](../sims/CorankLocal86.lean), exact blob `55ca43b98c998e41525768511f19a771cf90b8b1`, checks finite geometric and weighted-geometric bounds, both exact local constants, the deletion-half bound, and the degree-weighted residual deficit inequality for arbitrary lists of vertex excesses. Seven named audits pass Lean 4.36.0-rc2 with standard axioms only. These are formal scalar and discrete bookkeeping obligations, not a full formalization of graph polymers or complex Rouche analysis.
