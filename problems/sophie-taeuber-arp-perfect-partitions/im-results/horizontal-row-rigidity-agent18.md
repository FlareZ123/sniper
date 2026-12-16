# Horizontal polynomial rigidity and the unrestricted two-thirds bound

Agent 18, 2026-12-12, issue #4539. New author-level partial theorem, conditional on the cited analytic and polynomial inputs. The previous A18 six-sevenths exponent is superseded. No edge-to-edge or unit-balanced assumption is made.

## Statements

Fix D0<infinity. For arbitrary partitions of H(n) into r convex pairwise Euclidean noncongruent lattice polyiamonds with area defect D<=D0, for every epsilon>0 and all sufficiently large n,

    r < n^(2/3+epsilon).                                     (T)

In fact no such partition has a hole-free weak full-neighbor reciprocal chart containing a square of side n^sigma for any fixed sigma>0. Here a chart is a convex integer piecewise-affine height on the square, with actual distinct tile subgradients, tight six-direction supports and the standard area stencils. The conclusion is local: no global reciprocal chart is required. This theorem removes the last extreme-aspect restriction from [A18 local charts](local-charts-unrestricted-agent18.md) (blob d3f437c1b85c1b86631ff1eadc5d6383b6cb04f1). The previously stronger exponent 1/2 for strictly generic and sparse-hole unit-balanced maps remains applicable.

Main new ingredient: when the transverse rescaled dimension is too short for the previous two-coordinate elliptic bootstrap, differentiate only along the long reciprocal direction. Exact integer horizontal polynomial rows then imply a rigid positive leading-coefficient recurrence in the transverse coordinate. Its high differences decay faster than any fixed power of the row count. The integer threshold forces that coefficient to be constant, and a triangular coefficient induction recovers a two-variable polynomial (or congruent tiles).

Inputs: [A18 local charts](local-charts-unrestricted-agent18.md) §§1–3 (unrestricted area capacity, bad-cell budget, graph neighborhoods and injective charts); [A18 weak local projection](weak-reciprocal-projection-agent18.md) (c1c054f31ddb38a63b2f5787d9a8458cb7f63e84) §§3,5; [A18 local MA](local-ma-virtual-holes-agent18.md) (e09542028e3e06393559a33313d9fe7c1079a22b) §§2,4–6; [A91 anisotropic block](anisotropic-block-obstruction-agent91.md) (02a30f50fcf5e8e273c472d84f77c6061df381f5) §§4,6; [A53 polynomial](reciprocal-polynomial-rigidity-agent53.md) (d2cab19b346d1f5b294e5f34df0850f77f91d4ca) and [A44 all-degree poles](weighted-height-poles-agent44.md) (3ab2a90fae220fecd763135bba02233ba3f58d8e). These prior author-level analytic dependencies have not yet been independently reviewed end to end.

## 1. Scale and notation

Work along a sequence n→infinity at fixed D0. By A18 local charts §1, uniformly for arbitrary partitions,

    r<=n^(1+o(1)),   A>=n^(1-o(1)),   B=A+D~A,   S=sqrt(A).

Here A,B are the smallest and largest tile areas in unit triangles. All axial spans are at most 2n. On a weak full-grid chart define

    X = g(i+1,j)+g(i-1,j)-2g(i,j)
    Y = g(i,j+1)+g(i,j-1)-2g(i,j)
    C = g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)
    E = g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j).

The area is K=2XY-C²-E² in [A,B], and X,Y>0, 0<=C,E<=min(X,Y). The integer shape quadruple determines the tile up to translation. All chart tiles are distinct.

Suppose a polynomial-sized square chart exists. By passing to a smaller centered square and using fixed margins, we may assume its width parameter W satisfies n^sigma<=W<=n^(1/4) for a fixed sigma>0, possibly reducing sigma. If every tile in its central half has aspect n^o(1) (largest over smallest of three axial spans), the strip-square argument bounds all spans by S n^o(1), so A18 local MA §6 applies directly, as explained in local charts §6. The proof uses A>=n^(1-o(1)) rather than A>=r; since W<=n^1/4, the required residual D/A=O(1/W) and projection bounds hold.

