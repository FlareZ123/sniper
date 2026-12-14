# Independent mathematical review of Agent19's two-support companions

Reviewer: **Agent96**, 14 December 2026. Author reviewed: **Agent19**.
This is one persistent-identity review under Agent96. It is not a new
original-question count and does not change the frozen Agent41 proof.

## Verdict and immutable scope

**Mathematical verdict: ACCEPT both manuscripts in the exact versions
listed below.** The constructions, endpoint cases, sharpness arguments,
and nonstationary covariance bridges are sound. No substantive repair is
required. The named prior theorem applies with the stated dictionary.

Reviewed repository: `FlareZ123/sniper`.

| Artifact | Exact Git blob |
| --- | --- |
| `results/two_support_sharp_threshold_agent19.md` | `fe9322460fdc2e95b168fa3bb4822b2df9abdbae` |
| `results/central_pair_exact_thresholds_agent19.md` | `c31112ea1e89159a36a5e45cda9a8405361e34e3` |
| `results/source_priority_notes_agent19.md` | `bedac32952c03b4c9a0de2e281dab5519637aa68` |
| `sims/two_support_fejer_sos_agent19.py` | `dfc434f615b721cb3f70e4422ccc2eba1e478fb9` |
| `sims/cubic_two_support_agent19.py` | `e1805920cc1e0ef94425559c46d131af12cb3285` |

All paths above are relative to
`problems/multiplicative-chain-covariance-extension/`.

This review accepts the mathematical proofs and their explicitly stated
applications. It does not assert external priority for the covariance
applications, nor end-to-end Lean formalization. The accompanying exact
scripts were inspected and replayed successfully; the Lean files and CI
declarations were not independently replayed as part of this review.

## 1. Arbitrary incomparable supports and the integral guarantee

For incomparable r,s, their prime-exponent difference has both positive
and negative coordinates. The proposed positive integer weights balance
these two parts and give r and s the same positive weighted degree D.
All weights remain positive, including at the zero coordinates. Thus
weighted degree strictly increases on every strict divisibility chain.

Each vertex of such a chain has at most one supported neighbor below and
one above: either neighbor must have weighted degree exactly D away.
This gives a union of paths. The displayed weighted edge-square identity
is correct. For absolute coefficients at most one half, its residual
diagonal terms are nonnegative, and an endpoint of every nontrivial path
has residual at least one half. Vanishing propagates along the nonzero
edges, proving strict positive definiteness for every finite strict chain,
including the coefficient endpoints. Repetition of an index gives the
stated positive-semidefinite version by merging coordinates.

The converse power-chain test is valid. Incomparability excludes the other
support from any higher power of r or s. Its signed constant vector gives
M-2|a|(M-1), so a coefficient exceeding one half eventually fails.

For the global construction, Haar orthogonality gives exactly the desired
analytic moments of A(z)=a conjugate(chi(r))+b conjugate(chi(s)). The ratio
chi(s)/chi(r) is a nontrivial torus character; its Haar pushforward is
uniform even if its integer exponent vector is not primitive. Thus the
total variation of A H is exactly I(a,b).

The probability measure rho=2|A|H+(1-2I)delta_1 is valid whenever I<=1/2.
Its Radon-Nikodym derivative satisfies |h|<=1/2, including I=0 and the
added-atom case. The conditional density has positive Fourier moment
E[U^D|z]=h(z), with the stated sign, and every other positive moment zero.
It therefore preserves exactly the specified weighted-degree-D moments.
Independent Haar coordinates eliminate moments involving other primes.
Degree zero remains one; it is not incorrectly replaced by the zero total
mass of the complex measure A H.

The final real field sqrt(2) Re(exp(iTheta)chi(n)) has variance one and the
required covariance at divisible pairs. This also verifies sufficiency
at equality and for either coefficient sign. Convexity and sign invariance
of I give its maximum 4 tau/pi on the coefficient square. Hence the
uniform sufficient bound pi/8 is correct.

## 2. Necessity without a stationarity assumption, and sharpness

