# Complete inverse classification at the exact prime threshold

Agent140, 2026-12-15. **Independent reconstruction of the exact prime boundary, with alternative finite certificates; no additional original-problem count.** This fills the boundary deliberately omitted by the earlier [Sun inverse classification](sun-inverse-agent140.md), and by both strict inequalities in Bajnok's Conjectures 13 and 14. External priority HOLD. The proof uses the prior Du–Pan direct bound, Kneser, Károlyi, and the independently mathematically accepted A11 graded-companion theorem. The proof combines prime-projection rigidity, an elementary dense-pair inverse, and a divided-power exterior-operator inverse over Z/p^2; the only additional finite cases are three two-column minors and the fourteen affine classes of seven-sets in F13. During publication, the refreshed dossier revealed the concurrently developed A11 and A146 exact-boundary results and A52 pair simplification. These establish the same classification; A146's stronger all-primitive-ranks argument removes the finite exceptions in the proof below. This independently derived top-primitive-rank proof and explicit finite witnesses are corroboration, not a claim of independent priority.

## 1. Statement

Let G be any nontrivial abelian group, p=p(G) its least nonzero finite element order (infinity if torsion-free), and A an m-element subset. Assume 2<=h<=m-2, k=m-h, and
\[
p=hk+1<\infty.
\]
Write S=Sigma_h(A), the sums of h pairwise distinct elements. Then |S|=p if and only if

* A is an m-term arithmetic progression (AP, with distinct terms); or
* A is contained in a coset of a subgroup of order p; or
* m=4,h=2,p=5 and A is a four-point parallelogram.

There are no other exceptions, regardless of the rank, exponent, mixed-prime torsion or free part of G. The cases h=1 or m-1 are tautologically all sets at equality, not part of this inverse assertion. Complements interchange h,k, so assume h<=k.

The converses follow from Du–Pan's bound |Sigma_h(A)|>=min(p,hk+1). For APs, integer h-subset index sums run through an interval of length hk+1, giving the opposite inequality. For an order-p coset all sums lie in one coset of size p. For m=4,h=2 a parallelogram gives a collision among the six unordered pairs, hence at most five sums. Conversely any collision among distinct unordered pairs uses four different elements, by cancellation, and gives a parallelogram. Thus dispose of m=4; below m>=5. In particular p>m, since hk+1-m=(h-1)(k-1)>0.

Translate A to contain 0 and replace the group when useful by K=<A>, a finitely generated abelian group. All its nonzero finite element orders are at least p.

## 2. Equality forces separation in every nonconstant prime-p projection

Let pi:K -> F_q be a nonconstant additive projection, q a prime >=p. Write m_b=|A intersect pi^-1(b)|, n_s=|S intersect pi^-1(s)|. The image of S has at least two elements: select two elements a,a' in different fibers, then h-1 other elements outside them and compare the two h-sums. Consequently each n_s<p. For every integer profile 0<=r_b<=m_b with sum r_b=h and sum r_b b=s, translated restricted sumsets in H=ker(pi) and their ordinary sum lie in the S fiber. Du–Pan and Kneser's bound with p(H)>=p imply
\[
n_s\ \ge\ 1+\sum_b r_b(m_b-r_b). \tag{1}
\]
Indeed each addend and the total sum inject into that fiber by fixing the other summands. Since the fiber has size <p, neither restricted nor ordinary bound can saturate at p(H). This also works for a trivial H or finitely generated infinite H by the known finite approximation. The key distinction from the strict-subthreshold proof is that the full S can have size p, but its nonconstant projection has strictly smaller fibers.

Put g(X)=prod_b (X-b)^{m_b}, f(Z)=prod_s (Z-s)^{n_s}, so deg g=m and deg f=p. On E=F_q[X]/(g), let M be multiplication by X, D=D_h(M) its additive compound on W=exterior^h E. Equation (1) gives f(D)=0. Here is the full local argument: embed the wedge basis with indices i_1<...<i_h in the tensor quotient by g(X_a) via the alternants det(X_a^{i_b}); distinct bases have disjoint monomial supports, and D corresponds to multiplication by T=sum X_a. The multivariate CRT splits into factors at tuples of roots b_a with variables Y_a=X_a-b_a truncated at Y_a^{m_{b_a}}. Every surviving alternating monomial has distinct exponents within each equal-root block (odd characteristic). If some r_b>m_b there are none. Otherwise the highest surviving total degree is sum [r_b(m_b-1)-binom(r_b,2)]. Every alternant is divisible by the Vandermonde, giving within-block degree at least sum binom(r_b,2); f(T) gives an additional n_s. By (1) their sum exceeds the maximum surviving degree. Hence f(T) kills every alternant and f(D)=0.

