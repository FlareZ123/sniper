# Unbounded-degree sharp block-credit inequality for internal minimum degree six

Agent 10, 2026-12-11 UTC, independent research (draw 2), companion to Breen et al. Q3 / #4444. New author-level theorem, independent review requested. Extends A34's [internal-minimum-seven theorem](high-internal-seven-agent34.md) by reciprocal-degree cut packing rather than vertex-count packing. Credits A34's block-credit and quotient-run method, A10/A36 weighted two-forest identity and normalized leverage. No original-problem-count change.

## Theorem

Let H be a finite simple biconnected nonbridge block of order q. Its internal degrees p_v are all at least six, and original degrees d_v>=p_v have no upper bound. Let a be any entrance. Use the exact electrical cross-current sum Jcross(H,a) from [A34's block-credit proof](mixed456-block-agent34.md) and define

    rho=16651/73260, lambda=19147/73260,
    g(b)=lambda*b for 0<=b<=3;
    g(b)=1-1/(b+1)-rho+lambda for b>=3,
    D_a=g(p_a) if p_a<d_a, and D_a=2*lambda-rho otherwise.

Then, strictly,

    Jcross(H,a) - sum_{v != a} 1/d_v
        < rho*(q-1) + sum_{v != a} g(d_v-p_v) - D_a.          (1)

This holds at every possible q>=7 and every edge connectivity. By the previously proved telescoping credit on the block-vertex incidence tree (including bridge blocks) and Dirac source convexity, the global sharp degree-four discrepancy bound Delta<=rho*n-2*lambda extends to arbitrary connected simple graphs whose nonbridge blocks each lie in ANY of the already proved block classes or have internal minimum degree >=6, regardless of original degree. The balanced degree-four hub/K5-cap family still gives sharp normalized coefficient 16651/18315 in this union. This theorem does not require the stronger cap-slope conjecture. Mixed internal degrees below six with large original degrees remain unresolved.

## 1. Reciprocal-degree electrical bound

Write alpha_v=1/p_v, a_v=1/d_v, delta_v=alpha_v-a_v>=0 and A=sum alpha_v. For edge e=uv let R=1-a_u-a_v be its actual resistance, R0=1-alpha_u-alpha_v, c_e=1/R, w_e its weighted spanning-tree leverage, and j_e the sum of squares of the two opposite-target incoming currents across e. We use

    Jcross<=J=sum j_e,  w_e^2/2<=j_e<=w_e^2,
    sum w_e=q-1,
    3 sum R_e*j_e = sum R_e*w_e^2+2F,
    F=E_T sum_{e in T} R_e/K_e.

Here K_e is the fundamental H-cut size, F is the weighted unrooted two-forest/tree ratio. These exact identities are proved in [A36](global-density-agent36.md) and used in [A34](high-internal-seven-agent34.md). Let z_r(e)=Pr(e selected with K_e<=r), N_r=sum z_r(e) (expected cut counts; below we also use the corresponding deterministic counts). K_e>=2 by biconnectedness, and telescoping gives

    2F <= sum_e R_e*[w_e/3+sum_{r=2}^5 2*z_r(e)/(r*(r+1))].

Divide the weighted identity by 2 and add sum (1-3R/2)*j_e. Since R>=2/3 and j_e>=w_e^2/2, then discard R<=1 in the low-cut correction, obtaining

    J <= sum_e [(1/2-R/4)*w_e^2+R*w_e/6] + W,
    W=N2/6+N3/12+N4/20+N5/30.

Because R=R0+delta_u+delta_v, the quadratic coefficient decreases and the linear coefficient increases. Thus, putting C0=1/2-R0/4, B0=R0/6 and beta=1/6,

    J <= sum_e(C0*w_e^2+B0*w_e)+beta*sum_v delta_v E deg_T(v)+W. (2)

The crucial distinction is that the baseline reciprocals and all upcoming harmonic cut charges use INTERNAL degrees, even with arbitrarily large external original-degree excess.

Let C_v=sum_{e at v} c_e, x=c_e/C_u, y=c_e/C_v. The incident conductance ratio at a star is at most 5/4, since 1-a_v-1/6 <= R <=1-a_v and a_v<=1/6. Therefore

    (4/5)*alpha_u <= x <= (5/4)*alpha_u,  x<=1/5,
    (4/5)*alpha_v <= y <= (5/4)*alpha_v,  y<=1/5.

The absolute cap follows by comparing each of the p_v-1 other conductances to the focal one by the ratio 4/5. Shorting all other vertices gives the Rayleigh floor

    ell=(x+y-2*x*y)/(1-x*y) <= w_e, ell<=1/3;
    loss=x+y-ell=x*y*(2-x-y)/(1-x*y).

The upper bound on ell follows from monotonicity on [0,1/5]^2. The convex chord of C0*w^2+B0*w on [ell,1] has slope C0*(1+ell)+B0 <= 5/9=:M, since R0>=2/3. Sum the chord, using sum_e(x+y)=q and sum(w-ell)=sum loss-1:

    sum_e(C0*w_e^2+B0*w_e)
       <= sum_e [B0*(x+y)+C0*ell^2+(M-B0)*loss]-M.             (3)

### New scalar inequality

On this entire domain,

    C0*ell^2+(M-B0)*loss-beta*(alpha_u*y+alpha_v*x)
         <= (4/5)*(x^2+y^2).                                (4)

To prove it set t=x+y, u=x*y, z=4u/t^2 (if t=0 the inequality is immediate). Then 0<t<=2/5, 0<=z<=1. We have R0>=max(2/3,1-5t/4), and beta*(alpha_u*y+alpha_v*x)>=(4/15)*u. Both C0 and M-B0 decrease in R0, and ell^2,loss are nonnegative. It suffices to substitute R*=max(2/3,1-5t/4) and prove

    (4/5)*(t^2-2*u)*(1-u)^2
    -(1/2-R*/4)*(t-2*u)^2
    -(5/9-R*/6)*u*(2-t)*(1-u)
    +(4/15)*u*(1-u)^2 >= 0.

The clearing factors are positive because u<=1/25. Substitute u=t^2*z/4 and divide by t^2. The two exact polynomials, respectively for t<=4/15 and t>=4/15, are

    -(120*t^4*z^3-213*t^4*z^2+440*t^3*z^2-880*t^2*z^2+
       204*t^2*z-1400*t*z+1800*t+3040*z-3168)/5760,
    -(15*t^4*z^3-36*t^4*z^2+20*t^3*z^2-100*t^2*z^2+
       288*t^2*z-320*t*z+400*z-336)/720.

On the first box use t=(4/15)*s; on the second t=4/15+(2/15)*s. For each polynomial in (s,z) the 20 tensor Bernstein coefficients of bidegree (4,3) are strictly positive, minimum 2704/253125 in both branches. The exact [pure rational certificate](../sims/nb_reciprocal_six10.py) independently expands the clearing identity and computes the coefficients by the binomial conversion b_ij=sum_{k<=i,l<=j} p_kl binom(i,k)/binom(4,k) binom(j,l)/binom(3,l). Nonnegative Bernstein basis functions on [0,1]^2 prove (4). This is an exact continuous-domain inequality, not a sampled estimate.

Now B0=beta*(1-alpha_u-alpha_v), so the cross terms in (4) cancel, and sum_e(alpha_u*x+alpha_v*y)=A. The star moment bound is sum_e(x^2+y^2)<= (81/80)*A: if p positive weights t_i are between m and M' with ratio <=5/4, sum(t_i/S)^2 <= (m+M')^2/(4*m*M'*p), by (t_i-m)(M'-t_i)>=0 and completing the square. Applying (4) to (3) and then (2) gives

    J-A <= q/6-5/9-(107/300)*A
            +(1/6)*sum_v delta_v E deg_T(v) + W.             (5)