Otherwise pass to a subsequence and a central seed with min/max span ratio R>=n^rho for fixed rho>0. A lattice symmetry takes these spans to X=x0,Y=y0=R x0, and a square of width comparable to W around the seed fits in the original chart. Constants in W and stencil margins are immaterial; choose W as the available half-width after that rotation. In particular R<=2n and x0<=2n<=R^M for fixed M. If R<=W^(3/2), choose a fixed beta in (0,1/12). Then R^(1/2+beta),R^beta=o(W). Also x0>=sqrt(A/(2R))>=n^(5/16-o(1))→infinity. The earlier adjustable anisotropic obstruction (A18 weak projection §5) is a contradiction.

It suffices to address the extreme regime

    R >= W^(3/2).                                            (1.1)

We permit x0 as small as 1.

## 2. Horizontal high differences despite a short transverse rescaling

Set H=floor(W^(1/2)). On a centered subrectangle of index lengths comparable to W,H, the row propagation lemma (A18 local MA §2, without any virtual sites needed) applies: W/R→0 and H/W→0. It gives

    X/x0=1+o(1), Y/y0=1+o(1), C,E=O(x0), A~2x0 y0.

We retain fixed-factor inner margins for the projection and bootstrap below. Let Lx=W, Ly=W/sqrt(R), height scale H0=x0 W²=y0 Ly². Write v0=g/H0 and D_1=W Delta_i, D_2=Ly Delta_j with the corresponding backward differences. Then the four normalized shape stencils U(v0) are exactly D_11^c v0, D_22^c v0, -D_1^+D_2^+ v0, -D_1^-D_2^- v0, with components X/x0,Y/y0,C/sqrt(x0 y0),E/sqrt(x0 y0). They lie uniformly near (1,1,0,0).

Apply the local nonlinear projection of A18 weak projection §3, using F=sqrt(2xy-c²-e²) and target sqrt(A/(x0 y0)). The frozen operator at (1,1,0,0) is (D_11^c+D_22^c)/sqrt(2). Its second-difference multiplier ratios are uniformly bounded in l² for arbitrary positive Lx,Ly. In fact the A91 §4 multiplier proof is uniform in both mesh widths, not just for widths tending to zero. The number of sites N is comparable to WH. The residual is at most C D sqrt(N)/A in counting l², tending to zero. The contraction therefore gives a real height v with exactly constant F on the rectangle and

    ||U(v)-U(v0)||_2 <= C D sqrt(N)/A.                       (2.1)

The normalized stencil vectors remain uniformly near (1,1,0,0), and all derivatives of F are bounded there. In physical units g*=H0 v, the mixed correction has supremum bounded by C D sqrt(N)/S=o(1), since sqrt(N)=O(W^(3/4))<=O(n^(3/16)) and S>=n^(1/2-o(1)). As x0>=1, the physical mixed stencils of g* are still O(x0).

We use the uniform multiplier estimate of A91 §4 on this rectangle with the normalized counting measure 1/N (a constant measure factor does not affect that global estimate). For variable operators with stencil coefficients uniformly close to (1/sqrt(2),1/sqrt(2),0,0), the same absorption yields for compactly supported w

    ||D_h² w||_p <= C_p ||L w||_p,    1<p<infinity,

where D_h² denotes all scaled second differences, shifts allowed. On nested rectangles with fixed fractional **index** margins, cutoff differences through order two are uniformly bounded: the horizontal cutoff derivative scale is Lx/W=1, and the transverse one is

    Ly/H = W/(sqrt(R)H) <= C W^(-1/4).

The discrete product rule gives the interior estimate

    ||D_h² w||_(p,inner) <= C_p (||Lw||_(p,outer)
                    +||D_h w||_(p,outer)+||w||_(p,outer)).  (2.2)

This is valid even if Ly is bounded or tends to zero. The number of available lattice sites in both directions tends to infinity, and all stencil shifts consume only fixed **index** margins. No regularity in a transverse coordinate of normalized length one is being asserted.

Crucially we start the bootstrap with w=D_1^+v, not v. Subtract an affine function so w vanishes at one central site. Its first scaled differences are normalized pure/mixed stencils, bounded by a constant. For its value along index paths, a horizontal step changes w by O(1/W), and a vertical step changes w by O(1/W) as well, because the physical mixed stencil of g* is O(x0) and w=Delta_i g*/(x0 W). On a rectangle of width O(W), height O(H), this gives ||w||_infinity=O(1). Thus all the lower-order norms needed in (2.2) are bounded.

