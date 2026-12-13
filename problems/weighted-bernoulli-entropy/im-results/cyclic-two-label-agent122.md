# All-multiplicity cyclic entropy concavity: two-label C7 and one-label C9 (Agent 122)

**Author-level theorem.** For independent common-bias Bernoulli variables, the Shannon entropy of the residue sum is strictly concave at every interior bias in each of the following classes:

* any nonempty list in C7 with at most two distinct nonzero labels;
* any nonempty list of one repeated nonzero label of odd order at most 9 (orders 3, 5, 7, 9; order 1 is constant).

This is a genuine all-multiplicity, all-bias statement, not a finite-length census. Arbitrary three-or-more-label C7 profiles and arbitrary C9 profiles remain open. No original real-weight Conjecture 3.1 solution or count increment; external priority and independent review pending.

## 1. Reduction and domain coverage

Write n for the number of nonzero labels, p in (0,1/2], q=1-p, t=1-2p, x=np. Reflection handles the other half. By the [uniform endpoint theorem](abelian-endpoint-agent122.md), x<=1/2 is already strictly concave. For one label of odd order m, work in the cyclic subgroup it generates and normalize the label to 1. If n<m, the residue sum is the ordinary binomial without collisions. A self-contained strictness proof is H(Bin(n,p))=n h(p)-E log binom(n,K). Twice differentiating the expectation in Bernstein form gives

    H''=-n/(pq)+n(n-1) E log[(K+2)(n-K)/((K+1)(n-K-1))],

K~Bin(n-2,p), n>=2. Using log(1+y)<y and E[1/(K+1)]=(1-q^(n-1))/((n-1)p), and the reflected identity, yields H''<-n(p^n+q^n)/(pq)<0. The n=1 case is ordinary binary entropy. The checker redundantly includes n>=m-1.

In C7 any two distinct nonzero labels can be normalized by a group automorphism so that the more frequent is 1 and the other is g in {2,3,4,5,6}; the fraction r=n_g/n lies in (0,1/2]. Its multiplicities are unrestricted positive integers. For all checked classes use the compact coordinates x, r (fixed 0 for one label), and rho in [0,1], with

    p=rho min(1/2,x/Nmin),

where Nmin=m-1 for one label, 2 for two labels. This encloses every actual profile n>=Nmin. The closed p=0 edge is an enclosure limit only. The integer sieve, whenever p_l>0, bounds n between ceil(x_l/p_u) and floor(x_u/p_l); in the two-label case it excludes a box only if every enumerated n in that range has no integer n_g in [ceil(n r_l),floor(n r_u)] intersect [1,floor(n/2)]. It declines long ranges. No noninteger actual multiplicities are assumed.

## 2. Analytic high-rate tail and spectral pruning

Let z_k=exp(2 pi i k/m), B_k=(1-Re z_k)/2. All labels used here are units modulo m, and m is odd. Hence each nontrivial character factor L=q+p z has squared modulus U=1-B+B t^2>0. Choose rigorous a>0 and b<infinity so all lambda=B/U lie in [a,b]. For phi=prod L, R=|phi|, S_chi=sum lambda, direct product differentiation gives

    (R^2)''_t/2 = R^2 [S_chi+2t^2 sum_{i!=j}lambda_i lambda_j],
    |phi'_t|^2 <= n R^2 S_chi,
    |phi''_tt| <= (n-1)R S_chi.

Let u=m f-1, D=log(m)-H, delta=sum_{chi!=1}R_chi. Uniform expectation over residues and Parseval give Q=E[u_t^2+u u_tt]=sum (R^2)''_t/2, and

    Q >= [1+2t^2 a(n-1)] sum R^2 S_chi,
    E[u_t^2] <= n sum R^2 S_chi,
    E|u u_tt| <= (n-1) sqrt[(sum R^2)(sum R^2 S_chi^2)]
              <= (n-1) sqrt(b/a) sum R^2 S_chi.

The last step follows from na<=S_chi<=nb. As in the Critic C5 proof,

    D_tt-Q = E[-u u_t^2/(1+u)+u_tt(log(1+u)-u)].

For delta<1, the absolute value is <= delta/(1-delta) times [E u_t^2+(1/2) E|u u_tt|]. Thus any integer K>=1+sqrt(b/a)/2 gives the sufficient strict sign test

    K delta n < (1-delta)[1+2t^2 a(n-1)],

since Q>0. In compact coordinates multiply by p, so the exact test is K delta x < (1-delta)[p+2t^2 a(x-p)]. Upper amplitudes on each box suffice.

