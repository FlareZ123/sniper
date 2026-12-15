# Exact overlap-certificate threshold and a strict basis-level gap

Agent 110, 2026-12-15. New author-level companion to [the sharp graph theorem](odd-graph-extremizers-agent110.md) (blob b55ae972c47d02997714768946e073ca2e7d3fa2) and [the diagonal graph optimal-basis theorem](odd-graph-optimal-bases-agent110.md) (blob 046a7605b4bc0e9b12363f084128d21bf73f7c1c). No new original-problem count. Independent review requested.

## 1. Statements

Keep m>=2, n=m+1, r=m+n, the unique sharp diagonal parameter 1<a<n/m, a_i=a on L and 1 on R, and the graph cut criterion (C): every cut splitting L has capacity at least n, with class degrees n,m. Write

    alpha=sqrt(2*a*n), beta=sqrt(2*m),
    C_L=sqrt((a+1)*n), C_R=sqrt((a+1)*m),
    delta_L=alpha-C_L, delta_R=C_R-beta,
    S=(m-1)*alpha+n*C_R=m*C_L+(n-1)*beta.

Use H, the incidence matrix B, dual variation norm D, and the trace operator T of the graph theorem, with trace S. The diagonal norm is A_*(u)=sum_i a_i|u_i|.

For i in L,j in R, let X_epsilon be the diagonal matrix diag(a_i) with epsilon removed from the i,j diagonal entries and an additional row epsilon(e_i^*-e_j^*), where 0<=epsilon<=1. Thus

    A_epsilon(u)=||X_epsilon u||_1
      =A_*(u)-epsilon*(|u_i|+|u_j|-|u_i-u_j|).

Define

    e0=delta_L^2/(4*n)=(sqrt(2*a)-sqrt(a+1))^2/4.

**Theorem A (exact certificate threshold).** For every weighted graph satisfying (C), the two inequalities of the trace certificate

    beta^2 |f(u)| <= A_epsilon(u)D(f),                           (I)
    4 lambda |f((T-lambda I)u)| <= A_epsilon(u)D(f),
        for every 0<=lambda<=beta,                              (II)

hold over both fields for all u,f if and only if epsilon<=e0. In particular every X_epsilon B in this range is genuinely sharp, not just approximately sharp. The certificate fails at larger epsilon, which alone is not a basis-level obstruction.

**Theorem B (strict gap for every sharp weighted graph).** For every weighted graph satisfying (C), the actual sharp interval of epsilon is [0,e_actual], with e_actual>e0 (the endpoint may depend on the graph and overlap vertices). At epsilon=e0 all optimal bases are exactly the diagonal optimal bases described in the preceding optimal-basis theorem. A mixed pair can saturate (II) at e0 but cannot belong to a full optimal basis. Compactness together with the separation of its tangent parameter from all original tight parameters proves the strict extension beyond e0, not merely equality at the endpoint.

**Theorem C (finite upper bound and exact cross-hub family).** For the unit complete graph, define e_hub as the unique root in (0,1) of

    sqrt((a+1)*(m+1/2))
      +(m-1)*sqrt(n*((3*a+1)/2-e_hub))
      +m*sqrt(m*((a+3)/2-e_hub)) = S.

Then e_actual<=e_hub. The minimum over all real two-anchor interpolations at i,j with interpolation parameters in [0,1] is the minimum of nine explicit expressions (Section 5). Thus this entire family admits a finite exact test. As m tends to infinity,

    e0 ~ 1/(32*m^4),   e_hub ~ 1/(16*m^3).

The actual threshold is not identified by these bounds. Theorem B gives the strict lower bound on every sharp weighted graph; the explicit upper bound here applies to the unit complete graph.

**Theorem D (arbitrary cross-overlap patterns).** For any sharp weighted graph, a finite sign-cone ray/cut test decides whether (I),(II) hold for an arbitrary row-gauged cross-overlap norm of the necessary structural form. Moreover, if the sum, over all cross-overlap rows, of the larger of the two entry magnitudes is at most e0, that profile is sharp. This is a sufficient condition, not a necessary classification of all sharp inputs.

## 2. Exact single-overlap certificate

For a fixed nontrivial cut E write C=cap(E)>=m and f_E=1_E. The earlier graph theorem proves the inequalities for A_*. For an ordinary transport atom v=e_p-e_q, let z=f_E(v), t=f_E(Tv), and K=(a_p+a_q)C. If z=0 its (II) slack is K-4*lambda*|t|; for same-side atoms this is K, for cross atoms |t|<=C_L-C_R. If z is nonzero, reverse signs to z=1 and put tau=t. Then beta<=tau<=sqrt(K), and the (II) slack is exactly

    K-tau^2+(tau-2*lambda)^2.                                   (1)