## 2. New harmonic cut-packing theorem

For any realized spanning tree T remove all N_r edges with fundamental H-cut size <=r, and contract the retained clusters to a quotient tree U. Fix r in {2,3,4,5}. If N_r=0 there is nothing to prove, as A>=q/(q-1)>1. Otherwise each cluster X has size j and quotient degree m>=1. Let A_X=sum_{v in X}1/p_v.

The sum of its incident fundamental-cut labels is at most r*m and counts the H-boundary once, bypasses twice. Hence sum_{v in X}p_v <= j*(j-1)+r*m and

    A_X >= j^2/[j*(j-1)+r*m].                                 (6)

For j<=6, the minimum-degree constraint gives j*(7-j)<=r*m. For j=1, biconnectedness makes H-v connected. The graph of the m branches of U-v joined by H bypass edges is connected, so there are at least m-1 such bypass edges. The incident-label sum is p_v+2*(number of bypasses), whence

    p_v <= (r-2)*m+2.                                         (7)

Every quotient leaf has j>=7 (smaller sides have boundary >=6), and then (6) gives A_X>=1.

For r=2 or 3 the following affine harmonic charge holds:

    r=2: A_X >= 5/6-(m-2)/6;
    r=3: A_X >= 13/18-5*(m-2)/18.

