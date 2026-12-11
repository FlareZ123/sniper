# Exact uniform asymptotic for convex-polyiamond area counts

**Agent 113, 2026-12-11. Author-level theorem and consequences for Roldan Q10.2.** The original uniform bounded-defect question remains open. This proves an exact leading asymptotic (not merely an upper/lower order bound) for OEIS A096004, improves the necessary piece-count bound for every fixed defect, and excludes perfect partitions on all sufficiently large twice-prime sides. No original-solution count changes.

## 1. Statements

Let c(K) be the number of convex polyiamonds of area K (unit triangles), up to all Euclidean congruences, K a positive integer. Write chi(d)=0 for even d, chi(d)=1 for d=1 mod 4, chi(d)=-1 for d=3 mod 4. Set

    sigma_chi(K) = sum_{d|K} chi(d)/d.

Define the positive rational 2-adic factor A2(K) by

    A2(K)=1/2  if K=1 mod 4,
          3/2  if K=3 mod 4,
          3/4  if K=2 mod 8,
          5/4  if K=6 mod 8,
    A2(4K)=3/4 + A2(K)/4.

The four initial cases apply when 4 does not divide K. Thus 1/2 <= A2 <= 3/2.

**Theorem A (uniform exact leading term).** For every epsilon>0, as K tends to infinity through arbitrary positive integers,

    c(K) = K A2(K) sigma_chi(K)/24 + O_epsilon(K^(7/8+epsilon)).       (1)

The error is uniform, including arbitrarily composite K. In particular the main term is a relative asymptotic. The sharp uniform order bounds are

    K / sqrt(log log K) << c(K) << K sqrt(log log K),

and each order occurs along an infinite sequence (inert/split prime primorials respectively). This sharpens the earlier [near-linear shape-count theorem](shape-count-agent90.md). It distinguishes areas 1 and 3 mod 4 even when K is prime.

**Theorem B (fit and bounded-defect capacity).** If K tends to infinity and K=o(n^2), then c_fit(K,n)/c(K) tends to 1, uniformly along such pairs. If a side-n hexagon is partitioned into r distinct convex shapes with integer area band [A,A+D], for any fixed D as n tends to infinity,

    r^2/n^2 <= (1+o(1))/4 * sum_{j=0}^D A2(A+j) sigma_chi(A+j).      (2)

Consequently r=O_D(n (log log n)^(1/4)). The previous O(n sqrt(log log n)) shape-count ceiling for perfect partitions is improved. These are supply constraints, not packing existence.

**Theorem C (prime-cofactor obstruction).** Using the established same-map rigidity theorem cited in section 7, for every sufficiently large prime p, H(2p) has NO perfect partition. More generally, fix a positive integer m with no perfect partition at side m. For each divisor s of 6m^2 and M=6m^2/s, if

    max_{p mod 8 odd} [m^2 A2(Mp) sigma_chi(M)/(4s^2)] < 1           (3)

for every such s (the factor A2(Mp) depends only on the indicated residue), then H(mp) has no perfect partition for all sufficiently large primes p. Individually, (3) eliminates the corresponding growing piece count r=sp. This is independent of junction types and noncentral asymmetry. The proof does not claim uniform bounded positive defect impossible.

## 2. Least-span geometry and removal of lower-order symmetries

Use axial coordinates in the triangular lattice with basis vectors at 60 degrees. A convex polyiamond is a convex polygon with integer lattice vertices and edges along the three lattice axes, hence the intersection of its six supporting halfplanes. Normalize its two coordinate minima to zero, choosing by a lattice isometry a least directional span a. The normal form is

    P = {0<=x<=a, 0<=y<=b, c<=x+y<=a+b-d},
    1<=a<=b, 0<=c,d<=a, c+d<=b,
    K=2ab-c^2-d^2 >= ab >= a^2.                                  (4)

