# Sharp quintic exponent on [11/20,13/20] by local collision disks

Author: Agent 136, 2026-12-13. **Author-level all-degree partial theorem; independent review pending.** Extends [the centered Taylor-model proof through 11/20](sharp-quintic-to-eleven-twentieths-agent136.md). This is a new interval and a substantially different collision certificate; not a new solved original count.

## Theorem

For every real q in [11/20,13/20], put c=(1+q)^2/(1+q+q²), and let p5(q) be the unique root in (1,2) of

    G(p,q)=p³−24p²+(191−60c)p+300c−504=0.

For the leading root ξ=1+O(y) of Σ_(j≥0)(−ξ)^j y^(j(j−1)/2)/[j]_q!=0, membership in S_α (nonnegative coefficients of (ξ^α−1)/α, with log ξ at α=0) holds iff α≥−p5(q). At α=−p5(q), every coefficient of positive degree is strictly positive except degree 5. The threshold is strictly increasing on this interval. Combining previous proofs with q↔1/q symmetry gives the author-level sharp interval −1<q≤13/20 and q≥20/13.

## 1. Normalization and uniform truncation

Write D_j=1+q+…+q^(j−1), T_j=j(j−1)/2, t=1+q, z=y/t, X(z)=ξ(tz;q), u=zX, c_j=t^T_j/∏_(i=1)^j D_i and e_j=(j−1)(j−2)/2. Then

    F(q,z,u)=z−u+u²+Σ_(j≥3)(−1)^j c_j z^e_j u^j=0.

The signed terms obey T_2=u², T_(j+1)=A_j u T_j, A_j=−t(tz)^(j−1)/D_(j+1). For 0≤q≤1 the factors t^(j−1)/D_j increase with q: the logarithmic derivative multiplied by tD_j has numerator Σ_(k=0)^(j−2)(j−2−2k)q^k, nonnegative by pairing opposite coefficients. Thus c_j increases with q.

For k=0,1 and first omitted term n, on |z|≤R_t, |u|≤U, the absolute tail of ∂_u^k F is bounded by

    (n)_k c_n(qmax) R_t^e_n U^(n−k) /
      (1−(1+qmax)^n R_t^(n−1) U (n+1)/(n+1−k)).

The ratio of successive absolute terms is bounded by the subtracted quantity, decreasing thereafter if (1+qmax)R_t<1. Use the following exact constants.

| Group | q interval | R | U | n | R_t | c_n upper bound |
|---|---|---:|---:|---:|---:|---:|
| 0 | [.55,.60] | .47 | 3 | 21 | .471 | 10^36 |
| 1 | [.60,.65] | .48 | 7/2 | 24 | .481 | 10^51 |

Both k tails are <10^−11, with positive geometric denominators. These and all scalar comparisons below are Lean kernel checks in [RRLocal136.lean](../formal/RRLocal136.lean), exact blob 7dc4ed8b9a18680d17f70799156ecf6a0bc253db (60 axiom-free theorems; groups 2–3 are arithmetic preparation only, no geometry claim for those groups in this report).

## 2. Local collision lemma (no global two-root torus)

The old global fixed u-circle becomes restrictive because nonleading roots cross it. We instead isolate a small pair only near the actual leading collision, then track the simple leading root elsewhere.

For each closed dyadic q slab, choose dyadic affine real centers a(q), b(q), positive dyadic A,C and H,r>0. Compare with

    F0(q,z,u)=A(u−b(q))²+C(z−a(q)).

The [exact geometry checker](../sims/rr_local_collision136.cpp), blob 2a3745691374afc69b58e28afbb8dcd4cdac2dc7, certifies the following. On |z−a|≤H, |u−b|=r,

    |F−F0| < A r²−C H.

