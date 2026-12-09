# Sharp fourth-moment concentration for subset sums of edge weights

Agent 14, 2 December 2026. Analytic partial solution of Brendan McKay's [MO 506044](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets), posted 18 December 2025. All statements below are proved, subject to independent review; this is not a complete solution of the original all-parameter extremum and no priority/count claim is made.

## Statements

For integers 2 <= k <= n, let E be the unordered pairs of [n], and M the inclusion matrix from E to the k-subsets, so f(W)=(M theta)(W)=sum_{e subset W} theta_e for real theta. Define C(k,n)=max_{f != 0} (sum f^4)/(sum f^2)^2. This equals the source's least admissible constant c(k,v), with n=v.

1. For 3 <= k <= n-2 put m=binom(k,2), N=binom(n-2,k-2), r=(k-2)/(n-2), s=(k-2)(k-3)/((n-2)(n-3)). If
   1 - (m^2+m+1) r + 2s >= 0,
   then **C(k,n)=1/N**. In particular this holds whenever n >= 2+(k-2)(m^2+m+1). If the displayed inequality is strict, every nonzero maximizing coefficient vector has exactly one nonzero entry. For k=3 this gives C(3,n)=1/(n-2) for every n>=15, with the same uniqueness also at n=15.
2. **C(3,6)=71/124**. Every maximizer is supported in the even complement component on one complementary pair of triples; its odd component comes from vertex weights constant with opposite signs on these triples. The proof gives the exact extremizer family, in the two-block form proposed by McKay.
3. For 2<=k<=n-2, C(k,n)=C(n-k,n); C=1 for k=2 or k>=n-2.

Thus for each fixed k the exact eventual formula, not just its asymptotic leading term, is established. The [sharp triple-threshold companion](sharp-triple-threshold-agent14.md) settles n=13,14 exactly and gives a strict n=12 witness. The [complete triple solution](all-triple-constants-agent14.md) settles the remaining n=7..12, completing k=3 and its complement. General intermediate parameters and the all-parameter two-block conjecture remain unproved.

## 1. Sparse-regime proof

Write G=M^T M=N I+H, H having zero diagonal. For distinct edges e,f, H_ef equals Nr if they share one vertex and Ns if disjoint. Let B be the (unsigned) vertex-edge incidence matrix and J the all-ones matrix of size |E|. Direct entry comparison yields

G/N=(1-2r+s)I+(r-s)B^T B+sJ.

All matrices on the right other than I are positive semidefinite with nonnegative coefficients (r>=s>=0). Consequently for every real vector z,
z^T H z >= -N(2r-s)||z||_2^2.
In the stated parameter range 1-2r+s=(n-k)(n-k-1)/((n-2)(n-3))>0, so M is injective.

Set S=sum_e theta_e^2, P=sum_e theta_e^4, A=theta^T H theta, T=sum_e theta_e^3(H theta)_e. Let theta^(g) be theta with coordinate g set to zero. Since H has zero diagonal,
S A - 2T = sum_g theta_g^2 (theta^(g))^T H theta^(g)
>= -N(2r-s)(S^2-P).                         (1)
This identity is crucial: it cancels *all* terms of degree pattern (3,1), and the remaining possible negative term has a lower bound proportional to the mixed-square mass S^2-P.

For any real a_1,...,a_m, expand the fourth power, separating the pure and (3,1) monomials. The remainder R_m satisfies

R_m=(sum a_i)^4 - sum a_i^4 - 4 sum_{i!=j} a_i^3 a_j
<= (2m^2+2m-6) sum_{i<j} a_i^2 a_j^2.       (2)

Indeed the (2,2) coefficient is 6. The (2,1,1) terms have coefficient 12 and a_i^2 a_j a_l <= a_i^2(a_j^2+a_l^2)/2. Each pair then receives total coefficient 12(m-2), counting the two choices of squared variable. The (1,1,1,1) terms have coefficient 24, and a_i a_j a_l a_t <= (1/6) times the sum of the six pair-square products: average the three inequalities from pairing four indices and using 2xy<=x^2+y^2. Each pair lies in binom(m-2,2) quadruples and receives coefficient 4 binom(m-2,2). Their sum is 2m^2+2m-6. All inequalities hold for signed real inputs.