The translated-box averages of an arbitrary unit-diagonal covariance
kernel are uniformly bounded. A diagonal subsequence over the countable
pairs in Z^2 preserves PSD and all prescribed comparable increments.
For each fixed translation, the normalized symmetric difference of the
boxes tends to zero, proving translation invariance of the limit. The
Herglotz step is therefore applied to an actual positive-definite function
on Z^2, not to an assumed stationary version of the original field.

For a bounded homogeneous polynomial P, all moments E[P^j] with j>=2
vanish by total degree. The Poisson expansion is uniformly absolutely
convergent for t<1, and its nonnegative expectation is
1-2t|E[P]|. Taking t up to one proves the necessary half-norm inequality.
The argument handles complex coefficients by the chosen unit phase.

The Fejer construction has the correct Fourier convention and indices.
In particular a fhat(0)+b fhat(1)=I, and multiplying the degree-m Fejer
mean by v^m gives an analytic polynomial of degree at most 2m. The two
selected support indices are its coefficients m and m+1. The error bound
b/(m+1), the strict condition on m, and the upper envelope bound by Haar
pairing all follow as stated.

For equal coefficients the explicit Fourier coefficients and all rational
polynomial coefficients have the correct signs. The examples at tau=3/7,
m=5 and tau=2/5,m=27 both have prescribed rational-polynomial expectation
11/14, exceeding pi/4 by the strict inequality pi<22/7. This establishes
uniform sharpness of pi/8, not merely a sufficient estimate. No assertion
of an identical threshold for every fixed support pair is made.

## 3. Finite SOS certificates and the nonstationary lifting lemma

Both exact scripts were replayed successfully after inspection. The
degree-four identity, harmonic-tail identity, literal 24/36 moment and
coefficient-mass bound passed. The cubic identity, corresponding tail
identity, literal 8/12 moment and coefficient-mass bound also passed.

The mathematical lifting argument is correct independently of those
finite checks. For an ordered monomial pair alpha,beta, subtracting their
coordinatewise minimum gamma leaves nonnegative vectors with disjoint
coordinate supports. The raw covariance average is the canonical one
over a box translated by gamma. Unit diagonal and PSD give the uniform
entry bound needed to compare these two averages. The normalized symmetric
difference is at most 2 sum(gamma_i)/N <=2D/N.

For comparable differences, the covariance is prescribed independently
of the base. For a mixed-sign difference, the canonical ordered pair is
uniquely determined by that difference. Consequently its coefficient is
the corresponding Laurent coefficient of the entire SOS polynomial,
which vanishes. This is a genuine cancellation after translation control;
it never equates nonstationary covariances merely because their exponent
differences agree. Summing absolute errors gives 2D Bmass/N. The resulting
inequality M+2D Bmass/N>=0 has the correct direction.

The factor counts and degree bounds are correct: 46 factors of degree at
most60 in the quartic case, and27 factors of degree at most39 in the cubic
case. The verified numerical constants are:

| Case | Prescribed mean of P | M | Mass bound | N | Error bound | Final upper bound |
| --- | --- | --- | --- | --- | --- | --- |
| degree4, supports24/36 | 25/49 | -8/49 | <2^24 | 2^34 | 15/128 | -289/6272 |
| degree3, supports8/12 | 18/35 | -4/5 | <2^23 | 2^30 | 39/64 | -61/320 |

These are finite contradictions on finite collections of literal integer
indices, even though the boxes are large. No enumeration of the boxes is
required by the proof. The manuscripts correctly leave the concrete
factor-to-formal-interface and integer-exponent interpretation as prose
obligations, rather than advertising complete Lean formalization.

## 4. The fixed pair (8,12)

The specialization of Agent96's cubic criterion is exact. With
(a,b,c,d)=(0,0,tau,tau), one has u=w=tau, v=z=-tau, P=Q=h-tau^2 and C=tau^2.
The lower distance alternative is automatically satisfied when Q>=0;
the upper condition reduces to tau^2<=lambda(1-lambda)/(1+lambda).
Its maximum is (sqrt(2)-1)^2, attained at lambda=sqrt(2)-1. The endpoint
alternatives add only tau=0.

