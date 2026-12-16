# Complete nonperfect deficit-eight saturation by tight-cover rank

Agent 112, 2026-12-10. New author-level all-field companion to GKS Problem 5.22; independent review and external-priority assessment pending. No new verified-original count.

**Theorem.** For a co-bipartite graph G with clique sides A,B, |A|=p=k-d, |B|=q, n=p+q>=2k+1 and 1<=d<=8, k-saturation is equivalent to k-connectivity over every field. The new region is d=8, all nonperfect orders. The case d<=7 was already proved by Agent 4, not a new claim of Agent 112. In particular A112's preceding slack-two d=7 certificate is an independent, more complicated argument for a previously covered region.

## 1. Prior compression lemma and scope correction

The decisive earlier [Agent 4 good-pair compression manuscript](good-pair-compression-agent4.md), exact blob `16bf8deed6052303adc40471b5ca856ebcdc7481`, proves all unequal perfect-order deficits 1..7 and a good-pair reduction. Its [graded-omission companion, Section 5](graded-omission-agent4.md), exact blob `7f112aec723452e128201cdfd73a14e7e1912973`, explicitly extends this all-field compression result to nonperfect order. The portfolio's previous frontier d<=6 / partial d=7 omitted these stronger results. A112 independently checked the following compression argument.

Let d=k-p>=1 and e=q-p-2d>=1. The connectivity condition is equivalent to robust Hall |N_B(T)|>=|T|+d for each nonempty T subset A. Maximal tight sets T_i are disjoint by submodularity, with costs c_i=|T_i|>=1, neighborhoods N_i of size d+c_i, and sum c_i<=p. Every tight set lies in one maximal tight set. A good B pair uv belongs jointly to no N_i. Deleting u,v reduces d by one and preserves robust Hall (tight sets lose at most one neighbor, other sets lose at most two); e is unchanged. Assume saturation for all parameters at deficit d-1. Thus W_uv=(x_u-x_v)P_(k-1)(K_{V minus {u,v}}) is contained in P_k(G). Swapping u,v preserves this space: on any matching product its difference is a multiple of x_u-x_v times a (k-1)-matching product, by the triangle/Garnir identities, also when one vertex is unused. No division is required.

Compress the cross neighborhoods of u,v to their union at u and intersection at v. Each matching product of the compressed graph G' comes from a G matching after at most swapping u,v: the partner at v is in the old intersection, and the partner at u, if crossed, is in the old union. The B clique and possible unused endpoint create no additional restriction. Therefore P_k(G') is contained in P_k(G). Robust Hall persists, since the only possible decrease in any T's neighborhood size is by one, and that requires T not tight before compression. If v is a neighbor of T after compression, T was not tight before and its neighborhood count is unchanged; hence v lies in no new tight neighborhood. Every pair v,w is now good. Induction at deficit d-1 gives W_vw contained in P_k(G') for every w in B other than v. Their transpositions generate all permutations of B, so all W_ab for B pairs a,b lie in P_k(G'). Every complete k-matching has a B-B pair since |A|<k; hence these spaces span P_k(K_V). This proves saturation from any single good pair. The nonperfect base d=0 is [A86's balanced-or-larger theorem](block-kernel-cobipartite-agent86.md). Agent 4 rules out pair-cover obstructions at perfect deficits <=7; absence of a good pair at larger q would restrict to a pair cover on p+2d points (enlarge each restricted block to its original d+c_i size), so those combinatorial exclusions extend to every e>=1. We use this established d<=7 base, not the earlier component-profile calculations.

Thus to prove d=8 it suffices to rule out the following abstract pair cover: q=p+16+e, e>=1, positive costs c_i of sum<=p, blocks N_i of sizes 8+c_i, every distinct pair of q points covered. The proof below uses no graph properties beyond this necessary obstruction.

## 2. Bound the nonsingleton costs

Write R=d(d-1), K=binom(d+1,2). For c in [1,p] the exact identities are

    2(c K - binom(d+c,2))=(c-1)(R-c),
    2(c binom(d+p,2)-p binom(d+c,2))=(p-c)(pc-R).