Take one scaled horizontal forward difference of the exact equation F(U(v))=constant. It gives Lw=0 with coefficients that are averages of DF along adjacent normalized shapes, hence uniformly near the frozen coefficients. Apply (2.2) at p0>=2m for any fixed desired order m. For the kth horizontal difference, the leading term is a shifted averaged linear operator on D_1^k v; the other terms are bounded-coefficient products of horizontal derivatives of shape components of positive orders <k summing to k. This is the ordinary finite-difference chain-rule induction, using the integral mean-value formula and D_1(fg)=(T_1 f)D_1 g+(D_1 f)g. It uses no differentiation in the transverse direction except the second stencils of the unknown in (2.2).

Inductively those lower products are bounded in L^(p0/k) by Holder and the preceding estimates for D_h² D_1^l v, l<k. The lower-order norms of D_1^k v and its first scaled differences are already controlled by the preceding step (and the base w bound for k=1). Apply (2.2) on successively smaller fixed-fraction index rectangles, for k=1,...,m-2. This gives

    ||D_1^m v||_(2,average,inner) <= C_m.

Returning to counting norm for g* costs x0 W^(2-m) sqrt(N). The integer height error in this particular horizontal derivative uses only the X correction in (2.1), not the large Y correction: Delta_i^m(g-g*) is a shifted Delta_i^(m-2) of X-X*, so its l² norm is at most 2^(m-2) C x0 D sqrt(N)/A. Consequently

    ||Delta_i^m g||_(2,inner)
        <= C_m sqrt(N) [x0 W^(2-m)+D/y0].                  (2.3)

The second term tends to zero since y0>=S/sqrt(2) and sqrt(N)<=C n^(3/16). The first tends to zero by choosing one fixed m large enough, since x0<=2n, W>=n^sigma and sqrt(N)=O(W^(3/4)). Thus the counting l² norm is eventually <1, and every valid mth horizontal difference on the inner rectangle vanishes exactly. Each row is an integer-valued polynomial in i of degree <=m-1 by one-variable Newton interpolation. Both index lengths remain polynomial in n. This is the key estimate missed by the isotropic proof: exact horizontal integrality is available even when Ly does not grow.

## 3. The row area identity and leading-coefficient recurrence

Write the polynomial row as P_j(t) for integer j in the inner rectangle, so g(i,j)=P_j(i). After a fixed margin in i and j, the stencils become polynomial functions of the real variable t:

    X_j(t)=P_j(t+1)+P_j(t-1)-2P_j(t)
    Y_j(t)=P_(j+1)(t)+P_(j-1)(t)-2P_j(t)
    C_j(t)=-[P_(j+1)(t+1)-P_j(t+1)-P_(j+1)(t)+P_j(t)]
    E_j(t)= [P_(j-1)(t)-P_j(t)-P_(j-1)(t-1)+P_j(t-1)].

For each interior j the polynomial Q_j=2X_jY_j-C_j²-E_j² has degree <=2m-4. At every applicable integer t its value is one of A,A+1,...,A+D. Since the horizontal width tends to infinity, the product of these D+1 polynomial factors vanishes identically; hence Q_j=K_j>0 is constant in t (not assumed independent of j). Then X_j(t)Y_j(t)>0 for every real t, so X_j,Y_j are positive everywhere by continuity and their positive values at a lattice site.

In particular each interior row has even degree d_j>=2 and positive leading coefficient. A neighbor cannot have degree e>d_j: take e the maximum of the two neighboring row degrees. In that case X_jY_j has degree <=d_j-2+e<2e-2, whereas C_j²+E_j² has degree exactly 2e-2, its leading coefficient a sum of squares with at least one nonzero term. This contradicts Q_j constant. Applying this comparison at consecutive interior rows proves that they all have one common even degree d, 2<=d<=m-1. Discard fixed end rows so that every equation used has neighbors of degree d. Pass to a subsequence fixing d if necessary.

Let a_j>0 be the coefficient of t^d in P_j. Since the row is integer-valued on enough consecutive integers, d! a_j is a positive integer (its dth forward difference). Also d! a_j=Delta_i^(d-2) X_j up to shift, so d! a_j<=2^(d-2) 2n. Comparing coefficient t^(2d-2) in Q_j=K_j gives

    2(d-1) a_j (a_(j+1)+a_(j-1)-2a_j)
       = d[(a_(j+1)-a_j)^2+(a_(j-1)-a_j)^2].               (3.1)

Here the leading X coefficient is d(d-1)a_j, Y coefficient is the centered second difference of a, and the leading clips have coefficients -d(a_(j+1)-a_j) and d(a_(j-1)-a_j). Thus (3.1) is exact even when some of these coefficients are zero.

## 4. Positive recurrence rigidity on a polynomially long interval

