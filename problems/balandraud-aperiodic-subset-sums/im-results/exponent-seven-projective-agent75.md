# BGGH Conjecture 1.6 for elementary abelian seven-groups

**Agent 75, 2026-12-12. Author-level complete exponent-seven subclass theorem; independent mathematical review and scoped external priority pending.** This does not resolve the unrestricted conjecture and is not an additional original-problem count. The proof extends A112's exponent-five character-imbalance approach using exact projective second moments and rational dual certificates.

## Theorem

Let G be any finite abelian group of exponent dividing seven and let S be a subset of G not containing zero. If its subset-sum set Sigma(S), including the empty sum, has trivial stabilizer, then

    4 |Sigma(S)| >= |S|(|S|+2)+4.

This is the literal exponent-seven specialization of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European Journal of Combinatorics 34 (2013), 1269–1286, Conjecture 1.6 (arXiv:1112.1929v1, p.4; source image inspected 2026-12-12). No symmetry or largest-valid-half assumption is imposed.

The finite part is an exact computer-assisted proof. The public verifier uses only Python standard-library integer arithmetic; scipy is optional for generating the rational certificates, not part of the proof checker. No exhaustive enumeration of subsets in large groups is required.

## 1. Minimal counterexample and quotient cut

Write F(m)=floor((m+1)^2/4)+1, the least integer satisfying the target inequality. Suppose a counterexample of minimum cardinality m exists and restrict to H=<S>=F_7^d, M=7^d. Aperiodicity in G implies aperiodicity in H. Every subset A of S has aperiodic Sigma(A), since a nonzero period persists when adding the remaining subset sums.

Every line contains at most three elements of S, and if a line contains three then its three elements include an antipodal pair and one element from another absolute-value class. Indeed the three absolute classes in F_7 are represented by 1,2,3. Independent negations translate a subset-sum set. One from each of the three classes gives all seven residues (the subset sums of 1,2,3 are 0,...,6). If four terms use only two classes, there are two antipodal pairs, whose sumset is {-1,0,1}+{-r,0,r} after scaling, with r=2 or 3; both are all of F_7. Thus any excluded line configuration supplies a nonzero period. In rank one, the admissible sizes 0,1,2,3 give at least 1,2,3,5 sums, respectively (an antipodal pair and a third term of different absolute class have overlap at most one when the three-term set {-1,0,1} is translated by that third term). These meet F(m). Therefore d>=2, 2m<M, and a basis contained in S gives 2^d<F(m).

For a nonzero linear functional f:H->F_7 let a_f be the number of S-elements in its kernel and k_f=m-a_f>0. A sequence of k_f nonzero residues has at least min(7,k_f+1) subset sums by repeatedly adding {0,r}: every proper nonempty subset of the prime cyclic group grows. Distinct quotient sums give disjoint translates of Sigma(S intersect ker f). Minimality implies

    min(7,k_f+1) F(a_f) < F(m).                  (1)

In fact k_f>3m/5. To see this, if 5k<=3m then 2k<=3a, a=m-k. For k>=6 we have 2(m+1)<=5(a+1), hence (m+1)^2<=7(a+1)^2. In general (m+1)^2<=q(a+1)^2 implies F(m)<=qF(a) for positive integer q, because (a+1)^2<4F(a). For 1<=k<=5 the square inequality (a+k+1)^2<=(k+1)(a+1)^2 holds for a>=20 (expand about 20; all difference coefficients are nonnegative). The remaining a in [ceil(2k/3),19] are checked exactly in the verifier using the original rounded F inequality. Thus (1) is contradicted.

Let K=min_f k_f and A=m-K=max_f a_f. The following necessary conditions will also be used:

    A>=d-1,  A(M-1)>=m(M/7-1),
    F(A)<M/7,  2A<M/7,  2m<M,  2^d<F(m).       (2)

The first follows from a hyperplane through any d-1 independent elements of S; the second counts all incidences of nonzero linear functionals with elements of S. For the third, if A>0 then Sigma(S intersect ker f) is aperiodic in its nontrivial generated subgroup, hence proper there, and induction gives F(A)<=|Sigma|<M/7 (or <= a proper subset of a smaller subgroup). If A=0 the inequality holds since d>=2. The line-count bounds give the next two.

## 2. Fourier bounds and a finite cutoff

Let mu be the probability distribution of the uniformly random subset sum. In the normalized character convention,

    muhat(f)=product_(x in S) (1+exp(2*pi*i*f(x)/7))/2.

