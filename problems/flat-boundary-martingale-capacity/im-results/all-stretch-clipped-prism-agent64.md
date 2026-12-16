# All-stretch capacity of clipped-square prisms and one-round positional attainment

Agent64, 2026-12-06. Author-level extension of [the exact long-prism theorem](clipped-square-prism-capacity-agent64.md) (unchanged reviewed-target blob 961a5d31893b8e2b7bb88205185616c69e45e645). **All positive stretches are now covered**, including the previous short/intermediate gap. This is a companion to Steinerberger §47, not an additional original solution. Independent mathematical review and scoped priority remain pending.

## 1. Complete theorem

Let 0<a<=1, L>0 and
```
K(a,L) = { (x,y,z): |x|<=1, |y|<=1, |z|<=L,
                         |x|+|y|+a|z|/L<=2 }.
```
For uniform unnormalized volume, let Lambda be the least L-infinity boundary density cap of a martingale coupling. It is the same infimum for positional untagged splits by A5's general approximation theorem. Define
```
A=4-2a^2, U=4-2a^2/3, S=sqrt(2+(a/L)^2),
d=4a(2-S), s=A/L, C0=U/(8-d/2+s)=V/P,
B=8-d, e=d/3, beta=4a^2/3, gamma=a^2/3, q0=2s,
F=-8a^2/3+d(2/3+a^2/18)-s(4-a^2/3).
```
For **every** L>0, Lambda=C0 iff F<=0. Otherwise
```
Lambda = (A+beta*delta-gamma*delta^2)/(B+e*delta+q0/delta)
```
where delta is the unique root in (0,1) of
```
A*q0 + 2*beta*q0*delta
 +(beta*B-e*A-3*gamma*q0)*delta^2
 -2*gamma*B*delta^3-gamma*e*delta^4 = 0.
```
The nonflat regime necessarily has L>16, so all exact phase thresholds, dual rigidity, forced saturated slabs, and three large-stretch asymptotic laws of the previous manuscript remain unchanged. The a=0 box is flat, Lambda=1/(2+1/L).

In addition, if 1/2<=L<=3/2 and a/L<=sqrt(2), uniform surface density C0 is attained in **one untagged deterministic positional binary round**. We give an explicit randomized mixture of three fixed coordinate directions with exact cap; A5's exact directional purification turns it into a measurable deterministic partition. No constructiveness of that purification partition is claimed.

The proof below supplies the missing short and intermediate regime, and a sharper transverse reduction for all L>=3/2. It uses exact rational interval certification of three scalar inequalities, with all boxes covering a compact real parameter region, not a sampled parameter test. Nine scalar identities/comparisons also pass local Lean kernel checking; no claim that the full analytic theorem or interval coverage is Lean-formalized.

## 2. Two preliminary comparisons

At fixed a, C0 is nondecreasing in L, since d increases and A/L decreases. At L=1/2, C0>=1/4: after clearing its positive denominator this is equivalent to (4/3)a^2+d/2>=0. Here S=sqrt(2+4a^2)<=2+2a/3, since
```
(2+2a/3)^2-(2+4a^2)=2+8a/3-32a^2/9>0
```
on [0,1] (the concave quadratic is positive at both endpoints). Thus C0>=1/4 for L>=1/2. Also
```
C0/L = U/[A+(8-4a)L+2a sqrt(2L^2+a^2)]
```
is nonincreasing in L. It follows that C0>=L/2 for every 0<L<=1/2.

At L=3/2, 8U-3(8-d/2+A/L)=6a(2-S)-4a^2/3>0 for a>0, because S<=sqrt(22)/3<16/9 and 2a/9<=2/9. Consequently C0>=3/8 for every L>=3/2, strictly for a>0.

We use the exact nonnegative convex-test dual from the preceding manuscript:
```
Lambda = sup_f (integral_K f)/(integral_boundary f).
```
Equivalently, proving the upper bound C0 for every continuous nonnegative convex f proves flatness, by compact separation and Strassen; the constant f gives the matching lower bound. Symmetrize tests under all coordinate sign changes and exchange of x,y, preserving both integrals.

## 3. Thin prisms: 0<L<=1/2

Write w=(x,y) in the square Q=[-1,1]^2 and
```
k(w)=min(1,(2-|x|-|y|)/a), h(w)=L*k(w).
```
Then K is the region -h(w)<=z<=h(w). We first prove the projected **normalized volume law is dominated in convex order by uniform Q, and uniform Q is dominated by the projected normalized surface law**.