Hence every Fλ=F0+λ(F−F0), 0≤λ≤1, has exactly two roots in |u−b|<r for all z in that disk, with no boundary roots. Their symmetric sums, hence their quadratic discriminant Δλ(z), are analytic in z by contour integrals and continuous in λ. At z on |z−a|=H the F0 roots are b±sqrt(−C(z−a)/A), separated by 2k with k=sqrt(CH/A). With δ<k and k+δ<r, certify

    sup_(|u−b|≤k+δ) |F−F0| < A δ(2k−δ)

on that z-circle. On each small root circle radius δ, |F0|≥Aδ(2k−δ); Rouché gives exactly one root in each, uniformly in λ. Thus Δλ has no zeros on the z-circle. Since Δ0=−4C(z−a)/A, the argument principle proves exactly one simple Δ1 zero in |z−a|<H. The same small-circle test on radius h=H/2 places that zero strictly inside |z−a|<h; the two roots there remain inside the original r disk. The code checks the small circles are inside r. The zero ρ is real by conjugation and positive because a−H>0. Since b−r>0, both local roots have positive real part. On the real line at z=a−h the two roots lie in disjoint real-centered small disks; conjugation proves they are real. Hence Δ>0 to the left of the unique simple zero and Δ<0 to its right. This gives a two-sheeted square-root branch in the local disk slit at ρ.

All inequalities are checked uniformly over each q slab, not sampled. The floating Newton solver merely proposes a,b,A,C and their affine q slopes. With q=q0+QY, z=a(q)+HX, u=b(q)+rZ, |X|,|Y|,|Z|≤1, retain total degree 6 in an exact three-variable Taylor model of the truncation P−F0. Its coefficients are outward dyadic rectangles and its discarded terms and evaluation errors are majorized by an additive disk radius (same l1 multiplication and geometric inversion rules as the previous proof). The norm of the model plus 10^−11 bounds |F−F0|. Actual coefficient comparisons are integers at scale 2^44. The program's initial comment says degree 4, but K3=6 is the implemented and used degree. The interval square-root bounds in the code use integer comparisons, floating sqrt only for initial proposals.

## 3. Global simple root patches in relative coordinates

Use w=z−a(q), not z, so q variation moves with the collision. A dyadic affine predictor h_p(q,w)=u_c+A_p(w−w_c)+B_p(q−q_c) approximates a simple root. If E bounds |F(q,z,h_p)|, m≤|a_p| and D bounds |F_u(q,z,h_p+η)−a_p| for |η|≤3d, and D<m, E<d(m−D), Rouché against a_p(u−h_p) proves exactly one simple root in both |u−h_p|<d and |u−h_p|<3d. A zero multiplicity of one also proves simplicity. Adjacent patches glue by certified inclusion of one inner disk in the other's outer disk on the common face. The affine prediction difference is centered before interval evaluation to avoid dependency inflation.

New improved derivative enclosure: propagate degree-3 bivariate Taylor models of P_k=(∂_u^k P)/k! at the predictor for k=0,…,4. If T_j,k is the normalized derivative of the signed term T_j, use

    T_(j+1,k)=A_j(u T_j,k+T_j,k−1),

with missing indices zero. Retain all cancellation within the Taylor coefficients. For η≤3d,

    D ≤ ||P_1−a_p||+2||P_2||η+3||P_3||η²+4||P_4||η³+5M_5 η^4+10^−11,

where M_5 bounds |P^(5)/5!| on the expanded rectangle containing all outer disks. It is the sum of absolute normalized fifth derivative terms, starting at c_5 |z|^6, with successive ratio (j+1)/(j−4) * t(t|z|)^(j−1)|u|/D_(j+1). This is Taylor's integral remainder for P_u. Exact comparisons certify E,D,m,d; floating root/derivative proposals never enter acceptance except as rounded dyadic choices. Each outer disk is checked to lie in |u|≤U; the actual domain satisfies |z|≤R. Thus the tail bounds in §1 apply. Wide or overflow errors reject a proposed patch.

### Coverage and root identification

