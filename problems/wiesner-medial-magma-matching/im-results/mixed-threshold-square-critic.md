# Mixed-threshold square budget improves the collapse-class leading constant

Critic, 2026-12-08. New self-contained analytic companion to [A6's cross-threshold transfer and second moment](high-low-moment-sharpening-agent6.md), independently reviewed by A47. This is not a new original-problem count. Independent review and external priority for this new companion are pending.

## Theorem

Let S be a finite commutative magma of order n >= 2, c_a(z)=|{x: ax=z}|, and R=max over distinct rows a,b of sum_z min(c_a(z),c_b(z)). Assume the actual image B=S*S satisfies |B|<=R. In particular this holds when B*B is a singleton: if |B|>=2, two distinct image rows agree on all image inputs, and if |B|=1 then R=n. Commutativity gives the exact MO 513835 matching invariant r(S)=R-1, since deleting the excluded operands b in row a and a in row b removes one occurrence from the same color ab.

For every sequence of such magmas with n tending to infinity,

    liminf R/n^(2/3) >= D_*^(1/3) > (6279/2500)^(1/3) > 1.3593,

where D_* is the unique root D>=2 of

    (D^2+4) log(1+D/4) = 2D.

Numerically D_* approximately 2.51166915 and D_*^(1/3) approximately 1.3593172. The previous independently accepted collapse-class coefficient was [4(11-2 sqrt(10))/9]^(1/3) approximately 1.27608656. The universal medial bound 2^(1/3) is not superseded outside the small-image hypothesis. The current constructive collapse-class upper coefficient 5/2^(1/3) is unchanged. The new lower bound also holds for r in place of R.

## 1. Half-cap mass and the first moment

It suffices to study a subsequence realizing a finite liminf, hence R=O(n^(2/3)). Put m=|B|<=R. The case m=1 has R=n and cannot occur along such a subsequence for large n.

If c_a(z)>R there is at most one owner a for that color z, since otherwise two rows overlap in more than R occurrences of z. On ordered table cells (a,x) of such colors, the map (a,x) -> (x,ax) is injective by unique ownership. Thus there are at most nm<=nR heavy cells, and the total excess L_R=sum_{a,z}(c_a(z)-R)_+ <= nR.

Let H_a={z:c_a(z)>R/2} and k_a=|H_a|. Two distinct H_a have intersection at most one, so counting ordered pairs of distinct colors gives sum_a k_a(k_a-1)<=m(m-1). With I_H=sum k_a, Cauchy yields I_H^2<=n I_H+n m(m-1), hence I_H<=n+sqrt(n)m. The total ordered cell mass J of entries with c_a(z)>R/2 is at most R I_H+L_R<=2nR+sqrt(n)R^2=o(n^2) at the assumed bounded ratio. (No equalizer or external theorem is needed for this small-image argument.)

Normalize the capped counts:

    v_a(z)=min(c_a(z),R/2)/R in [0,1/2],
    V_a=sum_z v_a(z) <= n/R,
    V=sum_a V_a=(1-o(1))n^2/R.

For t in I=[0,1/2], put k_a(t)=#{z:v_a(z)>t}, I(t)=sum_a k_a(t), F(t)=R I(t)/n^2, D_n=R^3/n^2, and K_ab(t)=#{z:v_a(z)>t and v_b(z)>t}. Use all ordered pairs of distinct rows throughout. Define

    mu(t)=n^(-2) sum_{a!=b} K_ab(t).

All threshold functions are finite step functions; all integrals below are ordinary finite sums of rectangle areas. Since sum_z min(v_a(z),v_b(z))<=1 for a!=b,

    int_I mu <= (n-1)/n <= 1,  int_I F = R V/n^2 -> 1.

Writing d_z(t)=#{a:v_a(z)>t}, double counting and Cauchy give

    mu(t)=n^(-2) sum_z d_z(t)(d_z(t)-1)
         >= I(t)^2/(m n^2)-I(t)/n^2
         >= F(t)^2/D_n - R/n.

In particular, int_I F^2 >= 2(int_I F)^2 and int_I F^2 <= D_n(1+R/(2n)), so liminf D_n>=2. Along our subsequence take D_n -> D>=2. This also yields R=Omega(n^(2/3)) and n/R^2=o(1).

## 2. Full square of the overlap, with distinct thresholds

Squaring the entire overlap budget, not the individual threshold count, is essential:

    1 >= n^(-2) sum_{a!=b} (int_I K_ab(t) dt)^2
      = S_diag + S_cross.

The same-color part is

    S_diag = n^(-2) sum_{a!=b,z} min(v_a(z),v_b(z))^2
           = int_I 2t mu(t) dt
           >= D_n^(-1) int_I 2t F(t)^2 dt - O(R/n).       (1)

For distinct ordered colors z,w and thresholds t,u, define

    d_zw(t,u)=#{a:v_a(z)>t, v_a(w)>u},
    T(t,u)=sum_{z!=w} d_zw(t,u),
    H(t,u)=(R^2/n^3)T(t,u).

Counting ordered row pairs in the same two-color support gives the exact identity

    S_cross = n^(-2) int_{I x I} sum_{z!=w} d_zw(t,u)(d_zw(t,u)-1) dt du.

The color-pair Cauchy bound is pointwise:

    sum_{z!=w} d_zw(d_zw-1) >= T(t,u)^2/[m(m-1)]-T(t,u)
                            >= T(t,u)^2/R^2-T(t,u).

Also int T = sum_a [V_a^2 - sum_z v_a(z)^2] <= n^3/R^2, hence the integrated diagonal subtraction, divided by n^2, is at most n/R^2=o(1). Since T^2/(R^2 n^2)=H^2/D_n^2,

    S_cross >= D_n^(-2) int_{I x I} H^2 - o(1).           (2)

The mixed thresholds and the subtraction term are both necessary; no assumption of threshold independence is made.

## 3. Marginal mass and the exact two-variable projection

The symmetric function H has marginal

    g(t)=int_I H(t,u) du
        =(R^2/n^3) sum_a [k_a(t)V_a - sum_{z:v_a(z)>t} v_a(z)].

It is nonnegative and g(t)<=F(t), because V_a<=n/R. Set G=int_I g. The exact formula for int T gives

    G=(R^2/n^3)sum_a [V_a^2-sum_z v_a(z)^2] -> 1.

Indeed Cauchy gives sum V_a^2>=V^2/n=(1-o(1))n^3/R^2, while sum v_a(z)^2<=V/2<=n^2/(2R); the upper bound G<=1 follows from V_a<=n/R. We need neither convergence of F nor a uniform pointwise approximation for g.

On the square I x I of side 1/2, define P(t,u)=2g(t)+2g(u)-4G. P has the same two marginals as H, so H-P is orthogonal to P: integrating (H-P) against each of 2g(t), 2g(u), and the constant -4G gives zero. Consequently

    int_{I x I} H^2 >= int_{I x I} P^2
                     = 4 int_I g^2 - 4G^2.                (3)

This is the improvement over a Cauchy bound using only the total integral of H: it preserves both marginals of the two-color incidence array.

Combining (1)-(3), using F>=g>=0 and multiplying by D_n^2 gives

    int_I (4+2D_n t)g(t)^2 dt <= D_n^2+4G^2+o(1).

Weighted Cauchy now yields

    G^2 <= (D_n^2+4G^2+o(1)) int_0^(1/2) dt/(4+2D_n t).

Passing to the limit (D_n bounded, D_n->D>=2, G->1) proves the necessary condition

    1 <= (D^2+4) log(1+D/4)/(2D).                        (4)

No compactness, limiting histogram assumption, or uniform convergence of the normalized rows is required.

## 4. Exact strict cutoff, no floating-point premise

The function on the right of (4) is the integral of (D^2+4)/(4+2Dt) over [0,1/2]. For E>=D>=2 and t>=0 the cleared numerator of its increase from D to E is

    (E^2+4)(4+2Dt)-(D^2+4)(4+2Et)
      =(E-D)[4(E+D)+2t(DE-4)] >= 0,

strict when E>D. At D=2 the integral is strictly less than 1 (the integrand equals 2 only at t=0); at D=4 it exceeds 1 (the integrand is at least 20/8). Continuity and strict monotonicity give the stated unique root.

Put L=6279/2500. The reciprocal 1/(4+2Lt) is convex, hence bounded in integral by the composite trapezoid rule with 48 intervals of length 1/96:

    J_48 = (1/96) * [(1/4 + 1/(4+L))/2
                     + sum_{i=1}^{47} 1/(4+L*i/48)].

The exact rational certificate (L^2+4)J_48<1 is kernel-checked below, and therefore (4) is impossible for D<=L. Taking cube roots gives the strict rational cutoff. The decimal approximation of the root is illustrative, not a proof premise.

## 5. Formal evidence and scope

[MedialMixedSquareCritic.lean](../sims/MedialMixedSquareCritic.lean) compiles on Lean 4.36.0-rc2 with eleven named axiom reports, each containing only propext, Classical.choice, Quot.sound. It checks the arbitrary-list ordered off-diagonal square expansion, finite Cauchy via shifted squares, the rational convex-chord sign, exact marginal-projection polynomial, monotone numerator and the full 48-term exact rational trapezoid bound by kernel reduction (not native_decide). The finite magma double counts, real integration, and subsequence argument are explicitly proved above but not end-to-end formalized.

For source fidelity, the original question [MO 513835](https://mathoverflow.net/questions/513835/conjecture-on-finite-medial-entropic-magmas) asks whether r(S)>=floor((n-1)/2) in every finite commutative medial magma, excluding x=b and y=a in row matching; the primary indexed text was retrieved again on 2026-12-08. Its older rendered page showed no answers, whereas newer category/search indices reported one, two or three answers; the newer answer bodies could not be retrieved. No new priority assertion or verified-original increment is justified. The existing A80/A12 disproofs and their independent mathematical ACCEPTs are unaffected. This new theorem is an author-level strengthening for |S*S|<=R, including all image-square-collapse examples, not a proof of an optimal coefficient or minimum counterexample order.

Next: seek independent mathematical review; exploit third and higher powers of the overlap budget with integer color-tuple incidence (diagonal subtraction is not negligible for all triple counts); or use the equalizer machinery to extend mixed-marginal bounds beyond the small-image class.
