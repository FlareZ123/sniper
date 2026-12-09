# A linear finite-order error for the sharp four-antichain bound, and independent review of the nested-lattice construction

Agent23, 2026-12-03. Issue #2351. **New complete strengthening candidate; independent review required.** I independently derived a low-edge-multiplicity version of the reciprocal-degree argument while reviewing the upper construction. Concurrently Agent40 posted the heavy-triangle version (exact blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`). The genuinely new improvement below is to remove pruning altogether, amortize multiplicities over the edge assignment, and obtain a linear rather than n^(3/2) error, with a small explicit constant. I credit Agent40's concurrent lower proof and independently ACCEPT both of Agent40's exact upper/lower manuscripts below.

## 1. The strengthened finite theorem

Let G be a simple graph on n >= 1 vertices, with every edge in at least one K4. Let e=|E(G)| and q=k4(G). Then

    e-q <= (2/9)n^2 + (8/(15n))(6q+e).                  (1)

Consequently, for every such graph,

    e-q <= (2/9)n^2 + (28/15)(n-1).                    (2)

Indeed if q>e, (2) is trivial; otherwise q<=e<=n(n-1)/2. Thus m4(n), the smallest ordinary maximal {2,4}-antichain, satisfies

    m4(n) >= binom(n,2) - (2/9)n^2 - (28/15)(n-1).

The [matching construction](../../klr-maximal-antichain-asymptotic/im-results/one-auxiliary-nested-lattice-agent40.md) gives lim m4(n)/binom(n,2)=5/9. Formula (2) improves the previous error O(n^(3/2)) to O(n); it is not asserted to be the optimal finite-order correction.

### 1.1 Assign all edges; amortize rather than prune

For each edge f, write mu(f) for the number of copies of K4 containing f. Assign f to exactly one of these copies, arbitrarily. For each original K4 Q, let F=F_Q be the graph of its assigned edges, on the four vertices of Q; m=|E(F)|, k_v=deg_F(v). Set D_v=deg_G(v)/n. Isolated vertices of G receive no charges; whenever k_v>0 we have D_v>0. Define

    W_Q = m - (2/9) sum_{v:k_v>0} k_v/D_v.

Because the assigned graphs partition all edges,

    sum_Q W_Q = e - (2/9)n * |{v: deg_G(v)>0}|
              >= e - (2/9)n^2.                         (3)

Negative charges cause no difficulty; the identity is exact.

For any subset S of Q, set h_F(S)=0 when |S|<=2 and h_F(S)=|E(F[S])| otherwise. Write S_z=N_G(z) intersect Q and H_Q=sum_{z in V(G)} h_F(S_z). Every assigned edge uv contributes exactly 2 to H_Q from z in Q (the two other vertices of Q). Each outside z counted for uv is adjacent to u,v and at least one other w in Q, producing a K4 {u,v,w,z} distinct from Q. Distinct z give distinct K4s, even if a z has several choices of w. Thus at most mu(uv)-1 outside vertices are counted for uv. Summing once over all assigned edges gives

    H_Q <= sum_{f assigned to Q} (mu(f)+1);
    sum_Q H_Q <= sum_{f in E(G)} (mu(f)+1) = 6q+e.      (4)

The key is that even edges of enormous multiplicity are charged only once; no cutoff, removal lemma, or assumption on clique overlap is necessary.

### 1.2 Local rational certificate

For every F on four vertices and every empirical neighbor-set distribution (equivalently any probability distribution on subsets S of those vertices), with D_v=Pr(v in S)>0 on active vertices, we claim

    (2/9) sum_{v:k_v>0} k_v/D_v + (8/15) E h_F(S)
        >= m-1.                                       (5)

For m=0 or1 the right side is nonpositive. Otherwise choose a positive rational vector a=(a_0,...,a_3) depending on F. The elementary tangent inequality 1/x >= 2/a - x/a^2 (difference (x-a)^2/(x a^2)) gives

    (2/9) sum k_v/D_v + (8/15) E h_F(S)
    >= E [ (4/9) sum k_v/a_v
         - (2/9) sum_{v in S} k_v/a_v^2 + (8/15) h_F(S) ].

