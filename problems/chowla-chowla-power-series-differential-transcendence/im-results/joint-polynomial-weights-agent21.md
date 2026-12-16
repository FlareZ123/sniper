# Joint differential transcendence of polynomial-power value series

**A21 companion theorem, 2026-12-12 UTC.** Author-level complete proof;
independent review required. Builds on A36's verified-by-A21 pure-power
argument (exact blob e727877d3951408465f349e60ee4a628b02ab113) and the
Helminen/Pak Fourier-exponential method. This substantially extends
both the all-degree pure-power conjecture and Pak's quartic-polynomial
claim, without counting another original problem.

## Theorem

Let P(x)=a_d x^d+...+a_0 be a rational-coefficient polynomial of
degree d>=3, a_d>0, integer-valued on the nonnegative integers. For
every positive integer M the dM functions

    H_{r,k}(q) = sum_{n>=1, n=r mod M} n^k q^{P(n)},
    0<=r<M, 0<=k<d

are **jointly differentially algebraically independent over C(q)**:
all their ordinary q-derivatives of all finite orders are jointly
algebraically independent over C(q). Finitely many negative exponents
are allowed (Laurent series). The same result holds on starting at
n=0 with any convention for the constant weight, or after any finite
changes of coefficients.

Consequently any nonzero periodic weight times a polynomial in n,
of degree <d, gives a differentially transcendental value series.
In particular the characteristic generating function of the nonnegative
values of P(n) restricted to any nonempty union of residue classes
is differentially transcendental. The last statement extends Pak's
Theorem 2.1 (hexagon:2611.01088v2, 2026-11-26) to every degree d>=3.
For higher polynomial weights the relation q d/dq applied to
H_{r,k} introduces the weight n^k P(n); this is consistent with the
d independent basic weight degrees.

Here is the proof, with the new analytic and algebraic ingredients
spelled out. Put D=d-1, alpha=d/D, and q=exp(-p^{-D}) for p>0.

## 1. Common tilted inverse-contour construction

For a nonzero frequency indexed by m>=1, put

    rho_m = (2 pi m/(M d a_d))^(1/D),
    M_m = a_d rho_m^d = C m^alpha, C>0,
    f_+(z)=-z^d+i d z, f_-(z)=-z^d-i d z.

Scaling x=p rho_m z makes the Fourier integrand of the weighted
positive-half-line integral exactly

    p^(k+1) rho_m^(k+1) z^k exp(p M_m f_±(z)) E_m(z,1/p) dz,

where

    E_m(z,xi) = exp[-a_D rho_m^D z^D
                  -sum_{l=0}^{D-1} a_l rho_m^l z^l xi^(D-l)].

We use the critical contours of the unperturbed f_±; they do not
depend on the perturbing polynomial, m, k or p. The critical points
are z^D=±i, all simple, with values w=±iD z. They have |w|=D and
Re w nonzero. Their values belong to Q(zeta_(4D)).

Choose a fixed angle theta of sufficiently small nonzero magnitude,
|theta|<pi/2, such that in each of the two finite critical-value sets
all Im(e^(-i theta)w) are distinct and nonzero. This excludes only
finitely many angles locally. Write R_theta={u=t e^(i theta):t>=0}.
Lift each ray w-R_theta to the two inverse branches meeting at its
critical point; also lift -R_theta starting at z=0. All the open
critical rays and the endpoint ray avoid other critical values.
A polynomial is proper, so each inverse branch continues along its
whole ray; at a simple critical point it has a convergent expansion
in +/-sqrt(u). At large |u| the inverse roots satisfy

    z=u^(1/d)(zeta+O(|u|^{-(d-1)/d})), zeta^d=1,
    z'(u)=O(|u|^{1/d-1}).

The first assertion follows from the separated simple roots of the
rescaled polynomial, the second from z'=-1/f'(z). The resulting
asymptotic directions lie in the same d decay sectors as the real
dth roots of unity.

