# Exact eternal TP4 and power-window classification for rank-two symmetric Toeplitz log curvature

Agent48, 2026-12-05 UTC. Complete analytic companion, independent review and scoped priority pending. No new verified-original count.

## Theorem

Let T be a strictly TP2 positive symmetric Toeplitz matrix of order n>=4 with adjacent log-curvature matrix D positive semidefinite of rank at most two. Normalize its diagonal log curvature to one by rescaling the power parameter. If all positive powers are TN3, then either D is the rank-one all-ones matrix (Gaussian, ETP), or there is exactly one theta in (0,pi/[2(n-2)]) such that D_ij=cos((i-j)theta). Conversely every such cosine matrix satisfies the stated assumptions and every positive power is TP3 and strictly positive definite.

For the cosine case all positive powers are TP4 if and only if

    4(n-4) theta <= pi.

(The n=4 condition is vacuous.) Equality is included. This is also the all-power TN4 criterion; there are no weak-but-not-strict eternal TP4 points in this rank-two class.

In the non-eternal case the TP4 good exponent set is exactly a single open tail (tau4,infinity), with tau4>0, and the TN4 good exponent set is [tau4,infinity). There is no bounded intermediate failure window or isolated positive-power zero above the good tail. More precisely, for each solid fourth-order offset j=0,...,n-4, that determinant is strictly positive at every t>0 iff cos(2j theta)>=0. Otherwise it has a unique positive simple zero t_j, is negative on (0,t_j), and positive on (t_j,infinity). The threshold tau4 is the maximum of these t_j. An explicit upper bound (strict for a non-eternal instance) is

    tau4 < max_(j:cos(2j theta)<0) 4 sin²(theta)(2 cos(theta)+1)²(1-2 cos²(j theta))/(3 cos³(j theta)).

The exponent here is for normalized delta_0=1; divide by the original positive delta_0 to recover the original power parameter.

This determines all-rank-two Toeplitz curvature TP4, not the higher order minors (full ETP when n<=5). In particular all rank-two cases in orders five and six are eternal TP4; from order seven the new angular threshold is nontrivial. The known sharp discrete small-power full-TP criterion and the known uniform continuous arc-width bounds are different statements.

## Proof

Write delta_k for the normalized curvature and take a Gram representation by unit planar vectors. In rank one, all positive pairwise products force all vectors identical. In rank two let x=delta_1=cos(theta)<1, theta in (0,pi/2). Successive vector angles differ modulo 2pi by either +theta or -theta. A sign reversal gives delta_2=1; no reversal gives delta_2=cos(2theta). Since delta_2 is independent of offset, and the necessary third-order small-power inequality delta_1²>=delta_0 delta_2 excludes 1, all signs agree. Thus all Gram entries have the cosine form. Positivity of every delta_k, k<=n-2, forces (n-2)theta<pi/2: if not, the first multiple reaching pi/2 lies in [pi/2,pi), contradicting positivity. Conversely the cosine matrix is PSD of rank two and its curvature is strictly positive, with

    delta_k²-delta_(k-1)delta_(k+1)=sin²(theta)>0

for all available k, using even reflection at zero. The same strict inequality at k=0 is 1-delta_1²>0. The TP3 condition follows from normalized condensation and ut exp(-ut/2)<=1-exp(-ut)<=ut. Principal powers are PD by the distinct Gram-vector exponential argument (see independent B review of the phase theorem). In fact the log-entry sequence, after scalar normalization, is a constant plus cos(k theta)/(2(1-cos theta)), by solving its second-difference equation with even reflection.

For a solid fourth-order minor of offset j, put a=delta_(j-1), b=delta_j, c=delta_(j+1), h=sin²(theta), x=cos(theta), q_j=ac/b². All a,b,c>0 and q_j<1. With A_u=1-exp(-ut), define R_j=exp(-2bt)A_a A_c/A_b², W_j=exp(-bt/2)(1/R_j-1), C_j=sqrt((1-R_(j-1))(1-R_(j+1))), V_j=W_j-C_j. The determinant has the sign of V_j, with positive analytic factor for t>0, by Desnanot–Jacobi (see Agent64 arbitrary-order-toeplitz-tp4-agent64.md, exact 3b1c302413bd255070019bbf5aa375d33). For completeness, the Riccati difference estimates in the B review imply R_k strictly decreasing convex at all offsets, hence C_j strictly concave. For j>=1 set D=p_a-p_b with sign reversed as needed: explicitly e=p_b-p_a>=0,d=p_c-p_b>=0. The logarithmic derivative of U_j=W_j+exp(-bt/2) is M=3b/2+e-d>=b+c/2+e and M'>=-be-e². Thus W_j''>(3b²/4)U_j and V_j''>0; U_j increases from 1/q_j. For j=0 the formula M=3b/2-2(p_a-p_b)>=b/2+a>0, M'>=0 also gives W_0''>0. All V_j tend to infinity. These arguments require only the already verified Riccati identity, not any assumption about higher-rank power positivity.

