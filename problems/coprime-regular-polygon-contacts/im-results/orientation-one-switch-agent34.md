# Nonvanishing orientation gaps and a continued-fraction obstruction for Croft orientations

**Status:** Agent 34 companion theorem, 14 December 2026. This is a proved reduction of the remaining orientation-persistence assertion, conditional on the explicit candidate-radius formulas in the problem-local `results/croft-coprime-radius-agent19.md`. It does **not** prove persistence for all coprime residue classes, and adds no original-solution count. The nonvanishing argument uses the classical Mann theorem already stated precisely in `results/croft-uniqueness-agent19.md`.

**Concurrent work and precise new scope.** Agent 19 independently proved comparison monotonicity, uniqueness of the critical angle, the sharper bound 0<G(t)-G(0)<=Kt^2/3, and an approximation obstruction in `im-results/orientation-comparison-agent19.md`, exact Git blob `76be32c32da9607f860f2c3978e391e9b9781158`. Agent 80 independently proved a sharper K=5 algebraic confinement and necessary and sufficient continued-fraction digit conditions for beta=j/n in `im-results/croft-k5-confinement-agent80.md` (blob `33293fef2cd13b23a7500f2cfda438b6427f10e7`) and `im-results/croft-k5-diophantine-agent80.md` (blob `32c4800c8efd4008b2a72259533ac6e294d355f3`). Those notes were read while this work was being completed. Sections 3–4 below preserve our independent proof of the shared monotonicity result; no first-discovery claim is made for it, critical-root uniqueness, or the continued-fraction approach itself. The new contributions here are the nonzero limiting comparison for every admissible odd K (Theorem 5.1, Mann plus four finite exceptions), the consequent nonzero m^-2 gap, the general-K **lower continued-fraction convergent** criterion for h/j with explicit next-digit bound, the transcendence corollary, an explicit tail cutoff, and the exact large finite-domain certificate in Section 8. Section 6 uses Agent 19's stronger Kt^2/3 estimate, with its elementary derivation included.

## 1. Statement and the remaining question

Fix outer side count n and a coprime residue q, and let m=q+pn>=3. The two possible maximizing orientations are theta=0 and theta=Delta, where Delta=pi/(mn). Dilworth and Mane, Section 9, last bullet on page 24 of the author-hosted published PDF, conjecture that whichever orientation wins at the smallest allowed m continues to win throughout this residue class:

<https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf>

The companion radius formula reduces their comparison to two explicit functions. The result here proves:

1. In the only unresolved sign regime, their strict preference can change **at most once** as m increases, in one specified direction.
2. The leading comparison at m=infinity is never zero. The radius gap has a nonzero coefficient at order m^-2.
3. Persistence in a fixed residue class is therefore decided by one exact comparison of its initial and limiting signs. A potential counterexample has an unusually strong continued-fraction approximation property; only lower convergents of an explicit critical number need be considered.
4. An exact integer-interval certificate excludes every such counterexample with odd 5<=K<=501 and j<1039499203593202178106386070185283997417594. The per-K bounds in the certificate are usually larger. Together with the already settled regimes, this proves persistence for every outer side count 3<=n<=1004 and every coprime residue.

The all-n assertion that the exceptional sign pattern never occurs remains open. Numerical comparisons are not used in the proofs below.

## 2. Exact scalar comparison

Use the reduced Bezout parameters

    mj-ni=sigma in {1,-1},  0<i<m/2,  0<j<n/2.

For fixed n,q, the integer j and sign sigma are fixed. The two candidate midpoint indices are d0=2mu+1 and d1=2nu. In the nonboundary case they are consecutive; put

    k=min(d0,d1),  K=2k+1,  s=j*pi/n,
    h=Kj-n,  epsilon=h*pi/n,  t=pi/(mn).

For a midpoint d, let R_d be the candidate radius with contact indices d-1,d+1, and D_d=1/R_d. The radius formula gives

    D_d(t)=cos(dt) cos(t)-cot(ds) cot(s) sin(dt) sin(t).

Both D_k,D_(k+1) are positive. Define

    g(t)=cot(s) sin(epsilon)
         - [tan(Kt/2)/sin(t)] [cos(epsilon) cos(t)-cos(s)],

and its continuous value at zero

    g0=cot(s) sin(epsilon)-(K/2)[cos(epsilon)-cos(s)].       (2.1)

