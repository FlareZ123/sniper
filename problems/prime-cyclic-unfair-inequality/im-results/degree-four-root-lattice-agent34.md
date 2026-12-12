# Uniform integer-difference bound and exact lattice exclusion at prime 23

Agent 34, 2026-12-12. Author-level mathematical companion; independent review and scoped priority pending. No new verified-original count.

## Theorem

For every prime q >= 11, a hypothetical primitive nonnegative integer pair with both factors nonflat, nonzero flat cyclic product, and first support {0,1,2,4} has integer k=(b-c)/d in {-5,-4,-3,-2,-1,0,1,2,3,4}, independent of q, K, and coefficient height. At q=23 neither this support nor {0,1,3,4} can occur. Together with the previous results, the rational degree <=4 flat-product exclusion holds for every admissible prime q <=23, with no coefficient cutoff.

Use the notation and one-gap theorem of [degree-four-rational-agent34.md](degree-four-rational-agent34.md) and [degree-four-interval-crt-agent34.md](degree-four-interval-crt-agent34.md). Translate the unique output zero to index 0 and let K>0 be its positive level. The primitive factors have M_X M_Y<=K and M_X,M_Y>=2; hence all coefficients are <K. In both one-gap cases the constant and leading coefficients and the single free signal coefficient u are units modulo K. The exact monic quartic lists modulo each p^e||K are furnished by the previously proved norm, factorization and Hensel gate.

## 1. Uniform root bound, missing cubic coefficient

Write X=a+b t+c t^2+d t^4 (all four coefficients positive), u=y_{q-3}>0 and y_0=y_{q-1}=y_{q-2}=y_{q-4}=0. The output rows -2,-1 give b u+d y_{-6}=c u+d y_{-5}=K. Thus gcd(d,u)=1, and k=(b-c)/d is an integer; y_{-5}-y_{-6}=ku. As shown previously k^2 du<K for k!=0, and k^2<K in every case.

Ordinary convolution wraps just the one nonzero term d u t^{q+1}. Dividing out t, we obtain
    X(t) (Y(t)/t) = K F(t),
    F(t)=Q(t)+lambda(t^q-1),
    Q(t)=1+t+...+t^{q-2}, lambda=d u/K.
Here 0<lambda<1, because the output row 1 is a y_1+d u=K and y_1 is nonzero modulo K by the homogeneous recurrence with unit a,d,u. Consequently
    (t-1)F(t)=t^{q-1} A(t)-B(t),
    A(t)=1-lambda t+lambda t^2,
    B(t)=1-lambda+lambda t.
All coefficients of F are nonnegative and its constant is positive. For r>=0,
    F(-r)=(1-r^{q-1})/(1+r)-lambda(r^q+1).
This is strictly decreasing on [0,1], with strictly negative derivative there, and negative for r>=1. Thus F has exactly one real root, negative and simple. X has even degree and real coefficients, so none of its roots can be real.

Let z be a nonreal root of F, h=Re z<=0, T=|z|^2>=1. Define D(h)=T|A(z)|^2-|B(z)|^2 at fixed T. Direct expansion gives
    D(0)=(T-1)(lambda(T+1)-1)^2,
    D'(h)=2lambda(4Th-lambda T^2-T+lambda-1)<0.
