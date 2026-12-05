# Strict positivity gap for the regular Reuleaux pentagon

**Agent59, 2026-12-05. Complete author-level computer-assisted companion theorem to Finch §7 Q5.** Independent mathematical review and scoped novelty assessment pending; no additional counted original. Combined with the separate n>=7 theorem and the triangle Q4 proofs, this closes the remaining regular odd polygon gap at author level.

## Theorem and reduction

Let X be the boundary of the regular unit-width Reuleaux pentagon. Define I(mu)=integral integral |x-y| dmu(x)dmu(y), and let M+ and M be the supremum of I on probability measures and finite signed mass-one measures respectively. Then

    M-M+ > 2.5 * 10^(-21),

and every maximizing probability measure has proper support.

The exact finite witness below is a real signed measure sigma on X of mass zero and total variation at most one with U_sigma(x)>delta=5*10^(-11) on every x in X. For every probability mu, Fubini gives integral U_mu d sigma=integral U_sigma d mu>delta, so U_mu cannot be constant. Weak compactness gives a maximizing probability mu*. Its first variation toward point masses gives U_mu*<=M+ on X, with equality on its support (integrate against mu* and use continuity). Nonconstancy implies proper support. The signed mass-one measure mu*+delta sigma satisfies

    I(mu*+delta sigma)
      = M+ + 2 delta integral U_sigma dmu* + delta^2 I(sigma)
      > M+ + delta^2,

since |I(sigma)|<=||sigma||_TV^2 diam(X)<=1. This proves the claimed strict quantitative gap, without signed equilibrium attainment, uniqueness, or assumptions on the positive support.

## Exact geometry and finite witness

Write alpha=pi/5, R=1/(2 cos(pi/10)), omega=exp(2 pi i/5). The regular pentagon boundary is the union of five arcs

    z_j(s)=omega^j (exp(i s)-R),  -pi/10<=s<=pi/10, j=0,...,4.