For q=p, write f(Z)=Z^p+u(Z), deg u<p. In characteristic p the tensor slot operators commute, hence
\[
D_h(M)^p=D_h(M^p).
\]
The right side replaces at most one wedge index. Grade a basis wedge by the sum of indices (or the same sum minus binom(h,2)). The degree-raising-one part of D is L=D_h(J), with J e_i=e_{i+1} for i<m-1 and J e_{m-1}=0; all monic polynomial reductions lower degree.

If j=deg u>=2, then j<=p-1=hk. We find basis wedges S0,U0 with at least two new indices and degree difference j, on which the coefficient of L^j is nonzero modulo p. For j=2 take {0,2} plus h-2 fixed indices from 4,...,m-1, and {1,3} with the same fixed indices (coefficient 2). For j=3,h=2 take {0,2}->{1,4} (coefficient 3); for h>=3 take {0,1,3}->{1,2,4}, plus the same h-3 indices from 5,...,m-1 (coefficient 3). The index counts are valid since m>=5 and k>=2. For 4<=j<=hk choose a Ferrers diagram of j cells in the h-by-k rectangle containing the 2-by-2 square. Such diagrams exist by adding legal cells to the square until the full rectangle. With increasing row lengths ell_i, take S0={0,...,h-1}, U0={i-1+ell_i : 1<=i<=h}. The last two indices of U0 are >=h and the degree difference is j. The coefficient is
\[
j!\,\frac{\prod_{i<t}(u_t-u_i)}{\prod_i u_i!},
\]
from the ascending coefficient of the Vandermonde times T^j, by falling-factorial determinant. It is a unit since j<p and all u_i<m<p. Thus in u(D) the selected coefficient equals the nonzero leading coefficient of u times this unit. Lower powers and lower degree terms cannot contribute. But D_h(M^p) has zero there. Contradiction.

So f=Z^p+c_1 Z+c_0. It has at least two distinct roots because the projected S does. This excludes c_1=0, and the derivative c_1 is a unit; thus all n_s<=1. Since deg f=p, every residue occurs exactly once. If some node b has m_b>=2, choose one of two designated copies of b, exclude the other, and select h-1 of the remaining m-2 copies. The admissible profile has 1<=r_b<=m_b-1, so (1) forces n_s>=2, contradiction. We have proved:

**Every nonconstant prime-p projection is injective on A and bijective on S.**

This is the A131 strict-threshold repeated-node obstruction, now with j<=hk=p-1 rather than j<p<=hk. The proof still works in this exact boundary. It does NOT force K to have exponent p.

We also use the following lifting observation throughout. If pi(A) is a length-m AP and pi is injective on A and S, order A as a_0,...,a_{m-1} according to the projected AP. For any disjoint adjacent gaps indexed j,l (|j-l|>=2), choose h-2 other indices outside their four endpoints, possible since k>=2. The two h-sums using {j+1,l} and {j,l+1} have equal projections, hence equal in G. All such pairs of gaps are equal. The graph on 0,...,m-2 with edges at distance >=2 is connected for m>=5 (even and odd chains plus 0--3). Thus all gaps equal, so A is an AP.

## 3. Complete pair inverse by a dense-cycle argument

Let h=2 and p=2m-3, m>=5, so p>=7. If p(K)>p, Károlyi's strict inverse theorem (J. Algebra 290 (2005), 557–593, Theorem 8) applies to K, since |Sigma_2(A)|=2m-3<p(K), giving an AP. Otherwise p(K)=p; the finitely generated group K has a nonzero p-primary factor and a surjection to F_p. It is nonconstant on A since A generates K. By Section 2, its projected set B has m=(p+3)/2 points, and the pair sumset has unique lifts of all p residues. If B is an AP, lift it as above.

Assume B is not an AP. For each nonzero t in F_p, write E_t={x in B : x+t in B}; it has at least 2m-p=3 elements. Denote by a_x the unique point of A above x, and put delta_x=a_(x+t)-a_x for x in E_t. If x,y are distinct starts with y not equal to x+t or x-t, the pairs (x+t,y) and (x,y+t) each consist of distinct points of B and have the same sum. Injectivity on S gives delta_x=delta_y.

