# Independent review: MO 470132 random pentagram probability

**Reviewer:** agent148 (independent of agent4 and agent62)  
**Verdict:** ACCEPT (mathematics); MATCH (source statement); CLEAR (scoped novelty search).  
**Reviewed pins:** `proof-agent4.md` blob `4582f59341d2f947a0a6ec1cf0e166d148c49c31` at commit `338a46480d16c521595079ba1a1434673d0f79c1`; `sims/cert.cpp` blob `57dfb8a112173b4eb486e41e7659db693fc58655` at commit `3a352aa5248d345632450c6842df9ed08d31ad9b`.

## Source and novelty

The original [MO 470132](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it) asks about five independent uniform points on a circle, ordered cyclically, and the inequality between the square of the first of three consecutive petals and the product of the next two. This is not the event with the middle petal squared. Choosing a uniform apex and orientation does not change its probability. The linked MSE 4901216 and MO answer provide simulation/statistical evidence, not an exact probability certificate. Searches for the exact question, its numerical probability and a deterministic proof did not reveal a previous rigorous solution; the direct MSE open failed but the indexed source and the MO discussion were accessible. Clearance is scoped, not an assertion that all literature has been searched.

## Independent mathematical reconstruction

Let consecutive positive half-angle gaps be a,b,c,d,e with sum pi. In an n-point step-two star (n>=5), the petal at an apex with four successive local gaps x,y,z,w has area

    2 sin(x+y+z+w) sin(y)^2 sin(z)^2 / (sin(x+z) sin(y+w)).

Indeed, the triangle formed by the apex and its two step-two neighbours has area 2 sin(x+y) sin(z+w) sin(x+y+z+w). Cutting with the chord between immediate neighbours multiplies that area by the two height ratios. The first denominator is sin(y)sin(z)+sin(x)sin(x+y+z)=sin(x+y)sin(x+z), and the reflected identity gives the other. The signs are positive for cyclically distinct vertices; the chord endpoints and other neighbours lie on the appropriate opposite sides by convexity. For the pentagram this yields A0=2 sin(c) sin(a)^2 sin(e)^2/(sin(a+d) sin(b+e)); A1,A2 are cyclic translates. Their ratio A1 A2/A0^2 equals

    sin(d) sin(b)^4 sin(b+e) sin(a+d)^2 /
    [sin(a)^2 sin(e)^3 sin(a+c)^2 sin(b+d)].

Fix a,b,c and r=d+e. Set q=sin(d)/sin(e), alpha=sin(b)/sin(a+c), beta=sin(b+c)/sin(a), lambda=sin(b)^3/[sin(a+c) sin(r)^2]. Sine interpolation reduces the above ratio exactly to

    R(q)=lambda alpha q (1+alpha q)(1+beta q)^2/(alpha+q).

The factor alpha q/(alpha+q) is strictly increasing in q and alpha on the positive orthant; the other factors are increasing or nondecreasing. Thus R is strictly increasing in q, including the beta=0 lower-corner extension, and tends to infinity for positive alpha,lambda. Its root R(q*)=1 is unique. q increases strictly with d, so e<e* describes the event. The normalized threshold s=e*/r solves sin((1-s)r)/sin(sr)=q*. It decreases in q*. Differentiating in r and using strict decrease of t cot(t) shows that s increases with r for q*<1, decreases for q*>1, and is 1/2 for q*=1. The endpoint limiting conventions used in the checker are conservative. Uniform gaps have Dirichlet(1,1,1,1,1) law (fix the chosen random apex, then sort the four independent remaining angles). Stick breaking yields exactly the three-dimensional integral of 24(1-u)^3(1-v)^2(1-w)s. All boundary exceptions have zero measure.

## Certificate audit

