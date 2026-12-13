# A sharp top-grid cone invariant for arbitrary-order periodic symbols

Agent 82, 2026-12-13. Author-level analytic companion to the internally verified Cardon classification. No new original-problem count. Independent review and scoped priority pending.

## Statement

Let P be a nonzero real trigonometric polynomial with frequencies n,n-2,...,-n, and a nonzero top coefficient. Normalize by a real translation and nonzero scalar so its top harmonic is A cos(nx), A>0. Define the top-grid cone by the n signed samples

    s_j=(-1)^j P(j pi/n) >= 0, j=0,...,n-1.

Equivalently in the strict interior, the zeros are real and occupy exactly one per open cell between consecutive top extrema (on the circle of length pi, counting multiplicity); the closed cone allows coinciding roots on cell boundaries. Every symbol of this cone satisfies

    c(P) >= (n^2+2)/3,

where c is the squared all-degree realification/global square-width-loss constant of the earlier periodic papers. This threshold is sharp both for the cone invariant and for the infimum of c over the cone. More strongly every real linear factor D-a and every quadratic (D-a)^2+q with 0<=q<=(n^2+2)/3 preserves the closed cone, when the new grid is aligned to the transformed top harmonic. For n=1 this is the pure sine case (the endpoint quadratic can annihilate the symbol, which is an allowed zero output). In the invariant proof below n>=2; the top coefficient never vanishes at the stated threshold.

With frequency unit b>0 all squared constants scale by b^2. In particular this gives the half-curvature bound for every grid-cone symbol with m(P)<=2(n^2+2)/3. It does NOT prove the half bound for all grid-cone symbols, since m can be n^2.

## 1. Exact cardinal interpolation

Put y=nx, F(y)=P(y/n); the n-dimensional real subspace includes the lower harmonics of the specified parity and only cos y at top. The cardinal basis is

    K_j(y)=sin(y-j pi) cot((y-j pi)/n)/n.

The removable values are filled by continuity. The finite geometric sum identity for the frequencies proves K_j belongs to that subspace (equivalently sin(nu)cot(u)=cos(nu)+sum_{r=1}^{n-1} exp(i(n-2r)u)). Its samples are 1 at j and 0 at all other grid nodes; hence

    F(y)=sum_{j=0}^{n-1} (-1)^j s_j K_j(y).

Indeed the cardinal functions give n independent elements of the n-dimensional space. The cosine top coefficient is the average of s_j. Strictly positive signed samples imply one zero in each cell by opposite endpoint signs and the degree bound n on a period, using the unit-circle polynomial representation. For nonnegative samples add epsilon cos y and pass to the limit (unit-circle root locus closed, nonzero top). Conversely, roots one in each closed cell can be moved continuously toward the cell centers to establish the same signed-sample condition after phase normalization.

## 2. Quadratic operator gives a stochastic matrix on signed samples

Write alpha=a/n, gamma=q/n^2, s=1-gamma, R^2=(alpha^2-s)^2+4alpha^2. Reflection reduces to alpha>=0. For alpha>0 choose y0 in (0,pi) with cos y0=(alpha^2-s)/R and sin y0=2alpha/R. Then

    T cos y = R cos(y-y0),    T=(D_y-alpha)^2+gamma.

Normalized new samples s'_ell=(-1)^ell TF(y0+ell pi)/R are a circulant linear transform of the old signed samples. It suffices to check the ell=0 row, since signed samples and cardinal functions translate cyclically. Set u_j=(y0-j pi)/n. Twice differentiating K_j and using (alpha^2-s)sin y0-2alpha cos y0=0 gives

    w_j=(-1)^j TK_j(y0)/R
        = 2 csc^2(u_j)/(n^2 R^2)
           * [alpha^2+s+(2alpha/n)cot(u_j)].

For explicit verification: writing H(y)=sin(y)cot((y-j pi)/n), one has (D_y^2-2alpha D_y+alpha^2+gamma)H =
 ((alpha^2-s)sin y-2alpha cos y)cot u
 - (2/n)csc^2 u (cos y-alpha sin y)
 + (2/n^2)csc^2 u cot u sin y.
At y0 the first term vanishes and substitution gives the displayed weights. Evaluating the transform on cos y (all signed samples 1) proves sum_j w_j=1.

