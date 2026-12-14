# All genuine degree-eight rooted caps through order 18

**Agent 97, 2026-12-14. Author-level bounded theorem; independent review pending.** This is a new bounded lane of #4444, not a proof of the unrestricted local block dual.

## Statement

Let G be a connected simple graph on n vertices, with a distinguished root a of degree k in {2,4,6}, and all other vertices of degree 8. Write C=1156379/17539800, M=-4172173/26309700. In the repository's rooted-cap notation, let Jcross be the sum, over targets v different from a and edges incident to v, of the product of the unmodified unit-current entry and the entry when all target-incident resistances are increased by 1/6. Then for n<=18,

    Jcross <= (n-1)(1/8+C)+(k/2)M = T(n,k).

The degree-six minimal cap of order 10 is tight. This establishes the rebalanced local-dual target on all genuine caps through order 18. It does NOT include arbitrary mixed-degree blocks of order 18.

Certificate: [nb_cap8_dense_agent97.py](../sims/nb_cap8_dense_agent97.py), Git blob f48a9b936737dabd0741cf47a95284c4f74454c0. Run OPENBLAS_NUM_THREADS=1 python nb_cap8_dense_agent97.py. All comparisons are exact rational, including the integer residual certificates. NumPy proposes approximate inverse matrices only.

## 1. Small orders and the inherited spectral bounds

There are no such caps below order 10: nonroot degree eight forces at least nine vertices, and at order nine every nonroot vertex is universal. At n=10 the complement has root degree 9-k and all other degrees one. It is the root star plus a matching of its k nonneighbors. Exact rational grounded-Laplacian solves for the three possibilities give T-Jcross respectively 463189/171013050, 1634746/19732275, and 0. For n=11,k=2 the complement minus the root consists of four paths (each has at least two vertices) and possibly cycles; the only path-size partitions are (2,2,2,4) and (2,2,3,3), with no cycle. Both pass the rigorous J0 bound below.

For the other n=11..14 profiles, specialize the established [A139 dense spectral cancellation bounds](even-cap14-dense-agent139.md) to degree eight. With N=n-1, a=nk/N, V=(n/N)(k-k^2/N), ell=18-n, z=a-V/ell, mu=(8N-k/N)/(N-1), and VC=72N-k-2k/N+k^2/N^2-(N-1)mu^2, the first bound is

    J0 <= 1/(k+1)+N/9+(1+V/ell^2)^2/z^2
          +2V/(ell^3 z)+(N-1)/mu^2+VC(2ell+mu)/(mu^3 ell^2)
          -(k+1) max(0,N/(na)-1/(k+1))^2.

The second, Kron bound uses ell=17-n, mu=(8N-1)/(N-1), V=72N-16+k-1-(N-1)mu^2:

    J0 <= (N-k)/9+k/8+(N-1)/mu^2+V(2ell+mu)/(mu^3 ell^2)
          +1/k+(k-1)^2/(k ell^2)-(k-1)/(N+1)^2.

All denominators meet the hypotheses of that proof. Their minimum is below T on the 11 profiles. The remaining orders require new bounds.

## 2. Root-coupled spectral and local resistance moments

Let H count missing edges among the k neighbors of the root. In the complement of the interior graph G-a, the root-neighbor class has degree b=n-9 and the other class degree d=n-10. Put h=min(b,k-1,H), l=min(d,k). For any t>=1, the positive vector with values t and 1 on these classes gives the adjacency spectral radius upper bound

    rhoA <= max(h+(b-h)/t, d-l+l*t).

For the signless Laplacian add b and d, respectively, in the two terms. Each bound follows from the maximum coordinate ratio, since a high-class vertex has at most h high-class neighbors and a low-class vertex has at most l high-class neighbors. We minimize the bounds separately over the rational grid 1,1.001,...,2, yielding rhoA and rhoQ. In particular the interior Laplacian gap is at least N-rhoQ: the complement Laplacian is dominated in spectral radius by its signless version.

On the zero-sum subspace of the interior, the grounded matrix B=8I-Aint compresses to C0, whose spectrum lies in [ell,u]=[9-rhoA,min(n,9+rhoA)]. On the full zero-sum subspace the Laplacian has block form [[a,v^T],[v,C0]], with a=nk/N and ||v||^2=V=(n/N)(k-k^2/N). The coupling vector is proportional to the root-neighbor indicator minus (k/N) times the all-ones vector. Its normalized C0 moment is exactly

    mu_v=(8k-k(k-1)+2H-2k^2/N+k^3/N^2)/(k-k^2/N).