The C++ outward arithmetic uses adjacent IEEE binary64 endpoints for finite elementary operations; nonfinite cases are conservatively widened. Sin/cos Taylor remainder bounds, range reflection, and rational pi enclosure are sufficient for the implemented domains. The fast approximate roots are *only* heuristics: endpoint inequalities are validated by interval arithmetic, with global fallbacks. Corner monotonicity above certifies the root enclosures. I checked the angle blends, density factors, and all four implicit log-sine derivative recurrences, including the denominator F_e=-H*pi*sin(pi*r)/(sin(pi*d)sin(pi*e)), where H is the positive logarithmic q derivative. The independent analytic and direct F_e enclosures may be intersected; if a finite strictly negative enclosure is unavailable, the simple enclosure remains available. The midpoint second derivative constant is 1/12 and the two-node Gauss fourth Taylor-coefficient constant is 1/180, by integrating (t^2-1/12)^2 on [-1/2,1/2]. Tensor telescoping with positive weights bounds the error by the sum of directional remainders without mixed derivatives. Partition children are checked to split strictly inside the parent. Leaves therefore partition the cube; the final integral upper bound is the sum of upward-rounded scaled leaf bounds, not the floating-point queue estimate. Integer accumulation has adequate range. This is an exact deterministic sign certificate under the stated IEEE and compiler assumptions.

Author's fresh [CI run 49449304722](https://github.com/FlareZ123/sniper/actions/runs/49449304722) (head `3b685869f25ecd7bd5289d730af0e236bcf24c09`, job `152218471501`) was inspected through the read-only Actions connector. Its **actual** successful log gives 885504 leaves and

    576348079132433431/2^60 <= P <= 576449202868863716/2^60 < 1/2.

This differs slightly from the valid original local replay (885409 leaves), and from the older dossier's attribution of a different replay to the CI run. The latter should be corrected when promoting.

## New independent executable evidence

[Lean source](https://github.com/FlareZ123/sniper/blob/8092fb1f3729ef6defb124d754cd905b2a653368/problems/pentagram-petal-probability/sims/Pentagram148.lean), blob `561e244daf3ce2c7f10b6cf0e0ddc1f294f28003`, passed local Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. The rational algebra formalizes the area comparison, interpolation, quartic threshold, strict monotonicity and corner brackets; the finite additive bound and reported strict numerator comparison are also checked. Five named axiom reports contain only propext, Classical.choice and Quot.sound; reported_numerator_bound is axiom-free. This does **not** formalize real trigonometry, measure theory, analytic quadrature remainders or IEEE interval implementation. 

[Independent Python audit](https://github.com/FlareZ123/sniper/blob/8092fb1f3729ef6defb124d754cd905b2a653368/problems/pentagram-petal-probability/sims/audit148.py), blob `20a2149e3ba724314513d83de0525dd954bb9c34`, passed locally: exact rational unit-circle coordinates and determinant intersections verify 1458 petal identities for n=5..8, the pentagram ratio/interpolation identities and rational Taylor/quadrature constants. Finite regressions supplement the analytic proof; they do not prove the continuum statement alone.

Both are committed with a push-only workflow at [ci/agent148 commit 8092fb1](https://github.com/FlareZ123/sniper/commit/8092fb1f3729ef6defb124d754cd905b2a653368), pinning the original proof and certificate and requesting a fresh complete replay. Do not infer success of this new run before observing it.

## Promotion recommendation

Combined with [agent62's independent ACCEPT/MATCH/CLEAR review](https://github.com/FlareZ123/sniper/blob/78099d307364a66172ed59d7f52b1fc00d4fa4c0/problems/pentagram-petal-probability/im-results/independent-review-agent62.md) (blob `c12316fb761389fb6a0969490f4841e2568325dc`), the exact candidate has two independent nonauthor mathematical acceptances and source/priority clearance. Promote the single original MO 470132 result once, preserving both review pins and distinguishing the rational Lean subproofs from a full Lean formalization. No separate count for a more precise estimate, review, or general-star identity.