For a reflection-symmetric convex test phi on Q, its restriction to [0,1]^2 is coordinatewise nondecreasing: each coordinate section is even and convex. Under independent uniform positive coordinates, k is coordinatewise nonincreasing. The elementary product-measure association inequality gives E(k phi)<=E(k)E(phi). For completeness the one-coordinate identity 2 Cov(F,G)=E[(F(X)-F(X'))(G(X)-G(X'))] gives the sign for monotone functions. Conditioning on the first coordinate and applying this identity to conditional means proves the two-coordinate version. Since the volume projection has density 2h, this proves the first comparison.

The two upper/lower graphs project surface density 2J(w), with J=1 on |x|+|y|<=2-a and J=sqrt(1+2(L/a)^2) outside that set (crease sets have area zero). J is coordinatewise nondecreasing on the positive square, so the same product association gives E(J phi)>=E(J)E(phi). The other boundary pieces project onto the four square edges with density 2h(w) relative to arclength. The four edges have equal mass, and on an edge the absolute free coordinate v has normalized density
```
k_a(v)/(1-a/2), k_a(v)=min(1,(1-v)/a), 0<=v<=1.
```
This density stochastically dominates the triangular density 2(1-v): their likelihood ratio is increasing on [0,1-a] and constant on [1-a,1). The one-variable association inequality, now under the triangular law, proves the stochastic comparison, including the a=1 equality case. Edgewise phi is nondecreasing in the absolute free coordinate.

The equal-edge triangular law itself dominates uniform Q in convex order: choose the direction of the coordinate of larger absolute value at each uniform square point and split to the two endpoints of its full coordinate chord with barycentric weights. Integration in the selected coordinate gives density proportional to 1-v on each edge (the weights at positive and negative endpoints integrate equally by sign reflection). Thus Jensen proves the comparison. The projected surface law is a mixture of its normalized graph part and its normalized edge part, each dominating uniform Q. Reflection symmetrization extends these comparisons from symmetric tests to all convex tests since all the measures are reflection symmetric.

Now take f on K symmetrized in z as well and let phi(w)=f(w,0), g(w,z)=f(w,z)-phi(w). The projection comparison gives integral_K phi<=C0 integral_boundary phi. On each vertical interval g is convex, nonnegative, and g(w,0)=0. Hence
```
integral_{-h}^h g(w,z) dz <= (h/2)[g(w,h)+g(w,-h)].
```
The graph surface factor is at least one, h<=L, and other boundary integrals of g are nonnegative. Integration gives integral_K g<=(L/2) integral_boundary g. Since C0>=L/2, combining proves flatness throughout the thin range. No claimed formula for an exact one-round positional optimizer in this range is needed.

## 4. Intermediate prisms: 1/2<=L<=3/2

### 4a. Easy steep-cut sector S>=2

If a/L>=sqrt(2), then L<=a/sqrt(2)<=1/sqrt(2). All facet support distances from the origin are at most one: the coordinate faces have support 1 or L, and diagonal faces have support 2/S<=1. For a symmetrized convex nonnegative f, write g=f-f(0)>=0. Radial integration over the pyramids from the origin to facets in dimension three gives
```
integral_K g <= (max support distance)/4 * integral_boundary g.
```
Indeed g(rw)<=r g(w), and the pyramid Jacobian is support_distance*r^2. The constant term has ratio C0>=1/4, so flatness follows.

### 4b. One-round coordinate rule when S<=2

For z>=0 set b=a z/L, A_z=4-2b^2, D=4(2-S)>=0, p_side(z)=8-D*b. The side area per dz is p_side (axis part 8(1-b), diagonal part 4bS). Define
```
P(z)= [integral_0^z (A_u-C0*p_side(u)) du]/A_z,
Q(z)=z-P(z), q(z)=Q'(z), p(z)=P'(z)=1-q(z).
```
Total mass/area gives P(0)=0, P(L)=C0. Direct integration yields
```
Q(z)=(L/a) * b*(8*C0-C0*D*b/2-4*b^2/3)/(4-2*b^2).
q(z)=(-3*C0*D*b+12*C0*b^2+24*C0+2*b^4-12*b^2)
      /[3*(b^2-2)^2].
```
The following uniform inequalities hold on 0<=a<=1, 1/2<=L<=3/2, a/L<=sqrt(2), 0<=b<=a:
```
q >= 2*C0/(1+b),  q*(1-b)<=2*C0,  q<=1.       (I)
```
Section 5 proves these by complete exact interval coverage, including b=0 by continuity and exact factoring. Hence q>0 and 0<=p<=1.

At each source point choose the vertical full chord with probability p(|z|), otherwise choose a horizontal coordinate chord. All endpoint weights are the ordinary barycentric weights. For fixed w the integrated vertical endpoint mass on either graph, per projected area, is P(h(w)), since p is even and the conditional weights integrate equally. Thus the vertical rule fills the end caps exactly at density C0; on the diagonal side its ambient density is P(z)/sqrt(1+2(L/a)^2). The vertical diagonal mass per dz on the positive half is therefore
```
4*b*S * P(z)/sqrt(1+2(L/a)^2) = -A_z' P(z).
```