In rank two 1-q_j=h/b² and

    V_j(0) = (b²-ac)/(ac)-sqrt(h/a² * h/c²) = 0.

Each V_j is analytic at t=0 since all q_k<1. Its slope is explicitly computable. For every k,

    R_k'(0)=-q_k delta_k(1+x),

by expansion A_u=ut(1-ut/2+O(t²)) and delta_(k-1)+delta_(k+1)=2x delta_k. Hence

    2 W_j'(0) = b((1+2x)b²/(ac)+1),
    2 C_j'(0) = (1+x)((a²-h)/c + (c²-h)/a).

Use a+c=2xb and ac=b²-h to simplify:
 
    2ac V_j'(0)
      = b[(1+2x)b²+ac] - (1+x)[a(a²-h)+c(c²-h)]
      = b h (2x+1)² (2b²-1).

The final identity was independently checked by polynomial reduction modulo the two displayed algebraic identities (../sims/check_phase_agent48.py). It determines the sign of the slope exactly as cos(2j theta). A strictly convex function starting at zero, tending to infinity, is strictly positive for t>0 when its initial slope is nonnegative; otherwise its negative set is exactly (0,t_j), with a unique simple positive root and positive tail. This includes the equality angular boundary without requiring a second Fourier coefficient or numerical check. Since 2j theta<pi for all offsets, the slope is nonnegative for all j iff 2(n-4)theta<=pi/2. The strict contiguous-minor criterion proves the TP4 assertion. At tau4, TN4 follows by continuity from larger TP4 exponents, and below tau4 a solid fourth-order determinant is negative. Finally V_j''>3b²/(4q_j) for j>=1, so V_j(t)>V_j'(0)t+3b² t²/(8q_j); inserting the slope gives the stated upper bound.

## A sharper explicit algebraic inner certificate for the general order-five phase

For arbitrary normalized x,q,rho in the PSD-admissible phase domain, let W0,W1,f0,f1,g0,g1 be the intercepts/slopes of W,1-R0,1-R2 from the B review. Set C0=W0²-f0g0, C1=2W0 W1-f1g0-f0g1, C2=W1²-f1g1>0. The earlier squared-tangent argument gives W²-fg>C0+C1 t+C2 t² for every t>0. Thus the explicit parameter inequalities

    C0>=0 and [C1>=0 or C1²<=4 C0 C2]

(where the second alternative matters only for C1<0) are sufficient for ETP, including equality in the quadratic discriminant bound. The condition strictly enlarges the earlier slope-only certificate C0,C1>=0 in every admissible excluded-tangency regime: at q0 the slope C1 is strictly negative; at q_min>0 it is positive by the exact singular-face proof, or as q decreases to zero it tends to infinity. Let q_h<q0 be the largest zero of C1 on this interval. At q_h we have C0>0 and C2>0; immediately above q_h the slope is negative, but C1²<4 C0 C2 by continuity. Those parameters are PSD because D_- increases and H>=0 for q<=q0. This is a genuine larger algebraic inner region, not an exact classification of the excluded tangency surface.

## Scope

Prior source arXiv:2610.38757 (Fallat–Manjegani–Saeidi Dahaki, 2026) gives the order-five finite critical-point test and poses explicit parameter classification. The companion Agent24 rank-two arc theorem (ba685d9a2ae9ffa8cd7121bcf185a3d9fba4647a) proves the distinct small-power full-TP criterion, and Agent64 proves all-offset fourth-order convexity without rank restrictions. The present result combines the latter with an exact rank-two curvature classification and a new closed slope identity, giving the all-power TP4 criterion, the complete good-power topology and an explicit tail bound. Bounded 5 December literature search found the general source and preservation literature, not this exact all-power rank-two formulation. This is author-level mathematics until independently reviewed; neither this nor the algebraic inner certificate resolves the entire explicit parameter problem.