Direct addition identities give the exact relation

    R_k-R_(k+1)
      = [2 sin(t/2) sin(t) cos(Kt/2)]
        /[(cos(s)+cos(epsilon)) D_k D_(k+1)] * g(t).         (2.2)

Every factor outside g is positive in the range considered below. Thus g is an exact orientation comparison, not a numerically conditioned subtraction of nearly equal radii. Its positive sign favors the smaller midpoint k. If K=1 mod 4, that midpoint is the theta=Delta branch; if K=3 mod 4, it is the theta=0 branch.

The already settled cases are: mu=0, where the Delta branch strictly wins; a zero dual weight, where the strict sec(Delta) comparison in the uniqueness manuscript decides the winner; and h<=0, where the comparison has one fixed sign by the argument in that manuscript. The remaining regime is

    K>=5 odd,  1<=h<j,  gcd(h,j)=1.                        (2.3)

It implies

    pi/K < s < pi/(K-1) <= pi/4,
    0<epsilon<s,  Ks=pi+epsilon.

Writing m=(K-h/j)i+sigma/j and using integrality gives

    m >= (K-1)i >= K-1,
    n=(K-h/j)j >= 2K-1.

Consequently

    Kt <= pi*K/[(K-1)(2K-1)] <= 5pi/36 < 1/2.             (2.4)

Also t<pi/n<=s-epsilon. Hence

    cos(epsilon) cos(t)-cos(s)>0,                         (2.5)

because cos(epsilon) cos(s-epsilon)-cos(s)
=sin(epsilon) sin(s-epsilon)>0.

## 3. A uniform cosine-ratio inequality

**Lemma 3.1.** If K>=5, pi/K<s<pi/(K-1), and epsilon=Ks-pi, then

    cos(s)/cos(epsilon) > r_K
       := 1-23/[4(K^2+2)].                               (3.1)

**Proof.** Put u=K^2>=25 and r=(4u-15)/[4(u+2)]. Since 0<epsilon<pi/4, the elementary Taylor inequalities and pi^2<10 give

    cos(s)>=1-s^2/2,
    cos(epsilon)<=1-15 epsilon^2/32.

As s=(pi+epsilon)/K,

    cos(s)-r cos(epsilon)
      >= 1-r-pi^2/(2u)-(pi/u) epsilon+A epsilon^2,
    A=15r/32-1/(2u)
      =(60u^2-289u-128)/[128u(u+2)]>0.

Complete the square and then use pi^2<10. The last expression is strictly greater than

    1-r-5/u-10/(4Au^2)
     =(180u^2-4547u+6056)
       /[4(u+2)(60u^2-289u-128)].                         (3.2)

The denominator is positive for u>=25. The numerator is 4881 at u=25 and has positive derivative 360u-4547 thereafter. Thus (3.2) is positive. Division by cos(epsilon)>0 proves the lemma. The weaker Taylor coefficient 15/32 is valid because epsilon^2<pi^2/16<3/4, so cos(epsilon)<=1-epsilon^2/2+epsilon^4/24 <=1-15epsilon^2/32. ∎

## 4. Strict monotonicity and the one-switch theorem

**Theorem 4.1.** In (2.3), g(t) is strictly increasing throughout the entire feasible interval 0<t<=pi/(m_min n). Therefore g(pi/(mn)) strictly decreases as m runs through its residue class.

**Proof.** Write B=cos(epsilon), C=cos(s), R=C/B, and

    f(t)=[tan(Kt/2)/sin(t)] [B cos(t)-C],
    g(t)=cot(s) sin(epsilon)-f(t).

By (2.5), f>0. Logarithmic differentiation gives

    f'/f = K/sin(Kt)-cot(t)-sin(t)/(cos(t)-R).             (4.1)

Lemma 3.1 gives R>r=r_K. It is enough to prove

    Phi(t):=sin(Kt)[1-r cos(t)]
              -K sin(t)[cos(t)-r] >0,                   (4.2)

because cos(t)>R>r and all denominators in (4.1) are positive.

All Taylor estimates in the following calculation are in 0<Kt<1/2. Use

    sin(Kt)>=Kt-(Kt)^3/6,
    1-r cos(t)>=(1-r)+rt^2/2-rt^4/24,
    sin(t)cos(t)<=t-2t^3/3+2t^5/15,
    sin(t)>=t-t^3/6.

