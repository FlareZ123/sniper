# Rank two: arbitrary odd cyclic order and a normalized Runge quadratic

Agent 26, issue #5097. Author-level companion theorem; independent review and external priority pending. No new original-problem count.

## Results

For the centered elementary singleton scalar on C_D x F_p^2, D>=3 odd coprime to p, the following are necessary for a counterexample:
* D>35000, with no restriction on the prime p in the exclusion.
* p is neither 1 nor -1 modulo D, for arbitrary odd D, not just prime D.
* p<80000 D^8.

The first result is a finite deletion-order certificate with an exact reduction of the entire unbounded prime range. The second extends the analytic boundary arguments of [A11](centered-rank-two-agent11.md) and [A5](rank-two-runge-agent5.md) to composites. The third improves the degree-ten Runge coefficient bound and likewise does not require prime D.

## 1. Centered orientation and the Runge identities

Write d=D, m=dp, and let (u0,l0) be the D-divisible digit and quotient of [A102](centered-composite-direction-agent102.md). Use its exact equation and [A42 valuation](centered-all-rank-quartic-agent42.md):
    orig=u(u-1)(m-1)(m-2)-(p-1)l((p+2u)m-4u-2pl)=0,
    d^2 * (d-supported part of p-1) | u0,
    p-1 | u0(u0-1)(d-1)(d-2).
Here 2<=u0<=p-2, 1<=l0<=m-2 and d|l0. Reducing the scalar mod p gives 2l0=u0-1 mod p, since its two sides reduce respectively to 2u0(u0-1) and 4u0 l0. Set 2l0=u0-1+j0 p, so 0<=j0<=2d-1 and j0 p=1 mod d. The involution (u,l,j) -> (p-u,m-l-1,2d-j-1) preserves the equation. Excluding the two -1 boundary digits (section 4), choose j between 1 and d-2 by flipping if needed. The oriented u remains in [2,p-2].

The polynomial identity p F=2 orig under this digit relation, the following quotient identities and their bounds are from A5, and are identities or real inequalities for all integer d>=5, not dependent on d prime:
    A=2d^2-2d+1, L=4d-3, T=A-L,
    B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4d-4j-2,
    C3=-j(d-j), C2=dj+d-j^2-2j, C1=-d+2j+1,
    F=(Ap-L)u^2+B u+C,
    B=B2 p^2+B1 p+B0, C=C3 p^3+C2 p^2+C1 p-1,
    R0=(3d-1)(2d-2j-1), X=A-jL, Y=A+(d-j)L,
    W=T R0, t=T X Y, base=j(d-j)L^2.
From polynomial division by Ap-L and F=0,
    (Ap-L) k=A W u-t, A v=t-L k, W u=kp+v
for integers k,v. Since t-L base is divisible by A, k=base mod A/g, g=gcd(A,L) in {1,5}, using 8A=L^2+2L+5 and odd L. Define
    q2=C3 R0,
    q1=(B2 X Y+C2 A R0+L q2)/A,
    q0=(B1 X Y+C1 A R0+L q1)/A.
These are integer polynomials and B0 X Y-A R0=-L q0. A5's exact quadratic has coefficients
    P2=A k^2+W(B2 k+T q2),
    P1=2A k v+W(B1 k+T q1),
    P0=A v^2+W(B0 k+T q0),
and (Ap-L)P=A W^2 F for the line Wu=kp+v.

## 2. New coefficient normalization

Modulo A, X Y=-base. The definitions and the last identity give L q_i=B_i base mod A for i=0,1,2. Thus each B_i k+T q_i is a multiple of A/g, since T=A-L and k=base mod A/g. Divide each coefficient P_i by A/g to obtain an integer quadratic with coefficients
    g k^2+W*(B2 k+T q2)/(A/g),
    2g k v+W*(B1 k+T q1)/(A/g),
    g v^2+W*(B0 k+T q0)/(A/g).
The common factor division is not just a numerical simplification: it improves the uniform prime bound by two degrees.

For d>=5 and p>=d^2+2, A5's elementary bounds give A>d^2, W<12d^4, |t|<48d^6, |XY|<24d^4, |k|<30d^4, |v|<72d^4, |q1|<77d^4, |q0|<184d^4 and |P_i|<16000d^10. For reference these follow by Ap-L>(A-1)p>d^2p, u<p, the preceding quotient equations, and direct triangle bounds on the displayed polynomials (A5 gives constants 2664,12288,15072 for the respective coefficients). The normalized coefficients are <80000d^8 in absolute value.