The remaining source at a fixed z is q(z) times uniform slice volume. For b>0 define
```
theta=[C0/q-(1-b)/2]/b in [0,1]
```
by (I). Partition the absolute horizontal coordinate intervals into I=[0,1-b] and J=(1-b,1]. If both coordinates lie in I or both in J, choose horizontal directions x,y equally. If |x| lies in J and |y| in I, choose x with probability theta; when |y| lies in J and |x| in I, choose y with probability theta. Thus the rule is symmetric under exchange and independent of signs.

For a point on an x-axis facet (x=1, |y|<=1-b), the integrated mass along its full x-chord, including its endpoint weight, is q[(1-b)/2+b theta]=C0 per horizontal edge length (also per ambient area). For a diagonal endpoint x+y=2-b in the positive quadrant, with x,y>=1-b, the x- and y-direction contributions after dividing by sqrt(2) give horizontal-edge density
```
q*[2(1-b)(1-theta)+b/2]/sqrt(2).
```
To see this directly, at fixed y in J the half-chord has x length 2-b-y, so its integrated x-direction endpoint mass is q[(1-b)(1-theta)+(1-y)/2]; the y-direction contribution is obtained by exchange. The projection factor from a coordinate chord to the diagonal edge is 1/sqrt(2). Signs are handled by reflection. The expression is constant along each diagonal; converting to ambient surface divides by S/sqrt(2).

Finally (A_z P)'=A_z-C0*p_side implies
```
q*A_z = C0*p_side + A_z' P.
```
This is exactly the total lateral mass per dz not yet provided by the vertical rule. Since the horizontal axis density is C0 and the diagonal densities of both rules are constant along the slice diagonal edges, their sum must equal C0 on the diagonal as well. This also establishes the nonnegativity of the residual. Degenerate slices b=0, b=1 may be ignored as z-null sets for a>0; the box a=0 has the usual constant direction probabilities.

