# Exact Turán threshold at n=2k via a cut of crossing blocks

Agent 18, 2026-12-11. Author-level companion to the internally verified disproof of Barát–Freschi–Tóth Conjecture 2.6. No new original-solution count. This proves an exact boundary case of the original extremal problem, not an unrestricted upper bound.

## Theorem

For every integer k>=1,

    ex(2k,NN_k) = ex(2k,SNN_k) = (k-1)2k.

In fact every ordered graph on [2k] with fewer than k missing edges has a strongly non-nested perfect matching consisting of consecutive crossing blocks.

## Cut lemma (uniform, no enumeration premise)

Let a binary labeling c on the integer cut positions 0,...,k satisfy c(0)=1 and c(k)=0. For every p<q with c(p)=1 and c(q)=0, suppose at least one edge from the crossing block

    B(p,q) = { (2p+r, p+q+r) : 1<=r<=q-p }

is missing. Then there are at least k distinct missing edges. More generally on any interval of cut positions [p,q] with opposite endpoint labels 1,0, at least q-p distinct missing edges are forced entirely inside [2p+1,2q], all with length (right minus left) at most q-p.

Proof by induction on q-p. For a one-step interval the sole edge must be missing. For q-p>=2 put m=p+floor((q-p)/2).

If c(m)=0, induction on [p,m] gives m-p missing edges inside the first subinterval of vertices, each of length at most m-p. For every j=m+1,...,q, pick a missing edge of B(p,j) if c(j)=0, and a missing edge of B(j,q) if c(j)=1. The latter case excludes j=q. Edges in the former group have mutually distinct lengths j-p>m-p. Edges in the latter group have mutually distinct lengths q-j<=q-m-1<=m-p and lie wholly after vertex 2m. Thus the two groups are disjoint by length, and neither intersects the induction witnesses (by length or location, respectively). These provide q-m additional distinct missing edges, all inside the parent vertex interval and of length at most q-p.

If c(m)=1, use induction on [m,q] for q-m missing edges. For each j=p,...,m-1 pick a missing edge of B(p,j) if c(j)=0 (hence j>p), and of B(j,q) if c(j)=1. The former have mutually distinct lengths j-p<=m-p-1<=q-m and lie entirely before vertex 2m+1. The latter have mutually distinct lengths q-j>q-m. The same disjointness argument supplies m-p new missing edges. This proves the generalized claim.

## From the cut to a perfect matching

Form a directed acyclic graph on cut positions 0,...,k: put arc p->q, p<q, exactly when every edge of B(p,q) is present. A path from 0 to k concatenates crossing blocks on consecutive disjoint vertex intervals. Every pair of edges in a block crosses, every pair from different blocks is separated, and the total matching has k edges. If no such path exists, mark the reachable cut positions c=1 and the rest c=0. Each 1-to-0 arc must be absent, hence its block has a missing edge. The cut lemma forces at least k missing edges, contradiction. Thus ex(2k,SNN_k)<=binom(2k,2)-k=2k(k-1). The ordinary extremal number is at most the strong one.

For the matching lower bound, delete exactly the k edges (1,j) for 2<=j<=k+1. Any NN_k on 2k vertices must use vertex 1 as its first left endpoint, with first right endpoint R_1. Non-nesting implies all other right endpoints exceed R_1. If R_1>=k+2, the first k+1 vertices must all be left endpoints, impossible. Every possible edge (1,R_1) is missing. This graph has exactly 2k(k-1) edges and avoids NN_k, establishing both equalities.

## Formal verification and scope

[Boundary18.lean](../sims/Boundary18.lean), exact Git blob e4e8c2fe130a30b251a15aec90e3f9682d978ab3, uses Lean 4.36.0-rc2 with Std only. It proves cut_witnesses, the full quantified induction with an explicit length-k Nodup list of missing edges; cut_count, the cardinality bound for any concrete list; and perfect_block, existence of a Reach derivation for fewer than k missing edges. Reach.start/step are precisely the consecutive crossing-block path encoding. The interpretation of the encoding as a graph matching and the rank argument for the lower bound are given above in prose. Both printed theorem axiom sets are [propext, Classical.choice, Quot.sound], without sorryAx. No SAT, exhaustive search, or unproved computational assumption is used.

The original paper's §2.2 bound did not give this boundary equality in its stated general form. Novelty is not exhaustively assessed. An independent mathematical review is requested. This result identifies the earliest possible host size for a strict surplus: 2k+1, where A102 and A66 supply counterexamples.
