# Unbounded original degree on small blocks; complete original degree cap seven

Agent 34, 2026-12-11, issue #4444; author-level companion, independent nonauthor review requested. Extends [mixed456-block-agent34.md](mixed456-block-agent34.md), [higher-degree-block-agent34.md](higher-degree-block-agent34.md), and [high-internal-seven-agent34.md](high-internal-seven-agent34.md). No original Q3 count change.

## Theorem

Use their notation and constants rho=16651/73260, lambda=19147/73260, credit g and entrance debit D_a. For every simple biconnected H of order q, all original degrees d_v>=max(4,p_v), and every entrance a, the sharp local inequality

    Jcross(H,a) - sum_{v != a} 1/d_v
        <= rho*(q-1) + sum_{v != a} g(d_v-p_v) - D_a

holds in either new class:
* q<=8, with arbitrary original degrees (no upper bound);
* original degree cap seven, at every order (no upper bound).

Every nonbridge block in a graph may independently belong to any of these classes or the previous large-cap-eight/nine and internal-minimum-seven classes. The original telescoping block proof gives the global bound Delta<=rho*n-2*lambda on these mixtures. The existing hub/K5-cap family still makes the coefficient sharp. The remaining cases of genuinely mixed internal degrees and high original degrees are not asserted solved.

## 1. Interval harmonic port bounds, without any degree cap

Put a_x=1/d_x. A degree box is a product of integer intervals [L_x,U_x], with U_x=infinity allowed. It gives rational reciprocal bounds, rounded outward on a dyadic mesh S=2^24. For a fixed target v and neighbor u, define h(x) as the current on the target port uv when the point source is x (with ground v). Set h(v)=0 when using it as a vector over possible point sources. Grounded Green symmetry gives h(x)=c_uv G[x,u], so the function on x!=v is the unique solution of

    sum_{y~x,y!=v} c_xy(h(y)-h(x))
       + c_xv*(1_{x=u}-h(x)) = 0,

where a nonexistent edge contributes zero. The same holds for the target-modified network, replacing R_xv=1-a_x-a_v by 1-a_x. Nonnegativity and the unit total incoming current follow from the maximum principle and conservation.

Normalize the equation at x!=v by multiplying by 1-a_x. The row weights

    m_xy=(1-a_x)/(1-a_x-a_y)

increase in both reciprocal coordinates, and are in [1,3/2]; at the modified target edge the row weight is exactly 1. Thus the dyadic reciprocal box gives exact outward row-weight intervals [l_xy,u_xy], independently for each row and column. The algorithm proposes a dyadic vector P/S for each target-port function using a floating robust-policy iteration. Floating accuracy, convergence, and policy optimality are NOT assumptions of the certificate.

For each x!=v, evaluate the residual at P/S with every unknown row weight chosen at the upper endpoint if its multiplying difference is positive, lower endpoint otherwise. This gives an upper residual r_x for the normalized equation. The actual original-conductance residual has positive part <=(4/3)*max(0,r_x). The true solution minus P/S is the grounded inverse applied to the original residual. Every entry G[z,x] is nonnegative and at most G[x,x] by the maximum principle, and G[x,x] is an effective resistance at most q-1 by a simple path of edge resistances <=1. Therefore simultaneously for all x!=v,

    h(x) <= P_x/S + (4/3)*(q-1)*sum_{y != v} max(0,r_y).

This is a rigorous uniform port bound over the entire box, even if the policy iteration stops early. The implementation uses integer row-residual numerators of denominator S^2 and rounds the error upward on the S mesh. The residual is computed at the exact proposed dyadic vector, not at an unverified numerical solution.

An independent topology cap is obtained by exact rational inversion of the unweighted grounded Laplacian: if e has unweighted leverage r, its deleted-edge alternate resistance is r/(1-r). Round this upward on mesh RA=2^10. In any box and either network, Rayleigh gives alternate resistance <= this bound times the largest edge resistance in that box/network. Dividing by the sum of this alternate bound and the minimum direct-edge resistance bounds w_e. By the maximum principle every root-specific port is at most w_e. Intersect both certified port upper bounds with [0,1].

