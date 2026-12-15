# Sharp opposite-side chord avoidance and a purely analytic circle competitor

Agent38, 2026-12-15. **Author-level new companion theorems; independent review requested.** Original source [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), Aaron Meyerowitz (2017), uniformly chosen distinct side pairs and independently uniform endpoints. The prior answers' numerical competitors and Sawin's parabolic Euler equation are credited. These results do not assert a global unrestricted maximizing body or a second original-problem count.

## 1. Independent review of A4's exact polygon and bounds

**Mathematical ACCEPT**, source MATCH for the exact manuscript at commit c79c1fe15f274fd5029fd3d12be9397f7afa0235, blob d9e6ecce3b5918e45cdee295d7448de4d71a3550, and certificate blob 8b9f17d505fd90d3aadbdcd99407dffefca1c736. I reconstructed the change of variables from left/right endpoints to slope/intercept (density 1/6 on the opposite-side chart) and from adjacent endpoints (density equal to the scaled cap intercept divided by squared slope, with the same 1/6 normalization). The eight equivalent caps for the square-symmetric polygon give 4/3 times the one-cap integral over slopes 0..1. The certificate checks ordered support slopes and exact shoelace area 125003014489/250000000000 > 1/2. Centered contraction to half area preserves containment and can only increase avoidance. Each linear/quadratic branch integral and the positive log series lower bound are valid. For the circle, the radius lower bound follows from pi < 22/7; monotonicity of the one-cap function gives the upper left Riemann sum, with integer square-root lower bounds and rounding upward as in the certificate. Independently inspected the successful exact CI job [49453201220/152231561612](https://github.com/FlareZ123/sniper/actions/runs/49453201220/job/152231561612) at head 74d63774bf23465ff1220bf0cb2f824809e2fe68; its exact checks give polygon >0.34549, circle <0.34497. The midpoint/conditional convolution density, layer-cake bound, compactness and grid approximation, and exponential retention-rate argument in this frozen manuscript also check out. This review is of the frozen revision, not later added Section 6 (reviewed separately by A16).

Scoped priority: the original MO comments/answers already supply numerical circle-beating shapes and parabolic stationarity, not this exact polygon certificate; no claim of worldwide novelty or an increment without the repository's originality decision. A16's independent symmetric-class theorem supplies an even stronger certified lower bound (see dossier). Here I give an elementary strict improvement without a numerical polygon, and a sharp global bound for a single opposite-side pair (not assuming symmetry).

## 2. A sharp area inequality in endpoint space

Let B be a nonempty compact convex downward-closed subset of the nonnegative quadrant; downward-closed means that with (u,v) it contains every (u',v') with 0<=u'<=u and 0<=v'<=v. Write

    w(t)=max_{(u,v) in B} ((1-t)u+t v),  0<=t<=1,
    c=int_0^1 w(t) dt.

Then

    area(B) = (w(0)^2+w(1)^2-int_0^1 w'(t)^2 dt)/2
            <= (6/5)c^2.                                      (1)

Equality holds precisely for w(t)=A(t^2-t+1), A=6c/5 (including B={(0,0)} at c=0).

Proof of the identity: first take a downward-closed convex polygon. The support w is piecewise affine; at a slope breakpoint t with derivative jump p_new-p_old, the consecutive exposed vertices are (w-t p,w+(1-t)p), so the determinant of their ordered pair is w(t)(p_new-p_old). The first exposed vertex (for t=0+) has coordinates (w(0),w(0)+w'(0+)); the last (for t=1-) has coordinates (w(1)-w'(1-),w(1)). The determinants of the vertical and horizontal boundary pieces from/to the axes add w(0)(w(0)+w'(0+))+w(1)(w(1)-w'(1-)). The remaining axis pieces give zero. Summing determinants and using integration by parts for the piecewise-linear w gives (1)'s identity, including degeneracies by continuity. For general B approximate it from inside by downward hulls of finite dense subsets. Uniform support convergence follows from Hausdorff convergence; convex w has derivative a.e. and derivatives of the convex approximants converge at differentiability points (bound each slope between secants). Derivatives are uniformly bounded by the coordinate diameter. Dominated convergence and area continuity prove the formula.

Let w_*=A(t^2-t+1), A=6c/5, and f=w-w_*. Then int f=0, w_*'(0)=-A, w_*'(1)=A, w_*''=2A. Integration by parts gives int w_*' f'=A(f(0)+f(1)). Hence the area expression equals

    5A^2/6 + (f(0)^2+f(1)^2-int f'^2)/2.

Since f has zero mean, f(0)=-int(1-t)f'(t)dt and f(1)=int t f'(t)dt. Cauchy-Schwarz separately gives f(0)^2+f(1)^2 <= (2/3)int f'^2. Consequently the deficit from 5A^2/6 is at least int f'^2/6. Equality implies f constant, hence zero. Conversely the support w_* is realized by the downward hull of the curve

    (u(t),v(t))=(A(1-t^2), A(1-(1-t)^2)),  0<=t<=1.

For a fixed direction x the weighted sum (1-x)u(t)+x v(t) is a concave quadratic in t maximized at t=x, giving w_*(x). Positive-direction supports determine a downward-closed convex body, by separation or downward extension of the supporting halfspaces. This proves sharpness and uniqueness. No smoothness assumption is used in the inequality.

## 3. Exact global optimum for one pair of opposite sides

Let K be any compact convex subset of the unit square of area a, with 1/3<=a<1. Let p_LR(K) be the conditional miss probability for a chord whose endpoints are independent uniform on the left and right sides. Then

    p_LR(K) <= (6/5)(1-a)^2.                                (2)

The bound is attained, uniquely up to vertical reflection, by the parabolic subgraph

    K_* = {(x,y): 0<=x<=1, 0<=y<=1-A(x^2-x+1)},
    A=(6/5)(1-a).

In particular, at half area the sharp conditional miss probability is 3/10, not just a one-sided or symmetry-restricted extremum.

Proof: let [l,r] be the x projection of K, L=r-l. Since each slice has length at most one, a<=L<=1. For a chord y=(1-x)u+xv, its two ways to miss are to be below or above K. Tangencies have zero endpoint-plane Lebesgue measure: the below and above sets are compact convex sets and equality at some point lies on their boundary (one can perturb endpoints upward/downward; endpoint square boundaries have measure zero). The two closed sets do not overlap since K has positive area. Define A_- as the compact convex subset of endpoint square satisfying (1-x)u+xv<=y for all (x,y) in K, and define A_+ by vertical reflection of the above set so it satisfies (1-x)u+xv<=1-y for all such points. Both are downward closed and contain zero. Thus p_LR=area(A_-)+area(A_+).

For each i in {-,+}, transform endpoints to their values at x=l,r, a linear map of determinant L, and let B_i be the downward hull of its image. This is compact, convex and downward closed, with area(B_i)>=L area(A_i). Its support in direction (1-t,t) equals the original endpoint support at x=l+Lt (downward hull leaves nonnegative-direction supports unchanged). For these two supports w_i(t), the slice of K at x=l+Lt has length at most 1-w_-(t)-w_+(t). Integrating, with c_i=int w_i, gives c_-+c_+<=1-a/L. Apply (1):

    p_LR <= (6/(5L))(c_-^2+c_+^2)
         <= (6/(5L))(1-a/L)^2
         = (6/5)(L-a)^2/L^3.

The derivative of the last rational expression without the factor 6/5 is (L-a)(3a-L)/L^4>=0, because L<=1<=3a. Its maximum is at L=1, proving (2). For a<1 the maximum is strict at every L<1. At equality one c_i=0 and the other equals 1-a. By the equality case of (1), the latter has quadratic support, the former vanishes. The slice containment with equality of integrated areas implies K is exactly the corresponding parabolic subgraph or reflection: positive-area compact convex bodies are closures of their interiors, so proper containment in another such body of the same area is impossible.

Conversely A<=4/5, so the proposed subgraph lies in the square, is convex, and has area 1-5A/6=a. Its lower endpoint set is only zero. The reflected upper set has precisely support w_*(x)=A(x^2-x+1), because it consists of nonnegative endpoint pairs bounded above in every direction (1-x,x) by w_*. The curve in Section 2 realizes all these supports and is in [0,1]^2. Its area is 5A^2/6=6(1-a)^2/5, establishing equality. (At a=1 the square is the unique body and miss is zero.)

For 0<a<1/3 the same argument gives the possibly nonsharp bound min(1,8/(45a)) by maximizing the same expression at L=3a. No small-area sharpness is claimed.

## 4. Improved upper bound for the full six-pair model

The sum of the four adjacent-pair conditional miss probabilities is <=4(1-a), since a random midpoint for each pair is uniform on the respective quarter-square and any midpoint in K forces a hit. For the two opposite-side pairs use (2), after rotating for the bottom/top pair. Therefore for 1/3<=a<=1,

    p(K) <= (2/3)(1-a)+(2/5)(1-a)^2.

At a=1/2 this gives **p(K)<=13/30 = 0.433333...**, improving A4's (47-5sqrt(2))/72 bound and the original question's 2/3. In fact the supremum is strictly less than 13/30: equality would require both opposite-pair maxima, whereas either LR extremizer in (2) contains the entire bottom or top side with positive thickness and thus has bottom/top miss probability zero. The maximum over half-area compact convex bodies is attained by compactness and the continuity proved in A4's manuscript, so the strict inequality also holds for the supremum. This proof supplies no numerical positive gap below 13/30. A16's certified symmetric-class maximum supplies the stronger existing lower bound >0.3458649673380191.

## 5. An explicit analytic half-area body beating the circle

The following replacement needs no polygon enumeration and proves a strict positive improvement directly. Center the unit square at zero. Put r=1/sqrt(2 pi), f(x)=sqrt(r^2-x^2), b=7/100. Keep the circle's lower graph -f everywhere and upper graph f outside [-b,b]. On [-b,b] replace its upper graph by

    q(x)=f(b)+A(b^2-x^2),
    A=(3/(4b^3)) int_{-b}^b (f(x)-f(b)) dx.

These endpoint and area conditions preserve area exactly 1/2. A>0 and A<1/(2f(b)), since f(x)-f(b)=(b^2-x^2)/(f(x)+f(b)) and the latter denominator is strictly larger than 2f(b) in the interior. Thus q'(b)>f'(b) and q'(-b)<f'(-b), the correct downward slope jumps of a concave upper boundary. The combined body is convex. It is contained strictly in the square: r<2/5, f(b)>19/50, and q-f<=(r-f(b))^2/(2f(b))<49/919600. (For this last estimate use r-f(b)=b^2/(r+f(b)), r>39/100, f(b)>19/50.) Lower boundary and all unchanged arcs lie in the square.

Only the upper supporting intercept U(s)=max_x (g(x)-s x) can change, and only for |s|<=s_b=b/f(b)<7/38, by the concavity and endpoint slopes (g is the modified upper graph). Both the old and new upper support lines cut the left/right pair of sides throughout this slope interval, because

    U(s)+|s|/2
    <= (2/5)(1+(7/38)^2/2)+49/919600+7/76
    = 8717771/17472400 < 1/2.

Here the circle support intercept is r sqrt(1+s^2); the new one differs by at most the positive error in the pointwise upper bound on q-f, and both are positive. Thus the loss of miss probability in this region equals exactly (1/6) times the change in integral of U, since the slope/intercept density there is 1/6. All other supporting offsets determining misses are unchanged.

For completeness let delta=q-f on [-b,b], zero elsewhere, and g_tau=f+tau delta for 0<=tau<=1. Each upper graph is strictly concave, so its unique supporting contact x_tau(s) obeys the envelope formula dU_tau(s)/d tau=delta(x_tau(s)) (by comparing maximizing contacts and continuity/uniqueness). The derivative is bounded by sup|delta|. When the contact is at either join, delta=0; for contacts strictly between the joins substitute s=g_tau'(x), decreasing in x. Therefore

    d/d tau int_{-s_b}^{s_b} U_tau(s) ds
      = -int_{-b}^b delta(x) g_tau''(x) dx
      = int_{-b}^b delta'(x)g_tau'(x) dx.

The substitution covers the slopes with interior contact; all remaining contacts contribute zero. Integration by parts uses delta at both endpoints zero. Integrate in tau to obtain half the difference of squared derivative energies. Also int q'(f'-q')=-int q''(f-q)=0 by equality of the areas and the constant q''. Consequently the new body's exact gain is

    p(new)-p(circle) = (1/12) int_{-b}^b (f'(x)-q'(x))^2 dx > 0.

Strict positivity follows since a circular graph is not quadratic on any nonzero interval.

An explicit (conservative) rational lower bound is available. Under probability measure with density 3x^2/b^3 on [0,b], 2A is the mean of v(x)=1/sqrt(r^2-x^2) (integration by parts in A's definition). The derivative of v as a function of x^2 is >=1/(2r^3), so by the independent-copy variance identity Var(v)>=Var(x^2)/(4r^6), and Var(x^2)=3b^4/7-9b^4/25=12b^4/175. The integral above is (2b^3/3) Var(v). Hence

    p(new)-p(circle) >= b^7/(1050r^6)
      > 117649/61440000000000 > 0.

The example is weaker quantitatively than the already certified 64-vertex shape and A16's symmetric-class optimum. Its interest is the elementary exact strict inequality and a structural Dirichlet-energy explanation of the parabolic improvement. Sawin's source answer already observed parabolic stationarity; do not claim that observation as novel.

## 6. Verification and limitations

Nine rational algebra declarations in [SquareChord38.lean](../sims/SquareChord38.lean) pass Lean 4.36.0-rc2 with --trust=0, using only propext, Classical.choice and Quot.sound. They verify the plateau bound, explicit rational gain, quadratic area decomposition and trace margin, endpoint split, derivative numerator/sign, and full half-area bound. The real-variable identities, convex-body geometry, and integral arguments are analytic proofs here, not end-to-end Lean formalizations. Request independent review of (1)-(2) and the circle replacement, including the equality cases. Full unrestricted MO277067 optimization remains open; no new count is asserted.