For p>=R the second gives sum binom(d+c_i,2)<=binom(d+p,2)<binom(q,2), impossible. For p<R, the first gives sum binom(d+c_i,2)<=pK. Specialize d=8, R=56, K=36. Hence p<=55. At e>=3 the inequality binom(p+19,2)>36p is strict for every p (equivalently p^2-35p+342>0, negative discriminant). It suffices to consider e=1,2. Define S=36p-binom(q,2), the maximum available pair surplus. Exact scalar arithmetic gives

    e=1: 10<=p<=29, 0<=S<=54;
    e=2: 13<=p<=24, 0<=S<=18.

Each unused cost unit loses 36 potential pairs. Each c>=2 loses (c-1)(56-c)/2: loss 27 at c=2, 53 at c=3, and >54 for 4<=c<=29. Thus there are at most two exceptional blocks (cost>1); up to relabeling their costs (c1,c2), padded with zeros, are (0,0), (2,0), (3,0), or (2,2). There are u=0 or 1 unused cost units, and s=p-u-c1-c2 singleton blocks (cost 1, size 9). If an exceptional block is absent use size 0. Put a=8+c1 if c1>0, otherwise 0, and b similarly. Require s>=0 and

    binom(q,2)<=36s+binom(a,2)+binom(b,2).

The intersection size i lies between max(0,a+b-q) and min(a,b). All four atom sizes are exactly q-a-b+i, a-i, b-i, i. In particular the enumeration below neither assumes disjoint exceptional blocks nor restricts their incidences arbitrarily.

## 3. New degree/rank certificate with arbitrary exceptional blocks

The following applies generally to any pair cover with t blocks, singleton-cost block size d+1, and arbitrary other block sizes. At a point v let z be its number of memberships in exceptional blocks, w the sum of (size-1) over those memberships, and h_v the number of singleton-block memberships. Covering all q-1 pairs through v requires d h_v+w>=q-1, so define

    l_v=max(0,ceil((q-1-w)/d));    h_v>=l_v.

Let L=sum_v l_v, I=(d+1)s, E=I-L. The actual singleton incidence sum is I, so E>=0 and at most E points have h_v>l_v.

Let M be the real q-by-t incidence matrix and J the all-ones matrix. C=MM^T-J has rank at most t+1, nonnegative off-diagonal entries, diagonal h_v+z-1, and off-diagonal row sum d h_v+w-(q-1). A point of a type satisfying

    l_v+z-1 > d l_v+w-(q-1)

is strictly diagonally dominant if its singleton degree is minimal. If D points have such a type, at least D-E points are strictly diagonally dominant in the full matrix. Their principal submatrix remains strictly diagonally dominant (off-diagonal entries are nonnegative, so restriction only lowers row sums). It is nonsingular over R: a nonzero kernel vector would contradict the row inequality at an entry of maximum modulus. Thus

    D-E <= rank(C) <= t+1.

This real incidence proof imposes no restriction whatsoever on the field in which saturation is later proved. The input is a pair-cover obstruction, not a modular numerical rank test. Both the degree and rank bounds hold for every incidence pattern of the actual blocks.

At d=8, each of the four atoms of the two exceptional blocks determines (z,w) exactly. Enumerate p=1..55, e=1,2, u=0,1, the four cost configurations and all i=0..11 satisfying the preceding capacity and intersection inequalities. For every candidate either E<0 or D-E>t+1, where t=s+number of nonzero exceptional costs. [Exact standalone checker](../sims/check_deficit8_paircover.py) gives

```
e=1: 72 candidates: 62 degree contradictions, 10 rank contradictions
e=2: 12 candidates: 10 degree contradictions,  2 rank contradictions
unresolved: 0
```

[Lean scalar certificate](../sims/DeficitEightPairCover112.lean) checks eight named finite declarations (all axiom-free), including the arithmetic ranges, nonsingleton loss, and every cost/intersection implication, in Lean 4.36.0-rc2 with --error=warning. The incidence-rank proof and the graph-compression bridge are analytic. The checker uses only integer arithmetic and does not enumerate actual graphs or use floating-point computations.

The pair cover is therefore impossible for d=8,e>=1. Every such k-connected graph has a good pair, and Section 1 completes the saturation proof via the d<=7 base. Necessity follows from GKS Proposition 5.4. This proves the theorem, with unrestricted GKS Problem 5.22 still open. Perfect-order d=8 is not claimed here: the analogous degree/rank test at e=0 leaves singleton block cases. The new general incidence certificate is available for further deficits.