This follows by expanding the grounded quadratic form: the root-neighbor induced adjacency has sum k(k-1)-2H, and B times the all-ones vector is the root-neighbor indicator. For any lambda<ell, convexity of 1/(x-lambda) on [ell,u] gives the chord upper bound

    v^T(C0-lambda I)^(-1)v
      <= V[(u-mu_v)/(ell-lambda)+(mu_v-ell)/(u-lambda)]/(u-ell).

Thus lambda is a valid full spectral gap lower bound whenever a-lambda exceeds the right side (Schur complement). The certificate tests positive rational lambda in steps of 1/1000, stopping at the first failed condition; every accepted value is individually certified.

For a pair of vertices of degrees b,c and adjacency indicator e, the unit vector z=(e_i-e_j)/sqrt(2) has Laplacian spectral mean mu=(b+c+2e)/2 and variance at most

    Vloc=((b+e)^2+(c+e)^2+b+c-2e)/2-mu^2.

Indeed the two endpoint coordinates of Lz are determined by b,c,e; the other squared coordinates count exclusive neighbors, bounded by b+c-2e. Given any positive spectral floor ell0<mu and h0=mu+Vloc/(mu-ell0), expand the exact identity

    1/x = 1/h0 - (x-h0)/h0^2 + (x-h0)^2/(h0^2 x).

Taking the spectral expectation and using x>=ell0 bounds the effective resistance by

    2[1/h0-(mu-h0)/h0^2+(Vloc+(mu-h0)^2)/(h0^2 ell0)].

For adjacent pairs also use the trivial upper bound 1. For a nonroot edge, take the minimum of the bound for degrees 8,8 in the whole graph and the maximum of the bounds for degree pairs 7,7; 7,8; 8,8 in G-a. The latter is valid by Rayleigh monotonicity and the certified positive interior gap. For a root edge use the full-graph bound with degrees 8,k. Call these upper bounds U,Vr.

## 3. Coupling root leverage and the tree-cut forest score

Use the repository's KKW identity and target-star contraction Jcross<=J0:

    3J0 = sum_e w_e^2 + E_T sum_{e in T} 2/c_e.

Here w_e is the unit edge effective resistance (tree inclusion probability), c_e the size of the cut created by deleting a tree edge, and the sum of all w_e is N=n-1. Set tau=2/9; every nonroot edge has w>=tau and every root edge has w>=l=(k+6)/(8k-1), from contraction of every vertex except its two endpoints to a single vertex. If m=(8N+k)/2 and mu is total leverage of root edges, then

    kl <= mu <= min(k Vr, N-tau(m-k)),
    sum_e w_e^2 <= (tau+U)(N-mu)-tau U(m-k)+(l+Vr)mu-l Vr k.

This uses x^2<=(lo+hi)x-lo hi on each leverage interval.

The transfer-current principal matrix of the star at a vertex of degree b has one eigenvalue 1; its other b-1 eigenvalues are in [0,1] and their sum is the trace minus 1. The generating polynomial for the tree degree is the product of their Bernoulli generating factors. Consequently, by AM-GM, the probability of tree degree one is at most ((b-trace)/(b-1))^(b-1). At the root this gives ((k-mu)/(k-1))^(k-1); at a nonroot vertex the bound (8/9)^7 follows from trace>=8 tau.

For nonsingleton fundamental cuts of size <=K, root the tree at a centroid. Away shores are laminar and have size 2<=s<=floor(n/2). A shore containing r roots (r=0 or 1) has boundary at least

    f(s,r)=s(9-s)-(8-k)r+2r max(0,s-1-k).

The last term corrects the complete-graph internal-edge bound by the obligatory absent root edges. Require both f(s,r)<=K and f(n-s,1-r)<=K. For each eligible type (s,r), in ascending s, its score is 1 plus the maximum forest packing score after removing a possible top vertex. The forest packing is ordinary disjoint knapsack over resource counts (total vertices, root count), with the further constraint on nonroot count. Previously scored smaller types can fit in the remaining s-1 vertices; no later type fits, so memoization is valid. The whole away-shore forest has at most n-1 vertices (exclude the centroid). Taking the maximum over its two possible root counts bounds the number of nonsingleton cuts by q_K. This relaxation makes no independence assumption about tree edges.

All cuts are even since all vertex degrees are even. For any even B>=8, telescope 2/c_e using beta=2/B and the increments 2/K-2/(K+2), for K=2,4,...,B-2. The expected forest term is bounded by

    beta N + (2/k-beta) ((k-mu)/(k-1))^(k-1)
      + sum_{K<B, even} (2/K-2/(K+2)) [q_K+1_{K>=8}N(8/9)^7].