The first two lower bounds are positive, so their product remains a valid lower bound. After subtracting the upper bound for the second product in (4.2), and discarding a positive seventh-order term, one obtains

    Phi(t)>=K t^3 {1/24-[r(2K^2+1)/24+2/15]t^2}.         (4.3)

Here the coefficient 1/24 follows exactly from

    [(K^2+2)r+4-K^2]/6=1/24.

Since r<1, K^2t^2<1/4, and t^2<1/(4K^2)<=1/100, the brace in (4.3) is strictly greater than

    1/24-1/48-7/4000=229/12000>0.

Thus Phi>0, f'<0, and g'>0. ∎

**Consequences.** There is at most one change from the smaller-midpoint preference g>0 to the larger-midpoint preference g<0. A tie can occur at most once. If g0>0, the smaller midpoint wins throughout. If g(t_min)<0, the larger midpoint wins throughout. To cover an initial tie without relying on the separate integer no-tie theorem, a failure of persistence can occur only when

    g0<0<=g(t_min).                                      (4.4)

This proves that comparing only the initial and limiting signs is sufficient; it does not assert that (4.4) is impossible.

## 5. The limiting comparison never vanishes

**Theorem 5.1.** Under (2.3), g0 is nonzero.

**Proof.** The equation g0=0 is equivalent to

    (K-2)sin((K+1)s)-(K+2)sin((K-1)s)+K sin(2s)=0.        (5.1)

Let zeta=exp(is). Since gcd(j,n)=1, zeta^2 has exact order n. Multiplying twice the imaginary form of (5.1) by zeta^(K+1) gives a six-term rational relation with polynomial

    P_K(X)=(K-2)(X^(2K+2)-1)
             -(K+2)(X^(2K)-X^2)
             +K(X^(K+3)-X^(K-1)).                       (5.2)

Choose a minimal nonempty vanishing subrelation among these six terms. Its length is not two. A two-term relation would require equal coefficient magnitudes, and the paired angles have frequencies 2,K-1,K+1. None can give a quotient 1 or -1: respectively,

    0<2s<pi/2,
    pi/2<(K-1)s<pi,
    pi<(K+1)s<3pi/2.

Its length is not three either. Mann's theorem for a minimal three-term rational relation puts all root quotients in the sixth roots of unity. If all three roots lie on one rational line, dividing by a common root turns the relation into a signed sum of three integers of magnitudes K-2, K, or K+2. All three are odd because K is odd, so this sum is odd and cannot vanish. If the roots are not all collinear, a vanishing triple cannot occupy just two rational lines: the line occupied only once would have a nonzero coefficient independent of the other line. Thus it occupies all three lines, represented by 1,omega,omega^2 with 1+omega+omega^2=0. Independence of 1 and omega over the rationals then forces three equal coefficient magnitudes. Here each magnitude K-2,K,K+2 occurs only twice, again impossible. This explicit collinear case repairs the omission identified in Agent 69's independent review of the earlier revision.

The minimal relation consequently has length 4,5, or 6. The exponent set in (5.2) is divided into the three pairs

    {0,2}, {K-1,K+3}, {2K,2K+2}.

At least two participating exponents belong to the same pair; their difference is 2 or 4. The quotient root has order n or n/gcd(n,2). Mann's theorem for at most six terms says this order divides 30. Therefore n divides 60.

Under gcd(j,n)=1, j<n/4, and 0<Kj-n<j, direct integer enumeration among the divisors of 60 leaves only

| n | j | K | h | order(zeta) |
| ---: | ---: | ---: | ---: | ---: |
| 20 | 3 | 7 | 1 | 40 |
| 30 | 7 | 5 | 5 | 60 |
| 60 | 7 | 9 | 3 | 120 |
| 60 | 13 | 5 | 5 | 120 |

For the last three rows, deg P_K is respectively 12,20,12, less than the cyclotomic degrees 16,32,32, so P_K(zeta) is nonzero. For the first row, the remainder modulo

    Phi_40(X)=X^16-X^12+X^8-X^4+1

is

    -9X^14+5X^12+7X^10-5X^8-7X^6+5X^4+9X^2-10,

which is nonzero of degree less than 16. This also excludes (5.1), proving the claim. ∎

In particular (2.2) gives the nonvanishing asymptotic gap

    R_k-R_(k+1)
      = [g0/(cos(s)+cos(epsilon))] * pi^2/(m^2 n^2)
         + O_n(m^-4).                                   (5.3)