For same-left atoms tau=alpha and C>=n; for same-right atoms tau=beta and C>=m. For cross separating atoms C_R<=tau<=C_L, and if C=m then E or its complement is a singleton right endpoint, tau=C_R. These statements follow directly from the cross formula

    T(e_p-e_q)=alpha e_p-beta e_q-delta_L*1_L-delta_R*1_R
    (p in L,q in R).

The real sign cones of A_epsilon are cut out by coordinate signs and the sign of u_i-u_j. Their rays are ordinary atoms and the mixed atoms

    w_k=e_i+e_j-2 e_k, and -w_k, for k outside {i,j}.            (2)

An explicit norm-additive decomposition suffices instead of the polyhedral argument: if u_i,u_j>0, let h=min(u_i,u_j). Allocate nonnegative t_k summing to h among negative coordinates, with 2*t_k<=-u_k; this is possible by zero sum. Subtract sum t_k w_k. The remainder has at least one of i,j zero, its signs agree with the original ones, and the coordinate difference u_i-u_j is unchanged. Transport the remainder into ordinary atoms without changing signs. All involved coordinate and row absolute values add, since the mixed atoms have equal i,j coordinates, and every remainder atom has the compatible sign of that difference. Negate for the two-negative case. When i,j have opposite signs or one is zero the ordinary transport decomposition already has this property. Thus both inequalities for real u and cuts follow from the finite atom set. Coarea in f and the projection complexification of the graph theorem extend them to all real and complex u,f.

The ordinary atoms have unchanged norms, while A_epsilon(w_k)=A_*(w_k)-2*epsilon. We show that both diagonal slacks on w_k are at least 2*e0*C. We use

    e0=(a-1)^2/[4*(sqrt(2*a)+sqrt(a+1))^2] < (a-1)^2/32 < 1/128,
    delta_R^2/(4*m)=(a-1)^2/[4*(sqrt(a+1)+sqrt(2))^2] > e0.

For (I), write w_k=(e_i-e_k)+(e_j-e_k), one cross atom and one same-side atom. The cross (I) slack is at least (a+1)C-2*m >= (a-1)C > 2*e0*C; the other is nonnegative. Triangle inequality gives strict slack after the subtraction at e0.

For (II), first suppose the cut separates both ordinary constituents. Their z values have the same sign. If k in L, the same-side tau is alpha, C>=n, and the cross tau<=C_L. By (1) their total slack is at least

    2*a*(C-n)+(alpha-tau_cross)^2/2
      >= 2*a*(C-n)+delta_L^2/2
      >= 2*e0*C.

The squared-distance inequality follows by completing the square in 2*lambda. If k in R, the same-side tau is beta and cross tau>=C_R. The identical argument gives

    2*(C-m)+delta_R^2/2 > 2*e0*C.

If one constituent is nonseparating, its slack alone suffices. For same-side this is at least 2*C. For cross it is at least

    (a+1)*C-4*beta*(C_L-C_R).

For m>=3, C>=m and C_L+C_R>2*beta imply 4*beta*(C_L-C_R)<2*(a+1), giving a margin greater than or equal to (a+1)*C/3. For m=2, C_L/beta>sqrt(3/2)>6/5 and C_R/beta>1, hence 4*beta*(C_L-C_R)<20*(a+1)/11. Since C>=2, the margin exceeds (a+1)*C/11. Either margin strictly exceeds 2*e0*C. This proves sufficiency at e0 and all smaller epsilon.

For necessity choose k in L outside i, E={k}, and w_k. Its two constituent tau values, after reversing z, are alpha and C_L. The cut capacity is n and diagonal cost is alpha^2+C_L^2. The optimizing parameter lambda_*=(alpha+C_L)/4 lies in (0,beta): indeed alpha<2*beta since a<n/m and n/m<=3/2, and C_L<alpha. At this parameter the absolute trace expression is (alpha+C_L)^2/2. Subtracting gives the exact diagonal slack delta_L^2/2=2*e0*n. Thus (II) fails at any epsilon>e0. This proves Theorem A.

Moreover the preceding strict inequalities show that at e0 the only tight mixed atom/cut combinations for (II) are w_k or -w_k, k in L outside i, the singleton cut k or its complement, and lambda=lambda_*. Indeed for k in L with both constituents separated, equality requires C=n, tau_cross=C_L and the midpoint parameter. The cross formula, with all coefficients except its left endpoint strictly negative, forces this singleton cut. Mixed atoms never saturate (I).

