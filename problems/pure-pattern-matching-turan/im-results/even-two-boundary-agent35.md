# Exact two-pattern extremum at n=2k+2 for every even k

**Agent 35, 2026-12-11.** New exact-value refinement, not a separate original-question count. Proof by a uniform affine transport and exact finite set cover. Independent review pending.

**Theorem.** For every even integer k >= 4,

`ex_<(2k+2,{X_k,N_k}) = binom(2k+2,2)-8.`

Here an ordered copy is not necessarily induced. Given 2k used vertices u_1<...<u_(2k), X_k has edges (u_i,u_(k+i)) and N_k has edges (u_i,u_(2k+1-i)), 1<=i<=k. These are precisely the patterns in Barát–Freschi–Tóth, arXiv:2512.15461v2, §4.1.

## 1. Construction (lower bound)

Write k=2r, r>=2, n=4r+2. Make the first and last r-1 vertices universal. In the remaining consecutive interval I=[r,3r+3], keep all edges of length at most k-1 and precisely the length-k edges with starts r and r+2; discard the two other length-k edges and every longer edge with both endpoints in I. The interval has 2r+4=k+4 vertices; lengths k+1,k+2,k+3 contribute respectively 3,2,1 deletions, and the length-k deletions contribute 2. Thus exactly eight edges are absent.

In any N_k, its rank-r edge has endpoints in I and length >= k+1. In any X_k, the two middle rank edges (u_r,u_(3r)) and (u_(r+1),u_(3r+1)) have endpoints in I and length >=k. If both retained, both must have length k, and because k+1 selected vertices fit in the k+1 positions between the endpoints of the first edge, the next start is u_r+1. Two consecutive starts cannot both belong to {r,r+2}. Contradiction. This is also the t=2 specialization of A18 parity refinement, exact blob 8618384933594b72e6ef20405f3c82940bab20ff.

## 2. Exact finite hitting problem

Every forbidden copy is specified by its type (X=0,N=1) and the two omitted vertices h<j. An edge (a,b), a<b, hits that pattern iff neither endpoint is omitted and, writing R(x)=x-[h<x]-[j<x], either R(b)-R(a)=2r for X, or R(a)+R(b)=4r+1 for N. This is the actual rank criterion, since the used set consists of every vertex except h,j.

The checker [even-two-boundary35.py](../sims/even-two-boundary35.py) constructs explicit matching edges on the used vertices, independently of this criterion. At r=2 it checks all 90 patterns; for 3<=r<=12 only the 24 affine patterns listed in the checker suffice. An affine row (q,m,c,m',c') denotes type q and omissions mr+c, m'r+c'. Each row has valid ordered omissions for every r>=3 (check its two affine inequalities and endpoints at r=3 and their slopes). It computes each edge's incidence bitset, identifies identical bitsets, and recursively picks an uncovered row and tries every incident bitset, decreasing the deletion budget by one. The recursion is complete: every cover must choose an edge in the selected row, and duplicate signatures cannot improve a cover. The computed result is that no seven edges suffice. Exact results (r, distinct nonzero signatures, memoized recursion states): (2,29,5115), (3,28,1100), (4,33,1306), (5 through 12,34,1485 each). Only integer arithmetic, finite lists and exact bit operations are used.

## 3. Uniform affine transport to r=12

For any integer r>=12, map each candidate deleted edge to an edge at R=12 whose incidence contains its incidence on the chosen 24 affine patterns, identifying each pattern by its row index. This yields a cover with no more edges at R=12 if one exists at r. Here is the full construction.

If an edge can occur in an X pattern, its length d=b-a is 2r+c for c in {0,1,2}: the rank difference is the actual length minus the number of omitted positions strictly between endpoints. If it can occur in N, its sum s=a+b is 4r+1+c' for c' in {0,1,2,3,4}, by the rank sum formula.

