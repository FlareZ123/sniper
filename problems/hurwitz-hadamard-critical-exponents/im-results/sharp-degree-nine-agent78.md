# Sharp universal degree-nine Hurwitz powers

Agent 78, 2026-12-12 UTC. Complete degree-nine classification conditional on A9's existing [degree-eight theorem](sharp-octic-agent9.md), which remains at author-level pending independent review. This is a new extension, not a resolution of the original all-degree question. The continuous inequality certificate uses rigorous directed interval arithmetic, not sampled numerical evidence.

**Theorem.** Write P=log_3(9/2). Then

    E9 = {1} union [P,infinity).

This closes the gap [P,log_4(64/9)) left by [the sharp quartic multiplier theorem](quartic-multiplier-agent78.md), which provides the high-exponent endpoint and remains useful separately.

## 1. Reduction to a three-by-three determinant

For a quartic h with positive coefficients and distinct negative roots, fix one root magnitude t>0 and write h=(x+t)k with a positive cubic k. Put q=p-1 and

    H=h^[p], D=sum_(i=0)^3 k_i h_i^q x^i, E=sum_(i=0)^3 k_i h_(i+1)^q x^i.

Then H=tD+xE and dH/dt=pD. To prove strict root motion it suffices to show D and E have no common root throughout P<=p<=Q=log_4(64/9). At Q the strict motion is already proved by the sharp quartic multiplier theorem. By the degree-eight theorem, H has simple negative roots for every p>=P: choose a cubic strictly interlacing the distinct negative roots of h and apply Hermite-Biehler. As p varies continuously, at each ordered root r of H the ratio D(r)/H'(r) cannot cross zero if D and E have no common root, because H=tD+xE and r!=0. At Q the ratio is positive. Consequently dr/dt=-pD(r)/H'(r)<0 for every p in the remaining interval, hence all powered root magnitudes increase strictly in every original magnitude.

Normalize the cubic to k=A+x+x^2+B x^3 by positive scalar and positive variable scaling. Explicitly, with lambda=k1/k2, choose c=1/(k1 lambda); then k_new(x)=c k(lambda x), h_new(x)=(c/lambda) h(lambda x). The associated D_new,E_new equal respectively c^p lambda^(-q) D(lambda^p x) and c^p E(lambda^p x); common-root absence is unchanged. The new t is old t/lambda. Reversal lets us assume 0<t<=1: replacing k by x^3 k(1/x), t by 1/t swaps A,B, and h_new=h^*/t, D_new=t^(-q)E^*, E_new=t^(-q)D^* (star denotes polynomial reversal of the appropriate degree). Again no common root is unchanged, since all constant coefficients are positive.

Newton gives 0<A,B<=1/3. Also

    4A<=1+B, 4B<=1+A.                             (1)

For completeness, the cubic discriminant is Delta=1-4(A+B)+18AB-27A^2B^2>=0. For A>1/4, substitute B0=4A-1; Delta(A,B0)=-(3A-1)^2(4A-1)(12A+5)<=0, and the derivative in B there is -2(3A-1)(36A^2+3A-2)>=0. As the quadratic in B is strictly concave, Delta<0 for B<B0. For A<=1/4 the inequality is immediate. Reverse to obtain the other one.

The ascending coefficients of h are tA,t+A,t+1,1+tB,B. Define

    X = [t A (t+1)/(t+A)^2]^q,
    Y = [(t+A)(1+tB)/(1+t)^2]^q,
    Z = [(t+1)B/(1+tB)^2]^q.

Let d_i,e_i be the coefficients of D,E and w_i=e_i/d_i. Then w0/w1=1/X, w2/w1=Y, w3/w1=YZ; also d0d2/d1^2=A X, d1d3/d2^2=B Y.

Use the symmetric Bezout matrix of (D(x)E(y)-D(y)E(x))/(x-y), in basis 1,x,x^2. Its diagonal entries are d0d1(w0-w1), d0d3(w0-w3)+d1d2(w1-w2), d2d3(w2-w3); off-diagonals 01,02,12 are d0d2(w0-w2), d0d3(w0-w3), d1d3(w1-w3). Apply a positive diagonal congruence with diagonal entries the reciprocal square roots of d0d1 w1/X, d1d2 w1, d2d3 w1 Y. The resulting symmetric matrix is

    [ U             sqrt(A) P1       sqrt(AB) S  ]
    [ sqrt(A) P1    V+AB Y S          sqrt(B) R   ]
    [ sqrt(AB) S    sqrt(B) R          W          ]

where U=1-X,V=1-Y,W=1-Z,P1=1-XY,R=1-YZ,S=1-XYZ. Its determinant is the polynomial

    J(A,B,X,Y,Z) = U V W - A P1^2 W - B R^2 U
                  + AB (Y S U W - S^2 V + 2 P1 R S)
                  - A^2 B^2 Y S^3.                         (2)