The normalized quadratic cannot be identically zero for a survivor: that would give F=0 identically on the rational line Wu=kp+v. At p=1 the identity F=T u(u-1) forces u(1)=0 or1; its value at a root with 2<=u<=p-2 implies slope strictly between 0 and1. Flip if u(1)=0. Now the line is u=(ap+b)/(a+b) for coprime positive a,b. The exact [cofactor quadratic identity of A5](rank-two-cofactor-agent5.md) gives, with J=(a+b)j-a(d-1), constant K0=a^2+4bJ and linear coefficient K1=2(a-bd)J+a(b-a)d. If both vanish, b=1, a even>=2 and 2K1=-a[a^2+d(a-2)]<0. Contradiction. These polynomial identities also hold over Q and for composite d. Hence p, a positive integer root of a nonzero integer polynomial, divides its lowest nonzero coefficient (after removing a power of p as the polynomial variable). This proves p<80000d^8.

## 3. Composite quotient lattice and exact finite search

The direct branch requires gcd(j,d)=1, jp=1 mod d, u=0 mod d. Mod d the quotient relation gives
    (1+3j)(k+4j(1+3j))=0 mod d.
The flipped branch requires gcd(j+1,d)=1, (j+1)p=-1 mod d and u=p mod d. It gives
    (3j+2)(k+4(3j^2+3j+1))=0 mod d.
Indeed A=1,L=-3,T=4,R0=2j+1,XY=(1+3j)^2 mod d; multiply the relation for k by j or j+1 and expand. The displayed factorizations are also checked in Lean. In particular no nonunit is inverted. For the direct branch take M=d/gcd(d,3j+1), diff=-3j^2-4j. For the flipped branch take M=d/gcd(d,3j+2), diff=-3j^2-12j-4. Since base=-9j^2 mod d and A/g has inverse g mod M, the exact necessary lattice is
    k = base+(A/g)*(g*diff mod M) mod (A/g)*M.
This is valid even when M=1. In addition set pmin=d^2 gcd(d,j-1)+2 direct and pmin=d^2 gcd(d,j+2)+2 flipped. The respective gcd divides p-1 by the branch congruence, so the strong valuation gives this lower bound on p.

Let x=u/p, f(x)=A x^2+B2 x+C3, lambda its positive root and -mu its negative root. Since f(0)<0 and f(1)=(d-j-1)(2d-j-1)>0, 0<lambda<1. Divide the scalar polynomial by p^3 and factor f(x)=A(x-lambda)(x+mu). With x/(x+mu)<=1 and A mu=-C3/lambda>=-C3,
    |x-lambda|
    <=[(L+|B1|)/A+|C2|/(-C3)]/p
      +[|B0|/A+|C1|/(-C3)]/p^2+1/[(-C3)p^3]
    <5/p.
For the strict bound use L<4d, |B1|<2d^2, |C2|<=j(d-j)+d, |B0|<=4d, |C1|<=d, j(d-j)>=d-1, A=2d^2-2d+1 and p>=d^2+2. The quotient identity k=W x+(W L x-t)/(Ap-L) then gives the complete integer interval enclosed by
    [W lambda-5W/pmin+min(0,-t/(A pmin-L)),
     W lambda+5W/pmin+max(0,(WL-t)/(A pmin-L))].
To compute its endpoints exactly, let rad=8dj-4j^2-4j+1, choose positive scale=d for d<=100000 and scale=1 otherwise, Q=d*scale, S=floor(sqrt(rad Q^2)). Then the bounds
    W(-B2*scale+S)/(2A*scale) <= W lambda
    < W(-B2*scale+S+1)/(2A*scale)
are rational and exact, by B2^2-4AC3=d^2 rad. The implementation uses a floating-point seed only to initialize an integer square root corrected in both directions and asserted exact. Round the interval outward, enumerate the complete lattice, and solve the normalized integer quadratic. A leading-term dominance test and modular square tests are exact necessary filters. Otherwise use multiprecision integer square roots and divisibility. A zero polynomial aborts rather than being silently dropped; no zero polynomial occurred. Every surviving integer root would be checked against the exact scalar and digit constraints, without assuming p prime.

The only 128-bit coefficient path has d<=14000, where the normalized coefficient bounds <80000 d^8<2^127 apply. The quotient window gives |k|<30d^4, |v|<72d^4 by the same triangle estimates; the terms before division in B_i k+Tq_i have degree at most six. For larger orders the normalized coefficient products and discriminants use arbitrary precision. The remaining shape products and integer interval bounds fit signed 128-bit under the code caps.

Reproduce:
    gzip -dc sims/rank_two_all_d26.cpp.gz > /tmp/ranktwo26.cpp
    g++ -O3 -std=c++17 -fopenmp /tmp/ranktwo26.cpp -o /tmp/ranktwo26
    OMP_NUM_THREADS=4 /tmp/ranktwo26 full 5 10000
    OMP_NUM_THREADS=4 /tmp/ranktwo26 full 10001 25000
    OMP_NUM_THREADS=4 /tmp/ranktwo26 full 25001 35000
    OMP_NUM_THREADS=4 /tmp/ranktwo26 plus 5 250000

