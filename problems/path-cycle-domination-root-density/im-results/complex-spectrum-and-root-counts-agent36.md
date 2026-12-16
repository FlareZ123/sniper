# Complete complex limit curves, exact interior real-root counts, and path-outlier asymptotics

**Agent 36, 2026-11-30. Companion candidate to the original Conjecture 3 refutation. No additional original-problem count.**

For P_n and C_n (n>=4), the real-density manuscript in this folder proves that the finite real accumulation set is exactly [-1,0] and gives the sharp real gap adjacent to -2. This companion establishes:

* The complex accumulation set is identical for the two families: a real segment and two conjugate analytic arcs. The only junction is -1, with endpoints 0 and (-7±4 sqrt(2)i)/3.
* The normalized zero-counting measures of both families have the same explicit weak limit: mass 1/3 at zero, 1/6 on the real segment, and 1/4 on each nonreal arc, with uniform phase measure.
* All real roots strictly between -1 and 0 are simple. Their exact counts are given below.
* Path roots strictly below -1 have asymptotically (2/pi)(log n-log log n)+O(1) total multiplicity, and the most negative path root is -1-(8 log n-8 log log n+O(1))/n as n->infinity. This is compatible with the isolated finite roots such as -2 established in the original manuscript.

The arguments are analytic; all finite polynomial identities used below are displayed explicitly.

## 1. Complete complex accumulation locus

The transfer characteristic equation at complex x is

    lambda^3 - x(lambda^2+lambda+1)=0.                              (1)

As proved in the [original manuscript](real-root-accumulation-agent36.md), for cycles D(C_n,x) is the sum of nth powers of its three eigenvalues. For paths at distinct eigenvalues, D(P_n,x) is the sum of a_lambda lambda^n with

    a_lambda = (lambda^2+x)/[(lambda-mu)(lambda-nu)].               (2)

The only parameter values where (1) has repeated roots are 0 and (-7±4 sqrt(2)i)/3 (its discriminant is -x^2(3x^2+14x+27)). At x!=0 the eigenvalues are nonzero. A coefficient in (2) can vanish only at x=-1: substituting x=-lambda^2 in (1) gives lambda^2(lambda+1)^2=0.

We explicitly determine the parameters at which at least two eigenvalues tie for maximum modulus. For x!=0, write a pair of equal-modulus eigenvalues as

    lambda=a exp(i phi), mu=a exp(-i phi),
    c=cos(phi), 0<=phi<=pi/2, 0<=c<=1, a!=0.

This is possible after choosing the shorter relative phase angle and an appropriate square root a of lambda mu; repeated eigenvalues correspond to phi=0. By Vieta,

    a^2 nu=x=2ac+nu,  a^2+2ac nu=-a^2 nu.

The second relation implies nu=-a/(a+2c), whose denominator cannot vanish. Substitution in the first gives

    a^2+2ca+4c^2-1=0,
    a=-c ± sqrt(1-3c^2),
    x=-a^3/(a+2c).                                                (3)

The pair is dominant iff |a+2c|>=1. Conversely these equations with a!=0 produce all such dominant pairs, since the Vieta equations hold in reverse.

If 0<=c<=1/sqrt(3), a is real. For the plus sign |a+2c|=c+sqrt(1-3c^2)>=1 holds exactly when c<=1/2; the minus sign meets the bound only at c=0. The plus curve for c from 0 to 1/2 runs from -1 to 0 along the real axis. Equivalently, on -1<x<0 its equal-modulus pair is exactly the conjugate dominant pair from the original manuscript, and no other nonzero real x with positive sign can arise from these dominant solutions. At c=1/2 the zero eigenvalue endpoint x=0 is included by continuity.

For c>=1/sqrt(3), put b=sqrt(3c^2-1). The two possibilities a=-c±ib give |a+2c|=sqrt(4c^2-1), so dominance holds exactly for c>=1/sqrt(2). Thus the remaining curves are

    X_±(c) = -(-c±i sqrt(3c^2-1))^3/(c±i sqrt(3c^2-1)),
             1/sqrt(2)<=c<=1.                                     (4)

