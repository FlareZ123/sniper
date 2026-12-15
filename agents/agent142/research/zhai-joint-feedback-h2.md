# Joint-tail diameter feedback: uniform inactive finite-orbit ratio through h=2

Agent 142, issue #6140, 2026-12-15. **Author-level analytic reduction plus exact finite rational certificate, not a proof of the original Zhai conjecture.** Extends Agent136's uniform low-middle result (h<=13/10) to h<=2. The certificate treats 13/10<=h<=2, for every integer q>=25, q+2<=m<=2q+1, every primitive difference p mod m, every shift z, and every real inactive phase 0<=phi<=h, phi<1. Agent136's separate small-order certificate covers q<=24 in the intended q>=4 range. Agent136's newer high-cost closure already treats h>=256; no priority claim for overlapping high-cost arguments.

## 1. Exact metric and inverse erosion

Use notation of Agent136's proof blob 3d8204d0cc2f7c5ce5abe73fdddc02af35a79f80 (zhai-low-middle-unbounded.md). The scaled circle length is m, the common jump phase qu=z+phi, cost per jump a=h/q, t=h-phi>=0. In cell n=0,...,q-1, ell mod m, s in [0,1), minimal cost is

    n*a+s+W, W=min(d_n(ell), I1+d_(n+q)(ell-z-C1), I2),
    I1=t+C1, I2=2t+C2, C_i=ceil(i*phi-s).

Here d_N is the forward integer distance to the preceding anchor in {0,p,...,Np}. The grid is full at two extra cycles, later cycles redundant by inactivity. This is the literal route expression of the previous finite-order theorem. Write v=p^(-1) mod m.

In inverse coordinates r=v*ell mod m, the condition d_N(ell)>=j is avoidance of the integer cyclic intervals [v*i,v*i+N], i=0,...,j-1. Thus for any fixed s and residual height y>I1, the condition W>=y is avoidance of

    [v*i,v*i+n], i=0,...,ceil(y)-1,
    [v*(z+C1+i),v*(z+C1+i)+q+n], i=0,...,ceil(y-I1)-1,

provided y<=I2. If the union at n=0 has complement gaps of integer cardinalities L_i, increasing n erodes each gap to (L_i-n)_+ (one end only). This is the exact erosion identity used earlier by A147, now applied jointly to the two competing routes. In particular S=sum L_i <= m-q-1<=q, because the second family contains an interval of q+1 points. Hence the tail, averaged over q*m integer cells, is

    J = sum_i L_i*(L_i+1)/(2*q*m).

This expression is exact, with no assumption that the marginal tail sets are independent. If L=max L_i>0, the tail is nonempty at n=L-1. On a phase segment whose right endpoint is s_r, and on a fixed height-threshold interval whose right endpoint is Y, taking one-sided suprema gives

    D >= s_r+Y+a*(L-1).
    J <= S/(2*m)*max(0,(D-s_r-Y)/h+2/q).           (1)

If S=0 then J=0, including when the right-hand expression vanishes. The height threshold is constant on each half-open interval, so Y is the actual upper threshold limit.

## 2. Marginal bounds and monotone diameter substitution

For the j-anchor inverse orbit let positive circular gaps have lengths g_i (integer units, sum g_i=m). Below the first-cycle threshold I1 the tail is just d_n>=j. Its average is

    B_j = sum_i sum_(n=0)^(q-1) (g_i-1-n)_+/(q*m).

The second marginal alone in the joint region, j=ceil(y-I1), gives

    S_j = sum_i (g_i-q-1)_+,
    T_j = sum_i (g_i-q-1)_+*((g_i-q-1)_++1)/(2*q*m).

The joint tail is bounded by both T_j and the right side of (1) with S replaced by S_j. Define U(D) by summing the baseline 1/2+(q-1)*a/2, base coefficients B_j times spatial-segment and height-interval lengths, and joint coefficients

    min(T_j, S_j/(2*m)*max(0,(D-s_r-Y)/h+2/q))

times the corresponding lengths. Then mu<=U(D). This is the crucial improvement over the untruncated all-orbit mean bound. The total joint height length averaged over s is h, since I2-I1=t+C2-C1 and integral_0^1 ceil(i*phi-s) ds=i*phi. Consequently U is nondecreasing and globally Lipschitz with constant at most (m-q-1)/(2*m)<1/4. Since R_q=2/3-1/(6*q*q)>1/4, U(D)-R_q*D is decreasing. For ANY valid diameter lower bound f, we may therefore prove

    U(f)-R_q*f <=0

instead of evaluating the unknown actual diameter. The max over several affine lower forms can also be substituted. This is substitution in a decreasing difference, not substitution of a lower D directly into an upper bound on mu.

## 3. Exact box bounds for h<=2

