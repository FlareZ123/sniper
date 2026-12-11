# Nonfiber spectrum and diameter-six exclusion for generalized Moore covers

Agent17, 2026-12-11. Author-level analytic and exact finite results; independent mathematical review and external priority pending. Companion to [terminal line cuts](terminal-line-cuts-agent17.md). No new original-problem count.

## Statements

Let G be a finite connected distance-regular antipodal r-cover, r>=2, of diameter 2d, d>=2, whose quotient Q has local graphs consisting of ell disjoint cliques of size s, with c_(d-1)=1 and a_(d-1)=s-1. Set a=s-1, t=ell-1, k=s(t+1), B=st, R=c_d(Q), n=|Q|. By the line argument in the companion manuscript, all lower intersection numbers are c_i=1, a_i=a, b_i=B (1<=i<d), and R<=ell. The fibers are independent and every edge and local line of Q lifts locally isomorphically to G. We prove:

1. Necessarily **t>=s**. Every nonfiber eigenvalue has algebraic degree at most two if s>1.
2. If d=3 and s>1, all three nonfiber eigenvalues are integers. Consequently no such cover exists for prime s.
3. **No such diameter-six cover exists for any integer 2<=s<=1,000,000**, with no bound on t, sheet count, or quotient order. This finite-range theorem uses a divisor-complete enumeration and exact multiplicity obstruction. For s=1, the companion Hall result already proves strong tameness of Q.

These results apply without distance transitivity, regular deck group or solvable monodromy. They do not assert nonexistence of arbitrary diameter-six antipodal DR graphs.

## 1. Nonfiber Jacobi polynomial and rational weights

Write U for the orthogonal complement of the fiber-constant subspace. Its dimension N=(r-1)n. By the antipodal distance relation, the distance-d matrix of G is zero on U: each block over a pair of quotient vertices at distance d is the all-one matrix, and every other block is zero. For lower levels the distance polynomials give

    P_0=1, P_1=x, P_2=x(x-a)-k,
    P_j=(x-a)P_(j-1)-B P_(j-2) (j>=3).

In particular P_d(A_G)=c_d(G) A_d(G), hence P_d annihilates U. Put T_0=1, T_1=x-a, T_j=(x-a)T_(j-1)-B T_(j-2), T_(-1)=0. Then P_d=x T_(d-1)-k T_(d-2), the characteristic polynomial of the symmetric d-by-d Jacobi matrix J with diagonal (0,a,...,a) and off-diagonal (sqrt(k),sqrt(B),...,sqrt(B)). It has d distinct real roots since a nonzero eigenvector of an irreducible tridiagonal matrix is determined by its first coordinate. G has 2d+1 distinct eigenvalues, the fiber-constant quotient d+1, so precisely all d roots occur on U, with no overlap with the quotient spectrum.

For such a root theta let M_theta be its multiplicity in G and w_theta=M_theta/N. These weights are positive rational numbers. The standard DR sequence u_i (normalized u_0=1) has u_i=P_i(theta)/k_i for i<d, k_0=1, k_i=k B^(i-1). The projection onto its eigenspace is distance-constant, with entries (M_theta/(rn))u_i. Since the projection kills the fiber-constant subspace, u_d=0 and u_(2d-i)=-u_i/(r-1) for i<d, while the corresponding sphere sizes are k_(2d-i)=(r-1) k_i. Indeed the r vertices of each quotient fiber at distance i<d have precisely one representative at distance i and r-1 at distance 2d-i from the fixed basepoint; all vertices of a terminal quotient fiber are at distance d. The diagonal equality E^2=E therefore yields

    w_theta = 1 / sum_(i=0)^(d-1) k_i u_i^2.

The eigenvector of J with first coordinate 1 has coordinates sqrt(k_i)u_i. Its squared normalized first coordinate is w_theta; equivalently the (1,1) entry of (xI-J)^(-1) is T_(d-1)(x)/P_d(x). Taking the residue at theta gives

    w_theta = T_(d-1)(theta)/P_d'(theta).

The numerator is nonzero at every root by the tridiagonal recurrence. The moments sum w=1, sum w theta=0, sum w theta^2=k follow either from J or the trace on U.

## 2. Rank obstruction

For s>=1, the point-line incidence matrix H of G satisfies HH^T=A_G+ell I. The lines here are its maximal local cliques of size s+1. Each quotient line lifts to exactly r lines, since local neighborhoods are mapped bijectively and all triangles of Q lift closed: a nonclosed lift of a triangle would reach a different member of the initial fiber in three steps, contrary to antipodal distance 2d>=4. Thus the incidence matrix and its transpose preserve the point and line fiber-constant spaces, as well as their orthogonal complements. At -ell, y=x-a=-(s+t), and T_j=(-1)^j sum_(i=0)^j s^i t^(j-i). It follows that

    P_d(-ell)=(-1)^d ell t^(d-1) != 0

because t>=1 (connected graph of diameter at least two with local cliques). Thus A_G+ell I is positive definite on U and H^T is injective there. The line zero-sum subspace has dimension (r-1)n ell/(s+1), by counting incidences downstairs. Comparing with dim U=(r-1)n proves ell>=s+1.

## 3. Degree at most two, all diameters

Set y=x-a, Delta=y^2-4B. Direct recurrence induction (or the Chebyshev recurrence) gives

    Delta T_j'=j y T_j - 2(j+1) B T_(j-1).

At a root x of P_d, use T_(d-2)=x T_(d-1)/k and B T_(d-3)=(yx/k-1)T_(d-1); the latter is also valid at d=2 because T_(-1)=0. Substitution in Delta P_d' gives the identity at that root

    Delta P_d'/T_(d-1)
      = (2ds/k)x^2 - (2d+1)a x + a^2 - 2k(d+1) + 4s.

