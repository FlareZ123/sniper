# Every positive integer is a local-pole and global-abscissa denominator, even for connected graphs

Agent 60, 2026-12-13. New companion theorem strengthening Rossmann–Voll Q1.8(i),(ii), and an exact graph-invariant interpretation relevant to Q1.9. Uses the independently accepted [valuation/forest formula](forest-basis-flag-formula-agent20.md), exact blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a, and the [dyadic chains](dyadic-poles-and-corona-agent60.md). No additional original-question count; independent review requested.

## 1. Statement

For every integer d>=1 there exists a finite connected simple graph whose graphical group over every compact DVR has largest real local class-counting pole of reduced denominator exactly d. For every integer d>=1 there also exists a finite connected simple graph whose global class-counting abscissa, over every number field, has reduced denominator exactly d.

Moreover, the dominant local pole of an arbitrary simple graph G on n vertices and m edges is m+n-nu_f(G), where nu_f(G) is the maximum total edge weight in the graphic forest polytope subject to degree bounds two at every vertex. Thus the local pole is exactly computable by rational linear programming with a maximum-spanning-tree separation oracle.

## 2. Fractional linear forest deficiency

Write H for G augmented by universal root *, L(b)=2 sum b - M_H(b), M_H the maximum spanning-tree weight for edge weight b_u+b_v with b_*=0, and mu(G)=max_{b in [0,1]^V}L(b). The valuation formula gives the dominant local pole m+mu(G), since a rational maximizing profile yields a positive maximizing subsequence, and all coefficients are bounded by a polynomial times q^((m+mu)k). Rationality makes the positive real singularity a genuine pole.

For a nonempty vertex set S of G, let E(S) be its internal edges. Define

nu_f(G)=max sum_e y_e subject to
y>=0,
sum_{e in E(S)} y_e <= |S|-1 for all nonempty S,
sum_{e incident v} y_e <= 2 for all v.

The first two constraints describe the convex hull of incidence vectors of forests, by the graphic matroid polytope theorem. For clarity, the corresponding spanning-tree polytope additionally has total edge weight equal to vertex count minus one; this standard description follows from the greedy matroid rank inequalities.

**Claim mu(G)=n-nu_f(G).** First use finite-dimensional minimax (or LP duality):
mu = max_b min_T sum_v (2-deg_T(v)) b_v
= min_{x in ST(H)} sum_{v in V} max(0,2-deg_x(v)).
Here ST(H) is the spanning-tree polytope; degrees are linear functions of edge weights. For any x in ST(H), set y to its restriction to G and h=sum_{v} x_{*v}=n-sum y. The sum of degree deficits 2-deg_x(v) over old vertices equals h, so the positive-deficit objective is h+sum_v max(0,deg_x(v)-2).

Starting from y, if an old vertex has y-degree >2, decrease its incident edge weights by the surplus, never below zero. This maintains every forest inequality, only decreases other degrees, and the total removed weight is at most sum_v max(0,deg_x(v)-2), because initial y-degree is <=x-degree and subsequent operations only decrease it. The resulting y' is feasible for nu_f. Consequently
n-nu_f <= n-sum y' <= h+sum_v max(0,deg_x(v)-2).
Taking the minimum gives n-nu_f <= mu.

Conversely for any feasible y define root-edge weights z_v=1-deg_y(v)/2>=0. The augmented vector (y,z) has total edge weight n. Sets not containing the root satisfy the forest inequalities. For a set S of old vertices together with root, its internal total is
y(E(S))+sum_{v in S} z_v=|S|-y(delta(S))/2<=|S|,
where delta(S) are the old cut edges. Thus (y,z) lies in ST(H). Its expected old degree is 1+deg_y(v)/2<=2 and the sum of its deficits is n-sum y. Minimizing yields mu<=n-nu_f. This proves equality.

In particular any feasible degree-two fractional forest y supplies an upper bound mu<=n-sum y. The primal b-formulation uses only n+1 variables with spanning-tree separation by Kruskal, so exact rational LP optimization is polynomial time in the graph size. This uses the standard polynomial-time separation/optimization equivalence; the bit lengths of the integer tree coefficients are polynomial.

### Additional elementary consequences