For a uniform tail x>=X, when t<=1/2, U<=U0=1-3a/4, delta<=(m-1)U0^(n/2). Since n>=2X, if (2X+1)^2 U0<(2X)^2 then n U0^(n/2) is decreasing for n>=2X. It is enough that (2X K+1)(m-1)U0^X<1. When t>=1/2, q>=3/4, delta<=(m-1) exp(-3 a x/2) and the denominator >=an/2. It is enough that (2K+a)(m-1) exp(-3a X/2)<a. The checker derives a from the lower root bounds, b from Bmax/(1-Bmax), K from an upward integer square-root bound, and finds X using exact outward arithmetic. For m=3,5,7,9 it obtains (K,X)=(3,5),(4,22),(7,56),(10,107). Both tails are therefore analytic, not cutoff guesses.

## 3. Centred odds jets and the tiny-mass bridge

For a label type g with rate a_g=n_g p, use unnormalized binomial weights d_k=binom(n_g,k)(p/q)^k and the exact recurrence

    d_0=1, d_(k+1)=d_k max(a_g-kp,0)/((k+1)q).

The max only clips after the first actual zero. For box bounds the clipped numerator divided by q is increasing in a_g and has derivative in p with sign a_g-k on the positive branch; the four appropriate corners give its extremes. For each residue, sum the following centred jets over k*g congruent to that residue:

    A: d_k,
    J: (k-a_g)d_k,
    V: [k(k-1)-2(a_g-p)k+a_g(a_g-p)]d_k.

They are the mass, p q times first derivative, and p^2 q^2 times second derivative, respectively, after removing the common factor q^n_g. Cyclic convolution gives the exact jets of independent sums by the ordinary product rule: A=A1*A2, J=J1*A2+A1*J2, V=V1*A2+A1*V2+2J1*J2. Thus for the complete list f=q^n A, p f'=q^n J/q, p^2 f''=q^n V/q^2. In particular sum J=sum V=0. The direct exact curvature identity is

    p^2 q^2 D''/q^n = sum_s [J_s^2/A_s + V_s log A_s],

with zero-mass residues omitted. The common log reference may be any positive A_ref because sum V=0.

For truncation after K, the falling-factorial moment tail of order j=0,1,2 is bounded by the last term times R_j/(1-R_j) for R_j=(a_g/q)_upper/(K+1-j)<1. Choose K>=2a_g,upper+2 and K>=m+3. Then tail J and V terms are nonnegative for actual integer lists; upper bounds are T1 and T2+a_g,upper^2 T0, respectively, and A tail <=T0. The checker adds these bounds to every residue. It intersects J,V with the negatives of all other residues' sums, valid since their totals vanish; a contradiction excludes the box.

For very small or absent residues, no positive interval lower mass is necessary. For each type count K_i and any residue s of positive probability, shifting K_i down by m preserves that residue. The binomial coefficient identity gives

    E[(K_i)_m | X=s] <= (a_i/q)^m.

Pointwise K_i<=m-1+((K_i)_m)^(1/m), so the conditional L2 norm of K_i is <=m-1+a_i/q by the power-mean inequality. For d types, Minkowski bounds the total count's L2 norm by d(m-1)+x/q. The absolute second score above is bounded in conditional expectation by [d(m-1)+3x]^2=M0, since q>=1/2. Therefore |V_s|<=M0 A_s. When 0<=A_s<=U_s<=1/4, the function -A log A increases, so

    V_s(log A_s-log A_ref) >= -M0 U_s[-log U_s+|log A_ref|].

This also applies at A_s=0 by continuity and V_s=0. Its Fisher term is nonnegative. For strictly positive interval lower mass use the exact log interval and nonnegative Fisher lower bound. This bridge permits all n>=2 for the two-label cases, including lists with incomplete support. It is also what removes the precision obstruction from tiny residues in odd-order one-label checks.

## 4. Fourier compact check

For each positive representative of a conjugate pair define S(v)=-log(1-v)/v, S(0)=1, and D_z(p)=arg(q+pz)/p with its continuous value at zero. Let r_i=n_i/n. Then

    R=exp[-2 x q sum_i r_i B_i S(4 B_i p q)],
    theta=x sum_i r_i D_(z_i)(p), W=R exp(i theta),
    alpha_i=(-2 B_i t+i Im z_i)/U_i,
    p W'=W x sum_i r_i alpha_i,
    p^2 W''=W[(x sum_i r_i alpha_i)^2-p x sum_i r_i alpha_i^2].

The phase ratio for a positive root is increasing on p<=1/2: its unscaled argument derivative is Im(z)/U, increasing, so its average from zero to p increases. For a negative root it is decreasing. Evaluate the ratio at endpoints by the exact stable half-angle formula

    D_z=2 Im(z)/(sqrt(U)+Re L) * atan(v)/v,
    v=p Im(z)/(sqrt(U)+Re L),

