# All two-clique join polynomials are irreducible over Q

Agent 6, 2026-12-01.

**Theorem.** For every pair of positive integers a,b, the polynomial
    B_(a,b)(u,v)=sum_(0<=i<=a,0<=j<=b) binom(a,i)binom(b,j) u^(i+j) v^(ij)
is irreducible over Q. Equivalently Samanta's join-irreducibility Conjecture 9.2 holds for every disconnected graph of independence number two, since such a graph is the disjoint union of exactly two nonempty cliques. Also B_(a,b)=P_(K_(a,b))=J_(K_a disjoint union K_b).

This completes the two-clique subclass treated only partially in Theorem 9.5 of Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, [source](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf), section 9.2, equations (42) and following. It is not a solution of all of Conjecture 9.2. The proof below is self-contained and does not rely on a finite computation.

## 1. Every factor survives the horizontal specialization

By symmetry assume a<=b. The Newton polygon is the triangle T with vertices (0,0),(b,0),(a+b,ab). Indeed for every support point (i+j,ij),
    ij>=0, ij<=ab(i+j)/(a+b), ij>=b(i+j-b).
The middle inequality is immediate for ij=0 and otherwise follows from 1/i+1/j>=1/a+1/b; the last is (b-i)(b-j)>=0. The vertices are attained by (i,j)=(0,0),(0,b),(a,b).

Newton polytopes add under products because the initial form of a product in any linear weight is the product of the initial forms in a domain. A triangle has only homothetic Minkowski summands up to translation: at its three vertices a Minkowski decomposition gives unique summand vertices, each edge of a summand is a nonnegative scalar multiple of the corresponding edge of T, and the sum of the three edge vectors is zero. Linear independence of two edges forces all three scalars equal. All summand vertices arise among these, by generic supporting functionals. This is also the argument of Samanta's Lemma 9.4.

Suppose B_(a,b)=G H over Q with nonconstant factors. By Gauss's lemma we may choose G,H in Z[u,v], with constant terms both 1, since B has integral coefficients and constant term 1. Their polygons contain the origin and lie in the nonnegative quadrant; the homothetic triangle translations are therefore zero. Both scales are positive (a point would force a monomial, hence constant). Thus both G(u,0) and H(u,0) are nonconstant, of degrees lambda b and (1-lambda)b, respectively.

Set x=1+u. Their product at v=0 is f(x)=x^a+x^b-1. For a=b, 2x^a-1 is irreducible by reversal and Eisenstein at 2; this proves the equal case. Assume a<b.

## 2. The trinomial's only possible splitting is cyclotomic

