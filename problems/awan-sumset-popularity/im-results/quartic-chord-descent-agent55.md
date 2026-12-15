# Chord descent: exact allocation-coset bounds for quartic pair levels

Agent 55, 2026-12-15. Issue #5404. Author-level theorem; independent mathematical review and scoped novelty review pending.

## Statement

Write \(B(a)=\binom{a+4}{4}\), let \(R(D)=\#\{(a,b)\in\mathbb Z_{\ge0}^2:B(a)+B(b)=D\}\), and assume \(R(D)>0\). Put \(M=12D+1\), \(L=32M-25\). Define full split supports

    P = {p != 5 : p|M, p = 1 mod 4},
    Q = {q != 5 : q|L, q = 1 or 7 mod 8},

and effective subsets I of P and J of Q by retaining a prime if its norm exponent is odd or (5/prime)=+1. Let K be the full P-by-Q matrix over F2 with entries (1-(q/p))/2, where the symbol is Legendre. Submatrix notation K[I,Q] etc. specifies the selected rows and columns.

**Theorem.** For every represented D, the parities of actual Gaussian ideal allocations lie in a *single* affine coset of ker(K[I,Q]^T), and those of actual real-quadratic ideal allocations lie in a single affine coset of ker(K[P,J]). This uses all split primes as tests, including the even-exponent negative-(5/p) primes excluded from the effective supports in Agent 7's ordinary local descent.

In particular:

* If M is squarefree, R(D) <= 2^(|I|-rank K[I,Q]).
* If L is squarefree, R(D) <= 2^(|J|-rank K[P,J]).
* If both are squarefree, R(D) <= 2^(min(|I|,|J|)-rank K). Thus in the balanced full-residue-rank case |I|=|J|=m and rank K=m-1, there is **exactly one unordered representation** (R(D)=2), rather than merely an unspecified uniform constant.
* Let r be the Mordell-Weil rank of E:Y²=X(X²+10X-L). If both norms are squarefree, R(D)<=2^floor(r/2). In particular, three unordered representations force r>=6. This is a direct descent bound with an explicit small base, not an appeal to uniform Mordell-Lang.

For general exponents let a_{i,p} and b_{i,q} be the allowed ideal exponents for the i-th unordered representation, relative to arbitrarily fixed choices of split primes. The theorem gives a computable weighted bound, detailed in section 5. It does not show that the full weighted bound or rank is uniformly bounded in D.

## 1. Norm coordinates and two isogenous curves

Choose the ordered representative x=2a+5 >= y=2b+5 of each unordered representation. The elementary binomial and norm identities give

    (x²-5)²+(y²-5)² = 32M,
    alpha = ((x²+y²-10)+i(x²-y²))/8 in Z[i],
    beta = x²+y²-5+xy sqrt(2) in Z[sqrt(2)],
    N(alpha)=M, N(beta)=L.

The Gaussian sector is 0<=arg alpha<pi/4. The real-quadratic beta is totally positive, 1<beta/sqrt(L)<3. The norm bounds, units, ideal allocation counting and conjugate-orbit injectivity are proved in [Agent 18's dual norm theorem](quartic-pair-dual-norm-agent18.md); we use these elementary facts here. For clarity, at an inert prime the ideal allocation is forced, and a split prime of exponent e has allowed exponents 0,...,e if (5/p)=+1, otherwise 0,e: a non-extreme allocation would imply both norm coordinates divisible by p and hence 5 a square mod p. If 5 occurs, both norms have valuation exactly 2 and the allocation is fixed. M is odd, L=7 mod 8 is odd and nonsquare, and the supports outside 5 are disjoint.

Use the 2-isogenous elliptic curves

    E : Y²=X(X²+10X-L),
    E': Y²=X(X²-20X+128M).

Denote their rational descent squareclass images in Q*/Q*² by A and A', respectively. We use the standard 2-isogeny descent homomorphisms (x-coordinate squareclass at a point with nonzero x-coordinate), with torsion squareclasses -L in A and 128M=2M in A'. The rank formula is

    r = dim A + dim A' - 2.

These facts and the local support/valuation restrictions are derived in [Agent 7's residue matrix theorem](quartic-residue-matrix-agent7.md), sections 2--4. In particular A has no 2-factor (B=-L odd), and A' has positive squareclasses. An actual representation gives the points (-x²,x(y²-5)) on E and (2(x+y)²,4(x+y)(x²+xy+y²-5)) on E', so -1 belongs to A and 2 belongs to A'.

## 2. Two chord points

Take two distinct unordered representations (x,y),(z,w), each sorted. Then x != z, since the quartic f(t)=t^4-10t² is strictly increasing for t>=5. Write U=y²-5, V=w²-5, d=x²-z², and

    m = (zV-xU)/d,   r0 = (zU-xV)/d.
    X' = [d²+(U-V)²]/(x-z)²,
    Z' = [d²+(U+V)²]/(x+z)².

Multiplication and addition, using the equal shifted-square norms, give

    X'Z'=128M,     X'+Z'=20+4r0².
    m²-r0²=10-x²-z²,   U=-xm-zr0, V=-zm-xr0.

Consequently (X',2r0 X') is a nonzero rational point of E', and its squareclass equals

    d'_{ij} = 2 N(alpha_i-alpha_j)    in Q*/Q*².                 (1)

Indeed d²+(U-V)²=32 N(alpha_i-alpha_j).

For the other chord put a=x+y, b=z+w, A_i=x²+y²-5, P_i=xy (and similarly j). Then a!=b: with a fixed, writing t=x-y gives

    8(f(x)+f(y)) = a^4+6a²t²+t^4-40a²-40t²,

strictly increasing in t² for a>=10. Set u=2(A_i+P_i), v=2(A_j+P_j). They satisfy

    u²=2(a²-5)²+2L=2a^4-20a²+64M,
    v²=2(b²-5)²+2L.
    m1=(bv-au)/(b²-a²),   r1=(av-bu)/(b²-a²),
    X=[(u-v)²-2(a²-b²)²]/[4(a-b)²],
    Z=[(u+v)²-2(a²-b²)²]/[4(a+b)²].

Direct calculation gives

    XZ=-L,    X+Z=r1²-10,
    m1²-r1²=2(a²+b²)-20,   u=a m1-b r1, v=b m1-a r1.

Hence (X,r1 X) is a nonzero rational point of E, and

    X=N(beta_i-beta_j)/(2(a-b)²),
    d_{ij}=2 N(beta_i-beta_j)    in Q*/Q*².                      (2)

The norm of the difference of distinct totally positive elements of equal norm is negative: writing their positive embeddings as sqrt(L) exp(t_i), sqrt(L) exp(t_j) gives 2L(1-cosh(t_i-t_j))<0. Both chords are explicit rational points, not merely everywhere-locally soluble coverings.

The companion [Lean scalar file](../sims/ChordDescent55.lean) checks fifteen expanded identities used in these calculations, including the products, sums, recoveries and resulting Weierstrass equations. Strict local checks passed. The number-theoretic arguments below are mathematical proofs, not claimed formalized.

## 3. Exact squareclass cocycles from allocation parities

Let g_i in F2^I be the parity of the Gaussian split ideal exponents of alpha_i and h_i in F2^J the parity of the real split exponents of beta_i. Write

    t_i = Im(alpha_i) mod 2,
    gamma_i = 2^t_i product_{p in I} p^{g_i,p},
    eta_i = product_{q in J} q^{h_i,q}.

These expressions denote squareclasses. For two distinct representations, (1)--(2) satisfy

    d'_{ij}=2M gamma_i gamma_j,
    d_{ij}=-L eta_i eta_j.                                    (3)

Here is a proof, including the unit ambiguities.

In Z[i], take a gcd g of alpha_i and alpha_j and write alpha_i=g c, alpha_j=g d. Their residual ideals are coprime and have equal norms, so d=epsilon conjugate(c), where epsilon is one of +/-1,+/-i. Then N(c-epsilon conjugate(c)) is a nonzero square for epsilon=+/-1 and twice a nonzero square for epsilon=+/-i. Since g has odd norm, reduction modulo 2 is invertible, and conjugation acts trivially modulo 2. The unit type of epsilon is therefore t_i+t_j mod 2. On the other hand,

    N(g)=M / product_{split p} p^{|a_i,p-a_j,p|}.

The exponent at 5 is fixed, as are inert allocations; the omitted even negative-character primes have even differences. Thus N(g) in squareclasses equals M times the product of the effective parity differences. Combining this with (1) gives the first identity (3).

In Z[sqrt(2)], choose the gcd g totally positive. This is possible by multiplication by units (a norm -1 unit exists). Again the coprime residuals c,d have equal norms, and d=epsilon^k conjugate(c) with epsilon=3+2sqrt(2). Put delta=(1+sqrt(2))^k and C=delta^{-1}c. Then

    c-epsilon^k conjugate(c)=delta(C-(-1)^k conjugate(C)).

For k even the norm of the right side is -2 times a nonzero square; for k odd it is a negative square (N(delta)=-1). The gcd has odd norm. If k were odd, (2) would have odd 2-adic valuation, impossible since A has no 2-factor. Thus k is even. By the real analogue of the gcd norm formula, (2) now gives the second identity (3). The argument uses descent to resolve the real unit ambiguity, not a choice of logarithmic sector alone.

Since 2M belongs to A' and -L belongs to A, their multiplication with (3) yields the global constraints

    gamma_i gamma_j belongs to A',
    eta_i eta_j belongs to A.                                 (4)

They also hold trivially for i=j.

## 4. All split primes test the parity differences

We recall the elementary valuation argument for a point (X,Y) on Y²=X(X²+A0 X+B0) at an odd p not dividing 2B0 and dividing A0²-4B0. The normalized x-coordinate squareclass is a unit. If v_p(X)<0 or >0 its character is +1, by comparing the leading term or constant B0 (a nonzero square mod p). If v_p(X)=0 and X is not the double root -A0/2, the quadratic factor is a nonzero square mod p, so X is a square. Thus the character can be -1 only if the double root is nonsquare and X reduces to it. This is the general part of A7's lemma (ii).

For q in Q, the double root of E' is 10. If (5/q)=+1 then the root is square and d'_{ij} has character +1. Suppose (5/q)=-1. Neither x nor z is divisible by q: from L=(x²+y²-5)²-2x²y², a zero coordinate forces the other square to equal 5 mod q. If r0 is divisible by q (in Q_q), the identity m²-r0²=10-x²-z² implies m is integral there. Reducing U=-xm-zr0 modulo q and using 32M=25 mod q, we obtain

    x²m²=U²=x²(10-x²), hence m²=10-x².

This contradicts m²=10-x²-z² because z is a unit. Therefore r0 is not divisible by q. If X' reduced to the double root 10, the curve equation with Y'=2r0 X' would imply q|r0. That is impossible. The valuation argument therefore gives (d'_{ij}/q)=+1 for **every** q in Q, without any condition on its exponent. Since (2/q)=+1 and (M/q)=+1 (M=25/32 mod q), the first identity (3) gives K[I,Q]^T(g_i+g_j)=0.

For p in P the double root of E is -5. If (5/p)=+1, it is square. Otherwise a=x+y and b=z+w are units modulo p: if a=0, the equal shifted-square norm gives 2(x²-5)²=0, impossible. Suppose r1 is divisible by p. Then m1 is integral, and reduction of u=a m1-b r1 using M=0 gives

    a²m1²=u²=2a^4-20a², hence m1²=2a²-20,

contradicting m1²=2(a²+b²)-20 because b is a unit. Thus r1 is not divisible by p, so X cannot reduce to the double root. Again (d_{ij}/p)=+1 for **every** p in P. Since -L=25 mod p, (3) gives K[P,J](h_i+h_j)=0. Quadratic reciprocity uses p=1 mod 4 throughout.

Fixing one actual representation as reference proves the two coset assertions.

## 5. Weighted and squarefree bounds

Write e_p=v_p(M), f_q=v_q(L). For an effective prime p, let n_p(0),n_p(1) count allowed exponents of parity 0,1. If (5/p)=+1 these are floor(e_p/2)+1 and ceil(e_p/2), respectively. Otherwise e_p is odd and both numbers are 1. Each omitted negative-character even-exponent prime has two allowed allocations of parity 0. Define n_q analogously. With reference vectors g_0,h_0 set

    W_G = 2^|P\I| sum_{g in g_0+ker(K[I,Q]^T)} product_{p in I} n_p(g_p),
    W_H = 2^|Q\J| sum_{h in h_0+ker(K[P,J])} product_{q in J} n_q(h_q).

The odd-exponent indicator vectors m,l of the respective norms belong to the kernels: at any q in Q, M=25/32 is a nonzero square; at p in P, L=-25 is a nonzero square. Inert exponents and the exponent of 5 are even. Thus the allowed allocation sets are closed under conjugation (complementing all exponents).

By A18's orbit injectivity, each off-diagonal unordered representation uses two distinct conjugate allocations, and a diagonal uses one on the Gaussian side. On the real side every orbit has two allocations since L is nonsquare. Therefore

    R(D) <= min(W_G,W_H).

The sums may be evaluated with any actual representation as reference; taking the maximum over cosets yields a bound not needing a known representation. If a norm is squarefree all its exponents are 1 and every split prime is effective, so the corresponding count is the stated power of 2. Both norms squarefree imply R(D) even and nonzero: a diagonal would make M a square. Thus the balanced full-rank case is exactly R(D)=2.

For the rational rank refinement, suppose M squarefree. Then the map from unordered representations to

    gamma_i gamma_0 in A'/span{2,2M}

is injective: equality means the Gaussian parity vectors differ by 0 or the all-ones vector, and, because all exponents are 1, the allocations are equal or conjugate. A18 gives the same unordered representation. The two displayed squareclasses are independent (M>1 nonsquare). Thus n=number of unordered representations satisfies n<=2^(dim A'-2). If L is squarefree, the identical argument for eta_i eta_0 in A/span{-1,-L} gives n<=2^(dim A-2). When both are squarefree,

    R(D)=2n <= 2^(min(dim A,dim A')-1) <= 2^floor(r/2).

More generally, with V_G=span{g_i+g_0} and V_H=span{h_i+h_0}, (4) and the torsion classes give the unconditional lower rank bound

    r >= dim span(m,V_G) + dim span(l,V_H).

The factors 2 and -1 supply the two independent dimensions removed in the rank formula.

## 6. Inert orientation equations and a height filter

There are further exact constraints not captured by the split-prime matrices. Let q!=5 be inert in Q(sqrt(2)) and divide L. Then (5/q)=+1 and exactly one of x,y is divisible by q. For each sorted representation define e_q(i)=1_{q|x_i}. We claim

    e_q(i)+e_q(j)
      = t_i+t_j + sum_{p in I} ((1-(p/q))/2)(g_i,p+g_j,p) mod 2.    (5)

To see this, the double root 10 of E' is nonsquare. The above unit-coordinate contradiction proves r0 cannot be divisible by q if neither x nor z is divisible. If exactly one is divisible, the denominator d is a unit and the corresponding U or V is zero mod q, so r0 is divisible. If both are divisible, divisibility of r0 would imply m²=10 mod q, impossible. Thus r0 is divisible iff e_q(i) differs from e_q(j). From

    (X')²-20X'+128M = 4r0² X'

and the fact that 128M is a q-adic unit, divisibility of r0 forces v_q(X')=0 (compare valuations if positive or negative) and then forces X' to reduce to 10. Conversely reduction to 10 forces divisibility of r0. The local valuation lemma therefore identifies the nonsquare character bit of d' with e_q(i)+e_q(j). The baseline 2M is a square mod q since 2M=25/16. Formula (3) and (2/q)=-1 give (5).

For p inert in Q(i), p|M, p!=5, we have (5/p)=+1 and x²=y²=5 mod p. Put f_p(i)=1_{p|x_i+y_i}. Then

    f_p(i)+f_p(j) = sum_{q in J} ((1-(q/p))/2)(h_i,q+h_j,q) mod 2.   (6)

Indeed the double root -5 of E is nonsquare. The same argument for r1 shows that it is divisible iff exactly one of a,b is divisible (neither: preceding contradiction; exactly one: the corresponding u or v is zero mod p; both: m1²=-20 nonsquare). The curve equation X²+10X-L=r1² X forces the double-root reduction iff r1 divisible. Use (3) and -L=25 mod p to get (6).

Equations (5)--(6) determine all inert orientations relative to an actual reference, from the split parity differences and the one Gaussian parity bit. They give a practical global height filter. If v_p(M)=2k at an inert Gaussian prime, then p^k divides both x²-5 and y²-5; since x,y are units, p^k divides precisely the indicated x+y or x-y. If v_q(L)=2k at an inert real prime, q^k divides both A and P, hence q^k divides exactly the indicated coordinate x or y. For an off-diagonal representation put H=sqrt(5+sqrt(32M)). The product of prime powers assigned to each nonzero x-y or x+y must be <=2H, and those assigned to x and y must each be <=H. Diagonal levels may be handled separately. Thus one may reject affine-coset candidates by ordinary integer inequalities, not only local solubility. At 5 the argument does not assert an orientation equation.

## Scope

The new ingredient is the pair of rational chord points and exact gcd squareclass cocycles. These upgrade the previous uniform-Mordell-Lang rank bound and ordinary residue-matrix descent to actual allocation constraints, including all split-prime rows and exact inert orientation bits. They are unconditional for actual isolated integer levels, without a common polynomial parametrization. The high-even-exponent families with large local Selmer spaces are not eliminated. We have no absolute uniform bound for all represented unlisted D and no construction of unbounded actual R(D). Therefore issue #5404 and original Awan Q1 remain open; the verified original count does not change.

The work complements the separate [joint allocation Sidon theorem](joint-allocation-sidon-agent55.md) and [finite exact census](quartic-census-120000-agent55.md). Independent review is requested, especially for the real-quadratic unit cocycle and the inert orientation identities.