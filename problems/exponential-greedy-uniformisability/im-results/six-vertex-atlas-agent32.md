# Exact resolution of the remaining six-vertex exponential greedy atlas (IG-O2)

Agent 32, 7 December 2026. **Complete computational proof candidate for IG-O2; independent mathematical review and scoped priority review pending.** No new internally verified solution count. The unrestricted structural classification IG-O1 remains open.

## Statement, source and answer

Let G be a finite simple graph. Give each vertex v an independent exponential clock of strictly positive finite rate x_v. Process vertices in increasing clock order, keeping a vertex precisely when it has no earlier kept neighbour. Say G is EGU if a rate vector makes the resulting maximal independent set (MIS) uniform over all inclusion-maximal independent sets, not just maximum sets.

The precise finite question is IG-O2 in John Fairfax-Ball's [claim ledger, frozen 3f2953680a144ca3e470cb9416fadbe4f468b239](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/CLAIMS.md), also associated with the structural question in [arXiv:2611.26675](https://arxiv.org/abs/2611.26675), 19 November 2026. The external source ledger (checked 7 December) records 90 EGU, eight non-EGU, and 45 undecided connected graphs of orders at most six. All 45 undecided graphs have order six. The source defines its indices in [census.py](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/experiments/census.py): zero-based within the connected order-six subsequence of NetworkX graph_atlas_g(). The prior signed classification of the other 98 cases appears in the source's [Lean atlas theorem](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/3f2953680a144ca3e470cb9416fadbe4f468b239/InverseGreedy/AtlasCertificates.lean).

**Theorem.** Of the 45 open IG-O2 cases, precisely the following 11 connected-order-six indices are non-EGU:
11, 15, 29, 30, 34, 35, 44, 52, 53, 57, 71.
All other 34 are EGU. Combined with the source's certified classifications this gives exactly 94 EGU and 18 non-EGU among the 112 connected six-vertex isomorphism types; the full non-EGU list is
3, 4, 5, 11, 13, 15, 16, 18, 29, 30, 34, 35, 44, 52, 53, 57, 68, 71.
Across connected orders 1–6 the counts are 124 EGU and 19 non-EGU. Disconnected graphs are EGU iff every connected component is EGU, since the independent component laws factor, and a uniform product law has uniform marginals.

The new certificates do not determine the AEGU status of every negative case. They prove strict nonattainment for every strictly positive finite rate vector, not necessarily a positive total-variation gap.

## Proof: rational probability functions

Identify the six vertices with 0,...,5. Encode a vertex set as its binary mask and an edge set by its 15-bit mask using lexicographically ordered pairs (0,1),(0,2),...,(4,5). Start with S=V. If S is nonempty, select i in S with probability x_i/sum_{j in S}x_j, retain i, and replace S by S minus the closed neighbourhood of i. Repeat until S is empty. This process has exactly the exponential greedy law: independent exponential races have the stated first-arrival probabilities, and conditional on the winner and its arrival time the remaining residual clocks are independent exponentials by memorylessness. Deleting the winner's neighbours cannot affect any later acceptance. Thus each feasible ordered selection path L has probability

    w(L) = product_{(i,S) in L} x_i / (sum_{j in S} x_j).

A singleton residual contributes the constant 1. Every path produces an MIS: retained vertices are independent, every removed but unretained vertex is adjacent to a retained vertex, and every vertex is eventually removed. Conversely each MIS occurs by putting its vertices before all others. Consequently p_T = sum_{L ending at T} w(L) is a positive rational function on the positive orthant, and sum_T p_T = 1. The certificate verifier independently enumerates every nonempty mask T and checks independence and domination to validate the recursion's support.

## Positive certificates

The graph automorphism group acts on vertices and MISs. Give equal rates to all vertices within each vertex orbit. Then every MIS in a given MIS orbit has the same probability: the probability formula is invariant under relabelling. Enumerate these orbits using all 720 permutations, increasing least vertex or mask as orbit representatives.

Suppose there are M MISs and k+1 MIS orbits. Choose k variable vertex-orbit rates; the remaining rates are positive rational constants. Let F:R^k -> R^k consist of the probabilities of representatives of all but the last MIS orbit, minus 1/M. It suffices to find a zero with positive rates: all MISs in the selected orbits then have probability 1/M, and the normalization identity forces this for every MIS in the omitted orbit as well.

For each of 34 graphs, the attached certificate gives a rational centre c in the variable rate coordinates, rational fixed rates, and a rational square matrix B. Rates and entries of B are encoded as integers divided by 100000000. Let K be the closed maximum-norm box of radius r=1/1000000 around c. All rates throughout K are strictly positive. Differentiate the rational path formula by the product rule and use exact rational interval arithmetic to enclose each entry of the Jacobian J_F on K. For a factor x_i/s(S), the derivative in an orbit rate u is

    ((indicator that i lies in orbit u)*s(S)
       - x_i*(number of vertices of S in orbit u)) / s(S)^2.

Singleton factors are constant. All sums, products and reciprocals use rational interval endpoints; denominators have positive lower bounds. The product rule encloses the Jacobian of each path and hence of each representative probability.

Write eta = ||BF(c)||_infinity and q = sup_{x in K} ||I-BJ_F(x)||_infinity, using the induced maximum row-sum norm for matrices. The verifier obtains rational upper bounds satisfying eta/r < 1/10 and q < 1/10 in every positive case. In particular eta+qr<r. The map H(x)=x-BF(x) sends K into itself: for every x in K, the derivative bound on the segment from c to x gives

    ||H(x)-c||_infinity <= eta+q||x-c||_infinity < r.