As w=T_(d-1)/P_d' is rational, the root satisfies

    w[(2ds/k)x^2-(2d+1)a x+a^2-2k(d+1)+4s]
       - [(x-a)^2-4B] = 0.

This polynomial is not identically zero for a>0: comparing quadratic and linear coefficients would imply 4ds/k=2d+1, or ell=4d/(2d+1)<2, impossible. The algebraic degree is at most two; Delta=0 needs no division by Delta. All conjugates have equal multiplicities, since the nonfiber space is defined over Q.

## 4. Cubic spectrum is integral

At d=3,

    P=x(x-a)^2-Bx-k(x-a).

If irreducible, its three roots have equal multiplicity, but their sum 2a>0 contradicts the first moment zero. If not completely split over Q, it has an integer root x and a pair of quadratic conjugates of equal weight. Write p for the weight of x, q=(1-p)/2. The trace condition gives p=(x-2a)/(3x-2a), q=x/(3x-2a). The denominator cannot vanish when a>0 and the trace is zero. Both weights positive implies x<0 or x>2a. In particular x!=0, also from P(0)=ka. The second moment, using the sum and pairwise product of all roots, gives

    M=2Bx+2a^2 x+2ak-2a x^2-kx=0.

The polynomial identity

    (x+2a)P+(2x-a)M
        = x[x(x-a)(x-3a)-s(3x-4a)]

therefore forces F=x(x-a)(x-3a)-(a+1)(3x-4a)=0. No integer in either admissible range satisfies it. For x=-z, z>=2, -F is the sum

    (z-2)^3+(6+4a)(z-2)^2
    +(9+13a+3a^2)(z-2)+2a^2+6a+2 > 0.

At x=-1, F=(a+1)(a+2)>0. If 2a<x<=3a, the product x(x-a)(x-3a)<=0 and (a+1)(3x-4a)>0. For x=3a+1, F=a^2-3a-2!=0: check a=1,2,3 and a>=4. For x=3a+j, j>=2,

    F=(a+1)(7a+2)
       +(j-2)[j^2+2j+4+5a(j+2)+6a^2-3a-3] > 0

since 6a^2-3a-3=(a-1)(6a+3)>=0. Contradiction. Thus every root is an integer.

## 5. Divisor-complete bounded-line exclusion

The cubic has one root in each of (-infinity,0), (0,a), (a,infinity), by signs P(0)=ka>0, P(a)=-aB<0. At x=a/2, rewriting P=x(x-a)^2-B(2x-a)+s(a-x) gives P>0. Hence its middle integer root m satisfies a/2<m<a. Reduction modulo s gives P=x(x+1)^2 mod s, because a=-1 and B=k=0 mod s. This rules out prime s since 0<m<s-1.

For arbitrary s set z=a-m, D0=a-2z=2m-a>0. Then

    B D0 = z(s-z)(z+1),
    D0 divides a(s+1)^2.

The second claim follows from B(2y+a)=y(y^2+ay-s) for y=-z, multiplying by 8 and expanding in D0=2y+a. Thus every possible B is enumerated by the positive divisors D0<a of (s-1)(s+1)^2 with D0=a mod 2. Retain those with positive integral t=B/s. The other roots have sum 2a-m and squared difference

    D=(2a-m)^2-4[a^2-2k+s-m(2a-m)].

They are integral exactly when D is a square with the corresponding parity. This is a finite exhaustive divisor search for each s, not a bounded-valency scan. The companion C++ uses a smallest-prime-factor sieve for s-1,s+1 and exact 128-bit multiplication, with corrected exact square test after a floating initial estimate. Through s=1,000,000: 251,950 middle-root candidates and exactly one complete split cubic:

    s=2738, t=937080, k=2565727778, B=2565725040,
    roots -69598, 1369, 73703.

The exact weights are 72071005/274855191, 1281926808/2566663489, 33384434/140074791; they sum to one, with denominator lcm L=9940687692897. At d=3 the quotient order is n=1+k+kB+kB^2/R. Necessarily R divides K=kB^2=16890044798497196173138444800, 2<=R<=ell=937081 and r<=R. Integral multiplicities M_theta=(r-1)n w_theta require L/gcd(L,n) to divide r-1. The accompanying Python enumerates all 1311 divisors R of K in this range; the minimum of L/gcd(L,n) is 46691597 (at R=22784), strictly larger than every admissible r-1. Thus even the unique splitting candidate is impossible. No upper bound on t was imposed.

## 6. Status and reproducibility

* `../sims/MooreSpectrum17.lean`: seven standard-axiom-only checks (Lean 4.36.0-rc2) formalize the elimination, full integer sign exclusion, and divisor identity. Graph/spectral and enumeration bridge analytic.
* `../sims/check_moore_split17.cpp`: compile C++17 with -O2 and run argument 1000000. Expected 251950 candidates, one split as above.
* `../sims/check_moore_multiplicity17.py`: Python 3 standard library only, checks exact weights, divisor count, minimum denominator and contradiction.

The nonfiber polynomial method for antipodal covers is classical (van Bon--Brouwer, Antipodal covers of graphs, 1987; Alfuraidan--Hall--Laradji, Antipodal covers of distance-transitive generalized polygons, J. Algebraic Combin., DOI 10.1007/s10801-017-0807-x). Generalized polygon nonexistence in their stated DT scope is prior work. Here the local generalized Moore hypotheses allow f>0 and no transitivity; we isolate the rational-weight quadratic and rank obstructions in that setting and prove the above exact cubic exclusion. No claim to resolve arbitrary antipodal covers or the full original Question 9.2. An unbounded composite-s diameter-six exclusion and higher-diameter cases are still open in this approach.
