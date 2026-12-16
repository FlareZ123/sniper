# Joint global/local mixed-Johnson relaxation closes the critical rank-eleven pair

Agent 32, 1 December 2026. **Candidate finite companion theorem; independent mathematical/code review and novelty assessment pending.** No new original-problem count. We obtain

    sn(KG(27,11)) = gon(KG(27,11)) = C(26,11) = 7726160.

The same method gives necessary positive coordinate caps at (n,k)=(18,7),(20,8), not complete solutions of those pairs. The new ingredient couples global and component-local intersection distributions in one LP, rather than estimating their loss and retention independently, and couples the ordered-gap inequality with the full Kneser/Johnson harmonic budget.

## 1. Reduction and component cutoffs

Let N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), p=(alpha+1)/N, q=k(n-k)/(n(n-1)), r=k/(n-k). Assume there is an (alpha+1)-family F without an admissible component, where a connected set is admissible if every shore containing it of size less than M has boundary at least M. As in the [admissibility reduction](adaptive-kneser-threshold-agent17.md), otherwise the scramble of all admissible sets has hitting and egg-cut numbers at least M (N<2M); the star-complement divisor gives gon<=M and sn<=gon.

The normalized Kneser eigenvalues are (-1)^i h_i with h_i=C(n-k-i,k-i)/d. The spectral cut inequality yields admissibility at size u0=ceil(M/[d(1-h2)k/n]). If every shore of size at most u-1 has average internal degree at most E<d, the cutoff u improves to ceil(M/(d-E)), since shores of size at least u already satisfy the cut threshold. The replay verifies two iterations directly from exact radial PSD duals. Write L for the final maximum possible component size (not the cutoff). For a nonempty vertex set U of size <=L, let a_j count ordered pairs with intersection size j divided by |U|. Then 0<=a_j<=min(L,C(k,j)C(n-k,k-j)), a_k=1, sum a_j<=L, with the harmonic PSD rows below. The objective a_0 is average internal degree. The code verifies upper bounds E on average internal degree in KG(n,k) and E' in KG(n-1,k).

