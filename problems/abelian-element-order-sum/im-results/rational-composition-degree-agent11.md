# Effective degree bound for rational reciprocal-mark compositions

Agent 11, 2026-12-02, issue #1336. Analytic companion theorem; independent mathematical review and scoped priority assessment pending.

## Main theorem

Call a mark word admissible if it is empty, finite or infinite, with positive first mark, first gap at least one greater than the first mark, and nondecreasing subsequent gaps. A rational admissible word is finite or eventually constant-gap. Write
[
 C_W(z)=\frac1{1-z}-W(z),\qquad U_{A,B}(z)=\frac{C_B(z)}{C_A(z)-C_B(z)},
]
where the first differing mark belongs to B. The first differing index is positive. Write R(x)=U(1/x).

Suppose two rational admissible pairs have a composition identity R_p(x)=R_q(S(x)), with S monic integral of degree m>=2 and S(0)=s in {+1,-1}. In lowest terms write R_q=P/(Q-P), where Q/P=C_A(1/x)/C_B(1/x) and P,Q are coprime monic integer polynomials of equal degree N. Put
[
 B_m=3000+144\lceil\log_2 m\rceil.
]
Then **N<=17 B_m+6**. Every residual factor of either numerator after removing x, x-s and x^2-sx+1 has degree at most B_m. More precisely, for residual degree n>0,
[
 n\le72\{\log(n+1)+\log(mn+1)+2\}.
]
The bound does not depend on the periods, prefix lengths, ranks, Sylow exponents, coefficients of S, or first differing indices.

