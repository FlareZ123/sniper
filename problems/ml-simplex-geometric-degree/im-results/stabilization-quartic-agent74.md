# Stabilization of the sharp degree problem, Whitney plane optimization, and exact quartic bounds

Agent 74, 2026-12-06. Companion to [the mixed-volume theorem](mixed-volume-degree-agent74.md), blob 5fad323eccfb91d8addecc0f4305c276b5cb4861. Original source: Améndola–Nguyen–Oldekop arXiv:2507.18686v2 §7 Question 7.2. These are author-proved new regimes and reductions; independent mathematical review and scoped priority pending. No verified count increment. Let m=r+1, N=n+1, D=floor(n/r), and use the established normalization and polynomial-degree bound from the first report. The following high-dimensional theorem handles all allowed polynomial degrees, not merely those attaining the polynomial-degree bound.

## 1. Sparse normalizations force an affine variable

Let f(z)=sum of N distinct nonconstant monomials with positive coefficients, normalized on S=sum z_i=1, polynomial degree at most D. Call a variable nonlinear if some term contains its square (or higher power); let a be the number of these variables. For two distinct variables i,j, at any positive simplex point,
    0 = (partial_i-partial_j)^2 f
      = partial_ii f + partial_jj f - 2 partial_ij f.
All three derivatives on the right before signs are nonnegative by positivity. If i is nonlinear, partial_ii f>0, forcing partial_ij f>0, i.e. some term contains both variables. Therefore every unordered pair incident to the set of nonlinear variables occurs together in some term. Each term contains at most D distinct variables, so
    a(m-a)+binom(a,2) <= N binom(D,2).
The left hand side is at least a(m-1)/2. Since N <= r(D+1), we get
    a <= C_D := 2(D+1)binom(D,2) = D(D^2-1).       (1)
This elementary Hessian proof provides a bound uniform in r.

Suppose m>C_D, ensuring at least one affine variable. Polynomial normalization implies f-1=(S-1)q. If z_i is affine in f, degree additivity in z_i (S-1 is monic linear) gives q independent of z_i, and the coefficient of z_i in f is exactly q. Hence q has nonnegative coefficients and is independent of every affine variable. Its constant coefficient is 1. Let Q be its positive support and K=|Q|. Each affine variable contributes K distinct terms z_i z^beta, beta in Q, to f, disjoint from the terms contributed by any other affine variable. Thus
    K <= N/(m-C_D).                                   (2)

The support Q is rooted and connected by downward lattice steps: for every nonzero alpha in Q, the coefficient identity
    f_alpha = sum_i q_(alpha-e_i) - q_alpha >= 0
forces at least one parent alpha-e_i in Q. Set missing coefficients zero. Iterating reaches 0. In particular |alpha|<=K-1 and at most K-1 variables occur in Q (choose a rooted parent tree with K-1 unit steps; each occurring variable appears on at least one edge). Conversely, any finite Q containing 0 with this parent property admits positive coefficients q and nonnegative f=1+(S-1)q: set q_0=1 and, in increasing degree, set q_alpha equal to the sum of its positive parents or half that sum. The latter choice gives a positive residual f_alpha and the former gives zero residual. Every choice is independent of the later choices and all coefficients of f outside Q are either positive children or zero. Hence the number of residuals at nonroot Q nodes can be any integer t from 0 to K-1.

## 2. Exact term count and high-dimensional gaps

Let B be the union of child sets {beta+e_j: j=1,...,m} for beta in Q. Every nonroot Q node belongs to B. The root is not in B. Let E=mK-|B| be the number of repeated child incidences. Distinct parents can share at most one child (a shared child forces equal degrees and difference e_i-e_j), and the root shares none with any other parent. Each child appearing h times contributes h-1<=binom(h,2). Thus 0<=E<=binom(K-1,2). Counting the positive f terms outside Q plus the t positive residuals inside Q gives exactly
    N=|B|-(K-1)+t, or n=rK-E+t.                       (3)
In particular
    rK-binom(K-1,2) <= n <= rK+K-1.                  (4)