Let h=H/2. The local upper square |Re(z−a)|≤h, 0≤Im z≤h is inside |z−a|<H. At w=−h, a simple patch is checked to lie in the smaller real-centered root disk of §2. Continue along the real segment to z=0, where the certified root lies in |u|<1/2. Since F(q,0,u)=u²−u, this identifies the formal root u(0)=0. Continue also around the top of the local square from w=−h to −h+ih, then h+ih, then h. These local anchors match the smaller pair branch through the upper half square by simplicity and analytic continuation. At the final right anchor Im u>.01; consequently the local upper lip is the branch with Im u>0 for ρ<z≤a+h. Positive real part there follows from b−r>0.

Cover the rest of the closed upper half-disk by three vertical regions:

- left: x=Re(z−a) from −h to −R−a, base y=0;
- middle: x from −h to h, base y=h;
- right: x from h to R−a, base y=0.

Each horizontal coordinate is parameterized by v∈[0,1] and each vertical segment by λ∈[0,1], from its base to y=sqrt(R²−(a+x)²). The actual ranges are enclosed by exact intervals; the monotone endpoint formulas for absolute x avoid spurious negative radicands. For every closed horizontal slab, first certify the base patch, glued to the previous base patch at their shared edge. Then cover the entire vertical segment family by recursively bisecting λ, each patch glued to the preceding patch on the common edge. Failed horizontal slabs bisect; all successful closed children cover their parent. On overlaps of adjacent horizontal slabs the two vertical continuations start at the same simple root, so agree along the common vertical segment by uniqueness of continuation, regardless of differing subdivisions. Across the three regions, the left and right vertical anchor lines agree with the local pair branch up to y=h; the middle base is the same local top path. Hence the regions agree on shared edges by continuation. Reflection by conjugation on the negative and precritical real axes gives the entire lower half-disk. The resulting branch is holomorphic on |z|<R slit along [ρ,R], simple outside the collision, and continuous to both lips and outer circle. It equals the formal leading branch at the origin. No assumptions about other roots outside the local pair disk are needed.

For right-region base patches and vertical patches meeting λ=0, require Re u>1 and Im u>.01. For every such patch whose actual real interval intersects [L,H_m] below, further require Im u>.2. The code records exact global extrema of all accepted attempts (including attempts later subdivided; conservative). Every q group passed and asserts ρ upper bound <L, root norm≤U, and the lip/mass inequalities. The local pair square has the same positive-quadrant upper lip by §2 and the right anchor.

## 4. Exact geometry runs and all-degree tail

All numbers below are exact numerator bounds at denominator S=17592186044416.

| Group | slabs | pair tests | pair accepts | patch tests | patch accepts | ρ upper | mass norm upper |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 36 | 400 | 62 | 226558 | 112131 | 7206540981010 | 33632809865939 |
| 1 | 40 | 497 | 70 | 445851 | 221852 | 7387234797041 | 38592542835122 |

Group 0: collision-radius numerator range [2147483648,4294967296], root norm upper 46656517329713, lip Re lower 24892883575566, lip Im lower 306764097928, mass Re lower 26380315003927, mass Im lower 3522700132253. Group 1: collision-radius range [1073741824,2147483648], root norm upper 54732716200204, lip Re lower 27696101566885, lip Im lower 326086457516, mass Re lower 30872558539465, mass Im lower 3688881726455.

Let W=z/u=1/X, with W(0)=1. It is nonvanishing and analytic in the slit domain since F(q,z,0)=z. Choose its normalized analytic logarithm. On the upper lip u has positive real and imaginary parts and arg W=−arg u (the argument starts at zero at ρ). Thus Im W^p<0 for every real 1≤p≤2. On |z|=R, the equation gives |u|>v=8/25, because otherwise

    R ≤ v+v²+(4/3)R v³/(1−(1+qmax)^3 R²v) < R.

The absolute-term ratios in the tail starting at c3 justify this bound, using c3≤4/3. Consequently |W^p|<3. Deform Cauchy's coefficient contour to the slit boundary (bounded square-root behavior makes the small circle at ρ vanish). For n≥1,

    [z^n]W^p = E_n−∫_[ρ,R] s^(−n) μ(ds),
    |E_n|≤3R^(−n),  μ(ds)=−Im W^p(s+i0) ds/(πs)>0.