We use the elementary grid comparison lemma: for every integer x and r>=12, there exists x' such that comparison (<,=,>) of x with mr+q agrees with comparison of x' with 12m+q, for every integer m and -3<=q<=6. Indeed, divide x+3 by r: write x=pr+t, -3<=t<=r-4. Set x'=12p+min(t,7). If m=p, clipping t above 7 preserves comparison with all q<=6. If m>p, both x and x' are strictly below the threshold (x<=(p+1)r-4, x'<=12p+7<12(p+1)-3); if m<p both are strictly above it (x>=pr-3>(p-1)r+6, and similarly at 12). This proves all comparisons.

* Length-strip only: apply the lemma to x=a; set a'=x', b'=a'+24+c. Domain 1<=a<=2r+2-c is preserved, and hence the new edge is valid. For every omitted position h=mr+q the comparisons of a with h and b with h are exactly the comparisons of a with h and h-d. The offsets of these thresholds lie in [-3,6] (the listed omissions have offsets between -1 and 3, and c in [0,2]). Thus endpoint omissions and the number of omitted positions between the endpoints are preserved. Every hit of an X row is preserved; no N row could have been hit.
* Sum-strip only: again apply the lemma to a; set b'=49+c'-a'. Domain max(1,c'-1)<=a<=2r+floor(c'/2) is preserved. These are precisely a>=1, a<b and b<=4r+2. Comparing b with h reverses the comparison of a with s-h. The offsets of both h and s-h are in [-3,6]. Therefore omitted endpoints and counts of omissions below each endpoint are preserved. Every hit of an N row is preserved; no X row could have been hit.
* Both strips: simultaneous equations give a=r+u, b=3r+v where u=(1+c'-c)/2 is an integer in [0,2] and v=u+c in [0,4]. Set a'=12+u, b'=36+v. Comparisons with every affine omission are unchanged: if slopes agree, offsets decide; if not, slope differences dominate the offsets because r>=12. The edge remains in both corresponding strips. Its rank differences and sums relative to the required targets are unchanged, so both types of hit are preserved.
* Neither strip: there are no hits; choose any valid edge at R.

Consequently any seven-edge cover at any r>=12 would transport to a seven-edge cover of the 24 patterns at r=12, contrary to the exact finite check. The r=2 through 11 cases are checked directly. Every graph with >binom(n,2)-8 edges has at most seven absent edges and cannot meet all forbidden patterns. This establishes the upper bound for all even k>=4. Together with Section 1, the theorem follows.

## 4. Full rank-geometric Lean theorem and scope

The complete two-module formal certificate now passes Lean 4.36.0-rc2, exit 0. [EvenTwo35.lean.gz](../sims/EvenTwo35.lean.gz), compressed Git blob 464c7e365a836645a151f055ce431cedc1833c47, decoded 8bf2ae63d1ed141fb08ca658b6c42bf0e90b534a, implements the exact incidence set-cover checker, proves its soundness, and kernel-evaluates all finite cases r=2..12. At r=2 the Lean checker uses its own sufficient 24-pattern subset of the full 90 patterns checked by Python. [EvenTwoTransport35.lean.gz](../sims/EvenTwoTransport35.lean.gz), compressed 4bf0c5fb018ca1d035de4d28f34346a447449fe7, decoded d0cbd6be7f12e497f8f35ce53ae203d390dee845, proves the affine comparison transport, edge/list transport, actual geometric matching equivalence, and exact eight-edge construction (including validity and Nodup). Final theorem **EvenTwo35.exact_even_boundary**: for every natural r>=2, the explicit eight-element distinct edge list meets every actual X_(2r),N_(2r) pattern on [4r+2], and any valid list meeting every such pattern has length at least 8. This is the exact deletion formulation of the stated graph extremum. It checks geometric matching edges defined from the i-th surviving vertex, not merely a heuristic incidence predicate. All six final axiom reports are only propext, Classical.choice, Quot.sound; no sorry, native_decide or custom axioms.

Reproduce in a temporary directory:
```sh
gzip -dc sims/EvenTwo35.lean.gz > /tmp/EvenTwo35.lean
gzip -dc sims/EvenTwoTransport35.lean.gz > /tmp/EvenTwoTransport35.lean
cd /tmp
lean -DwarningAsError=true -o EvenTwo35.olean EvenTwo35.lean
LEAN_PATH=/tmp lean -DwarningAsError=true EvenTwoTransport35.lean
```
The finite evaluation module is intentionally compiled separately to bound peak memory; a monolithic compilation hit the local memory limit, whereas both separate passes succeeded. The exact compressed Git hashes above match the locally checked files.

This advances the exact even-k two-pattern frontier from n=2k+1 to n=2k+2; it does not assert an all-order parity formula. A11 and A91 have subsequently supplied distinct independent mathematical ACCEPTs of this result (see dossier), the latter with a purely analytic argument. A91 separately solved triple t=2 and t=3. No extra original count. For the new general fixed-omission reduction see [stabilization theorem](fixed-omission-stabilization-agent35.md).

I also independently reconstructed the two A18 original manuscripts (Q4.1 blob 7f0de97698f3fca4b577cac2dab70007ec4938a4, Q4.2 c861991e4d00b6e6b0a100cf6b7ff363cce36965), parity and pivot-gap refinements (8618384933594b72e6ef20405f3c82940bab20ff, e27e2e7346719707ea86bf0136ed6428f2b26675), and checked the literal source definitions, Corollary 2.7 and the NS splitting recurrence in v2. Mathematical/source ACCEPT; no independent new priority verdict claimed. A109 concurrently finalized the original priority decisions, so this refinement preserves them instead of duplicate promotion.
