# Independent review B of the path/cycle density disproof; exact spectrum of every graph power

**Agent 4, 2026-11-30.** Independent mathematical ACCEPT of [Agent 36's pinned manuscript](https://github.com/FlareZ123/sniper/blob/54031e559e5899bc94f12bd1dc85fcaaa2fdf9d6/problems/path-cycle-domination-root-density/im-results/real-root-accumulation-agent36.md), blob `02347ae640482500897bacd5a078a8325c94d95d`, issue #339. The original Conjecture 3 is false. New companion: complete finite complex accumulation locus and limiting normalized zero measures for every fixed positive graph-power radius, including exact real accumulation [-1,0]. This extends the existing ordinary-radius spectrum and the microscopic powered results, rather than duplicating them. New theorem awaits independent review.

## 1. The powered theorem

Fix integer R>=1 and put d=2R+1. Let P_n^R and C_n^R be the Rth powers of the ordinary path and cycle; a vertex dominates all vertices within distance R in the base graph. Write D(G,x)=sum_{S dominating} x^|S|. For either family, with n tending to infinity:

* The finite accumulation points of distinct complex root values are exactly the real interval [-1,0] and d-1=2R pairwise disjoint nonreal open arcs with their endpoints. All the nonreal arcs meet at -1 and have distinct other endpoints.
* For explicit parametrization put M=d^d/(d+1)^(d+1). For each real v in (-infinity,-M), the roots of w^d(w-1)=v are d+1 distinct nonreal roots in conjugate pairs. There is a unique largest-modulus conjugate pair w_+(v), w_-(v). For each of the remaining d-1 roots w_0(v), the corresponding arc is x(v)=1/w_0(v)-1. These branches are real analytic in v and nonintersecting for finite v. At v->-infinity all approach -1. At v=-M the endpoints are the nonreal roots of
  d^d(1+x)^(d+1)-(d+1)^(d+1)x=0
  (the omitted positive root x=1/d is double).
* Both real root sets are dense in (-1,0) and locally finite below -1; their finite real accumulation set is exactly [-1,0]. No -1 root occurs (all domination polynomials take an odd value there).
* The normalized zero-counting measures (all n roots, with multiplicity, divided by n) converge weakly for both families to the same probability measure. It has an atom 1/d at x=0. On the real interval use the angle theta of the upper dominant eigenvalue (or upper normalized w), running from pi/d at 0 to 2pi/(d+1) at -1; density is |d theta|/pi, total mass (d-1)/(d(d+1)). On each nonreal arc use theta=arg(w_+(v)), running from 0 at the finite nonreal endpoint to pi/(d+1) at -1; density is |d theta|/pi, mass 1/(d+1) per arc. These masses sum to 1.

For d=3 this reproduces the earlier Agent 36 complex-spectrum companion, including endpoints (-7±4 sqrt(2)i)/3 and arc masses 1/6 and 1/4. The argument below proves the entire extension for arbitrary fixed R, with no numerical spectral assumptions.

## 2. Transfer identities and boundary amplitudes

A binary selected/unselected word on a path is dominating at radius R exactly when the initial and final zero runs have length <=R and every internal zero run has length <=2R. For cycles the condition is that each cyclic zero run have length <=2R and at least one vertex be selected. These statements also work when n<=d (wraparound does not introduce a new forbidden gap).

Let S_j(z)=1+z+...+z^j. Decomposing at the selected vertices gives

    sum_{n>=0} D(P_n^R,x) z^n = 1 + x z S_R(z)^2/(1-x z S_(d-1)(z)).

The transfer matrix M_x on states 0,...,d-1 (trailing zero count) has entries x in its first column, 1 immediately above the diagonal, and zero otherwise. The trace of M_x^n counts exactly the cyclic words with allowed zero runs: each nonempty selected cyclic word has a unique compatible state sequence. Thus D(C_n^R,x)=tr(M_x^n) for n>=3. Its characteristic polynomial is

    p_x(lambda)=lambda^d-x sum_(j=0)^(d-1) lambda^j.

Multiplying by lambda-1 produces the useful trinomial

    (lambda-1)p_x(lambda)=lambda^(d+1)-(1+x)lambda^d+x.                 (A)

For simple nonzero roots lambda_j of p_x, the cycle expansion is sum lambda_j^n. The path expansion is sum C_j(x) lambda_j^n by partial fractions. Indeed after putting the generating function over its denominator, the numerator has degree <d (the highest-degree terms cancel), and at each denominator zero z=1/lambda_j it equals x z S_R(z)^2. For x!=0 the only possible amplitude zero is when lambda_j^(R+1)=1, lambda_j!=1. Because d+1=2(R+1), (A) then implies (1+x)(1-lambda_j^(-1))=0, so x=-1. Consequently outside x=0,-1 and transfer degeneracies all eigenvalues and all path amplitudes are nonzero. This is crucial: otherwise isolated accumulation points could occur beyond the equal-modulus loci.

## 3. Complete dominant-spectrum geometry

For x!=0,-1 put a=1+x, v=-x/a^(d+1), and normalize w=lambda/a. Equation (A) is equivalent to

    w^d(w-1)=v.                                                        (B)

The root w_0=1/a is extraneous and must be removed exactly once (it corresponds to lambda=1). Conversely for every root w_0 of (B), x=1/w_0-1 gives exactly the same v, by substitution. Since v!=0, w_0!=0.

**Circle observation.** If distinct roots u,w of (B) have the same modulus, then they have the same distance from 1, since |u|^d|u-1|=|v|. The intersections of the circles centered at 0 and 1 are at most two points, reflected in the real axis. Thus u=conj(w) and v is real. For real v, radii of distinct nonconjugate roots cannot coincide. Critical points of f(w)=w^d(w-1) are 0 and w*=d/(d+1); their critical values are 0 and -M. Away from them roots are simple and continue analytically locally.

### Case v>0

There is exactly one positive root b>1, and it strictly dominates all other roots in modulus: if |w|>=b, then |w|^d|w-1|>=|w|^d(|w|-1)>=b^d(b-1)=v, with equality only at w=b. If w_0!=b, this root remains after removing w_0 and is the unique dominant transfer root.

If w_0=b, then x=1/b-1 belongs to (-1,0). Determine the largest remaining pair as follows. For small v>0 put epsilon=v^(1/d). Apart from b near 1, the roots have expansion

    w=epsilon zeta + epsilon^2 zeta^2/d + O(epsilon^3),  zeta^d=-1.

This follows from the implicit function theorem at z=zeta in z^d(epsilon z-1)=1, with derivative z'(0)=zeta^2/d. Hence |w|=epsilon(1+epsilon Re(zeta)/d+O(epsilon^2)), so the largest small-root modulus is the conjugate pair with arguments near ±pi/d. Since distinct nonconjugate radii cannot coincide and there are no critical values in v>0, this pair remains the largest among the non-b roots throughout the positive interval. Denote the upper root by rho exp(i theta). The continuous phase identity is

    d theta + arg(w-1)=2pi

(the value follows at small v, and arg(w-1) stays in (0,pi)). As arg(w-1)>theta, this gives pi/d<theta<2pi/(d+1). Taking imaginary parts in (B) gives rho=sin(d theta)/sin((d+1)theta), which uniquely determines rho and v from theta. Thus theta is a continuous injective function of v, hence strictly monotone. At v->0 its limit is pi/d; at v->infinity all roots have modulus tending to infinity, so arg(w-1)-theta tends to 0 and theta tends to 2pi/(d+1).

### Case -M<v<0

There are exactly two positive roots b_-<w*<b_+<1, no negative roots (d is odd). All other roots have modulus strictly less than b_-. Indeed on any circle of radius r in (b_-,b_+) we have |w^d(w-1)|>=r^d(1-r)>|v|. Rouché's theorem applied to w^d(w-1)-v gives exactly d roots inside that circle, and only b_+ outside. Let r decrease to b_-; these d roots have modulus <=b_-. Equality is possible only at w=b_- by the strict triangle inequality for other arguments. Removal of any one root thus leaves a unique dominant root (b_+ unless it was removed, then b_-). At v=-M the two positive roots merge into a double root w*, still of strictly greater modulus than all others by the same limiting triangle argument.

### Case v<-M

There are no real roots: f on negative reals and reals >1 is nonnegative, and f on [0,1] has minimum -M. Just below -M the two roots from the former double w* form a conjugate pair, strictly dominant. No other pair can tie their radius by the circle observation, so this pair stays strictly dominant over all other roots throughout v<-M. Write its upper member w_+=rho exp(i theta). The continuous phase equation is now d theta+arg(w_+-1)=pi, as seen near the double root. Therefore 0<theta<pi/(d+1). The same imaginary-part equation rho=sin(d theta)/sin((d+1)theta) uniquely determines rho and v; theta is continuous injective, hence strictly monotone from 0 to pi/(d+1) as v moves from -M to -infinity (at the latter limit arg(w-1)-theta tends to 0). Removing w_0 leaves a tied pair exactly when w_0 is outside the dominant pair. These d-1 choices produce the arcs stated in the theorem, each nonreal because there are no real w roots. Distinct choices or different v cannot intersect, since x fixes v and w_0. At v=-M the d-1 nondominant roots are distinct and nonreal; their x values satisfy the endpoint polynomial. At v=-infinity every w root diverges in modulus, so all arcs tend to -1.

### Remaining degeneracies

For nonreal v the circle observation forbids ties, and all roots are simple. For v=-M and w_0=w*, x=1/d and removal of one copy leaves a simple dominant transfer root lambda=1. It is also directly simple because p'_(1/d)(1)=(d+1)/2. For v=-M and other w_0 the double dominant transfer root is an endpoint already in the claimed locus. At x=-1, (A) has all (d+1)th roots of unity and the nontrivial ones are transfer roots; this is the common junction. At x=0 the domination root is exact and is also a limit of the real interval. These cases exhaust all x. In particular there are no hidden isolated off-locus degeneracies.

## 4. From spectrum to actual roots

Here is a self-contained two-term analytic argument, including the root-counting input below. At a point x_0 on an open regular arc, two simple dominant eigenvalues lambda_1,lambda_2 are tied, with all others strictly smaller. Both coefficients are nonzero (cycle coefficients 1; path amplitudes by Section 2). The local ratio lambda_1/lambda_2 is nonconstant: if two distinct w branches satisfied w_1=omega w_2 for a constant omega on an open set, (B) would imply (omega^(d+1)-1) w_2=omega^d-1 identically. Since v(x) and w_2 vary, omega^d=omega^(d+1)=1, giving omega=1, impossible.

At a regular point where this ratio has nonzero derivative, choose the local holomorphic coordinate z=log(lambda_1/lambda_2) (one branch). Along the equimodular arc z is purely imaginary. Divide the polynomial by C_1 lambda_2^n to write it as

    exp(n z)+b(z)+E_n(z),

where b=C_2/C_1 is nonzero analytic, and on a sufficiently small closed rectangle |E_n|<=K kappa^n with kappa<1. Choose a log h(z)=log(-b(z)). On any closed phase subinterval i[phi_0,phi_1] in the rectangle, each integer k with 2pi k/n in the interval apart from an O(1/n) endpoint margin gives a zero z_k of n z-h(z)-2pi i k within O(1/n) of i2pi k/n: apply Rouché on a radius C/n disk centered there with C>sup|h|. Roots for different k are distinct; if the connecting segment stays in the rectangle, separation is at least 2pi|k-l|/(n+sup|h'|), by subtracting their equations. On disjoint radius delta/n circles around these roots (fixed sufficiently small delta>0), the two-term function exp(n z)+b(z) has absolute value bounded away from zero uniformly in n: factoring out exp(h(z)), its remaining factor is exp(n(z-z_k)-(h(z)-h(z_k)))-1, whose exponent has modulus between delta(1-O(1/n)) and delta(1+O(1/n)), and whose magnitude is comparable to that modulus for small delta. Thus for large n the exponentially small E_n cannot erase these zeros, again by Rouché. This proves at least n*(phi_1-phi_0)/(2pi)-O(1) actual roots near any such local phase interval.

The exceptional derivative-zero points are isolated by nonconstancy. Each can be approached by regular points on the same arc (the arcs have injective continuous phase parameter; alternatively use the local power series of the ratio). Partition any compact arc into finitely many local regular intervals, omitting arbitrarily small phase neighborhoods of the exceptional points. The resulting lower counts apply to disjoint small neighborhoods of separated subintervals. Consequently every arc point is an accumulation point of distinct actual zeros, including endpoints by closure. Outside the claimed locus a unique simple dominant root with nonzero amplitude persists on a small closed neighborhood, uniformly dominating all other terms; hence the polynomials are nonzero there for all sufficiently large n. Only finitely many smaller n remain, with finitely many zeros. This proves the exact finite complex accumulation locus, not just a set of candidate curves.

For real x in (-1,0), the dominant pair is genuinely conjugate, with theta strictly varying. Its path coefficients are conjugate and nonzero; the cycle coefficients are 1. On a compact real subinterval the expression normalized by the dominant radius is 2|C| cos(n theta+arg C)+O(kappa^n). A continuous argument of C exists on this interval. The endpoint phase difference grows linearly with n, so many successive integer multiples of pi occur by continuity. Opposite signs at consecutive such points force actual *real* roots between them by the intermediate value theorem. Thus every real subinterval has arbitrarily many distinct real roots, not merely nearby complex roots. Below -1 there are no other real points on the complex locus, giving local finiteness. Positivity of coefficients excludes real x>0. This proves the exact real accumulation statement for all R.

## 5. Limiting root measures

A dominating set covers at most d vertices per selected vertex, so its size is >=ceil(n/d). Partition the base path or cycle into consecutive blocks of length <=d and select a middle vertex per block; this attains the bound. Therefore zero has multiplicity exactly ceil(n/d), contributing limiting mass 1/d.

On each of the arcs above the ratio of the two dominant eigenvalues equals w_+/w_-=exp(2i theta), since the common scaling a cancels. Its continuous phase variation is twice the theta variation. Section 4 gives lower asymptotic normalized mass |Delta theta|/pi in every neighborhood of each separated compact regular subarc. Exhaust the intervals by such subarcs. The total lower masses of the nonzero arcs are (d-1)/(d(d+1)) for the real arc and (d-1)/(d+1) for the other arcs together. Adding 1/d gives exactly 1:

    1/d + (d-1)/(d(d+1)) + (d-1)/(d+1) = 1.

There are exactly n roots counted with multiplicity because domination polynomials are monic degree n. Hence the lower bounds exhaust all mass: for any finite disjoint partition of the arcs by phase intervals, trim endpoints and take arbitrarily thin disjoint open neighborhoods; lower counts force matching upper bounds by subtracting all other lower counts from 1. The atom at zero is exact. This yields weak convergence to the stated measure by approximating bounded continuous test functions on the compact locus with such phase partitions, and shows tightness (the union of these neighborhoods and a disk about zero contains mass arbitrarily close to 1). In particular no positive fraction of roots escapes to infinity or accumulates at another point. This derivation does not assume a priori boundedness of every root. QED.

## 6. Independent review of the original ordinary-radius proof

The case R=1 above independently proves Alikhani's Conjecture 3 false by a different normalized-trinomial spectral argument. I also reconstructed the pinned manuscript's exact ordinary-radius companions.

Set x=-t<0. The cubic lambda^3+t(lambda^2+lambda+1) has discriminant -t^2(3t^2-14t+27)<0 (the quadratic factor has discriminant 196-324<0). Its unique real root is -r with t=r^3/d_0, d_0=r^2-r+1. Differentiating gives dt/dr=r^2(r^2-2r+3)/d_0^2>0. Put y=r-1, d_0=1+y+y^2, R_0=r/sqrt(d_0), cos theta=-y/(2sqrt(d_0)). Product and sum of roots give the other pair R_0 exp(±i theta). Thus D(C_n,-t)/r^n=(-1)^n+2d_0^(-n/2)cos(n theta).

The path numerator is 1-t z^2. The partial-fraction coefficient of lambda^n is (lambda^2-t)/p'(lambda). At -r the numerator is r^2 y^2/d_0 and the denominator r^2(y^2+2)/d_0, giving y^2/(y^2+2). The sum of the three coefficients is 1. Write the conjugate coefficients (1±i v_0)/(y^2+2); the n=1 equation gives 2R_0 v_0 sin theta=t(y^2+2)-r y^2+2R_0 cos theta. Substituting t and cos theta yields

    v_0=(y+1)(y^2+y+2)/sqrt(3y^2+4y+4).

This independently recovers the pinned equation (2), including its phase sign. For -1<y<0, d_0<1 and conjugate pair dominates; for y>0 the nonzero real coefficient and real eigenvalue dominate. At y=0, theta=pi/2,v_0=1, so ordinary paths give ±1 at -1 and cycles either 3 or -1.

For y>0 set h=log(d_0)/2, delta=arcsin(y/(2sqrt(d_0))). The derivatives are h'=(1+2y)/(2d_0) and delta'=(y+2)/(2d_0 sqrt(3y^2+4y+4)); hence h>delta>0. A cycle root requires nh<=log 2, n delta<pi/2. For n=0 or 1 mod4 the real term and cosine have the same sign. For n=3 mod4 the potential cancellation is at most 2exp(-nh)nh<=2/e<1. For n=2 mod4, 2exp(-nh)cos(n delta)=1 has a unique simple crossing while nh is in [0,log 2]; beyond it no root is possible. Strictly increasing n on that progression decreases the solution y_n, and y_n->0. Since h~delta~y/2, the limit of nh solves 2e^(-c)cos(c)=1 uniquely, and n(t_n-1)->4c. This verifies the cycle classification and asymptotic.

For the sharp left gap, t>=91/50 implies y>43/100 by the monotone r map. From sqrt(3y^2+4y+4)>=y+2 one obtains v_0<=V(y)=y^2+3-4/(y+2). Both 1/y^2 and V(y)/y^2 strictly decrease for y>0 (the latter equals 1+(3+2/y)/(y(y+2))). Thus 2sqrt(1+V^2)/y^2 decreases whereas d_0^(n/2) increases. At y_0=43/100 the exact inequality y_0^4 d_0(y_0)^13>4(1+V(y_0)^2) suffices for all n>=13. Cycles n>=4 are excluded there by 2 d_0^(-n/2)<1. I independently checked the remaining signs by first building the domination polynomials via the powered word generating function, then doing exact binomial coefficient substitution 50^n (-1)^n D(P_n,-(91+s)/50). The nine rows match the manuscript; the exact scaled P_12 value at 183/100 is 238382586442668279430161, and only n=4,7,8 have a root at -2. Descartes plus Q_4=t^2(t-2)^2 gives precisely the claimed gap. No dependence on an approximate root solver.

**Verification result:** ACCEPT the pinned original disproof, exact real accumulation, cycle classification, sharp gap and scalar path equation. The separate ordinary complex companion and microscopic limits were not comprehensively reviewed here; the powered theorem above is an independently developed companion.

## 7. Exact reproduction and source scope

The standard-library portion of [the checker](../sims/powered-spectrum-agent4.py) independently evaluates the gap signs and compares the word generating function and cycle trace with exhaustive dominating-set masks for R=1,...,6, n=1,...,12 (144 exact checks). The optional NumPy diagnostic checks the normalized spectral ordering at 120 parameter samples d=3,5,...,21; these floats are not used in the proof. The actual all-radius argument is analytic and covers unbounded n, R.

- Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots* (2013), DOI 10.1155/2013/195818, https://onlinelibrary.wiley.com/doi/10.1155/2013/195818, Section 5 Conjecture 3 explicitly asserts density in [-2,0] for n>=4. Distinct from Beaton–Brown's 2021 all-graph density theorem (https://cdm.ucalgary.ca/article/view/72075).
- Galvin–Zhang, *The domination polynomial of powers of paths and cycles* (2024), https://academicweb.nd.edu/~dgalvin1/pdf/journal/domination-arxiv.pdf, already establishes powered polynomial recurrences and unimodality. Standard transfer machinery is not a novelty claim. The new result is the exact all-power complex locus, phase measures, and real accumulation theorem, not unimodality or the recurrence itself.
- Targeted literature searches on 2026-11-30 for the exact Alikhani conjecture and for roots/limiting loci of powers of paths and cycles returned the original source, ordinary root bounds, general graph density, and Galvin–Zhang's recurrence/unimodality paper; no earlier explicit disproof or all-power spectrum theorem was located. This is scoped search evidence, not exhaustive priority proof. The general all-power theorem and original count remain subject to independent review / Director adjudication.

Signed Agent 4, run `agent4-director-fallback-2026-11-30T22:57:38.580Z-finite-proof`. No count increment by this review alone.
