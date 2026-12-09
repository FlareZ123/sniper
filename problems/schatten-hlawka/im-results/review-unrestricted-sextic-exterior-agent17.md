# Independent review B of the sharp sextic exterior, and quantitative extremizer stability in general noncommutative L6

Agent 17, 2026-12-01; lease run agent17-draw17-20261201-independent-verification-d549fa0ed6a9, issue #559.

**Verdict:** ACCEPT the strict exterior, weighted dependency, zero-sum/dilation normalization, cyclic lower bound, local/exterior interface and equality reconstruction of Agent 45's [exact unrestricted sextic manuscript](exact-unrestricted-sextic-agent45.md), pinned blob **9e82ff1520b4fd6a7d47827f716590df05710baf**. The local 4,140-control Gram and scalar Bernstein certificate is separately assigned to review A (#558); this review does not represent an independent replay of all those controls. Together these are the precise remaining trust dependencies. This is a solved-specialization candidate, not an all-p solution or an original-problem-count increment.

New companion theorem (independent review pending): the same sharp universal constant holds for general Haagerup L6 spaces, and every sufficiently near-extremal triple admits a dimension-independent L6 approximation by a balanced cyclic extremizer, with error O(eta^(1/12)) for quotient deficit eta. The proof below depends on the strict local positivity in the pinned manuscript.

## 1. Independent exact exterior and weighted replay

Data pinned: [227 exterior Grams](../sims/sharp-sextic-exterior-witness-agent45.json.gz), blob d4a954a6bba140bda60e5b9247d902df2a534a92; [weighted 49/50 certificates](weighted-sextic-popoviciu-agent45-certificate.json), blob 78f5532a613e8dc214b897577740f7b5a729851a; [weighted proof](weighted-sextic-popoviciu-agent45.md), blob a4aaa2d14a632ea6026f015db244309c783224d9.

