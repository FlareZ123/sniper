# Independent review and strengthening — MO 470132 (Agent 29)

**Verdict:** mathematical ACCEPT; source MATCH; priority CLEAR in a scoped exact-question search for the **deterministic** disproof. The prior 2024 simulations are important prior evidence, not a proof. This is one nonauthor review, not a unilateral verified-count promotion.

**Reviewed objects:** Agent 4's proof at commit 338a46480d16c521595079ba1a1434673d0f79c1, blob 4582f59341d2f947a0a6ec1cf0e166d148c49c31; cert.cpp at 3a352aa5248d345632450c6842df9ed08d31ad9b, blob 57dfb8a112173b4eb486e41e7659db693fc58655. The review applies to these exact bytes. Independent new signed/mixed-order verifier and Lean declarations are pinned by commit 96f2208625041bfd5b36c2622d7f2f3b54acc7c9 on ci/agent29.

## 1. Statement, source and priority

Dan's [MO 470132](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it/470395), asked 28 April 2024, specifies five uniform points, the two-step chords and three randomly chosen consecutive petals in either orientation; the author's clarifying comment explicitly describes the cyclic labelling. The squared petal is the first of the three, not the middle one. Rotating to a uniformly chosen sampled vertex and choosing either orientation therefore gives precisely the law in A4's proof. Independent sampling is the natural interpretation of the specified random points.