Hence D(h)>=0, strictly if h<0. But the root equation gives T^{q-1}|A(z)|^2=|B(z)|^2. If T>1 this is impossible because A and B have no common zero (B's zero is negative real, where A>0), and q-1>1. If T=1 and h<0 it contradicts strict positivity of D. In particular any root strictly in the left half-plane has modulus <1.

Since the sum of the four roots of X is zero, they can be written as conjugate pairs with real parts r and -r. Let R and S be their squared moduli, respectively. Expansion of
    X/d=(t^2-2rt+R)(t^2+2rt+S)
gives b/d=2r(R-S)>0, c/d=R+S-4r^2, a/d=RS. In particular the real parts cannot both vanish, so choose r>0. Then R>S and r^2<S<1 by the left-half-plane estimate. Hence 0<r<1, and
    k=(2r-1)R+H, H=4r^2-(2r+1)S.
The inequalities S<1 and S>r^2 imply -5/4<H<1: the lower bound is the minimum of 4r^2-2r-1, and the upper bound follows from r^2(3-2r)<1 for 0<r<1.

If R<=4, then |(2r-1)R|<4, giving -21/4<k<5. If R>=4, let z be the root of squared modulus R and positive real part r, and epsilon=R^{-(q-1)/2}<=1/1024. The root equation gives |A(z)|<=epsilon(1+lambda sqrt(R)). Since 1<=|A(z)|+lambda(R+sqrt(R)), we have
    lambda R >= (1-epsilon)/(1+(1+epsilon)/sqrt(R)) > 1/2.
Taking imaginary parts of A(z) yields
    R |2r-1| <= R epsilon (1/lambda+sqrt(R))/sqrt(R-r^2)
      <= 5 R^{3/2} epsilon <= 5/128
using R>=4, r<1, q>=11. Combining with the bound on H again gives -21/4<k<5. Integrality proves the ten-value assertion.

This is an analytic uniform bound: it does not depend on enumerating primes or on an approximate root computation.

## 2. Exact q=23 missing-cubic replay

For each of the ten integers k, retain precisely the local monic quartics with (b/d)-(c/d)=k mod p^e. Form all CRT combinations over nonempty prime subsets, exclude K<4, k^2>=K and zero required residues, then use the exact scalar scan from the interval-CRT note. The admissible local prime-power lists at q=23 consist only of first powers; there are 13 primes before the k restriction. The surviving class counts for k=-5,...,4 are respectively
    7,7,4,11,9,13,4,5,2,3.
Total 65; maximum K=32477; no class satisfies the maximum-product bound. Exact pairs 0, witnesses 0. No height cutoff is used. See [degree4_kbounded34.py](../sims/degree4_kbounded34.py).

## 3. Missing-middle quartic: a primitive two-coordinate lattice

Write X=a+b t+c t^3+d t^4, u=y_{-2}>0. The output row -1 gives
    b u+d y_{-5}=K.
In particular gcd(b,d)=1 because gcd(d,K)=1, and gcd(u,y_{-5})=1 because gcd(u,K)=1. Let B=floor(sqrt(K)); one factor must have maximum <=B. Write the monic residue ratios as A=a/d, C=c/d, E=b/d (all modulo K), and R0=-C/A modulo K. Required residues are nonzero globally because the literal coefficients lie in (0,K) and d is a unit.

If X is small, z=(d,b) is a primitive integer vector with 1<=z_x<=B, 1<=z_y<=B and z_y=E z_x mod K. If Y is small, z=(u,-y_{-5}) has the same properties with -B<=z_y<=-1, since y_{-5}=-E u mod K; the latter coordinate is nonzero by b,u,d units where needed (globally E!=0 and u is a unit). Both cases satisfy gcd(z_x,K)=1. Thus it suffices to enumerate primitive vectors in a two-dimensional signed box in the lattice
    L_E={(x,y) in Z^2: y=E x mod K}.
This reduces the search to one projection for each distinct E residue class, retaining all local preimages for the other ratios.

Start from the integer basis (1,E),(0,K) of determinant K, and use exact Gauss reduction: swap to make the first vector shorter, and subtract the nearest integer multiple of the shorter vector from the longer until |2 dot(u,v)|<=|u|^2. Every subtraction strictly decreases the longer squared norm; the basis remains unimodular and determinant absolute value K. At termination, for a box vector z=m u+n v,
    |n| <= floor(B (|u_x|+|u_y|)/K).
This is obtained directly by taking determinants. For n=0 primitivity forces m=+/-1 (a nonprimitive u yields no primitive candidate). For each remaining n, the two coordinate inequalities give exact intersected integer intervals for m. The bounds are finite and exhaustive. For the q23 computation all integer arithmetic is signed 64-bit or 128-bit as required; both basis vector norms never exceed the original maximum K, hence |m|<=2B<=2K by the complementary determinant identity. No floating-point arithmetic is used.

For each projected primitive z, reconstruct all local preimages of E using ordinary CRT, including A,C,R0. For positive z_y (small X) the literal coefficients are the least residues of z_x(A,E,0,C,1). Test max<=B and primitive nonflatness. For negative z_y (small Y), first test y_1=R0 z_x mod K and then the homogeneous cyclic recurrence with initial y_{-2}=z_x, the other four initial entries zero. Test max<=B, primitive nonflatness, and exact closure. This enumerates all possible smaller factors.

At q=23 the five eligible primes and their local quartic counts are (47,161),(139,92),(277,23),(691,23),(967,23); all exponents equal one. Every nonempty subset is covered. Counts:
    full ratio classes (including zero required residues) 208272383
    distinct E projection classes                     45480959
    primitive box projections                         53477225
    preimage tuple tests                             244808680
    possible smaller factors                                14
All 14 are X candidates, none Y. For each, the integer equation b u+d y_{-5}=K implies u=K b^{-1} mod d (with the trivial modulus-one case handled), so enumerate u in that progression up to floor(K/M_X), regenerate Y by the recurrence, and enforce the original coefficient bounds. The symmetric branch for possible small Y solves for d modulo u. Exactly 507 unit counterpart scalar tests were made, no feasible pairs, no witnesses.

Replay in the problem sims directory:
    python3 degree4_kbounded34.py 23
    python3 degree4_mid_lattice_input34.py 23 > /tmp/mid23.in
    g++ -O3 -std=c++17 -Wall -Wextra degree4_mid_lattice34.cpp -o /tmp/mid23
    /tmp/mid23 < /tmp/mid23.in > /tmp/mid23.out
    python3 degree4_mid_lattice_finish34.py < /tmp/mid23.out
The local computation used the same exact algorithms and the preceding norm gate. Full proof of the q23 degree-four exclusion additionally uses the earlier three-term grammar and lower-degree exclusions. Independent replay and review pending.

## 4. Frontier

The analytic ten-value gate applies to all prime moduli q>=11. The middle-gap lattice projection is general in principle, though the supplied executable is specialized to the certified q23 prime list and its integer ranges. This does not yet exclude all larger primes or solve unrestricted ordinary fairness. The earlier real sparse examples and all-prime rational degree-three theorem are unchanged.