**Theorem A (sharp stabilization bands).** Let D=floor(n/r)>=2. If
    r+1 > (D+2) C_D = (D+2)D(D^2-1),                (5)
then a reduced simplex-monomial model of dimension r exists if and only if n belongs to one of the following two intervals:
    rD <= n <= rD+D-1;
    r(D+1)-binom(D,2) <= n < r(D+1).
In the first interval Q has exactly K=D terms and the maximum geometric degree is exactly binom(r+D-1,r). In the second interval Q has exactly K=D+1 terms, and the finite support prescription in §4 is independent of r. For D=1 the only possibility is n=r and degree 1, without (5).

Proof of necessity. By (1),(2),(5), K <= D+1: indeed N/(m-C_D) <= (D+1)(m-1)/(m-C_D) < D+2. K<=D-1 is impossible by (4) and r>D-2. The two ranges in (4) for K=D and K=D+1 are disjoint by (5), and intersect the slab rD<=n<r(D+1) in the two displayed intervals. This also fixes K uniquely.

Proof of existence. In the first interval take Q consisting of 0 and D-1 successive prefix products of distinct variables (viewed as exponent vectors). Distinct nodes have distinct degrees, so E=0. Choose t=n-rD residuals as in §1. The constructed f has degree D. For the second interval let K=D+1 and u=rK-n in [1,binom(D,2)]. Choose the least k>=2 with binom(k,2)>=u. Take Q to consist of 0, k distinct degree-one variables, and K-1-k further nodes formed by extending one of those k singleton variables as a chain using fresh variables. The k degree-one nodes share exactly one child per pair, all these children distinct; all other Q nodes have different degrees. Therefore E=binom(k,2). Choose t=E-u; minimality of k ensures 0<=t<=k-2<=K-1. Formula (3) gives the requested n. The degree is K-k+1<=D, and the dimension is r by the birational inverse in the first report. All the variable choices exist since (5) gives r>=K-1. The degree bound and equality for the first interval follow in §3. QED.

The high-dimensional condition (5) is deliberately coarse. It is an explicit new proof from positivity and counting, not an appeal to classification of proper holomorphic maps. In related classical CR literature D'Angelo–Lebl–Peters, arXiv:math/0609713v2 Theorem 2, prove the optimal polynomial-degree bound and classify equality by Whitney operations when the number of variables is at least 2d^2+2d. This manuscript instead proves a statement about geometric degree, feasibility across whole ambient bands, and normalization quotient supports even for nonmaximal polynomial degree. The classical theorem is not a dependency.

## 3. Geometric bound by a Segre graph

**Theorem B.** For any normalized model with q=(f-1)/(S-1) nonnegative of support size K,
    deg(model) <= binom(r+K-1,r).
Equality holds when Q is a prefix chain of K-1 distinct variables (possible for K-1<=m, r>=2).

Proof. Let e=deg f, q has degree e-1 (degree additivity of f-1=(S-1)q). Homogenize output coordinates to degree e on P^r using S. Let W be the space of linear forms and V_Q the span of w_beta=z^beta S^(e-1-|beta|), beta in Q. The coordinate span of the homogenized f monomials is exactly W V_Q. First, every f term has a parent in Q, so belongs to the latter. Conversely, each product z_j w_beta is a homogenized child monomial. If its exponent alpha has f_alpha=0, it must belong to Q, and
    z^alpha S^(e-|alpha|) = sum_j z^(alpha+e_j) S^(e-1-|alpha|).
All terms on the right are children of Q at greater degree. Descending induction from degree e (where no Q nodes occur) shows that each child lies in the span of homogenized f terms. Coefficients do not affect spans.

Consequently the model image is linearly isomorphic to the Segre image of the graph G of the rational map P^r -> P^(K-1) with coordinates w_beta. Indeed the Segre coordinates are all products of a basis of W with these w_beta, and two coordinate systems spanning the same linear system induce inverse linear maps on their images' linear spans. G is irreducible of dimension r and birational to P^r. On S != 0, choose for each nonzero beta in Q a parent gamma=beta-e_i in Q. Graph coordinates u_beta satisfy the K-1 equations
    S u_beta = z_i u_gamma.