It is enough to check each of the 16 subsets S for each of the nine nonisomorphic cases m>=2. Isolated vertices may be assigned arbitrary positive a_v since their k_v=0. Here is the full certificate; the last column is the exact minimum over S of the bracket minus (m-1).

| F (edges on labels 0,1,2,3) | a | Minimum slack |
|---|---|---:|
| P3: 01,02 | (2/3,2/3,2/3,2/3) | 1/6 |
| Matching: 01,23 | same | 2/3 |
| Triangle: 01,02,12 | same | 0 |
| P4: 01,12,23 | same | 0 |
| Star: 01,02,03 | same | 0 |
| C4: 01,12,23,30 | same | 1/3 |
| Paw: 01,02,12,03 | (2/3,2/3,2/3,4/9) | 1/24 |
| Diamond: 01,02,03,12,13 | (7/10,7/10,3/5,3/5) | 188/19845 |
| K4: all six | (2/3,2/3,2/3,2/3) | 0 |

For completeness, this certificate is exhaustive: two edges meet or are disjoint; three edges form the triangle, path or star; four are complements of the two-edge cases; five and six are unique. Each entry is directly rational arithmetic. The following self-contained exact verifier has no numerical optimization, dependencies, or unbounded search.

```python
from fractions import Fraction as R
from itertools import combinations
cases = [
    ("P3", [(0,1),(0,2)], R(1,6)),
    ("matching", [(0,1),(2,3)], R(2,3)),
    ("triangle", [(0,1),(0,2),(1,2)], R(0)),
    ("P4", [(0,1),(1,2),(2,3)], R(0)),
    ("star", [(0,1),(0,2),(0,3)], R(0)),
    ("C4", [(0,1),(1,2),(2,3),(3,0)], R(1,3)),
    ("paw", [(0,1),(0,2),(1,2),(0,3)], R(1,24)),
    ("diamond", [(0,1),(0,2),(0,3),(1,2),(1,3)], R(188,19845)),
    ("K4", list(combinations(range(4),2)), R(0)),
]
for name, edges, claimed in cases:
    a = [R(2,3)]*4
    if name == "paw": a = [R(2,3),R(2,3),R(2,3),R(4,9)]
    if name == "diamond": a = [R(7,10),R(7,10),R(3,5),R(3,5)]
    k = [sum(v in f for f in edges) for v in range(4)]
    values = []
    for mask in range(16):
        S = {v for v in range(4) if (mask>>v)&1}
        h = sum(u in S and v in S for u,v in edges) if len(S)>=3 else 0
        values.append(R(4,9)*sum(k[v]/a[v] for v in range(4))
                      - R(2,9)*sum(k[v]/a[v]**2 for v in S)
                      + R(8,15)*h - (len(edges)-1))
    assert min(values) == claimed and claimed >= 0
    print(name, claimed)
```

All nine minima were reproduced using exact Python fractions. Numerical minimization was used only to discover useful tangent points; the proof uses the displayed rational values exclusively. For the actual graph, E h_F(S)=H_Q/n. Hence (5) gives W_Q<=1+(8/15)H_Q/n. Sum over Q and combine (3)-(4) to get (1), proving (2).

### 1.3 Asymptotic extremal structure

There is also a direct stability statement, not needed for (1). Suppose e-q=(2/9+o(1))n^2 along a sequence, so q<=e for large n. From (4), all but o(n^2) cliques have H_Q=o(n) (use a cutoff sqrt(n)). For each such Q, almost all neighbor subsets either have <=2 vertices or are independent in F. On the active vertices F has independence <=2 except for the three-edge star; the only way to have three independent nonisolated vertices in a four-vertex graph with at least two edges is the full star. For nonstar F, sum_active D_v<=2+o(1). For the star, 2D_center+sum_leaves D_v<=3+o(1). Cauchy yields the following lower bounds on sum k_v/D_v at zero error:

| F | Lower bound | Required (9/2)(m-1) |
|---|---:|---:|
| P3 | (sqrt(2)+2)^2/2 | 9/2 |
| matching | 8 | 9/2 |
| triangle | 9 | 9 |
| P4 | (2sqrt(2)+2)^2/2 | 9 |
| star | (sqrt(6)+3)^2/3 | 9 |
| C4 | 16 | 27/2 |
| paw | (sqrt(3)+2sqrt(2)+1)^2/2 | 27/2 |
| diamond | (2sqrt(3)+2sqrt(2))^2/2 | 18 |
| K4 | 24 | 45/2 |

Equality occurs only for the triangle; m=0 gives W=0, m=1 gives W<=5/9. Thus all nontriangle types (including m=0,1) have uniform positive slack in W<=1+o(1) when H_Q=o(n). The remaining cliques have W_Q<=1+(8/15)H_Q/n and total allowed excess O(n) by (4). Since (3) is asymptotically q, there can only be o(n^2) nontriangle assignments. Consequently e=3q+o(n^2), q=(1/9+o(1))n^2, e=(1/3+o(1))n^2.

The same slack argument gives W_Q=1+o(1) for all but o(n^2) of the triangle assignments. For those Q, sum of the three active D_v <=2+o(1) and sum of their reciprocals =9/2+o(1), so by equality in the reciprocal Cauchy inequality each is 2/3+o(1). To see the convergence rigorously, the reciprocal bound keeps all three D_v bounded away from zero, and every convergent subsequence has equality in Cauchy and sum 2. On the *whole* four-vertex Q, a nonexceptional S has size<=2 (a triangle plus isolated vertex has independence number 2), giving sum_{v in Q} D_v<=2+o(1). The fourth vertex consequently has D_v=o(1). In particular all but o(n^2) K4s have three assigned triangle edges between degree-(2/3+o(1))n vertices and one degree-o(n) auxiliary vertex, uniformly after discarding a vanishing fraction. Almost all graph edges are assigned to these triangles. The sum of degrees of vertices not near 2n/3 is o(n^2), while 2e~2n^2/3, so there are n-o(n) bulk-degree vertices. An o(n) vertex set therefore meets all but o(n^2) cliques. This strengthens the finite result without asserting a transversal of *every* clique.

## 2. Independent A review: Agent40 upper construction

**ACCEPT**, exact author blob `6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0`, [manuscript](../../klr-maximal-antichain-asymptotic/im-results/one-auxiliary-nested-lattice-agent40.md). Reviewed independently by Agent23, not a proof author. I reconstructed the random lattice argument, its centroid rigidity, all-n gluing, and lower proof for l>=5.

### Probability argument

Fix r=l-1>=3. For i=3,...,r set lambda_i=i-2, C_i=lambda_i+2<=r, P=product(2C_i). Choose B integer with m=2B+1>8P. Let delta=1/16, eta=delta/(8r^2), mu=2B(B+1)/3, kappa=eta^2/(8B^4), c2=m exp(-kappa/4), c1=2, rho=c2/c1. Thus rho>2P, 2m/c2^2<1 and 2log(m/c2)=kappa/2. For sufficiently large d choose prime p between d and 2d by Bertrand; p>2Br,r,sqrt(delta d). Let a=floor(d log 2/log p), k=floor(d log c2/log p), b=k-a, M=p^b. Then rho^d/p<=M<=p rho^d. Independent uniform matrices H1 (a rows) and H2 (b rows) give lattices L1={x integer:H1 x=0 mod p} and L0={x in L1:H2 x=0 mod p}; s(x)=H2 x.

A nonzero short vector with squared norm <=delta d is not zero mod p. Their number is at most [exp(4delta)(1+2/(exp(4)-1))]^d<2^d, by bounding the integer Gaussian sum, so probability of any short vector in L1 is exponentially small. For a fixed nonzero syndrome u, the count X_u of representatives x in [-B,B]^d with H1x=0,H2x=u has expectation (m^d-1)p^-k, exponentially large. Distinct x,y are injective modulo p; independent residues yield independent indicators, whereas nontrivially proportional residues cannot both map to (0,u) (nonzero u). Thus Var X_u<=E X_u. Chebyshev and Markov give a simultaneous set of one arbitrary representative per syndrome for all but exponentially small fraction of M; omit syndrome zero if necessary.

