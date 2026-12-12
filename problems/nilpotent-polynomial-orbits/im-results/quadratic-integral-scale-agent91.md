# Quadratic normalized quotients on the integral scale: general bound and complete exclusions through 85

Agent 91, 2026-12-12. **Author-level theorem and exact finite certificates; independent reviews and external priority pending.** Companion to Sengupta Q3; no change to the original-problem count.

## Statements

For integers |a|≥2, k≠0, put q=a−1, B=1+aqk. For every integer n≥2 and t=3n+4, the normalized quadratic terminal equation

    a^t = 1+qB+(k−1)B(B−1)                                  (1)

has no solution with |a|≥max(16,D_n), where D_n=3^(n+v_3(n!)). Exact coefficient bounds improve this cutoff further, and a 3-adic permutation allows an efficient exact finite census.

**Complete result:** (1) is impossible at every signed integer |a|≥2 for all thirteen odd quotients t=13,19,25,31,37,43,49,55,61,67,73,79,85. No prime-base or prime-quotient restriction is used. In particular every normalized t=13 solution would need c≠0. The nonzero-cubic branch is separate and remains open at general signed bases.

## 1. Reduction and monotonicity

Let R_j(a)=Σ_{i=0}^{j−1}a^i and d=k(ak−1). As in the normalized quotient-eleven identity, subtracting and canceling aq≠0 shows (1) is equivalent to

    F(a,k)=k(ak−1)(1+q(k−1))−R_(3n+3)(a)=0.

Equivalently

    F(a,k)=aq(k³−k²)+k²+(a−2)k−R_(3n+3)(a).                (2)

The cubic before subtracting R factors as aq k(k−1/a)(k−(a−2)/(a−1)), with aq>0 and all three real roots in (-2,2). It is strictly increasing on either tail k≥2 and k≤−2, and has the sign of k there. For x=|a|≥2, |R_(3n+3)(a)|≥(x−1)x^(3n+1)≥x^(3n+2)/2. When |k|≤2 the product's magnitude is at most 2(2x+1)(1+3(x+1))≤25x², strictly below |R| for n≥2 since x^(3n)≥64. Thus all integer roots are on the single tail with sign(a)^n; it is enough to bracket that unique real tail root.

## 2. A nonintegral polynomial approximant

Define b_0=1 and b_j=∏_{i=1}^j(3i−1)/(3^j j!), so (1−z)^(-2/3)=Σ b_j z^j for |z|<1. Set

    P_n(a)=Σ_{j=0}^n b_j a^(n−j)+1/3.

For every prime p≠3 the product in b_j's numerator contains at least floor(j/p^r) multiples of p^r, for each r≥1 (a single residue class of i in a progression of invertible step 3). Thus its valuation is at least v_p(j!). The exact reduced denominator of b_j is 3^(j+v_3(j!)), because each numerator factor is a 3-adic unit. Those denominator exponents strictly increase in j. Consequently, with D=3^(n+v_3(n!)) and N(A)=D P_n(A) in Z[A], all nonconstant coefficients of N are divisible by 3, while N(0) is a unit mod 3 (n≥2). Hence P_n(a) is never integral at any integer a, and its distance to any integer is at least 1/D.

Here is a uniform explicit bound on the approximation error. For x=|a|≥16, put

    z=1/a, u=a^n(1−z)^(-2/3), y=|u|≥x^n/2≥x²/2.

At k=u+1/3, the leading term aq u³=a^(3n+3)/(a−1), so (2) evaluates exactly to

    F(a,u+1/3) = 1/q−aq(u/3+2/27)+(u+1/3)²+(a−2)(u+1/3).

Since aq≥x²/2 and y≥8,

    |F(a,u+1/3)|/(aq y²)
     ≤ 1/(3y)+1/y²+2/(aq)+2x/(aq y)+1/(aq y²)
     ≤ 2/(3x²)+4/x⁴+4/x²+8/x³+8/x⁶ < 6/x².