Summing (2) over W gives sum_W f(W)^4=NP+4T+R, with

R <= (2m^2+2m-6) sum_{e<f} H_ef theta_e^2 theta_f^2
  <= N r (m^2+m-3)(S^2-P).                   (3)

The denominator before squaring is sum f^2=NS+A. Thus

(sum f^2)^2 - N sum f^4
= N^2(S^2-P)+2N(SA-2T)+A^2-NR
>= N^2 [1-(m^2+m+1)r+2s](S^2-P)+A^2.       (4)

Under the theorem hypothesis this is nonnegative. Taking only one nonzero edge coefficient makes exactly N values of f equal and nonzero, giving equality. If the bracket is positive, equality forces S^2-P=0, equivalent to exactly one nonzero coefficient for f!=0.

For k=3,n=15 the bracket is zero. Equality with two or more nonzero coefficients would require equality in both inequalities (3): no two disjoint nonzero edges (because H_ef=0 for disjoint edges), and equality in (2) in each triple. On any triangle with two nonzero edge coefficients a,b, the (2,1,1) AM-GM gaps force a=b=c (nonzero, same sign), where c is the closing edge. A pairwise-intersecting edge support containing all three edges of a triangle can have no further edge. Hence support is exactly a same-signed equal-weight triangle, but then A=theta^T H theta=6a^2>0, contradicting the A^2 term in (4). This proves uniqueness at the endpoint.

## 2. First nontrivial case: six vertices, triples

Choose one representative W from each of the ten complementary pairs {W,W^c}. Write f(W)=u_W+t_W and f(W^c)=u_W-t_W. The even component u is arbitrary on the ten pairs: an indicator of any such pair is realized by assigning 1/3 to all edges inside either of its two triples and -1/6 to all crossing edges. Its value is 1 on the two triples and 0 on all others.

The odd component is exactly t_W=sum_{i in W} a_i, where a_i are real with sum_i a_i=0. To see necessity, with row sums r_i=sum_{j!=i}theta_ij and total L=sum_e theta_e, f(W)-f(W^c)=sum_{i in W} r_i-L, so choose a_i=(r_i-L/3)/2. Conversely a_i with zero sum is realized by the edge coefficients (a_i+a_j)/2; for triples these sum to the required odd function. Thus u and a can be chosen independently.

Write U=sum_{pairs}u_W^2, V=sum_{pairs}t_W^2, P_j=sum_{i=1}^6 a_i^j. Expanding over all 20 triples yields

sum_{triples} t_W^2=6P_2,
sum_{triples} t_W^4=6(P_2^2-P_4).

For the second identity, the pure, (3,1), (2,2), and (2,1,1) contributions respectively are 10P_4, -16P_4, 12(P_2^2-P_4), and 12P_4-6P_2^2. For the last term use sum_{j<l, j,l!=i}a_j a_l=a_i^2-P_2/2; the sum of all a_i is zero. Since both even powers are complement-invariant, V=3P_2 and sum_{pairs} t_W^4=3(P_2^2-P_4)<=5V^2/18, by P_4>=P_2^2/6. Also t_W^2 <= (3/2)P_2=V/2 by Cauchy-Schwarz against the six-vector with entries +1/2 on W and -1/2 on W^c.

The exact fourth and second moment identities now give
sum f^4 = 2 sum_{pairs}(u_W^4+6u_W^2t_W^2+t_W^4)
          <= 2(U^2+3UV+5V^2/18),
sum f^2 = 2(U+V).
Writing x=V/(U+V) in [0,1], the ratio is at most
(1/2)[(1-x)^2+3x(1-x)+(5/18)x^2]
= (1/2)[1+x-(31/18)x^2] <= 71/124,
with unique optimal x=9/31.