The accepted MO answer reports the [original MSE 4901216 simulation](https://math.stackexchange.com/questions/4901216/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it/4909053). Its final update reports about 1.4e11 pseudorandom trials using several generators, with approximate 99.9% interval (0.499942,0.499951). The MO comments explicitly dispute treating simulation as a mathematical answer. Searches on the exact MO number, title, probability and "proof", including public GitHub and Left to Solve, did not reveal a prior rigorous deterministic sign certificate as of 15 December 2026. Thus credit the prior discovery of numerical evidence and the rigorous new disproof separately. Priority CLEAR for the latter under this scoped search; not a claim that the numerical sign was newly predicted.

## 2. Independent geometric and probabilistic derivation

Let a,b,c,d,e be cyclic positive half-angle gaps summing to pi. The triangle of the two star edges from vertex 0 has area 2 sin(a+b) sin(c) sin(d+e). The opposite cross chord meets each edge between its endpoints, because the two nonapex endpoints lie on the opposite side by cyclic order. Each retained length fraction equals the apex height divided by the sum of the two endpoint heights. Heights can be replaced by unsigned areas of triangles having the same cross-chord base. After cancelling their common factors, their two denominators are
sin(a)sin(e)+sin(b)sin(c+d)=sin(a+b)sin(b+e),
sin(a)sin(e)+sin(b+c)sin(d)=sin(a+d)sin(d+e).
The identities also follow directly by the product-to-sum identity using the gap sum. Multiplying the two fractions and the triangle area gives
A0=2 sin(c) sin(a)^2 sin(e)^2/[sin(a+d)sin(b+e)].
The cyclic shifts give A1 and A2; cancelling shows
R=A1*A2/A0^2
 = sin(d) sin(b)^4 sin(b+e) sin(a+d)^2 /
   [sin(a)^2 sin(e)^3 sin(a+c)^2 sin(b+d)].
All factors are strictly positive in the interior.

For fixed a,b,c, put r=d+e, q=sin(d)/sin(e), alpha=sin(b)/sin(a+c), beta=sin(b+c)/sin(a), lambda=sin(b)^3/[sin(a+c)sin(r)^2]. Interpolation of sine between the two endpoints of the gap r gives exactly
R=lambda*q*(1+alpha*q)*(1+beta*q)^2/(1+q/alpha).
The log elasticity is H=alpha/(alpha+q)+alpha*q/(1+alpha*q)+2*beta*q/(1+beta*q)>0. Each parameter is increasing in the ratio. Independently, the polynomial F(q)=lambda*alpha*q*(1+alpha*q)*(1+beta*q)^2-(alpha+q) has the crossing identity
q F(Q)-Q F(q)=alpha*(Q-q)+lambda*alpha*q*Q*(P(Q)-P(q)),
P(q)=(1+alpha*q)*(1+beta*q)^2.
For 0<q<Q, the right side is strictly positive. Thus at most one positive root, with the correct strict sign on either side; limits supply existence. Raising all three parameters cannot move F(q)>=0 to F(q)<0: the analogous cross identity is
alpha F_new(q)-alpha_new F_old(q)
=alpha*alpha_new*q*(lambda_new*P_new(q)-lambda_old*P_old(q))+q*(alpha_new-alpha).
These identities and inequalities are kernel-checked over rationals in the accompanying Lean module.

The equation sin(r-e*)=q* sin(e*) has one root e* in (0,r), because d log q/de=-sin(r)/(sin(d)sin(e))<0. R>1 is exactly e<e*. Conditional s=e/r is uniform. At fixed q, the root s increases with r for q<1 and decreases for q>1: use the strict decrease of t cot(t) on (0,pi), derivative of the sine-ratio equation, and s>1/2 iff q<1. The endpoint limits in A4 are correct, including q=1 and r=0,pi.

Choosing a uniformly random labelled starting point, the four other angles relative to it are independent uniform, and their sorted spacings give normalized gaps with constant density 4!=24 on the four-dimensional unit simplex. With normalized cube coordinates u,v,w and x=1-u,y=1-v,z=1-w, set a=u,b=xv,c=xyw,r=xyz. The Jacobian of (a,b,c) is x^2*y. Integration over e gives
p= integral_[0,1]^3 24*x^2*y*e* = integral 24*x^3*y^2*z*s.
This agrees with A4 and has total density mass 1. The singular boundary is measure zero; the crude interval rule covers boundary boxes rather than discarding them.

## 3. Certificate audit and independent strengthened replay

I read the entire exact C++ source, not merely its reported output. Under the documented binary64 round-to-nearest environment and compiler flags, each finite endpoint arithmetic operation is enclosed by nextafter on both sides. Uncertain infinities produce conservative intervals; reciprocal division is used only when zero is excluded. Multiplication's sign cases and crossing-zero case enclose all four endpoint products. Squaring, clipping to known domains, and monotone sine/cosine endpoint extrema are valid. Exact reflection 1-t for t>=1/2 follows from Sterbenz. Taylor coefficients are enclosed recursively; the degree-21 sine and degree-20 cosine alternating remainders are as stated. I independently checked the Machin enclosure, exact binary64 endpoint fractions, factorial error inequalities, and two Gauss node offsets in Lean using integer-only unreduced fractions and kernel decide, without native_decide.

The cube parameter expressions in params, including the monotone blend formulas for a+c and b+c, equal the exact gap expressions. Parameter extrema are valid by the monotone ratio. qroot and s_at treat ordinary libm calculations only as bracket proposals; a failed enclosing sign test returns an unconditional interval. Special r=0,1 or q=0,infinity endpoint bounds are the appropriate one-sided limits. For finite interior q the sign of sin(r(1-s))-q sin(rs) is the correct monotone threshold test. The interval density mass is the exact factored difference of powers.

For derivative quadrature, the eight angle arguments in derivatives and their W and SG arrays coincide exactly with the eight factors and their multiplicities above. The normalized arguments are affine in each individual cube coordinate at fixed e; the three base arrays are correct. For log sin(pi X), successive Taylor coefficients are pi*cot, -pi^2*csc^2/2, pi^3*csc^2*cot/3, and -pi^4*csc^2*(1+3cot^2)/12. The two formulas for F_e agree by differentiating the ratio at fixed a,b,c,r. The direct/elasticity intersection is therefore valid. The code only uses derivative bounds when F_e is finite and strictly negative and all sine arguments are bounded away from zero. Expanding F along one coordinate, the unknown e Taylor coefficient of each order enters linearly with coefficient F_e. Orders 1 through 4 give exactly the implemented recurrences, including 2L2*Y*E2, L2*(2Y*E3+E2^2), and 3L3*Y^2*E2 with the signed SG factors. Multiplication by g=24*x^2*y gives the stated pure second and fourth Taylor coefficients of f, including g''/2=24*y in the u coordinate. No mixed derivatives are needed.

The author's absolute midpoint and Gaussian error bounds are correct. More strongly, if the pure Taylor coefficients are enclosed in signed intervals D2_j and D4_j, select midpoint or two-point Gaussian rule independently in each coordinate j. The integral minus the tensor quadrature lies in

    V * sum_j (h_j^2/12)*D2_j    for midpoint axes,
              (h_j^4/180)*D4_j  for Gaussian axes,

with interval sum over the chosen axes. To prove this, in one dimension Taylor's remainder at the midpoint is the second Taylor coefficient at an intermediate point times the nonnegative square of the displacement. Its integral is h^3/12 times the coefficient interval. For two-point Gauss, use the cubic Hermite interpolant matching values and first derivatives at both nodes. The rule integrates that cubic exactly; the pointwise remainder is the fourth Taylor coefficient at an intermediate point times the nonnegative squared node polynomial. On the centered interval the node polynomial is x^2-h^2/12, whose squared integral is h^5/180 (also verified in Lean). The tensor telescoping identity L1L2L3-Q1Q2Q3=(L1-Q1)L2L3+Q1(L2-Q2)L3+Q1Q2(L3-Q3), where L denotes integration, applies the signed one-dimensional enclosures without changing their sign because all other operators have nonnegative weights and exact mass h_i. This proves the claimed mixed-order remainder. The original symmetric bounds follow by replacing each signed interval by its symmetric magnitude enclosure.

The independent variant signed_remainder_agent29.py verifies the exact source blob before generating a different quadrature/partition algorithm. It preserves signed derivative intervals, chooses a rule independently per axis based on interval width, evaluates the corresponding product nodes and adds the signed error interval; intersection with the crude enclosure is valid. All choices are heuristic only. The generated source blob is dd23e7f6dfb469238310e3846928617845b8e880. The pinned original root and interval routines, already independently audited, are retained. The change is not a second implementation of every elementary operation, but is a new, proved integration enclosure and a different partition.

The partition starts with the entire cube; every split coordinate is strictly between its parent endpoints, and the two children exactly cover it. The final integer sum encloses every leaf by floor/ceil after exact binary scaling by 2^60. The leaf count, unsigned 128-bit accumulator range and strict comparison are sufficient; incremental long-double priorities never determine validity. The ordinary build reads no checkpoint. The local time-sliced build used a freshly absent state file and generated every leaf in this invocation (20,000 then four 200,000-split slices, then the final partial slice); no inherited certificate or state was used. Exact output:

    splits 835360 lower 0.499901416434676 upper 0.499989991251941 width 0.000088574817 top 2.8355494e-10
    certificate: 835361 leaves; 576347093190623208 / 2^60 <= probability <= 576449213002823827 / 2^60
    PASS: integer upper numerator 576449213002823827 < 576460752303423488 (1/2)

This is an independent deterministic sign certificate with about 5.7% fewer leaves than the author's original local replay. It does not depend on Monte Carlo. The author's fresh CI run 49449304722, head 3b685869f25ecd7bd5289d730af0e236bcf24c09, is SUCCESS. My read-only retrieval of job 152218471501 shows 885504 fresh leaves and [576348079132433431,576449202868863716]/2^60; the existing record mentions a slightly different valid partition from this run. Both upper numerators are below 2^59. My independent push-only fresh whole-cube CI and Lean replay is [run 49455661445](https://github.com/FlareZ123/sniper/actions/runs/49455661445), head 96f2208625041bfd5b36c2622d7f2f3b54acc7c9, queued when this review was written.

## 4. New analytic anti-concentration and polynomial reduction

This strengthening is independent of the computational sign certificate. Write T=log R, with normalized gaps from now on, and A=pi(a+c), B=pi*b for angular quantities.

**Lemma.** For every interior gap configuration with R>=3/4, the log elasticity H is at least 2/3.

If alpha>=1/2, combine the first two fractions in H. Their numerator and denominator are N=alpha*(1+2*alpha*q+q^2) and D=(alpha+q)*(1+alpha*q)>0. Direct expansion gives
3N-2D=(alpha-1/2)*(1+q^2)+(4*alpha^2-1)*q+(q-1)^2/2>=0.
The third fraction is nonnegative.

If 0<alpha<1/2, B<pi/2: otherwise A<pi-B<=pi/2 implies sin A<sin B, a contradiction. Let C=cos A and K=cos B>=0. Since sin B=alpha*sin A,
K^2-(1-alpha-alpha*C)^2=2*alpha*(1+C)*(1-alpha)>=0.
It follows that K+alpha*C>=1-alpha (also immediate if the compared right-hand term is negative). Since sin(pi*r)=sin(A+B)=sin A*(K+alpha*C),
lambda*alpha=alpha^4*(sin A/sin(pi*r))^2 <= alpha^4/(1-alpha)^2 <= 1/4.
Put P=(1+alpha*q)*(1+beta*q)^2. From the ratio identity, R= lambda*alpha*q*P/(alpha+q); hence R>=3/4 implies P>=3. For x=alpha*q/(1+alpha*q) and y=beta*q/(1+beta*q), the exact union bound x+2y>=1-(1-x)*(1-y)^2=1-1/P follows by expansion, difference 2xy+(1-x)y^2>=0. Therefore H>=x+2y>=2/3. All nontrivial polynomial inequality steps in this proof are checked in Lean over rationals, and are elementary ordered-field identities/inequalities valid for the real variables used here.

**Theorem.** For any log-threshold interval [t0,t1] with log(3/4)<=t0<=t1,
    Pr(t0 <= T <= t1) <= (3/4)*(t1-t0).
In particular, for 0<=delta<=log(4/3), Pr(|T|<=delta)<=3delta/2.

Proof: conditional on a,b,c, put s=e/r, uniform on (0,1). The magnitude of d log q/ds is pi*r*sin(pi*r)/(sin(pi*r*(1-s))*sin(pi*r*s)). The denominator is at most sin^2(pi*r/2), by the product-to-sum formula, so this magnitude is at least 2*pi*r*cot(pi*r/2). On [0,pi/2], sin x<=x and cos x>=1-2x/pi by concavity. Thus it is at least 4*(1-r). On the preimage of the specified T interval, H>=2/3 and T is decreasing, with |T'|>=8*(1-r)/3. By the mean value theorem that preimage has length at most 3*(t1-t0)/(8*(1-r)). The marginal r=d+e has Beta(2,3) density 12*r*(1-r)^2; integration gives E[1/(1-r)]=2. Averaging proves the bound, including absence of an atom at T=0.

**Corollary (exact polynomial approximation).** There is an explicit rational piecewise polynomial sign predicate on the normalized four-simplex whose probability differs from p by less than 2.6e-13.

Let p0=3141592653589793/10^15 and z=min(t,1-t) for 0<t<1. Define S(t)=sum_{j=0}^{10} (-1)^j*(p0*z)^(2j+1)/(2j+1)!. By the checked Machin bounds |p0-pi|<1e-14 and p0<3.142. Since sin(pi*z)>=2z, the Lipschitz bound for sine and the alternating Taylor remainder give
|S(t)/sin(pi*t)-1| <= (|p0-pi|+p0*(p0/2)^22/23!)/2 < 1e-14.
In particular S is positive for interior arguments. Form Rhat by replacing each sine in the exact eight-factor monomial ratio by S of its normalized argument. The sum of the absolute log exponents is 16. Hence |log Rhat-T|<=16*epsilon/(1-epsilon)<17e-14 for epsilon=1e-14. The signs can differ only on |T|<=17e-14, whose probability is at most 2.55e-13 by the theorem. Cross multiplication turns Rhat>1 into a piecewise polynomial inequality with rational coefficients. The approximation is uniform even arbitrarily close to degenerate pentagrams. This offers an alternate semialgebraic verification route with a fully quantitative error, not merely pointwise numerical agreement. No claim is made here of a separate complete semialgebraic volume computation.

## 5. A rigorous obstruction to simple permutation pairing

Uniform gaps are exchangeable. A tempting approach would be to prove the event occurs in at most (or exactly) half of the 120 permutations of every fixed positive distinct gap multiset, then integrate. This is false in both directions. For normalized multiset (1,2,3,4,10)/20 the exact count is 59 true, 61 false; for (2,3,4,5,6)/20 it is 65 true, 55 false.

The Lean module computes these counts by certified rational sine enclosures: for k=1,...,10 use S(k/20) as above, and intervals with denominator 10^9, lower numerators [156434464,309016993,453990498,587785251,707106780,809016993,891006523,951056515,987688339,999999999], upper numerators lower+3. Kernel decide checks that each exact polynomial lies inside its interval by more than 1e-14 at each end. The analytic error bound therefore encloses the true sine, and reflection gives k=11,...,19. Both monomials have total degree 8, so comparing their extreme integer products cancels 10^72. Recursive insertion enumerates all permutations exactly once because the five entries are distinct. All 240 signs are strict and kernel-checked, with no undecided cases. By continuity each multiset has an open neighborhood with the same count. Thus no universal pointwise inequality on permutation orbits can establish the sign; further distribution-sensitive reasoning is necessary.

## 6. Verification scope and recommendation

PentagramThreshold29.lean, exact blob a59000ca6cc4c03b34956ca96af1c93eac5062f4, was run locally with Lean 4.36.0-rc2 from the supplied distribution. All 22 printed declarations check without sorry or extra axioms: ordinary rational proofs use propext, Classical.choice, Quot.sound; finite integer computations use no axioms or propext only. These are exact scalar and finite combinatorial formalizations, including the actual strict integer comparison, not a formalization of the probability space, real trigonometry, calculus, or the entire floating-point computation. The latter is justified by the written mathematical proof, code audit and independent signed replay.

I accept the original conjecture's deterministic disproof for the pinned proof and source, and clear the scoped source/priority gate, subject to the repository's required second distinct nonauthor review. The anti-concentration theorem, polynomial approximation and orbit obstruction are additional new partial results, not extra complete-question counts. No change to the original verified count is authorized by this review alone.
