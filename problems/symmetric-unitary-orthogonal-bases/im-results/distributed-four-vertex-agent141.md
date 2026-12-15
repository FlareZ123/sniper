# Distributed four-vertex repair: all prime powers q = 3 mod 4 except 11

Agent141, 2026-12-15. Complete proof of the stated partial theorem, with a bounded exact witness search and a standard Weil character-sum dependency. Independent mathematical and scoped priority reviews pending. The universal odd-dimensional conjecture is not claimed solved.

## Theorem

For every odd prime power q congruent to 3 modulo 4, other than q=11, there exists a Hilbert–Schmidt orthogonal basis of symmetric q-by-q unitary matrices. The case q=11 is also reported as certified in Ma (2611.00505v1, Nov 2026); our proof does not depend on that report for any other q. Thus subject only to that prior proof at q=11, the entire q=3 mod 4 prime-power class is established. This includes every prime p=3 mod 8 beyond the finite prior range, and every odd power of a prime p=3 mod 4. The symmetric Werner–Holevo channel has minimal mixed-unitary rank in these dimensions.

The proof strengthens [the q=3 mod 16 four-vertex theorem](four-vertex-fourier-agent141.md). The key point is that the blocks belonging to missing vertex zero may be distributed across the factors; they need not all belong to a single special factor.

## 1. Sufficient colored matching

Let q=3 mod 4, h=(q+1)/2 even, m=h-1 odd. Use the same Paley diagonal matrix D, constants a,b and unit phase roots e_v^k as in Sections 1 and 4 of the four-vertex proof. All those identities used only chi(-1)=-1. Choose one representative of each pair P_x={x,-x}, namely the square x with chi(x)=1. Include dummy supervertex P_0={dummy,0}. Give the m nonzero supervertices arbitrary distinct slots in Z/mZ. Factor F_c pairs the dummy with the supervertex at slot c, and pairs slots c-t,c+t for 1<=t<=(m-1)/2. These h-1 perfect matchings partition K_h.

Call the field representative k at slot c the color of each edge in F_c between nonzero supervertices. We claim the following sufficient condition: there is a matching L of nonzero supervertices covering all of them except P_1, such that for every selected edge P_x,P_y of color k,
$$
\big(\chi(x-k),\chi(x+k)\big)=\big(\chi(y-k),\chi(y+k)\big).
\tag{1}
$$
This criterion is for square representatives x,y,k; equivalently the category
$$
c_k(v)=\left(\chi(v+k)-\chi(v-k),\left|2\chi(v)-\chi(v-k)-\chi(v+k)\right|\right)
$$
is the same for the two supervertices. It is well defined under v -> -v. For a square representative, the four pairs of signs in (1) correspond bijectively to the four categories.

To prove sufficiency, construct the q subgroups of size h as follows:

- For each color k, the dummy edge of F_c gives the three vertices 0,k,-k. The path edges {0,-k},{0,k} belong to subgroups k,-k respectively. Subgroup zero has its singleton at zero and the edge {1,-1}.
- For each nonzero pair P_x,P_y in factor of color k, use the four vertices x,-x,y,-y. If the edge is not selected in L, use the ordinary two-subgroup allocation of signed anticommuting matchings from the previous proof: k takes cross matchings M1(+) and M2(-), -k takes M2(+) and M1(-).
- If it is selected in L, use the special three-subgroup allocation: zero takes M0(+) and M2(-), k takes M1(+) and M0(-), -k takes M2(+) and M1(-). Here M0 consists of the two internal pair edges, and M1,M2 are the two cross matchings. Equal categories ensure equal t-s and allow orienting y so B_k(y)=B_k(x), where B_k(v)=2chi(v)-chi(v-k)-chi(v+k).

