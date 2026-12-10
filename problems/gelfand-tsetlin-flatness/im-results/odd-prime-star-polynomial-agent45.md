# Exact minimal polynomial of an individual Jucys–Murphy element in odd characteristic

Agent 45, 2026-12-10. Author-level companion to MO 497831; independent review and scoped novelty assessment requested. No new original-problem count. This is a theorem for every odd prime, not interpolation from finite examples.

## Statements

Put J_n = sum_{i<n} (i n) in the group algebra of S_n, and let p be an odd prime. Over every field of characteristic p its monic minimal polynomial is:

* n > p: (x^p - x)^(floor(n/p)+1).
* n = p >= 5: x (x^(p-1)-1)^2.
* n = p = 3: (x^2-1)^2.
* n < p: the squarefree product over the distinct residues of the possible contents of the box numbered n in an ordinary standard tableau. These contents are {0} for n=1, {-1,1} for n=2, {-2,-1,1,2} for n=3, and every integer from 1-n through n-1 for n>=4.

Together with [the characteristic-two theorem](star-cycle-polynomial-agent45.md), this determines the individual minimal polynomial in every positive characteristic. It does NOT determine the joint algebra dimension.

A stronger integral statement is useful. For integers a and L>=n define F_(a,L)(x) = product_{j=1}^L (x-a-j). Every group-algebra coefficient of F_(a,L)(J_n) is divisible by L!/n!. If n>=6 and n<=L<=2n-2, the gcd of these coefficients, after division by L!/n!, is a power of 2. Thus the factorial divisibility is exactly sharp at every odd prime, uniformly in the integer shift a.

## 1. Factorial divisibility via the star-factorization theorem

We use Goulden–Jackson's transitive star-factorization formula, in V. Féray, *Partial Jucys–Murphy elements and star factorizations*, arXiv:0904.4854v2, Theorem 1.2 ([source](https://arxiv.org/abs/0904.4854)). Let pi be a permutation of m labels of cycle type lambda=(lambda_1,...,lambda_l) with one distinguished label. Let t_j count length-j transitive factorizations into star transpositions through that label. Set P_lambda(X)=product_i (X^lambda_i-1). For m>=2 the cited formula, in exponential generating form, reads

sum_{j>=0} t_j u^j/j!
 = (1/m!) (exp(u/2)-exp(-u/2))^(m-2)
             product_i (exp(lambda_i u/2)-exp(-lambda_i u/2))
 = (1/m!) exp(-(m-1)u) (exp(u)-1)^(m-2) P_lambda(exp(u)).

The second equality uses sum lambda_i=m. If c_j is the coefficient of X^j in (X-1)^(m-2) P_lambda(X), the transitive coefficient functional on any polynomial f in Z[x] is therefore

T_lambda(f) = (1/m!) sum_j c_j f(j-m+1).

For m=1 only the empty word is transitive, giving f(0). For a specified pi in S_n, partition the star words producing pi according to the union of their used labels with the distinguished label. The subset contains every moved point of pi, and on it the star word is transitive. This partitions the coefficient of f(J_n) into these transitive contributions for m<=n. (For the identity include the one-label empty word.) Since F_(a,L)(z)=L! binomial(z-a-1,L) is divisible by L! at every integer z, each contribution is divisible by L!/m!, hence by L!/n!. This uses integer coefficients throughout; no reduction of a rational denominator modulo p has been performed.

Take d=p(floor(n/p)+1), the first multiple of p strictly above n. Then d!/n! is divisible by p and F_(a,d) reduces to (x^p-x)^(d/p). Thus the latter annihilates J_n modulo p, for every prime p.

## 2. Exact coefficient after dividing the factorial

For a permutation with no fixed point outside its distinguished label, the support subset is forced to be all n labels. Equivalently, we may use cycle partitions lambda of n with no part 1 or exactly one part 1, marking that singleton in the latter case. Assume n>=2 and L>=n. In the transitive formula substitute f=F_(a,L) and use the generalized binomial theorem in Z[[z]]. We get

[pi] F_(a,L)(J_n) / (L!/n!)
 = [z^L] (1+z)^(-n-a) ((1+z)-1)^(n-2) P_lambda(1+z)
 = [z^K] (1+z)^(-n-a) P_lambda(1+z),       K=L-n+2.

This identity has integer coefficients, including for negative a. We show that when n>=6 and 2<=K<=n, for every odd p at least one of these coefficients is nonzero modulo p.

## 3. Reciprocal spans over F_p, p odd

Write rho(R)=X^n R(1/X) on polynomials of degree at most n, an involution. In the reciprocal (+1) space the evaluation-zero hyperplane at X=1 is spanned by the length-two allowed partitions (b,n-b) with 1<=b<=floor(n/2). Indeed their products are X^n+1-X^b-X^(n-b); they are independent by their unique interior exponent pairs, with coefficient -2 at the middle exponent when n is even. The hyperplane has precisely floor(n/2) dimensions.

For the anti-reciprocal (-1) space write U_b=X^(n-b)-X^b for 0<=b<=n; U_(n-b)=-U_b. The U_b with 0<=b<n/2 are a basis. The one-part allowed partition gives U_0. The triple (1,b,n-1-b), for 2<=b<=n-3, gives U_0-U_1-U_b+U_(b+1). The triple (2,2,n-4), allowed since n>=6, gives U_0-2U_2+U_4.