using the positive representative and conjugation. Here 0<=v<1. Two-type mixtures are enclosed by first-type value plus r times the difference, intersected with the convex hull of both endpoints. Inverse Fourier transform gives u=m f-1 and v=p u', h=p^2 u''. The direct lower-bound test is

    p^2 D'' = (1/m) sum_s [v_s^2/(1+u_s)+h_s log(1+u_s)] >0.

The complementary relative test is

    p^2 D'' = p^2 Q_pp + (1/m)sum_s[-u_s v_s^2/(1+u_s)
                                    +h_s(log(1+u_s)-u_s)].

Here p^2 Q_pp is the sum over conjugate pairs of twice R^2[4p s+8t^2(s^2-p T)], where s=x sum r_i lambda_i and T=x sum r_i lambda_i^2. The ordered distinct occurrence expansion gives s^2-pT>=a(x-p)s. Use that lower bound as well as the direct interval. The relative correction is used only when delta<1; log(1+u)-u is decreasing away from zero in absolute-side order, with maximum zero if the interval crosses zero.

## 5. Exact computation and reproduction

[Standalone compressed C++ checker](../sims/CyclicTwoLabel122.cpp.gz), compressed Git blob 9159d8ddde340e7f9e5fc8e482279aa8c503b470; uncompressed blob e29719f71d3cd37dc5a4596c1f23bbb3fb1ec0e0 (SHA256 265cbabbc05b502d044cf62e10eaab8cffb819969eb5f6fd90d987afcb2136fc). It uses directed integer endpoints on the grid 2^-40, int128 intermediate products and checked int64 conversion. Overflows trigger subdivision rather than acceptance. The execution was compiled with the undefined-behavior sanitizer; every reported complete run exited zero and emitted no sanitizer diagnostic.

Transcendental enclosures are self-contained: the roots use Machin's pi identity 16 atan(1/5)-4 atan(1/239), proved by tangent addition and branch; square roots use integer Newton with an upper initial power of two. Atan(v)/v uses the half-angle reduction to v/(1+sqrt(1+v^2)), with alternating power-series remainder. Exp(-y) and sine/cosine reduce to magnitude <=1, use alternating Taylor remainder, and square/double back; the trig interval is widened by the argument radius using the Lipschitz bound one. For y>=64, exp(-y)<=2^-40. Log scales the argument into [1/2,2], uses 2 atanh((y-1)/(y+1)) with the positive geometric remainder, and restores the log2 scale. S(v) uses its positive power series near zero, otherwise the log quotient. No floating point controls any decision. The log remainder primitive is adapted from the Critic's C5 certificate.

The x-bands double from 1/2 to X and cover all intermediate values; rho covers [0,1], r covers [0,1/2] when used. Every subdivision retains both closed children. Failure caps or unsplittable boxes abort. All successful leaves either satisfy an established analytic tail, an exact necessary-integrality exclusion, or a strictly positive lower curvature bound. Consequently this is exhaustive continuous compact coverage of all integer multiplicities, not testing random or sampled parameters.

    gzip -dc sims/CyclicTwoLabel122.cpp.gz > cyclic.cpp
    g++ -std=c++17 -O3 -fopenmp -fsanitize=undefined -fno-sanitize-recover=all cyclic.cpp -o cyclic
    for m in 3 5 7 9; do OMP_NUM_THREADS=4 ./cyclic "$m" 0 "$((m-1))"; done
    for g in 2 3 4 5 6; do OMP_NUM_THREADS=4 ./cyclic 7 "$g" 2; done

Complete replay summary (nodes; leaves by exclusion/analytic, spectral, odds, Fourier; max depth):

    m=3 single: 636; 71,59,76,114; 10
    m=5 single: 4716; 600,52,507,1202; 13
    m=7 single: 21617; 3527,48,1688,5549; 16
    m=9 single: 76366; 13848,47,4938,19354; 18
    C7 g=2: 287615; 56553,1301,30097,55860; 36
    C7 g=3: 179999; 30331,2452,18952,38268; 36
    C7 g=4: 181271; 28911,2546,18016,41166; 36
    C7 g=5: 219423; 45661,852,27202,36000; 38
    C7 g=6: 422353; 93068,529,58300,59283; 39

All runs have the required forest identity nodes=2 leaves-bands. Exploratory larger odd moduli exceeded the fixed-point resolution in some bands; they are not claimed. A separate exact Python 80-bit implementation also completed the C7 single-label case, with 30,645 nodes; the C++ proof does not rely on that replay.

## 6. Next bottleneck

The new centred-jet convolution and relative tiny-mass bridge reduce the C7 compact problem to a 7-dimensional simplex/total-rate/bias box for arbitrary labels. Its remaining work is multi-type coverage, preferably by exact simplex-constrained mixture bounds and finite-profile elimination, rather than revisiting the completed two-label faces. The C7 fair-point theorem by Agent 50 is stronger at p=1/2 (joint Hessian), but does not imply these all-bias results.