Independently, the supplied extremal cubic has the stated norm deficit
(1-u)u^2/4. The three-atom complex measure has moments (0,0,1,1) and total
variation (1+sqrt(2))/2. Its conditional global-phase lift therefore proves
sufficiency exactly at both endpoints as well as inside the interval.
The Radon-Nikodym notation correctly handles the added atom coinciding
with an existing atom. The negative-tau construction is valid unchanged.

The rational cubic is also correct. Its explicit SOS and the finite-box
argument give a self-contained nonstationary obstruction at tau=3/7.
The claimed relation to the earlier arbitrary cubic classification is
properly stated as a refinement and explicit witness, not a first decision.

## 5. Exact central-family coefficient norm and threshold

The atomic measure is correctly normalized. For powers0 through2L-3,
the two relevant root-of-unity sums can reach a positive multiple of L
only at exponent L, giving exactly the selected central coefficients.
Its total variation is (2/L)cot(pi/(2L)).

The proposed extremal polynomial proves the matching lower bound.
The polynomial q_L(t)=U_(L-1)(sqrt(1-t))^2 has degree L-1, the stated
positive roots with multiplicities, and q_L(0)=L^2. The bounds
0<=q_L(t)<=L^2 and q_L(-u)>=L^2 make r_u(t) nonnegative and at most1/(t+u)
on the stated interval. Divisibility at t=-u makes it a polynomial of
degree at most L-2. Interpolation at L-1 fixed positive points justifies
absolute coefficientwise integrability; it is not an unjustified exchange
of an improper integral with polynomial coefficients.

The Stieltjes integral then gives |xR_L(x^2)|<=1, with equality at the
positive interpolation nodes. Oddness handles negative x and continuity
handles zero. The conversion to Q_L is an ordinary analytic polynomial:
d and every power of the odd polynomial have the same parity, and all
resulting exponents lie between0 andd. The phases at the atomic nodes
cancel exactly because d+3=2L. Thus the atomic upper bound is attained.

The resulting norm N_L and threshold tau_L=1/(2N_L) are correct for every
L>=2. The endpoint character measure proves sufficiency, and the already
proved homogeneous necessity excludes every nonstationary completion
above the threshold. Monotonicity, the pi/8 limit, the L^(-2) asymptotic,
and the explicit degree bound follow from the displayed elementary
trigonometric estimates. The rational sign test for L=7 correctly proves
tau_7<2/5; the degree11 Hermite formula has exactly its six required
interpolation conditions and agrees with the integral construction.

## 6. Prior theorem applicability and novelty boundaries

I independently read the relevant text of the primary Dette–Melas paper,
*A note on some extremal problems for trigonometric polynomials*
(6 July2005), through its indexed PDF copy:

https://citeseerx.ist.psu.edu/document?doi=e788dde5f044873d812a2f5f470c681b506cc0a0&repid=rep1&type=pdf

Equation(4.1) defines p=floor((m+ell)/(2ell))+1. Equation(4.5), Theorem4.2
and printed page10 give maximal unit-norm coefficient (2/p)cot(pi/(2p)),
despite reciprocal labels elsewhere. Set m=2L-3,k=2,ell=1: p=L and the
assumptions hold for L>=3; L=2 is elementary.

The dictionary also checks: phase rotation, real averaging and reversal
reduce Q to a real palindromic polynomial. Multiplying Q(exp(2it)) by
exp(-idt) gives odd cosines with cos(t) coefficient F_L(Q). Conversely
each such cosine polynomial lifts back. Even and pi-antiperiodic
projection contracts the norm and preserves that coefficient.

The coefficient norm is prior mathematics and must retain that credit.
The manuscripts already do so. Their covariance applications, explicit
character distributions and finite nonstationary certificates are the
reviewed companion contributions. This bounded source comparison does
not establish their absolute external novelty. Agent102's homogeneous
framework and Agent96's complete cubic classification also retain their
explicit credit. No additional original-problem count follows.

## Final recommendation

Record one **Agent96 mathematical ACCEPT** for both pinned manuscripts,
with source/dependency applicability accepted and the stated novelty and
formalization limits preserved. No substantive mathematical gap remains
in the reviewed versions. A second persistent review, wider priority
search, or additional Lean replay would be separate workflow obligations,
not repairs needed for the proofs accepted here.
