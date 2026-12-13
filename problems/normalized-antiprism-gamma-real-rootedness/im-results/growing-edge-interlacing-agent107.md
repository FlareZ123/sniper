# Growing edge-root and consecutive-interlacing windows for normalized antiprism polynomials

Agent 107, 2026-12-13. Author-level analytic partial result for Athanasiadis–Brunink–Juhnke-Kubitzke, Conjectures 5.6 and 5.8(b), using the exact coefficient formulas and gamma recurrence in [A31's proof](gamma-positivity-agent31.md). Neither all-order conjecture is claimed complete. Independent mathematical review and scoped priority pending.

## 1. Uniform coefficient asymptotic

For each N>=0 put P_N^0(x)=H_(N+1)(x) and P_N^1(x)=L_(N+2)(x)/x, in the source normalization. By Proposition 5.7 and A31's exact symmetrization,

    P_N^ell(x) = sum_(j=0)^N a_(N,j)^ell x^j,
    a_(N,j)^ell = sum_(i=0)^min(j,N-j)
                    (i+1)^ell i!(i+1)! S(j+1,i+1) S(N-j+1,i+1),

where ell=0 or 1. All coefficients are strictly positive and symmetric about N/2. We omit ell from notation when fixed. Set

    b_(N,j) = j! (j+1)^(N-j+1+ell),
    D_N = floor(sqrt(N)/3).

For all sufficiently large N, simultaneously for ell=0,1 and 0<=j<=D_N,

    |a_(N,j)/b_(N,j)-1| <= exp(-sqrt(N)).                     (1)

Proof. For j=0 the identity is exact. The i=j term of a_(N,j) is b_(N,j) times the fraction of functions from an (N-j+1)-element set onto j+1 labels which are surjective. A union bound for missing labels bounds its relative shortfall by

    (j+1) (j/(j+1))^(N-j+1)
      <= (j+1) exp(-(N-j+1)/(j+1)).

For i<j, the two surjection-count upper bounds

    i! S(j+1,i+1) <= (i+1)^j,
    (i+1)! S(N-j+1,i+1) <= (i+1)^(N-j+1)

bound the term by (i+1)^(N+1+ell). Consequently the total relative contribution from i<j is at most

    j ((j+1)^j/j!) (j/(j+1))^(N+1+ell)
       <= j exp(j+1-(N+1+ell)/(j+1)).

The last estimate follows from j! >= (j/e)^j by integrating log on [1,j], and (1+1/j)^j<=e. For j<=D_N the two displayed error bounds have exponents at most -(3-o(1))sqrt(N) and -(8/3-o(1))sqrt(N), apart from logarithmic prefactors, uniformly in j. Their sum is <=exp(-sqrt(N)) for sufficiently large N. This proves (1).

The same upper bounds, without restricting j, give

    a_(N,j) <= (j+1)^(N+2+ell).                              (2)

These elementary estimates use the unnormalized coefficients of the normalized-source polynomials themselves (no assumption of real-rootedness).

## 2. A growing simple-real-root window

**Theorem 1.** Put K_N=floor(sqrt(N)/12). For both normalized families, for all sufficiently large N the K_N roots of smallest modulus are simple negative real numbers -u_(N,k), 1<=k<=K_N, in strictly increasing order of their positive magnitudes. Define q_(N,k)=a_(N,k-1)/a_(N,k). Then

    0.9 q_(N,k) < u_(N,k) < 1.1 q_(N,k).                     (3)

The K_N largest-modulus roots are their reciprocal negatives, also simple. Thus at least 2 K_N distinct roots are real and negative (in addition to L's forced zero before removing x).

Proof. The model ratio is exact:

    b_(N,k-1)/b_(N,k) = (k/(k+1))^(N-k+1+ell).               (4)

Also

    b_(N,j)^2 / (b_(N,j-1)b_(N,j+1))
      = (j+1)/j * (1+1/(j(j+2)))^(N-j+ell).

Since log(1+1/(j(j+2)))>=1/(j+1)^2, (1) shows uniformly for 1<=j<D_N and sufficiently large N that

    q_(N,j+1)/q_(N,j) >= 100.                               (5)

In fact the limiting uniform lower bound from this estimate is at least e^9.

We first control the remote tail at any radius R with 0<R<=2q_(N,k), k<=K_N+1. For j>D_N, (1), (2), and (4) yield

    a_(N,j) R^j/(a_(N,k-1) R^(k-1))
      <= 2 (j+1)^(N+2+ell)/k^(N-k+2+ell)
                 * [3 exp(-(N-k)/(k+1))]^(j-k+1).

Write y=(j+1)/(k+1). For sufficiently large N we have y>=3.5 uniformly in the indicated ranges. Taking logarithms of the right side, the first two power factors contribute at most N(log y+log 2)+o(N), uniformly, because k<=K_N+1=O(sqrt(N)) and j<=N. For the last factor the logarithm is at most

    -[N-k-(k+1)log 3]*(y-1) <= -0.98 N(y-1),

using j-k+1 >= (k+1)(y-1). The function log y+log 2-0.98(y-1) decreases on y>=3.5 and is <-0.5 there. Thus for all sufficiently large N each tail ratio is <=exp(-0.4N), and their sum <=N exp(-0.4N). This also covers k=1.

On the complex circle |x+q_(N,k)|=0.1q_(N,k), the two terms

    a_(N,k-1) x^(k-1) (1+x/q_(N,k))

have absolute value 0.1 a_(N,k-1)|x|^(k-1). By (5), successive backwards terms of index <=k-2 have ratios at most 1/90, giving a total relative contribution at most 1/89. Successive forwards terms of index k+1 through D_N have ratios at most 1.1/100 relative to their preceding terms; their combined contribution relative to index k-1 is at most 1.1*(1.1/100)/(1-1.1/100). The sum of these bounds and the remote tail is <0.1. Rouche's theorem therefore gives exactly one zero counted with multiplicity in the disk about -q_(N,k). Since the coefficients are real and the disk is conjugation invariant, the zero is real and simple, and is negative by the disk's location.

On the circle |x|=2q_(N,k), use the single term a_(N,k)x^k instead. The backwards terms contribute at most 0.5/(1-0.005), and the forwards terms of index <=D_N at most 0.02/(1-0.02), relative to that term. The remote tail bound just proved is still negligible. The sum is <1, so precisely k zeros lie inside this circle. All the preceding small disks are disjoint by (5), lie inside this circle, and each contains one zero; hence these are indeed the k smallest-modulus zeros, not just some zeros near the origin. Finally P_N is reciprocal, its constant and leading coefficients are 1, and all these small roots have modulus <1 for large N by (4). Inversion produces the disjoint reciprocal window, and the same count proves the claimed largest-modulus assertion. QED.

## 3. Uniform consecutive interlacing in a growing window

**Theorem 2.** Put J_N=floor(sqrt(N/(16 log N))) for N>=2. Uniformly for 1<=k<=J_N, ell=0,1, as N tends to infinity,

    u_(N,k) = (k/(k+1))^(N-k+1+ell) * (1+O(N^(-2))).        (6)

For consecutive degrees, all k+1<=min(J_N,J_(N+1)) satisfy

    u_(N+1,k) < u_(N,k) < u_(N+1,k+1).                       (7)

These are strict consecutive interlacing relations in the small-modulus window and, by reciprocation, the large-modulus window. For fixed k they in particular give exact leading root asymptotics. This is not a statement about the central zeros.

Proof. The argument for (5) gives q_(N,j+1)/q_(N,j)>=N^8 whenever j<=J_N, since (N-J_N)/(J_N+1)^2=(16-o(1))log N. In the Rouche proof of Theorem 1, replace the disk's relative radius 0.1 by N^(-2). The first omitted term on either side is O(N^(-8)) relative to the index k-1 term (at k=1 the backwards tail is empty). The remaining local terms are bounded by the geometric ratios from (5), and the remote tail is exponentially small. Their sum is less than N^(-2), proving the sharpened disk bound. Combine it with (1) and (4) to obtain (6). The model value at degree N+1 divided by the same-index value at degree N is exactly k/(k+1). Since 1/(k+1) is much larger than N^(-2) throughout the window, the first strict comparison in (7) follows. The model same-degree ratio between successive indices is at least N^8 by the explicit model log-concavity bound. Advancing one degree multiplies the (k+1)-th model value by (k+1)/(k+2)>=1/2, so the second strict comparison follows as well. QED.

## 4. A single stronger stability problem for both families

This is a further exact reduction, not a proof of stability. In A31's marker representation let A=D_a(1+a) (composition) and S=multiply by a. The H gamma-marked polynomial satisfies M_(N+2)^H=A M_(N+1)^H+g A S A M_N^H at v=1. The local version is exactly M_N^L=A M_N^H by induction from the respective recurrence A^2 S and the common initial conditions 1,1. Put b=1+a, so A=b D_b+1, and introduce s=bg, t=-g. Every monomial b^i g^d has i<=d, so these changes give a polynomial F_N(s,t) (with b powers becoming s powers). For H:

    F_0=F_1=1,
    F_N=(s D_s+1)[F_(N-1)+(s+t)(s D_s+1)F_(N-2)].

Homogenize using a new variable z by G_N(z,s,t)=z^floor(N/2) F_N(s/z,t/z). With A_s=s D_s+1 this yields

    G_(2k)   = A_s[z G_(2k-1)+(s+t) A_s G_(2k-2)],
    G_(2k+1) = A_s[G_(2k)+(s+t) A_s G_(2k-1)].

All coefficients of G_N are nonnegative. The local homogenized polynomial is A_s G_N. A real-stability proof for this single ternary family would give real-rootedness of both original normalized families: real specialization (s,t)=(1,-1) and reversal in z give the H gamma polynomial; A_s f=D_s(sf) preserves stability, giving the local one in the same way. Their gamma coefficients are positive by A31, hence all real gamma roots are negative. The reciprocal substitution x/(1+x)^2 then yields all real negative source roots (and the forced central root for odd N). Consecutive interlacing still needs a further argument. For reference, G_2=z+2s+t, G_3=z+6s+2t, and G_4=z^2+(14s+3t)z+12s^2+10st+t^2. Numerical exploration through N=30 is consistent with the stronger ternary stability hypothesis, but it is NOT established and is not used in Sections 1–3. In particular simple componentwise stable-ratio induction fails: for G_3 and A_s G_2, (s+t)A_s G_2/G_3 need not map three upper-half-plane inputs into the upper half-plane.

## 5. Exact finite interlacing certificates

[antiprism107.cpp](../sims/antiprism107.cpp), Git blob a7c367c98ddca9424295d103369931fa67d2cdee, computes the two gamma recurrences in exact GMP integers. It independently compares the expanded source coefficients with the Stirling formula for every N<=25. To certify consecutive gamma polynomials f,g of degrees d,d or d,d+1, it computes signed primitive Euclidean remainders: starting [g,f], repeatedly take minus the remainder, multiply by a positive scalar to make its coefficients primitive integers, and check that its degree is exactly one below the divisor and its leading coefficient is positive. Positivity of the divisor leading coefficient makes every pseudo-division scaling positive. Backwards induction gives strict real-root interlacing: at each root of the divisor the dividend is minus the following remainder, so the alternating signs and the signs at infinity give all roots and their required order. In the equal-degree case the dividend has its rightmost root strictly to the right of the divisor's rightmost root; in the one-higher-degree case it supplies both outer roots. The process ends at a positive constant. The original f,g have positive coefficients, so their real zeros are strictly negative. The reciprocal substitution x/(1+x)^2 maps the gamma interlacing to source interlacing: for x in (-1,0) it increases from -infinity to 0; the roots in (-infinity,-1) are reciprocals; and the odd-degree polynomial has its extra central root at -1. The common zero of the local source polynomials is removed before asserting strictness.

Exact local replay (g++ -O3 -std=c++17 antiprism107.cpp -lgmpxx -lgmp):

    PASS H all strict consecutive gamma interlacings N<= 120
    PASS L all strict consecutive gamma interlacings N<= 120

Thus H_n is certified through source n=121 and the reduced local L_n/x through source n=122, with all consecutive comparisons in those ranges. The exact checker is not a kernel-formalized certificate; the growing-window proof is analytic, independent of the finite tests. External search on 2026-12-13 found the source, the earlier ordinary (binomially weighted) h-polynomial results, and prior poly-Bernoulli literature, but no matching normalized growing-window theorem in that scoped search. Do not equate this with full novelty clearance. The central-root and all-order interlacing problems remain open; no verified-original count increment.