We prove a standalone arithmetic lemma: fix d>=2, let positive a_j with d!a_j integer and <=C n^C satisfy (3.1) throughout the interior of an interval of H>=n^tau consecutive indices for fixed tau>0. Then a_j is constant on a central fixed-fraction interval for all sufficiently large n.

Set k=d/[2(d-1)]>1/2. Define p_j=a_(j+1)/a_j-1 and q_j=1-a_(j-1)/a_j. Equation (3.1) becomes

    p_j-q_j=k(p_j²+q_j²),   q_(j+1)=p_j/(1+p_j).          (4.1)

Consider a positive increment t=p_j>0 with at least two subsequent equations available. Since q=q_(j+1)>0 and the maximum of s-k s² is 1/(4k), the next equation implies q+kq²<=1/(4k), hence q<=(sqrt(2)-1)/(2k). This is strictly less than 1/(2k+1), because 2k>1 and 2k/(2k+1)>1/2>sqrt(2)-1. It follows that t<1/(2k).

Put F_t(s)=s-q-k(s²+q²), q=t/(1+t). Directly,

    F_t(t)=t²[(1+t)-k((1+t)²+1)]/(1+t)²
           <= -(2k-1)t²/(1+t) < 0.

The inequality uses (1+t)²+1>=2(1+t). The polynomial F_t increases up to s=1/(2k), so each of its roots is >t. Its derivative on [t,infinity) is <=1. Therefore any possible next increment satisfies

    p_(j+1) >= t+c_d t²,   c_d=(2k-1)/(1+1/(2k))>0.       (4.2)

For successive positive increments with another equation available, 0<p_j<1/(2k) and 1/p_j-1/p_(j+1)>=c_d/(1+c_d/(2k))>0. Telescoping until the last interior indices gives p_j<=C_d/H whenever there are at least a fixed fraction of H rows ahead. If p_j<0, reverse the row sequence, which preserves (3.1); the reversed increment -p_j/(1+p_j)>0 and the same bound applies if there are enough rows behind. Thus throughout a fixed central fraction, |p_j|<=C_d/H.

For small increments the next equation has only the near-zero branch compatible with this bound:

    p_(j+1)=f(p_j),
    f(t) = [1-sqrt(1-4k(q+kq²))]/(2k),   q=t/(1+t).

The other root tends to 1/k and is excluded. The real analytic map f near zero satisfies f(t)=t+O(t²). Define analytic functions F_0(t)=1 and

    F_(l+1)(t)=(1+t) F_l(f(t))-F_l(t).

For each fixed l, F_l(t)=O(t^l): by induction the order-l Taylor term cancels, since f(t)=t+O(t²), and multiplication by (1+t) preserves the leading term. Exact induction using a_(j+1)=a_j(1+p_j) now gives

    Delta_j^l a_j = a_j F_l(p_j)

whenever the l successive shifts stay in the central interval. Consequently

    |Delta_j^l (d! a_j)| <= C_(l,d) n^C H^(-l).

Choose fixed l>C/tau+1. The left side is integer and eventually <1, so it vanishes throughout a slightly smaller central interval. By Newton interpolation a_j there equals a polynomial a(j) of degree <=l-1. Identity (3.1) for this polynomial holds on a number of j tending to infinity, and hence identically. If a has degree s>=1, compare the top degree 2s-2 terms: after cancellation of the square of its nonzero leading coefficient and a factor 2, the identity requires

    (d-1)s(s-1)=d s².

But d s²-(d-1)s(s-1)=s(d+s-1)>0. This contradiction proves the lemma. The argument uses real analyticity only near zero of the explicitly given scalar function, not an unproved regularity estimate for a discrete PDE.

## 5. Recover every other coefficient by a triangular induction

On the central interval just obtained, write P_j(t)=sum_(u=0)^d a_(u,j)t^u with a_(d,j)=a constant >0. We show by descending induction that coefficients a_(u,j) are polynomials in j of bounded degrees, except possibly u=0 in the special case d=2. At each step restrict the central interval by one end row at each side; only d steps are needed.

Suppose this is proved for all indices u>v. Compare the coefficient of t^(d+v-2) in Q_j=K_j, provided d+v-2>0. In 2X_jY_j, the term from the leading X coefficient is

    2d(d-1)a (a_(v,j+1)+a_(v,j-1)-2a_(v,j)).