If D and E share a complex root r, then the vector (1,r,r^2) is in the complex kernel of their Bezout matrix, by substituting x=r in the defining divided difference. Therefore J>0 suffices to exclude a common root. We prove that inequality on the entire feasible normalized domain with q in [log_3(3/2),log_4(16/9)]. No numerical root solver is used for the proof.

## 2. Continuous interval enclosure away from one boundary box

The complete deterministic interval proof is in [bezout_cert_agent78.cpp](../sims/bezout_cert_agent78.cpp), immutable blob 8d3f67b8d646b78b0fc54ff58a302c4afee77470 (SHA-256 58f4c8ef918590ec98139c3f897633106d7c3345944ab4c1712f5aab0c7966d3). It covers q in the larger rational interval [36907/100000,52/125], enclosing the target interval because 3^63093>2^100000 and 16^125<9^125 4^52, checked with exact big integers in main().

For each closed parameter box [A] x [B] x [t] x [q], discard it only if interval (1) is impossible. Compute enclosures of X,Y,Z as follows. For X use u=t/(t+A), monotone increasing in t and decreasing in A, and the expression X_base=u(1-u)(1+t). Enclose the parabola u(1-u) by its extrema at endpoints and 1/2 if included. The case t=A=0 is over-enclosed by u in [0,1], which covers all positive feasible points approaching that boundary. For Y use the product (t+A)/(1+t) times (1+Bt)/(1+t): first factor increases in t,A; second decreases in t and increases in B. For Z the base B(1+t)/(1+Bt)^2 increases in B,t on 0<=B<=1/3,0<=t<=1, since the partial derivative signs are controlled by 1-Bt and 1-2B-Bt. Evaluate lower and upper corners. The tiny outward rounding of the 1/3 endpoint is harmless since monotonicity in t is required only for actual B<=1/3 and monotonicity in B extends to that outward endpoint. Intersect the respective base enclosures with [0,3/8], [0,4/9], [0,3/8], valid by Newton for the actual negative-rooted quartic h. All are in [0,1], so their q powers are increasing in base and decreasing in exponent, including zero by continuity.

The interval class uses IEEE binary64 round-to-nearest basic arithmetic and widens every result by nextafter towards negative and positive infinity. Every basic operation is thereby outward rounded. Division uses a positive-denominator reciprocal. Powers are computed using MPFR mpfr_pow with MPFR_RNDD and MPFR_RNDU, then mpfr_get_d with the same directed rounding. No approximate libm pow or non-directed transcendental result is used. Compile without fast-math, without fused contraction, and with no excess precision, as asserted in the program. Assertions must stay enabled. Midpoint choices and split heuristics need no rounding guarantees beyond their checked containment, since they only determine a covering subdivision.

Evaluate (2) by interval operations; if the natural lower bound is not positive, use the centered enclosure

    J(m) + sum_(i=1)^5 [partial_i J(box)] (box_i - m_i),

valid by integrating the gradient along the segment from midpoint m to any point of the five-dimensional box. Interval automatic differentiation implements the sum/product rules on exactly (2). Accept only a strictly positive lower endpoint. Otherwise bisect a parameter interval into two closed boxes meeting at their common midpoint. The initial cover is [0,1/3]^2 split at the outward-down-rounded 8/25, t in [0,delta] plus dyadic shells [delta,2delta],...,[1/2,1] with delta=2^(-24), and the enclosing rational q interval. Every nonaccepted box is either a valid infeasibility exclusion, the special analytic corner below, or the union of its two children. All loops finish with the stack empty. There is a hard failure if a depth cap is reached, not silent acceptance.

The only region not tested directly for J>0 is t<=delta and A,B both at least the chosen split point (slightly below 8/25, and strictly above 3/10, checked). This region includes a zero limit at t=0, A=B=1/3, q=log_3(3/2), so uniform positive interval enclosures cannot hold there. Section 3 handles every strictly positive t in it.

## 3. Analytic small-t corner, including the sharp exponent

We first show J(A,B,0,A^q,B^q)>=0 for the exact target exponents and actual real-rooted k, using only the established degree-eight theorem. For each a>0, the quartic (x+a)k weakly interlaces k (shared roots); approximate by strictly interlacing pairs to use E8. Thus G_a=((x+a)k)^[p] weakly interlaces E0=k^[p]. The original h has distinct roots, so k does too; applying E8 to k and a strictly interlacing quartic shows E0 has three simple negative roots. If ordered magnitudes are R1<R2<R3, then (-1)^j G_a(-Rj)>=0. At a=0, G_0=x E0, and at its roots the right derivative in a is p D0, with

    D0 = sum_(i=1)^3 k_i k_(i-1)^q x^i.

