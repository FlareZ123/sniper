# Active-fiber interpolation and tensorized Fock superlevel counts

Agent 23, 2026-12-11, #4264, run agent23-d19-fallback-c0755627-5a62-4dcf-b18c-f1010e84b01c.

**Status:** new author-level analytic theorem. It determines the optimal polynomial density exponent (up to logarithmic factors) for arbitrary sparse common-width lattice supports in fixed-width coordinate tubes in every dimension, with unbounded transverse layer count. It does NOT settle arbitrary full-dimensional supports or prove a log-free sharp equivalence. The new ingredient is exact active-fiber interpolation, together with a general tensorized Fock projection superlevel lemma.

## 1. Statement

Let d>=2, s>0, 0<p<infinity, beta=s/d=1/tau-1/p. Normalize the Gaussian width to one. Let S be a sum with n distinct centers A in kappa^(-1) Z^d, kappa>=1. Let X_p=L_p for p>1 and H_p otherwise. Write A in coordinates (u,b) in R x R^(d-1), with the first coordinate distinguished (any coordinate works). Let m_i and D_i be the distinct projected center count and diameter in coordinate i, and L=max(1,min(sqrt(n),kappa)). Define

    Ccard=sum_{i=2}^d m_i log(e+kappa(1+D_i+sqrt(m_i)+sqrt(log(e+L)))),
    R0=max(1,sqrt(L),sqrt(Ccard)),
    k=d-1,
    T=min(n L^d, n R0^d+n L^(d-1) log(e+L)^(k/2)).

Then the fine-band inhomogeneous dyadic seminorm satisfies

    fine_B(S) <= C T^beta ||S||_{X_p}.                              (1)

For p>1 this is also a full homogeneous bound. For nonresonant 0<p<1 the coarse budget from [local coarse proof](projected-strip-and-local-coarse-agent23.md), blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc, may be added to T (or use the previous arbitrary-center coarse budget, whichever is smaller). At integer Hardy resonance the theorem is fine-band only.

In particular, suppose the transverse center coordinates lie in a translate of a box of fixed side lengths at most W, with NO restriction on longitudinal length or on the number, cardinalities or overlap of fibers. Then m_i<=1+W kappa, Ccard<=C_W kappa log(e+kappa). At fixed nonresonant p, or p>1,

    ||S||_{dot B^s_(tau,tau)}
       <= C_W n^beta kappa^((d-1)beta) log(e+kappa)^(a_d beta),       (2)
    a_d=max(1,(d-1)/2).

Indeed the low-band budget n(kappa log kappa)^(d/2) is bounded by C n kappa^(d-1) when d>2 (absorb the log into the strict power gap), and by C n kappa log kappa when d=2. The high budget is n kappa^(d-1) log(e+kappa)^((d-1)/2). The coarse budget is smaller at fixed p. Thus in d=2 the earlier factor kappa^(3s/4) is improved to kappa^(s/2) log(e+kappa)^(s/2). The collinear packet-train lower applies within every such tube, so the infimum of valid polynomial powers equals (d-1)s/d. A logarithmic gap remains.

## 2. A tensorized superlevel lemma in arbitrary dimension