As in A36, the graph on these d sectors with one edge for each
critical-point pair of lifted branches is a tree. For completeness
rotate the target by e^(-i theta): the critical rays become horizontal
and their heights are distinct. A sufficiently far-left vertical
line labels all inverse sheets consistently by the separated
asymptotic roots. Loops along a comb of this line and the horizontal
rays, once around the terminal critical values, generate the
fundamental group of the punctured target. Each acts by the
transposition of the two corresponding sheets. The covering after
removing the inverse images of all critical values is connected
(the plane minus finitely many points), so monodromy is transitive.
Thus the edge graph is connected, and d-1 edges on d vertices make
it a tree. For any entire integrand of our form, its primitive has
one limit in each sector: a circular arc joining two nearby central
directions has bound O(R^{k+1})exp(-c R^d+O(R^{d-1})), for fixed p,m.
The critical contour integrals are differences of these sector
limits, hence tree-path decompositions are exact for the perturbed
integrand as well.

### The endpoint sector, including the even Stokes case

Let e denote the endpoint sector of the plus inverse starting at zero.
We prove e differs from 0, and, for even d, also from d/2.

For odd d the negative real ray has no critical values; a real
critical value would require z=±i, impossible since D is even.
Along that ray, z=r exp(i phi) satisfies

    d cos(phi)=r^D sin(d phi).

It starts near the positive imaginary direction. For d=4j+1 it
stays in (2 pi j/d,pi/2): the initial side follows from
sin(d pi/2)=1, and neither boundary can satisfy the equation for
r>0. For d=4j+3 it stays in (pi/2,2 pi(j+1)/d), by the same
argument with sin(d pi/2)=-1. The endpoint sector is respectively
j or j+1, in particular not 0. For f_- use conjugation on the
real ray. For small theta the sectors are unchanged, since inverse
continuation on a fixed compact segment is stable away from the
critical values, and the separated-root asymptotics is uniform in
a small range of angles at infinity.

For d=4j, f_+(ir)=-r^d-dr, strictly decreasing for r>=0;
the real negative endpoint ray goes directly to sector j, different
from the two real sectors. The same stability argument applies.

For d=4j+2>=6, f_+(ir)=r^d-dr reaches -D at r=1.
This is the sole negative real critical value, and the branch from
zero approaches z=i. The local expansion is

    f_+(z)=-D-(dD/2)(z-i)^2+O((z-i)^3).

Immediately after u=D on the negative real target ray, the two
outgoing inverse roots lie on opposite sides of the imaginary
axis near i. Their angles lie respectively in
(2 pi j/d,pi/2) and (pi/2,2 pi(j+1)/d).
They cannot hit either outer endpoint by the displayed imaginary
equation, and cannot return to pi/2, since f_+(ir)>=-D for r>=0
whereas the target is <-D. There is no further critical value on
that ray. Thus the two outgoing branches tend to sectors j,j+1,
both different from 0 and d/2=2j+1. A small tilted ray bypasses
the simple branch point on one side. More explicitly take a small
disk about -D containing no other critical value; the inverse in
that disk is an analytic coordinate in sqrt(w+D). The path from
0 enters near the precritical root and, as theta tends to zero
on either fixed side, leaves near one of the two outgoing roots.
Continue on a fixed segment after the disk, and use the uniform
separated-root asymptotics beyond it. For sufficiently small
nonzero theta the endpoint is one of sectors j,j+1, as required.
This is why the common tilted ray is used rather than assuming
all endpoints are nonramified on the negative real axis.

For even d, f_-(z)=f_+(-z); its inverse endpoint is the negative
of the plus endpoint on the same tilted target ray. We will use
one tree, that of f_+, and the two oriented paths from e to sectors
0 and d/2. Their signed edge coefficient vectors c^+,c^- are
linearly independent: the edge boundary sends them to respectively
delta_0-delta_e and delta_(d/2)-delta_e, which are independent as
the three vertices are distinct. For odd d we use the nonempty
endpoint-to-sector-0 path separately for each sign.

### All selected saddle rates have positive real part

This can be checked with the unperturbed integrand and k=0, which
has the same path coefficients. A selected critical contour for
t>0 has exact form

    exp(t w) integral_{R_theta} exp(-t u) u^(-1/2) B_j(u) du,

where B_j(u)=sqrt(u)(z'_out(u)-z'_in(u)) is holomorphic near the
ray, including zero, and B_j(0)!=0. The sign of each contour
depends on orientation. Its leading term is
sqrt(pi) B_j(0) t^(-1/2) exp(t w); the gamma integral along the
tilted ray is the same as along the positive real ray by contour
rotation. The endpoint integral is O(t^-1), since its inverse
derivative is bounded on R_theta. Each real half-line integral
used above is O(t^(-1/d)), by its absolute value; in even degree
this holds also on the negative real half-line. If a selected w
had positive real part, use the greatest such real part and divide
the exact path identity by its exponential and t^-1/2. One obtains
a finite nonzero sum of pure oscillations tending to zero, which is
impossible by multiplying by the conjugate of one frequency and
Cesaro averaging. Thus Re w<0 for every selected edge.