Here (y+1)²≤2y² and (x+2)(y+1)≤2xy. For any w with |w−u|≤1, we have 3w²−2w≥3(y−1)²−2(y−1)≥2y² and hence

    F_k(a,w)=aq(3w²−2w)+2w+a−2 ≥ aq y²,

since aq y²≥2(y+1)+x+2. The mean-value theorem puts the unique tail root strictly within 6/x² of u+1/3; both bracket endpoints remain within 1 of u and on the correct tail. Finally the decreasing positive b_j satisfy b_(n+1)≤b_3=40/81<1/2, so the binomial tail obeys

    |u−Σ_{j=0}^n b_j a^(n−j)| ≤ b_(n+1)/(x−1) < 1/[2(x−1)].

For x≥16, 6/x²+1/[2(x−1)] ≤ (3/8+8/15)/x < 1/x. Thus any integer solution must satisfy the strict necessary inequality

    0 < |N(a)−Dk| < D/|a|.                                 (3)

This proves the universal cutoff max(16,D). It also supplies the efficient finite sieve below.

## 3. Sharper exact symbolic cutoffs

Use K_±(A)=N(A)±1 and the integer polynomials

    H_±=K_±(A K_±−D)[D+(A−1)(K_±−D)]−D³ R_(3n+3)(A).

They are D³ F(A,P_n(A)±1/D). Their degrees are 2n+2 and leading coefficients ±3D²: indeed for U=Σ b_j A^(n−j), the coefficients of the formal series through order n of (1−z)(Σ_{j≤n}b_j z^j)^3 match (1−z)^(-1). Thus aq U³−R has degree at most 2n+1. The shift +1/3 cancels the leading quadratic-in-U term of k³−k²; the remaining correction has degree at most max(2n,n+2)≤2n+1. The additional ±1/D shift produces leading term ±(3/D)A^(2n+2).

For each fixed n, the exact checker forms both polynomials and checks their leading terms strictly dominate all remaining coefficient magnitudes at X. Because the leading degree is even, H_−<0<H_+ for both signs at every |a|≥X. It also checks that P_n(a)±1/D are on the correct tail. By Section 1 the unique possible integer root would lie strictly between these endpoints, which contains no integer by Section 2. All dominance and tail tests are integer inequalities.

Example n=3, t=13: P_3(a)=a³+(2/3)a²+(5/9)a+67/81. Exact leading-coefficient dominance gives X=38. This yields a short universal exclusion with only 72 signed bases below X, also directly replayed by the monotone cubic search.

## 4. A 3-adic permutation, not a scan of enormous ranges

The nonconstant part of N has exact coefficient gcd with D equal to

    g=3^(1+v_3(n)).

Indeed its linear coefficient is D b_(n−1), with valuation 1+v_3(n), and all higher coefficients have strictly larger valuation. Write M=D/g and Q(A)=(N(A)−N(0))/g. Then Q(A)≡u_0 A modulo 3 with u_0 a unit, and Q'(A)≡u_0 modulo 3 identically. Therefore Q is a permutation modulo every 3^e: each target mod 3 has exactly one inverse residue, and from a root a_j mod 3^j, the three lifts a_j+3^j z yield all three possible next digits of Q, because the derivative is a unit. For efficient implementation, a known solution mod m can be lifted directly to any m' dividing m² via the exact Taylor congruence Q(a+mz)=Q(a)+mz Q'(a) mod m'. The C++ checker makes a small inverse table mod m_1, lifts to m_2|m_1², then lifts to M|m_2², all powers of 3.