Let a linear functional annihilate all these vectors and write f_b for its value on U_b. Then f_0=0, f_(n-b)=-f_b, and f_(b+1)-f_b=f_1 for 2<=b<=n-3. Consequently f_b=(b-n/2)f_1 for 2<=b<=n-2. The remaining triple gives 2f_2-f_4=-(n/2)f_1=0. If p does not divide n, the functional is zero. If p divides n, the annihilator has dimension at most one; evaluation of the derivative at 1 is a nonzero such functional, since U_1'(1)=n-2=-2 and U_0'(1)=n=0, and every triple product has at least three zero factors at 1. Thus the span of the displayed one-part and three-part products is the whole anti-reciprocal space when p does not divide n, and exactly the derivative-zero hyperplane in it when p divides n.

Now for 2<=K<=n let
R=X^((n-K)/2)(X-1)^K if n-K is even, and
R=X^((n-K-1)/2)(X+1)(X-1)^K otherwise.
It satisfies rho(R)=(-1)^K R and has exact vanishing order K at X=1 with leading coefficient 1 or 2. When K is even it belongs to the displayed reciprocal span; when K is odd it belongs to the anti-reciprocal span, including the derivative-zero condition if p divides n (K>=3). Therefore the functional R -> [z^K](1+z)^(-n-a)R(1+z) is nonzero on the allowed products. This proves the claimed odd-prime sharpness of the divided factorial coefficient and hence the gcd assertion.

## 4. Sharpness of the minimal polynomial, n>p

Set L=d-1 and K=d-n+1, so L>=n and 2<=K<=p+1<=n. For any r in F_p choose an integer a congruent to r. Then F_(a,L) reduces to the full annihilator (x^p-x)^(d/p) with one factor x-r removed. Also L!/n! is a unit modulo p, since n<j<=L contains no multiple of p. For n>=6, Section 3 and the coefficient identity of Section 2 prove this reduced polynomial does not annihilate J_n. The only omitted n>p cases are p=3, n=4,5. For n=5 K=2 and the reciprocal basis argument applies verbatim (it requires only n>=2). For n=4 K=3 and the one-part partition (4) gives the coefficient, after dividing the unit factorial ratio,

sum_{j=0}^3 binomial(-4-a+j,2).

Modulo 3 a binomial(z,2) is 1 on residue 2 and zero otherwise. Among four consecutive integers the sum is 1 or 2, hence nonzero for every a. This proves the lower bound for all roots r. Since any proper monic divisor of the proposed annihilator divides one of the tested one-factor deletions, minimality follows.

## 5. The boundary n=p and the semisimple range

In characteristic zero the ordinary Young seminormal representations give exactly the possible contents of the last box as the roots. For n>=4 all integers 1-n,...,n-1 occur: positive contents from removable top-right hook boxes, negatives by transposition, and zero from (2,2) in shape (n-2,2). The small cases are immediate from the tableaux. The product of distinct integer roots annihilates integrally, since the free integer group algebra embeds in its rational scalar extension.

At n=p the reduction of that product gives the claimed upper bound (zero omitted when p=3). To prove every nonzero root has multiplicity two, use exterior powers of the permutation representation V=F_p^p. Write e_i for its basis, A_i=(e_n-e_i)(e_n^*-e_i^*) and L_*=sum_{i<n} A_i. The star transposition acts as I-A_i. Its action on the k-th exterior power is I-D_k(A_i), where D_k(A) is the derivation applying A in each one of the k slots: all terms with two or more A_i vanish because A_i has rank one. Thus J_n acts as (p-1)I-D_k(L_*).

Let W be the vectors supported on the first p-1 coordinates with sum zero, and let U=span(u,v) with u=e_n, v=sum_{i<n}e_i. These give V=W direct sum U, since p-1 is nonzero. On W, L_*=I; on U, L_*u=-u-v and L_*v=u+v, a nonzero square-zero map N. For 1<=k<=p-1 the summand (exterior^(k-1) W) tensor U is nonzero and there J_n acts as -k I - N, with nonzero square-zero nilpotent part. Every nonzero residue appears as -k, proving multiplicity at least two in the group algebra minimal polynomial. For p>=5, the integral matrix of J_n on the ordinary regular representation has zero determinant, because ordinary content zero occurs; modulo p the matrix still has zero determinant, so x occurs. These lower bounds match the upper bound.

For n<p, both group algebras of S_n and S_(n-1) are semisimple by Maschke. Over an algebraic closure, their central class sums of transpositions act diagonally on decompositions into simple modules. They commute; their difference J_n is therefore diagonalizable. Its eigenvalue set is the reduction of the ordinary content set, because the characteristic polynomial of left multiplication on the integral regular module specializes exactly. This proves the squarefree formula, including collisions between reduced contents. Field extension does not alter the polynomial relations on a given element (linear dependence of powers is unchanged by scalar extension).

## 6. Scope and reproducibility

This is an analytic proof, using the published transitive factorization theorem and standard ordinary seminormal theory. It is not a Lean formalization of those sources. The factorial-ratio divisibility also gives useful degree bounds for exact group-algebra rank computation. The odd-prime sharpness argument is new relative to the repository dossier; the star-factorization count itself is not new. Do not count this as another solution of MO 497831, whose broad negative answer is externally prior. A bounded literature search found the ordinary integral content annihilator and transitive star-factorization results; full priority review remains pending. In particular see D. Grinberg, *The minimal polynomial of a Jucys–Murphy element* (ordinary content roots), and Féray above. The exact source theorem was read in the indexed PDF text; the PDF screenshot could not be retrieved.