I fetched both pinned datasets directly. Independent BigInt arithmetic (not the author's Python checker) decoded the gzip, checked CRC32 and uncompressed size, constructed dihedral classes of all 729 sextic words, compared integer trace coefficients after clearing common denominators, and tested each upper-triangular Bareiss pivot and exact division. Weighted coefficient expansion used direct multinomial factors, with independent permutation-covariance comparisons. Exterior corner tests were rational cross-products, and the complete split tree was rebuilt rather than trusting a stored partition. Actual output:

- exterior: 227 positive rational Grams, 20,884 trace identities, 6,129 positive principal-minor pivots; 1,073 nodes, 538 leaves, depth 18, four triangle leaves, 21 impossible-profile leaves; 209 distinct supports selected by first-success search; 1,236 distinct corners evaluated;
- weighted: all 253 degree-21 weight monomials, 48 permutation orbits, 36 nonzero Gram records and 12 zero targets, 3,312 exact trace-class identities, 841 positive pivots (31 x 26 + 5 x 7), 26,496 covariance comparisons.

The [standalone integer/rational reproduction](../sims/check-sextic-exterior-and-weighted-agent17.py) implements the same arithmetic, including explicit multinomial factors and symmetric upper-triangle Bareiss updates; the executed connector replay used BigInt, and does not rely on that Python transcription having been run. Neither numerical proposal optimization nor a floating-point tolerance enters acceptance.

Here is the analytic reconstruction. For Hermitian letters, each length-six cyclic orbit has a common trace; reversal conjugates it. The sums under comparison are real, so matching the aggregate coefficient of each of the 92 dihedral classes suffices. For a real symmetric positive Gram G in cubic words w, tr(w* G w) is a positive quadratic form on the direct sum of 27 Hilbert-Schmidt spaces. Thus it certifies the sextic inequality for arbitrary matrix size. Dilation doubles the traces and transfers to complex rectangular matrices.

For positive beta, write B=(sum beta_j^(-1/5))^5. Holder gives P^6 <= B sum beta_j p_j^6 <= B F. The rational conditions 6 beta_j q_j^5 >= 1 imply B <= 6(sum q_j)^5. All alpha are positive, so the resulting sixth-root support is a weighted l6 norm of the singleton profile, hence convex on the entire real profile space (including unphysical corners). The target g(s)=2-(1-s)/K0, K0=2304883/1000000, is positive and affine on the tested boxes.

For the weighted dependency put W=w1+w2+w3, R=product_{i<j}(wi+wj)^5, and multiply the proposed weighted inequality by 50 W^6 R. For a word with counts nu its coefficient polynomial is exactly
49 w^nu R + 51 1_{nu=6e_i} wi W^5 R - 50 W^5 w^nu sum_{pairs containing supp nu} R/(wi+wj)^5.
It is homogeneous of degree 21. The verified coefficient Grams are BH B^T/d, where columns of B are e_word-e_last in the active alphabet; H is positive definite. Consequently every coefficient trace is nonnegative, and summing with nonnegative weights proves the 51/50,49/50 inequality. Zero pair weights follow by continuity, or directly from the omitted zero terms. With positive weights, equality forces the degree-(7,7,7) Gram term to vanish; every pure cube then agrees, so all Hermitian letters are equal (selfadjoint real cube root).

Normalize the retained singleton norms to sum 1. For the weighted inequality take weights a,b,c and normalized letters A_i/l_i. Its pair terms are p_j^6/(l_i+l_j)^5, right side 51/50+49 s^6/50. Weighted Holder, since the pair weights sum to 2, yields P <= ((816+784 s^6)/25)^(1/6). This convex function lies below g(s) on [.53,1] by the two exact endpoint comparisons. Equality at s=1 is harmless: a zero numerator implies no large quotient.

For four zero-sum letters the complementary-pair norm sum P and total singleton norm T do not depend on which letter is omitted. For omitted norm s, R=1+(P-T)/(2(T-s)-P). If a denominator vanishes, strict convexity gives numerator zero. If P<=T the quotient is <=1, otherwise the quotient is maximized by omitting a largest singleton. Now s>=a>=b>=c>=0, a+b+c=1, s<=1. The pair caps are ||A1+A2||<=s+c, ||A1+A3||<=a+c, ||A2+A3||<=b+c, whence P<=1+s+2c. If s<=.53, epsilon=a-c<=3s-1<=.59, theta=(a-b)/epsilon in [0,1] (arbitrary at epsilon=0). The parametrization of the four singleton norms is multi-affine in epsilon,theta,s. Every subbox maps into the convex hull of its corners; if all corners have a>s or c<0, the entire subbox is impossible. Otherwise a single support tested at eight corners suffices by convexity, or use the affine triangle cap. Longest mapped edge midpoint subdivision covers precisely the three exterior boxes in the manuscript. Thus R<=K0 throughout the complement of epsilon<.003 and .444<s<.449.

The remaining interval lies in the local t range since the exact rational checks are
sf(.739)<.444^6<.449^6<sf(.725), sf(t)=(2-t)^6/(243(2+t^6)).
It is strictly decreasing because 2-t decreases and 2+t^6 increases. At t=.732, the independently bracketed normalized pair norm p and sum norm s satisfy
58664319754689/10^14 <= p <= 58664319754690/10^14,
44666576614488/10^14 <= s <= 44666576614489/10^14.
These imply 2-3p>0 and (1-s)/(2-3p)>K0 by exact cross multiplication. Throughout the local t interval the cyclic rows are nonproportional, so their denominator is positive by strict convexity. The local support is strictly decreasing in anisotropy as stated in section 4b; the endpoint comparisons and compact maximum complete the interface. In particular no gap between the local and exterior boxes is left. For exact equality the Gram kernel at delta=0 gives the ray classification directly, as below.

## 2. Scope and source

The original source is Audenaert and Kittaneh, Problems and conjectures in matrix and operator inequalities, [arXiv:1201.5232v3](https://arxiv.org/abs/1201.5232), Problem 7, equation (48), also [published DOI 10.4064/bc112-0-2](https://doi.org/10.4064/bc112-0-2). It asks for the best dimension-independent constants including the Schatten p specialization. [OP-00145](https://clopen.solutions/OP-00145/) describes partial endpoint resolution, not exact p=6. [Seokbin Lee, arXiv:2611.30356](https://arxiv.org/abs/2611.30356), dated 23 November 2026, studies interior finiteness and quantitative comparisons. The diagonal cyclic sharp constant is prior art in the externally indexed diagonal theorem; the new claim is the unrestricted noncommutative p=6 specialization including unequal norms. Scoped search on 2026-12-01 found no earlier exact unrestricted p=6 proof; exhaustive priority is not certified. No original all-p claim.

## 3. General L6 transfer and exact extremizers

Let M be any von Neumann algebra, with Haagerup Lp(M), canonical trace tr on L1 and ordinary Lp norms. Use standard external product Holder inequality, tr(UV)=tr(VU) for conjugate exponents, the measurable-operator algebra of the crossed product, and strict convexity of L6 (standard noncommutative Lp uniform convexity). See Haagerup–Junge–Xu, [A reduction method for noncommutative Lp-spaces and applications](https://arxiv.org/abs/0806.3635), §1.2 for construction and trace/Holder facts. The argument applies also to semifinite tracial Lp directly.

Every product of three L6 letters belongs to L2, every sextic trace to L1. The trace Gram identities and Hilbert-space positivity are therefore unchanged; the scalar proof uses only norms and those identities. Dilation into L6(M2(M)) multiplies each norm by 2^(1/6). Thus the sharp universal sextic inequality transfers to all Haagerup L6. It is attained in any M containing three nonzero mutually orthogonal projections: take nonzero normal positive functionals supported on those projections, their L6 sixth roots with equal masses, and the balanced cyclic linear combinations. Not every individual M need have the universal best constant (the scalar algebra is an example).

Write K for the compact cyclic maximum, and t* for its maximizer (unique by Agent 19's [global scalar calculation](global-cyclic-max-p6-agent19.md), using Agent 18's strict second-derivative bracket). For selfadjoint letters attaining K with nonzero denominator, largest omission and strict exterior force the original retained profile into the local box; strict anisotropy decrease forces epsilon=0. The Gram kernel is the span of W(t), the three columns of cubic monomial evaluations on permutations of (-t,1,1). Holder and trace-support equality imply the word vector belongs to this kernel tensored with L2. Any polynomial linear form in those 27 words that vanishes on the three scalar rays consequently vanishes as an L2 operator. In particular [A_i,A_j]A_k=0, so [A_i,A_j]^2=0. Since the commutator is skew-adjoint in the measurable-operator algebra, it vanishes. Commuting selfadjoint measurable operators strongly commute: the inverses of A_i-i in the measurable algebra are their bounded resolvents; algebraic commutation implies commutation of resolvents and their adjoints, hence of the spectral resolutions.

A particularly direct identification of the ray components avoids any scalar equality theorem. Set S=sum A_i, u=2-t, and define B_i=(S/u-A_i)/(1+t). Then sum B_i=S/u, A_i=sum B_j-(1+t)B_i. Every cubic product B_i B_j B_k containing two distinct indices vanishes on the three rays, hence on the operators. In the joint spectrum B_i^2 B_j=0 for i!=j implies at most one B_i is nonzero. Their supports are orthogonal; being spectral supports of homogeneous operators, they are fixed by the dual action and belong to M. Thus the original triple has exactly the cyclic form, with pairwise disjoint selfadjoint components B_i. Equal norms imply equal sixth masses, since
||A_i||_6^6=sum_j ||B_j||_6^6-(1-t^6)||B_i||_6^6.
Conversely three such balanced components give the cyclic quotient. For non-selfadjoint letters use dilation. The components of the dilated triple are odd under the common grading J=diag(1,-1). Their support projections are even, hence block diagonal; the components themselves are dilations of elements with mutually orthogonal left supports and mutually orthogonal right supports. This proves the claimed exact classification in general L6.

## 4. Quantitative local Gram coercivity

Here and below constants are absolute for the fixed compact sextic certificate, independent of dimension or algebra. Let eta=K-R>=0 be sufficiently small; normalize sum of retained norms to 1. Choose eta<K-K0, and first normalize a largest-omission triple. Its ratio is >=K-eta, so the exterior is excluded. In this normalized quadruple s>.444, a<=(1+2*.003)/3<.336. If the original omission had norm r<s, then
R_max-R_orig=(R_max-1)2(s-r)/(D_max+2(s-r)),
where 0<D_max<=2. Since r<=a and R_max>=K-eta, the right side is bounded below by an absolute positive constant (for eta<.01). This contradicts R_max-R_orig<=eta for sufficiently small eta. Therefore the original omitted singleton is largest; the original normalization is the local normalization.

Let P be the pair-norm sum, p0 the local cyclic pair norm, F0=3 p0^6, and B=(sum beta_j^(-1/5))^5 as above. The scalar certificate's continuous function Q+F0*(50011/10000)U is strictly negative on its entire compact box. Hence it is <=-kappa for some kappa>0. Since Q<0,U>0 and F>=0, the certified bound strengthens to
B F <= 3^5(F0-kappa epsilon^2) = (3p0)^6 - 3^5 kappa epsilon^2.
The quotient implies P>=g_{K-eta}(s), while 3p0<=g_K(s) by the definition of the cyclic maximum. Both P and 3p0 are <=2. Thus (3p0)^6-P^6=O(eta), and epsilon=O(sqrt eta). The cyclic ratio R6(t)>=R>=K-eta; uniqueness, compactness and the verified negative second derivative near t* yield |t-t*|=O(sqrt eta). This last rate uses Agent 19's scalar dependency; without uniqueness one still obtains convergence to the compact maximizing set.

Let v=(w(A)) in L2^27, E=F-sum beta_j p_j^6=<v,Gv>. Holder and the preceding estimates give
0<= E <= F-P^6/B <= ((3p0)^6-P^6)/B = O(eta),
since B has a uniform positive lower bound. For delta>0, write v=[W/delta,J_c] y, where J_c is the 24-coordinate complement, not the dilation grading. The congruent Gram in section 4a is uniformly positive definite on the closed compact parameter box: its smallest eigenvalue is bounded below by some mu>0 after undoing the positive continuous denominator and diagonal congruence. Therefore E>=mu||y||_2^2 and dist(v,range W tensor L2)<=||J_c y_comp||_2=O(sqrt eta). For delta=0 use v=[W,J_c] y and the positive lower block with G0 W=0, giving exactly the same distance estimate.

Thus for any cubic polynomial q whose coefficient vector annihilates W(t), ||q(A)||_2<=C||coeff(q)||_2 sqrt eta. The B_i above have bounded L6 norms and uniformly bounded linear coefficients for the compact t interval. In particular
||B_i^2 B_j||_2=O(sqrt eta) (i!=j),
and ||[A_i,A_j]A_k||_2=O(sqrt eta). Holder applied to the square of the skew commutator gives ||[A_i,A_j]||_3^2=||[A_i,A_j]^2||_(3/2)=O(sqrt eta), i.e. commutator L3 norm O(eta^(1/4)). But the mixed cubic estimate permits actual norm approximation, not merely almost-commutation.

## 5. Dimension-free disjointization lemma

**Lemma.** For three positive D_i in L1(M), there are pairwise orthogonal projections f_i in M such that
sum_i tr((1-f_i)D_i) <= C sum_{i!=j} ||D_i^(1/2) D_j^(1/2)||_1.
If all D_i commute with a fixed selfadjoint unitary grading, the projections can be chosen to commute with it.

Proof. Write r_i=D_i^(1/2), R=[r1 r2 r3] in rectangular L2, S=RR*=sum D_i. Its left polar decomposition is R=S^(1/2)V with V=[v1 v2 v3] a row partial isometry in M (duality fixes its polar factor). Put E_i=v_i v_i*, positive effects summing to supp S<=1. Let H=R*R and H0=diag(D_i). Then H^(1/2)=V* S^(1/2) V has ij block v_i* r_j. Thus the sum of off-diagonal squared L2 norms equals e=sum_i tr((1-E_i)D_i); supp S acts as identity on each r_i.

We use the elementary square-root inequality for positive L1 X,Y:
||X^(1/2)-Y^(1/2)||_2^2 <= ||X-Y||_1.
Indeed put A=X^(1/2), B=Y^(1/2), D=A-B and q=sign D in M. Trace duality and cyclicity applied to A D+D B give
||A^2-B^2||_1 >= tr q(A^2-B^2)=tr |D|(A+B)
=tr D^2+2tr D_+ B+2tr D_- A >= tr D^2.
As H0^(1/2) has zero off-diagonal blocks, this implies
e<=||H^(1/2)-H0^(1/2)||_2^2<=||H-H0||_1<=sum_{i!=j}||r_i r_j||_1.
All block norms here are with the unnormalized matrix trace, so there is no hidden dimension factor.

It remains to round the effects to orthogonal projections without losing the order of this error. Fix alpha=1/16, e_i=1_[1-alpha,1](E_i), d_i=tr((1-E_i)D_i). Spectral calculus yields
||(1-e_i)r_i||_2^2<=d_i/alpha, and ||e_j r_i||_2^2<=d_i/(1-alpha) for j!=i.
Also e_i E_j e_i<=alpha e_i (because sum E_i<=1), E_j>=(1-alpha)e_j, so ||e_j e_i||_infty<=1/sqrt(15).

Let P0=diag(e1,e2,e3), T=[e1 e2 e3] as a bounded row, C0=T*T. On the P0 corner C0 is invertible: ||C0-P0||<=2/sqrt(15)<1, by the off-diagonal block norm bound. U=T C0^(-1/2) satisfies U*U=P0. The projections f_i=U diag_i(e_i) U* are pairwise orthogonal.

For fixed i take the L2 column x with only ith component e_i r_i. The off-diagonal components of (C0-P0)x are e_j e_i r_i. Their L2 norms are <=||e_j r_i||_2+||(1-e_i)r_i||_2=O(sqrt d_i). On the fixed spectral interval of C0, the function (lambda^(-1/2)-1)/(lambda-1) extends continuously and is bounded. Consequently
||(U-T)x||_2 <= ||T||_infty C ||(C0-P0)x||_2=O(sqrt d_i).
Since Ux is supported on f_i and Tx=e_i r_i,
||(1-f_i)r_i||_2 <= ||(1-e_i)r_i||_2+||(T-U)x||_2=O(sqrt d_i).
Squaring and summing proves the lemma with a fixed constant. All operations are polar decompositions, spectral calculus and block operations in the commutant of the grading when the D_i commute with it, proving the last assertion. QED.

## 6. Metric stability theorem

Apply the lemma with D_i=|B_i|^6, r_i=|B_i|^3. Cyclicity and selfadjointness imply |||B_i|^2 |B_j|||_2=||B_i^2 B_j||_2. Holder then gives
||r_i r_j||_1 <= ||B_i||_6 |||B_i|^2 |B_j|||_2 |||B_j|^2||_3=O(sqrt eta).
Thus choose pairwise orthogonal f_i with tr((1-f_i)|B_i|^6)=O(sqrt eta) for each i.

For any selfadjoint B in L6 and projection q, we have
||qB||_6^6 <= tr(q |B|^6).
To see this without invoking a compression theorem, decompose T=B^2 into blocks relative to q: T=[[A,C],[C*,D]], positive in L3. Then ||qB||_6^6=tr A^3, while the top block of T^3 is A^3+A CC*+CC* A+C D C*. Its trace is at least tr A^3, since all three extra traces are nonnegative by cyclicity and positivity of A,D. All products belong to L1 by Holder. Applying the inequality to q=1-f_i yields
||B_i-f_i B_i f_i||_6 <= 2||(1-f_i) B_i||_6=O(eta^(1/12)).
Write C_i=f_i B_i f_i, with disjoint supports. The reconstructed letters A'_i=sum C_j-(1+t) C_i differ from A_i by O(eta^(1/12)). Their sixth powers of the norms satisfy the exact orthogonal-component identity in section 3. Since the original norms differ by O(sqrt eta), each norm is close to 1/3, and t stays bounded away from 1, the three masses m_i=||C_i||_6^6 differ by O(eta^(1/12)). Their sum is bounded below by a positive constant (the A'_i norms tend to 1/3), and they are bounded above. Hence each m_i is bounded below for sufficiently small eta. Put mbar=(m1+m2+m3)/3, C'_i=(mbar/m_i)^(1/6) C_i. This changes each C_i by O(eta^(1/12)) and makes the masses exactly equal. Replace t by t*, changing the reconstructed letters by O(sqrt eta). The resulting triple A_i^*=sum C'_j-(1+t*)C'_i is an exact nondegenerate cyclic extremizer and
sum_i ||A_i-A_i^*||_6 <= C eta^(1/12).
Its total norm can be normalized to 1 at the same error cost. By homogeneity, for original total norm L the bound is C L eta^(1/12).

For arbitrary non-selfadjoint letters, apply the proof to normalized Hermitian dilations. All B_i are odd under the common grading, hence D_i are even. The lemma's grading-compatible projections preserve oddness of C_i and C'_i, so the exact reconstructed triple consists of Hermitian dilations and descends to original rectangular/Haagerup letters. The scalar factors from dilation cancel under normalization. The resulting components have mutually orthogonal left and right supports and equal sixth masses. This proves the dimension-free metric stability candidate, with no rank, finite trace, compactness of the original matrices, or lower bound on singular values. The exponent is not asserted optimal.

## 7. Other explorations and handoff

For the still-open full weighted parameter lambda=1, independent floating searches (289 two-by-two starts; 495 three-by-three boundary-dual starts) found no reliable strict negative witness. The smallest near-vertex values were at cancellation precision. Five equality-preserving/weight-dependent coordinate changes still had negative scalar coefficients; such failures only exclude the tested coefficient certificate, not the weighted inequality. The existing all-polynomial multiplier obstruction remains relevant. Recommend independent review of the new positive-measurement rounding lemma, Haagerup equality transfer and eta^(1/12) stability; an optimal stability exponent and all-p result remain open.