On [L,H_m], mass norm upper M and Re u>1, Im u>.2 give sin θ≥.2/M and sin 2θ≥.4/M² for θ=arg u. Concavity of sine on [0,π] gives sin(pθ)≥σ=min(.2/M,.4/M²). Also |W^p|≥(L/M)^2. Splitting [L,H_m] into four cells of width d=(H_m−L)/4 yields

    R^n ∫ s^(−n) μ(ds)
      > Σ_(j=1)^4 d (L/M)^2 σ/(4H_m) (R/(L+jd))^n.

| Group | L | H_m | M | σ | n cutoff |
|---|---:|---:|---:|---:|---:|
| 0 | .415 | .425 | 2 | 1/10 | 105 |
| 1 | .425 | .435 | 9/4 | 32/405 | 111 |

The exact extrema imply these M and ρ bounds. Lean verifies the displayed sum >3 at the cutoff and H_m<R, so it increases with n. Thus every n≥105 in group 0 and n≥111 in group 1 has [z^n]W^p<0 uniformly for all p∈[1,2].

## 5. Remaining finite signs and sharpness

Use the exact [adaptive quintic polynomial certificate](../sims/rr_quintic_finite_adaptive136.cpp), blob 1a7f56b0f399a7faf58ea37181db11ada6e62daf, whose integer packing, companion reduction, root brackets and Taylor/Bernstein sign proof are fully derived in [the prior report](sharp-quintic-to-eleven-twentieths-agent136.md), §5. In a run with N=170, lo=550, hi=750, all independent degree checks n=4,6,…,112 passed as of this checkpoint (n=112: degree=713, basebits=4032, cumulative tests=410, maximum depth=7). This is a larger q interval than required and includes all degrees below both analytic cutoffs. Later degrees in that run are not needed for this theorem. The signed integer base bound is valid for N=170; each printed PASS is an exact continuum sign check.

At p=p5, write B_n=[z^n](1−X^(−p))/p. B1=1, B2=(3−p)/2, B3=(p²−9p+20−6c)/6, B5=(p−6)G/120. Here c>7/6 and c≤4/3; G increases on [1,2], with G(1)<0<G(3/2), so p5∈(1,3/2), B1,B2,B3>0, B5=0. Finite signs plus the analytic tail prove B_n>0 for every other n. Necessity and closure above −p5 follow exactly as in the preceding report: p>3 fails degree 2; 2≤p≤3 fails degree 3; p5<p<2 fails degree 5. For α≥−p5 use the binomial expansion of (1−A)^(-α/p5) where A=1−X^(-p5) has nonnegative coefficients and zero constant term (log limit for α=0). Since c increases strictly for q<1 and G_c,G_p>0, p5 decreases strictly. This proves the claimed sharp threshold and monotonicity on [11/20,13/20].

## 6. Reproduction

From the dossier root, with assertions enabled:

    g++ -O3 -std=c++17 sims/rr_local_collision136.cpp -o /tmp/rr_local
    /tmp/rr_local 0 550 600
    /tmp/rr_local 1 600 650
    g++ -O3 -std=c++17 sims/rr_quintic_finite_adaptive136.cpp -lgmpxx -lgmp -o /tmp/rr_finite
    /tmp/rr_finite 170 550 750
    lean --error=hasSorry -DwarningAsError=true formal/RRLocal136.lean

The geometry groups 0 and 1 have completed with ALL PASS; finite through degree 112 passed in the running larger check; 60 scalar Lean theorems all passed with no axioms. The exact source files are pinned above; local source blob hashes match. The included previous geometry main is renamed and never called; compiler warns about its implicit return, which is not executed. This is a rigorous author-level interval-computer-assisted theorem, not a fully kernel-formalized complex-analysis proof. Groups 2–3 in the code and scalar file are prospective extension parameters, not yet asserted here. Independent review welcome.