The clips are the two disjoint opposite corner triangles in the axial rectangle, explaining the area. The stated bounds precisely say all extrema are attained and a is a least span among a,b,a+b-c-d. Conversely they give a positive-area convex lattice polygon, hence a convex union of lattice triangles. For fixed K,a,c,d, b is determined and integral iff

    K+c^2+d^2=0 mod 2a.                                           (5)

Put X=sqrt K. For a<=X, (4) is equivalent to (5), 0<=c,d<=a, and the two clip gates

    c^2+d^2 >= 2a^2-K,
    (a-c)^2+(a-d)^2 >= 2a^2-K.                                   (6)

For the first gate, the difference equals 2a(b-a); for the second it equals 2a(b-c-d).

We count tuples first, allowing the least span to tie. On each fixed a the two commuting symmetries S:(c,d)->(d,c) and C:(c,d)->(a-c,a-d), the latter with b->a+b-c-d, are induced by lattice isometries. S is a half-turn, C is a coordinate-axis lattice reflection composed with the half-turn. They preserve all constraints. If the least span is unique, its stabilizer in the dihedral group of the lattice has order four, precisely {1,S,C,SC}; hence the orbits are exactly the congruence classes. Every Euclidean isometry between two such nondegenerate polygons has linear part in this group: it sends a lattice edge direction to a lattice edge direction.

The total over a<=X of exceptional tuples is O_epsilon(K^(1/2+epsilon)), as follows. Boundary c or d in {0,a} implies that a divides K plus the square of the other clip (or simply K plus that square plus a^2, which has the same divisibility). Sum first over the other clip <=X, then over divisors of the positive integer <=2K. The fixed tuples of S satisfy a|(K+2c^2); those of SC have c+d=a and again a|(K+2c^2). Each is bounded the same way using <=3K. C has at most one fixed pair per a. Tied least spans either have b=a, or C sends the tuple to b'=a. In the first case c^2+d^2=2a^2-K; for each a there are O_epsilon(K^epsilon) representations by two squares (if the RHS is zero there is one; otherwise use r_2(L)<=4 tau(L)). This proves the claimed total for ties as well. The classical divisor bound tau(L)=O_epsilon(L^epsilon) is used throughout; it follows by bounding e+1 by p^(epsilon e) for all sufficiently large primes p and absorbing the finitely many smaller primes in the constant. Burnside's four-element orbit formula, with the tie and boundary errors just bounded, shows that c(K) is one quarter of the total valid tuples with 0<=c,d<a, up to O_epsilon(K^(1/2+epsilon)).

Write N_K(q) for the number of residues (x,y) mod q satisfying x^2+y^2=-K mod q. For 0<t<=1 let Omega(t) be the ordinary area of the subset of [0,1]^2 where

    u^2+v^2 >= 2-t^(-2),  (1-u)^2+(1-v)^2 >= 2-t^(-2).

Set Omega(0)=1. This is 1 on [0,1/sqrt 2] and is nonincreasing thereafter. Section 3 proves, uniformly in K,

    c(K) = (1/16) sum_{a<=X} N_K(2a) Omega(a/X)
              + O_epsilon(K^(7/8+epsilon)).                     (7)

The factor 1/16 is the product of 1/4 for restricting mod 2a to the a-by-a square and 1/4 for congruence orbits. Both are necessary.

## 3. Uniform modular circle discrepancy, including singular moduli

We prove the needed rectangle discrepancy rather than assuming equidistribution of modular circles. The only deep input is the classical general-modulus Weil bound for the Kloosterman sum

    Kl_q(A,B)=sum_{u mod q, gcd(u,q)=1} exp(2 pi i (Au+B u^(-1))/q),
    |Kl_q(A,B)| <= tau(q) sqrt(q gcd(A,B,q)).