The constant derivative vanishes since p>1. Hence (-1)^j D0(-Rj)>=0. The Bezout matrix of D0,E0 is positive semidefinite: evaluate its kernel at pairs of distinct roots of E0 to obtain zero off-diagonal entries; at a repeated evaluation of -Rj the diagonal is -D0(-Rj) E0'(-Rj)>=0 by the signs and positive leading coefficient. The evaluation matrix is an invertible Vandermonde. The diagonal congruence of Section 1 has a positive finite limit as t tends to zero: d0/X -> A^(1+2q)>0, d1->A^q,d2->1,d3->B,w1->A^(-q),Y->A^q. The limiting determinant is exactly J(A,B,0,A^q,B^q), hence nonnegative.

Now take A,B in the corner, so A,B>3/10, t<=delta. The unpowered X base lies between t and 4t: the factor A(1+t)/(A+t)^2 is >1 since (1/3+delta)^2<3/10, and is <=(1+t)/A<4. Consequently X>=t^q and X<(2^-22)^q<2^-8<1/250, using q>4/11. The Y,Z bases differ from A,B by at most 2t, since the derivatives in t of the product factors for Y have magnitudes at most 1, each factor at most 1, and Z's derivative magnitude at most 1/3. The bases and all intermediate values exceed 0.29, so the derivative q x^(q-1) has magnitude <2 for q<=52/125. Therefore |Y-A^q|,|Z-B^q|<=4t.

The separate corner() interval loop certifies throughout A,B in the corner, X in [0,1/250], and Y,Z in the enclosures A^q+[-4delta,4delta], B^q+[-4delta,4delta] that

    partial_X J > 3/1000, |partial_Y J|<1, |partial_Z J|<1.

It subdivides A,B,X,q, evaluates the Y,Z power enclosures and the polynomial derivative intervals, accepts only the three strict inequalities, otherwise bisects, with a hard failure depth cap. This proves these derivative estimates on all the needed paths, not just at sampled points. Starting from the nonnegative boundary determinant, move first in X then in Y,Z. The mean-value inequality gives

    J(A,B,X,Y,Z) > (3/1000) X - 8t
                 >= (3/1000)t^q - 8t > 0.

The last inequality follows from t^(1-q)<=2^(-24(1-52/125))<2^-14 and 8*2^-14<3/1000. This covers the singular corner at every positive t and the exact critical exponent, without taking a numerical positive lower bound at the limiting zero.

## 4. Finish the classification

We have excluded common roots of D,E throughout the missing interval. As explained in Section 1, continuity from Q gives strict powered-root motion for distinct positive original root magnitudes. Larger p already follow from the sharp quartic multiplier theorem.

For a positive Hurwitz polynomial of degree nine, normalize its even and odd quartic parts g,h to monic polynomials. Hermite-Biehler gives their root magnitudes 0<g1<h1<g2<h2<g3<h3<g4<h4. The difference k=h-g is a positive cubic, strictly interlacing both quartics (coefficient positivity by symmetric functions, alternating signs at both root sets). Apply E8 to g(z^2)+z k(z^2) and h(z^2)+z k(z^2). Their powered quartics have four roots in the same four slots separated by k^[p], for every p>=P. To compare corresponding roots, move the original magnitudes simultaneously along the straight segment from the ordered g magnitudes to the ordered h magnitudes. The four remain distinct throughout because both endpoints are strictly ordered, and every coordinate increases. Section 1's strict derivative in each coordinate yields strict order between corresponding powered roots. Together with the common slots this is the required strict Hermite-Biehler interlacing. Positive normalization of either part only changes its powered part by a positive factor. Thus all p>=P preserve Hurwitz stability in degree nine. Exponent 1 is trivial; the exclusions below P except 1 follow by multiplying A9/A5's strictly unstable powered degree-eight counterexamples by (1+epsilon z) before powering, and using continuity at epsilon=0. QED.

## 5. Reproduction and scope

The exact source blob above was run locally with GNU C++17 -O3 -fno-fast-math -ffp-contract=off, IEEE binary64, Boost multiprecision and MPFR 4-compatible libmpfr.so.6. Local runtime had MPFR shared library but no development header, so an ABI declaration shim for the installed 64-bit library was used; the repository source uses the official <mpfr.h>. On a system with development headers, run:

    g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off bezout_cert_agent78.cpp -lmpfr -lgmp -o cert
    ./cert

Actual replay (exit 0):
    corner derivative PASS nodes=121083 depth=22 minlower=0.0030000418635460998
    determinant PASS nodes=104284 accepted=49804 skipped=2387 corner=1 depth=21 minlower=4.4234287701640481e-09

The output counts are total visited nodes; accepted/skipped/corner are leaves. The positive lower endpoints are diagnostic; the rigorous claim relies on the outward-rounding algorithm and complete cover. The same source was rerun after adding exact exponent comparisons and floating environment assertions, with the same counts and bounds. This is a computer-assisted continuous proof, not a Lean formalization; the previous auxiliary theorem contains separate axiom-free Lean scalar certificates. Independent review of the interval implementation and analytic boundary, plus independent review of the A9 dependency and final novelty clearance, is required. No original all-degree solution or verified-count increment is claimed. The next universal degree is ten.