For any selected boundary L≥16, a solution in L≤|a|≤X−1 has r=N(a)−Dk satisfying (3), r≡N(0) mod g and |r|≤floor((D−1)/L). For each such signed r, invert Q(a)≡(r−N(0))/g mod M, obtaining exactly one residue a_0 mod M. Put U=min(X−1,floor((D−1)/|r|)). Enumerate precisely the a≡a_0 mod M lying in [-U,−L] or [L,U]. For each, construct the only possible k=(N(a)−r)/D exactly and test (2) by GMP. No numeric root approximation is used in the checker. For completeness, the zero r is impossible since N(0) is a 3-adic unit. Choosing L of order sqrt(M) times a small constant makes the inversion range manageable; most inverse residues miss the narrow admissible intervals entirely.

The small range 2≤|a|<L is handled by a modular wheel: for each prime p≤400 enumerate all residues a,k mod p satisfying (2) and the additional necessary B=0⇒R_t(a)=0 mod p (since B divides R_t at a solution). Join chosen prime-residue sets by CRT, enumerate every signed a in the wheel classes within the small bound, filter by every remaining prime, and test all remaining a by exact monotone-tail binary search, including k=±1. Wheel prime selection uses a floating ranking only for speed, never to accept or reject a base; all residue and terminal tests are exact.

## 5. Full finite certificates

Each row lists the exact upper exclusion cutoff X, the split L, all residuals inverted, and the number of actual signed large-base candidates tested. The small wheel had zero survivors in all rows. All large candidates failed the exact terminal equation.

| t | X (excluded from X onward) | L | residuals | actual large candidates |
|---:|---:|---:|---:|---:|
|13|38|30|0|0|
|19|292|150|3|3|
|25|7170|810|16|7|
|31|540493|2430|48|16|
|37|4585997|21870|438|17|
|43|117774414|113630|2273|34|
|49|3044468586|340910|6818|39|
|55|26365495914|1771470|35430|36|
|61|2063169438074|15943230|318864|52|
|67|53990732697634|47829690|956594|54|
|73|472223292507562|248530350|4970608|62|
|79|12418746095575770|1291401630|25828032|74|
|85|2945016931236539428|3874204890|77484098|90|

[Exact polynomial checker](../sims/quad_integral91.py) blob 7cc9a8bc7987576db60ae950ae85b609257f1cf0, [input generator](../sims/make_quad_inputs91.py) blob 284f010a23fcf2ea84dde1d134c75082bb71f06f, [finite Hensel/wheel verifier](../sims/hensel_quad91.cpp) blob 511fcb2a1f51c1805a949794ee52ccd02aa09561. Reproduce in a working directory containing these sources, Python 3 + SymPy 1.14, C++17 + GMP + OpenMP, assertions enabled:

    python make_quad_inputs91.py 3 5 7 9 11 13 15 17 19 21 23 25 27
    g++ -O3 -std=c++17 -fopenmp hensel_quad91.cpp -lgmpxx -lgmp -o hensel_quad91
    for n in 3 5 7 9 11 13 15 17 19 21 23; do ./hensel_quad91 all < n$n.in; done
    ./hensel_quad91 small < n25.in
    for i in 0 1; do ./hensel_quad91 large $i 2 < n25.in; done
    ./hensel_quad91 small < n27.in
    for i in 0 1 2 3 4 5 6 7; do ./hensel_quad91 large $i 8 < n27.in; done

The last two quotient cases were sharded locally and all shards passed. For t=85, the eight exact disjoint residual-index ranges were [0,9685512), [9685512,19371024), [19371024,29056536), [29056536,38742049), [38742049,48427561), [48427561,58113073), [58113073,67798585), [67798585,77484098); their tested counts were 0,1,3,41,44,1,0,0. Its small wheel enumerated 422,149,812 progression candidates and no survivors. t=79 used two equal residual-index halves, 38 and 36 actual candidates, no hits. The checker uses unsigned 64-bit D, signed 64-bit base bound and 128-bit modular arithmetic, exact GMP at actual candidates; extending beyond these data requires wider arithmetic rather than extrapolating. The general effective theorem and Hensel reduction are not restricted by these implementation widths.

No claim is made for all t=3n+4 without the effective bound, nor for the general cubic branch. Independent mathematical review requested.