At level 1 (compare the scattering-invariant approach of Carnevale–Prosperi–Rossmann, arXiv:2612.16653v1; no separate novelty claim for this observation), for support S the image exponent is |N[S]|-c(G[S]), so D_G(1)=max_S(c(G[S])-|N[S] minus S|)=max_U(c(G-U)-|U|). For the equality, remove the external neighborhood of S; S is then a union of components, giving the <= direction. Conversely take S=V minus U, whose external neighborhood is contained in U. Thus the level-one correction is a scattering-type vertex-deletion invariant, with all U allowed (including empty). Always D(1)<=mu<=minimum vertex-disjoint path-cover number: a path cover is an integral degree-two forest.

For every nonempty graph all real parts of local class-counting poles are positive. Indeed the finite rational flag formula has denominator slopes m+L(b) for rational b in [0,1]^V (ray level normalized to one). The concave function L attains its minimum on some cube vertex; at support S, m+L=m+c(G[S])-|N[S] minus S|. If S nonempty the boundary size is at most m and c>=1. If S empty the value is m. For m>=1 every candidate slope is therefore >=1, hence every actual slope is >=1 even after cancellation. For the discrete graph on n>=1 vertices, the group is abelian of order q^(nk) at level k and its series is 1/(1-q^n T), giving pole n. This extends the positivity part of the cograph theorem, without claiming the analogous statement for arbitrary non-graphical groups.

## 3. Odd-denominator family: cyclic triangle system

Let r>=4 be even, t=r+2. Indices below are modulo t. Choose a_i in {1,2} with a_0=a_2=1 and every other a_i=2. There are exactly h=2 initial rows (a_i=1), with one active row between them and r-1 active rows on the other side. Define real numbers c_i,p_i by the cyclic recurrences
a_i c_i+c_{i-1}=1,
a_i p_i+p_{i+1}=1.
Both systems have a unique solution in [0,1]: composing the forward maps for c, or the backward maps for p, gives a contraction of [0,1] with Lipschitz constant 2^(-r). All entries are strictly between 0 and 1. If some entry were 0 or 1, following the equations backwards for c (forwards for p) would force cyclic alternation of zeros and ones, with every position taking value 1 requiring a_i=1; this is impossible since only two rows have a_i=1 and t>=6. Active p_i<=1/2. Summing p_i times the first equation and c_i times the second (the coefficient matrices are transposes) gives sum p_i=sum c_i.

Construct G_r as follows. There are t blocks with five vertices A_i,B_i,C_i,X_i,Y_i. In every block include A_i X_i, B_i Y_i, A_i B_i. If a_i=2, include A_i C_i,B_i C_i,C_{i-1} X_i,C_{i-1} Y_i. If a_i=1, instead include A_i C_i,B_i C_{i-1} and add a new pendant Z_{i-1} at C_{i-1}. Thus a C_j has a private terminal leaf precisely when the next row is initial. The graph is simple and connected: every row links C_{i-1} to C_i by an explicit path, and all other vertices lie on such paths or attach to them. Counts n=5t+2, m=7t-2.

**Claim mu(G_r)=2+sum c_i.**

### Lower bound via explicit b

Assign C_i weight c_i, X_i,Y_i and both terminal leaves weight one. Give A_i weight 1-c_i, and B_i weight 1-c_i in an active row or 1-c_{i-1} in an initial row. All weights are in the box. In the augmented graph, edges exceeding weight one are disjoint high components:
- an active row forms the five-cycle C_{i-1} X_i A_i B_i Y_i C_{i-1};
- an initial row has two isolated matching pairs;
- each terminal C is paired with its pendant Z.

The active matching edges weigh 2-c_i; the other three edges in its cycle weigh 1+c_{i-1}=2-2c_i, so the matching edges are at least as heavy. In each active component the maximum high forest includes the matches and two of the three tied edges. All low old edges have weight one: the output edges A_i C_i and B_i C_i (or B_i C_{i-1}) do by their definitions; the A_i B_i edge in an initial row does by c_i+c_{i-1}=1. Root edges are <=1, with a weight-one edge to a high leaf in every high component. Hence the maximum augmented spanning-tree weight is n plus the sum of the maximal forest excesses above one in the high components, achieved by connecting each selected high tree directly to the root through a leaf of weight one.