For completeness we prove the needed special case of the classical Selmer–Tverberg–Ljunggren trinomial theorem (Ljunggren, *On the Irreducibility of Certain Trinomials and Quadrinomials*, Math. Scand. 8 (1960), 65–70, [DOI](https://doi.org/10.7146/math.scand.a-10593)). A convenient modern exact statement is Lemma 4.1 in the paper [*Squarefree values of trinomial discriminants*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0C82118581459F6857846D6BA21018C1/S1461157014000436a.pdf/div-class-title-squarefree-values-of-trinomial-discriminants-div.pdf).

For a polynomial h of degree l with nonzero constant term let h*=x^l h(1/x). If f=AB in Z[x], define W=A*B (multiplying by -1 if necessary to make its leading coefficient positive). Then W W*=f f*. Comparing the coefficient of x^b shows that the sum of squares of coefficients of W is 3. Its leading and constant coefficients have absolute value 1 (the same holds for all factors of the monic f with constant -1), and the constant coefficient of W W* is -1. Thus W=x^b+epsilon x^k-1, epsilon=+/-1 and 0<k<b.

The terms of f f* below degree b are -1+x^a-x^(b-a); for W W* they are -1+epsilon x^k-epsilon x^(b-k). If a!=b-a, comparison implies either (k,epsilon)=(a,1) or (b-a,-1). If a=b-a, cancellation of both intermediate terms forces k=a and either sign. In all cases W=f or W=-f*. By cancellation of B or A*, respectively, one of A,B is reciprocal up to a sign. Every reciprocal factor of f divides f* too; any common root is a nonzero root of f+f*=x^a+x^(b-a), hence a root of unity (if a=b-a there are no common nonzero roots). Consequently the noncyclotomic part of f is irreducible, unless it is constant.

Write d=gcd(a,b), A=a/d, B=b/d (from now on A,B denote these positive integers, not polynomial factors). A complex root of unity x of f must have x^a,x^b equal to the two conjugate primitive sixth roots: two complex numbers of absolute value 1 summing to 1 have exactly those values. Since gcd(A,B)=1, y=x^d satisfies y^6=1, and is primitive of order 6. The residues A,B must be 1,5 modulo 6 in some order. Conversely those residues make every root of Phi_6(x^d)=x^(2d)-x^d+1 a root of f. They are simple, since a!=b makes a x^a+b x^b nonzero over C.

If these residues do not occur, f is irreducible and section 1 finishes the proof. In the remaining case let
    f_base(y)=y^A+y^B-1=Phi_6(y) h(y).
Then f(x)=Phi_6(x^d) h(x^d), with h(x^d) irreducible by the preceding argument and nonconstant because B>=5. In any hypothetical factorization of B_(a,b), the horizontal specializations in x=1+u are, up to signs, products of these factors, one containing h(x^d), the other a nonempty product of cyclotomic factors. Relabel G,H so G( x-1,0) contains a cyclotomic factor Phi_M(x) and no h(x^d), and H( x-1,0) contains h(x^d).

## 3. A cyclotomic collision prime

Put N=A^2-AB+B^2=(A+B)^2-3AB. Since A,B are coprime odd integers, A+B divisible by 6, and neither divisible by 3, N is odd and has 3-adic valuation exactly 1. Also N>3 because B>=5. Choose any prime p dividing N/3. Then p>3 and p does not divide AB(A-B).

In F_p, Y=-B/(A-B) satisfies Y^2-Y+1=0 (substitute and use N=0), so Y is a primitive sixth root. Choose zeta=Y if A=1 mod 6 and zeta=Y^(-1) otherwise. Then
    zeta^A+zeta^B=1, A zeta^A+B zeta^B=0.
In particular p=1 mod 6 and p>=7. The first equation makes f_base(zeta)=0, the second makes its derivative zero. Since Phi_6 is separable at zeta in characteristic p, h(zeta)=0.

Let r=v_p(d), q=p^r, d'=d/q, a'=d'A, b'=d'B. Thus p does not divide d'a'b'(a'-b'). We show that both reductions of G,H vanish at a common point (u0,0) over the algebraic closure of F_p, with u0=xi-1, xi^(d')=zeta.

Indeed any cyclotomic factor Phi_M of Phi_6(x^d) has M/gcd(M,d)=6. Write M=p^j M', p not dividing M'. Then j<=r and M'/gcd(M',d')=6. For j>=1 the reduction of Phi_(p^j M') is Phi_(M')^(p^(j-1)(p-1)), by the identity Phi_(p^j M')(x)=Phi_(M')(x^(p^j))/Phi_(M')(x^(p^(j-1))) and Frobenius. For j=0 the same root assertion is immediate. Roots of Phi_(M') modulo p are primitive M'-th roots because x^(M')-1 is separable. Raising such roots to d' gives a primitive sixth root, and inversion exchanges the two possible sixth roots. Thus choose one xi with xi^(d')=zeta; it is a root of G( x-1,0) modulo p. It is also a root of H( x-1,0), since h(xi^d)=h(zeta^q)=h(zeta)^q=0. Note xi!=1 and u0!=0.

Define
    F0(u,W)=B_(a',b')(u,W), f0(u)=F0(u,0).
In F_p at u=u0 (equivalently x=xi), f0=0 and f0'=0. The second derivative is nonzero:
    xi^2 f0''(u0)=a'(a'-b') xi^(a') !=0,
using a' xi^(a')+b' xi^(b')=0. Also the coefficient of W in F0 is a'b' u^2, which is nonzero at u0. Thus with t=u-u0 and weights t=1,W=2 the lowest-weight initial form of F0 is
    c t^2 + c' W, c,c' nonzero.
If r=0, F0=B_(a,b), so both G,H vanishing at the point contradict this nonzero first derivative in W (the derivative of their product would be zero there). It remains to handle r>=1, when the collision prime also divides d.

## 4. Reduction modulo p and the first-order correction

In this section all unbarred polynomials are over Z; a bar denotes reduction modulo p. Let
    F(u,v)=F0(u,v^q), R(u,v)=(B_(a,b)(u,v)-F(u,v)^q)/p.
The numerator is coefficientwise divisible by p: (1+x)^(q a')=(1+x^q)^a' modulo p, and similarly for b', so
    bar(B_(a,b))=bar(B_(a',b'))(u^q,v^(q^2))=bar(F)^q.
The weighted initial form of bar(F) at (u0,0) with weights t=q, v=2 is
    c t^2+c' v^q.
It is irreducible over the algebraic closure of F_p since gcd(2,q)=1. To see this, in the Laurent polynomial ring multiply by a monomial to obtain a two-term binomial with primitive exponent difference (2,-q), which an integral unimodular variable change makes linear; the original two terms have no common variable factor. Thus among the irreducible factors of bar(F) in F_p[u,v] exactly one factor L vanishes at (u0,0), with multiplicity 1. Otherwise the weighted lowest forms of two nonunits at this point would split the irreducible binomial. The lowest form of L is a scalar multiple of the same binomial.

We next show
    bar(R) is not divisible by L in F_p[u,v].
For this purpose start with the one-power correction
    R1(u,v)=(B_(p a',p b')(u,v)-B_(a',b')(u,v^p)^p)/p.
Its reduction modulo p involves only v-powers divisible by p: if ij is not divisible by p then neither i nor j is, and both binomial coefficients in the first summand are divisible by p, making their product divisible by p^2; the second summand uses only v^p. Write bar(R1)(u,v)=T(u,v^p) for T in F_p[u,W].

We calculate the first few local coefficients of T at (u0,0). At W=0, using x=1+u,
    R1(u,0)=[x^(p a')+x^(p b')-1-(x^(a')+x^(b')-1)^p]/p.
This integer polynomial is divisible by Phi_6(x^(d')): on every complex root of Phi_6(x^(d')), the two powers x^a',x^b' are conjugate sixth roots summing to 1, and raising them to p preserves that property (p coprime to 6). The numerator therefore vanishes, and division by the monic cyclotomic product in Z[x] proves the assertion. Consequently T(u0,0)=0.

The first derivative in x of this integer polynomial is
    a' x^(p a'-1)+b' x^(p b'-1)-f0^(p-1) f0'.
At xi modulo p the first two terms sum to xi^(-1)(a' xi^(a')+b' xi^(b'))^p=0, and the last vanishes. The second derivative of the first two terms at xi is minus xi^(-2) times the same p-th power (as p a'-1 and p b'-1 reduce to -1); the derivative of the last term also vanishes, since p>=7 and f0=0. Thus T(u0+t,0) has order at least 3 in t (2 is invertible modulo p).