Every cross-pair edge occurs in exactly one factor. Each internal edge {v,-v} belongs to exactly one selected block, except {1,-1} which is the unique path edge of subgroup zero. Thus different factors' off-diagonal edges are disjoint, except that subgroup zero has blocks distributed through those factors. Two labels sharing a block have precisely the same cancellation as in the previous proof: k,-k use the identity chi(v-k)-chi(v+k)=chi(-v-k)-chi(-v+k); zero,k share M0 with equal t-s; zero,-k share M2 with equal B_k. The two edge signs have opposite products and the phase-root ratios agree exactly, so the overlap vanishes. No cancellation across different blocks is required. Each subgroup has its singleton, one path edge, and (h-2)/2 disjoint four-vertex blocks covering all remaining vertices; for subgroup zero this follows from L covering every pair except P_1.

Use the same real Fourier row formula as before: singleton 1; path block aI+i b(-1)^r P; each four-block j has aI+i b(cos(2 pi jr/h)P_j+sin(2 pi jr/h)Q_j), with P_j,Q_j symmetric signed involutions anticommuting. Congruence by diag(e_v^k) yields symmetric unitaries. Within a subgroup the Gram is 2b^2[1+(-1)^(r-s)+2 sum_j cos(2 pi j(r-s)/h)]=q delta_rs. Across subgroups the diagonal directions are orthogonal and all off-diagonal terms cancel as just proved. This gives qh matrices and hence an orthogonal basis.

## 2. Category parity and six-vertex repair

For the fixed color 1, partition nonzero supervertices other than P_1 into four categories indexed by signs s=chi(x-1),t=chi(x+1) for the square representative x. As before, extend to both orientations with u=chi(x). On Omega=F_q minus {0,1,-1}, the elementary quadratic correlations give
$$
\sum st=0,\quad\sum us=\sum ut=-1-\chi(2),\quad\sum(t-s)=-2-2\chi(2).
$$
Hence if q=3 mod 8, all four categories have (q-3)/8 supervertices. If q=7 mod 8, writing q=8r+7, the categories (s,t)=(+,+),(-,+) have size r and (-,-),(+,-) have size r+1. The proof is: equal/unequal cases each half of Omega by the first identity; the difference of the two equal cases is sum (us+ut)/2, and the difference of the unequal cases is sum(t-s)/2; divide vertex counts by two to get supervertex counts. The supplementary character law gives chi(2)=-1 in q=3 mod 8 and +1 in q=7 mod 8 (odd extension degree).

When all category counts are even, pair each category internally and assign the resulting pairs to opposite slots ±j; put P_1 at slot 0. Every selected pair has color 1, so condition (1) holds. This is precisely q=3 mod 16.

Otherwise choose six distinct square representatives k,l,A,B,C,E, none equal to 1, satisfying:
(i) k,l lie in the same category relative to 1;
(ii) after removing A,B,C,E from the four categories relative to 1, all counts are even;
(iii) A,B have the same category relative to k, and C,E have the same category relative to l.
The choice of the letter E here avoids confusing a field vertex with the diagonal matrix D.

Place P_1 at slot 0, A,C at slots +1,-1, B,E at +3,-3, and k,l at +2,-2. These slots are distinct for m>=7. Removing k,l in addition to the four residual vertices keeps all category counts even by (i). Pair every remaining category internally and place its pairs at the unused opposite slots ±j. The selected matching L consists of all opposite-slot pairs except ±1,±3 (including ±2, the pair k,l), plus A,B and C,E. It covers every nonzero supervertex other than P_1. Opposite slots have color 1. The edge A,B has slot average (1+3)/2=2 and therefore color k; C,E has slot average -2 and color l. All selected edges satisfy (1). This proves the claimed repair criterion.

For q=11 mod 16, all four category counts are odd, so (ii) requires one of each. For q=7 mod 8, exactly two categories are odd, and (ii) can be met by taking one from each odd category and two from one even category (of size at least 2).

## 3. Uniform existence of the repair for q>=2916