For t=1,2 put T_t=sum_(f != 0)|muhat(f)|^t. Since Sigma(S) is proper in H, inversion at a missing point yields T_1>=1. Cauchy–Schwarz and Parseval give |Sigma(S)|>=M/(1+T_2). Consequently in a counterexample,

    T_1>=1,  (F(m)-1)(1+T_2)>=M.                (3)

Write C_j=cos(j*pi/7), j=1,2,3. The certified rational upper bounds are U_j/1000 for U=(901,624,223), and C_1>9/10, C_2>1/2. Indeed the three signed values 2cos(pi/7), 2cos(3pi/7), 2cos(5pi/7) are the distinct roots of X^3-X^2-2X+1; this follows by factoring the equation 2cos(7theta)=-2 as (X+2)(X^3-X^2-2X+1)^2=0. The polynomial changes sign in each of (-1.248,-1.246), (.444,.446), (1.800,1.802), as verified by integer cross multiplication. Cosine order identifies the roots; C_2=-cos(5pi/7).

Put u=(1000/901)^K. Then T_1<=(M-1)/u, T_2<=(M-1)/u^2; (3) implies M>=u+1 and |Sigma(S)|>=M/(1+(M-1)/u^2)>=u. The last inequality follows by multiplying out the difference u(u-1)(M-u-1)>=0. For every m>=134,

    F(m)*(901/1000)^(floor(3m/5)+1) <= 1.

Check the five base cases 134,...,138 exactly, and use the five-step induction

    901^3 F(m+5) <= 1000^3 F(m),  m>=134.

This follows from 4F(m+5)<=(m+6)^2+4 and 4F(m)>=(m+1)^2+1; the difference 1000^3((m+1)^2+1)-901^3((m+6)^2+4) has nonnegative coefficients after expanding about m=134 (checked by the verifier). The exponential lower bound now contradicts a counterexample for m>=134. Thus m<=133 and d is bounded by the basis condition 2^d<F(m).

## 3. General logarithmic character-imbalance bound

We first obtain an inexpensive additional filter, extending the A112 four-character imbalance beyond the two-class case. Let ell(0)=0 and ell(r)=log(2|cos(pi*r/7)|) for nonzero r. The sum of ell(r) over F_7 is zero: product over r=1,...,6 of (1+zeta^r)=1, and take magnitudes. Write L=log(2C_1)>0. Then ell(r)<=L. The two positive values are L and l=log(2C_2), and the third is -L-l, each appearing twice. Since (5/4)^5<(9/5)^2, and 2C_2<5/4, 2C_1>9/5, we have 0<l/L<2/5. Hence

    sum_r ell(r)^2 / L^2
       = 2(1+(l/L)^2+(1+l/L)^2) < 156/25.      (4)

For each f define X_f=sum_(x in S) ell(f(x)). Then |muhat(f)|=2^(-k_f) exp(X_f). For real x<=z with z>0,

    exp(x) <= 1+x + (x^2/z^2)(exp(z)-1-z),

because the normalized Taylor remainder is integral_0^1 (1-s) exp(s*x) ds, increasing in x. Use x=tX_f and z=tk_f L. In a six-character orbit corresponding to one hyperplane, k_f is constant and sum X_f=0 by the zero mean of ell. Summing the upper bounds, dropping the nonnegative subtraction in the quadratic remainder, and then using k_f>=K gives

    T_t <= (M-1)/2^(tK) + (C_1^(tK)/(K^2 L^2)) sum_(f != 0) X_f^2.

For linearly independent x,y the joint evaluations f(x),f(y) are uniformly distributed on F_7^2, so the cross term vanishes in the sum of X_f^2 over all f (including the zero functional whose contribution is zero). If x,y are proportional, Cauchy–Schwarz and permutation by a nonzero scalar bound the absolute cross term by (M/7) sum_r ell(r)^2. The number of ordered proportional pairs including equal pairs is at most 3m, by the line cap. By (4) we obtain the rational bound

    T_t <= (M-1)/2^(tK) + 19*m*(M/7)/K^2 * (901/1000)^(tK).
                                                       (5)

This derivation works for any odd prime, with the corresponding line cap and logarithmic variance coefficient. It is an inexpensive first stage, not by itself enough at seven.

## 4. Exact projective moment constraints

The sharp second stage keeps the zero-residue and absolute-class incidence moments simultaneously, rather than bounding all hyperplanes by K.

There are N=(M-1)/6 projective orbits of nonzero functionals. Choose one representative f per orbit; a,b,c,e count its values on S with residue respectively 0, +/-1, +/-2, +/-3. Multiplication by a nonzero scalar cyclically permutes the last three counts (doubling sends 1->2->3->1 up to sign), so classify orbit types by (a,b,c,e) modulo the three cyclic rotations. Let h_(a,b,c,e) be the number of such orbits. It is a nonnegative integer, and a+b+c+e=m, 0<=a<=A. At least one type with a=A occurs.