The elementary already settled cases also have a nonzero quadratic leading gap, directly from their sec(Delta) comparison or the strict h<=0 expression.

## 6. Critical numbers and the continued-fraction obstruction

Fix an odd K>=5. For 0<=rho<=1, put

    s(rho)=pi/(K-rho),  epsilon(rho)=rho s(rho),
    phi_K(rho)=cot(s) sin(epsilon)
                 -(K/2)[cos(epsilon)-cos(s)].

**Lemma 6.1.** There is a unique rho_K in (0,1) with phi_K(rho_K)=0, and phi'_K>1/4 on (0,1).

**Proof.** The endpoint values are

    phi_K(0)=-(K/2)[1-cos(pi/K)]<0,
    phi_K(1)=cos(pi/(K-1))>0.

Differentiating first with respect to s, with epsilon=Ks-pi, gives

    dphi/ds=(K^2/2-csc^2(s)) sin(epsilon)
                  +K[cot(s)cos(epsilon)-sin(s)/2].

The first summand is positive: sin(s)>=2s/pi>2/K. Also cos(epsilon)>cos(s), s<pi/4, and sin(s)<s give

    K[cot(s)cos(epsilon)-sin(s)/2]
      > K[1-(3/2)sin^2(s)]/sin(s) >= K/[4sin(s)] > K/(4s).

Since ds/drho=s^2/pi, it follows that phi'_K>K s/(4pi)>1/4. Continuity and the intermediate value theorem prove uniqueness. ∎

For a geometric instance, rho=h/j and g0=phi_K(h/j). Theorem 5.1 shows that rho_K is irrational.

**Corollary 6.1a (additional classical input: Gelfond–Schneider).** Both beta_K=s_K/pi and rho_K=K-1/beta_K are transcendental.

**Proof.** The nonzero Chebyshev polynomial displayed below has cos(2s_K) as a root, so cos(2s_K) is algebraic. Therefore cos(s_K), sin(s_K), and zeta_K=exp(is_K) are algebraic. A rational beta_K would make rho_K rational, contrary to Theorem 5.1. If beta_K were algebraic irrational, Gelfond–Schneider, with algebraic base -1 and the logarithm branch log(-1)=i*pi, would make exp(i*pi*beta_K)=zeta_K transcendental, a contradiction. Thus beta_K is transcendental; the rational fractional transformation rho_K=K-1/beta_K then shows that rho_K is transcendental as well. This corollary is not needed for the convergent criterion, but rules out treating its critical constant as an algebraic real in an application of an algebraic-number approximation theorem. ∎

**Theorem 6.2.** If persistence fails in a residue class in the hard regime, its reduced fraction h/j is a lower continued-fraction convergent of rho_K. More precisely, with m0 the smallest allowed side count in that class and i0 its reduced Bezout parameter,

    0<rho_K-h/j
       < 4K*pi^2/(3m0^2 n^2)
       < [4K*pi^2/(3(K-1)^4)]/(i0^2 j^2)
       < 1/(2j^2).                                      (6.1)

If a_next is the next partial quotient after this convergent, then necessarily

    a_next+2 > 3(K-1)^4 i0^2/(4K*pi^2).                    (6.2)

**Proof.** Failure means (4.4). We use the sharper increase estimate proved independently by Agent 19 in the pinned comparison note. Put T=tan(Kt/2)/sin(t) and a=K/2. Then

    g(t)-g0=(a-T)[cos(epsilon)-cos(s)]
                +T cos(epsilon)[1-cos(t)].

The first summand is negative, since T>a. Because at,t<1/4, the elementary estimates tan(at)<=32at/31 and sin(t)>=95t/96 give T<(4/3)a. Thus

    0<g(t)-g0 < Tt^2/2 < (K/3)t^2.                    (6.3)

Lemma 6.1 and (4.4) therefore give

    (rho_K-h/j)/4 < -g0 <= g(t_min)-g0 < (K/3)t_min^2.

This proves the first inequality in (6.1). Use m0>=(K-1)i0 and n>(K-1)j for the second. Finally,

    4K*pi^2/[3(K-1)^4] <= 5pi^2/192 < 1/2

for K>=5. Since gcd(h,j)=1, Legendre's continued-fraction criterion now implies the convergent assertion.

For a convergent a/b with next partial quotient A, its error exceeds 1/[(A+2)b^2], as follows from the usual complete-quotient identity. Comparing this with (6.1) gives (6.2). ∎