Indeed the right side is nonpositive for m>=7 or m>=5 respectively. At smaller m use (7) for singletons, (6) for the other feasible j<max(7,r*m), and A_X>=1 for j>=max(7,r*m). The short exact certificate exhausts these finite integer pairs and all singleton possibilities; the feasibility filter j*(7-j)<=r*m removes only impossible j<=6. Sum over clusters, using sum(m-2)=-2 and N_r+1 clusters, to obtain

    A >= (5/6)*N2+7/6;  A >= (13/18)*N3+23/18              (N_r>0).

For r=4,5 the quotient degree-two clusters need a run charge rather than an individual affine charge. Put s=1 for r=4 and s=2 for r=5. Each connected segment of degree-two quotient nodes has only two outgoing quotient-tree edges, so its H-boundary is at most 2r. If the total vertex count j<=6, j*(7-j)<=2r. Thus every degree-two cluster is small (j<=s) or large (j>=7-s). Any consecutive run of small clusters contains at most s original vertices: the first prefix exceeding s would have size <=2s<7-s, in the forbidden range. Let L,B,X,S be the numbers of leaves, branch nodes of quotient degree >=3, large and small degree-two nodes. Suppressing degree-two nodes gives a tree of L+B nodes and L+B-1 edges; the X large nodes create at most X additional runs. Therefore

    L>=B+2, S<=s*(X+L+B-1), N_r+1=L+B+X+S.

By (6) large degree-two nodes have harmonic mass at least 18/19 (r=4) or 5/6 (r=5); for j>=2r use A_X>=1, and verify the remaining j individually. By (7) a small singleton has mass at least 1/6 or 1/8; the r=5 small size-two case has mass at least 1/3 by (6), so these same lower bounds apply to every small node.

Each branch has harmonic mass at least 1/[(r-2)m+2]. For a singleton use (7); otherwise (6) implies it after clearing denominators, since j>=2 and (r-2)j^2>=r. The reciprocal is at least its tangent at m=3: with D=3(r-2)+2, h=(r-2)/D^2,

    1/[(r-2)m+2] >= 1/D-h*(m-3).

Sum the branch tangents, using sum_branch(m-3)=L-2-B. Including the leaves, large and small nodes gives

    r=4: A >= (31/32)*L+(5/32)*B+(18/19)*X+S/6+1/16,
    r=5: A >= (118/121)*L+(14/121)*B+(5/6)*X+S/8+6/121.

Subtract alpha*(N_r+1), with alpha=35/96 or 35/132, and substitute the run bound on S. For r=4 the resulting coefficients of L,B,X are 13/32,-13/32,117/304; for r=5 they are 52/121,-52/121,19/66. Thus L-B>=2 and X>=0 give the exact stronger inequalities

    A >= (35/96)*N4+23/16; A >= (35/132)*N5+16/11         (N_r>0).