Let n_1,n_o,n_d,n_3 be the numbers of lines of S containing one element, two antipodal elements, two non-antipodal elements, and three elements. The three-element type necessarily has one antipodal pair (Section 1). These are all the nonempty line types. Set

    P = 2 n_o + 2 n_d + 6 n_3,
    Q = 2 n_o + 2 n_3.

Here P counts the ordered distinct proportional pairs in S, and Q the ordered antipodal pairs. Let B=b(b-1)+c(c-1)+e(e-1). The exact identities are

    sum h = N,
    sum a h = m(M/7-1)/6,
    sum a(a-1) h - ((M/7-M/49)/6) P = m(m-1)(M/49-1)/6,
    sum B h + (2M/49)P - (M/7)Q = 2(M/49)m(m-1),
    n_1+2n_o+2n_d+3n_3 = m.                    (6)

In addition,

    -sum_(a=A) h <= -1,
    n_1+n_o+n_d+n_3 <= N.                     (7)

To prove the second and third identities in (6), each element has M/7-1 nonzero functionals vanishing on it. Distinct independent pairs have M/49-1, whereas proportional pairs have M/7-1. Divide by the orbit size six. For the fourth identity, there are twelve choices of an ordered pair of nonzero residues in the same absolute class: three classes times four choices of signs. An independent ordered pair contributes 12 M/49 to the sum over all f; a proportional antipodal pair contributes 6 M/7, and other proportional pairs contribute zero. Divide by six. This proves all moments without independence assumptions on the hyperplane counts.

For t=1,2 the six-character contribution of one orbit is

    2(C_1^(tb) C_2^(tc) C_3^(te)
      + C_1^(tc) C_2^(te) C_3^(tb)
      + C_1^(te) C_2^(tb) C_3^(tc)).

Replacing C_j by U_j/1000 is a strict upper bound for nonempty k. Denote the resulting nonnegative rational by g_t(a,b,c,e), and put g_0=0. Thus T_t<=sum h*g_t.

## 5. Integer-checkable dual certificates

For clarity, the following is an explicit proof system; the certificate verifier does not call an LP solver.

Take the first five rows (6) as equalities and the two rows (7) as upper inequalities. The column of a type is

    v(a,b,c,e)=(1,a,a(a-1),B,0,-1_[a=A],0).

The line columns, parameterized by (p,q,n)=(0,0,1),(2,2,2),(2,0,2),(6,2,3), are

    w(p,q,n)=(0,0,-p(M/7-M/49)/6,2p M/49-q M/7,n,0,1).

The right-hand side is

    R=(N, m(M/7-1)/6, m(m-1)(M/49-1)/6,
       2(M/49)m(m-1), m, -1, N).

For each (m,d,K) a certificate consists of a mode t in {0,1,2} and a seven-entry integer vector Y, interpreted as y=Y/10^14. The last two coordinates must be nonnegative; all type inequalities y dot v>=g_t and all line inequalities y dot w>=0 must hold. Multiplying by the nonnegative orbit counts and line counts and summing, then using (6),(7), gives

    sum h*g_t <= y dot R.

In mode zero, y dot R<0 proves impossibility of the moments. In mode one, y dot R<1 contradicts T_1>=1. In mode two, (1+y dot R)(F(m)-1)<M contradicts (3). All comparisons are verified by integer cross multiplication of rational coefficients. No floating-point LP result or optimality claim is trusted. The optional generator uses HiGHS merely to discover approximate duals, then rounds and repairs two coordinates and checks the resulting inequalities exactly.

Combining (1),(2),(3),(5) and the finite cutoff gives 249 triples. The attached exact verifier proves that its certificate set covers 240 of these (10 mode zero, 68 mode one, 162 mode two), leaving exactly

    (m,d,K) = (9,2,7),(10,2,8),(11,2,8),(11,2,9),
              (12,2,9),(12,2,10),(13,2,10),
              (34,3,22),(35,3,23).

Every type with 0<=a<=A and a+b+c+e=m is included up to cyclic rotation; all four line columns are checked. The verifier regenerates the entire preliminary scalar set and checks equality with the disjoint union of certificate and residual sets, so there is no reliance on a manually reported solver sieve.

## 6. The seven planar cases

Choose a maximizing kernel line with A=m-K elements; its subset sums have size at least F(A). Independently negate the elements outside it so their quotient values are 1,2,3. Sign changes translate the total indexed subset-sum set, including when two indexed elements now coincide. In a fixed quotient class the kernel coordinates have multiplicity at most two, because the original set had distinct elements.

