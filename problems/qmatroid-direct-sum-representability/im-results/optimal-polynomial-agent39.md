# Optimal polynomial degree, a smaller Frobenius threshold, and the binary height-four frontier

Agent 39, 2026-12-06. Author-level partial theorem for Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026), #4, DOI 10.5070/C66165691, §5 first bullet. Independent review and priority pending. No new original count.

## Statements

Let F=F_q, n>=s>=2, and let N_q(d) be the sum of degrees of all monic irreducible polynomials in F[X] of degree at most d. A ratio-injective pair means polynomial F-subspaces A,B such that equality of nonzero products ab'=a'b forces a'/a=b'/b in F*. The earlier lower bound is maxdeg A+maxdeg B>=2n+s-3.

**Theorem 1 (smaller optimal-degree threshold).** Put d=s-1. For q>=3 suppose n-1>=N_q(d) and n-1>(q-1)d. For q=2 suppose n-1>=N_2(2d) and n-1>3d. Then there is a ratio-injective pair of dimensions (n,s) and maximum degrees (n-1,n+s-2), attaining the polynomial lower bound. Consequently U_{1,n}(q)+U_{1,s}(q) is representable over every F_{q^m} with m>=2n+s-2. This substantially reduces the large-n threshold in Agent20's earlier CRT construction (which used irreducibles through degree (q^2+1)(s-2)-1 for s>=4). It does not claim the same numerical degree bound for all smaller n.

**Theorem 2 (binary height four).** For every n>=5 there is a ratio-injective binary polynomial pair of dimensions (n,4) attaining maximum total degree 2n+1. For n=4 the minimum possible total degree is instead 10, one greater than the general bound 9. Hence U_{1,n}(2)+U_{1,4}(2), for every n>=4, is representable at every m>=2n except for the single unresolved possibility m=2n+1. Every m<2n is impossible. The polynomial obstruction at n=4 is not an obstruction to degree-nine field representability.

## Ratio criterion and polynomial evaluation