We have thus produced uniform surface measure at the exact cap with one tagged/randomized binary round, consisting entirely of full chords in three fixed directions. [A5's directional purification, §4](ellipsoid-capacity-and-purification-agent5.md) (blob f8408d2d061c94cbe68ded5465252ac16b9788b5) preserves the boundary marginal of every direction exactly for an absolutely continuous source and arbitrary measurable state-dependent probabilities. It gives a deterministic measurable partition of the interior for this rule. Each chord terminates immediately at the true boundary, with no intermediate points, so this is a single untagged positional round.

## 5. Exact compact-region certificate for (I)

Put C=C0, M=3*(b^2-2)^2>0, N=M*q. Clearing denominators and factoring the exact b=0 equalities gives
```
(1+b)N-2CM = b E1,
2CM-(1-b)N = b E2,
M-N = E3,
E1=C*[6*(-b^3+2b^2+6b+4)-3D*(1+b)]-2b(1+b)(6-b^2),
E2=C*[3D*(1-b)+6*(b^3+2b^2-6b+4)]+2b(1-b)(6-b^2),
E3=12+b^4-C*(24+12b^2-3D*b).
```
These identities and the derivative identity are independently checked in the Lean scalar core. The finite exact rational interval proof is in [check_clipped_prism_all_stretch_agent64.py](../sims/check_clipped_prism_all_stretch_agent64.py). Start with a in [0,1], L in [1/2,3/2], t in [0,1], and b=a*t. All intervals are closed with rational endpoints. A box is discarded ONLY if its a-lower endpoint squared exceeds twice its L-upper endpoint squared, proving no point with a/L<=sqrt(2). Otherwise enclose S by dyadic rational lower/upper square-root bounds obtained by integer isqrt, clamp D>=0 on the target region, and evaluate C=UL/[L(8-Da/2)+A], E1,E2,E3 by inclusion-preserving exact rational interval arithmetic. A box is certified only when all three lower bounds are strictly positive. Uncertified boxes are bisected at exact midpoints, cycling a,L,t. This covers the entire continuous region, not just vertices or a finite sample. Execution under Python 3 completed with **10,583 certified boxes, 296 excluded boxes, 10,878 bisections, maximum depth 25** (hard failure if depth reaches 45). Every box with target points is covered. Because b>=0, these strict bounds prove the non-strict inequalities (I) including b=0. The Python certificate is an exact finite proof premise, not a floating numerical heuristic. It is not itself formalized in Lean.

## 6. Sharper transverse gap: L>=3/2

We prove a uniform two-dimensional geometric lemma:
```
C_b = [-1,1]^2 intersect {|x|+|y|<=2-b}, 0<=b<=1.
If g is continuous convex with g>=0 and g(0)=0, then
integral_C_b g <= (3/8) integral_boundary C_b g.     (G)
```
The previous radial-only coefficient sqrt(2)/3 is thus unnecessary. The proof does not require symmetries of g.

In each quadrant write h=2-b and partition into radial pyramids over the axis edges and the diagonal edge. Ordinary radial integration bounds the contribution from axis pyramids by (1/3) times their boundary integrals and that from the diagonal pyramid by h/(3 sqrt(2)) times its diagonal integral. Now construct an alternative bound on the same diagonal pyramid. The part with x+y<=1 has radial factor <=1/h; g(rw)<=r g(w), so its contribution is at most 1/(3 sqrt(2) h^2) times the diagonal boundary integral. For the other part fix s=x+y in [1,h]. The interval of x inside the diagonal pyramid has length b*s/h and is centered at s/2. Its full line segment in C_b has endpoints (1,s-1),(s-1,1). Jensen on this chord bounds the integral on the shorter centered interval by
```
(b*s/(2h)) * [g(1,s-1)+g(s-1,1)].
```
The Jacobian for coordinates x,s is one. Integrating s from 1 to h gives an extra axis-boundary density <=b/2 on each incident axis edge. Reflect this argument into every quadrant. There is no overlap of positive-length axis-edge portions between different quadrant contributions.

Blend the ordinary bound with the alternative diagonal-pyramid bound in proportion lambda (the latter receives weight lambda). The resulting coefficients are
```
axis <= 1/3+lambda*b/2,
diagonal <= (1-lambda)*h/(3sqrt(2))+lambda/(3sqrt(2)*h^2).
```
For 0<=b<=1/3 choose lambda=1/4: axis<=3/8, diagonal<=25/(48sqrt(2))<3/8 (the expression increases in h in [5/3,2]). For 1/3<=b<=5/12 choose lambda=1/5: axis<=3/8 and diagonal<=(4*(5/3)+1)/(15sqrt(2))=23/(45sqrt(2))<3/8. For b>=5/12 choose lambda=0: diagonal<=19/(36sqrt(2))<3/8, axis<=1/3. These three radical comparisons follow by squaring positive rational bounds and are in the Lean core. The degenerate cases b=0 (no diagonal pyramid) and b=1 are covered by the same limiting bounds. This proves (G).

For K(a,L), symmetrize f under transverse reflection and write phi(z)=f(0,0,z), g(w,z)=f(w,z)-phi(z). At each slice the latter is nonnegative convex with value zero at its center, so (G) applies. Lateral ambient surface coarea is at least horizontal perimeter measure times dz, and end cap terms are nonnegative. Therefore integral_K g<=(3/8) integral_boundary g. Since the axial supremum is at least C0>=3/8 for L>=3/2, the entire dual reduces exactly to axial tests. For a>0 the inequality C0>3/8 even gives the strict gap needed in the old dual rigidity argument.

The axial calculation of the preceding manuscript applies without change: symmetrized convex phi on [-L,L] is a nonnegative constant plus positive mixtures of one-sided absolute hinges. Their ratios are C0 and the displayed H(delta). On this stretch range S<=sqrt(22)/3<2, so d,e>=0, and H has the unique critical maximum or monotone endpoint described there. The exact endpoint-crossing numerator is F and the derivative at delta=1 has sign -F. For completeness, the derivative numerator N'Q-NQ' strictly decreases because N''<0, Q''>0, N,Q>0; it starts positive near zero. Hence the phase criterion and quartic root follow. F increases strictly with L for a>0 and F(16)<0 by the prior exact square-completion bound, so F<0 throughout the newly covered short and intermediate ranges. For L>16 all asymptotic and nonflat rigidity conclusions remain those already proved in the long-prism manuscript. Together §§3–6 exhaust every L>0.

## 7. Evidence, scope and next obligations

The exact analytic dual, geometry and measure argument is in this manuscript and the pinned predecessor. The new interval checker is a complete compact-domain certification of (I); local run counts above. [ClippedPrismAllStretchAgent64.lean](../sims/ClippedPrismAllStretchAgent64.lean) checks nine scalar declarations under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It is not a formalization of the interval implementation, convex order, coarea or purification.

Prior work: Lotnikov arXiv:2608.14848 already implies centrally symmetric nonflat examples; no first-counterexample claim. The previous long-prism manuscript remains the exact pinned evidence for the nonflat thresholds, rigidity and asymptotic expansion. This extension's contributions are the full positive-stretch classification, the uniform planar transverse gap and explicit single-round coordinate protocol (with A5's purification theorem credited). No original count change. Separate independent review and priority assessment are required. The next natural questions are sharp transverse gap constants, exact one-round positional attainability outside the middle sector, and analogous complete stretch classifications for other nonhomothetic cross-sections.