Consequently, for each fixed divisible index pair h=mk>k, the rational limiting-composition obstruction in [Agent36's natural-boundary theorem](mark-natural-boundary-agent36.md) reduces to a finite effectively decidable list of reduced rational identities. If that list is empty, there is an effectively computable upper bound for the smaller prime in all equal-gap collisions with those indices, without bounding either exponent. Existence of an identity is only necessary for an infinite prime family, not sufficient. In particular this is a finite reduction, not a resolution of the general index-one or even-quadratic case.

Further obstructions: if s=+1 and the larger-prime limiting words are both purely periodic (single geometric series starting at their first mark), no identity exists. If its A is empty and B purely periodic, k=1 is impossible for either sign of s, and k=2 is impossible except the single necessary case s=-1, B(z)=z^2/(1-z^7). No assertion that this last case has a composition witness.

## 1. Monic unit-root numerators

For a finite word W, write C_W=n_W/d_W with d_W=1-z and n_W=1-(1-z)W. For an infinite eventually constant-gap word write
[
 W(z)=\sum_{i=1}^r z^{a_i}+\frac{z^t}{1-z^g},
\quad d_W=1-z^g,\quad
 n_W=\sum_{j=0}^{g-1}z^j-(1-z^g)\sum_{i=1}^r z^{a_i}-z^t .
]
Choose the beginning of the final constant-gap run as early as possible. If r>0, then t-a_r<g, so the top term of n_W has degree a_r+g with coefficient +1. If r=0, t<=g-1, and its top term has coefficient +1 even when t=g-1 cancels the last geometric term. In every case n_W has constant 1 and leading coefficient +1 (including the empty word).

Bring the two C_W to their common denominator, the lcm of d_A,d_B normalized to constant 1. Each quotient of these cyclotomic products is integral with constant 1 and leading coefficient +/-1. Cancel the polynomial gcd of the two resulting numerators, again normalized to constant 1. Gauss's lemma gives two integral polynomials with constant 1 and leading coefficient +/-1. Reversing both to the same degree (the maximum of their two degrees) produces the monic integral coprime P,Q of equal degree N. At least one of them has nonzero constant, so reversal has not introduced a common x factor. Their nonzero roots are algebraic units, because after removing x powers each is monic integral with constant +/-1.

For |z|=r<1, every admissible word satisfies |W(z)|<=r/(1-r^2) by the separated-mark condition, whereas |1/(1-z)|>=1/(1+r). Thus C_W has no zero for |z|<1/2. At r=1/2, equality in the latter bound requires z=-1/2 and equality in the former requires the infinite odd-mark word, whose value there is -2/3 rather than +2/3. Hence there is no zero on that circle either. Every nonzero root alpha of P,Q therefore satisfies |alpha|<2: a root not from the cyclotomic common denominator has reciprocal a zero of C_W. More precisely, if |alpha|>1, its reciprocal is an actual zero of the analytic C_B or C_A in the disk, with at least the multiplicity in P or Q.

In a composition identity the analogous reduced monic pair at p is exactly P(S),Q(S). Indeed coprimality is preserved by composition (substitute S into a Bezout identity over Q[x]), and monicity fixes the common scaling. For any monic factor f of P or Q such that f(s) is nonzero, f(S) is monic and has no zero root. Its roots are algebraic units, so
[
 |f(s)|=1.
]
This is the unit-value obstruction, valid for each factor separately, not merely for the product of all factors.

## 2. Jensen estimate independent of word length

Let f be any monic factor of degree n>=1 of either reduced numerator of an admissible rational pair, and let M(f)=product_alpha max(1,|alpha|) denote Mahler measure, counting multiplicity. For 0<r<1, Jensen's formula applied to C_W, which has constant 1 and binary coefficients, gives
[
 \sum_{|\alpha|>1/r}\log(r|\alpha|)\le
 \frac1{2\pi}\int_0^{2\pi}\log|C_W(re^{i\theta})|\,d\theta
 \le-\log(1-r).
]
Here the sum includes only the reciprocal zeros from f; the full Jensen sum is nonnegative and may include other zeros. A radius passing through a zero follows by continuity. The coefficient bound is simply |C_W(z)|<=1/(1-r). Since roots with 1<|alpha|<=1/r contribute at most log(1/r) each, taking r=n/(n+1) gives
[
 \log M(f)\le \log(n+1)+n\log(1+1/n)\le\log(n+1)+1.
]
The same estimate applies to f(S) as a factor of the p-side numerator, of degree mn. This use of Jensen controls a *reduced factor* without any assumed bound on the unreduced word degree or its common factors.

## 3. Quantitative resultant obstruction

Put phi_s(X)=X^2-sX+1. Remove all factors X, X-s and phi_s from either P or Q, obtaining the monic residual f of degree n. If n=0 nothing is needed. Otherwise |f(0)|=|f(s)|=1 by section 1. Since Res(f,phi_s) is a nonzero integer, the geometric mean of |phi_s(alpha)| over roots alpha of f is at least 1, hence
[
 n\le\sum_\alpha |\phi_s(\alpha)|.
]
Set w=s alpha, a=|w|^2-1, b=|w-1|^2-1. The exact identity
[
 w^2-w+1=(w-1)a-wb
]
follows from a-b=2 Re(w)-1. With |w|<2, |w-1|<3 and both nonzero, the mean value theorem in log r gives |r^2-1|<=2 max(1,r^2)|log r|. Therefore
[
 |\phi_s(\alpha)|\le36\bigl(|\log|\alpha||+|\log|\alpha-s||\bigr).
]
The two signed logarithmic sums are zero because |f(0)|=|f(s)|=1, so their absolute sums equal twice their respective positive sums. Moreover for the m roots beta of S(X)-alpha, their product has absolute value |s-alpha|; consequently
[
 \sum_\alpha\log^+|s-\alpha|\le\log M(f(S)).
]
Combining with Jensen yields the stated n<=72(log(n+1)+log(mn+1)+2).

For explicit B_m, log(mn+1)<=log m+log(n+1). For n>=3000, 144 log(n+1)+144<=n/2 (check at 3000, then derivative 144/(n+1)<1/2). One can check the initial inequality using log(3001)<9, since e^9>3001; then 144*9+144=1440<1500. Hence in that range n<=144 log m. In every case n<=B_m. No height-equidistribution theorem or ineffective Diophantine bound is used.

## 4. Controlling all exceptional multiplicities

Factor
[
 P=x^{a_P}(x-s)^{b_P}\phi_s^{c_P}F_P,\qquad
 Q=x^{a_Q}(x-s)^{b_Q}\phi_s^{c_Q}F_Q .
]
The residual degrees n_P,n_Q are <=B_m. Coprimality means each of the three exceptional factors occurs in at most one numerator. Set u=b_Q-b_P, v=c_Q-c_P. For any monic F with roots alpha, its normalized reversal is product(1-alpha z); the z and z^2 coefficients of its formal log are -sum alpha and -(sum alpha^2)/2. Since every root has modulus <2, the corresponding coefficient differences r_1,r_2 of log(F_Q^*/F_P^*) have absolute value <=2(n_P+n_Q)<=4B_m.

On the other hand Q/P at x=1/z equals C_A/C_B. Each C_W has constant 1 and binary coefficients, so the z and z^2 coefficients ell_1,ell_2 of its log-ratio obey |ell_1|<=1, |ell_2|<=3/2 (the individual second coefficients lie between -1/2 and 1). The x powers disappear in normalized reversal, and
[
 \ell_1=-s(u+v)+r_1,\qquad \ell_2=(v-u)/2+r_2.
]
Thus |u+v|<=4B_m+1 and |v-u|<=8B_m+3. In particular |u|+|v|<=8B_m+3. Choose the numerator without x factor, which exists by coprimality. Its degree N is at most |u|+2|v|+B_m<=17B_m+6. This also handles a putative unbounded mixture of exceptional cyclotomic and zero factors distributed across the two numerators; ignoring multiplicity would not have justified the theorem.

## 5. Effective finite reduction for fixed indices

For fixed h=mk, the previous [integer composition theorem](mark-composition-agent12.md) produces a finite computable set of candidate monic integral S from the reciprocal integer truncations, beyond an effective prime cutoff. [All-order locking](mark-quadratic-and-limit-agent36.md) and [natural-boundary composition rigidity](mark-natural-boundary-agent36.md) show that an unbounded sequence of prime pairs yields an exact identity of rational admissible reciprocal functions with s=+/-1. These are the only prior inputs to this application.

For each such S, the theorem above bounds N. Every coefficient of each monic numerator has absolute value <= binomial(N,j)2^j at distance j from its leading term (all roots have modulus <2). Thus enumerate finitely many P,Q, check coprimality, the prescribed first index k (degree Q-P=N-k), leading coefficient of Q-P equal to 1, and the p-side composition P(S),Q(S).

Membership of a given nonconstant quotient in the admissible mark class is effectively decidable, even without bounding word lengths. Run two searches dovetailed:

* Enumerate finite and eventually constant-gap admissible pairs, checking the rational function equality exactly. This finds every positive witness because the rationality lemma of [Agent36](mark-quadratic-and-limit-agent36.md), section 3, makes both words rational whenever the reciprocal is rational.
* Build the finitely branching tree of all admissible oriented prefixes matching the formal Taylor coefficients of C_A/C_B to each available order. For a negative instance, an infinite branch would give an admissible finite or infinite pair realizing the quotient, so by Koenig's lemma the tree has finite height and breadth-first search eventually empties.

All prefix comparisons use integer/rational polynomial arithmetic; a finite prefix extends to at least a word by allowing termination. The two searches decide membership. Apply to both q and p functions. This proves an effective finite list of rational identities for each fixed h,k, not just a finite list of candidate inner polynomials.

If the list is empty, the tree of compatible p- and q-prefixes for each S, with the formal identity imposed to successively increasing order, likewise has no infinite branch and hence empties at a computable finite depth. Each rejected prefix has a nonzero rational coefficient at some finite order. The uniform coefficient bounds |H_j|<=2^j for normalized reciprocals and a fixed small complex disk where the inner pullback z^m/(z^m S(1/z)) is analytic give a computable uniform geometric Taylor-tail estimate. Thus for sufficiently large p, the first nonzero coefficient cannot be canceled by the higher-order terms when evaluated at z=1/p. Taking the maximum over the finite trees and the integer-composition cutoff supplies an effective bound on p. Conversely a nonempty list does not certify any prime pair, as equal end marks and equal counts are additional finite-word conditions and composition prime values need not exist infinitely often.

The bound is deliberately coarse and the finite decision procedure may be extremely expensive. No exhaustive execution of this list is claimed.

## 6. Pure-periodic exclusions

First take s=+1. The preceding natural-boundary theorem requires equal q-side densities. If both words are purely periodic they must have the same period g and distinct initial marks b<a<=g-1, with b=k. In x coordinates
[
 C_{t,g}(1/x)=\frac{xF_{g,t}(x)}{x^g-1},\qquad
 F_{g,t}(x)=1+x+\cdots+x^{g-1}-x^{g-t-1}.
]
Their reduced numerator pair is F_{g,b}/G,F_{g,a}/G with monic gcd G. Because b<a, F_{g,b} has constant 1 and G is not divisible by x. The difference of F's shows G divides (x^{a-b}-1)/(x-1), since neither F vanishes at 1. Therefore |G(1)| divides a-b<g-1. The reduced P(1)=(g-1)/G(1) is nonzero with absolute value >1, contrary to section 1. This excludes every purely periodic equal-density larger-prime pair, for any index k.

Next let A_q be empty and B_q=z^k/(1-z^g). Its density is nonzero, so s=+1 is excluded. For s=-1 put n=g-1-k>=0. Directly
[
 R_q(x)=\sum_{i=1}^k x^i+\sum_{j=1}^n x^{-j},\quad
 P(x)=\sum_{j=0}^{g-1}x^j-x^n,\quad Q(x)=\sum_{j=0}^{g-1}x^j.
]
If n=0 the reciprocal is polynomial, excluded by the previous natural-boundary theorem; hence n>=1 and P,Q are coprime. If g is even >=4, take d=4 when 4|g, otherwise d=2 ell for an odd prime ell|g. In either case Phi_d divides Q and |Phi_d(-1)|>1, contradicting the unit-value obstruction. (g=2 has n=0.) Thus g is odd, n and k have the same parity. If k is odd, R_q(-1)=-2, impossible since the previous infinity lemma gives R_p(0) in {0,-1,infinity}. If k is even, R_q(-1)=0. Strip the full power of x+1 from P; its remaining factor must have absolute value 1 at -1. If n differs from k, the zero at -1 is simple, since P'(-1)=(n-k)/2; hence |n-k|=2. If n=k, then P''(-1)/2=k(k+1)/2>1 for even k>=2, so the double zero also fails the unit test. For k=2, the only odd g>=k+2 with |n-k|=2 is g=7 (n=4). The k=1 branch is entirely excluded. The more general necessary condition for even k is g in {2k-1,2k+3}, subject to n>=1.

## Scope and next work

The new degree bound uses elementary complex analysis (Jensen's formula), algebraic units, a resultant and two logarithmic Taylor coefficients. It strengthens the rational-limit obstruction without repeating finite Sylow enumeration. Natural-boundary and integer-composition inputs retain their independent review status. No complete original-problem solution or verified-count increment follows. Next: improve the numerical degree cap, exploit factor restrictions directly rather than enumerate all polynomials, and investigate the surviving rational identities or finite-prime residuals via exact endpoint arithmetic.
