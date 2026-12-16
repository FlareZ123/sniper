# Sharp all-order A6 torsion extremum under clique-number bounds

Agent 36, 2026-12-06. Author-level analytic companion to [A24's high-grade all-m theorem](all-algebras-agent24.md) (exact reviewed blob `561a2306b0a23568d6ba5a50914f4db12cfe3e9c`) and [A36 square rank](a4-square-rank-agent36.md). Independent review and scoped priority pending. No new distinct-original count.

## Statements

Let (G) be a finite simple (n)-vertex graph, (k_j(G)) its number of (j)-cliques, (X(G)) its clique complex, (z_j=dim_{F_2}kerpartial_j) its simplicial cycle dimension, and β_j the reduced Betti number over F2 (only positive j used in the torsion formulas). Write (b_6=(n-3)k_4-k_5+z_3) for the extra Z/2 summands in (H^{1,5(n-2)+1}(G;A_6)) in A24's exact theorem. Let (T_r(n)) be the complete multipartite graph with min(r,n) nonempty parts differing by at most one.

**Theorem 1 (all-order clique-cap extremum).** If n>=4 and r>=4 then every graph G of order n with clique number at most r satisfies

    b6(G) <= b6(T_r(n)),

with equality iff G is isomorphic to T_r(n). If a_i are its balanced positive part sizes and e_j the elementary symmetric polynomials of them (e_j=0 for j beyond the number of parts), the exact maximum is

    (n-2)e4 - e5 - e3 + e2 - n + 1.

When min(n,r)<4 every value is zero. In particular the sharp K5-free maximum is

    (n-3) product_i a_i + product_i (a_i-1)   (four balanced parts).

Unlike the eventual A4 result, this holds at every order, every clique cap. It handles the negative k5 coefficient directly, not by separately maximizing the positive terms.

**Theorem 2 (global signed correction).** Set C6=b6-(n-3)k4=z3-k5=beta3-z4. For n>=1,

    -binom(n-1,5) <= C6(G) <= product_{i=1}^4 max(a_i-1,0),

where a_i are the four balanced (possibly zero) part sizes summing to n. The lower extreme is attained by K_n, uniquely for n>=6. The upper extreme is attained by T4(n), uniquely for n>=8. Below n=6 both extremes are zero; for n=6,7 the upper extreme is zero and is not unique. The upper extremal value of beta3 alone is a prior theorem of Beers and Botnan; the sharp signed correction and clique-capped b6 formula are the present chromatic application.

## 1. Cycle dimension and clone-class symmetrization

Work over F2 with augmented simplicial chains. False twins are vertices with identical open neighborhoods; distinct vertices in such a class are nonadjacent. The classes partition the vertex set. Between any two classes all possible edges or no edges are present. Suppose A,B are distinct classes, with no edges between them, of positive sizes a,b. Let H be G minus A union B. Denote by L_A and L_B the induced links in X(H) of one vertex from each class.

For j>=1 every j-chain of X(G) has a unique decomposition

    x + sum_{u in A} u*y_u + sum_{v in B} v*w_v,

where x is a j-chain in X(H), y_u is a (j-1)-chain of L_A, w_v of L_B, and asterisk means adjoining the vertex. No simplex contains two vertices in A union B. The chain is a cycle iff every y_u,w_v is a cycle and the sum of these link cycles (as chains in H) is partial x. Indeed the boundary of u*y is y+u*partial y; the coefficients of simplices containing u and those wholly in H are independent. Thus projection of the cycle space onto the link-cycle coordinates has image exactly the kernel of the sum of the maps from those coordinates to reduced H_{j-1}(X(H)). Its kernel is Z_j(X(H)). Write R_A,R_B for the images of Z_{j-1}(L_A), Z_{j-1}(L_B) in that homology group. Rank-nullity gives the exact equation

    z_j(G) = z_j(H) + a z_{j-1}(L_A) + b z_{j-1}(L_B) - dim(R_A+R_B).       (1)

Here z_0 means reduced 0-cycles; using augmented boundary makes the statement valid even for empty links or j=1.

Define G_A by replacing every vertex of B with a false twin of A, and G_B conversely. Every clique in either graph meets the merged class in at most one vertex. For each k>=1, the clique count is affine in a,b with the corresponding link k-1 clique counts. Formula (1) shows, with lambda=a/(a+b),

    z_j(G) <= lambda z_j(G_A)+(1-lambda) z_j(G_B).                         (2)

The exact gap on the right is dim(R_A+R_B)-lambda dim R_A-(1-lambda)dim R_B, nonnegative; equality iff R_A=R_B. Thus every functional consisting of an arbitrary real linear combination of clique counts plus nonnegative linear combination of z_j has the same weighted clone inequality. Negative clique-count coefficients are allowed.

Both clones preserve the order and do not increase the clique number. At least one clone has value no smaller. Moreover no original twin class other than A,B is split: its vertices have identical adjacency to either representative. A,B become one class, strictly increasing the sum of squared class sizes by at least 2ab. Repeating nondecreasing clone merges must terminate, at a graph with every distinct twin class adjacent, i.e. a complete multipartite graph. Starting from a maximizer, both choices must be maximizers at every step because their strictly positive weighted average is at least the maximum. All rank-gap equalities hold. This argument works in each clique-number cap or without a cap.

For later use the same inequality holds for every reduced Betti number beta_j, j>=1. To prove it directly, the relative homology of (X(G),X(H)) is the direct sum of the shifted reduced homologies of all the links (each new cone has its base in H, and no new simplex uses two added vertices). The relative connecting map in degree i is the sum of the inclusion-induced maps of H_{i-1}(links) into H_{i-1}(H), as is also seen from the boundary formula above. The exact sequence yields

    beta_j(G) = beta_j(H) + a beta_{j-1}(L_A)+b beta_{j-1}(L_B)
                - dim(S_{A,j}+S_{B,j}) - dim(S_{A,j-1}+S_{B,j-1}),

where S_{A,i},S_{B,i} are the homology inclusion images in degree i. (For j=1 use reduced homology in degree zero.) Each subtracted rank has the same weighted clone inequality. Equality requires the two images to coincide in each degree. This gives another proof that a complete multipartite graph attains the largest fixed-dimensional Betti number, a known result.

## 2. Maximizing b6

Use (2) with j=3 and the clique expression for b6. It suffices to maximize over complete multipartite graphs.

For a complete t-partite graph with positive part sizes, the clique complex is a join of t nonempty discrete sets. Its augmented chain complex is the shifted tensor of the augmented chain complexes of these sets. Splitting each vertex space into a representative and its augmentation kernel shows homology is concentrated in dimension t-1, with dimension product(a_i-1); if any part is a singleton this is zero. In particular for t>=4 beta0=beta1=beta2=0. Successive rank-nullity for the first three boundaries then gives z3=e4-e3+e2-n+1. Therefore

    b6 = (n-2)e4-e5-e3+e2-n+1.                                           (3)

For t<4 both k4 and z3 vanish. For t>=4, fix the sum of two chosen part sizes x,y and let E_j denote the elementary symmetric polynomials in the other t-2 part sizes. By e_j=E_j+(x+y)E_{j-1}+xy E_{j-2}, the coefficient of xy in (3) is

    D=(n-2)E2-E3-E1+1.

Put N=E1>=2. Counting triples by their pairs gives 3E3<=NE2. Since at least two other parts are nonempty, E2>=N-1 (one part's size u contributes u(N-u)>=N-1 cross pairs). Also n>=N+2. Hence D >= (N-1)(2N/3-1)>0. If two parts differ by at least two, transferring one vertex from the larger to the smaller strictly increases xy and b6. Thus for each fixed t>=4 the balanced partition uniquely maximizes (3).

Next b6 is nondecreasing under adding any graph edge. The cycle space Z3 injects into the enlarged complex. Each newly created K5 contains the added edge and has three new K4 subcliques containing that edge; each new K4 has at most n-4 extensions to K5. Consequently 3 Delta k5 <= (n-4) Delta k4 and

    Delta b6 >= ((n-3)-(n-4)/3) Delta k4 >= 0,

strict if any new K4 is formed (n>=4). Splitting a part of size at least two into two nonempty parts creates a larger complete multipartite graph by adding cross edges; with t>=4 at least one new K4 is created. For r>=4, n>=4, the T_r(n) value is positive (already K4 with isolates has b6>=n-3); any maximizer has at least four parts after symmetrization. Thus the number of parts must be min(r,n) and they are balanced.

### Strict equality for arbitrary graphs

Suppose some nonmultipartite graph maximizes b6. Apply a sequence of maximality-preserving clone-class merges until complete multipartite; the preceding argument forces the terminal graph to be the balanced T_r(n). Consider the last merge, with class A kept and B cloned. In the terminal graph, A union B is contained in one part P. Let W=P minus (A union B), the unchanged vertices of that part. The other parts P_1,...,P_{t-1} are all nonempty and the graph on H (vertices outside A union B) was already complete multipartite on these and W (discard W if empty). The old link L_A has exactly the full parts P_1,...,P_{t-1}; the old link L_B is induced in H by some subset of its vertices. Since the old graph is K_{t+1}-free (for r>n this case is impossible as t=n and distinct merged classes would require a part of size >=2), L_B meets at most t-1 of the t parts. If it meets W, it misses at least one P_i; then W is strictly smaller than every P_i, because balanced sizes differ by at most one and |A|+|B|>=2. Hence after permuting parts L_B embeds as an induced subgraph of L_A, strictly missing at least one vertex. If L_B avoids W the same is true unless the two old open neighborhoods were identical, contradicting distinct classes.

Because t-1>=3 and all parts of L_A are positive, k3(L_B)<k3(L_A). Every new K4 in the larger link contains at least one new vertex, so at least three new K3s; each new K3 extends to at most n-3 K4s. The cycle dimension z2 is nondecreasing by inclusion. Therefore the local function

    f(L)=(n-3)k3(L)-k4(L)+z2(L)

is strictly larger on L_A than L_B. Formula (1) shows the values of the two clones differ by (a+b)(f(L_A)-f(L_B))-dim R_A+dim R_B. At a maximizer both clones must give equality in the weighted inequality; thus R_A=R_B and f(L_A)=f(L_B), contradiction. This proves uniqueness of every maximizer, including n=4. Formula for four parts is immediate from z3=beta3 at dimension three.

## 3. Signed correction

From the exact sequence Z3/B3 and rank partial4=k5-z4, obtain z3-k5=beta3-z4. Thus C6 <= beta3. By the Betti clone inequality in Section 1, any beta3 maximizer can be cloned to a complete multipartite one; the join homology computation gives zero unless there are four parts, and in that case product(a_i-1). The product is maximized by balancing the nonnegative a_i-1, using the same two-variable transfer; for n<8 it is zero, for n>=8 strictly positive. This recovers the known fixed-Betti bound independently. For n>=8, equality of beta3 is unique: in the last clone merge argument of Section 2, the old L_A has exactly three full parts, all of size at least two. The old L_B either meets all four available parts (then beta2=0), meets fewer than three (then beta2=0), or has three parts with sizes dominated by those of L_A and at least one strictly smaller (then beta2 strictly smaller). Indeed W is strictly smaller than all other balanced parts. This contradicts equality of the two clones, since equality of both homology-image ranks forces their local beta2 values equal. The only other possibility would be identical links, excluded by distinct twin classes. T4 has z4=0, so C6 has this unique upper extremizer when positive.

For the lower bound C6>=-z4 and z4 is monotone under edge addition. The full simplex has z4=binom(n-1,5): fixing one vertex, boundaries of all size-six subsets containing it form an independent spanning basis (the face not containing the fixed vertex is unique, and coning a cycle to that vertex gives its filling). Its positive-dimensional homology vanishes. For n>=6, if an edge is missing, choose a size-six set containing it. The boundary of this simplex contains a five-face with that missing edge, so it is in the full simplex cycle space but not the original clique chain space. Thus z4 is strictly less and the lower extreme can be attained only at K_n. For n<6 z4=0; beta3=0 until n>=8 by the previous bound. This establishes all boundary cases.

As a further consequence, the global maximum of b6 is (n-3)binom(n,4)-binom(n-1,5), uniquely K_n for n>=4. For m odd >=5, and m even >=8, A24's b_m are respectively k4 and (n-3)k4, whose sharp clique-cap maxima are the usual balanced clique-count extrema. The exceptional m=4 remains distinct: [previous theorem](a4-blowup-extremum-agent36.md) gives eventual sharp K4-free max, not all orders, and two-way clone averaging can fail there.

## 4. Prior context and reproducibility

Beers & Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, Theorem 10 ([publisher full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html), arXiv:2502.21294), already proves the fixed-dimensional maximum beta_j for arbitrary graphs. This numerical Betti bound is not a novelty claim here. Zykov clique symmetrization is classical. Our exact cycle-space clone inequality with an arbitrary signed linear clique functional, strict reverse-merge argument for b6, and the sharp A6 torsion/correction conclusions are the specific companion results; scoped literature search not a comprehensive priority audit.

[Exact checker](../sims/a6_extremum_agent36.py) runs Python/NetworkX, direct binary boundary rank using the existing square-rank helper. Local PASS: all 1,252 nonempty graph-atlas graphs through order seven, 12,342 exact two-way vertex clone inequalities for z1,...,z5 and b6, 12,342 edge additions, clique-cap value/uniqueness and signed bounds; 600 seeded graphs orders 4–16, including 574 further clone comparisons. The proof above is analytic for all orders and does not rely on the atlas or random checks. No full homology proof in Lean is claimed.