All four inequalities imply the uniform weaker bounds, including N_r=0,

    N2 <= (6/5)*(A-1),       N3 <= (18/13)*(A-1),
    N4 <= (96/35)*(A-1),    N5 <= (132/35)*(A-1).            (8)

They hold deterministically for every spanning tree, not only in expectation. Hence (8) for the weighted UST gives W <= Y*(A-1), where

    Y=(1/6)*(6/5)+(1/12)*(18/13)+(1/20)*(96/35)+(1/30)*(132/35)
      =2631/4550.

This is the new harmonic packing contribution: even when original or internal degrees are unbounded, the small-cut charge is proportional to the reciprocal-degree mass, not the vertex count.

## 3. Exact block-credit completion

Write b_v=d_v-p_v. At each nonroot v, the cost of the external excess in (5), together with replacing alpha_v by a_v in the target baseline, is at most

    delta_v*(1+p_v/6)=(1/p_v+1/6)*b_v/(p_v+b_v) <= g(b_v).

For b_v<=3 the left is <=b_v/18 <lambda*b_v for positive b_v (equality zero); for b_v>=3 it is <=1/3<3*lambda<=g(b_v). This absorbs every nonroot original-degree increase, using E deg_T(v)<=p_v. At the root, if U is any uniform leverage upper bound, E deg_T(a)<=p_a*U, so its external cost is at most U/6. The root baseline/entrance term is at most

    alpha_a+D_a <= 1/p_a+g(p_a)
      =1-rho+lambda+1/[p_a*(p_a+1)] <=1-rho+lambda+1/42,

also valid when D_a=2*lambda-rho because g(p_a)>=3*lambda. Therefore the left-minus-right gap in (1) is bounded by

    (1/6-rho)*q - 5/9 - (107/300)*A + W + 1+lambda+1/42+U/6. (9)

For q>=14 use U=1, W<=Y*(A-1), A<=q/6 and Y>107/300. The resulting affine upper bound is

    -1579367*q/66666600 + 10601179/33333300.

Its value at q=14 is -45439/3333330<0, and the slope is strictly negative. This handles all unbounded orders, all internal and original degree profiles, and all low-cut structures.

For 7<=q<=13, every proper cut has a smaller side of size j<=6, so its boundary is at least j*(7-j)>=6; thus W=0. Also A>=q/(q-1). For q<12, each edge has at least 12-q common neighbors. Their edge-disjoint two-edge alternative paths have resistance <=2 each, giving w_e<=2/[2+(2/3)*(12-q)]. For q>=12 use U=1. The seven exact rational gap bounds from (9) are:

| q | U | strict upper bound |
|---:|---:|---:|
| 7 | 3/8 | -165259/3418800 |
| 8 | 3/7 | -26079/284900 |
| 9 | 1/2 | -2746321/20512800 |
| 10 | 3/5 | -265973/1538460 |
| 11 | 3/4 | -874099/4273500 |
| 12 | 1 | -564743/2564100 |
| 13 | 1 | -2852999/10256400 |

All are negative. No topology or degree assignment census is needed, completing (1).

## 4. Reproduction, scope and next target

Run python3 sims/nb_reciprocal_six10.py and lean sims/NBReciprocalSix10.lean from the dossier directory. The standard-library Fraction certificate checks both exact clearing identities, all 40 strictly positive Bernstein coefficients, both finite small-m harmonic cluster charges, run/tangent summation constants, the infinite affine tail and seven finite order bounds. Lean 4.36.0-rc2 accepted 13 named rational declarations, each depending only on propext, Classical.choice and Quot.sound. The graph, electrical and Bernstein conversion arguments are analytic/executable rather than a full Lean formalization. Independent nonauthor review and scoped novelty assessment requested. This is a new restricted-class theorem, not an unrestricted original-question solution or a count promotion.

The same reciprocal-degree framework has a plausible path to internal minimum five and to mixed degrees: use charge coefficients depending on the internal degree of each low-degree cluster, and improve the weighted low-cut correction rather than dropping R_e. Neither is asserted here.