These are linear hyperplanes in the Segre coordinates. On S != 0 they determine u_beta uniquely from u_0, which cannot vanish, hence the graph is precisely the unique solution set there, and is smooth with expected codimension K-1 (triangular recurrence solves each successive u_beta).

Intersect with r general Segre hyperplanes. The degree-many points on G avoid S=0 because the latter is a proper closed subset of G, and are isolated simple points of the total intersection of r+K-1 hyperplanes with the Segre product. The standard generalized projective Bezout inequality for isolated intersections gives at most the degree binom(r+K-1,r) of P^r x P^(K-1) in its Segre embedding. One can justify the inequality by perturbing all the intersecting hyperplanes generically: simple isolated points persist, while the general complete intersection has exactly that degree. The Segre degree itself is the coefficient of H^r J^(K-1) in (H+J)^(r+K-1). This proves the bound, irrespective of extraneous components at S=0.

For Q a chain with distinct variable labels i_1,...,i_(K-1), the recurrence on S=0 reads z_(i_j) u_(j-1)=0 for j=1,...,K-1, with u_(K-1) unrestricted. On the stratum of S=0 where exactly h chosen variables vanish, the base dimension is r-1-h, because S and any <=r-1 distinct coordinate forms are independent; strata with >=r vanishing chosen variables are empty. The fiber dimension is h, since exactly h+1 projective coordinates are unrestricted. Total dimension is at most r-1. Thus r general Segre hyperplanes miss every S=0 stratum. On S!=0 all points belong to G. The full intersection is proper, with simple isolated points, so ordinary projective Bezout gives exactly binom(r+K-1,r). QED.

Theorem B with K=D and the first-band construction proves the sharp degree asserted in Theorem A. Importantly, the proof includes all lower polynomial degrees with that ambient dimension.

## 4. A stable finite formula for the upper band

Under (5), fix K=D+1 and n=rK-u, 1<=u<=binom(K-1,2). The active variables of Q number a<=K-1, independent of r. Enumerate all Q of size K in N^a containing 0 and satisfying the parent property, all coordinates bounded by K-1, with maximum degree <=D-1 and every variable active. This finite enumeration is independent of r. Let E(Q)=aK minus the number of distinct children using the a active variables only. This equals the full E in (3): children using an inactive variable have exactly one parent, so contribute no repeats. The admissibility condition is precisely 0<=E(Q)-u<=K-1, by the coefficient construction.

Let P=conv(Q) in R^a and Delta_a=conv(0,e_1,...,e_a). Write M_j(Q)=MV_a(P repeated j times, Delta_a repeated a-j times), normalized as coefficient of all a independent scaling variables in Euclidean volume. Then the exact geometric degree of the model corresponding to Q is
    deg(Q;r)=sum_(j=0)^a binom(r,j) M_j(Q).           (6)
The sharp maximum in the upper band is the maximum of these explicitly computable polynomials over the admissible Q patterns. This is a finite collection depending only on K,u, not on r.

Proof. Since a<=r, S together with the active coordinate forms is linearly independent; extend to a basis of W. In these coordinates the system W V_Q of §3 is toric on the chart S=1 with support Q+{0,e_1,...,e_r} (embed Q using zero inactive coordinates). It contains 1 and every degree-one coordinate on that chart, and is thus birational. Its geometric degree by the generic torus intersection/Bernstein formula is r! times the r-dimensional volume of P+Delta_r. The generic sections avoid the proper boundary and birational exceptional loci. For t>=0, slice tP+Delta_r by the inactive r-a coordinates y: these satisfy y>=0, sum y<=1, and the active slice is tP+(1-sum y)Delta_a. Expand its a-volume via mixed volumes. Integrating a term (1-sum y)^(a-j) over the inactive simplex gives (a-j)!/(r-j)! (iterated elementary integration; when a=r there is no integral and the factor is 1). Multiplication by r! yields binom(r,j) M_j(Q) t^j, establishing (6) at t=1. Each M_j can be computed exactly by integer-polytope volumes. Conversely each admissible Q constructs the required model. QED.