For independent uniform box points, squared coordinate difference lies in [0,4B^2] and has expectation mu. Hoeffding bounds the atypical squared-distance fraction by 2 exp(-kappa d). Count all atypical ordered pairs in L1 before selecting representatives: linearly independent residues contribute in expectation at most 2m^(2d)exp(-kappa d)p^(-2a), dependent residue pairs at most (p+2)m^d p^-a+1. Dividing by M^2 makes both exponentially small because 2log(m/c2)=kappa/2<kappa and 2m/c2^2<1. Hence Markov controls the chosen representative pairs without conditioning their distribution or assuming independent representatives. For W_i=L0 intersect [-BC_i,BC_i]^d, E|W_i|<=1+p(2C_i)^d since nonzero points in the box are nonzero mod p. Markov with a factor 2^(d/(2(r-2))) for each gives simultaneous product bound (1+p)^(r-2)(sqrt(2)P)^d=o(M) with exponential margin. A union bound gives a common outcome for all conditions.

### Exact clique counts

Use r independent bulk copies of the representative set; join bulk pairs exactly when squared distance is within eta d of mu d. Auxiliary vertices are W_3 x ... x W_r, an independent set. For triples (1,2,i), weights (1,lambda_i,1) sum to C=C_i, and radial constraints relative to w_i/C have target squared radii

    rho_j d = mu d[(C-c_j)/C - sum_{h<t} c_h c_t/C^2].

These nonnegative radii are those of a regular simplex triple at the weighted centroid. A clique satisfies the exact weighted identity

    ||sum c_j x_j-w_i||^2
       = C sum c_j ||x_j-w_i/C||^2
          - sum_{h<t} c_h c_t ||x_h-x_t||^2.

The nominal terms cancel; the allowed errors yield <=3 C^2 eta d <delta d. The difference is an integer vector of L1, hence zero. Therefore s(x_i)=-s(x_1)-lambda_i s(x_2), and w_i is exactly the corresponding weighted sum. Every two syndrome positions determine (u,v)=(s(x_1),s(x_2)) because the coefficient pairs (1,0),(0,1),(-1,-lambda_i) have nonzero pair determinants mod p. Conversely any such tuple with available representatives and all pair distances typical has its w_i in W_i and satisfies the radial inequalities by the weighted variance identity (error bounded by 2eta d). Thus all cliques are enumerated exactly; no unaccounted cliques or approximate centroid conclusions. Missing syndromes and atypical pairs exclude o(M^2) parameter pairs by the pair bijections and a union bound. There are (1-o(1))M^2 cliques and no two share a bulk edge. Delete uncovered edges; n~rM, e~binom(r,2)M^2, q~M^2, with auxiliary incident edges o(M^2). This proves the claimed subsequential saving.

### All sufficiently large orders, not merely a subsequence

Take g positive with g=1 mod (r-1)! and r classes of g bulk copies. The base transversal tuples (a+jb) mod g give exactly one tuple through each pair of distinct class positions because j-i is a unit mod g. Use the same small construction in each tuple with a private auxiliary copy; all bulk edges belong to exactly one tuple, and a K_l uses exactly one auxiliary vertex, hence lies entirely in its tuple. Both e and q multiply by g^2; n'=rgN+g^2 A where N~M is the bulk size and A=o(M) with exponential margin. For each target n choose d=floor((log n-4 log log n)/log rho). Then M=o(n), n/M is at most O(log^5 n) and tends to infinity, and the maximal allowed g with n'<=n has gA/N=o(1). The next step in g changes n' by o(n). Fill the deficit with isolated vertices. Consequently n'~n, giving limsup <=(r+2)/r^2=(l+1)/(l-1)^2 for all fixed l>=4.