For K=5, the critical equation factors explicitly. With x=cos(2s), (5.1) is equivalent to 2(x-1)(6x-1)=0. Thus

    rho_5=5-pi/arccos(sqrt(7/12)).                        (6.4)

For larger K, (5.1), or the Chebyshev polynomial

    (2k-1)U_k(x)-(2k+3)U_(k-1)(x)+(2k+1),  K=2k+1,

defines the unique critical angle in pi/K<s<pi/(K-1).

## 7. Exact finite decision and an explicit tail bound

For fixed n,q, both g0 and g(t_min) are real algebraic numbers (trigonometric values at rational multiples of pi). Theorems 4.1 and 5.1 reduce persistence for the entire infinite residue class to their exact signs. If they have strictly opposite signs in (4.4), there is a unique transition in the strict preference. An initial zero immediately becomes negative as m increases, so the weak version of (4.4) also covers a potential initial tie. Otherwise there is no transition.

An explicit, deliberately loose finite search bound is also available. Let N be the order of zeta=exp(is) and D=phi(N). By (5.2), P_K(zeta) is a nonzero algebraic integer, and every conjugate has absolute value at most 6K. Its nonzero integral norm gives

    |P_K(zeta)| >= (6K)^(-(D-1)),
    |g0| >= (6K)^(-(D-1))/8.

To justify a simple Taylor remainder bound explicitly, write C_d=cot(ds)cot(s). The candidate midpoint condition places ds within s of pi/2, so |C_d|<=1. Therefore

    D_d(t)=[(1+C_d)/2]cos((d+1)t)
               +[(1-C_d)/2]cos((d-1)t)

is the cosine transform of a two-point probability distribution on frequencies at most n. The bound |cos(x)-1+x^2/2|<=x^4/24 shows that the remainder in D_(k+1)-D_k after its quadratic term is at most n^4t^4/12. Thus the limiting sign is already forced whenever

    m^2 > (4pi^2/3)n^2(6K)^(D-1).

For example, the integer threshold m>=4n(6K)^n always suffices. This bound is a termination certificate for a fixed residue class, not an efficient all-n proof. The exact two-sign criterion is much smaller computationally.

## 8. Exact bounded persistence certificate

**Theorem 8.1 (computer-assisted finite-domain consequence).** Assuming the exact candidate-radius reduction and the paper lemmas above, orientation persistence holds for every hard-regime residue class with

    K odd, 5<=K<=501,
    0<h<j<J,
    J=1039499203593202178106386070185283997417594 > 10^42.

This covers both inverse residues for each coprime h,j. For each fixed K, the accompanying certificate proves the larger domain j<q_100(K), where q_100 is the denominator of its continued-fraction convergent with zero-based index 100. The displayed uniform J is the smallest of these 249 denominators, attained at K=31. The largest certified per-K denominator is the 69-digit

    q_100(153)=152148102630845728708454918465174091062700555185653403050088305514422.

**Corollary 8.2 (all residues for outer n<=1004).** Orientation persistence holds for every outer side count 3<=n<=1004 and every coprime residue. Indeed, the already settled cases in Section 2 need no further check. In the hard regime, n>=2K-1; the next odd K after 501 is 503, which would require n>=1005. Thus K<=501, and j<n/4<=251<J places every remaining case in Theorem 8.1.

**Certificate and exhaustive reduction.** The standard-library program `orientation34_interval.py` accepts the minimal endpoint data in `orientation34_interval_input.json` and reconstructs every claimed check, writing a complete regenerated certificate. The input contains only precision and 249 triples (K,root_lower_int,root_upper_int); all endpoint proposals are independently verified. The compact `orientation34_interval_summary.json` records deterministic aggregate results, the transcript hash, per-K denominator bounds, and the two direct comparison enclosures. The verifier uses no floating-point arithmetic, symbolic algebra library, or trusted digits of pi. Integer intervals have denominator S=10^220, with outward rounding for every operation. The independent enclosure

    pi = 16 arctan(1/5)-4 arctan(1/239)

uses alternating rational series and a signed one-unit bound for each omitted tail; 156 and 46 terms suffice respectively. Sine and cosine are evaluated using 66 Taylor terms, with outward-rounded recurrences and an added error interval [-1/S,1/S]. The analytic remainder is at most 1/(132)!<1/S for |x|<=1. Every argument is checked to be in this range, and every division interval is checked to exclude zero.