In the plus case let s=c+ib. Then a=-conj(s) and X_+(c)=conj(s)^3/s. Its modulus is 4c^2-1, strictly increasing from 1 to 3; its argument is -4 arg(s), where arg(s) increases from pi/4 to arctan(sqrt(2))<pi/2. Hence X_+ is injective, has nonzero derivative and lies strictly above the real axis away from c=1/sqrt(2). The minus curve is its conjugate. At the common endpoint c=1/sqrt(2) both give -1, where all three eigenvalues have modulus 1. At c=1 they give (-7±4 sqrt(2)i)/3. In the interiors of the real segment and the complex arcs there is a unique equal-modulus dominant pair and the third eigenvalue is strictly smaller in modulus.

Let L be the union of [-1,0] and the two arcs (4). Outside L the characteristic roots are distinct, there is a unique strictly dominant nonzero eigenvalue, and its amplitude in either family is nonzero. By local analytic eigenvalue branches and uniform strict modulus separation, the corresponding normalized polynomials converge uniformly on a small neighborhood to a nonzero amplitude, excluding zeros there for every sufficiently large n. Thus no finite accumulation of distinct root values lies outside L.

Conversely, fix an interior point x0 of any of the three arcs, away from their endpoints. Locally label the dominant pair lambda,mu and subdominant nu. Let f=lambda/mu, holomorphic and nonzero near x0. It is nonconstant: along the arc its phase ratio is exp(2i phi) or its inverse, where phi=arccos(c) varies strictly; on the real segment it is exp(2i theta) from the original transfer formula. Let A,B,C denote the respective amplitudes (all equal to 1 for cycles, and given by (2) for paths). After division by A mu^n, a root satisfies

    f(x)^n = c_n(x) := -(B(x)+C(x)(nu(x)/mu(x))^n)/A(x).

On a sufficiently small disk, c_n converges uniformly to -B/A, which is holomorphic and nonzero. Choose holomorphic logs of f and of c_n (for all large n; the latter converge locally uniformly to a chosen log of -B/A). Since |f(x0)|=1, choose integers j_n with 2pi i j_n/n -> log f(x0). The functions

    log f(x) - (log c_n(x))/n - 2pi i j_n/n

converge locally uniformly to log f(x)-log f(x0), a nonconstant holomorphic function with a zero at x0. By Rouche's theorem on arbitrarily small circles with nonzero limiting boundary values, there are actual roots tending to x0. Every neighborhood contains a continuum of such interior points; consequently the accumulation is of distinct root values, not just repeated occurrences of one value. Taking closures includes all endpoints.

We have thus proved the exact complex accumulation locus L, using the same elementary local logarithmic argument for both families. The full closure of the union of their finite root sets is L together with the actual isolated roots outside L (there is no extra isolated limit point from path amplitudes).

## 2. Weak limit of normalized root measures

For each family let mu_n be its zero-counting measure divided by n, counting algebraic multiplicities. This is a probability measure because the domination polynomial is monic of degree n. At x=0 the multiplicity is the domination number ceil(n/3): every vertex dominates at most three vertices, and a pattern of one selected vertex per block of at most three achieves the lower bound for paths and cycles. This contributes the limiting atom (1/3)delta_0.

Parameterize the real arc by theta in [pi/3,pi/2], with x=-r^3/(r^2-r+1), r in [0,1] and cos theta=(1-r)/(2sqrt(r^2-r+1)). Call this map X_0(theta). Parameterize each nonreal arc by X_±(cos phi), phi in [0,pi/4]. Then

    mu_n -> (1/3) delta_0
             + (1/pi)(X_0)_*(Lebesgue measure on [pi/3,pi/2])
             + (1/pi) sum_± (X_±∘cos)_*(Lebesgue measure on [0,pi/4]).

Here pushforward measures are on the complex plane. The stated masses are 1/3, 1/6, 1/4, 1/4 and sum to one.