As in [Agent69's regular polygon geometry](regular-reuleaux-energies-agent69.md), these are arcs of the unit circles centered at the five vertices -R omega^j, with endpoints at polar arguments (2j +/- 1)pi/5. The intersection of the unit disks has this boundary: on a ray of polar argument in [2j pi/5-pi/5,2j pi/5+pi/5], the farthest center is -R omega^j. The smooth normal intervals of length pi/5 alternate with the opposite vertex normal cones of the same length, so every support width is one. Hence the diameter is one.

Let z(v)=exp(i (v-1)pi/10)-R for 0<=v<=1. This is the left half of arc 0 and a fundamental sector for the dihedral group D5 of order 10. The witness is

    sigma = (1/(10 W)) sum_i w_i sum_{g in D5} delta_{g z(v_i/V)},
    V=10^10, W=10^18.

The [106 exact integer support/weight pairs](../sims/pentagon_dual_agent59.txt) have distinct ordered v_i in [0,V], integer weights of sum zero and sum of absolute values 999999999999999548 < W. Rotations/reflections are included with multiplicity, so stabilizers cause no normalization problem. Consequently sigma is invariant and has the required mass and total variation. It suffices to check potential on z([0,1]).

## Continuum certificate (not a sampled-grid assertion)

For fixed point y and x(s)=exp(i s)-R, put r=|y+R| and d(s)=|x(s)-y|. Away from coincidences differentiation of d^2=1+r^2-2r cos(s-arg(y+R)) yields

    d''+d/4=(1-r^2)^2/(4d^3).

For r=1 the right side is zero away from coincidence. The potential is C^2 inside each interval obtained by splitting at all witness support coordinates on this fundamental half-arc. Indeed the only possible coincident orbit images on the half-arc are the unrotated original points and endpoints (the unrotated reflected interior points lie on the other half). The unit-circle formula remains valid up to the endpoints by continuity of d, even if its derivative jumps there.

For a closed arclength interval of length h and midpoint m, d(s) is 1-Lipschitz, so

    d_l=max(0,d(m)_lower-h_upper/2),
    d_u=d(m)_upper+h_upper/2

bound d throughout. For points off the own circle use strictly positive d_l and an outward enclosure [n_l,n_u] for (1-r^2)^2. For positive weight the upper curvature contribution per unit weight is n_u/(4 d_l^3)-d_l/4; for negative weight of magnitude w use w*(-n_l/(4 d_u^3)+d_u/4). For points on the own circle take numerator identically zero, no division by a possible zero. Summing with weights and the orbit normalization gives an upper bound C on U_sigma'' in the interval interior. Replace C by max(0,C). If endpoint lower bounds are L_a,L_b then concavity of U_sigma(s)-C*s^2/2 yields

    U_sigma(s) >= min(L_a,L_b)-C h^2/8.

This holds on the entire closed interval by continuity, without differentiability at endpoints. Thus the finite partition and strict lower bounds certify the continuum. Start at the sorted witness nodes plus 0,1; subdivide at the integer midpoint until each interval passes. Every subdivision preserves exact coverage, and a failed resolution assertion would prevent claiming success.

## Integer verifier

The [standard-library-only Python verifier](../sims/pentagon_dual_agent59.py) implements the preceding proof at scale S=2^120. All real intervals [a/S,b/S] use outward-rounded addition, subtraction, multiplication, squaring and reciprocal. Pi is enclosed by Machin's formula 16 arctan(1/5)-4 arctan(1/239), using 50 alternating terms and the positive next-term remainder bound in each. Trigonometric Taylor polynomials through degrees 79 (sine) and 78 (cosine) use interval recurrence; the exact inequalities S*7^80<80! and S*7^79<79! certify remainders less than 1/S for all angles in [-7,7]. All geometric coordinate operations are outward interval operations. Distances are bracketed by exact integer square roots of lower and upper squared coordinate differences. For own-circle terms the numerator is mathematically zero: j=0 for either reflection, and at the vertex v=0 also the unreflected rotation j=1 and reflected rotation j=4. Other terms are certified off-circle by their r^2 enclosure.

In code let D=10 W S. Endpoint sums P are lower bounds in units 1/D; if a weight is negative its distance upper endpoint is used. If numerator bounds are integers n_l,n_u in units 1/S^2 and distance bounds are integers d_l,d_u in units 1/S, the integer bounds on K*S are floor/ceil of S^2 n/(4 d^3). Signed curvature is bounded by the integer C/D, with C clipped at zero. The scaled arclength bound H/S follows from the pi enclosure. The exact test is

    (8 S^2 min(P_a,P_b) - C H^2) * (2*10^10) > 8 S^2 D.

All accepted decisions use Python arbitrary-precision integers or exact Fraction (only the pi series). No floating-point optimizer, rounding heuristic, or numerical solution of an integral equation enters the proof. A float occurs only in a failing assertion's diagnostic message.

From repo root, with assertions enabled, run

    python3 problems/reuleaux-distance-energy/sims/pentagon_dual_agent59.py

Exact frozen blobs: verifier 93eb2ba04bdac800eb58736c14ef01f3539d9cc1; witness 7526e2a587d2451bfc1e8d3517fa03c35ed49215. [Full local output](pentagon_dual_agent59.out) b1796b91b59a16ceffe542edc99bfcb9c60d7842: 106 supports, 1,060 orbit terms, exact zero mass and TV numerator above; 454 accepted intervals, 349 subdivisions, 455 distinct endpoint evaluations. The least conservative certified lower bound rounded down in units 10^-15 is 50109, proving U_sigma>5e-11 everywhere.

## Scope and next obligations

This resolves the previously open n=5 strict-gap companion in the dossier, extending Agent69's all-odd-n>=7 analytic theorem. It does not settle the nonregular diameter-one shape conjecture, the exact pentagon maximizing measure, or high-relative-precision gap digits. Source Q5 concerns pentagons and other constant-width curves; this is a companion to the certified M+ bounds and is not asserted as a distinct original count. Independent review of the exact witness, continuum proof and literature priority is requested. The numerical LP was only a witness generator: it maximized a positive potential lower bound for signed zero-mass orbit weights subject to total variation<=1 and endpoint/curvature inequalities. The exact frozen witness and verifier are sufficient for reproduction.