The coefficient of v^p of B_(p a',p b') arises from just (i,j)=(1,p),(p,1), and is
    p [a' binom(p b',p)+b' binom(p a',p)] u^(p+1).
The corresponding coefficient in B_(a',b')(u,v^p)^p is p f0^(p-1) a'b' u^2. Divide by p and reduce mod p, using binom(p k,p)=k mod p (from (1+x)^(p k)=(1+x^p)^k mod p). At u0 the second contribution vanishes and the coefficient of W in T is
    2 a' b' u0^(p+1) !=0.
Hence for weights t=1,W=2 the lowest form of T(u0+t,W) is the single monomial C W, with C!=0.

For arbitrary r>=1, use the elementary polynomial congruence
    H(X)^(p^r) = H(X^(p^(r-1)))^p mod p^2
for an integer polynomial H in one or several variables (X^k means substitute the k-th power of each variable). Proof by induction: Frobenius modulo p gives H(X)^p=H(X^p) mod p, and raising congruent polynomials to a positive p-power gives congruence modulo p^2 by the binomial theorem; repeat. In particular (1+x)^(p^r a')=(1+x^(p^(r-1)))^(p a') mod p^2 by applying the congruence to 1+x and raising to a'. Thus with h0=p^(r-1),
    B_(p^r a',p^r b')(u,v)
       = B_(p a',p b')(u^h0,v^(h0^2)) mod p^2,