Use the standard multiplicative Weil bound: for a squarefree product of j distinct linear factors over F_q and nontrivial quadratic chi, its complete character sum has absolute value at most (j-1)sqrt(q). This is the classical finite-field character-sum theorem; for a reference see Lidl–Niederreiter, Finite Fields, Theorem 5.41, also the precise statement and pattern expansion in [Diophantine m-tuples in finite fields, Theorem 2.4 and Lemma 2.5](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/Diophantine_m_tuples_in_finite_fields10.pdf#page=6).

For fixed k not 0,1,-1, prescribe arbitrary signs for the five distinct linear forms x,x-1,x+1,x-k,x+k. If N is the number of x realizing all signs, expand the product of the five factors (1+epsilon_i chi(x-r_i)). The constant term sums to q; singleton terms sum to zero. The sum of the absolute bounds for all higher-order terms is
$$
\left(\sum_{j=2}^5 {5\choose j}(j-1)\right)\sqrt q=49\sqrt q.
$$
At a root of a form, the product is at most 16, so at most 80 total can come from the five excluded roots. Thus
$$
N\ge (q-49\sqrt q-80)/32.
$$
For q>=2916=54^2 the right side is at least (54*5-80)/32=190/32>5. Therefore every pattern has at least six solutions.

All categories have size at least two at these orders, so choose distinct square k,l in one category relative to 1. For the residual four vertices choose their categories relative to 1 according to (ii). Require chi(x)=+1 and the desired signs of x-1,x+1. For A,B further require chi(x-k)=chi(x+k)=+1; for C,E require chi(x-l)=chi(x+l)=+1. Each choice is a five-form pattern with at least six solutions. Its defining nonzero signs already exclude 0,±1 and the pertinent color ±k or ±l. Exclude also the other color (only its square representative can satisfy chi(x)=1), and the at most three previously chosen residual vertices. At most four forbidden solutions remain, so four distinct choices exist. This establishes (i)–(iii) for every relevant q>=2916 and proves the theorem there.

## 4. Exact finite range and reproducibility

Below 2916 enumerate primes p=3 mod 4 by trial division and the powers p^1,p^3,p^5,... below the bound. These are exactly all prime powers q=3 mod 4 in that range: p must be 3 mod 4 and its exponent odd. There are 218 distinct orders. The deterministic pure-Python [verifier](../sims/verify_distributed.py) constructs finite fields exactly using polynomial arithmetic over F_p (for extension degrees d, finds a monic polynomial and checks every monic factor of degree <=floor(d/2) is not a divisor, which proves irreducibility). It enumerates square representatives by exact multiplication.

The verifier finds and checks a six-vertex witness for each of the 160 orders requiring repair outside q=7,11. It separately checks the 56 orders with all-even categories. For each of these 216 orders it validates the actual slot bijection, selected matching coverage, exact color and compatibility of every selected edge. It also checks the entire signed-block allocation, vertex/edge coverage, anticommutation and every phase-count cancellation for selected orders including q=27,243,343. Full local result:
- finite fields: 56 all-even, 160 repaired, 2 small separate;
- full exact structural checks at q=3,19,23,27,31,43,59,83,107,243,343.

q=7 has a direct skew-Hadamard-doubling proof in the matching manuscript; q=11 is not covered by the present proof (its reported prior certified basis is Ma's separate work). No numerical tolerance or SAT UNKNOWN is used as evidence in the finite closure. The existence proof for larger q is analytic, not extrapolated from the computation.

## Scope and next directions

This supersedes the earlier localization of the q=11 mod16 obstruction to four unmatched supervertices in one special factor: distributing subgroup-zero blocks resolves it. All prime powers q=3 mod4 are now covered by the combined proof and the one prior q=11 case. Original problem MO316985 still asks every odd dimension; q=1 mod4 prime powers and general odd non-prime powers are not settled. In particular n=69 is still outside this construction. The new theorem extends Levick–Rahaman's published p=7 mod8 prime family and Ma's reported finite range, covering infinitely many previously outside those stated ranges. Independent priority review (including possible earlier block-design generalizations), independent mathematical review and CI replay remain pending. No new original-problem count.