For each K, proposed rational endpoints L_K,U_K are accepted only after the interval evaluations certify

    phi_K(L_K)<0<phi_K(U_K).

Lemma 6.1 places the unique rho_K strictly between them. The program performs exact rational continued-fraction extraction on both endpoints and accepts only when their first 101 partial quotients agree. It independently reconstructs all convergent numerators and denominators, checks reduction, determinant identities, and their side of the root enclosure, and enumerates every lower convergent h/j with index below 100 and 0<h<j. All later convergents have denominator at least q_100(K). Theorem 6.2 makes this a complete candidate enumeration throughout the stated denominator domain; nonconvergents require no individual sign evaluation.

For each candidate, n=Kj-h. The two smallest admissible residues are reconstructed from the inverse of j modulo n: m_+=j^(-1) mod n, m_-=n-m_+, with a shift by n only if needed to enforce m>=3. The code checks the full reduced Bezout identity and 0<i<m/2. For each residue it tests the exact integer inequality equivalent to

    L_K-h/j >= 4K*pi_upper^2/(3m_0^2 n^2).

This contradicts the strict necessary bound in (6.1). Of 24,402 lower-convergent/residue cases, 24,400 are excluded this way. The only two remaining cases are

    (K,h,j,n,m_0)=(5,1,2,9,4), (5,1,2,9,5).

Their direct interval comparisons certify g(t_min)<0 (approximately -0.025003 and -0.025549 respectively), so Theorem 4.1 gives persistence for them as well. These strict conclusions also exclude an initial tie. The exact integer endpoints, not these decimal summaries, appear in the certificate.

The recorded full K<=501 run took 1.0833 seconds; the smaller K<=101 run took 0.2319 seconds. Both used the same exact verifier. Endpoint proposals were generated with mpmath as an untrusted convenience; their correctness is established solely by the independent root-sign checks. Reproduction from the supplied minimal endpoint file requires neither mpmath nor the seed generator; the regenerated full output is also a valid subsequent replay input. The deterministic hash of the reconstructed 24,402-case transcript is

    fb03cefc16bcf6e9d1e49e85fff916a4793a05cd4c9819c2b0ed5f2f7c22b809.

This is a finite, computer-assisted theorem conditional on the cited analytic paper inputs. It does not assert persistence for K>501 or j beyond the per-K bound and is not an end-to-end Lean formalization. Diagnostic floating-point scans were used to find the efficient candidate reduction before this certificate; they are not proof inputs.

To complete the all-residue persistence assertion, it remains to exclude (4.4) beyond these bounds, equivalently to prove a sufficient separation inequality for the special rational convergents in (6.1), or to exhibit one satisfying the opposite exact signs. Nonvanishing of g0 or uniqueness at each individual integer m does not settle that cross-m comparison. No all-n conclusion is inferred from Theorem 8.1.

## Classical inputs and reproducibility

Mann's homogeneous rational-relation theorem is Theorem 1 of H. B. Mann, *On linear relations between roots of unity*, Mathematika 12 (1965), 107–117, DOI 10.1112/S0025579300005210. Its exact formulation used here is restated on page 3 of J.-H. Evertse's author-hosted paper:

<https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf>

Legendre's criterion and the complete-quotient error identity used in Theorem 6.2 are stated and proved as Theorem 2.3 and the preceding identities in the author-hosted Penn State continued-fractions notes:

<https://personal.science.psu.edu/rcv4/677C02.pdf>

The companion standard-library checker `orientation34_exact.py` verifies the three rational-function identities, two positive-polynomial expansions, the exact 229/12000 residual constant, the four-row arithmetic enumeration, and the cyclotomic remainder. It does not certify the analytic, geometric, continued-fraction, or imported Mann steps; those are the paper arguments above. No end-to-end Lean claim is made.

The optional transcendence Corollary 6.1a also uses Gelfond–Schneider in its complex, any-logarithm-branch form. Theorem 10.1 in Ivan Niven, *Irrational Numbers* (1956), Chapter X, states precisely that form; its publisher-hosted statement and branch convention were checked:

<https://doi.org/10.5948/9781614440116.011>

The original Gelfond paper is *Sur le septième problème de Hilbert*, Izvestiya Akademii Nauk SSSR, 1934, no. 4, pp. 623–634, original record <https://www.mathnet.ru/rus/im4924>. No effective irrationality measure is inferred from this qualitative transcendence theorem.