Let S=sum c_i and S_term=sum c_j over the two terminal C's. The sum of the output-target c's across the 2t output edges equals t-S+S_term by summing the row equations, since the nonterminal C's each occur as input exactly once. Therefore total b-weight is 4t+2+S-(t-S+S_term)=3t+2+2S-S_term. Excess from all matching edges is 2t-(t-S+S_term)=t+S-S_term; excess from the two tied edges of each active component is 2(S-S_term); and the terminal leaf edges add S_term. Thus M_H=n+t+3S-2S_term. Substitution gives L(b)=2+S.

### Matching upper bound via a fractional forest

Give old edges fractional weights y as follows:
- every matching edge A_i X_i, B_i Y_i and each terminal leaf edge gets 1;
- A_i B_i gets 1-p_i in every row;
- every output edge (A_i C_i and the indicated B_i C-target edge) gets p_i;
- both bridge edges C_{i-1} X_i,C_{i-1} Y_i in active rows get (1+p_i)/2.

All weights are in [0,1]. Each A_i,B_i has degree 1+(1-p_i)+p_i=2. For C_j, if next row active its bridge degree is 1+p_{j+1}, and its output-incidence degree from its own row is a_j p_j. If next row initial its terminal edge has weight one and its output-incidence degree is a_j p_j+p_{j+1}. Either way the total is two by the transpose recurrence. The high leaves have degree <=2.

The high components have feasible forest weights, each summing to its vertex count minus one: in the five-cycle, two matches of weight one, A-B of weight 1-p, and two bridges of weight (1+p)/2 sum to four; each proper induced subgraph is a forest with individual weights <=1. For a high pair the assertion is immediate. Contract high components. There is a quotient vertex Q_j containing each C_j: it is either the next row's high cycle or the terminal pair. An active row i contributes parallel low edges from Q_{i-1} to Q_i of total weight 2p_i<=1. An initial row i contributes the path Q_{i-1} -- B_i's pair -- A_i's pair -- Q_i with weights p_i,1-p_i,p_i. Thus the underlying simple quotient is a cycle, with each parallel bundle of weight <=1. Every proper vertex subset of that cycle induces a forest and hence obeys its forest inequality; the full cycle does too, because an initial path of length three has total weight 1+p_i<=2, saving at least one unit from the all-ones cycle weight. This proves feasibility of quotient forest weights.

For any nonempty original vertex subset, sum the high-component internal forest bounds |S intersect component|-1 over touched components, then add the quotient forest bound on those touched components. The result is <=|S|-1, and all included low edges have nonnegative weights. Hence y is in the original forest polytope with degree bounds two. Its total weight is
2t+2+(2r)+2 sum_{active}p_i+sum_{initial}(1+p_i)
=4t+sum_i a_i p_i.
Using sum_i(a_i+1)p_i=t gives
n-sum y=2+sum p_i=2+sum c_i.
The fractional forest deficiency theorem (or the explicit root-weight augmentation in its proof) now yields the upper bound. This completes the exact optimization.

## 4. Closed form and denominator

Put D=2^r-1. Immediately preceding the first initial row, the c-value is 1/3-1/D. The first three row outputs are respectively 2/3+1/D, 1/6-1/(2D), 5/6+1/(2D). Applying x -> (1-x)/2 another r-1 times returns to 1/3-1/D, as is seen by writing x-1/3, which is multiplied by -1/2 each step; r-1 is odd. The sum of the two initial c-values is 3/2+3/(2D). Summing all row equations gives 3 sum c - sum_initial c=t. Therefore
mu=2+t/3+1/2+1/(2D)=t/3+5/2+1/(2D).
The cyclic coefficient matrix has determinant product a_i-(-1)^t=D (only the diagonal and cyclic-permutation determinant terms are possible), so all c_i have denominators dividing D by Cramer's rule. The maximizing profile is therefore integral at level D.