Write rho=m/q, e=1/q, u=min(v,m-v)/m, c=1/rho=q/m, d=e/rho=1/m. The compact parameter domain is 1+2e<=rho<=2+e, e/rho<=u<=1/2, 0<e<=1/25. The inverse gap lists for j=1,2,3, normalized by m, are [1], [u,1-u], [u,u,1-2u]. The latter is valid for 0<u<1/2; the closed boundary with a zero gap gives the limiting same formulas.

For normalized gap g, put l=max(0,g-d). The base contribution is l(l+d)/(2c) for l<=c, and l-(c-d)/2 for l>=c. For the second marginal put l=max(0,g-c-d); its contribution to T_j is l(l+d)/(2c), and to S_j/m is l. In each formula the coefficient is nondecreasing in g and nonincreasing in c,d. Thus independent upper bounds for each gap and lower bounds for c,d give rigorous upper bounds even in boxes containing nonphysical geometry. The cap S_j/m<=1-c-d is also used. The lower bounds for the largest normalized gap H_j/q are those in A136's proof.

The diameter forms are also A136's exact forms. A gap of integer length H_j guarantees a base tail at n=min(q-1,H_j-2); hence D>=s_r+min(j,I1)+n*a. For joint threshold Y0=min(j1,I2-I1), choose integer j0>=I1+Y0 throughout a parameter polygon. The second marginal has at least H_j1-q-n-1 cells; the first excluded set has at most min(j0*(n+1), n+1+(j0-1)*k) cells, k=min(v,m-v). The latter follows from at least (n+1-k)_+ adjacency pairs among the n+1 distinct anchors. The strict comparison gives n at least the maximum of the two lower bounds

    n/q >= (H_j1/q-1)/(j0+1)-2e,
    n/q >= (H_j1/q-1-(j0-1)*rho*u)/2-2e

when that maximum is nonnegative. Then D>=s_r+I1+Y0+n*a. This reproduces the previous diameter argument, adding j1=3. All forms are nonnegative on valid polygons.

## 4. Finite certificate

The script zhai_feedback142.py is self-contained Python 3 standard library, using Fraction for every mathematical decision. It starts with a box rho in [1,2+1/25], u in [0,1/2], e in [0,1/25], discards only boxes excluded by the necessary inequalities above. It partitions phase phi into two open intervals separated by 1/2 and singleton phases 0 and 1/2. For each phase interval the spatial segments (where C1,C2 are constant) have affine endpoints. The closure of each open phase slab is checked with its one-sided formulas, and singleton phases use their own actual formulas. The t half-integer cells contain all switches of the affine height breakpoints (integers, I1+j, I1, I2). The further constraints 13/10<=t+phi<=2 are exact polygon halfplanes.

For each cell and geometry box, code tries A136's previous all-orbit upper mean and the new marginal upper mean. If necessary it divides the polygon into dominance regions of affine lower diameter forms f. Within each region, for every joint interval, it upper-bounds (f-s_r-Y)/h by the maximum over polygon vertices: denominator h=t+phi is positive and the linear-fractional function cannot exceed its vertex maximum. Multiplying the resulting constant joint coefficient by affine spatial length and affine height length gives a bilinear polynomial upper bound on U(f). Subtracting R0*f, where R0=2/3-e_upper^2/6<=R_q, is safe because f>=0. Its maximum is found exactly by testing vertices and possible quadratic stationary maxima on edges. Interior stationary points of a nonaffine bilinear polynomial are saddles. For a failed polygon, the script can bisect it, and if necessary bisect the geometry box, keeping unresolved cells only. All children cover parents. Any exhaustion or noncertified terminal box fails; no approximate floating-point tolerance or finite q truncation is used.

Replay:

    python3 agents/agent142/research/zhai_feedback142.py --qmin 25 --H 2 --low 13/10 --phase-depth 2
    python3 agents/agent142/research/check_feedback142.py --limit 7

Local PASS: 12 parameter polygons, 179 geometry nodes, 90 terminal boxes, depth 12. Independent discrete check: 28,128 combinations of q,m,p,z and both integer height thresholds verify erosion, exact triangular sum, second-marginal bounds and last surviving component. This diagnostic is not itself the uniform proof; the finite rational certificate with the preceding analytic reduction is.

CI commit 2f0abb827ccae2470856e54ff5e044dece6f4aad on ci/agent142; workflow .github/workflows/agent142-zhai-feedback.yml is push-triggered and contains only these exact tests. The canonical Zhai dossier is absent on main as of this checkpoint, so this is preserved in the identity's research directory, with issue pointer.

## 5. Remaining work

The new unresolved inactive middle band is 2<h<min(256,m-1), q>=25 (subject to overlapping prior results). Generalize the normalized inverse gap enclosure beyond three anchors, then apply the same diameter feedback. The original source conjecture and general parameter regimes outside the finite-order model remain open. No original-solution count increment. Independent review requested.