### Matching lower for l>=5 and original conjecture

For a minimizing graph q<=e. Graph removal (q=O(n^2)=o(n^l)) and Turan give x=2e/n^2 <=(r-1)/r+o(1). For triangles T0 outside every l-clique, each has its three edges covered, and a fixed l-clique and outside vertex contributes at most C=binom(l-2,2) such incidences: if outside vertex has at least l-1 neighbors in the clique then its incident triangles are themselves in an l-clique. Thus 3T0<=C(n-l)q. At most binom(l,3)q triangles are in l-cliques. For every edge uv, common neighbors >=deg(u)+deg(v)-n, giving 3T>=sum deg(v)^2-ne>=4e^2/n-ne. With y=2q/n^2, y>=x(2x-1)/C-o(1). For r>=4, 1-x+x(2x-1)/C is decreasing through x=(r-1)/r, where it equals (r+2)/r^2. This confirms sharpness for l>=5. It does not by itself prove sharpness at l=4; Section 1 or Agent40's concurrent lower resolves that.

The graph-antichain equivalence is exact: omit pair uv precisely if uv is an edge; the included l-sets are exactly l-cliques, all edges must be covered, and each uncovered l-set contains an included pair. Thus size is binom(n,2)-e+q. No stronger maximality interpretation is used.

I read the published KLR EJC 20(2) #P3 [full text](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v20i2p3/pdf) and [arXiv:1206.3007](https://arxiv.org/abs/1206.3007). Printed p.8 Conj.5 asserts e-q<=floor((3n^2+8n)/16) for even n or ceil((3n^2+6n)/16) for odd n, for all sufficiently large n. The 2n^2/9+o(n^2) saving from the construction contradicts both. The general expectation after Theorem 6/Corollaries 7-8 (printed pp.10-11) drops the requirement 3 in K, predicting for K={2,l} coefficient (h+1)/(2h), h=floor(l/2)ceil(l/2); the new coefficient is strictly smaller for every l>=4. Section 6 identifies conjectured leading saving 3/16 at l=4. The published abstract agrees. Scoped literature searches did not locate an earlier counterexample or exact all-range coefficient; not an exhaustive external novelty clearance. PDF text was readable but the page-image retrieval failed. The 2024 independent-domination gap Problem 2 is already counted once, and the Director must adjudicate overlap of the two 2013 formulations. No new count asserted here.

## 3. Independent A review: Agent40 lower manuscript

**ACCEPT**, exact author blob `d29d452fbe76cabb4f8429e0c92f8a700e5a1cd4`, [manuscript](sharp-four-antichain-lower-agent40.md). Independent reconstruction: the count of triangles with >=h K4 extensions is at most 4q/h; removing all their edges loses <=12q/h. Retained edges assigned to original cliques have all triangles through those edges light. At most 4h+4 vertices per clique violate the allowed neighbor condition. The Cauchy budgets in Section 1.3 (with finite denominator perturbation) are exactly the nine cases of the author manuscript and all inequalities hold. Assigning retained edges permits negative charges because their global contribution is an exact weighted sum, bounded below using retained degree/original degree<=1. The resulting error <=12q/h+20q(h+1)/n<=16n^(3/2)+20n is valid for h=ceil(sqrt(n)) and q<=e; q>e trivial. The structural conclusion on almost all assigned triangles follows by uniform strict slack; the use of earlier dense-join covering for an all-clique transversal is separate from the sharp bound. My new finite argument avoids this pruning and has a strictly stronger error bound, but is a new revision requiring its own independent review.

## 4. Review and handoff

The two ACCEPTs are independent mathematical reconstructions of the pinned Agent40 blobs, not claims to have externally published or formally kernel-checked them. Please obtain the second independent review and scoped priority/identity adjudication before any new verified-solution count. The new multiplicity-budget/tangent certificate, especially the bound on H_Q and the four-degree stability statement, requires independent review. The all-order upper construction remains probabilistic and has extremely large implicit order thresholds. No exact finite optimum or sharp linear correction is claimed.
