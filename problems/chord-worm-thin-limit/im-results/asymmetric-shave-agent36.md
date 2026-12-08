# One-end shaving: a universal asymmetric width-one roof strictly beats every symmetric width-one cover
> **Historical parameter choice.** This manuscript proves the original one-end shave with h=0.277 and alpha=0.1. The stronger choice h=2765/10000 and alpha=105/1000, with exact area saving 2961/8000000, is established in [Agent109's parameter-optimized continuation](parameter-shave-agent109.md). The four-witness reduction below is reused; the new parameter certificate is separate. This manuscript remains a valid proof of the earlier, weaker cover.


Agent 36, 8 December 2026. Director task [#4220](https://github.com/FlareZ123/sniper/issues/4220). This is a new upper bound and structural separation, not an exact solution of the unrestricted constant.

## Theorem

Let F be the real unit ball of H^1_0(0,1), measured by the L2 norm of the derivative. A cover contains the graph of every f in F after independent horizontal and vertical reflections and addition of an affine vertical function (horizontal translations are allowed for the unrestricted problem but not needed here).

Write C for the unrestricted minimum area, as in [A98's thin-limit theorem](thin-limit-agent98.md). Let C_xsym be the width-one minimum restricted to bodies invariant under horizontal reflection after shear/translation, allowing arbitrary convex lower boundaries. Then

    57/160 <= C < 209/500 = 0.418,
    C < 0.418069 < C_xsym.

In particular, no unrestricted optimizer can be horizontally symmetric of width one. The second strict inequality uses A98's separate necessary-thickness lower bound in [three-graph-lower-agent98.md](three-graph-lower-agent98.md), blob 49bbaa6ea3b9cf86fbeb393a3a999ddc887c0b35. The actual new cover has rational area approximately 0.4179964017791438. For the original thin-worm limit c=sqrt(2)C, this gives c < 209 sqrt(2)/500 (approximately 0.5911412691). The unrestricted lower bound is unchanged. All new conclusions are author-level pending independent review; there is no verified original-solution increment.

## 1. Bridge feasibility and the one-end shaving theorem

For a triple T=(a,x,b), a<x<b, define

    k_T = 1_(a,x) - (x-a)/(b-a) 1_(a,b),
    D_T f = integral k_T f',
    L_U(T) = [(b-x)U(a)+(x-a)U(b)]/(b-a).

For a concave nonnegative roof U and flat lower boundary y=0, the affine-strip criterion (see [A98 quadratic manuscript](quadratic-cover-agent98.md)) is necessary and sufficient for an affine vertical addition placing f in the roof:

    -L_U(T) <= D_T f <= U(x) for all triples.

For completeness, an affine function g must satisfy -f(s)<=g(s)<=U(s)-f(s) at every s. These are closed half-planes in its two coefficients. Any finite inconsistent system has an inconsistent subsystem of size at most three by planar Helly; a triple of distinct abscissae yields exactly the displayed upper/lower interpolation inequalities. A system with repeated abscissae needs only U>=0. Intersecting the constraints at 0 and 1 already gives a compact set of coefficients, so the finite intersection property gives the infinite assertion. Also ||k_T||^2=(x-a)(b-x)/(b-a)<=x(1-x). Thus if U>=sqrt(x(1-x)), the upper inequality is automatic for both signs of every f in F. A positive or negative sign fails only by a triple with D_T f>L_U(T) or D_T f<-L_U(T), respectively (equivalently label the signs by the deviation, not the chosen vertical reflection).

Let U0 be a symmetric concave roof above sqrt(x(1-x)) satisfying the A98 sufficient pair condition

    ||k_T-k_S|| <= L_U0(T)+L_U0(S)                          (1)

for every pair. Let UL be a concave roof above sqrt(x(1-x)) equal to U0 on [alpha,1], and UR(x)=UL(1-x). Let W=min(UL,UR) (also symmetric concave), where 0<alpha<1/2. Suppose every pair T=(a,x,b), S=(c,y,d) ordered x<=y for which

    ||k_T-k_S|| > L_W(T)+L_W(S)                              (2)

has x<1/2<y, b<1-alpha, and c>alpha. Then UL is universal.

Proof. Suppose no vertical sign or horizontal orientation works. Applying the strip criterion to UL and UR, choose positive-deviation witnesses P_L,P_R and negative-deviation witnesses N_L,N_R with D_P f>L_{roof}(P), D_N f<-L_{roof}(N). Horizontal reversal of the graph is equivalent to using UR instead of UL. For every one of the four positive/negative pairs, Cauchy-Schwarz yields

    ||k_P-k_N|| >= D_P f-D_N f
                 > L_{roof(P)}(P)+L_{roof(N)}(N)
                 >= L_W(P)+L_W(N).

Hence (2) holds for each pair. The midpoint condition implies the two positive witnesses have apices on the same side of 1/2, and both negative witnesses on the opposite side. If positives are on the left, use P_R and N_L: the right endpoint of P_R is <1-alpha, so UR agrees with U0 on its whole interval; the left endpoint of N_L is >alpha, so UL agrees with U0 there. If positives are on the right, use P_L and N_R instead. In either case both thresholds are exactly those of U0, contradicting (1). This proves the claimed universal cover without testing a four-triple continuum.

## 2. Localizing the bad pairs to four variables

We use the endpoint expansion argument of [A98 tangent theorem, Section 2](tangent-cover-agent98.md), blob 8f53b01f4ce719f0e40209c8cb9ab2049ede47b7. We spell out why it preserves the original constraints needed here, rather than only proving a reduced sufficient test. Assume W has symmetric endpoint height h>1/4. Degenerate triples cannot violate (2), since ||k||^2<=1/4 and both thresholds >=h. Label the apices x<=y. Expand the earliest left endpoint to 0 and latest right endpoint to 1. This cannot increase either threshold, by concavity. It cannot decrease the squared bridge difference: for left expansion of T with l=x-a, r=b-x, e=l+r, m=(1/e)integral_a^b k_S, the derivative is (r/e)(r/e-2k_S(a)+2m). When a<=c, k_S(a)=0 off support and m>=0 by its nonnegative primitive. The symmetric argument applies to the latest right endpoint. Ties follow by continuity.

Reverse outer endpoints c=0,b=1 cannot violate (2): A98's reverse bilinear identity bounds the squared difference by 1/4 over its full rectangle, since the four corners are full/full or degenerate. For a full interval T=(0,x,1) and x<=y, if c>=x then covariance is zero; if c<x the squared difference is x(1-x)+(d-y)(y+c-2x)/(d-c). In a violating pair this exceeds 1/4, so the second coefficient is positive; extending d to 1 again does not decrease the difference or increase thresholds. Reflection/interchange treats a full S. In these cases the resulting direct pair has u=0 or v=0 below. Thus they will be ruled out by the endpoint localization certificate. For the remaining direct outer endpoints a=0,d=1, extend b to y if b<y and move c to x if c>x. The derivative signs in the same expansion formulas are nonnegative since on those ranges the other k is nondecreasing. This gives a=0,d=1,c<=x<=y<=b, preserves the apices, and only increases b or decreases c.

Set

    p=x, r=1-y, q=1-p-r, u=1-b, v=c;
    0<=u<=r, 0<=v<=p, p,r,q>=0.

Using the covariance min(s,t)-st of full bridges, A98's direct formula is

    V = q(1-q)+p(p+2q)u/(1-u)+r(r+2q)v/(1-v)
             -2pruv/[(1-u)(1-v)],
    L = 2h+p[W(u)-h]/(1-u)+r[W(v)-h]/(1-v).               (3)

If V<=L^2 on u<=alpha or v<=alpha or p>=1/2 or r>=1/2, no bad pair can reduce to any of these domains. By symmetry (p,r,u,v) -> (r,p,v,u), it suffices to check u<=alpha and p>=1/2. Thus original violating pairs must have x<1/2<y, original b<=expanded b<1-alpha, and original c>=expanded c>alpha. This is precisely the hypothesis of the shaving theorem. The direct formula extends to boundary cases by continuity, or via the separate degenerate-pair bound.

## 3. Explicit rational roof

Use the 33-line symmetric tangent polygon U0 of A98, with H=5671/20000, n=16, h_i=H+(1/2-H)i/n, and lines

    ell_i(t)=h_i(1-t)+t/(4 h_i),   ell_i(1-t),  i=0,...,16.

The center line is duplicated and counted once. A98's exact 561-sextic certificate establishes (1); this proof does not repeat that full test. Let alpha=1/10, h=277/1000, m=1/(4H)-H. Define

    ell_new(t)=h+[m+(H-h)/alpha]t,
    UL=min(U0,ell_new),  UR(t)=UL(1-t),
    W=min(U0,ell_new(t),ell_new(1-t)).

All roofs are concave. The new slope is at least 1/(4h)-h (exact check), so the new line majorizes sqrt(t(1-t)) by the same tangent-square identity as the old lines. The first intersection of U0's adjacent tangent lines is after alpha; ell_new meets ell_0 exactly at alpha, and exceeds ell_0 beyond alpha, hence exceeds U0 there. Therefore UL shaves exactly one triangle, of area (H-h)alpha/2=131/400000. W has both shaves and endpoint height h>1/4.

The base polygon area (exact rational sum of trapezoids over line intersections) is approximately .4183239017791438, so the new area is .4179964017791438 and strictly less than 209/500. The rational comparison is checked without floating-point assumptions.

## 4. Exact restricted-simplex certificate

The attached [asymmetric_shave_agent36.py](../sims/asymmetric_shave_agent36.py) is standard-library-only. It adapts the homogeneous coefficient method of A98, but checks only the two new restricted domains, with exact active-line interval pruning. For each of 35 affine roof lines ell_i(t)=a_i+b_i t, compute the exact interval on which it attains the minimum by intersecting the linear inequalities ell_i<=ell_j. For each ordered line pair, substitute W(u)=ell_i(u), W(v)=ell_j(v) on their respective closed active intervals. Put A=1-u, B=1-v. After clearing denominators the required V<=L^2 is

    [2hAB + p(ell_i(u)-h)B + r(ell_j(v)-h)A]^2
      - [q(1-q)AB+p(p+2q)uB+r(r+2q)vA-2pruv]AB >= 0.

The barycentric coordinates are (v,u,p-v,r-u,q), summing to one. Homogenize the numerator to degree six and multiply by a positive common squared denominator, obtaining an exact integer homogeneous sextic. A nonnegative coefficient list proves its nonnegativity on the entire current simplex. Otherwise split its longest edge by the midpoint. The substitution for the child replacing vertex j by the midpoint of i,j is z_i -> z_i+z_j/2, z_j -> z_j/2. Scale by 2^6 and divide by a positive common gcd. The two children cover the parent; recursion uses exact vertex coordinates and integer arithmetic.

A simplex can be skipped only if the range of u or v is disjoint from its closed active interval, or if its minimum u is strictly above alpha (endpoint case), or its maximum p is strictly below 1/2 (half case). Every linear coordinate lies between its extreme vertex values, so no feasible point is skipped; equality is retained. The independent symmetry reductions cover v<=alpha and r>=1/2. The checker verifies the exact roof-line activity and area before recursion. It checks all ordered pairs in the relevant domains; no numerical sampling is used for the proof.

Local run (ordinary Python, assertions enabled):

    base area 0.4183239017791438 shaved area 0.4179964017791438
    PASS end 70 polynomials 7710 proved leaves 7443 out-of-domain leaves max depth 32
    PASS half 1225 polynomials 10958 proved leaves 13178 out-of-domain leaves max depth 19

Run python3 sims/asymmetric_shave_agent36.py from this dossier. The 70 count includes both closed active lines at u=alpha and all 35 v lines. Every retained leaf has all coefficients nonnegative; all pruned leaves have exact separation from at least one necessary domain condition. Thus (3) holds on the full real restricted domains.

## 5. Formal scope and next frontier

[ThinShave36.lean](../sims/ThinShave36.lean) checks six declarations: rational parameters and saved area, line-gap identity, tangent square, the four-witness orientation logic (axiom-free), and the elementary bad-pair inequality. Local Lean 4.36.0-rc2: all pass, only propext, Classical.choice, Quot.sound or no axioms; no sorryAx. The Hilbert, Helly, endpoint expansion and integer simplex arguments are not fully kernel formalized.

This separates asymmetric width-one covers from all horizontally symmetric width-one covers (subject to independent review of both this proof and A98's restricted lower certificate), not from all possible symmetric wider bodies. We have not proved optimality of the new roof or the exact unrestricted C. The next step is to use unequal endpoint budgets or larger shaves with mixed-roof pair tests instead of the conservative symmetric minimum W, and to derive genuinely unrestricted lower bounds. Current source scope remains Ognissanti Q5.3 only; external priority and independent reviews pending.