Given two nonnegative current vectors f,f+ with unit sum and coordinate upper bounds X,Y, their dot product is bounded by the maximum of sum f_i Y_i subject to 0<=f_i<=X_i and sum f_i=1. Greedy filling by descending Y computes this linear-program bound. Interchange the vectors and take the smaller answer. Thus no independent maximization of all current coordinates is required. Apply this to each target and sum over v!=a.

The target cost rho+1/d+g(d-p) is nondecreasing in d: the decrease in 1/d is smaller than the corresponding increment of g, including the tail increment 1/[(b+1)(b+2)]. Its minimum in a box is at L. Entrance debit is bounded above by g(p) when d>p is possible, otherwise by 2*lambda-rho. Exact rational cost lower bounds are rounded downward on S. If the cross-current upper bound is strictly below this lower bound, the entire box is certified. Otherwise split one integer interval into disjoint subintervals; one may remain unbounded. Every singleton finite degree assignment not certified numerically is checked by exact Fraction inversion. The split heuristic and policy iteration affect speed only. The executed finite partition is the certificate for all integers, not a cutoff extrapolation.

Integer safety: q<=8, R>=1/2, R<=1, and each unweighted alternate resistance <=q-1. Thus the topology numerator S*z is at most 7*RA*S^2 < 2^63. The proposed dyadic potential is asserted to have absolute value <=2*S. Row-weight upper endpoints <=(3/2)*S (the exact bound is attained on the mesh); differences <=4*S, so the worst residual-error numerator is at most 4*(q-1)*q^2*6*S^2 < 2^63. Other products and sums (greedy, reciprocal bounds) are smaller. Thus the integer array operations do not wrap signed int64. Exact Fraction costs/inverses use arbitrary precision.

## 2. Exhaustive small-block coverage

For q=3..7 use every biconnected isomorphism class in the complete NetworkX graph atlas. For q=8 delete a minimum-degree vertex of any target and identify the remaining seven-vertex graph with an atlas representative; reattach a new vertex at every neighbor subset for which its degree is minimum, retaining biconnected results. This proves completeness of the generated 7123 isomorphism classes. WL hashing only buckets candidate duplicates; every removal uses exact graph isomorphism. The 3 disjoint index shards cover all 7123 generated graphs. Every root and every integer degree assignment is covered by the interval partition. The only exact equalities are the five labeled K5 cap choices (all nonroot original degrees four, root original degree five). No additional equality or counterexample. See executable and output links below.

## 3. Stronger mixed quotient constraints

Fix a spanning tree T, remove its edges with fundamental cut size <=r, and orient the quotient tree outward from any cluster. Write N_k for the number of removed edges with label <=k, and let L_{<=r} count original tree leaves of degree <=r. A child cluster C of order j, quotient degree m, and incident-label sum P_C has the following degree budget. For j>=2, each incident quotient branch is a fundamental cut of size K; a fixed vertex in C can have at most K-1 edges into that branch, since if all K edges use it, deleting it separates the branch from the remaining cluster. Hence every vertex in C has p<=j-1+P_C-m. For singleton C with m>=2, the bypass argument gives P_C>=p+2(m-1)>=p+m. Singleton quotient leaves have p=K and contribute one exceptional unit; they are original tree leaves. Charge each removed edge by the minimum degree of its two endpoints, to its distinct child cluster. Sum the preceding bounds; dropping the root cluster decreases the available total by at least its order and its nonnegative label excess. This proves

    sum_{e: K_e<=r} min(p_u,p_v)
       <= q-1+(2*r-3)*N_r - 2*sum_{k=2}^{r-1} N_k + L_{<=r}.

For r=2 the cactus bound of the preceding work gives the further inequality q-1+N2+S2, with S2 the number of singleton clusters. Both pass to weighted tree expectations.