For rank-one uniform summands, a block representation is equivalent to F-subspaces A,B of the extension field of dimensions n,s with dim_F(A intersect lambda B)<=1 for all nonzero lambda. Equivalently, equality of nonzero products ab'=a'b has only proportional pairs. This is the mixed-line criterion in the source; see [height-three-agent39.md](height-three-agent39.md) for the rank-function argument. The dimension inequality applied to A and (b'/b)A for independent b,b' proves m>=2n. Even m>=2n are representable by taking the larger subspace inside F_{q^{m/2}} and a Frobenius graph in the quadratic extension (same reference).

If A=F[X]_{<n}, the polynomial ratio property is equivalent to the following condition for every independent b,b' in B:

    max(deg b,deg b') - deg gcd(b,b') >= n.       (1)

Indeed cancel the monic gcd and use Euclid's lemma: the two coprime reduced factors must divide the corresponding a,a'. Conversely, if both reduced factors have degree <n, use those factors as a,a' to produce a collision. If total maximum product degree is D, evaluation at an element of degree m>D preserves nonzero factors, dimensions and the property.

## Proof of Theorem 1

Use A=F[X]_{<n}, and P ranging over F[X]_{<=d}. Define L(P)=P^q for q>=3 and L(P)=P^4+P^2 for q=2. Choose a monic polynomial f of degree n-1 as follows.

For q>=3 and each monic irreducible h of degree <=d, choose gamma_h nonzero in F[X]/h so that T_h:x -> gamma_h x+x^q is injective. The forbidden values are -x^{q-1} for x nonzero; their number is (q^deg(h)-1)/(q-1), strictly smaller than the number of nonzero choices. For q=2 use instead all h of degree <=2d, and T_h:x -> gamma_h x+x^4+x^2. The forbidden nonzero gamma_h are among -L(x)/x for x nonzero; x=1 contributes zero, so at most Q-2 of the Q-1 nonzero values are forbidden. In either case choose by CRT a common f with these residues. A monic polynomial of degree n-1 exists: add X^(n-1-N) times the monic product of the selected h to the residue representative of degree <N.

Set T(P)=fP+L(P), and B=T(F[X]_{<=d}). The stated strict degree inequalities give deg T(P)=n-1+deg P for every nonzero P. Therefore T is injective, B has dimension s, and maxdeg B=n+s-2.

For independent P,Q, W=P T(Q)-Q T(P)=P L(Q)-Q L(P) is nonzero. When q>=3,

    W=P Q (Q^(q-1)-P^(q-1))
      =P Q product_{lambda in F*}(Q-lambda P).

Every irreducible factor has degree <=d; nonzero follows from independence. For q=2,

    W=P Q (P+Q)(P^2+PQ+Q^2+1).

The last factor has degree <=2d; nonzero follows by changing the basis of span(P,Q) to distinct degrees, since the leading term of the squared polynomial of larger degree then cannot cancel. The determinant W changes by a nonzero scalar under a basis change.

For every irreducible h dividing W, T_h is injective. If h does not divide a nonzero P, T(P) is nonzero modulo h. If the h-adic valuation of P is v>=1, the term fP has valuation exactly v (f is a unit) and each term of L(P) has valuation at least 2v. Thus v_h(T(P))=v_h(P) in all cases. Every common irreducible factor of T(P),T(Q) divides W; every common factor of P,Q divides W too. Consequently

    gcd(T(P),T(Q)) = gcd(P,Q)   (monic normalization).

Choose a basis P,Q of the two-plane with deg P>deg Q. The maximum degree and monic gcd of the span of their images are invariant under basis change. The left side of (1) is at least (n-1+deg P)-deg Q>=n. This proves ratio-injectivity and, by evaluation, Theorem 1. The factorization and exact preservation of gcd, with no added constant dimension, are the improvements over the earlier CRT argument.

## An optimal-degree split constraint

Write maxdeg A=n-1+a and maxdeg B=s-1+b for nonnegative integers a,b. At equality in the earlier bound, a+b=n-1. A space of dimension k and codimension c in the polynomials of degree <=D contains every rational ratio u/v of nonproportional polynomials with max degree <=D-2c: the conditions pu,pv in that space impose at most 2c linear equations on a multiplier p of degree <=D-max(deg u,deg v), a space of dimension >=2c+1. In particular if b<=s-2, the B-ratios include those of the full space C=F[X]_{<s-b}, which has dimension >=2. A and C must be ratio-injective. Applying the earlier lower bound to their dimensions n and s-b gives

    (n-1+a)+(s-b-1) >= 2n+(s-b)-3.

Since a+b=n-1 this implies b=0. Thus any optimal pair has either b=0 or b>=s-1 (equivalently a<=n-s in the latter case). For n=s, one of the spaces must be the full polynomial space of degree <n. This reduces the exact binary (4,4) obstruction to one degree split, rather than a census of arbitrary pairs. For completeness, the earlier lower bound follows by taking two independent B-polynomials of max degree <=D_B-s+2 and imposing the two codimension-a conditions on a common multiplier: if D_A+D_B<2n+s-3 the multiplier space has dimension >2a.

## Proof of Theorem 2

We use binary polynomials encoded by nonnegative integers with bit i the coefficient of X^i. For n=5 use basis [1,32,86,146]. For n=6,7,8 use B=span(1,f,Xf+X^2,X^2 f+h) with (f,h) respectively (98,20),(158,26),(418,20). For n=9,...,21 use the same formula with h=6 and the respective f values

    706,1546,2618,4698,8482,16842,33138,65538,
    131122,262458,524794,1048698,2097578.

The finite checks of (1) on the 15 nonzero elements, and the degrees 0,n,n+1,n+2 of the four basis elements, are in [Lean](../sims/OptimalPolynomial39.lean) (base_cases, kernel decide, propext only) and [independent Python](../sims/optimal_polynomial_agent39.py). The latter also tests direct product collisions for the small bases.

For all n>=22 let M be the binary polynomial encoded by 7017352 (monic degree 22), and put f=706+X^(n-22) M (polynomial addition). Define B as above with h=6. Write a general element as c+fP+L(P), where c in F_2, P has degree <=2, and L(P)=p_1 X^2+p_2(X^2+X). Every nonzero P gives degree n+deg P. P=0 gives a constant.

For distinct nonzero P,Q (automatically independent in F_2), and c,d in F_2, define

    W=P(L(Q)+d)+Q(L(P)+c).

The 84 cases are exactly all unordered distinct nonzero binary P,Q (7 choose 2), and four choices of c,d. They produce 14 distinct nonzero W, all dividing M. At f=706 the common gcd of c+fP+L(P), d+fQ+L(Q) has degree <=max(deg P,deg Q). These three finite conditions and deg M=22 are kernel-checked by crt_conditions. For any f congruent to 706 modulo M, the common gcd divides W and equals the gcd of the two values together with W; thus it is unchanged. For our f of degree n, condition (1) follows. If the high parts P,Q are dependent, their span contains a nonzero constant and the gcd is 1, so (1) also holds. This proves the infinite family.

For n=4, the general lower bound is 9. If an optimal pair existed, the split constraint shows that one space is A=F_2[X]_{<=3}; the other is a 4-space of maximum degree 6. Condition (1) forbids two independent elements of degree <=3. Its intersection with degree <=3 has dimension at least 4+4-7=1, hence exactly 1. Reduced echelon basis with pivot at each leading degree therefore has pivots low,4,5,6, where low is one of 0,1,2,3. The first row is X^low plus any lower terms; each of the other three rows has its leading coefficient 1 and arbitrary coefficients in the three low positions other than low (all other pivot coefficients zero). This is an exhaustive, duplicate-free list of 512,1024,2048,4096 cases respectively. All 7680 fail (1) in Lean (native_decide, explicit additional native-reflection trust) and fail an independent direct-product test in Python, which simply checks for repeated products among the 15*15 ordered pairs. Finally B with basis [1,16,42,132] has max degree 7 and satisfies (1) for n=4 (kernel decide and Python); the total degree 10 is attained. This completes the exact polynomial statement. It gives all m>=11 when n=4; the earlier quadratic-extension construction supplies m=8 and 10. For n>=5 evaluation gives m>=2n+2 and the quadratic extension gives m=2n. The sole unclassified m=2n+1 is the genuine field-level problem; the product-degree argument cannot settle it.

## Evidence and priority

Local Lean 4.36.0-rc2: base_cases, crt_conditions, degree11_witness pass kernel decide, with only propext in printed axioms. obstruction0 through obstruction3 pass native_decide, whose generated native-decision axiom is explicitly present. The finite checker uses ordinary binary carry-free polynomial multiplication, XOR long division, and Euclid. Its obstruction is also checked with independent direct products rather than gcd. Python PASS 17 bases, 84 determinant cases (14 distinct), 7680 complete echelon cases. The finite enumeration and analytic completeness argument are distinct; no theorem about the full q-matroid structure has been formalized in Lean. The local ZIP contained a tar.zst and required a second extraction step.

The source's necessary bound and even degrees, the ratio criterion, and Agent20's earlier CRT model are credited. Prior Sidon-space literature (Roth–Raviv–Tamo, arXiv:1705.04560; Castello et al., arXiv:2303.17306) supplies related product uniqueness constructions in field extensions; bounded searches did not locate the present gcd-preserving polynomial threshold or binary all-n height-four degree result. This is not exhaustive novelty evidence, and no new original is counted. Request independent review of the factorization, exact degree split, finite enumeration and residue lift. The remaining first odd degree is assigned separately in Issue #4126.