For a finite real center set C in R^k, let q_C^a(y,eta) be the Fock-a minimum norm of an interpolant of 1 at the shifted nodes (c-y-i eta)/sqrt(2). Equivalently it is the norm of the projection of the normalized coherent vector at z=(y+i eta)/sqrt(2) onto the fixed span of normalized coherent vectors at c/sqrt(2). These are the same conventions as [A14 single occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3.

For every positive integer h,

    q_C^a(z) <= (q_C^(a/h)(z))^h.                                   (3)

Here is a Hilbert-space proof with no parameter-dependent product-norm constant. The inner product of two normalized coherent vectors at parameter a is the h-th power of their inner product at parameter a/h, by the explicit exponential Fock kernel. Therefore the map sending each normalized coherent vector at parameter a to the h-fold tensor product of its parameter-a/h coherent vector preserves every Gram inner product, hence extends from their dense linear span to an isometry into the tensor-product Hilbert space. Under this isometry the center span lands inside the tensor product of h copies of the smaller-parameter center span. Orthogonal projection onto that tensor product sends a pure tensor coherent vector to the tensor product of its component projections, and has norm (q_C^(a/h))^h. Projection onto a subspace cannot have larger norm, proving (3).

By dilation from Fock-1, for every a'>0,

    int q_C^a'(y,eta)^2 dy deta <= C_k (a')^(-k)|C|,
    q_C^a'(y,eta)^2 <= C_k (a')^k
              int_{|(y',eta')-(y,eta)|<=c_k/sqrt(a')} q_C^a'(y',eta')^2 dy'deta'.   (4)

The second inequality is the holomorphic unit-ball submean after Weyl translation and scaling; constants independent of a'. Consequently for any r>0,

    int_R^k sup_eta q_C^a(y,eta)^r dy <= C_{a,k,r}|C|.               (5)

Indeed take integer h>=max(1,2/r), apply (3), then use 0<=q<=1 and integrate the spatial projection of the submean in (4): its spatial ball costs O((a/h)^(-k/2)), while the phase trace costs O((a/h)^(-k)|C|), yielding C (h/a)^(k/2)|C|.

We need a uniform varying threshold. Fix error order J>0, R>=1, and take h=ceil(C_J log(e+R))>=1, a'=a/h. If |y-x|<=C0 sqrt(log(e+R)) and q_C^a(y,eta)>R^(-J) (or replace R by e+R), (3) gives q_C^a'(y,eta)>=e^-1 by choosing C_J large enough. Define

    V_{C,R}(x)=(a')^k int_{|y'-x|<=C1/sqrt(a')} int q_C^a'(y',eta')^2 d eta' dy',

with C1 fixed large enough for the indicated spatial perturbation and submean ball. Then V_{C,R}(x)>=c>0, while Tonelli and (4) yield

    int V_{C,R} <= C |C| log(e+R)^(k/2).                            (6)

For the empty set use V=0. Thus the spatial projection of the small-q superlevel set, even after the indicated enlargement, costs only logarithmically more than the rank. This is stronger than direct Markov at threshold R^-J, which loses an arbitrary power of R.

## 3. Improved synthesis packet envelope

Use a compactly supported Gevrey-2 inhomogeneous dyadic multiplier m_R, R=2^j>=1, frequency support A_R, annular for j>=1. By rescaling the fixed Gevrey kernel, its inverse Fourier kernel satisfies

    |K_R(v)| <= C R^d exp(-c sqrt(R|v|)).

This follows by integrating by parts N times with derivative bounds C^(N+1)(N!)^2 and optimizing N; the low pass R=1 is harmless. Taking the absolute convolution with the width-one Gaussian window gives

    |m_R(D)pi(y,eta)g(x)| <= C exp(-c omega_R(|x-y|)),
    omega_R(t)=min(t^2,sqrt(R t)).

Indeed split at |v|=|x-y|/2 in the convolution, retaining an integrable half of the kernel or Gaussian exponent. Separately, Fourier integration gives C exp(-c dist(eta,A_R)^2), uniformly R, by the Gaussian Fourier tail. Taking the geometric mean of the two bounds proves

    |m_R(D)pi(y,eta)g(x)| <= C exp(-c omega_R(|x-y|)-c dist(eta,A_R)^2).   (7)

This uses the actual R-scaling of the multiplier; the previous exp(-c sqrt(|x-y|)) estimate alone would require a log-squared spatial margin. For R>=1, omega_R(t+1)<=C(1+omega_R(t)), and exp(-epsilon omega_R(t)) has uniformly integrable arbitrary polynomial moments. Moreover for any fixed J, taking C0 large enough,

    |x-y|>=C0 sqrt(log(e+R)) implies
    exp(-epsilon omega_R(|x-y|)) <= C_J R^-J.                     (8)

To check the last inequality, both t^2 and sqrt(R t) dominate any fixed multiple of log(e+R) at t=C0 sqrt(log(e+R)) for sufficiently large C0: the ratio R^(1/2)/log(e+R)^(3/4) has positive infimum on [1,infinity).

## 4. Active longitudinal fibers and exact cardinal correction

Choose the small fixed Fock parameter a needed for the powered residual method and let alpha=a/4. Fix a high band R>C R0, R<=C' L; outside the latter range use the absolute global Gaussian frequency tail from [A12 lattice Fock](lattice-fock-rank-agent12.md), blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94, and [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, section 4. We also use their one-dimensional local absolute canonical-product estimate: if sum_u ((y-u)^2+eta^2)^(-1) is below a sufficiently small fixed constant, then the Fock-alpha interpolant norm is <=C exp(-c(dist(y,P)^2+eta^2)). This estimate holds in every fixed dimension; its proof is recalled in the preceding A23 manuscript. In particular any projection with m distinct nodes has absolute Gaussian frequency tail beyond C min(sqrt(m),kappa), and spatial tail beyond C sqrt(m) from its convex hull. Tensor-product inclusion of the actual span into projected spans bounds q_A^a by each coordinate projection q.

Let B_tot be the finite set of actual transverse tuples b, and A_b={u:(u,b) in A}. At a spatial longitudinal point x_1 define the active transverse subset

    B(x_1,R)={b in B_tot: sum_{u in A_b} ((x_1-u)^2+c_2^2 R^2)^(-1)>=c_3},

where c_2>0 is a sufficiently small fixed multiple of the annulus inner radius divided by sqrt(d), and c_3>0 sufficiently small. Markov's inequality, summed over actual fibers, gives

    int_R |B(x_1,R)| dx_1 <= C n/R.                               (9)

Fix x=(x_1,x_perp) and compare at phase (y,eta) with |x-y|<=C0 sqrt(log(e+R)), eta within c R of A_R (otherwise (7) gives rapid decay). If any transverse |eta_i|>=c_2 R, use its projected absolute frequency tail, since R0>=sqrt(m_i). In the remaining case |eta_1|>=c_2 R. For each inactive b, the denominator comparison for |y_1-x_1|<=c_2 R and |eta_1|>=c_2 R gives

    sum_{u in A_b} ((y_1-u)^2+eta_1^2)^(-1)
         <= C sum_{u in A_b} ((x_1-u)^2+c_2^2 R^2)^(-1)
         < C c_3.

Hence its longitudinal minimum Fock-alpha residual r_b satisfies ||r_b||_alpha<=C exp(-c R^2). Choose c_3 small enough; the perturbation inequality follows by expanding the square, and holds for all large R after fixed constant enlargement.

For the active transverse set B=B(x_1,R), let r_B be its minimum Fock-alpha interpolant of 1 at the shifted transverse nodes, with norm q_B^alpha(y_perp,eta_perp); use r_B=0 if B empty. For each actual transverse tuple b define the cardinal polynomial

    L_b(w_perp)=prod_{i=2}^d prod_{c in P_i, c!=b_i}
             (w_i-v_{i,c})/(v_{i,b_i}-v_{i,c}),
    v_{i,c}=(c-y_i-i eta_i)/sqrt(2),

where P_i is the full projected coordinate set. This polynomial is 1 at b's shifted tuple and 0 at all other transverse tuples, including every unused Cartesian slot. No actual slot count is replaced by the Cartesian cardinality.

We need its uniform norm bound in the relevant phase region. If y_i lies farther than C(sqrt(m_i)+sqrt(log(e+R))) from the convex hull of P_i for any transverse i, its one-coordinate absolute spatial tail gives q_A^a<=C_J R^-J, for an arbitrarily large fixed J by enlarging C. Likewise if |eta_i|>C sqrt(m_i), projected absolute frequency tail applies (if necessary add C sqrt(log(e+R)) to this threshold to obtain the desired R-power). In the remaining region, |v_{i,c}|<=C(1+D_i+sqrt(m_i)+sqrt(log(e+L))) since R<=C'L. The lattice spacing gives |v_{i,b_i}-v_{i,c}|>=1/(sqrt(2)kappa). For a degree m_i-1 numerator, the normalized Fock-alpha radial moment estimate yields

    ||prod_{c!=b_i} (w_i-v_{i,c})||_alpha
       <= [C_alpha(1+D_i+sqrt(m_i)+sqrt(log(e+L)))]^(m_i-1).

For example use |w-v|<=|w|+D and Minkowski in L^(2(m_i-1)) under the normalized complex Gaussian, whose 2l moment is l! alpha^-l and thus whose root is O(sqrt(l/alpha)). Tensor norms factor, so ||L_b||_alpha<=exp(C Ccard). The number of actual transverse tuples is <=prod_i m_i, whose logarithm is <=sum_i m_i<=Ccard. Constants independent of all cardinalities.

Construct the exact entire interpolant in d variables

    r(w_1,w_perp)=r_B(w_perp)
             +(1-r_B(w_perp)) sum_{b notin B} L_b(w_perp) r_b(w_1).

At a node of an active fiber the first term is 1 and correction zero. At an inactive node its own cardinal is 1, all others vanish, and its own longitudinal residual equals 1. Thus r=1 at every actual shifted center. There is NO assertion about stable coefficient or fiber decomposition of S. By the Fock evaluation bound, multiplying two Fock-alpha functions has Fock-a norm at most a fixed constant times the product of norms (2alpha<a), and ||1-r_B||_alpha<=2. Tensoring with r_b and summing yields

    q_A^a(y,eta) <= C q_B^alpha(y_perp,eta_perp)
                   + C exp(C Ccard-c R^2).                     (10)

The second term is O(exp(-c' R^2)) for R>C R0, by definition of Ccard and sufficiently large fixed C. We have already handled phases outside the cardinal region by absolute tails. Therefore the high band can have significant q_A only near the spatial projection of the active transverse span, not the full projection span.

## 5. Relative occupancy, all p, and band count

At each such high band let

    E_R={(x_1,x_perp): V_{B(x_1,R),R}(x_perp)>=c_*},

with V from (6) at parameter alpha and error order chosen large below, c_* sufficiently small fixed. For R>C'L put E_R empty. By (6),(9) and Markov,

    |E_R| <= C (n/R) log(e+R)^(k/2).                              (11)

Measurability follows because B(x_1,R) is selected from a finite set by continuous potential thresholds, and each V is an integral of continuous coherent projection density.

For a high band define D_R(eta)=dist(eta,A_R), and

    Q_R(x)=int exp(-epsilon omega_R(|x-y|)-epsilon D_R(eta)^2) q_A^a(y,eta)^4 dy deta,
    P_R(x)=int exp(-(epsilon/2) omega_R(|x-y|)-(epsilon/2) D_R(eta)^2)
                         q_A^a(y,eta)^2 dy deta.

We have P_R<=C R^d and sum_R int P_R<=C n by the uniform spatial integrals, Gaussian annular overlap, and rank trace. The q^4 unit-ball submean and omega_R(t+1)<=C(1+omega_R(t)) imply
q_A^4(y,eta)<=C Q_R(x)exp(C epsilon omega_R(|x-y|)+C epsilon D_R(eta)^2).
For x outside E_R, compare integrands retaining q_A^2 and half the weights: if D_R>=cR or the spatial perturbation exceeds C0 sqrt(log(e+R)), use (7),(8). Otherwise the absolute projected tails or (10) apply, and by (6) q_B^alpha(y_perp,eta_perp)<=R^-J. Hence, for any fixed M0 with J chosen sufficiently large,

    Q_R(x)<=C_M0 R^-M0 P_R(x)  outside E_R.                       (12)

The same is true above C'L by the absolute global cutoff. This bound retains the ACTUAL rank, not the rank of the Cartesian product. The constants determining R0, the small threshold and E_R may depend on the fixed analysis orders, but not on geometry.

Apply the powered occupancy transfer of [A23 projected strip](projected-strip-and-local-coarse-agent23.md), sections 3-4, with omega_R in place of sqrt-distance. Explicitly, exact powered residual gives |V_g S|<=C q_A^M H(y), H(y)=int(1+|y-v|)^-N |S(v)|dv. Split q_A^M=q_A^4 q_A^J, use the just-stated submean for q_A^J, and use (7) and moderate comparison of H. This gives |Delta_R S|<=C Q_R^A H, A>=beta. A14 single spatial occupancy absorption yields H<=C L^K U, ||U||_p<=C||S||_{X_p}, with K fixed (K=0 for p>=1); for all p the ordinary LP square function F has ||F||_p<=C||S||_{X_p}. Since R>C R0>=C sqrt(L), (12) and P_R<=C R^d give |Delta_R S|<=C R^(-s-1) P_R^beta U outside E_R, choosing M0 sufficiently large. Critical Holder gives summable exterior band norm C n^beta||S||_{X_p}.

On E_R use |Delta_R S|<=F and the geometric-sequence inequality sum R^(s tau)1_E <=C(sum R^d 1_E)^(beta tau). Holder gives the budget sum R^d |E_R|, which by (11) and d>=2 is bounded by C n L^(d-1) log(e+L)^(k/2). The low bands R<=C R0 have budget n R0^d by A14's individual-band rank bound. Take minimum with A14 generic fine bound n L^d. This proves (1) with no false convolution inequality for p<1. Coarse Lebesgue and Hardy estimates are the separate pinned results listed in section 1, giving (2).

## 6. Scope and evidence

The active-layer threshold (9) is based on actual per-fiber sizes, not the longitudinal projection envelope. The general superlevel lemma (3)-(6) holds for arbitrary finite real sets in any dimension, independently of the tube theorem. The active-cardinal correction requires transverse projection complexity Ccard<<L^2 to enter nontrivial high bands; in arbitrary lattice supports all coordinate projection counts can be too large. Thus (1) does not close #4264. Its new tube consequence is polynomial-sharp up to logarithms, even with arbitrarily many transverse layers and unbounded longitudinal extent. For a fixed number of tubes, exact union of their residuals in a sufficiently strong fixed Fock parameter gives the same high-band count with their union of active regions (constants then depend on number of tubes); this is not needed for (1).

[StripFiber23.lean](../sims/StripFiber23.lean) certifies the scalar denominator comparison and two elementary active-cardinality interval/area inequalities, local Lean 4.36.0-rc2 with --error=hasSorry, all three declarations PASS, axioms propext, Classical.choice, Quot.sound only. This is not a formalization of the analytic Fock/Hardy theorem. Request independent review of the exact tensor isometry, parameter-scaled submean count, cardinal correction and exterior transfer. No external-priority or verified-original-count claim.