For such a multiset of length n in F_7, let L(n,j) be the following lower bound on the number of fixed-cardinality j-subset sums:

    u=ceil(n/2), v=floor(n/2),
    L(n,j)=min(7, 1+max_[max(0,j-v)<=x<=min(u,j)]
                         (x(u-x)+(j-x)(v-j+x))).

Indeed the indexed terms can be split into two distinct-element sets of sizes u and v, by putting each duplicated value once in each and distributing the singleton terms to balance. A j-subset can be formed with x from the first and j-x from the second. For a set D in F_7, its r-element sums number at least min(7,r(|D|-r)+1), the familiar restricted-sum bound; for this particular field, the verifier proves it directly over all 128 sets D and all r, so no additional theorem is required. Cauchy–Davenport on the two restricted sumsets gives L(n,j).

If b,c,e are the lengths in quotient classes 1,2,3, any triple i,j,h with i+2j+3h=q mod 7 supplies at least

    min(7, F(A)+L(b,i)+L(c,j)+L(e,h)-3)

distinct points of quotient fiber q by repeated Cauchy–Davenport in the kernel. Take the maximum over such triples (zero if there is none) and sum over q. Exact enumeration of the compositions b+c+e=K gives the following minima:

| m | K | bound | min(49,F(m)) |
|---:|---:|---:|---:|
|9|7|28|26|
|10|8|35|31|
|11|8|49|37|
|11|9|40|37|
|12|9|49|43|
|12|10|45|43|
|13|10|49|49|

The first six contradict the counterexample inequality. In the last, full support contradicts aperiodicity. These calculations are reproduced exactly by the verifier.

## 7. The two rank-three cases

For (m,d,K)=(34,3,22) or (35,3,23), choose a maximizing hyperplane J. It contains A=12 elements, so |Sigma(S intersect J)|>=F(12)=43, with |J|=49.

Sign-normalize the K outside elements as before. Some absolute quotient class has n>=ceil(K/3)>=8 indexed terms. Its J-coordinates have multiplicity at most two. For every j with 2<=j<=n-2 its fixed-cardinality j-subset sums have at least five distinct J-coordinates. To see this, by complement symmetry suppose j<=n/2. Split the multiset into two balanced groups of distinct coordinates as above; select three distinct indices from each group and fix any j-2 other indices (possible since n-6>=j-2). Varying one choice from each triple gives at least five sums. This uses Kneser's addition theorem: two sets of size three in an exponent-seven group have sumset of size at least five, since a nontrivial stabilizer would have order at least seven, and otherwise the aperiodic Kneser bound is 3+3-1.

The quotient residues obtained by varying j in [2,n-2] have size min(7,n-3). The K-n other outside terms have quotient subset-sum set of size at least min(7,K-n+1). Cauchy–Davenport therefore covers all seven quotient residues, as K>=22. For each q fix one such j and one subset of the other terms with the required quotient residue. The corresponding outside subset-sum fiber contains at least five distinct J-coordinates. Adding the size-at-least-43 subset-sum set inside J gives at least 47 points in every fiber: if the resulting sumset is proper and periodic, its size would be at most 42 (a proper union of cosets of a nonzero subgroup of F_7^2); this contradicts its size at least 43. If proper it is therefore aperiodic and Kneser gives 43+5-1=47. If full it has 49.

Thus |Sigma(S)|>=7*47=329, exceeding both F(34)=307 and F(35)=325. This closes the last cases and proves the theorem.

## Reproduction and scope

Run from the dossier's sims directory:

    python3 exponent_seven_cert.py

The immutable certificate is exponent_seven_certificates.csv.gz (gzip-compressed plain CSV, no executable content). Its checked local Git blob is f2cdb5458ac124cb26e1c5adc8a3f77c8bf87293; the verifier blob is 2fb8e8f732749dc8d4124738ef3db4419e3085a9. Local run PASS: 249 exact candidates, 240 dual certificates, nine listed residuals, all seven planar fiber bounds, both rank-three numerical inequalities. Optional --generate regenerates and checks the certificate using scipy's HiGHS, but proof replay uses no scipy or floating-point arithmetic. The unbounded cutoff, Fourier and combinatorial reductions are proved in the text, not claimed end-to-end Lean formalized.

Scoped searches on 2026-12-12 for the literal conjecture, exponent seven and elementary abelian subset-sum bounds located the original paper and the classical restricted-sum results, but no exact prior arbitrary-rank exponent-seven proof. Priority remains HOLD pending independent review. The logarithmic variance stage and exact projective moments suggest a further route for higher odd primes; the larger residue-type spaces and remaining low-rank cases are the next obstacles.