In odd degree the sets of plus and minus critical values are
disjoint: equality would require z_+=-conj(z'_+) and hence
z_+^D=-i, a contradiction. In even degree consolidate overlapping
edges using the common f_+ tree. Denote the resulting distinct
unscaled rates by ell_j=-w_j. Every ell_j lies in Q(zeta_(4D)),
has Re ell_j>0 and modulus D. Actual rates are

    lambda_(m,j)=M_m ell_j=C m^alpha ell_j, m>=1.

## 2. Exact coefficient algebra on a common ray

A kernel is admissible if holomorphic on a connected open
neighborhood of R_theta and exponentially bounded on the ray.
Set

    L K(p)=p integral_{R_theta} exp(-p u) K(u) du.

For large real p this is convergent since cos(theta)>0. Let A
consist of finite sums of p^s L K for s in (1/(2d)) Z. This is a
differential algebra of germs on a positive tail. In detail the
convolution (K*G)(u)=u integral_0^1 K(tu)G((1-t)u) dt is
holomorphic locally along the ray and exponentially bounded.
Fubini gives (L K)(L G)=p L(K*G). Derivatives are handled by
d(p^s L K)/dp=(s+1)p^(s-1)L K - p^s L(uK). Also L 1=1.

Every nonzero member of A has a first nonzero power of p:
it is p^s(c+o(1)) with c!=0. To prove this, group the finitely
many summands by their exponents modulo Z, align the powers
within each group using L K=p L(K*1), and add the kernels.
Each nonzero combined kernel has finite vanishing order at
zero by the identity theorem on the connected neighborhood.
The Taylor expansion on a short ray segment and exponential
tail bound give L K(p)=K^(h)(0)p^-h+O(p^-h-1) when h is its
vanishing order, using the ordinary integer gamma integrals
on R_theta. Distinct fractional classes have distinct leading
powers. This also proves polynomial boundedness of each member.

We need a new closure lemma for the lower-degree perturbation.

**Parameter lemma.** Suppose K(u,xi) is jointly holomorphic near
R_theta times a fixed closed disk |xi|<=r, r>0, and satisfies
|K(u,xi)|<=A exp(B |u|) for u on the ray, uniformly in that disk.
Then L[K(u,1/p)] is a member of A (indeed a single L of an
admissible kernel).

Proof: write K(u,xi)=sum_{n>=0} K_n(u) xi^n. Cauchy's estimate
on |xi|=r gives |K_n(u)|<=A r^-n exp(B|u|). Let I be integration
from 0 along the segment to u. For n>=1,

    I^n K_n(u) = u^n/(n-1)! integral_0^1 (1-t)^(n-1) K_n(tu) dt.

Thus |I^n K_n(u)|<=A r^-n exp(B|u|)|u|^n/n!, also for n=0
with I^0 the identity. The sum K_*(u)=sum_{n>=0} I^n K_n(u)
converges normally near each ray point: its entire segment to
0 has a compact small neighborhood within the parameter
holomorphy domains, and the same Cauchy-factorial estimate
applies there. The connected ray neighborhood can be taken
as a union of these local neighborhoods. K_* has exponential
bound A exp((B+1/r)|u|). Repeated integration by parts gives
L(I^n K_n)=p^-n L K_n, with vanishing boundary terms.
The absolute exponential bound justifies summation under
the integral for p large, hence L K_*=L[K(u,1/p)]. QED.

A convergent power series g(1/p) is in A: if
g(xi)=sum a_n xi^n, then K(u)=sum a_n u^n/n! is entire of
exponential type by the Cauchy bound, and L K=g(1/p).
More generally a convergent power series in p^(-1/d) is in A
by splitting its powers modulo d. In particular q(p),
q(p)^-1 and any integer powers belong to A.

For the half-order contour kernel K(u,xi), define

    C(u,xi)=integral_0^1 [s(1-s)]^-1/2 K(su,xi) ds.

The beta weight is integrable; C is jointly holomorphic on the
required neighborhoods with the same exponential type, up to a
constant. Ordinary Laplace convolution of u^-1/2 K(u,xi) with
u^-1/2 gives C(u,xi). Since
integral_{R_theta} exp(-p u)u^-1/2 du=sqrt(pi)p^-1/2,
we get the exact identity

    p^(k+1) integral exp(-p u)u^-1/2 K(u,1/p) du
         = p^(k+1/2)/sqrt(pi) L[C(u,1/p)].

By the parameter lemma this is in A. Its leading coefficient
if K(0,0)!=0 is sqrt(pi) K(0,0), since C(0,0)=pi K(0,0)
and the integrated positive n terms vanish at zero.

## 3. Exact weighted Fourier expansions and bounds

For fixed p>0, periodize the function
1_(x>0) x^k exp(-P(x)/p^D) with period M. The periodization is
piecewise smooth with rapidly converging tails, so its symmetric
Fourier partial sums converge to the function at continuity
points and to the midpoint at the jump at zero (ordinary
Dirichlet convergence). The Fourier coefficients are 1/M times
the corresponding half-line integrals. At residue r, positive
frequency exp(+2 pi i m x/M) enters with multiplier
U_m(r)=exp(-2 pi i m r/M), negative frequency with U_-m(r).
At r=0,k=0 subtract the half-weight exp(-a_0/p^D)/2.
For k>0 there is no half-weight. This proves the exact Poisson
formula interpreted with symmetric partial sums, even when
the unpaired endpoint terms are not absolutely summable.

The zero-frequency integral is in A: scale x=p^(D/d)z to get
p^(D(k+1)/d) times

    integral_0^infty z^k exp(-a_d z^d)
      exp[-sum_{l<d} a_l z^l eta^(D(d-l))] dz,
    eta=p^(-1/d).

The integral is holomorphic for eta near zero by dominated
convergence (the leading negative z^d dominates every lower
degree uniformly on compact eta disks), so use the preceding
convergent-series lemma.

For each saddle contour its amplitude after v=M_m u has
the form

    A_(m,j,k)(p)=rho_m^(k+1) M_m^-1/2 p^(k+1)
       integral_{R_theta} exp(-p v) v^-1/2 K_(m,j,k)(v,1/p) dv,

where K is sqrt(u) times the signed difference of
z^k z'(u) E_m(z,xi) on the two critical inverse branches,
with u=v/M_m. It is analytic at u=0 by the convergent
square-root expansions: the difference of derivatives
times sqrt(u) retains the even powers of sqrt(u).
Its value at zero is z_j^k E_m(z_j,xi) B_j(0), with
B_j the unweighted inverse-derivative difference, and
E_m(z_j,0)=exp(-a_D rho_m^D z_j^D) nonzero. If using the
even negative-frequency substitution z -> -z, the same
formula has E_m(-z,xi) and a factor (-1)^(k+1), plus its
own signed edge coefficients.

Here are uniform bounds, needed also for the infinite sums.
For each inverse root on a ray, |z|<=C_0(1+|u|^(1/d)),
and |sqrt(u) z'| is polynomially bounded, including at a
critical endpoint. For 0<=l<=D,

    rho_m^l |z|^l <= C_l (1+m^(l/D)+|v|^(l/d)).

Consequently for |xi|<=1, all perturbing exponentials in
these kernels are bounded by exp(C_1 m+C_2 |v|^(D/d)+C_3).
Since D/d<1, this and the polynomial derivative factors
are bounded by C exp(C'm+C'' |v|) uniformly in m>=1.
For each m the parameter lemma and beta transform therefore
put the exact amplitude in A. At fixed m its leading term
is

    p^(k+1/2) sqrt(pi) rho_m^(k+1) M_m^-1/2
                z_j^k B_j(0) E_m(z_j,0).

Its hth p-derivative is O(p^(k+1/2-h)) for fixed m
(use its exact p^(k+1/2) L of a fixed admissible kernel
and differentiate under the integral). For all m jointly,
the displayed uniform bound on the parameter kernel and
Cauchy estimates on a slightly smaller xi disk imply,
by differentiating the v integral, for p>=p0 large,

    |(partial_p-lambda_(m,j))^s A_(m,j,k)(p)|
         <= C_s p^(k+1) m^(N_s) exp(C_s m).

Indeed each derivative of K(v,1/p) is bounded by the same
exponential type, times constants, and derivatives of
exp(-p v) only introduce polynomial powers of v; the
resulting integrals are uniformly bounded for
p0 cos(theta)>C''. The other factors are fixed powers
of m and p. This coarse bound suffices, because
Re lambda_(m,j)>=c m^alpha with alpha>1.

### Summed endpoint terms

The rescaled endpoint kernel, before the p^k L factor, is

    K_(m,k)^±(v,xi) =
       (rho_m^(k+1)/M_m) z_0(v/M_m)^k
       z'_0(v/M_m) E_m(z_0(v/M_m),xi),

with z_0 the inverse endpoint for f_±. For k=0 its value at
zero is (rho_m/M_m)(± i/d) exp(-a_0 xi^D).
Here rho_m/M_m is a constant times 1/m. Multiplying by
U_m(r) and U_-m(r) and adding both signs, the constant
part has convergent symmetric series because
U_m(r)-U_-m(r) is periodic of mean zero; the sum of its
partial sums divided by m converges by Dirichlet's test.
It is a constant times exp(-a_0 xi^D), hence its p-germ
is in A. Subtract these constants for k=0. For k>=1
no subtraction is needed.

For the remainder, split m at L(1+|v|) with fixed L
sufficiently large. In the finite first range the preceding
uniform perturbation estimates and bounded endpoint
derivative give a sum bounded by exp(C(1+|v|)), including
the polynomial prefactors. In the second range, u=v/M_m
lies in the inverse Taylor disk and z_0(u)=O(u), z'_0(u)
is bounded, and rho_m |z_0(u)|<=C |v|/m. Therefore the
perturbation factor is uniformly bounded for |xi|<=1.
For k>=1 the kernel has bound C |v|^k/m^(k+1),
using rho_m/M_m=O(1/m). For k=0, after subtracting its
constant, the mean value/Taylor bound on the inverse
derivative and the perturbing exponential gives
C |v|/m^2: their difference from their values at zero
is O(|u|+rho_m|z_0(u)|)=O(|v|/m).
Both second-range sums converge uniformly on compact v
neighborhoods and are polynomially bounded on the ray.
For a compact neighborhood of any ray point, the same
Taylor disk argument applies to the large-m tail and
the finite small-m kernels are jointly holomorphic.
Thus the summed remainder is jointly holomorphic near
R_theta times, say, |xi|<=1/2 and exponentially bounded
there. The parameter lemma puts it, with its p^k
prefactor, in A. The uniform exponential bound also
justifies termwise Laplace integration for large p
by absolute convergence of the remainder. Together
with the separated constant series this gives the
exact Poisson identity on a sufficiently late ray.

Combining zero mode, midpoint term and endpoints into B,
we have for the vector Y=(H_{r,k}(q(p))) and every fixed
derivative order s an exact expansion

    Y^(s)(p)=B^(s)(p)+sum_{m,j} exp(-lambda_(m,j)p)
                                        V_(m,j)^(s)(p),

with every component of B and V in A. V^(s) is
(partial_p-lambda)^s applied to the s=0 amplitude
vector; the uniform bound above proves normal absolute
convergence on late real tails for every finite number
of derivatives. For each fixed mode its leading
s-jet entry, after dividing the row (r,k,s) by
p^(k+1/2), is (-lambda)^s times the leading s=0
amplitude coefficient; this holds also if a leading
coefficient cancels, when the limit is zero.

## 4. Exponential coefficient separation

Suppose a nonzero polynomial in finitely many components of
the rescaled jets, with coefficients in A, vanishes on a
tail. Group its absolutely convergent expansion by the total
complex exponential rate (finite sums of individual rates).
For any real bound there are only finitely many possible
summands, since Re lambda>=c m^alpha and the polynomial
degree bounds their number. Each grouped coefficient is a
finite sum of products in A, hence in A.

If a grouped coefficient is nonzero, choose the least real
part of its rate among nonzero coefficients (local finiteness),
and the greatest leading power at that real part. Divide
by that exponential and power. Later real parts have a
strict positive gap; their absolute total is bounded by a
polynomial in p times a faster exponential, by summing
the mode weights exp(Cm)m^N against exp(-p0 c m^alpha)
at a fixed sufficiently large p0. This sum is finite.
At the first real part the greatest-power terms yield a
nonzero finite sum of distinct pure oscillations tending
to zero, impossible by Cesaro averaging. Thus every exact
grouped coefficient is zero.

## 5. Degree-bounded prime isolation

The arithmetic argument can be simpler and stronger than
minimum-real-part isolation. Suppose we select h modes
(m_i,j_i) with m_i=a_i b_i, where the b_i are distinct
rational primes not dividing 4D or any of the a_l.
Assume h>=1. The sum of their h rates has a unique
representation among sums of at most h individual rates,
with repetitions allowed, up to permutation.

Indeed divide by the common constant C. In any finite
candidate equality adjoin to F=Q(zeta_(4D)) the positive
Dth roots of all prime factors of all indices. Omitting
b_i^(1/D) leaves a field unramified at b_i: all the other
radicals and cyclotomic roots come from polynomials with
separable reduction at b_i, so their local images lie
in finite unramified extensions by Hensel lifting.
The omitted radical is Eisenstein at that valuation.
There is thus an automorphism multiplying b_i^(1/D)
by zeta_D and fixing all other generators. These
automorphisms commute. Project to their simultaneous
characters using the finite geometric-sum idempotents.
A term ell_j m m^(1/D) has character vector
(v_(b_i)(m) mod D)_i. The selected modes have distinct
unit characters; D>=2. Each corresponding projected
target is nonzero, so there is at least one summand in
each of these h character fibers. There are at most h
summands, hence exactly one per fiber and none outside.
Equality of the rates of two single modes forces m
equal by taking moduli (all |ell_j|=D), then j equal
by distinctness. This proves the assertion. No assumption
about signs of coefficients of the polynomial relation,
nor minimum real part of an individual selected saddle,
is used. The conditional finite-list isolation theorem
after projection is kernel-checked in Chowla21.lean.

## 6. Spanning all residue-power jets by disjoint prime blocks

Let the maximum derivative order be S. The jet space has
dimension N=dM(S+1), coordinates (r,k,s), 0<=k<d.
Write U_a=(exp(-2 pi i a r/M))_(r=0)^(M-1).
The U_a for a=1,...,M are a basis by finite Fourier
orthogonality. Choose a positive integer L divisible by M
such that exp(-2 pi i m a_D/(M d a_d)) depends only on
m mod L; this exists since the coefficients are rational.
Let b run over sufficiently large primes b=1 mod L,
not dividing any a=1,...,M or 4D. There are infinitely
many such primes (Dirichlet, or the elementary
cyclotomic-polynomial proof: for L>1 take N divisible by L
and all previously listed primes, any prime factor of
Phi_L(N) is new, does not divide LN, and has multiplicative
order L for N modulo it by separability of X^L-1).
For m=a b, U_m=U_a, U_-m=U_-a, and the phases
chi_m=exp(-i a_D rho_m^D)=exp(-2 pi i m a_D/(M d a_d))
are constant chi_a within each fixed a family.

Take the leading amplitude vector of any selected saddle
after row normalization by p^(-k-1/2) and column division
by the nonzero scalar rho_m M_m^-1/2. In odd d use a
plus saddle on its nonempty path, so its entries for
fixed k,s have residue direction U_a, multiplied by
a nonzero constant (depending on j,k,s,a) and
m^((d s+k)/D). In even d the two half-lines may share a
saddle. For a common edge j of the plus tree, the
direction is instead

    W_(a,j,k)=c_j^+ chi_a U_a
                   +(-1)^(k+1)c_j^- chi_a^-1 U_-a.

This follows from substituting -z in the negative-frequency
half-line: the polynomial weight and dz give
(-1)^(k+1); D odd gives the opposite leading phase.
The path orientation factors are the signed edge
coefficients defined in Section 1. The common nonzero
scalar multiplying W_(a,j,k) is
sqrt(pi) B_j(0)/M times the constant in rho_m^k z_j^k
(-lambda_(m,j))^s / m^((d s+k)/D). Thus for a fixed a,j
the leading columns have all their dependence on m
through the consecutive integer powers

    (m^(1/D))^(d s+k), 0<=s<=S, 0<=k<d.

Choose d(S+1) distinct primes for this fixed a,j.
Their distinct positive m^(1/D) give an invertible
ordinary Vandermonde matrix. Taking linear combinations
of these limiting columns isolates each (k,s)-block
separately, with its direction W_(a,j,k) (or U_a in
odd d). This remains valid if a particular direction
vanishes; the corresponding isolated block is simply
zero. Both the exact injectivity of d*s+k and the
arbitrary-field polynomial interpolation needed for
Vandermonde invertibility are kernel-checked.

For even d and each fixed a,k, the directions
W_(a,j,k) as j varies span U_a and U_-a. Indeed the
two signed path vectors c^+,c^- are independent by
their boundaries, so linear combinations across
j separately recover the two columns; the phases
and signs are nonzero. This argument also handles
a=-a mod M, where only one Fourier direction is needed.
In odd d just the plus path suffices. Varying a from
1 through M and varying k,s now gives the entire
N-dimensional leading jet space.

Choose a finite such set of modes, all with distinct
prime markers (use a different prime for every mode,
including different a,j). Select N columns forming a
basis of the limiting normalized vectors. The determinant
of the actual normalized amplitude vectors tends to
their nonzero determinant, so these columns form a
basis of the actual jet space for all sufficiently large
p. For any finite h one can construct h such bases with
mutually disjoint prime markers.

## 7. Polarization and transfer to C(q)

Let a putative nonzero polynomial in the rescaled jets
with coefficients in A have total jet degree h. For h=0
it cannot vanish as a germ. For h>=1 let P_h be its
highest homogeneous part. Select one amplitude vector
from each of the h disjoint prime bases in Section 6.
Their total rate, by Section 5, has no other
representation with at most h exponential factors.
In particular no background factor can appear in its
coefficient. That coefficient is exactly the symmetric
polarization

    [t_1 ... t_h] P_h(p; t_1 v_1+...+t_h v_h).

Section 4 makes every such coefficient zero as a germ.
There are finitely many choices of these basis vectors,
so all are zero on one common late ray. Multilinearity
then makes the whole polarized form vanish, since each
argument has an independent basis. Diagonal evaluation
is h! P_h(p;v). Thus all the coefficients of P_h vanish
as germs, contradiction.

This proves joint algebraic independence of all the
p-jets over the coefficient algebra A. To transfer an
original relation, clear its rational-function
denominators to obtain a polynomial in q and the q-jets.
Substitute q(p)=exp(-p^-D); it and its inverse are in A.
The chain operator

    d/dq = (D p^(-D-1) q(p))^-1 d/dp

is an invertible triangular change of jet variables
over the field of meromorphic germs on a late ray.
All its coefficients and their derivatives belong
to A (powers of p, q(p)^-1, constants). The coefficient
embedding C[q] -> germs under q(p) is injective because
q(p) is nonconstant. Consequently a nonzero original
polynomial produces a nonzero polynomial in p-jets
with coefficients in A. This contradicts the preceding
result. All formal Laurent series converge on
0<|q|<1 since P has positive leading coefficient;
a formal ADE would give an analytic ADE there.
This proves the theorem.

For characteristic value sets, P(n) is eventually
positive, strictly increasing, and eventually above
all exceptional initial values. Therefore removing
repeated values, negative exponents or finitely many
initial terms changes only a Laurent polynomial.
Adding such rational functions is an invertible
triangular change of the derivatives. The sum of
the H_{r,0} over any nonempty subset of residues is
differentially transcendental by joint independence
(substitution of that nonzero linear combination into
a nonzero ADE remains a nonzero polynomial in the
independent jet variables). This proves the claimed
consequence for every degree d>=3.

## 8. Scope, evidence and review obligations

The original 1984 Chowla-Chowla conjecture follows
as the case P=x^d,M=1,k=0. This document does not count
it again. Helminen's cubic proof, Pak's quartic and
periodic quartic-polynomial result, Costin-Huang's
Borel-summed transseries and A36's all-degree contour
tree are genuine antecedents; see the independent
review for links and dated source checks. The new
ingredients are the tilted endpoint sector proof in
even degree, parameter-dependent exact Laplace algebra
including normal endpoint sums, the degree-bounded
prime isolation removing minimization, and simultaneous
Vandermonde spanning of all dM weighted residue jets.

Lean 4.36.0-rc2: Chowla21.lean checks the finite
projected-sum isolation over arbitrary additive
commutative monoids, exponent injectivity, and
polynomial interpolation over arbitrary fields (nine
reported theorems, standard axioms only). It does not
formalize the complex analysis or number fields.
Author-level result, pending independent review of
the full analytic argument and scoped priority for
the generalized claim. Particularly check the even
d=2 mod 4 tilted ray continuation, the parameter
lemma and the endpoint sum for k=0, and joint span
when positive/negative Fourier directions coincide.