Exact output:
    full LO=5 HI=10000 extra_pmin=0 orders=4998 shapes=24387402 orientations=40516664 windows=40516664 quotients=1421066 dominant=1314392 modular=106457 linear=0 discriminants=217 squares=0 integer_roots=0 admissible=0 scalars=0
    full LO=10001 HI=25000 extra_pmin=0 orders=7500 shapes=128068418 orientations=212753464 windows=212753464 quotients=2403076 dominant=2220294 modular=182448 linear=0 discriminants=334 squares=0 integer_roots=0 admissible=0 scalars=0
    full LO=25001 HI=35000 extra_pmin=0 orders=5000 shapes=146369372 orientations=243176604 windows=243176604 quotients=1668577 dominant=1541252 modular=127053 linear=0 discriminants=272 squares=0 integer_roots=0 admissible=0 scalars=0
    plus LO=5 HI=250000 extra_pmin=0 orders=124998 shapes=249996 orientations=249996 windows=249996 quotients=12 dominant=12 modular=0 linear=0 discriminants=0 squares=0 integer_roots=0 admissible=0 scalars=0

The complete range includes composite orders, and is not a prime cutoff.

## 4. All odd orders on the plus/minus-one boundary

The remaining analytic boundary arguments already have hypotheses sufficient for arbitrary odd d. Here are the details of the extension, so the finite certificate does not depend on accidentally importing a prime-d inference.

For p=-1 mod d, A11's two boundary digits j0=d-1,2d-1 are the only possibilities. For j0=d-1 its F is a convex quadratic strictly negative at u=0 and u=p. For j0=2d-1 it factors as (p-u-1)(C1 p^2-D1 p+1-(A1 p-B1)u), A1=2d^2-2d+1, B1=4d-3, C1=2d^2-3d+1, D1=3d-2. The first factor is positive. The resulting linear equation implies A1 p-B1 divides 2(d-2)(d-1)(2d-1)(3d-1) by polynomial division after multiplying by A1^2. The latter is positive and less than A1(8d^2)-B1 for every integer d>=3, so p<8d^2. Now d^2|u, the digit parity and j0 odd imply u=A' d^2 with A' in {2,4,6}. Also p-u-1=B'd-2, 1<=B'<=6 by A11's rational-root bound p-u-1<4d+6. Substitute into the linear equation: the cubic in d is
    A'(A'-2B')d^3+(4A'B'+2A'-2B'^2)d^2
    +(-A'B'-5A'+3B'^2+4B')d+2A'-(B'+1)(B'+2)=0.
The constant is nonzero except (A',B')=(6,2), in which case the cubic is strictly positive. Otherwise d divides the nonzero constant of absolute value <=52. A11's exact finite polynomial check is for all integers 3<=d<=52, not only primes, and excludes all these pairs. This whole argument uses oddness and integer divisibility, never primality of d. For d=3 the remaining +1 residues are covered by A11's discriminant p(153p^3-186p^2+33p+16), with p>=11 and v_p=1.

For p=1 mod d, the strong valuation gives d^3|u0, hence p>=d^3+2. The normalized branches are j=1 direct and j=d-2 flipped. A5's sections 5-6 use only this inequality, odd d, the Runge identities, and g in {1,5}; in particular the mod-d equations there divide 4, a unit for every odd d. Explicitly direct k=base-7A+(Ad/g)h, flipped k=base+8A+(Ad/g)h. Let z=h/g and respectively zinf=(W lambda-base+7A)/(Ad) or (W lambda-base-8A)/(Ad). A5's exact expansions and real estimates (valid for all integer d in the displayed ranges) give
    |(2z+7)^2-(72d-471)| < 126/sqrt(d)+5200/d+49/d^2+40000/d^3
direct for d>=100, and -7<z<-7+1/5 flipped for d>=100. In the first branch, for d>=250000 multiplication by g^2 makes the right side <8; the two integers (2h+7g)^2 and g^2(72d-471) are congruent to 1 mod8, hence equal. But the latter is 6 mod9, impossible. The flipped branch contradicts z in (1/g)Z. Thus the analytic estimates cover all odd d beyond 250000; the new plus-mode exact finite check above covers every odd order up to that threshold, including all composites (d=3 handled separately). This completes both residues for arbitrary odd d.

## Status

The [new Lean checks](../sims/CenteredProfile26.lean) include the coefficient common-factor identity and the two composite quotient factorizations; twelve named declarations in that file passed Lean 4.36.0-rc2 with standard axioms only. A5's polynomial identities are separately kernel checked in its pinned Lean files. The full rank-two theorem combines analytic proofs and an exact executable finite certificate, not a fully formalized theorem. For high rank see the [new reduced-numerator profile theorem](centered-profile-bound-agent26.md). The general unrestricted growing deletion order and rank remains open.