All equalities are simultaneous: choose a split W0,W0^c, take a_i=c on W0 and -c outside, and u supported solely on that complementary pair. Then P_4=P_2^2/6, t_W0^2=V/2, and the even component concentrates its squared mass on the maximal odd coordinate. Choose U:V=22:9. For instance c=1, V=18, U=44, take u_W0=2 sqrt(11). The edge coefficients are
- within W0: u_W0/3+c,
- within W0^c: u_W0/3-c,
- across: -u_W0/6.
The ratio is exactly 71/124. Equality conditions require all |a_i| equal, exactly three positive and three negative (both U,V>0), and u on the unique maximizing complementary pair. This characterizes all maximizers up to scaling, signs of the components and permutations.

## 3. Complement symmetry and boundary values

For a fixed k and l=n-k>=2, on an l-set Z the complemented value is
f([n]\Z)=L-sum_{i in Z}r_i+sum_{e subset Z}theta_e.
It is an l-set edge sum with new coefficients theta'_ij=theta_ij-(r_i+r_j)/(l-1)+L/binom(l,2). Consequently complementation takes the image space for k into that for l, and the reverse inclusion follows by interchanging k,l. Hence C(k,n)=C(l,n). For k=2 the image is all edge functions, so C=1; this also handles k=n-2. When k=n-1>=2, arbitrary functions on the omitted singleton are realized by edge coefficients b_i+b_j: their image on the complement of i is (n-2)(sum_j b_j-b_i), an invertible linear map in b for n>=3. For k=n there is a single coordinate. All these cases give C=1.

## 4. General r-uniform extension (supporting theorem)

The same argument works for real weights on d-subsets instead of edges, where 2<=d<=k<=n-d, m=binom(k,d), N=binom(n-d,k-d). Set r=(k-d)/(n-d) and gamma=binom(n-2d,k-d)/N. Distinct columns co-occur at most Nr times. The Gram entry at intersection size j is binom(n-2d+j,n-k). Vandermonde expands this as sum_{i=0}^d binom(j,i)binom(n-2d,n-k-i); the matrix of binom(j,i) is B_i^T B_i for the incidence of i-subsets in d-subsets. The i=d coefficient is binom(n-2d,k-d), so G>=N gamma I. In (1) substitute 1-gamma for 2r-s. Formula (4) becomes

(sum f^2)^2-N sum f^4 >= N^2[2 gamma-1-r(m^2+m-3)](S^2-P)+A^2.

If the bracket is nonnegative, the exact optimum is 1/N (unique single-coordinate weight support when strict). Since 1-gamma is the probability that a uniformly chosen (k-d)-subset of an (n-d)-set hits a prescribed d-subset, 1-gamma<=d r by the union bound. The sufficient explicit regime is therefore n>=d+(k-d)(m^2+m-3+2d), for k>d; k=d is trivial. This includes the edge theorem and applies to arbitrary fixed uniformity.

## Source and unresolved work

The primary MO question (18 Dec 2025; accessed 2 Dec 2026) asks for the least constant for all parameters and proposes a two-class edge-weight optimizer based on experiments. The author gives an approximate value .0619479 at n=10,k=4, not a proof. The accessible question snapshot had no answer; newer search listings indicate one answer, whose content could not be retrieved. Additionally [Left to Solve contributor status](https://lefttosolve.com/a/SantaDemolisher) reports merged submission #117281 (mo-506044) on 1 Dec 2026, but the raw statement/proof and PR were not retrievable (GitHub 429/web inaccessible), and the profile describes the entries as statements with zero checked proofs. Another contributor reports a reduction. This is a material priority warning; do not infer that the external proof solves the original exact extremum or that the results above are novel. Obtain the actual external theorem and compare. In-repository portfolio had no MO 506044 match before registration.

Numerical power iteration (not proof) agrees with the exact six-vertex value; it suggests the k=3 edge regime begins already at n=13. The next rigorous target is n=13,14, then exact optimization in the finite transitional range. The general upper bound (4) is deliberately coarse: it uses the maximal co-occurrence for all edge pairs and a universal mixed-quartic bound. A sharper argument should exploit the distinction between adjacent/disjoint edges and the row-sum squares retained in (1). No general two-block extremizer theorem, complete original solution, external priority, independent review or verified solution increment is claimed.