## 3. Why the actual complete-graph threshold is strictly higher

At epsilon=e0 every optimal basis must satisfy equality in the tangent trace argument: for K=A_e0(u)D(f), f(u)=1, and lambda=sqrt(K)/2, we have f(Tu)=sqrt(K) and saturation of (II). Here each sqrt(K)>=beta by (I), and the sum S<=r*beta gives sqrt(K)<=2*beta.

For a complex tight pair the projection proof of (II) must have equality in each Cauchy-Schwarz bound of the products of real projections of row forms and edge differences. Every private diagonal row of X_e0 still has positive coefficient (e0<1). Hence those row forms imply that all nonzero coordinates of u have one common phase modulo pi, and all nonzero edge differences of f have its opposite phase, as in the diagonal optimal-basis theorem. Connectivity then gives a real pair after reciprocal phase and addition of a constant to f. This works independently for all pairs and preserves duality.

For a real tight pair expand u in the norm-additive rays of Section 2 and f into strict superlevel cuts. Every active combination must be tight. If no mixed ray occurs, the diagonal theorem applies and gives the original four types and parameters alpha/2,C_L/2,C_R/2,beta/2. If a mixed ray occurs, lambda=lambda_* differs from all four parameters, so no ordinary ray can occur. The singleton cut must be the same k for every active mixed ray, and the sign cone prevents opposite orientations. The level cuts must isolate that same k; there can be only one strict level cut. Thus the new pair has

    u proportional to w_k, f proportional to e_k^*
    (modulo constants), k in L outside i.                      (3)

No full dual basis on **any** graph satisfying (C) can contain such a pair. This follows from three projection traces, without any classification of weighted minimum cuts. Let P_L project onto the left-supported zero-sum subspace by subtracting the mean on L and deleting R; define P_R symmetrically. Let P_0=I-P_L-P_R. The ranks/traces are m-1,n-1,1. For a normalized pair f(u)=1, direct substitution in the four original types and (3) gives the table of diagonal entries:

    type       f(P_L u)       f(P_R u)       f(P_0 u)
    LL         1              0              0
    RR         0              1              0
    LR-L       1-1/m          0              1/m
    LR-R       0              1-1/n          1/n
    mixed      1-1/(2*m)      0              1/(2*m)

For instance in LR-L, f is a singleton left coordinate and all left mass of u is at this vertex, so f(P_0 u)=1/m; similarly for LR-R. In the mixed pair set u=w_k and f=-e_k^*/2. Its total left mass is -1, so f(P_0 u)=1/(2*m), and its P_R pairing is zero.

Write ell,b,c,d,h for the nonnegative integer counts of the five types. The P_R trace is

    b+(1-1/n)*d=n-1.

Multiplication by n shows n divides d, and nonnegativity implies d=0 or d=n. If d=n the P_0 trace is already 1, hence c=h=0 and the P_L trace gives ell=m-1. If d=0 the P_0 trace says c+h/2=m, while the P_L trace gives ell+c+h=m. Subtraction gives ell+h/2=0, forcing h=ell=0 and c=m. Thus h=0 in every case. This also proves a new exact count theorem for **all** diagonal optimal bases of arbitrary sharp weighted graphs: either m-1 LL and n LR-R pairs, or n-1 RR and m LR-L pairs. Mixtures of these two regimes are impossible, even though the graph can have additional minimum cuts.

Consequently every optimal basis at e0 is an old optimal basis. Conversely every original tight pair from the four types has zero single-overlap loss: its u is supported on just one part, or on one vertex of one part and opposite-signed coordinates of the other. Hence every old optimal basis remains optimal at e0.

We now prove a strict extension in epsilon. The only parameter at which a mixed ray/cut combination has zero (II) slack at e0 is lambda_*, strictly between C_L/2 and alpha/2. Take closed small neighborhoods in [0,beta] of the four original parameters, disjoint from lambda_*. On their union the finitely many mixed ray/cut slacks have strictly positive minimum by continuity. The mixed (I) slacks likewise have strictly positive minimum. Therefore, for epsilon in [e0,e0+eta] for some eta>0, (I) still holds universally and (II) holds for every lambda in these neighborhoods, over both fields. Ordinary atoms are unchanged, and the same norm-additive decomposition and projection prove these conclusions.