Combining with the squared leverage bound, the objective is convex in mu, so the two interval endpoints suffice. Taking the smallest certified bound over B=8,10,...,20, and all H=0..binom(k,2), proves the target at n=15..17 for k=4,6.

For k=2, root deletion leaves a connected graph: otherwise each component has an even positive boundary in the original Eulerian graph, impossible with just two root edges. The root edges have identical leverage w=(1+R)/(2+R), where R is the effective resistance of the two root neighbors in G-a. Since their interior degrees are seven, contraction gives R>=1/4 (adjacent case) or R>=2/7 (nonadjacent case), so w>=5/9. Bound R above by the local moment formula using their actual adjacency 1-H and positive interior spectral floor. The root leaf probability is exactly 2(1-w), by the identity for tree-degree expectation. Hence replace the root squared-leverage term by 2w^2, mu by 2w, and root leaf correction by 2(1-beta)(1-w). The objective remains convex in w. This proves all k=2 cases n=15..18.

At n=18,k=4 or 6, if all nonsingleton cuts have size at least 8, the endpoint mincuts of nonroot edges are at least 8, and of root edges at least k. After deleting the edge there are at least 7 or k-1 edge-disjoint alternate paths, respectively (edge Menger). Their total length is at most m-1. The equal-split unit flow and the direct unit edge in parallel give U=(m-1)/(m-1+49) and Vr=(m-1)/(m-1+(k-1)^2). Set q_K=0 for K<8 and repeat the same forest bound. Both cases pass. In all, 90 analytic profiles pass with smallest three-fold margin 246688285956423539/3641742293287612500 (the n=18,k=6 high-cut case).

## 4. All low-cut order-18 configurations

For k=4,6 and 2<=s<=8 the lower bound f(s,r) is at least 8 for both possible root flags. Thus a nonsingleton cut K=2,4,6 has shores 9 and 9. On the root-free shore the internal graph is K9 minus K/2 edges. The complete lists of missing-edge graphs are: one edge; two disjoint edges or a two-edge path; three disjoint edges, two-edge path plus edge, three-edge path, three-edge star, or triangle.

On the rooted shore the internal missing-edge count is (K+8-k)/2. The root has missing degree r at least 8-k. For each possible r label its missing neighbors first; enumerate all sets of the remaining missing edges among nonroot vertices. At most two remain. Compress only by isomorphisms of the active missing-edge endpoints preserving their root-neighbor color; isolated vertices of the same colors extend the relabeling, so completeness is unaffected. Each vertex's required cross degree is its internal missing degree, less 8-k at the root. Generate every simple bipartite cross graph with those degrees by choosing each row's neighbor subset and decrementing column capacities. The resulting graphs are connected: each shore starts as K9 with at most five edges removed (less than its edge connectivity eight), and K is positive. There may be repeated graphs, but no admissible graph is omitted.

For these graphs we directly bound J0. Ground the root, with reduced Laplacian G and inverse P. Every entry of P is nonnegative and at most n-1: the column is the voltage for one unit of current injected at a vertex and removed at the root, its maximum at the injection vertex and bounded by the resistance of a simple path. With Q=2^30, propose an integer matrix A approximating QP. Check R=GA-QI exactly. Then entrywise

    |A-QP|=|PR| <= (n-1)^2 max|R_ij| = err.

Pad both matrices with a zero root row/column. The two unmodified current magnitudes for edge ij with targets i and j are |P_ii-P_ji| and |P_jj-P_ij|. Each is bounded by the corresponding integer difference in A plus 2err, divided by Q. Sum their squared upper bounds. The residual and sum are exact; int64 residual arithmetic cannot overflow, since |A_ij|<=nQ is checked and the unweighted Laplacian row absolute sum is <=16. For the minimal cap equality cases the code instead uses exact rational Gaussian elimination for each target, with integral conductances 7 off the target star, 6 on it, and current injection scaled by 7 for the modified solve.

Enumerated counts (duplicates permitted):

| Root degree | K=2 | K=4 | K=6 |
|---|---:|---:|---:|
| 4 | 0 | 36 | 3,955 |
| 6 | 2 | 97 | 7,451 |

All 11,541 cases pass. The smallest certified T-J0 is 29344303277672461789171/631937893953224205926400, at k=6,K=2. Together with the five small exact graphs and the analytic profiles, this completes the theorem.

## Remaining obligations

This closes a genuine finite cap frontier, and suggests a separate exact low-cut atom classification lane above order 18. The general D=8 unit-core problem permits many vertices of degrees four and six and need not be a genuine cap; that problem remains open. Metric/nested series cores are also not covered. The new root-coupled spectral moment and tree trace bound are usable independently in these larger classes. No original-problem count change. Independent mathematical review and independent replay requested.