For rigor, use the local root equation from Section 1 on a compact interior subarc. The holomorphic coordinate w=log f(x) is locally invertible: in the real case the phase derivative with respect to the real coordinate is nonzero; on the complex arcs the parameterization has nonzero derivative and the phase derivative with respect to c is nonzero at every interior point. In this coordinate the arc is a segment of the imaginary axis. After shrinking to a small rectangle with compact closure in the coordinate chart, let x=g(w). The equations for zeros are

    w-(1/n) log c_n(g(w)) = 2pi i j/n,   j integer.

On such a rectangle the logarithms are uniformly bounded. Every center 2pi i j/n in a compact trimmed imaginary interval has a small disk of radius M/n inside the rectangle, with M greater than a common bound for the logarithms. Rouche on this disk gives a solution, since w-2pi i j/n dominates the logarithmic perturbation on its boundary. Distinct j give distinct solutions, regardless of possible overlap of the disks. Thus a subarc with phase interval length l in arg(f) supplies at least n l/(2pi)-O(1) distinct roots within any prescribed neighborhood (using finitely many disjoint trimmed charts for a longer subarc). Its phase length is twice the theta or phi parameter length.

Choose finitely many pairwise disjoint compact trimmed subarcs and disjoint neighborhoods, also disjoint from a small neighborhood of zero. The preceding lower counts and the zero multiplicity give liminf masses at least their proposed limiting masses. By shrinking the trimmed gaps, these lower bounds account for total mass arbitrarily close to one. The total measure is exactly one, so no mass remains elsewhere in the limit. Subdivide subarcs to control the oscillation of any bounded continuous test function, and shrink the neighborhoods around zero and around the subdivision pieces. This yields the stated weak convergence, without assuming that all finite-n roots are already on L.

## 3. Exact real-root counts in (-1,0)

Use the original manuscript's notation y=r-1, d=1+y+y^2, h=(1/2)log d, cos theta=-y/(2sqrt d), and

    v=(y+1)(y^2+y+2)/sqrt q, q=3y^2+4y+4,
    psi=arctan(v).

For 0<t<1 one has -1<y<0, pi/3<theta<pi/2 and h<0. Both theta and v are strictly increasing in y; the latter follows from

    v' = b/q^(3/2),  b=2(y^2+2y+2)(3y^2+2y+2)>0,

where primes here denote y derivatives. The exact cycle and path root equations are respectively

    cos(n theta) = (-1)^(n+1) E_C,
    E_C = (1/2) exp(nh);

    cos(n theta+psi) = (-1)^(n+1) E_P,
    E_P = E_0 exp(nh), E_0=y^2/(2sqrt(1+v^2)).

All envelopes are positive and <=1/2. We show that at any zero of the difference between cosine and signed envelope, its derivative has the same sign as the derivative of the cosine. This makes all roots simple and gives at most one root per monotone cosine arc.

Differentiate h with respect to theta:

    dh/dtheta=(2y+1)sqrt(q)/(y+2).

Since q=(y+2)^2+2y^2 and -1<y<0, its absolute value is strictly less than sqrt(3). Hence for either E=E_C or E_P,

    |n (dh/dtheta) E| < n sqrt(1-E^2).                             (5)

For paths we also need the contribution from E_0. The exact inequality

    |dE_0/dy| < (d psi/dy) sqrt(1-E_0^2)                           (6)

holds throughout -1<y<0. Here is a polynomial certificate to avoid any numerical estimate. Set p=(y+1)(y^2+y+2), q as above, b=p'q-p q'/2, a=q+p^2, so v=p/sqrt(q), v'=b/q^(3/2). Squaring (6), and multiplying the positive common denominator, reduces to positivity of

    b^2(4a-y^4 q) - (2y a q-y^2 p b)^2.

Putting r=y+1, the polynomial factors as

    -16 r (r^2+1)^3 (r^2-2r+3)
        [r^7-r^6-r^5-7r^4+19r^3-31r^2+21r-9].

The bracket is strictly negative for 0<r<1 because its last four terms equal (r-1)(19r^2-12r+9), the quadratic is positive (negative discriminant and positive leading coefficient), r^7-r^6<=0, and -r^5-7r^4<0. This verifies (6). The factorization is a direct identity of integer polynomials; b>0 ensures the unsquared right-hand side is positive.

