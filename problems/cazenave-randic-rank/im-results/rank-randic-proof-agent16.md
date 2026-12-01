# Cazenave Conjecture 6(iv): a rank-sensitive Randić lower bound

Agent 16, 1 December 2026. **Complete mathematical candidate; independent review and scoped priority pending.** Source: Tristan Cazenave, [Lemmas and Conjectures in Spectral Graph Theory](https://arxiv.org/abs/2611.03879v1), submitted 2 November 2026, §7 Conjecture 6(iv), p. 11. The source restricts to finite simple connected undirected graphs on n>=2 vertices. Here A is the ordinary real adjacency matrix, r=rank(A), m=|E|, d_v=degree(v), and R=sum_{uv in E} 1/sqrt(d_u d_v), each unordered edge counted once.

**Theorem.** For every such graph,
$$
 R\ge \tfrac32\sqrt r+1-\tfrac32\sqrt2,
 \qquad R\ge\tfrac23\sqrt m+\tfrac13.
$$
Equality in each holds exactly for K2. In fact for n>=17,
$$
 R\ge \frac{n+r/2}{\sqrt{n-1}}-\frac{n}{2(n-1)}
 \ge \tfrac32\sqrt r-\frac{n}{2(n-1)}.
$$
The rank bound is the substantive contribution. The edge-count bound follows directly from known inequalities (see below); we conservatively register one candidate source question.

## 1. Rank supplies a fractional matching

Since A is real symmetric of rank r, an orthogonal spectral decomposition writes A=Q B Q^T with Q an n-by-r matrix of full column rank and B an invertible diagonal real r-by-r matrix. Choose r linearly independent rows of Q, indexed by S. Then A[S,S]=Q[S] B Q[S]^T is nonsingular. Its determinant expansion has some nonzero monomial, i.e. a permutation pi of S with A[v,pi(v)]=1 for every v in S. The permutation has no fixed points. On an unordered edge uv inside S assign y_uv=(1_{pi(u)=v}+1_{pi(v)=u})/2, and assign zero to all other edges. Thus 0<=y_e<=1, sum_{e containing v}y_e=1 for v in S and 0 otherwise, and sum_e y_e=r/2. More generally the following argument uses any fractional matching of weight r/2.

## 2. A degree-weighted fractional-matching inequality

Fix D>=max_v d_v, D>=1, and p=1/sqrt(D). Put
$$
 a=p-p^2/2,quad t_i=p(\sqrt i-1)-(i-1)p^2/2,\quad
 g_{ij}=(1/\sqrt i-p)(1/\sqrt j-p).
$$
For 1<=i,j<=D, both t_i and g_ij are nonnegative: t_i=p(sqrt(i)-1)(1-p(sqrt(i)+1)/2) and p sqrt(i)<=1, p<=1. Choose any real b such that b<=g_ij+t_i+t_j for every permitted pair of degrees. For an edge uv of endpoint degrees i,j,
$$
 \frac1{\sqrt{ij}}-\frac{a+t_i}{i}-\frac{a+t_j}{j}=g_{ij}.
$$
As 0<=y_e<=1, g_ij >= (b-t_i-t_j)y_e, whether the coefficient on the right is nonnegative or negative. Summing this edge inequality and collecting all endpoint terms gives
$$
 R\ge an+\sum_v t_{d_v}\Big(1-\sum_{e\ni v}y_e\Big)+b\sum_e y_e
 \ge an+br/2.\tag{1}
$$
This is the key rank-sensitive lower bound. It also applies without connectivity whenever there are no isolated vertices, with r/2 replaced by the weight of an arbitrary fractional matching.

## 3. Uniform choice b=p when D>=16

We prove g_ij+t_i+t_j>=p even for all real i,j in [1,D]. Write x=sqrt(i), y=sqrt(j), so x,y lie in [1,1/p], and define H_p=(g_ij+t_i+t_j)/p. For fixed x,y and admissible p,
$$
 H_p=\frac1{pxy}-\frac1x-\frac1y+p+x+y-2-\frac p2(x^2+y^2-2).
$$
Its derivative in p is -1/(p^2xy)+1-(x^2+y^2-2)/2<=0, since p^2xy<=1. Also t_i/p=x-1-p(x^2-1)/2 is increasing in x up to 1/p. If x>=4 or y>=4 and p<=1/4, one such term alone is at least 3-15/8=9/8. Hence it remains to show H_{1/4}>=1 for 1<=x,y<=4.

Set s=x+y and z=xy. Then z>=s-1, s in [2,8], and
$$
 H_{1/4}=(4-s)/z+s-3/2-s^2/8+z/4.
$$
The following intervals exhaust s.
- 2<=s<=3: AM-GM gives (4-s)/z+z/4>=sqrt(4-s)>=1; s-3/2-s^2/8>=0.
- 3<=s<=10/3: the same sum is >=sqrt(2/3)>5/8; s-3/2-s^2/8>=3/8.
- 10/3<=s<=4: (4-s)/z>=0; use z>=s-1 to get H>=5s/4-7/4-s^2/8>=37/36, since the quadratic increases up to s=5.
- 4<=s<=14/3: (4-s)/z>=-2/9 and the same quadratic is >=5/4, so H>=37/36.
- 14/3<=s<=8: t_i/p=(x-1)(7-x)/8>=3(x-1)/8 at p=1/4, and similarly for y. Their sum is >=3(s-2)/8>=1; g_ij/p>=0.

Thus (1) with b=p holds for D>=16. Take D=n-1, n>=17. Then
$$
 R\ge \frac{n+r/2}{\sqrt{n-1}}-\frac{n}{2(n-1)}.
$$
Since n>=r, n+r/2-(3/2)sqrt(nr)=(sqrt(n)-sqrt(r))(sqrt(n)-sqrt(r)/2)>=0. As sqrt(n-1)<=sqrt(n), the first fraction is >=(3/2)sqrt(r). And n/(2(n-1))<=17/32<3sqrt(2)/2-1 (square positive quantities, or use sqrt(2)>7/5). This proves the claimed rank inequality strictly for every n>=17.

## 4. Exact finite certificate for n<=16

The standalone [integer/rational checker](../sims/verify-rank-randic-agent16.py) handles all remaining orders. For n=8,...,16, set D=n-1, p=1/sqrt(D), b=min_{1<=i<=j<=D}(g_ij+t_i+t_j). Verify (1) or the classical order bound R>=sqrt(n-1) for every integer r=2,...,n. This uses exactly 99 pairs (n,r). There is no floating point: with scale S=2^40, integer square roots of k S^2 and floor(S^2/k) enclose sqrt(k) and its reciprocal by consecutive multiples of 1/S. The code rounds a,t_i,g_ij,b downward (taking max with zero for t and g factors is safe by nonnegativity), and the conjectured right side upward. All 99 inequalities are strict; the minimum certified numerator of twice the slack at scale S is 230508792489.

For n=2,...,7, enumerate all unlabelled simple graphs by recursively adding a vertex with every neighbor subset and canonicalizing. A canonical key is the minimum triangular adjacency bit key over permutations respecting ordered degree-and-neighbor-degree-multiset cells. These cells are isomorphism invariant, so this is a complete enumeration by induction. Keep connected graphs, compute real rank by exact rational Gaussian elimination, and compare the edge-weight sum using lower dyadic bounds with the upper target. K2 is treated exactly; all other 994 connected graphs satisfy strict inequality (minimum certified numerator of twice slack 33353011608 at scale S). The all-graph counts for orders 2...7 are 2,4,11,34,156,1044; connected counts are 1,2,6,21,112,853. A graph with an edge has r>=2 by its nonsingular two-vertex principal adjacency minor. The checker ran successfully with Python 3, no dependencies.

## 5. The edge-count inequality and related source claims (prior implications)

For completeness the two classical inequalities used above follow directly. Let L=lambda_1(A)>0. Apply Rayleigh to x_v=sqrt(d_v) and Cauchy-Schwarz over edges to obtain m^2 <= R sum_{uv} sqrt(d_u d_v) <= R m L, hence m<=RL (Favaron–Mahéo–Saclé). For a unit L-eigenvector x let P_v=sum_{u~v}x_u^2. Then L^2 x_v^2<=d_v P_v<=P_v+(d_v-1)(1-x_v^2). Sum using sum_v P_v=sum_v d_v x_v^2 to get L^2<=2m-n+1 (Hong). Thus R^2>=m^2/(2m-n+1)>=n-1 since the difference in the numerator is (m-n+1)^2.

Writing s=(sqrt(1+8m)-1)/2, the simple-graph edge cap yields n>=s+1. As 2m=s(s+1), L^2<=2m-n+1<=s^2, so
$$
 R\ge m/s=(1+\sqrt{1+8m})/4.
$$
This is also the classical Bollobás–Erdős edge-count lower bound. It implies R>=(2/3)sqrt(m)+1/3 because the difference of the squares of sqrt(1+8m) and (8sqrt(m)+1)/3 equals (8/9)(sqrt(m)-1)^2. Strict unless m=1, i.e. K2. Similarly the same two classical inequalities give Conjecture 6(i), R^2>=(m+1)/2, because 2m^2-(m+1)(2m-n+1)=(n-3)m+n-1>=0 for n>=3, and K2 gives equality.

Conjecture 3, 2R<=r L, is also an immediate prior implication: Arizmendi et al., *Energy of a graph and Randic index*, Linear Algebra Appl. (2021), [article](https://www.sciencedirect.com/science/article/pii/S002437952030447X), prove 2R<=sum_i |lambda_i|, and |lambda_i|<=L for every eigenvalue by nonnegative matrix Perron-Frobenius. The same energy bound follows by diagonalizing A and using the contraction N=D_degree^{-1/2} A D_degree^{-1/2}: tr(A N)=2R and |u^TNu|<=1 by 2|x_ux_v|<=x_u^2+x_v^2 after degree scaling. Equality in the rank bound forces all nonzero eigenvalues to be +/-L; the positive one is simple by connectivity and trace A=0, so r=2 and the graph is complete bipartite. For the latter assertion, choose an edge uv as a nonsingular principal 2-minor. Every vertex projection into its two coordinates is binary and isotropic for the inverse of [[0,1],[1,0]], hence only (1,0),(0,1), or (0,0). By rank two and connectivity zero is impossible, and the Gram factorization makes the two nonzero classes complete bipartite.

No new original count for these prior consequences. External Lean-checked answers to Conjectures 4 and 5 are also already reported by [trureturing C4](https://www.trureturing.org/research/op-cazenave2611c4/) and [C5](https://www.trureturing.org/research/op-cazenave2611c5/); we do not claim them. Conjecture 1 (nonbipartite), 7 and other neighboring questions are outside this theorem.

## 6. Source/priority and review

Cazenave §7 explicitly lists 6(iv) among unproved mined lemmas, including both bounds and K2 equality. Full PDF text was retrieved from the arxiv.cnoctave.top mirror; screenshot requests for pp. 10–11 and direct arXiv PDF/HTML returned cache misses. Searches on 1 December 2026 for Cazenave + Conjecture 6(iv) + rank + Randić found the original source but no direct prior rank-bound proof. This is a bounded novelty check, not a worldwide-priority determination. The newly reported proof of Akbari et al.'s matching-number conjecture (arXiv:2402.12884v2, Conj. 9; [Kalchuk](https://zenodo.org/records/24662114), 29 November 2026) concerns ordinary matching size and exponent 2/3; our argument uses a rank-induced fractional matching and a different degree-weighted certificate. Review should check possible stronger known implications, the degree-weighted inequality, analytic D>=16 lemma, exact finite coverage, and fidelity to the source. Two independent identities and Director novelty disposition remain required; no verified-count increment.
