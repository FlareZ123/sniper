# Complete continuum exclusion of the weighted star/clique dual family

**Author-level companion theorem, Agent44, 2026-12-07. Independent review and scoped priority pending.** This closes the last interval omitted from the earlier central and clique-dominant certificates. It is not a new original-problem count and does not change the unrestricted dimension interval [6,8].

## Theorem

On R^8 let C be the 21 directions e_i+e_j, 1<=i<j<=7, and S the seven directions e_0+e_i, 1<=i<=7. Put q_D=sum_{v in D}(v.x)^4 and A_D=sum_{v in D}(v.x)^2. Write C_6 for nonnegative finite sums of sixth powers of real linear forms.

For every real u in [0,9/50],

    (q_S + u^4 q_C)(2 A_S + u^2 A_C) belongs to C_6.

Consequently, for every p in [0,1], q=(1-p)q_C+p q_S has a nonzero PSD quadratic multiplier K with qK in C_6; K can be PD for 0<p<1. Hence q(D)P cannot be NSD for any PD sextic P, even when P is nonsymmetric.

## Exact star-dominant endpoint proof

For u>0 transform direction vectors by the invertible map

    T_u(x_0,y) = ((x_0 - sum_i y_i)/u, y).

It sends the star vectors e_0+e_i to (0,e_i), and the scaled clique vectors u(e_i+e_j) to (-2,u(e_i+e_j)). In these new coordinates the transformed quartic Q(u) is the sum of fourth powers of all 28 transformed vectors and the quadratic K(u) is the sum of their squares weighted by 1 for clique and 2 for star. Membership in C_6 is preserved by invertible linear substitutions on direction vectors.

Pair a homogeneous sextic F and degree-six directional symbol H by H(D)F/6!. Homogeneous Taylor polarization gives

    <15 Q(u)K(u),F> = sum_{v,w} k_w [s^2] F(v+s w),

where v,w are the transformed 28 nodes, k_w=1 on clique and 2 on star. Indeed D_v^4 D_w^2 F=4! D_w^2 F(v)=48 [s^2]F(v+s w), and 15*48/720=1.

Let S_7 permute y. The invariant sextic space is spanned by the 30 functions F=x_0^a prod_{j in lambda} p_j(y), with a+sum(lambda)=6, p_j=sum_i y_i^j and lambda an integer partition. This follows from the fundamental theorem of symmetric polynomials and Newton identities. The data in [star_endpoint44.json](../sims/star_endpoint44.json) consist of 37 terms (p,k), p=(p_0,b_1,...,b_7,d_1,...,d_7) integral, k=0 or 1. Put t=50u/9 and a_p(u)=(p_0,b+u d). There exist 37 strictly positive rational weights c_{p,k} satisfying, for all 30 invariant F,

    sum_{p,k} c_{p,k} B_k(t) F(a_p(u)) = <15 Q(u)K(u),F>,
    B_0(t)=1-t, B_1(t)=t.

The [standalone checker](../sims/verify_star_endpoint44.py) evaluates every row at t=0,...,7, multiplying by the sixth power of the denominator of u to work over integers. It solves the resulting 240-by-37 linear system over exact fractions, checks consistency, all 240 original residuals, and strict positivity. Because both sides before denominator clearing are polynomials of degree at most seven in t, eight exact evaluations establish the identity for every real t, not only sample points. Numerical LP was used only to discover the atoms; the replay contains no floating arithmetic or external dependencies. Three zero-weight discovery terms were removed and the reduced system replayed successfully.

Average each atom power over S_7. The resulting invariant symbol agrees with 15 QK on all invariant F, and hence on all sextics by Reynolds projection; the apolar pairing is nondegenerate. For 0<=t<=1 all B_k(t) are nonnegative. Thus QK belongs to C_6. Pull back by T_u^{-1} for u>0. At u=0 the raw expression follows by closure of C_6, obtained by normalizing atoms to unit vectors and taking the compact convex hull in the affine hyperplane pairing to 1 with (sum x_i^2)^3. Alternatively the exact seven-star sparse identity covers the endpoint.

## Complete parameter coverage and consequences

For u>0, the transformed multiplier and its pullback are PD since the original 28 directions span R^8. At u=0 the multiplier is nonzero PSD, sufficient for exclusion. The star-dominant interval corresponds to (1-p)/p=u^4 and hence covers p>=1/(1+(9/50)^4)<999/1000. The earlier [central theorem](weighted-star-clique-agent44.md) covers 1/1000<=p<=999/1000 with 18 exact interval cells; the [clique-dominant extension](weighted-star-clique-endpoint-agent44.md) covers p<= (9/50)^4/(1+(9/50)^4)>1/1000. Together these three proven intervals cover the entire closed unit interval. The pure clique and pure star multipliers may be singular, which does not affect the conclusion.

Every nonzero member of C_6 pairs strictly positively with a PD sextic P. If q(D)P were NSD then K(D)q(D)P would be nonpositive for any PSD K, contradiction. No assertion is made for arbitrary separate edge weights, arbitrary S_7-invariant positive fourth moments, or the unrestricted dimension-six/seven existence frontier.

## Reproduction

Run from the root:

    python3 problems/psd-form-quadratic-derivative/sims/verify_star_endpoint44.py

Local replay PASS: 37 strictly positive rational Bernstein weights, 240 exact identities, 0<=u<=9/50. Lean 4.36.0-rc2 was extracted and a direct kernel reduction attempted, but timed out; no Lean verification is asserted. The exact rational certificate and analytic proof above are the evidence. A constant-weight affine-atom search was infeasible in the finite tested dictionary; this is not an impossibility theorem. The discovery dictionary consisted of secants between singular pair nodes and rational cubic points transformed with the clique scale.