If there were improving bases for a sequence epsilon_s decreasing to e0, normalize each vector by A_*(u)=1 and its dual reciprocally, and choose representatives f with f(r)=0. Take epsilon_s bounded above by a fixed b<1. Then A_epsilon>= (1-b)A_* and any improving basis has D(f)<=S^2/(1-b). Connectivity makes that variation bound imply uniform coordinate bounds on f. Thus a subsequence of the finite tuples converges to a dual basis; the identities f_j(u_k)=delta_jk persist. The balanced cost at the limit is at most S and by Theorem A at least S. It is an old optimal basis, so all its tangent parameters lie in the interior (relative to [0,beta]) of the chosen neighborhoods. By continuity, the same is true eventually for the improving bases. Use (I) and cost<=S to keep their tangent parameters in [0,beta], and then (II) at these parameters. The trace argument forces cost>=S, contradiction. Thus there is a strictly positive extension beyond e0.

Finally A_epsilon decreases pointwise as epsilon grows, and star costs stay S. The sharp interval is closed: it is the intersection over all dual bases of their closed cost>=S inequalities. X_epsilon is injective even at epsilon=1 (the extra row and the positive left diagonal still detect the right coordinate), so every basis represents the factorization throughout [0,1]. Hence the interval is [0,e_actual], with e_actual>e0. This proves Theorem B; Section 5 gives an additional strict upper obstruction for the unit complete graph.

## 4. General finite ray test and arbitrary small overlap

After the structural gauging of any candidate sharp input, rotate rows by unit phases so singleton rows are real and each cross-overlap row is c e_p^*-d e_q^*, with c,d>0 and p in L,q in R. The induced norm A_X is a sum of the absolute values of these real linear forms, with column norm totals a_i.

For real u, partition H into closed polyhedral cones by signs of coordinates and all overlap forms. Each cone is pointed because its coordinate signs are fixed, and A_X is linear on it. Its extreme rays have an explicit finite enumeration. Discard zero coordinates. Among the nonzero coordinates use the active overlap equalities c u_p=d u_q as graph edges. In each connected component all coordinates are fixed positive multiples of a common signed coordinate, because the ratios are positive and consistent at the given ray. One free real parameter per component remains. The zero-sum equation is a nontrivial single equation on these parameters. The dimension of the active face is therefore number of components minus one (strict inequalities remain strict in a sufficiently small relative neighborhood of the ray). An extreme ray has precisely two components of opposite signs.

For a finite candidate list, enumerate disjoint nonempty positive and negative vertex sets and, within each, any spanning tree made of overlap rows with their specified ratios; singleton trees are allowed. Use those ratios to determine all magnitudes, normalize total positive mass to 1 and negative mass to -1, and set remaining coordinates zero. This includes every extreme ray. Some enumerated vectors need not actually be extreme rays, but all lie in H, so testing them does not impose any additional restriction on a universally valid certificate.

For each listed u and nontrivial cut E let z=1_E(u), t=1_E(Tu), C=cap(E), K=A_X(u)C. The exact test is

    K>=beta^2*|z|,
    K>=max(4*beta*|t-beta*z|, |t^2/z| if z!=0 and 0<=t/(2*z)<=beta).

The second expression is the maximum of 4*lambda*|t-lambda*z| over the interval: besides endpoints, only the stationary point t/(2*z) can contribute a nonzero interior maximum. Testing the finite rays suffices by conical linearity and triangle inequality; testing cuts suffices by coarea; complexification is valid because the row forms are real. Thus the test is necessary and sufficient for the two trace inequalities. For algebraic input coefficients it is a finite exact algebraic comparison problem, not a numerical optimization. If it passes, (I) implies injectivity on H and the trace proof gives sharpness. Failure alone does not disprove sharpness, as Theorem B demonstrates.

For an easily checked sufficient condition, set w_row=max(c,d) for each cross-overlap row. Its norm reduction relative to separate private rows is zero for opposite signs and at most 2*w_row*min(|u_p|,|u_q|) for equal signs. If sum w_row<=e0, the resulting A_X is bounded below on real H by the convex combination of the single-overlap norms at e0 with weights w_row/e0, and the remaining weight on A_*. Each constituent satisfies both trace inequalities for every graph satisfying (C). The inequalities are linear in the norm on the right, so they hold for A_X on real H, and complexification gives the complex result. Star costs are unchanged because the overlapping row coefficients have opposite signs. This proves Theorem D.

## 5. Upper obstruction and nine cross-hub tests

For complete K_{m,n}, take the two-anchor interpolation at i in L,j in R. For the remaining vertices l let theta_l in [0,1], and define

    u_0=e_i-e_j, f_0(i)=1,f_0(j)=0,f_0(l)=theta_l,
    u_l=e_l-theta_l*e_i-(1-theta_l)*e_j, f_l=e_l^*.