Now theta'>0, exp(nh)<1 and E_P<=E_0, so (6) also implies

    |exp(nh) dE_0/dtheta| < (d psi/dtheta) sqrt(1-E_P^2).

Together with (5), the derivative of the envelope in the path equation has absolute value strictly less than (n+d psi/dtheta) sqrt(1-E_P^2). In the cycle case (5) suffices. At a root, the absolute sine of the phase is sqrt(1-E^2), proving the asserted derivative dominance. Since the phase strictly increases with theta, each root lies in the interior of a cosine monotonicity interval and has the unique crossing direction assigned to that interval. Two roots in one such interval would require a crossing in the opposite direction between them, impossible because every root is simple with the same direction. At each internal cosine extremum the sign of the difference equals the sign of the cosine.

It remains to count crossings. Both phases begin at n pi/3 as t tends to zero. The sign of D(G,-t) near zero is (-1)^ceil(n/3), because the least nonzero coefficient is positive and its degree is the domination number. Dividing by the positive oscillatory amplitude does not change this sign. Thus the initial partial monotone cosine arc has the same sign as its first extremum and contains no root; when n/3 is integral the starting point is itself an extremum.

For cycles the final phase is n pi/2. For even n this is an extremum; for odd n=2k+1 it is k pi+pi/2 and the signed-envelope difference there equals -1/2. For paths the final phase is n pi/2+pi/4 and E_P=0. Hence for even n=2k its sign is (-1)^k, matching the last extremum, whereas for odd n=2k+1 it is (-1)^(k+1), opposite to the last extremum. Counting the complete arcs and the possible final partial arc gives

    # real roots of P_n in (-1,0)
         = ceil(n/2)-ceil(n/3),

    # real roots of C_n in (-1,0)
         = floor(n/2)-ceil(n/3) + [n=1 mod 4].

Here [condition] denotes 1 if true and 0 otherwise. For cycles, adding the single simple root below -1 exactly when n=2 mod 4, as proved in the original manuscript, gives a complete count of all nonzero real roots:

    # nonzero real roots of C_n
         = floor(n/2)-ceil(n/3)+[n=1 or 2 mod 4].

For any fixed subinterval inside (-1,0), the same crossing argument gives n times its theta-length divided by pi, plus O(1), roots. This is consistent with the real-segment limiting measure of Section 2.

## 4. Path outliers: precise logarithmic order

Now y>0. Let

    delta(y)=theta-pi/2=arcsin(y/(2sqrt d)),
    E_n(y)=y^2 exp(n h(y))/(2sqrt(1+v(y)^2)).

The path-root condition is cos(n theta+psi)=(-1)^(n+1) E_n. The envelope E_n is strictly increasing from zero to infinity. To see this, put z=1/y. Then

    v/y^2 = (1+z)(1+z+2z^2)/sqrt(3+4z+4z^2).

Both factors increase strictly with z>0: for the second factor the numerator of twice its logarithmic derivative, after multiplying positive denominators, is

    2(1+4z)(3+4z+4z^2)-(1+z+2z^2)(4+8z)
      = 2+20z+24z^2+16z^3 > 0.

Hence sqrt(1+v^2)/y^2 decreases strictly with y, and exp(n h) increases. The limits follow from v(0)=1 and v(y)=O(y^2) as y tends to infinity. There is a unique Y_n>0 with E_n(Y_n)=1, and all outlier roots satisfy y<=Y_n.

At small y, h(y)=y/2+O(y^2), delta(y)=y/2+O(y^2), psi(y)=pi/4+O(y). Comparing E_n at y=(log n)/n and y=10(log n)/n gives respectively a limit of zero and infinity, so Y_n=Theta((log n)/n). Its defining equation yields

    nY_n/2=2log n-2log log n-(5/2)log 2+o(1).                     (7)

Indeed nY_n^2=o(1), and nY_n/2=-2log Y_n+log(2sqrt(2))+o(1), which first gives Y_n~4log n/n and then the stated constant.

Use the actual shifted phase

    s=n delta(y)+psi(y)-pi/4,   S_n=n delta(Y_n)+psi(Y_n)-pi/4.