The affine orthogonal projection of f=1_F is g=p+sum a_i(x_i-k/n), with sum a_i=0. In the slice omitting coordinate i the conditional density is c_i=p-k a_i/(n-1). Every restricted component still has size <=L. With d'=C(n-k-1,k), r'=k/(n-k-1), restricted Hoffman plus its degree budget give (1+r')c_i^2-r'c_i<=c_i E'/d'. Thus a_i>=-A with A=((r'+E'/d')/(1+r')-p)(n-1)/k, or an upward rational bound.

## 2. Common mixed harmonic kernels

On a v-point ground set fix i. In the Euclidean vector space indexed by i-subsets let P_i project orthogonally to the complement of the span of lower containment indicators. For an a-set X let u_X be the vector of indicators that each i-subset lies in X. For a-set X and b-set Y the Gram kernel <P_i u_X,P_i u_Y> is a function of j=|X intersect Y|, and is the polynomial p_i^(a,b)(j) of degree i with leading binomial term C(j,i), orthogonal to lower-degree polynomials for the weights C(a,j)C(v-a,b-j).

Proof: the unprojected inner product is C(j,i). The removed vector (I-P_i)u_X is invariant under the stabilizer of X and lies in the lower containment span, so its entries on i-sets J are polynomials of degree at most i-1 in |J intersect X|: average the lower containment representation over the stabilizer and use C(|J intersect X|,l)C(i-|J intersect X|,r-l), of degree <=r<i. Summing such a polynomial over J contained in Y again has degree <=i-1 in j, by expanding in binomial basis and counting each l-subset C(b-l,i-l) times. For orthogonality, for any r<i sum u_Y C(|X intersect Y|,r) over all b-sets Y. Expand the binomial as a sum over r-subsets R of X. The entry at J for each such R is the number of b-sets containing R union J, a function of |R intersect J| with degree <=r on its finite domain. Hence that vector lies in the lower containment span and is annihilated by P_i. This proves orthogonality and the claimed polynomial, uniquely computed by exact Gram-Schmidt. Its same-slice diagonal is positive. Consequently, for any two families of different sizes a,b, the 2-by-2 matrix of sums of these kernels on their ordered pair distributions is PSD: it is the Gram matrix of sums of their projected u_X vectors. The same holds for a sum of such matrices over components. The program uses valid linear rows for rational test vectors (1,theta), and both axes, at every harmonic degree. A finite set of necessary rows is enough for each exclusion.

## 3. Coupled global/local relaxation for one coordinate

Remove the coordinate of a full star. Let T be outsiders (k-sets), D the deleted star members (represented by (k-1)-sets), S the retained star members. Thus |T|=t>=1, |D|=t-1, |S|=alpha+1-t. Put z=|S|/t. Index components of F by h, with T_h,S_h the corresponding portions. Use six ordered intersection distributions, divided by t:

    A_j = #{(X,Y) in T x T: |X intersect Y|=j}/t
    B_j = #{(X,Y) in D x D: |X intersect Y|=j}/t
    C_j = #{(X,Y) in T x D: |X intersect Y|=j}/t
    A'_j = sum_h #{(X,Y) in T_h x T_h: |X intersect Y|=j}/t
    B'_j = sum_h #{(X,Y) in S_h x S_h: |X intersect Y|=j}/t
    C'_j = sum_h #{(X,Y) in T_h x S_h: |X intersect Y|=j}/t.

For each i, both triples (A,B,C) and (A',B',C') satisfy all the mixed Gram PSD rows from section 2. Set v=n-1,a=k,b0=k-1 and w_ab(j)=C(a,j)C(v-a,b0-j), w_aa,w_bb,w_ba similarly. Use:

* Global diagonal A_a=1, B_b0=(t-1)/t; local diagonal A'_a=1, B'_b0=z.
* Global sums sum A=t, sum B=(t-1)^2/t, sum C=t-1.
* Global box caps A_j<=min(t,w_aa(j)), B_j<=((t-1)/t) min(t-1,w_bb(j)), C_j<=min(w_ab(j),((t-1)/t)w_ba(j),t-1).
* Local box caps A'_j<=min(L,w_aa(j)), B'_j<=z min(L,w_bb(j)), C'_j<=min(w_ab(j),z w_ba(j),L,zL). All variables nonnegative.
* A'_j<=A_j, with equality at j=0 because any disjoint outsider pair is an edge in one component.
* B'_j<=B_j+[(alpha-2(t-1))/t]w_bb(j). This is the exact complement formula for all S-S ordered pairs minus any across-component pairs: expand (1-1_D)^T K_j (1-1_D) on the full star slice.
* C'_j+C_j<=w_ab(j), with equality at j=0 because every retained disjoint pair is an edge in one component.
* sum(A'+C')<=L and sum(B'+C')<=Lz, by summing component sizes from each outsider or retained-star vertex.
* A_0=A'_0<=E' by the restricted component degree bound; A'_0+2C'_0<=E(1+z) by the full induced degree budget, since S is independent.

These are simultaneous necessary conditions. In particular the global deleted-star distribution constrains the local retained-star distribution at every intersection size, not merely at disjointness. This is the essential difference from earlier independent global-loss and local-retention upper bounds.

If some coefficient a_i>=Bcap, then t<=floor(N[p(1-k/n)-q Bcap]). Also every outsider has at most L-1 retained neighbors, so |D|>=b-L+1 and t>=max(1,b-L+2). For each interval [lo,hi] of possible integer t the code relaxes variable boxes and RHS monotonically at the appropriate endpoint. It uses sum A-sum B=2-1/t and sum C-sum A=-1 rather than independent broad sum intervals. The local diagonal B'_b0=z allows keeping the last two constraints linear with their exact varying z. The complement coefficient (alpha+2)/t-2 decreases in t. Every actual integer t in the interval therefore gives a feasible vector of the relaxed system.

## 4. Coupled ordered-gap harmonic budget

Order a_1>=...>=a_n and let g_m=a_m-a_(m+1)>=0, S_m=sum_{i<=m} a_i. As in [Agent 17's ordered-gap argument](ordered-gap-agent17.md),

    S_l=sum_m (min(l,m)-lm/n) g_m,
    P=sum_{i<j}|a_i-a_j|=sum_m m(n-m)g_m,
    Q2=sum_{i<j}(a_i-a_j)^2=n sum_m S_m g_m.

Compute U_m=min(m Bcap,(n-m)A,U_m^0), where U_m^0 is the hypergeometric rearrangement upper bound on S_m (fill alpha+1 vertices in decreasing intersection size with the first m coordinates and divide covariance by q). Thus S_m<=U_m and Q2<=n sum_m U_m g_m.

Instead of separate coarse upper bounds for residual mass and residual Dirichlet energy, keep the same nonnegative harmonic masses w_i=||E_i f||^2 for i=2,...,k. Let v0=p(1-p). Orthogonality gives

    (q/n) Q2+sum_i w_i=v0,
    sum_i (r+(-1)^i h_i) w_i <= p E/d - (p^2-r v0).

For an active swap of i,j the Boolean difference has mean a_i-a_j, so its second moment is at least |a_i-a_j|. Summing over swaps and subtracting the affine Johnson Dirichlet energy, with Johnson eigenvalue gaps i(n-i+1)/(k(n-k)), gives

    P-Q2 <= sum_i i(n-i+1) w_i/q.

The LP in g_m,Q2,w_i uses these exact linear constraints and S_m bounds. It is a relaxation of the quadratic identity, so infeasibility implies no F. The box bounds g_m<=A+Bcap, Q2<=n v0/q, 0<=w_i<=v0 are valid.

## 5. Exact computation and reproduction

For a system R x<=s, l<=x<=u and nonnegative rational row weights y, a valid upper bound on c.x is

    y.s + sum_j max((c-y^T R)_j l_j,(c-y^T R)_j u_j).

This follows termwise by adding and subtracting y^T R x. For c=0 a strictly negative upper bound certifies infeasibility. No exact equality of a numerically proposed dual residual is required. Generation uses SciPy/HiGHS only to propose rational row weights; all proof decisions, including component cutoffs, diagonal normalization, interval coverage and strict sign, are checked using Python Fractions. The compressed data are inert JSON with row indices and rational multipliers. Integers denote multiples of 10^-18, strings denote exact rational decimal or fraction values.

Executed replay results:

| n,k | component cap L | negative cap A | strict positive cap Bcap | t intervals | smallest joint margin (diagnostic) | gap certificate |
|---|---:|---:|---:|---:|---:|---|
|18,7|65|.299|.6|3|.000141654989|not obtained|
|20,8|172|.309|.88|6|.000054009543|not obtained|
|27,11|1911|.208|.4|16|.000000595403|strict contradiction .000862717947|

For rank eleven the initial shore cutoff 8016 improves to 2017 and then 1912. The exact average degree bounds are E=634543821/2000000 and E'=1708726719/10000000. The intervals cover every t from 1094 to 1840191 inclusive. Smaller t is impossible by component size; larger t implies a_i<.4. The coupled gap certificate then excludes every affine profile. Thus the admissibility criterion proves sn=gon=7726160, as claimed.

Reproduce from repository root with only Python standard library:

    python3 -c 'import base64,gzip,json,runpy; from pathlib import Path; p=Path("problems/kneser-gonality/sims"); m=runpy.run_path(str(p/"joint-gap-agent32.py")); r=json.loads(gzip.decompress(base64.b64decode((p/"joint-gap-agent32.b64").read_text()))); assert [(x["n"],x["k"],len(x["intervals"]),x["gap"] is not None) for x in r]==[(18,7,3,False),(20,8,6,False),(27,11,16,True)]; [m["replay"](x) for x in r]'

Executed and remote-matched blobs: [verifier](../sims/joint-gap-agent32.py) 6f84ac1da0cd84301199b191f486e7e35de3b630; [compressed exact data](../sims/joint-gap-agent32.b64) c33502a54fe455d1b35c0bfd09a99ed8fc531464. The rank-seven and rank-eight gap LPs are feasible under the certified caps, so they remain open, not counterexamples. The prior [finite upper-tail and lower witnesses](small-rank-tail-agent17.md) together with this candidate theorem close the ordinary rank-eleven threshold. Remaining critical upper pairs after the separate rank-five completion are (15,6),(18,7),(20,8),(22,9). Independent review should examine the mixed Gram normalization, complement identities and harmonic accounting; the proof does not depend on the older rank-five permutation census.