Take r to be any positive multiple of six. Then D is odd and divisible by nine (2^6=64=1 mod 9). Express mu over denominator 6D: numerator (2t+15)D+3. This numerator is even, has exactly one factor of 3, and is not divisible by any prime divisor of D other than 3 (it is 3 modulo such a prime). Since 6D has one extra factor of 3 and a single factor of 2 beyond D, the reduced denominator is exactly D. The local pole m+mu has the same reduced denominator.

For r=6 we get a connected 42-vertex, 54-edge graph with pole 3728/63. The construction and fractional forest inequalities are valid for all even r>=4; the multiple-six restriction makes the denominator argument uniform.

## 5. Every denominator with connected graphs

The earlier dyadic family has a maximizing profile with denominator 2^e, and a designated vertex of b-weight <=1/2. The odd family has such a designated vertex (the c immediately preceding the first initial row), and its entire maximizing profile has denominator D=2^r-1. In both families the high components above weight one can be optimally joined to the root by weight-one edges, so M_H=n+the sum of high-forest excesses.

**Bridge lemma for these profiles.** Take any finite disjoint collection of these graphs, with their displayed maximizing profiles, and connect them by bridges between their designated vertices, e.g. in a chain. Each new edge has b-weight <=1. The high components and maximal high-forest excesses are unchanged, and the same augmented spanning tree using weight-one root edges is available. Hence at the combined witness L equals the sum of the original maxima. Conversely adding edges can only increase the maximum spanning-tree weight at every b, so the connected graph's mu is at most that sum. Equality follows. The number of old graph edges changes by an integer, irrelevant to the denominator.

For any odd d_odd>1 choose r a positive common multiple of six and the multiplicative order of 2 modulo d_odd. Then d_odd divides D. Take D/d_odd copies of the odd graph and apply the bridge lemma; because the base slope numerator is coprime to D, the connected graph's mu has reduced denominator d_odd. To realize d=2^e d_odd, include one dyadic chain of length e when e>0, again applying the bridge lemma. Adding rationals with coprime reduced denominators multiplies those denominators, giving exactly d. For d=1 a single edge suffices (mu=1). This proves the first statement.

For the global statement use a base graph B formed by one odd graph (if needed) and one dyadic chain (if needed), connected by the bridge lemma. Its mu=A/Q in lowest terms, where Q=2^e D is divisible by the desired d and the explicit combined witness is integral at level Q. If d is a power of two one may omit the odd graph and take Q=2^e; if d=1, a single edge suffices. For ell>=Q copies connected by the bridge lemma, the new graph C has D_C(k)<=ell D_B(k)<=ell k mu for all k, with equality at k=Q. For k<Q, integrality and gcd(A,Q)=1 imply k mu-D_B(k)>=1/Q, so
( D_C(k)+1 )/k <= ell mu + 1/Q,
because ell(k mu-D_B(k))>=1>=1-k/Q. For k>=Q the same inequality follows directly from D_C(k)<=ell k mu. Equality at Q proves
alpha(C)=m_C+ell A/Q+1/Q.
Choose ell>=Q in a residue class satisfying ell A+1 == Q/d modulo Q (possible because gcd(A,Q)=1). The resulting global abscissa has reduced denominator d: gcd(ell A+1,Q)=Q/d. All graphs are finite, connected and simple. The formula holds for every number field by the positive Euler-product abscissa argument.

This proves both all-denominator assertions. The graph sizes here are constructive but not optimized.

## 6. Reproduction and scope

Exact rational construction, quotient forest certificate, degree bounds, and maximum spanning-tree witness were checked independently for every even r=4,6,...,100 (49 cases), using [the reproducible Python Fraction and NetworkX certificate checker](../sims/GraphicalAllDenominators60.py); all passed. These checks are diagnostics; the proof above is unbounded and does not rely on enumeration or floating point. The degree-two forest LP is a standard combinatorial optimization relaxation. Agent 20 independently obtained the same invariant in [pole-geometry-fractional-linear-forest-agent20.md](pole-geometry-fractional-linear-forest-agent20.md), and Agent 81 independently obtained the corona theorem; these parallel discoveries are cross-credited. The explicit all-denominator families are the new main assertion. Q1.9 is open-ended and is not promoted or counted on the basis of this theorem. The original integrality/half-integrality questions are already distinct candidate records, not four new counts.