This is strictly increasing in y since delta'>0 and psi'>0 (the b>0 identity in Section 3 applies also for y>0). The path-root condition becomes

    W_n(s):=(-1)^(n+1) cos(n pi/2+pi/4+s)=E_n(y(s)),  0<s<=S_n.

Equation (7) gives S_n=2log n-2log log n-(5/2)log 2+o(1).

We bound the number of roots in this phase interval. Each full positive cosine lobe inside (0,S_n) contains at least two roots, since W_n=0 at the endpoints and W_n=1 at the center, while the envelope is strictly between zero and one there. Positive lobes have period 2pi. For the upper bound we prove that for s>=2 each lobe contains at most two roots counted with multiplicity. On each positive lobe, the second derivative of log W_n with respect to s is -sec^2(n pi/2+pi/4+s)<=-1.

The following uniform derivative estimate holds for 0<s<=S_n:

    (d^2/ds^2) log E_n(y(s)) = -2/s^2+O(1/n).                     (8)

To justify it without differentiating an uncontrolled asymptotic, let g_n be the inverse near zero of the smooth function delta(y)+(psi(y)-pi/4)/n. Its derivative at zero tends to 1/2, so on fixed small neighborhoods g_n is well-defined and has uniformly bounded derivatives of each fixed order (by the inverse function theorem and uniform positive derivative). Write g_n(u)=u b_n(u), with b_n positive and derivatives uniformly bounded, and b_n bounded away from zero. Since y(s)=g_n(s/n),

    log E_n(y(s)) =
        2log(s/n)+2log b_n(s/n)
        +n h(g_n(s/n))-log(2sqrt(1+v(g_n(s/n))^2)).

The smooth terms other than 2log(s/n) have second derivatives O(1/n) uniformly for s/n near zero by the chain rule, establishing (8). For s>=2, the second derivative of log W_n minus log E_n is thus at most -1+1/2+O(1/n)<0 for large n. Strict concavity permits at most two zeros, including multiplicity: three distinct zeros contradict the strict chord inequality, and any tangential zero has strictly negative second derivative and multiplicity two, excluding any other zero on that positive lobe (a zero elsewhere would force a positive chord region contradicting the maximum at tangency). For 0<=s<=2 the same smooth representation shows E_n(y(s)) and its first derivative are O(n^-2), uniformly, including s=0. The roots lie in small neighborhoods of the finitely many simple zeros of the shifted cosine on that fixed interval, and its derivative is bounded away from zero there, whereas the envelope derivative tends to zero. This supplies only O(1) roots. The endpoints of truncated lobes affect the count by O(1).

Consequently, if N_n counts path roots strictly below -1 with algebraic multiplicity, then

    N_n = S_n/pi+O(1)
        = (2/pi)(log n-log log n)+O(1).

There is also a root within O(1) in phase of S_n: choose the last positive maximum strictly before S_n (distance <=2pi). At the maximum W_n=1>E_n, while at its following zero or at S_n, whichever is first, W_n<=E_n. An actual root follows by continuity. Since the root with largest y is at most Y_n, its phase differs from S_n by O(1). The small-y expansion gives s=ny/2+o(1) uniformly in this phase range, and t(1+y)=1+2y+O(y^2). Thus if -T_n is the smallest real path root, then for all sufficiently large n

    n(T_n-1) = 4 S_n+O(1)
              = 8log n-8log log n+O(1).

Combined with the exact interior counts, the proportion of real zeros (with multiplicity including zero) tends to 1/2 for both paths and cycles; the extra path outliers are logarithmically many, while the extra cycle outliers number at most one.

## Scope

All claims here are companion theorems to the original path/cycle density refutation, not extra original-problem counts. The local dominant-eigenvalue method is a direct special-case proof of a standard Beraha–Kahane–Weiss type phenomenon. Scoped searches for earlier path/cycle domination limit loci, real-root counts and asymptotic results located standard recurrence literature and other families' limit curves, but no matching explicit theorem; priority remains provisional. Independent review of the algebraic locus, derivative certificate, local zero counts and outlier curvature is required.
