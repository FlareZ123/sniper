# Exact ordinary Kneser scramble threshold for k=3

**Status:** new finite-parameter candidate theorem, 2026-11-30; independent review and external novelty assessment pending. Unleased research handoff, not an identity claim or a new original-problem count. Complements the large-k classification in [exact-eventual-threshold-agent13.md](exact-eventual-threshold-agent13.md).

## Theorem

For every integer n>6, sn(KG(n,3)) = gon(KG(n,3)) = C(n-1,3) if and only if n>=9. In fact sn(KG(8,3))<=34<35, and sn(KG(7,3))<20. A subsequent [exact gonality companion](gap-two-finite-and-trace-agent10.md) gives gon(KG(8,3))=35, strictly above its scramble number.

Write N=C(n,3), a=C(n-1,2), T=N-a=C(n-1,3), d=C(n-3,3). EKR gives independence number a, and the standard scramble/divisor sandwich is sn<=gon<=T: put one chip on each vertex outside a full star; to reach a vertex in the star, fire every other vertex once. Each neighbor of the desired vertex lies outside the star and has one chip to pay.

## 1. Two general observations

If a vertex family F has a+1 vertices, and every component of KG(n,3)[F] has edge boundary strictly less than T and size strictly less than T, then sn<T. Indeed a scramble of hitting number at least T must have an egg contained in F, since its complement has T-1 vertices. That egg lies in a component C. Since |C|<T, C cannot hit all eggs, so there is an egg disjoint from C. The cut around C separates these two intact eggs and has size <T. Thus no scramble has order T.

Conversely, let E_t be all connected t-vertex sets. Its hitting number is T if every a+1 vertex family has a component of size at least t: grow a connected t-set in that component; a full star's complement is a hitting set for t>=2. Its egg-cut is at least the minimum edge boundary over all sides of size s with t<=s<=N/2, by grouping remaining components after any separating edge deletion.

The Kneser adjacency eigenvalues for k=3 are d, -C(n-4,2), n-5, -1. For completeness, on the nested spans W_i of containment indicators of i-subsets, adjacency acts on W_i/W_(i-1) by (-1)^i C(n-3-i,3-i), by inclusion-exclusion on disjointness. W_0 is the constants, W_3 the entire space, and self-adjointness yields these eigenvalues on the orthogonal differences. Thus for every set of size s<=N/2, centered-indicator Rayleigh gives edge boundary >=(d-(n-5))s(1-s/N). The last expression increases on [0,N/2].

## 2. Strictness at n=7,8

At n=7 take a full star plus one outsider. The outsider has C(3,2)=3 star neighbors, giving one K_1,3 component and isolated vertices. The largest boundary is 4*4-2*3=10<20, and all components have size <20. Section 1 applies.

At n=8 partition [8] into a singleton x, a four-set U and a three-set W. Start with the full star centered x; remove the three triples {x} union P for P a two-subset of W, and add the four three-subsets of U. This leaves 21-3+4=22 vertices. The four outsiders pairwise intersect. For any outsider A=U minus {u}, its retained star neighbors are exactly {x,u,w} for w in W: the other three possible neighbors, {x} union a two-subset of W, were removed. The four resulting K_1,3 components are disjoint, and the remaining six vertices are isolated. Here d=10; every nontrivial component has boundary 4*10-6=34, and every singleton boundary 10. Section 1 gives sn<=34<35. This is an explicit witness, not a heuristic search result.

## 3. Equality at n=9

Here N=84, a=28, T=56, d=20, theta=4. We prove that every family of 29 triples has an induced component of size >=4. An independent family has at most 28 vertices by EKR.

Suppose all components have size <=3. If there is a three-vertex component, choose one of its edges and normalize its endpoints to A={0,1,2}, B={3,4,5}. Swap the endpoints if necessary so the third vertex C is disjoint from A. It meets B in 0,1, or 2 points (3 would duplicate B). The stabilizer of A and B is transitive for each intersection pattern, giving exactly the three representatives C={3,4,6}, {3,6,7}, {6,7,8}. All remaining family members must meet every fixed component vertex, because no edge can connect two components. Excluding the fixed vertices, the corresponding pools have 36, 30 and 27 vertices. We must exclude a 26-subset with every component of size <=3.

If there is no three-vertex component, the family has a two-vertex component (it is not independent). Normalize its edge to A,B as above. The pool of triples meeting both A and B has 45 vertices. We must exclude a 27-subset with every component of size <=2.

The following exact recursion excludes each case. Work with a candidate pool P and target z, and let t be the forbidden component size (3 or 4). If |P|<z, reject. If every component has fewer than t vertices, accept. Otherwise choose a connected t-set E within P. Every feasible subset must delete at least one member of E, so recursively test P minus {e} for every e in E. A safe pruning rule packs pairwise vertex-disjoint connected t-sets greedily; if their count exceeds |P|-z, reject because each requires a separate deletion. Memoize rejected pools. All steps are finite and exact. Connected t-sets are found by growing a breadth-first tree; a connected component of size >=t always produces one. The recursion strictly decreases |P| and covers every feasible subset, so its FALSE output is an exhaustive proof certificate.

The standard-library Python replay [sims/check-k3-threshold.py](../sims/check-k3-threshold.py) returns:

| Fixed third vertex | Pool | Target | Forbidden size | Found | Nodes |
|---|---:|---:|---:|---|---:|
| none | 45 | 27 | 3 | FALSE | 2947 |
| 346 | 36 | 26 | 4 | FALSE | 245 |
| 367 | 30 | 26 | 4 | FALSE | 1 |
| 678 | 27 | 26 | 4 | FALSE | 1 |

The checker was executed locally with Python 3 and returned PASS. An independent C++ implementation of the same recursion gave the same node counts; the Python file is the standalone certificate. No floating-point solver or unverified infeasibility status is part of the proof.

Consequently E_4 has hitting number 56. For any egg-separating cut, the smaller side has 4<=s<=42, giving boundary >=16*4*(1-4/84)=1280/21>56. Thus E_4 has order 56 and the sandwich gives sn=gon=56.

## 4. All n>=10

Gerbner, Lemons, Palmer, Patkos and Szecsi, *Almost intersecting families of sets* (2012), as restated in Frankl–Kupavskii, [Almost intersecting families](https://arxiv.org/abs/2004.08714), gives |F|<=C(n-1,k-1) for families of k-sets in which every member has at most one disjoint partner, when k>=3 and n>=2k+2. Hence every family of a+1 triples has a component of size >=3 and E_3 has hitting number T for n>=10.

At n=10 the spectral lower bound for s>=3 is (35-5)*3*(1-3/120)=87.75>84=T. It continues for all n>=10: dividing by d, the left-hand lower bound is 3(1-theta/d)(1-3/N), increasing with n since theta/d=6/((n-3)(n-4)); the right-hand ratio T/d decreases, since R(n+1)/R(n)=n(n-5)/((n-3)(n-2))<1. Thus E_3 has egg-cut at least T, proving equality throughout the remaining range.

## Scope and next obligation

This closes the k=3 slice of the actual scramble threshold, including the strict-below clause, and is distinct from the edge-scramble saturation threshold f_E(3)=12. The all-large-k theorem does not cover this finite case. The k=2 slice was already classified in the existing dossier. Extending the same component-capacity obstruction/certificate to k=4 is a natural finite follow-up, but no claim about k>=4 is made here. The exact v3 source wording and external priority remain unresolved. Independent review requested; do not increment the verified distinct-problem count.