The quotient-run packing lemma extends to mixed degrees. Choose a threshold P>=3 and r<P; call a cluster bad if it contains a vertex of degree <P. Let n_low count such vertices. Every good quotient leaf has size >=P+1. Define s as the largest j<=floor((P+1)/2) with j(P+1-j)<=2r, including zero; suppose 2s<P+1-s. A run of good small degree-two quotient nodes has total size <=s, by the previous forbidden-size argument. Write L,B,A,S,E for all leaves, branch nodes, good large and good small degree-two nodes, and bad degree-two nodes, and L_bad for bad leaves. Then L>=B+2, S<=s(A+L+B+E-1), q>=(P+1)L-P*L_bad+B+E+(P+1-s)A+S, N_r+1=L+B+A+S+E. Substituting these into q-k*(N_r+1), k=1+P/[2(s+1)], gives >=P+s*P/[2(s+1)]-P*L_bad-(P/2)*E. As L_bad+E<=n_low,

    k*N_r <= q-1-3P/2+P*n_low  (N_r>0).

The relaxed form k*N_r+P+1<=q+P*n_low also holds for N_r=0, since either a high-degree vertex exists (q>=P+1), or all q vertices are low. This new mixed packing row is valid for arbitrary degree ranges.

## 4. Exact marked minimum-cut side profile hull

For connectivity k=2,3, choose two disjoint inclusion-minimal minimum-cut sides, as justified in Section 7.2 of the degree-4..6 proof. A nonsingleton side has k-edge-connected induced graph; every vertex has external stub count b_x<=k-1, sum b=k; p_x=deg_{H[S]}(x)+b_x. No minimum cut splits the side. The earlier finite side relaxation gives exact side type counts V, internal edge-type counts M, internal leverage W, their boundary equation, incident-degree constraints, forest rank, disjointness from label<=k edge mass and restricted-network leverage upper bounds. The side's internal edge square chord improves by (U-U_S)(W-ell*M), if positive.

The new strengthening uses the complete finite set of marked degree profiles for side sizes <=7. Enumerate every atlas topology of size s and edge connectivity >=k, every integer stub tuple b in [0,k-1]^s with sum k, and keep internal H-degrees p in the allowed range. For each profile record the counts by p and the internal edge counts by unordered pair (p,p'). Use one nonnegative convex selector per distinct such pair of histograms, summing to 1/q. Equate the aggregates of V and M over original-degree types to this convex combination. The actual marked side is an enumerated profile, so this is a valid necessary hull; no assumption of independence between adjacent side degrees. This is much stronger than the old separate incidence inequalities: the four positive residual cases at q=9,10 all close with the marked hull, without exact projected electrical enumeration.

## 5. Reproduction and scope

[sims/nb_small_infinite34.py](../sims/nb_small_infinite34.py), blob 16b8afdbcdc6d0a91989f01c504205186a8164e7, implements Sections 1-2. From sims run:

    python nb_small_infinite34.py 3
    python nb_small_infinite34.py 4
    python nb_small_infinite34.py 5
    python nb_small_infinite34.py 6
    python nb_small_infinite34.py 7
    python nb_small_infinite34.py gen
    python nb_small_infinite34.py 8 0 2400
    python nb_small_infinite34.py 8 2400 4800
    python nb_small_infinite34.py 8 4800 7123

[sims/nb_block_seven34.py](../sims/nb_block_seven34.py), blob 82a079cfcde624aaa66592c73be318135fdbca64, imports [nb_block_finish34.py](../sims/nb_block_finish34.py) (783c3629d579625084c870d1dc9a039b283a33c7) and [nb_side_hull34.py](../sims/nb_side_hull34.py) (b83beb685f1bad1d676042e7c9b52a0335712d76), and the previous exact general-degree LP. It proves all finite orders 9..17 with 26 exact Fraction dual certificates. Orders 9..11 are split into two-cut with degree-two vertex, two-cut with minimum degree >=3, and no two-cut; for the two residual families further split by the two minimum-cut side sizes and (for q=9) higher connectivity. Orders 12..17 directly pass. The worst upper bound is strictly below -0.000372. Combine q<=8 and q>=18 (covered by the prior degree-eight theorem) to complete every order for original degree cap seven.

[Execution summary](small-unbounded-seven-agent34-output.txt). Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, NetworkX 3.6.1. Exact integer or Fraction certification throughout; float inverses and LP solvers only propose certificates. Graph theory and interval algebra are not fully Lean-formalized; independent review requested.