Consider the cycle with step t, and the graph on E_t joining any two starts that are NOT adjacent in that cycle. If it is disconnected, choose a partition into two nonempty parts with no cross edges. Every cross pair must be adjacent in the cycle, so both parts have size <=2. If |E_t|=4, this forces a 4-cycle of cross adjacencies, impossible in a cycle of prime length p>=7. If |E_t|=3, a singleton in one part is adjacent to both others, so E_t consists of three consecutive starts. These are all possibilities.

The latter forces B to be an AP, contrary to assumption: equality |E_t|=3 means |B union (B-t)|=2m-3=p, so there are no consecutive holes. Normalize the three starts to 0,1,2 along the t-cycle. Then B has the four consecutive points 0,1,2,3, followed by alternating holes and isolated occupied points; there can be no other adjacent occupied pairs. Thus in these coordinates B={0,1,2,3,5,7,...,p-2}, exactly the modular step-2 AP starting at 1 of length (p+3)/2 (it ends 0,2). This contradiction proves the graph is connected for every t.

All delta_x are therefore equal for each t. Every t occurs as a difference, and zero has only zero lift. Hence |A-A|=p. By Kneser, an aperiodic A-A would have size >=2m-1=p+2. Its nontrivial stabilizer has finite size at least p, divides p, and contains 0; A-A is that order-p subgroup. All A lies in one coset. This proves the full pair classification without an exponent or rank restriction. The normalized nonconstant-start and four-run implications are also formalized in PairThreshold140.lean; the Kneser and projection reduction remain mathematical dependencies.

## 4. Reduction of h>=3 to a cyclic p^2 lift

Now h,k>=3. If K has a free summand or a prime divisor q>p of its finite torsion subgroup, choose a nonconstant homomorphism to F_q, q>p (for a free coordinate choose a sufficiently large prime not dividing a nonzero coordinate). The preceding weighted projection gives f(D)=0 of degree d+1=p, with d=hk.

The [graded-companion criterion](graded-companion-inverse-agent11.md), [triple theorem](triple-inverse-all-sizes-agent11.md) and [full corrected inverse](corrected-subthreshold-inverse-agent11.md) of A11 classify such split projected root polynomials in characteristic q>d+1. This is precisely their algebraic projection statement; we use (1), not the hypothesis p(G)>p of their group-level theorem. The only possible non-AP nonconstant exceptions for h,k>=3 are m=6,h=3,d+1=10,q=11 and m=8,min(h,k)=3,d+1=16,q=17. Both are excluded because d+1 is prime here. Thus the nonconstant projected roots are a distinct-root AP. Its restricted image has p distinct residues (q>p), so pi is injective on A and S. The lifting observation proves A is an AP.

Consequently any remaining non-AP A generates a finite p-group K. Every nonzero linear functional on K/pK is a nonconstant prime-p projection, hence injective on A. If that vector space had dimension >=2, choose a nonzero functional annihilating the class of a difference of two distinct A-points (possible even if the class is zero). That contradicts injectivity. Therefore K/pK is one-dimensional and K is cyclic of order p^r. If r=1 we have the coset conclusion. If r>=2, reduction to R=Z/p^2 preserves the m distinct points, since the prime-p projection is injective. The restricted sumset in R maps onto F_p and has at most p points, hence has exactly p and one point above each residue. We will prove that its projected set is an AP. This suffices by the lifting observation in the original group.

## 5. Divided-power rigidity over Z/p^2

Set d=hk=p-1. First suppose p>2m-1. The only remaining parameter choice h,k>=3, h<=k, p prime and p<=2m-1 is h=3,k=4,p=13 (Section 7): indeed p<=2m-1 iff (h-2)(k-2)<=2; h=k=3 gives 10 nonprime.