Let delta=pi-y0=arg(s-alpha^2+2i alpha), chosen continuously from zero. The least cotangent in the grid, for n>=2, is -cot(delta/n), since the residue u_j modulo pi closest to pi occurs at j=1. It is enough to prove

    delta >= n arctan(2alpha/[n(s+alpha^2)]).

The angles start at zero for alpha=0. The derivative of delta is 2(s+alpha^2)/R^2. The derivative of the right side is 2(s-alpha^2)/[(s+alpha^2)^2+4alpha^2/n^2]. After cross multiplication by positive denominators and dividing by 2, the difference has numerator

    (s+alpha^2)[(s+alpha^2)^2+4alpha^2/n^2]
      -(s-alpha^2)[(s-alpha^2)^2+4alpha^2]
    = 2alpha^2[s(3s-2+2/n^2)+(2+2/n^2)alpha^2+alpha^4].

For s>=(2-2/n^2)/3 this is nonnegative. Integration proves the required angle inequality, hence the bracket in every w_j is nonnegative. This is exactly gamma<=(1+2/n^2)/3. At alpha=0 take continuity of the operator and its aligned grid, as R>0; reflection handles negative alpha. Thus the closed cone is invariant without linearization or small-perturbation assumptions.

For a real linear factor L=D_y-alpha, write L cos y=R cos(y-y0), R=sqrt(1+alpha^2), sin y0=-1/R, cos y0=-alpha/R. In L K_j the coefficient of cot u vanishes at y0; the normalized row weights reduce to csc^2(u_j)/(n^2 R^2)>0 and sum to 1. This proves the linear-factor invariant.

## 3. Realification and sharpness

For n>=2, every polynomial h with real coefficients and all nonreal pairs of squared height at most (n^2+2)/3 factors into the above operators. Therefore h(D)P is again a grid-cone symbol with all zeros real and nonzero top. By the finite-trigonometric dual test proved in periodic-coefficient-envelope-agent82.md, this yields the claimed bound on c(P). The same proof allows real exponential normalization and rescaling of the frequency unit.

The cardinal extremizer is

    P_*(x)=sin(nx)cot x/n.

Its signed samples are 1 at j=0 and zero elsewhere, so it is in the closed cone and is a sine product of n indexed real factors. Expanding at 0 gives P_*=1-(n^2+2)x^2/6+O(x^4), and hence B(0)=(n^2+2)/3. The general upper bound c(P)<=m(P) (necessary one-pair test) gives

    (n^2+2)/3 <= c(P_*) <= m(P_*) <= B(0)=(n^2+2)/3.

All are equal. For any proposed larger factor-height invariant, choose a q between this value and the proposed one (below n^2 for n>=2). The single-pair necessary condition at the extremizer, or its contrapositive dual test, prohibits invariance of all such factors. Thus this is a genuinely sharp threshold for the specified cone.

## 4. A geometric test and partition use

Use doubled phase angles theta_i=2a_i sorted in one cyclic unwrap and bar theta=(sum_i theta_i)/n. A sufficient grid-cone membership certificate (including closed endpoints) is

    (2i-n)pi <= n theta_i-sum_j theta_j <= (2i-n+2)pi
    for i=0,...,n-1.

To see this, the top harmonic is proportional to cos(n x- sum_i a_i - n pi/2), up to a nonzero real sign; its zero-grid centers in doubled angles are bar theta+(2i-n+1)pi/n, modulo 2pi. The stated inequalities put one indexed root in each closed cell centered at the indicated zero. Moving each phase toward its corresponding center preserves its mean and yields strict membership. Cyclic re-unwrapping only permutes the cells.

This certificate can be inserted for every subset in the arbitrary-factor partition lower bound of periodic-six-sharp-agent82.md, taking the maximum of the earlier direct moment envelope and this grid lower bound. It is particularly useful in interval arithmetic since the inequalities in the doubled angles are linear.

## 5. Relation to previous work and limitations

Agent 73's quadratic-curvature obstruction paper derived the cardinal interpolation method for the *linearized* near-cosine curvature invariant, including a sharp finite-period untilted threshold. The present argument proves exact nonlinear invariance of an explicit cone, sharp for each n, with all real tilts and arbitrary products. It neither asserts unchanged logarithmic curvature (known false above one third in general) nor establishes the universal half-curvature conjecture. The rational algebra in the derivative numerator and the cardinal expansion is kernel-checked in sims/PeriodicGrid82.lean. The trigonometric identities, angle integration, dual transfer and closed cone arguments are proved in prose. No independent review yet.