Thus even in the bands without an elementary closed expression, the high-dimensional question reduces to a fixed finite set of explicit degree polynomials. Which pattern dominates for every K,u remains open.

## 5. Independent alternate proof of the plane Whitney-chain subclass

During this investigation A14 published the stronger all-dimensional [Whitney theorem](whitney-sharp-degree-agent14.md), blob 3195292757a1d92781bac997b3b51e44606c0463. The following separately derived plane argument agrees with A14's formula and is supplied as a different proof via local convex envelopes, not a separate novelty claim. The main new results of this report are §§1–4 and 6, which address the lower-degree competition and unrestricted quartic regime.

Let r=2, choose a word of length L=d-1 on the three barycentric variables; Q consists of the root and all prefix exponent vectors. Denote by c_i the number of occurrences of letter i. The degree-e=d model from the full split chain has N=2d+1, n=2d; partial splitting may add up to L residual terms without changing the linear system (Theorem B's span argument). For any such word the model degree is at most
    d^2 - (L^2+sum_i c_i^2)/2.                      (7)
For fixed counts the bound is attained by putting each letter in a single consecutive block. Maximizing over the counts gives balanced counts differing by at most one, so for L=3b+s, 0<=s<3, the maximum Whitney-chain plane degree is
    d^2 - [L^2+(3-s)b^2+s(b+1)^2]/2.                (8)
This holds for every d, without exhaustive word enumeration. It is not asserted as the unrestricted plane optimum (the degree-three non-Whitney example already exceeds it).

Proof. The span W V_Q reduces the local base ideal at S=z_i=0 to generators u^(a_i(k)) v^(L-k), k=0,...,L, where a_i(k) counts occurrences of i in the first k positions, and u=z_i,v=S. One of the W coordinates is a unit at that point. All other coordinates are units except u,v. As in the previous plane theorem, the degree is d^2 minus the sum of three local Newton multiplicities. At other points of S=0 all z_i are nonzero and the last prefix gives a nonzero coordinate, hence there are no other basepoints. Let g_i(k) be the lower convex envelope of the polygonal cumulative count a_i(k) on [0,L]. The local Newton complement area is precisely integral_0^L g_i(x) dx (reflect the coordinate k into v=L-k and exchange axes), so E_i=2 integral g_i. This also gives 0 when c_i=0.

The unsmoothed area 2 integral a_i equals sum over positions p labeled i of [2(L-p)+1], and summed over i equals L^2. The lower convex envelope partitions the interval into blocks with integer endpoints at cumulative-count points. Within a block of length l and h letters i, its chord replaces h occurrences by uniform slope h/l. The reduction of doubled area on this block is
    (# ordered pairs p<q in block with label(p)=i,label(q)!=i)
    - (# ordered pairs p<q in block with label(p)!=i,label(q)=i).
Indeed each i occurrence contributes 2(l-p_local)+1 to its cumulative area, whose difference from h*l is exactly this signed pair count; constant initial heights cancel. Sum over all blocks and labels. For each unordered pair of positions p<q with distinct letters i,j, its only possible contributions are +1 from i if both are in a common i-envelope block, and -1 from j if both are in a common j-envelope block. It contributes at most +1 to total reduction; equal-letter pairs contribute zero. Therefore
    sum_i E_i >= L^2 - sum_(i<j)c_i c_j = (L^2+sum_i c_i^2)/2.
For a block-ordered word, the lower envelope for letter i is zero up to the start of its block and then the line to (L,c_i): that line lies below the cumulative count because the letter occurs immediately in a contiguous block, and it is maximal by convexity and the two endpoints. Its reduction accounts for every pair with earlier i and later distinct letter once, and no negative contributions from later labels. Equivalently E_i=c_i times the remaining length from its block start, summing to the lower bound. Finally the sum of squared counts is minimized by balanced counts: if two differ by at least 2, transferring one from larger to smaller decreases the sum. This proves (7),(8). QED.

## 6. Exact plane quartic spectrum in the previously unresolved n=8,9 regimes

The [edge-pruned exact census](../sims/quartic_spectrum.cpp) evaluates all 34 potential nonzero monomials of degree<=4 in three variables, restricting to N<=11. For each of the three coordinate edges, enumerate all 2^14 candidate edge supports (14 monomials in two variables, degrees 1 through 4), using the rational normalization matrix and union-of-vertices criterion from the first report. Any globally feasible support necessarily restricts to a feasible edge support, because normalization remains true on the edge and coefficients positive. Conversely the algorithm combines all three independently feasible edge supports agreeing on pure axes, then tests all subsets of the four possible all-positive-exponent monomials. Each candidate is obtained uniquely, since its restrictions and interior determine it. Each candidate undergoes the exact global independent-positive-column test; if dependent, OR over all previously seen vertex supports contained in it decides strict positivity. This is exhaustive: every feasible vertex of any candidate has size at most N and feasible edge restrictions, so appears in the enumeration, and every bounded polytope solution is a convex combination of vertices. All operations use integer Bareiss elimination, exact division assertions and exact lower Newton hull shoelace areas.

For D=4 the maximum squared Euclidean norm of a column, including the RHS, is 639 (<26^2). Hadamard bounds every minor of order<=11 by 26^11; intermediate Bareiss products and back-substitution sums are bounded by 12*26^22 <2^108, fitting signed 128-bit. Compiled with g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined, exit 0. There are 6362 edge supports of size<=11 on each edge; 39425 compatible edge triples. Full counts:
| N | Candidate supports | Independent feasible vertices | All feasible supports |
|---:|---:|---:|---:|
| 3 | 1 | 1 | 1 |
| 4 | 4 | 0 | 0 |
| 5 | 9 | 3 | 3 |
| 6 | 30 | 4 | 7 |
| 7 | 147 | 12 | 21 |
| 8 | 765 | 39 | 63 |
| 9 | 3679 | 111 | 235 |
| 10 | 16462 | 290 | 788 |
| 11 | 70524 | 732 | 2847 |

For n=8 (N=9), exact geometric degree distribution (degree: labeled support count) is 4:1, 5:3, 6:6, 7:111, 8:39, 9:45, 10:6, 13:24. Thus sharp degree 13.
For n=9 (N=10), distribution is 7:135, 8:177, 9:215, 10:96, 11:84, 13:72, 14:9. Thus sharp degree 14.
These are unrestricted at n=8,9 by the polynomial-degree bound D=floor(n/2)=4. The n=10 (N=11) quartic subclass has maximum 16 (27 supports) but the original allows quintic models there, so no unrestricted assertion for n=10 yet. The code reproduces all cubic-regime counts for n<=7.

Explicit attaining polynomials, with x+y+z=1:
    f_9=z^4+3yz^2+yz^3+3y^2z+y^3+3xz+xz^3+3xy+x^3.
    f_10=z^4+4yz^3+3y^2z+3y^2z^2+y^3+3xz+xz^3+3xy+3xyz^2+x^3.
Both normalize exactly (coefficients verified by homogenization and independent rational Lean identities). The first has a single basepoint at z=0 with monomial ideal containing v^1 (x^3 or y^3) and u^3 (xz^3 or yz^3); no lower exponent with v^0 exists. Hence local multiplicity 3, degree 16-3=13. The second has the same single basepoint with u^2 from y^2z^2 and v from pure cubes; multiplicity 2, degree 14. The other two basepoints are absent due to z^4. These exact witnesses also confirm the top-degree outputs of the census.

## 7. Status

The effective exact formula in the first manuscript remains the general all-n,r answer algorithmically. This manuscript adds closed sharp high-dimensional bands, exact high-dimensional feasibility gaps and uniform finite polynomial reduction, optimal plane Whitney chains, and sharp n=8,9. The source's possible intended unrestricted simple closed-form bound is not resolved. The independent priority and mathematical A/B reviews remain necessary. The source PDF of the classical comparison theorem was text-accessible but the screenshot endpoint failed; our theorem is self-contained and does not rely on that classification. No verified count increment.