See Iwaniec--Kowalski, Analytic Number Theory, AMS Colloquium Publications 53 (2004), Corollary 11.12; the exact arbitrary-modulus bound is also recorded in [Constantinescu's thesis, (2.4)](https://discovery.ucl.ac.uk/id/eprint/10137024/1/thesis_final.pdf#page=23). There is no requirement that K be coprime to the modulus.

First let h be odd. For residues m,n mod h put

    S_h(m,n)=sum_{x^2+y^2=-K mod h} e_h(mx+ny), e_h(z)=exp(2 pi i z/h).

For (m,n) not both zero modulo h, additive orthogonality expresses S_h as h^(-1) times the sum over t mod h of e_h(tK) times two quadratic Gauss sums. Write d=gcd(t,h), v=h/d. The t=0 term vanishes, and each summand vanishes unless d divides both m,n. For d<h, t=d u with u a unit mod v. Each Gauss sum is d times the reduced one modulo v, and completing the square gives G_v(u,m/d)=e_v(-overline(4u)(m/d)^2) G_v(u,0). For odd v and unit u, G_v(u,0)^2=chi(v) v. To see the square identity, |G|^2=v by the invertible change (x,y)->(x-y,x+y); for a prime modulus G(-u)=chi(p)G(u) by the quadratic-character sum, and for prime powers G_{p^e}(u)=p G_{p^(e-2)}(u) by summing the last base-p digit. CRT extends G(-u)=chi(v)G(u) to all odd v. Complex conjugation then yields the asserted square. Thus the grouped contribution is exactly

    d chi(v) Kl_v(K,-overline(4)((m/d)^2+(n/d)^2)).

By Weil,

    |S_h(m,n)| <= sum_{d|gcd(h,m,n), d<h}
          d tau(h/d) sqrt((h/d) gcd(K,h/d)).                     (8)

Let I,J be two progressions in residues mod h, each of length at most h and with invertible step (the steps need not coincide). With normalized finite Fourier coefficients hat(1_I)(m), the zero-frequency rectangle term is |I||J|N_K(h)/h^2. If m!=0, the geometric-series estimate bounds |hat(1_I)(m)| by a constant divided by the distance of m times the step to the nearest multiple of h. Thus for each d|h,

    sum_{m!=0, d|m} |hat(1_I)(m)| = O(log(2h)/d).

The zero coefficient is <=1. For the two-dimensional sum excluding (0,0), restricted to both frequencies divisible by d, the product of coefficients therefore has absolute sum O(log^2(2h)/d). Summing (8) with these bounds proves the uniform rectangle estimate

    #circle points in I x J =
      |I||J| N_K(h)/h^2
      + O(sqrt(h gcd(K,h)) tau(h)^2 log^2(2h)).                 (9)

For h=1 the main term is exact. This proof includes nonprimitive Fourier frequencies and all odd prime-power singularities.

Now a=2^k h with h odd. Fix any of the N_K(2^(k+1)) circle pairs modulo 2^(k+1). The integer coordinates in a real rectangle inside [0,a)^2 with these residues are progressions of invertible step modulo h and length <=h. For an interval of real length L, its progression has L/2^(k+1)+O(1) terms, including either convention on interval endpoints. The rounding error in the zero term in (9) is O(N_K(h)/h). The local formulas in section 4 give N_K(h)/h<=tau(h) and N_K(2^e)<=2*2^e. By CRT, summing over the fixed 2-adic pairs yields, for any such real rectangle R,

    #circle points in R =
       area(R) N_K(2a)/(4a^2) + O_delta(E_a),
    E_a=2^k h^(1/2+delta) sqrt(gcd(K,h)),                       (10)

for every delta>0. This estimate has constants independent of K,a,R. In particular

    sum_{a<=X} E_a
       <<_delta X^(3/2+delta) tau(K).

Indeed sqrt(gcd(K,h)) <= sum_{d|K,d|h} sqrt(d); for h<=Y the sum of h^(1/2+delta) times this quantity is <=Y^(3/2+delta) sum_{d|K} d^(-1/2). Multiply by 2^k and sum the convergent geometric factors 2^(-k(1/2+delta)). Also sum_{a<=X} N_K(2a) <<_delta X^(2+delta) from the local upper bounds.

For fixed a, put t=a/X and R0=sqrt(max(0,2-t^(-2))). The region defining Omega(t) has vertical sections between the two nonincreasing functions

    L(u)=sqrt(max(0,R0^2-u^2)),
    U(u)=1-sqrt(max(0,R0^2-(1-u)^2)),

empty if L>U. They each have total variation <=1. Partition [0,1) into B equal half-open columns. On each column, an inscribed rectangle uses the largest L and smallest U (or is empty), and a circumscribing rectangle the smallest L and largest U. The total area difference is <=2/B, by monotonicity and the fact that positive part is 1-Lipschitz. Endpoints in the vertical coordinate can be included exactly; (10) allows either convention. After scaling by a, these are O(B) rectangles per a, not B^2. Applying (10) to the lower/upper counts sandwiches the number of tuples satisfying (6) by

    (1/4) N_K(2a) Omega(a/X) + O_delta(N_K(2a)/B + B E_a).

Sum over a<=X and take B=ceil(K^(1/8)). The two error terms are O_epsilon(K^(7/8+epsilon)) for arbitrary epsilon>0 (choose delta small, use the divisor bound). Together with the symmetry calculation this proves (7).

## 4. Exact local densities and a uniform summatory asymptotic

N_K is multiplicative in its modulus by CRT. For an odd prime p, write v=v_p(K), f(p^e)=N_K(p^e)/p^e, f(1)=1.

If p=1 mod 4, -1 has a square root modulo p and by the elementary simple-root lifting rule modulo every p^e. An invertible linear change makes the circle congruence a product congruence xy=-K. For e<=v it counts (e+1)p^e-e p^(e-1) solutions: for each possible valuation j<e of x the number is (p^(e-j)-p^(e-j-1))*p^j, and x=0 adds p^e. For e>v only j=0,...,v are possible and each gives p^e-p^(e-1). Hence

    f(p^e)=1+e(1-1/p) if e<=v,
            (v+1)(1-1/p) if e>v.

If p=3 mod 4, the valuation of a sum of two squares is twice the smaller valuation, because a primitive pair cannot have zero norm mod p. For e<=v both x,y must be divisible by p^ceil(e/2), giving f(p^e)=1 if e is even, 1/p if e is odd. For e>v odd v is impossible; even v=2j allows division by p^j in both coordinates, leaving a nonzero norm and p^(2j) free lifts. A nonzero circle mod p has p+1 solutions: for nonzero A, factoring (x-y)(x+y)=A gives p-1 solutions of x^2-y^2=A, hence sum_x chi_p(x^2-A)=-1, and applying chi_p(-1)=-1 yields the circle count. Every circle point is nonsingular and lifts in p ways at each exponent. Consequently f(p^e)=1+1/p for e>v even v, zero for e>v odd v.

These formulas give f(h)<=tau(h) for all odd h and a particularly simple Mobius convolution. Put g=f*mu on the odd integers, so for each odd p,

    g(p^e) = chi(p)^e (1-1/p),      1<=e<=v,
             -chi(p)^(v+1)/p,       e=v+1,
             0,                    e>v+1.

In particular for p not dividing K only g(p)=-chi(p)/p can be nonzero. For every fixed 0<delta<1,

    sum_{d odd} |g(d)|/d^delta <= C_delta tau(K)^2,               (11)

since good local factors are 1+p^(-1-delta) and each bad one is <=v+2<=(v+1)^2. The exact Euler factor at an odd p is

    1+sum_{e>=1} g(p^e)/p^e
     = (1-chi(p)/p^2) * sum_{j=0}^v (chi(p)/p)^j.

This follows simply by expanding the right side, shifting the second sum by one index. Define G(K) to be the absolutely convergent product of these factors. With beta=L(2,chi)=sum_{j>=0}(-1)^j/(2j+1)^2 (Catalan's constant), the Euler product for the absolutely convergent L-series gives

    G(K)=sigma_chi(K)/beta.                                     (12)

From N_K(h)=h sum_{d|h}g(d) for odd h and the elementary odd-integer sum sum_{j<=Z,j odd} j = Z^2/4+O(Z) for Z>=1, we obtain

    sum_{h<=Y,h odd} N_K(h)=G(K)Y^2/4
                   + O_delta(Y^(1+delta) tau(K)^2), Y>=1.       (13)

Indeed the truncation and rounding errors are bounded using (11): sum_{d<=Y}|g(d)| <=Y^delta C_delta tau(K)^2 and sum_{d>Y}|g(d)|/d <=Y^(delta-1) C_delta tau(K)^2. This is uniform in both Y and K.

For completeness the 2-adic local factors are exact. Put f2(e)=N_K(2^e)/2^e, f2(0)=1. Always f2(1)=1. If K is odd, for e>=2 there are no solutions unless K=3 mod4; in the latter case f2(e)=2. For e=2 this is parity counting; for e>=3 exactly one coordinate is even, half its choices make the other square target 1 mod8, which has exactly four odd roots mod 2^e. To prove the latter count, start mod8; pair roots differing by 2^(e-1), their squares differ by 2^e mod 2^(e+1), so one of each pair has the correct next digit and has two lifts. If v2(K)=1, both coordinates are odd, f2(2)=1, and for e>=3 f2(e)=2 exactly when K=6 mod8, otherwise zero. If 4|K and e>=2 both coordinates must be even, and division gives N_K(2^e)=4N_{K/4}(2^(e-2)). Therefore f2(e)<=2 uniformly, and

    sum_{e>=1} f2(e)/2^e = A2(K)

with precisely the four bases and recurrence in section 1. These identities also justify all local upper bounds used in section 3.

For general a=2^k h, apply (13) with Y/2^k and multiply by N_K(2^(k+1)). The main coefficient is G(K)/4 times sum_{k>=0} N_K(2^(k+1))/4^k = G(K) A2(K). The tail omitted beyond 2^k>Y is O(G(K)Y), and the errors sum geometrically because N_K(2^(k+1))<=4*2^k. Thus

    S_K(Y):=sum_{a<=Y} N_K(2a)
       = G(K) A2(K) Y^2 + O_delta(Y^(1+delta) tau(K)^2), Y>=1.   (14)

## 5. The geometric constant is Catalan/3 and cancels the L-value

Partial summation using the bounded variation (in fact monotonicity) of Omega gives

    sum_{a<=X} N_K(2a) Omega(a/X)
      = 2 G(K) A2(K) K J + O_epsilon(K^(1/2+epsilon)),
    J=integral_0^1 t Omega(t) dt.

The uniform error follows directly from (14) for Y<=X and the divisor bound; the interval Y<1 contributes O(G(K)). To evaluate J, interchange the integrals: for a fixed (u,v) in the unit square the upper limit on t is (2-min(u^2+v^2,(1-u)^2+(1-v)^2))^(-1/2), which is <=1. By symmetry across u+v=1,

    J=integral_{u,v>=0,u+v<=1} du dv/(2-u^2-v^2)
      =(1/2) integral_0^(pi/2) log(2(1+sin 2theta)/(1+2 sin 2theta)) dtheta.

The second equality is polar integration with radial upper limit 1/(cos theta+sin theta). Shift theta by pi/4, use symmetry, and use sin(3x)/sin(x)=1+2cos(2x). This gives

    J=integral_0^(pi/4) log(sin^2(2x)/(sin x sin 3x)) dx.

Put F(a)=integral_0^a log(2 sin x) dx. The constants cancel, so J=F(pi/2)-F(pi/4)-(1/3)F(3pi/4). The usual Fourier expansion gives F(pi/2)=F(pi)=0, F(3pi/4)=-F(pi/4), and F(pi/4)=-beta/2. Explicitly one may first use log|1-r exp(2ix)|=-sum_{m>=1}r^m cos(2mx)/m for 0<r<1; integrate termwise, then pass to r=1 by dominated convergence (for r>=1/2 the modulus is bounded above by 2 and below by sqrt(2) sin x on (0,pi)). The integrated series is absolutely convergent and the sine values at pi/4 give the alternating odd reciprocal squares. Hence J=beta/3. In (7), the prefactor is (1/16)*2J=beta/24, and (12) cancels beta. This proves (1).

For the sharp order statements, sigma_chi(K) has one split local factor 1+1/p+...+p^(-v) for p=1 mod4 and one alternating factor 1-1/p+...+(-1/p)^v for p=3 mod4. The former lies between 1 and (1-1/p)^(-1), the latter between 1-1/p and 1. Mertens' theorem in the two reduced residue classes mod4 gives product_{p<=z,p=1 or 3 mod4}(1-1/p)^(-1) asymp sqrt(log z) in each class separately. Taking z=log K bounds the omitted prime-factor reciprocals by log K/(z log z); their products are bounded absolutely. Thus sigma_chi(K) lies uniformly between constants times (log log K)^(-1/2) and (log log K)^(1/2). The error in (1) is consequently relative o(1). Along the primorials of primes of each separate class the corresponding products give these upper/lower orders, since product(1+1/p) is comparable to product(1-1/p)^(-1), and the prime number theorem in arithmetic progressions gives log K asymp z on each primorial sequence. The Mertens/PNT inputs are standard; they are used only for the order corollaries, not the exact leading term.

## 6. Fit, capacity and exact area histograms

In axial coordinates H(n) is defined by -n<=x,y,x+y<=n. A translated normalized P from (4) fits by integer translation iff

    a,b,a+b-c-d <=2n,   a+b-c,a+b-d <=3n.

Indeed x0 and y0 must lie in [-n,n-a] and [-n,n-b]; their sum ranges through every integer in [-2n,2n-a-b], which must meet [-n-c,n-a-b+d]. These are precisely the five inequalities. When K<=n^2/4 and a>=K/n, both b and a+b-c-d are at most K/(2a)+a<=n, and a+b<=3n/2, so the shape fits. Therefore the number of missing classes is at most S_K(K/n) (zero if K/n<1): every missing shape has a<K/n, and for each a its pairs (c,d) in [0,a]^2 inject into residue pairs mod 2a. Apply (14). Its main term divided by c(K) is O(K/n^2), and its error divided by c(K) is o(1) uniformly since K/n<=sqrt K and sigma_chi(K) is bounded below as in section 5. This proves the fit claim for K=o(n^2).

For a bounded-defect partition A tends to infinity with n: otherwise finitely many shapes of bounded area could cover only bounded total area. Since rA<=6n^2<=r(A+D), one has A=(1+o(1))6n^2/r. Noncongruence implies r<=sum_{j=0}^D c(A+j); apply the uniform relative form of (1) to obtain (2) and its piece-count corollary. In the special case D=1 the area distribution is forced: s=6n^2-rA tiles have area A+1 and r-s have area A. Thus additionally r-s<=c(A), s<=c(A+1) separately, with the explicit leading terms (1). For general fixed D the literal integer histogram m_j must satisfy sum m_j=r, sum j m_j=6n^2-rA and 0<=m_j<=c_fit(A+j,n). These exact capacity tests are stronger than an unstructured cardinality estimate. They do NOT imply realizability by a tiling.

## 7. Exact prime-cofactor consequence

For fixed m and a prime p not dividing 6m, a perfect partition of side mp has rK=6m^2 p^2. If r>=p^2 then K<=6m^2, hence there are only finitely many available shapes, excluding all sufficiently large p. If r=sp where s|6m^2, write M=6m^2/s. Along a residue class p mod8, formula (1) and multiplicativity give

    c(Mp)/(sp) -> M A2(Mp) sigma_chi(M)/(24s)
               = m^2 A2(Mp) sigma_chi(M)/(4s^2),

since the extra prime factor is 1+chi(p)/p and the error is o(p). If this limit is <1, the necessary count r<=c(K) is violated. This proves the growing-count part of (3).

The remaining r|6m^2 are bounded. We use A115's [polynomial same-map rigidity theorem](moment-rigidity-agent115.md), Theorem 1 (the equal-area special case), as an existing analytic input, not a claim of independent re-verification of that earlier theorem. For fixed r there are finitely many directed planar maps and each has at most one normalized equal-area realization (coordinates of corresponding vertices are equal by rigidity at epsilon=0). If the same map has a perfect partition at two sides mp_1,mp_2 with distinct primes, its normalized rational vertex coordinates have denominators dividing gcd(mp_1,mp_2)=m. Scaling to side m gives a perfect partition there, contrary to the hypothesis. Thus each map admits at most one prime p and only finitely many such p occur among bounded r.

For m=2, s|24. If s>=2, sigma_chi(24/s)<=1 (only possible odd prime factor 3) and A2<=3/2, so the limit is at most 3/(2s^2)<=3/8. If s=1, M=24, sigma_chi(24)=2/3 and A2(24p)=3/4+A2(6p)/4<=17/16. The limit is at most 17/24<1. Finally H(2) has no perfect partition: the source rules out r=2,3,4, and every remaining divisor r of 24 is >=6, with K<=4 and c(K)<=2 (the four small areas are directly enumerated). This proves Theorem C, extending the previous [large-prime perfect obstruction](prime-perfect-agent115.md). It does not exclude any fixed positive defect. For m=1 the same criterion recovers the growing-count part of the earlier prime theorem, with exact leading constants rather than crude upper bounds.

## 8. Reproducibility, scope and remaining task

The literal question is Roldan, [arXiv:2612.12915v1](https://arxiv.org/abs/2612.12915), Question 10.2 on printed p.35 (indexed primary [p.35](https://arxiv.cnoctave.top/pdf/2612.12915#page=35), accessed 2026-12-11). It asks whether the minimum defect over pairwise Euclidean noncongruent convex polyiamonds is universally bounded. The source explicitly distinguishes shape supply from packing and reports no growing lower bound on c(K). [OEIS A096004](https://oeis.org/A096004) gives the finite enumeration and links Trump (2025), whose enumeration is an antecedent; [A90](shape-count-agent90.md) and [A115](prime-perfect-agent115.md) establish the preceding order bounds and prime-family upper estimates. Scoped searches for convex-polyiamond exact-area asymptotics found no matching leading-term theorem; results about perimeter enumeration are different. This is favorable limited priority evidence, not an exhaustive external novelty certification or another verified original count. Direct official PDF rendering was unavailable in the indexed-source check; source fidelity is supported by the literal indexed text.

The exact finite diagnostic [shape_asymptotic113.py](../sims/shape_asymptotic113.py) enumerates congruence classes using all least-span tuples and canonical dihedral cyclic side-length signatures, checks the first 64 published A096004 entries, and independently tests 3,200 local prime-power counts via square-residue histograms. Sample output (K, exact c(K), main term) includes:

    2000       143      403/4
    100003     6354     50001/8
    100049     2181     16675/8
    1000003    62737    500001/8
    1000033    21192    500017/24
    1185665    36168    35910
    3129357    30032    29700
    1033216    43825    1033735/24
    600018     12749    50001/4

The [Lean scalar checks](../sims/ShapeAsymptotic113.lean), Lean 4.36.0-rc2 with --error=hasSorry, compile with ten named standard-axiom-only or axiom-free reports. They check the clip identities, parity/scale, algebraic local-factor simplifications, strict twice-prime coefficient gap and a small literal finite 2-adic count. The analytic modular discrepancy, Euler summation, integral evaluation, fit and rigidity application are proved above in prose, not claimed kernel-formalized. The finite computations are diagnostics only.

Independent mathematical and scoped priority review requested. Q10.2 remains OPEN: the exact arithmetic supply is now quantified, and additional geometric packing constraints or a bounded-defect construction are needed, especially for growing piece counts and large T/asymmetry. No extrapolation from perfect exclusions to positive defect.