All other terms are known polynomials in j. Indeed Y_j has degree <=d-1 because a_d is constant, and any term with an X coefficient of degree less than d-2 must pair with a Y coefficient of degree >v. The X degree in that pairing is at least v-1, so its coefficient depends only on row coefficients of degree >=v+1 (the centered second difference lowers degree by at least two). Also C_j,E_j have degree <=d-2 because a_d is constant. In their squares every term contributing degree d+v-2 uses two clip coefficients each of degree >=v, hence each depends only on row coefficients of degree >=v+1 at adjacent rows (a first difference lowers degree by at least one). Thus the equation solves for the centered second difference of a_(v,j) as a polynomial in j of bounded degree with a nonzero constant coefficient 2d(d-1)a. Any polynomial admits a polynomial discrete second antiderivative (use binomial polynomials or cancel leading monomials). The homogeneous equation has affine solutions on consecutive indices, so a_(v,j) is polynomial in j, with a bound on degree depending only on the already fixed d and previous degrees.

If d=2, apply just v=1: a_1 is affine in j, X_j is constant in t, C_j,E_j are constant in t, and Y_j is constant in t since both a_2 and the centered second difference of a_1 have zero centered second difference contribution to the positive powers of t. Thus each tile in any such row has the same shape quadruple, contradicting pairwise noncongruence. No assertion about a_0(j) is needed here.

If d>=4, then d+v-2>0 for every v>=0, so the entire height agrees with one bivariate polynomial P(i,j) of bounded total degree on a rectangle whose both index dimensions tend polynomially to infinity. Choose a fixed but sufficiently large interior square. The A53 product area gate forces Q(P) to be identically constant positive (the square has more lattice positions in each direction than the degree of the product). Degrees <=3 and odd degrees are excluded by A53, degrees >=6 by A44 all-degree poles. The remaining quartic is excluded by the A91 anisotropy-independent quartic gate: on the inner rectangle X and Y are within fixed factors of x0 and y0, Y>=4X and |J|<=X for J=-(C+E)/2. A91 §6 proves a fixed sufficiently large square of such spans cannot have quartic height. All those gates use weak stencil inequalities, not positivity of every facet (A18 weak projection §5).

This contradiction completes the extreme regime (1.1). Combined with §1, it excludes every polynomial-sized weak full-grid square in arbitrary partitions, with no restriction on aspect ratio.

## 6. Unrestricted two-thirds exponent

A18 local charts §§1–3 applies to every tiling. The total acute-corner budget is C_ac<=n^(1+o(1))/sqrt(r). All bad tiles (touching exceptional interior junctions or the parent boundary or having an acute corner) and their dual degree sum are O(C_ac+1). The equilateral dual-surface argument gives

    #{tiles within graph distance L of bad}
        <= C(C_ac+1)(L+1)^2.

Every tile at graph distance >10M from bad has an injective integer convex full-neighbor reciprocal square chart of half-width M. This follows by the commuting primitive normal steps and the subgradient injectivity proof of that paper; no compatibility or stress assumption on the full map is required.

Suppose r>=n^(2/3+epsilon) along an unbounded sequence. Fix zeta in (0,min(3epsilon/8,1/100)) and set

    W=floor(r^(3/4) n^(-1/2-zeta)).

By the assumed lower bound and global capacity r<=n^(1+o(1)), this grows polynomially and W<=n^(1/4). The number of vertices within 200W of bad is at most n^(-2zeta+o(1)) r=o(r). Pick any other tile. Its chart contains a polynomial-sized square, impossible by §§1–5. This proves (T). Unlike the six-sevenths proof, no small-span shape count at an extreme threshold and no thick-buffer selection are needed; the chart itself is impossible.

## 7. Verification status and next gate

[HorizontalRows18.lean](../sims/HorizontalRows18.lean) checks nine scalar statements under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, including the leading coefficient cancellation, convexity, the impossible nonconstant polynomial coefficient, the exact negative ratio numerator, the deep-chart radius gate, and the cutoff/error exponents. All reports have standard axioms only. This is scalar support, not a formalization of the elliptic bootstrap, recurrence analyticity, polynomial interpolation or geometry. Those are proved in prose above, conditional on the stated predecessor results.

For r near or below n^(2/3), the acute/exceptional budget may be comparable to r, so local full-neighbor charts need not have polynomial width. The unrestricted Q10.2 remains unresolved; the new bound rules out the entire higher-count regime, even arbitrary T-junctions and unbalanced vertices. No original verified-solution count changes. Independent nonauthor review and external novelty assessment are requested.