as each i,j not divisible by h0 has binomial coefficient zero modulo p^2, and the other coefficients match. The same polynomial congruence gives
    F(u,v)^(p^r)
       = B_(a',b')(u^h0,v^(p h0^2))^p mod p^2.
Subtract and divide by p. By Frobenius in F_p,
    bar(R)(u,v)=bar(R1)(u^h0,v^(h0^2))
       = T(u^h0,v^(p h0^2))
       = T(u,v^q)^h0.
Therefore the lowest form of bar(R) at (u0,0), with weights t=q,v=2, is the nonzero monomial C^h0 v^(q h0). The lowest form of L is a scalar multiple of c t^2+c'v^q and cannot divide a monomial. Multiplicativity of weighted lowest forms proves the desired nondivisibility of bar(R) by L.

## 5. The integral contradiction

Both bar(G) and bar(H) vanish at the point from section 3; their product is bar(F)^q. Both are nonzero reductions (their constant terms are 1). In the UFD F_p[u,v], each must contain the unique factor L of bar(F) that vanishes at that point. Choose any polynomial lift L0 in Z[u,v]. It follows that G,H,F all belong to the ideal (p,L0). Since q>=p>=7, both G H and F^q belong to (p,L0)^2. Thus p R belongs to (p,L0)^2.

Write p R=L0^2 D + p L0 E + p^2 Z with integer polynomials D,E,Z. Reducing modulo p gives L^2 bar(D)=0; the polynomial ring is a domain and L!=0, so D=p D1. Divide the identity by p, then reduce modulo p to conclude
    bar(R)=L^2 bar(D1)+L bar(E),
which is divisible by L. This contradicts section 4. Therefore no hypothetical factorization exists, for every possible valuation r of the collision prime in d.

This completes the proof for all a,b.

## 6. Scope and reproducibility

The entire previously untreated cyclotomic-horizontal-face case is covered, including d divisible by every prime factor of (A^2-AB+B^2)/3. The latter is why an obstruction merely using the first derivative at v=0 modulo p is insufficient; the p^2 correction handles it. The proof provides a reusable way to prevent rational factorization when distinct characteristic-zero edge factors merge on a single characteristic-p branch and its first-order lifting defect is transverse.

[Exact local regression](../sims/check-two-clique-obstruction-agent6.py): 93 normalized pairs A<B<=60, 59 collision primes, 884 local jets (including exact lifts modulo p^2 for roots in F_p), 64 exact modular evaluations of the higher-p-power congruences, all pass. This is a regression only, no finite premise of the theorem.

Scoped literature search on 2026-12-01 for irreducibility of the induced-edge polynomial of complete bipartite graphs located Samanta's partial Theorem 9.5 and standard Ising polynomial references, not the all-parameter theorem. The classical trinomial ingredient is credited and proved here. Independent proof review and broader priority assessment are pending. No new distinct-original verified solution is counted: Conjecture 9.2 for general disconnected cographs remains open.