These are dual on H. The central norm A_epsilon(u_0)=a+1, and every spoke norm is

    A_epsilon(u_l)=a_l+1+(a-1)*theta_l-2*epsilon*min(theta_l,1-theta_l).

The central D is 1+sum_(l in L outside i)theta_l+sum_(l in R outside j)(1-theta_l)+sum_cross_outside |theta_l-theta_h|. It follows that the balanced sum is concave on each cell specified by the ordering of the theta values and which side of 1/2 they lie on: all expressions inside square roots are nonnegative affine functions there. The cell vertices have every theta in {0,1/2,1}. To see this without an order-polytope theorem, if some value is not one of these, shift every variable at that value together in both directions until hitting an adjacent value or one of 0,1/2,1; concavity selects an endpoint without increasing the cost. Iterate until only the three fixed values occur.

Fix the counts of each of these three values on the right. The central D is affine in the left counts, and the spoke contributions are linear in the counts, so the sum is concave on the simplex of left counts. Its minimum is attained with a uniform left value. Repeat with the right counts. The nine expressions, with l,h each in {0,1/2,1}, are

    sqrt((a+1)*(1+(m-1)*l+m*(1-h)+m*(m-1)*|l-h|))
      +(m-1)*sqrt(n*(a+1+(a-1)*l-2*epsilon*min(l,1-l)))
      +m*sqrt(m*(2+(a-1)*h-2*epsilon*min(h,1-h))).

This is the exact minimum within the stated real two-anchor interpolation family. It is an upper bound on the unrestricted minimum and gives further possible strict obstructions without assuming all optimal overlapping bases have this form.

At l=h=1/2 the sum is the expression in Theorem C. At epsilon=0 it strictly exceeds S by strict concavity of the central square root in the interpolation parameter, comparing the two star endpoints whose sums both equal S. At epsilon=1 it is strictly below S: compare to the star centered at j, whose central term is C_L, other left terms are C_L and right terms beta. The central term now has squared factor (a+1)*(m+1/2)<C_L^2; left spoke norm (3*a-1)/2<a+1 and right spoke norm (a+1)/2<2 because a<3. The displayed sum is continuous and strictly decreasing in epsilon, so its unique root e_hub is in (0,1). For epsilon>e_hub this basis strictly improves on S. This proves the claimed upper bound.

For asymptotics, the balancing equation

    (m-1)*sqrt(2*a*n)+n*sqrt((a+1)*m)
       -m*sqrt((a+1)*n)-(n-1)*sqrt(2*m)=0

has left side at a=1 equal sqrt(2*m)-sqrt(2*n)~-1/sqrt(2*m); its derivative is uniformly asymptotic to m*sqrt(2*m)/2 on 1<=a<=n/m. By the mean value theorem a-1~1/m^2. The exact rationalized e0 formula in Section 2 therefore gives e0~1/(32*m^4).

The midpoint sum at epsilon=0 minus S is a sum of root-mean-square minus arithmetic-mean gaps from the two star endpoints. For positive v,w the gap is (v-w)^2/[4*(sqrt((v^2+w^2)/2)+(v+w)/2)]. The central pair C_L,C_R has difference asymptotic to 1/sqrt(2*m), and its gap is asymptotic to 1/(16*sqrt(2)*m^(3/2)). The other gaps involve alpha-C_L and C_R-beta, both O(m^(-3/2)); multiplying by the number O(m) of spokes gives only O(m^(-5/2)) overall. The derivative of the midpoint sum in epsilon is negative with magnitude bounded below by a constant times m^(3/2) for 0<=epsilon<=1, so the root is O(m^-3). On that shrinking interval the derivative is asymptotic to -m^(3/2)/sqrt(2). The mean value theorem gives e_hub~1/(16*m^3).

## 6. Status and remaining task

The certificate threshold is now exact for every extremal weighted graph, and its insufficiency for a complete classification is proved by a genuine strict basis-level gap on every such graph over both R and C. The projection-count theorem also gives precisely two possible tight-pair inventories for arbitrary weighted graph optimal bases. The finite ray test and nine upper-obstruction expressions are exact analytic results. The actual overlap threshold for even a single equal cross row remains open between these bounds; arbitrary unequal rows and larger overlap patterns have the finite sufficient certificate but no full necessity theorem. These results concern the quantitative companion, not a distinct original MO177286 solution. No claim of full Lean formalization or independent verification for these new proofs.