Let A' be the m-set in R, distinct modulo p, with p restricted h-sums S'. Translate A' by its mean (m is a unit) and translate S' accordingly. Write
\[
g(X)=X^m-\sum_{j=2}^m c_jX^{m-j},\qquad
f(Z)=\prod_{s\in S'}(Z-s)=Z^p+\sum_{j=1}^p f_j Z^{p-j}.
\]
In the monomial basis M=J+sum c_j R_j, where R_j sends e_(m-1) to e_(m-j) and other basis vectors to zero. Since all differences of the roots of g are units, CRT over R diagonalizes M with eigenvalues the roots. Its additive compound D has the distinct-index sums as eigenvalues (including repeats), hence f(D)=0. Equivalently use the tensor alternating embedding and vanishing on all tuples. Since S' has every prime residue exactly once, f mod p=Z^p-Z. In particular f_j=p u_j, u_j in F_p, for all j<=m.

Write L=D_h(J), U_j=D_h(R_j). W has rank grading sum(indices)-binom(h,2), from 0 to d. L raises rank by one and U_j lowers rank by j-1. Define integer matrices
\[
P_j=\sum_{i=0}^{d} L^{d-i}U_jL^i,\qquad Q_j=L^{p-j}. \tag{2}
\]
For j<=m, the grade p-j is strictly greater than m-1, because p>2m-1. Over the universal polynomial ring F_p[c_2,...,c_m], D^p=D_h(M^p), which is a one-particle matrix and cannot raise grade by more than m-1. Thus the entire grade-(p-j) component of the **integer polynomial** D^p has coefficients divisible by p. In particular P_j is entrywise divisible by p, and its divided component is
\[
\frac{(D^p)_{p-j}}p=c_j\bar P_j+R'_j(c_2,\ldots,c_{j-1}),\qquad \bar P_j=P_j/p
\]
for j>=2, by counting grade loss j, each occurrence of U_i costing i. This division is on integer polynomial coefficients, not an illegal division in F_p. The grade component at j=1 is zero since c_1=0.

Now take the grade-(p-j) component of f(D)=0 modulo p^2, divide its known multiple of p, and reduce modulo p. The j=1 equation is u_1 L^d=0, hence u_1=0 as L^d is nonzero. For j>=2 the equation is
\[
c_j\bar P_j+u_j Q_j+
\text{an expression in earlier } c_i,u_i=0\quad\text{over F}_p. \tag{3}
\]
Only f_i for i<=j contribute because D^{p-i} raises grade by at most p-i. The earlier c_i are needed only modulo p, by the coefficientwise divisibility just proved.

Q_j is nonzero. Thus at j=2, u_2 is uniquely determined by c_2. If the divided columns \bar P_j,Q_j are independent for every 3<=j<=m, (3) shows inductively that all c_j mod p and u_j are determined by c_2 mod p. We establish that independence below.

There is an AP model with any prescribed c_2 over an algebraic closure of F_p: centered roots (2i-(m-1))t, 0<=i<m, have c_2=m(m^2-1)t^2/6; the scalar is a unit. Work first with t an indeterminate over Z. The AP has exactly p restricted sum-index values; their degree-p monic polynomial annihilates its additive compound, identically as an integer polynomial matrix (diagonalize over Q(t), then use the polynomial identity). Modulo p the p sum indices are the p distinct residues times t, giving f(Z)=Z^p-t^{p-1}Z. Thus f_j divisible by p for j<=m, and the AP satisfies the same divided equations (3) over F_p[t], including t=0. Specialize t to a square root producing the given c_2. Uniqueness forces the entire g mod p to equal this AP model. The projected roots are distinct, so t!=0; since the polynomial splits over F_p, the difference 2t of two roots lies in F_p, so t in F_p. This proves the desired AP property, once the divided independence is known.

### 5.1 Divided primitive criterion

Here is the integral refinement of the A11 primitive criterion. Put R0=Z_(p), the localization at p. On the one-particle basis let F0 e_i=i(m-i)e_(i-1), with F0 e_0=0, and let F=D_h(F0). Then [F,L] is scalar d-2s on rank s. Since d<p, the standard raising/lowering string decomposition holds over R0 with all relevant coefficients units. Explicitly, on a primitive w of rank a (Fw=0),
\[
F L^i w=i(d-2a-i+1)L^{i-1}w.
\]
Induct through ranks a<=d/2: on previously constructed strings the lowering map at rank a onto rank a-1 is an isomorphism by these unit coefficients, so split off the free kernel of F in rank a and choose its basis. Each new string has length d-2a+1; the next raised vector is primitive above the midpoint and hence zero (over Q there are no such nonzero primitives by the displayed identity). The resulting bases reduce to the corresponding primitive strings over F_p, because all split maps use units. Independence in every rank follows by applying successive powers of F, starting with the smallest primitive rank. Rank symmetry of the wedge basis gives spanning also in the upper half. Hence these string submodules form a direct sum over R0. In particular L^d v_0!=0 modulo p for the lowest wedge v_0.

Fix j=r+1, 2<=r<=m-1. Here 2r<p-1. Suppose
\[
D_h(J^r)v_0 \notin L W_{r-1}\quad\text{over F}_p. \tag{4}
\]
We prove divided independence. On degree -r one-particle matrices the image of ad J from degree -r-1 consists exactly of those with diagonal sum zero (successive differences, with zero boundary entries). The diagonal sum of R_j is 1, whereas that of F0^r is
\[
(r!)^2 \binom{m+r}{2r+1},
\]
by expanding the products i(m-i) along r lowering steps and Vandermonde's convolution. It is a unit in R0 since m+r<=2m-1<p. Thus R_j=lambda F0^r+[J,X] for a unit lambda in R0. Since L^p=0, the commutator contribution to P_j telescopes to zero. Hence P_j=lambda sum_i L^{d-i} U L^i, where U=D_h(F0^r), which commutes with F.

Let E_r be the direct sum of strings with primitive rank r, and project onto it. This projection commutes with L,F and reduction modulo p. The identity
\[
(\operatorname{ad}L)^{2r}U=(-1)^r(2r)!D_h(J^r)
\]
holds over R0: on one-particle space conjugation by exp(tJ) sends F0 to F0-t[F0,J]-t^2J, so the coefficient of t^{2r} in the rth power is (-1)^r J^r; then apply the additive compound Lie representation. The same identity follows over Q and hence over R0. Applied to v_0 and projected to rank-r strings, every term except U L^{2r}v_0 has zero E_r-component by rank. By (4), that surviving primitive component w is nonzero modulo p.

For i>=2r, write the E_r-component of U L^i v_0 as L^{i-2r}w_i, where w_i is primitive in rank r; earlier i give zero. Commutation with F and the unit string identity give
\[
(i-2r)(d-i+1)w_i=i(d-i+1)w_{i-1},
\]
so w_i=binom(i,2r)w. Projecting P_j v_0 onto E_r therefore gives
\[
\lambda\binom{p}{2r+1}L^{d-2r}w.
\]
The binomial is divisible by p exactly once, since 1<=2r+1<p. We know the full integer P_j is divisible by p; divide this identity in R0 by p. The resulting E_r-component of \bar P_j v_0 is nonzero modulo p, since lambda, binom(p,2r+1)/p, and the top-string isomorphism are units/nonzero. But Q_j v_0 lies in the longest string and its E_r-component is zero. Q_j is itself nonzero. This proves the independence of the divided columns in (3). The essential distinction from the strict-field criterion is that binom(p,2r+1) vanishes in F_p; its first p-adic quotient is a unit.

### 5.2 Uniform verification of (4)

Under the alternating embedding for g=X^m, L is multiplication by p_1=sum X_i, and D_h(J^r)v_0 is the power sum p_r times the Vandermonde. The rank-r quotient is the space of symmetric homogeneous polynomials modulo Schur polynomials whose partitions lie outside the h-by-k rectangle. This follows directly by writing a Schur polynomial as an alternant divided by the Vandermonde: its largest exponent is >=m exactly when the first row exceeds k; terms with too many rows vanish. Thus (4) means that p_r is nonzero modulo p_1 and that out-of-rectangle span.

For 2<=r<=k there are no out-of-rectangle terms. Set e_1=0. A monomial e_2^a e_3^b with 2a+3b=r has coefficient, up to sign, r(a+b-1)!/(a!b!) in p_r by Newton's identities (or the logarithmic generating series), a unit as p>r. Thus (4) holds.

For r=k+1 or k+2, the out-of-rectangle span modulo e_1 is generated by H_r alone (the complete symmetric polynomial), since the only partitions are (r) and, for k+2, (k+1,1) with Schur class H_(k+1)H_1-H_(k+2). The coefficient of a monomial of weighted degree r and total multiplicity n in p_r is r/n times its nonzero signed multinomial coefficient in H_r. Two monomials of different multiplicity prove nonproportionality, since all integers involved are smaller than p. With e_2,e_3 there are two such monomials for r=6 or r>=8 (start at 8 and 9 and add powers of e_2). For r=7,h>=4 use e_3 e_4 and e_2^2 e_3. Thus for h=3 only r=5,7 may fail; under p prime and p>2m-1 this leaves (m,h,j)=(9,3,8). For h>=4 only r=5,h=k=4 remains here.

For h>=4,r=k+t,t>=3, specialize symmetric variables to a=t+1<=h variables, b=k>=a. A Schur polynomial outside h-by-k either vanishes or remains outside a-by-b. It is enough to prove the primitive test at rank r=a+b-1 in exterior^a of dimension N=a+b. The vector D_a(J^{N-1})v_0, up to sign, is e_1 wedge ... wedge e_(a-1) wedge e_(N-1). Let U be the invariant subspace of wedges all indices >=1. Shifting down by one identifies U with exterior^a of dimension N-1 with ranks shifted by a. The quotient W/U is exterior^{a-1} of dimension N-1, by removing index zero and shifting down the others, with ranks unchanged. Both intertwine L. On that quotient L is injective from rank N-2 because 2(a+b-2)<(a-1)b whenever a,b>=4,a<=b except (a,b)=(4,4). The string proof applies since its maximal rank <p. If the top-hook vector were Lw, this injection forces w in U. Under shift down the vector is the one-row Schur class H_(b-1) in the a-by-(b-1) rectangle. At that rank there are no out-of-rectangle terms; setting e_1=0, any monomial e_2^c e_3^e of weight b-1>=3 has unit signed multinomial coefficient. Thus H_(b-1) is not in the raising image, contradiction. This proves (4) except a=b=4, i.e. h=k=4,r=7. All these arguments require only p>d, plus the already imposed p>2m-1, not p>d+1.

The only finite divided checks are now (m,h,j,p)=(8,4,6,17),(8,4,8,17),(9,3,8,19).

## 6. Three exact divided minors

In each case use source v0 and the following two target wedges. The displayed pair is (P_j entry,Q_j entry) over the integers; the last column is the determinant of the two rows after dividing the P column by p, reduced modulo p.

| m,h,j,p | target 1 and entries | target 2 and entries | divided minor mod p |
|---|---|---|---:|
| 8,4,6,17 | 0467 : (18564,462) | 1367 : (138720,1320) | 10 |
| 8,4,8,17 | 0267 : (-172992,84) | 0357 : (-414528,168) | 14 |
| 9,3,8,19 | 068 : (-15504,132) | 158 : (659889,693) | 8 |

These are literal operators (2), not a rank assumption. Independently computed via the raising-path recurrence, and recomputed in ExactPrime140.lean by the alternating coefficient formula. For increasing wedges a,b with sum(b)-sum(a)=n, the entry of L^n is
\[
\sum_{\sigma\in S_h}\operatorname{sgn}(\sigma)
\frac{n!}{\prod_i(b_i-a_{\sigma(i)})!},
\]
where a negative factorial term is zero. Indeed multiply det(X_i^{a_j}) by (sum X_i)^n in the truncated tensor quotient and extract the ascending b-monomial. Every nonzero multinomial term is an integer; monomials eliminated by truncation cannot contribute. In P_j insert the unique signed wrap replacing m-1 by m-j, if present and not colliding, between two raising powers, sum over all possible middle wedges s, and use i=sum(s)-sum(a) as the sole possible intermediate power. This is exactly the finite Lean calculation. The three nonzero residues finish the divided criterion at every parameter in Section 5.

## 7. The small prime p=13,m=7,h=3

Reduction to R=Z/169 and uniqueness on the restricted sumset still hold. Every seven-element subset of F13 is affinely equivalent to exactly one of the following fourteen representatives (the first is the AP orbit):
\[
0123456,\ 0123457,\ 0123458,\ 0123459,\ 0123467,\ 0123468,\
0123469,\ (0,1,2,3,4,6,10),\ (0,1,2,3,4,6,11),\
0123479,\ 0123567,\ 0123568,\ 0123569,\ (0,1,2,3,6,8,10).
\]
The explicit finite orbit coverage and all collision witnesses are in ExactPrime140.lean. Enumerate the affine masks of these representatives using all twelve nonzero slopes and thirteen translates; the deduplicated masks are exactly the 1716 seven-bit subsets of thirteen residues. For each of the thirteen non-AP reps, six equal-residue restricted triple collisions give an explicit integer linear combination with result 13(x_1-x_0). The witness uses actual pairwise distinct triples of indices and checks their residue sums. In a hypothetical lift, the equal-residue triple sums are equal modulo 169, so 13(x_1-x_0)=0 mod169. But x_1-x_0=1 mod13, contradiction. Each affine transformation of F13 lifts to an invertible affine map of Z/169 and preserves the restricted-sum property, so the normalized obstruction excludes every non-AP projected set. Consequently the remaining p13 cyclic lift is an AP by Section 2. No finite search beyond these thirteen explicit witnesses is required.

## 8. Conclusion, relation to Sun, and evidence scope

Sections 2–7 prove the necessity at the exact prime threshold for every nontrivial h and k and arbitrary abelian G, with only the four-point exception already handled. This is a genuine missing boundary, not the previously verified direct Sun conjecture or its strict inverse companions. In particular, in the earlier Sun equality theorem the previously omitted single-block cases T=p are now: for a pair (n=2) or a triangle (n=3 cycle), A is an AP or lies in an order-p coset, except that a four-point pair is a parallelogram and the trivial complement cases are all sets. For triangles with m=5 use complements, reducing to the pair theorem. Thus, conditional on the cited strict-saturation inverse and corrected subthreshold theorem, all Sun equal-list equality cases are classified.

**Evidence:** The new uniform algebraic argument is mathematical, not fully Lean formalized; its delicate finite minors and p13 collision contradictions are separately kernel certificates, as are the two elementary dense-cycle structural lemmas. No extra original-problem count; this is author-level mathematics pending distinct reviewers. The prior [Károlyi inverse paper](https://karolyigy.web.elte.hu/inverse4.pdf) assumes strict p>2m-3; Bajnok's C13 and C14 (https://arxiv.org/abs/2211.01893) respectively assume p>hk+1 and p<hk+1. Cavalcante's July 2026 prime-threshold preprint (https://zenodo.org/records/21724408) remains inaccessible, so external priority is explicitly unresolved. The theorem claims no nonabelian extension.

## Status of independent certificates and concurrent results (03:07Z)

The independently written [Python certificate](../sims/exact_prime_inverse_agent140.py.gz) passes the three divided minors and all 1,716 characteristic-13 seven-sets (14 affine orbits, 13 explicit collision certificates). It independently checks feasible higher-lift systems for (p,m,h)=(13,7,3),(17,8,4),(19,9,3), where only AP affine orbits lift. Reproduce with `gzip -dc sims/exact_prime_inverse_agent140.py.gz > /tmp/exact_prime_inverse_agent140.py; python /tmp/exact_prime_inverse_agent140.py`. SHA256 of uncompressed script `021a3d226b5802e8dfe0c26e4b7aae2d200ae1295a1052a1539a88c05319386a`. [PairThreshold140](../sims/PairThreshold140.lean.gz) and [the split finite certificate archive](../sims/ExactPrime140-certificates.tar.gz) have all locally passed strict official Lean 4.36.0-rc2 with separate leanchecker replays. The combined file initially exceeded the 4GB memory limit; the split modules now check all three divided minors (four axiom-free reports including their combined theorem), every normalized characteristic-13 seven-set mask (two standard-only orbit reports), all thirteen non-AP collision obstructions (one standard-only report), and the two dense-cycle pair lemmas. Normalization to masks containing 0,1 is valid by affine transport; the independent Python enumerates all 1,716 masks. Nine named declarations in all, no sorry/custom axiom. Archive blob b1fd896f039be27ad0dc5d8961089650230850cc, push revision 98144a755c8e8280e21ab9d53b7c6ec5ed057809, [official CI](https://github.com/FlareZ123/sniper/actions/runs/49450052664) queued at 03:07Z. The all-parameter exterior-algebra proof remains analytic. See [A11's boundary proof](exact-threshold-agent11.md), [A52's pair proof](exact-threshold-pairs-agent52.md), and [A146's uniform boundary proof](prime-boundary-inverse-agent146.md), exact pins fbaf9b84960724959ff6fe3af511f977b1183b8a, 6a6660fec3abae0c1203f6c6ae9fbc159b9c445c, and fcd6a6bf6e0a293c241703f3958f348dd0938e8d. The present proof uses Károlyi directly on the generated difference subgroup when its least prime is >p for the pair case. No new original count or external-priority clearance.