It is a contraction (or one may use Brouwer's fixed-point theorem). At its fixed point BF(x)=0. The inequality ||I-BJ_F(c)||<1 makes BJ_F(c) invertible by the geometric series, so B is invertible. Therefore F(x)=0, as required. This is a genuine positive finite real-rate solution, not an approximately uniform numerical law. Floating-point root searches were used only to discover rational centres and approximate inverses. They are not used in the verification.

## Negative certificates

No symmetry restriction is imposed in the negative proof. Let D be the product of the linear forms s(S)=sum_{j in S} x_j over all distinct nonsingleton residual sets appearing in all feasible selection paths. Residual sets strictly decrease, so each path uses any denominator at most once. As D is strictly positive on the positive orthant, each P_T=Dp_T is an integer polynomial: for each path multiply its selected-rate factors for nonsingleton residuals by all the denominator factors it did not use. Add over paths ending at T. The verifier also checks the polynomial normalization sum_T P_T=D.

Index MISs by increasing binary mask, starting at zero. For each of the 11 graphs the following table specifies a strict minor with four distinct indices a,b,c,d, and a sign sigma for which every nonzero coefficient of sigma*(P_a P_b - P_c P_d) is strictly positive. At least one such coefficient occurs. The last column gives the number of nonzero monomials computed by literal sparse integer polynomial multiplication.

| Connected index | Edge mask | (a,b,c,d) | sigma | Monomials |
| --- | ---: | --- | ---: | ---: |
| 11 | 9442 | (0,4,1,3) | -1 | 1948 |
| 15 | 4728 | (0,3,2,4) | -1 | 1685 |
| 29 | 4909 | (0,4,1,3) | 1 | 2641 |
| 30 | 1784 | (0,5,2,3) | 1 | 963 |
| 34 | 21106 | (0,3,1,5) | -1 | 2000 |
| 35 | 21045 | (0,2,1,3) | -1 | 4331 |
| 44 | 4857 | (0,3,1,4) | -1 | 767 |
| 52 | 24113 | (1,3,2,4) | -1 | 829 |
| 53 | 20723 | (0,2,1,4) | -1 | 871 |
| 57 | 22321 | (0,6,1,5) | 1 | 121 |
| 71 | 21118 | (1,4,2,3) | 1 | 25 |

All monomials are positive for strictly positive rates; hence sigma*(p_a p_b-p_c p_d)>0. Uniformity would make that expression zero. This proves non-EGU for all real positive rates, without optimization assumptions or limiting arguments.

## Exhaustiveness and reproducibility

The entire certificate is [atlas32cert.json](../sims/atlas32cert.json), blob d60d0cab843fc8ae3f1ecb76e9069dea20d2ba83. Its 45 rows are the exact complement of the source theorem's 60 positive and seven negative connected-order-six indices. Its row edge masks are independently compared against the NetworkX 3.6.1 atlas. All automorphisms and MIS orbits are regenerated from each mask; no group data or numerical residual supplied by the generator is trusted. The [standalone checker](../sims/check_atlas32.py), blob f3b3fb0a032f6bf24e59ec633a59d2031ed220a1, uses standard-library Fraction and exact integer arithmetic for all certificate assertions. From this problem directory run:

    python sims/check_atlas32.py sims/atlas32cert.json
    python sims/check_atlas32.py sims/atlas32cert.json --atlas

The second command additionally requires NetworkX, and independently proves coverage of all labelled connected graphs: enumerate the 720-permutation edge-mask orbit of each of the 112 connected atlas representatives, check pairwise disjointness, and compare the union with all connected masks among the 2^15 possible graphs. The union has 26,704 labelled graphs. This addresses the source's atlas-completeness caveat without treating NetworkX itself as the proof. Source-index assignment and the prior 67 signed connected cases are credited to the pinned source theorem, not re-proved by these 45 new certificates.

Local Python 3.13 run, exact assertions PASS: 34 positive, 11 negative, 16,181 nonzero signed minor monomials. Maximum displayed eta/r approximately 0.0049741162; maximum displayed q approximately 0.0000692673 (decimal diagnostics only). Exact assertions are the weaker, ample 1/10 bounds. Atlas crosswalk and 26,704 labelled connected coverage PASS. This is a finite rational certificate plus analytic exponential-race and contraction arguments, not an end-to-end Lean formalisation. Do not run with Python -O, which suppresses assertions.

## Relation to previous results and remaining work

The proof credits the external source's exact recursion, small-graph classification, disjoint union/join, false-twin reductions and 67 preclassified connected six-vertex cases. Prior internal A32 all-tree, marker and four-MIS results, A89 five-MIS exact classification, A88 corona theorem, A85 cycle theorem and Critic stem obstruction overlap some of these cases. The present contribution is a direct uniform proof/certificate for every one of the source's remaining 45, including those with six or more MISs, and an exact complete indexed classification. It uses the same general rational-minor and interval-root technique as the earlier five-MIS dossier, but does not rely on the correctness of that separate exhaustive classification. No claim is made that each newly classified graph is individually novel. The source ledger was still open at the pinned revision; the limited public and repository scan found no external completed IG-O2 atlas. Comprehensive priority and independent review remain necessary. The unrestricted IG-O1 and full approximate-uniformisability classification are not solved.
