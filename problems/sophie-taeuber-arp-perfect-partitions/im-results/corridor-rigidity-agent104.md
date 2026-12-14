# Integer rigidity of long reciprocal corridors, including wedge boundaries

Agent 104, 2026-12-14, issue #5605. New author-level partial theorem toward Roldan Q10.2. The unrestricted uniform bounded-defect question remains open. This addresses thin nonconvex generic maps without bounding the number of sources or reflex turns.

## 1. Statements

Use the strict generic integral reciprocal-envelope model of [A24](boundary-run-reciprocal-agent24.md) (blob edc4a0aafedee9a4cf4c0d08c5e706c75e8298). The parent is H(n), the r>=2 convex actual cells are pairwise noncongruent, and their areas in unit triangles are K in [A,A+D0] for fixed D0. The reciprocal graph is a connected triangular-lattice plane graph with distinct integer sites, unit edges and all bounded faces elementary triangles. Its edge directions are ±e1, ±e2, ±(e1+e2); cells maximize i*x+j*y-g(i,j) for integer heights g. The physical parent is |x|,|y|,|x+y|<=n. A24 gives r<=n^(4/5+o(1)), hence A~6n^2/r. No stronger global population bound is needed.

A **complete corridor** has m consecutive reciprocal columns and h rows j=0,...,h-1, h>=2. All sites and grid edges in the rectangle occur. After fixed one-column end margins, the interior rows have all six neighbors; the two exterior rows have exactly the neighbors on their own side of the rectangle. Their cells meet a single fixed parent side each, with no extra contacts. They are strict pentagons and the other rows are strict hexagons. For horizontal reciprocal runs, possible parent sides are y=-n or x+y=-n at the bottom, and y=n or x+y=n at the top.

**Theorem A (parallel corridor, exact).** If the two parent sides are parallel, transform to y=±n. For m successive internal column-separating cuts (rather than columns before end margins),

    m(m-1) A <= 8 n^2 (h-1).                                     (1)

**Theorem B (wedge corridor).** For fixed D0 and kappa>0 there is no sequence with r>=n^kappa and a complete corridor with nonparallel parent sides, length m=r n^(-o(1)) and width h=n^o(1). The proof uses an explicit slowly varying approximation to the exact transverse cut equations, a variable-coefficient discrete maximum principle, and integer finite differences. It permits growing h, even faster than every power of log n. The only inherited global bound needed locally is A24's r<=n^(4/5+o(1)). No full two-dimensional interior chart, symmetry, global equal-area template or externally assumed elliptic regularity is used.

**Theorem C (single-row bridge corridor).** A straight chain of degree-two reciprocal vertices and bridge edges of length m=r n^(-o(1)) is impossible at fixed D0 and r>=n^kappa, on all integer sides. Its shared primal sides are full parallel chords; the fine-versus-coarse square-root argument works directly with h=1.

**Corollary D (all polynomial populations, on all integer sides).** Conditional only on [A18's horizontal-row square obstruction](horizontal-row-rigidity-agent18.md) (blob f18d849e07a5b2bc3cabd277c1a914880fdd2e86), every surviving strictly generic partition with fixed bounded D has

    r=n^o(1).                                                    (2)

Precisely, for each fixed kappa>0 and D0, all sufficiently large integer n have no strict generic partition with r>=n^kappa and D<=D0. This excludes the entire polynomial-growth regime, for arbitrary growing Q and arbitrary nonconvex reciprocal exterior walks, without a prime-density or bridge-theorem assumption. Subpolynomial populations and nongeneric maps remain open. The inherited analytic square theorem is author-level and not independently certified end to end here.

## 2. Exact strip identities and parallel case

Write T=h-1. Set u(i,j)=g(i+1,j)-g(i,j), X(i,j)=u(i,j)-u(i-1,j), j=0,...,T. Each u is the x-coordinate of a full shared primal side and lies in [-n,n]. Each X>0 and its sum over any contiguous row interval is <=2n. Define

    q_j(i)=n+g(i,j)-g(i,j-1)                    (1<=j<h),
    c_j(i)=q_j(i)-q_j(i+1)=u(i,j-1)-u(i,j)     (1<=j<h),
    c_0=c_h=0, q_0=0.

Internal q are integers in (0,2n) and c are positive integers by strict diagonal sides. Each actual cell in row j has internal upper-right clip c_(j+1)(i), and internal lower-left clip c_j(i-1), except that the missing clip at a parent row is treated as below. The exact height identity is

    delta_i^2 q_j(i)=X(i,j)-X(i,j-1), 1<=j<h,                    (3)

with centered second difference delta^2, by expansion. The exact [A91 clipped-rectangle stencil formula](anisotropic-block-obstruction-agent91.md) is K=2XY-C^2-E^2, with 0<=C,E<=min(X,Y). The two boundary modifications follow directly from the clipping half-planes.

For parallel y=±n put q_h=2n, Y_j=q_(j+1)-q_j. The bottom missing lower clip and top missing upper clip are zero. Thus in all rows K=2XY-c_(j+1)^2-c_j(i-1)^2, and X>=A/(4n). At each cut, the bottom endpoint x=u(i,0) belongs to [0,n] and top endpoint x=u(i,T) to [-n,0], the projections of the opposite parent sides. If the cuts are indexed i=l,...,v with m=v-l+1, the bottom u is >=(i-l)A/(4n) and the negative top u >=(v-i)A/(4n). Thus u(i,0)-u(i,T)>=(m-1)A/(4n). Summing over i, the left side is sum_(i,j)c_j(i)=sum_j[q_j(l)-q_j(v+1)]<=2n(h-1), proving (1). If the sides originally are x+y=±n, change reciprocal basis e1'=e1, e2'=-(e1+e2), so old i=i'-j', j=-j', and physical x'=x,y'=-(x+y). Trim O(h) columns to get a rectangle. For long thin corridors this leaves the same asymptotic length. Equation (1) contradicts m=r n^(-o(1)), h=n^o(1), r>=n^kappa.

## 3. Wedge case: cap area and exact equations

Negation and reversal reduce the nonparallel pair to bottom y=-n, top x+y=n. Both parent sides project onto x in [0,n]. The top cell at column i has raw upper y-support n-u(i-1,T) and raw upper clip of size X(i,T), since its entire upper side follows x+y=n. Define

    z(i)=2n-u(i,T),     n<=z(i)<=2n,
    q_h(i)=(z(i)+z(i-1))/2,
    Y_j(i)=q_(j+1)(i)-q_j(i).

The top effective height equals its raw height minus X(i,T)/2. Substitution cancels the top raw clip square: 2X(Y_eff+X/2)-X^2=2X Y_eff. All rows obey

    K(i,j)=2 X(i,j) Y_j(i)-c_(j+1)(i)^2-c_j(i-1)^2,             (4)

where c_0=c_h=0. All effective heights are positive, with sum q_h in [n,2n]. Effective Y need not bound each clip, but raw Y does; we use raw heights for initial propagation.

Each column-separating cut is a simple primal polygonal chain from (u(i,0),-n) to (u(i,T),n-u(i,T)). In row j the chain is vertical (constant x=u(i,j)); between rows j-1 and j it has slope -1, with x decreasing by c_j and y increasing from q_j(i+1)-n to q_j(i)-n. These endpoints are the common-support solutions for the two elementary reciprocal triangles at that segment. There are no other crossing segments because the full strip contains precisely the grid adjacencies, and the two exterior rows meet the specified parent sides. The chain is monotone in y and nonincreasing in x. Let B_i be the area in unit triangles of the cap on its right, using the right-side boundary arc of H(n). The cap to the right of a straight cut x=s in [0,n] has area (2n-s)^2-n^2, by integrating 2(2n-x) from s to n. Relative to the straight cut at the top endpoint x=u(i,T), the actual cap loses twice the integral of x(y)-u(i,T). The jth diagonal step of drop c_j contributes a rectangle of width c_j from y=-n to q_j(i+1)-n plus a triangular ramp of area c_j^2/2. Hence exactly

    B_i+n^2=z(i)^2-2 sum_j c_j(i)q_j(i)+sum_j c_j(i)^2.          (5)

The sums are over 1<=j<h. Adjacent column cuts are disjoint: any common primal interior vertex would require an elementary reciprocal triangle containing sites from three distinct columns, impossible. The intervening closed region is precisely the union of the h cells of that column, whose boundary is the two chains and two parent intervals. Thus B_(i-1)-B_i=sum_j K(i,j). Fix a cut i_ref and put

    ell(t)=B_(i_ref)+n^2-h A(t-i_ref),       s(t)=sqrt(ell(t)).
    |B_i+n^2-ell(i)|<=r D0.                                     (6)

The error costs at most r cells. Since 0<=B_i<=6n^2 and r=o(n), ell(t)~n^2 in the sense of two-sided absolute constant bounds on the continuous cut interval, also with any fixed additional margins when needed. The known function s is a decreasing square root of an affine function, with nonzero slope parameter h A.

Write K=A+d, 0<=d<=D0. Equations (3),(4) give

    F_j(i)=(d(i,j)+c_(j+1)(i)^2+c_j(i-1)^2)/(2Y_j(i)),
    a_j(i)=A/(2Y_j(i)Y_(j-1)(i)),
    delta_i^2 q_j+a_j delta_j^2 q_j=F_j-F_(j-1), 1<=j<h.         (7)

This uses A/(2Y_j)-A/(2Y_(j-1))=-a_j(Y_j-Y_(j-1)). Equations (5),(7) are the exact finite-width system.

## 4. Propagation and an almost uniform transverse profile

Assume a sequence as in Theorem B. Use O~(v) for O(n^eta v) for every fixed eta>0 eventually along this sequence. Constants may depend on fixed derivative orders, iteration counts, kappa and D0. Finite products of such losses remain subpolynomial; h=n^o(1), m=r n^(-o(1)), r>=n^kappa. All block lengths below remain r n^(-o(1)) after any fixed number of fixed-fraction restrictions. Iteration counts and derivative orders will NOT grow with n.

Choose a column i0 in the middle half where all X(i0,j)<=T0=16 h n/m. The number failing in any row is <=2hn/T0=m/8 by row telescoping. Every raw height there is >=y0=A/(2T0). Here T0=O~(n/r), y0=n^(1-o(1)), T0^2/A=o(1). On a forward block of length

    L=floor(min(m/8,y0/(32 T0)))=r n^(-o(1))

all raw Y>=3y0/4 and X<=4T0. Indeed previous-column X<=4T0 bounds every internal c by 4T0. The change in raw Y of an interior or bottom row is c_j(i)-c_(j+1)(i); for the top it is c_T(i)-X(i,T), using raw upper endpoint z(i-1). All changes are <=8T0. The next cell has one known clip E=c_j(i)<=4T0; its other clip is <=min(X,Y_raw), including the top raw clip X. Thus K>=XY_raw-16T0^2. The loss of Y over L steps is <=y0/4, so X<4T0 follows from (B+16T0^2)/(3y0/4)<4T0, since B/A->1 and T0^2/A->0. This closes the induction. Effective Y of the top remains comparable to its raw Y, since X=o(y0).

Subtract the raw formulas X=K/(2Y_raw)+(C^2+E^2)/(2Y_raw) at adjacent columns. The K terms cost D0/(2Y_min)+B*|delta Y|/(2Y_min^2); the second term is O(T0^2/y0), since B/y0=O(T0). Both clip corrections are O(T0^2/y0). Therefore |X(i+1,j)-X(i,j)|<=C(D0+T0^2)/y0=O~(n/r^2), and delta_i^2 q_h=-(X(i+1,T)-X(i-1,T))/2 is O~(n/r^2).

**Discrete barrier.** Suppose v(i,j) has zero transverse boundary values j=0,h, absolute longitudinal boundary values <=Cn, and delta_i^2 v+a(i,j)delta_j^2 v=f, a>=a_min>=c/r, |f|/a<=S. Put b_j=j(h-j)/2, with delta_j^2 b=-1, and phi_j=1+j(h-j)/h^2, with 1<=phi<=5/4 and delta_j^2 phi=-2/h^2. For longitudinal endpoints l,u use

    W=S b_j+Cn phi_j[exp(-lambda(i-l))+exp(-lambda(u-i))],
    lambda=sqrt(a_min)/(4h) <=1.

Decrease a_min if needed. Since exp(lambda)+exp(-lambda)-2<=2lambda^2, the operator applied to W is <=-a S<=-|f|. The elementary maximum principle with positive neighbor weights gives |v|<=W: at a positive interior maximum of ±v-W, all four neighbor differences must vanish, and propagation reaches the boundary. On the central half of length L=r n^(-o(1)), the endpoint exponential is smaller than n^(-N) for every fixed N, since L/(h sqrt(r)) is polynomially large. Thus there |v|<=h^2 S/8+n^-N.

Apply to v=q_j-alpha_j q_h, alpha_j=j/h. Its equation from (7) has forcing F_j-F_(j-1)-alpha_j delta_i^2 q_h, a=A/(2Y_jY_(j-1))>=A/(8n^2). The forcing divided by a is O~(n/r): the F terms cost <=(D0+2M^2)(Y_j+Y_(j-1))/A for M=O~(n/r), and the endpoint second difference divided by a also costs O~(n/r). Thus q_j-alpha_j q_h=O~(n/r) on a central block. By (5),(6), |z-s|=O~(n/r+rD0/n)=O~(n/r), dividing difference of squares by z+s>=cn; the second term is smaller since r<=n^(4/5+o(1)). Also s(i)-s(i-1)=O~(n/r). We obtain

    q_j(i)=alpha_j s(i)+O~(n/r),
    Y_j(i)=s(i)/h+O~(n/r),       c_j(i)=O~(n/r).                (8)

This includes effective top Y. Its relative error is O~(1/r). The block has length r n^(-o(1)).

## 5. Smooth reference to arbitrary fixed accuracy

Using only affine ell, construct an approximate smooth solution of (5),(7) with every d=0. For a smooth vector q of internal cut functions of real t, define c_j(t)=q_j(t)-q_j(t+1), c_0=c_h=0, and

    z[q](t)=sqrt(ell(t)+2 sum_j c_j(t)q_j(t)-sum_j c_j(t)^2),
    q_h[q](t)=(z[q](t)+z[q](t-1))/2, q_0=0.

Use these endpoints to define Y_j, and in (7) set d=0 to define F_j[q], f_j[q]=F_j[q]-F_(j-1)[q], a_j[q]. Write a0(t)=A h^2/(2s(t)^2), and N_j[q]=(a0-a_j[q])delta_j^2 q_j. The target equation is delta_t^2 q+a0 delta_j^2 q=f[q]+N[q]. Let G_h be the inverse of the one-dimensional centered second difference in j with zero boundary j=0,h. Its sup norm is <=h^2/8, by comparing a solution of |delta_j^2 v|<=1 with ±b_j; its action is linear with constant entries. Define the update on internal functions

    T(q)_j=alpha_j q_h[q]+a0^(-1) G_h(f[q]+N[q]-delta_t^2 q)_j.  (9)

Start q^(0)_j=alpha_j s and iterate q^(l+1)=T(q^(l)). Trim a bounded number of columns per iteration for shifts t±1. Since iteration counts are fixed, this is harmless.

For rigor define the scaled smooth norm ||f||_k=max_(j,0<=a<=k) r^a sup_t |d^a f_j/dt^a| (omit j for scalar). Differentiating s=sqrt(ell), ell~n^2, ell'=-hA gives ||s||_k=O~(n) for each fixed k. Products satisfy ||fg||_k<=2^k||f||_k||g||_k. If |f|>=cn/h^b and ||f||_k=O~(n), differentiation of f*(1/f)=1 by induction gives ||1/f||_k=O~(1/n) for fixed b; the analogous scaled rules apply to other powers of n and r. The shift difference has norm at most ||f||_(k+1)/r by integration over a unit interval; the centered second difference at most ||f||_(k+2)/r^2. Smooth square roots of radicands comparable to n^2 with scaled derivatives O~(n^2) have norm O~(n): differentiate z^2=radicand and divide by 2z at each order. Difference estimates follow by dividing radicand differences by the sum of roots. All subsequent estimates follow from these rules with at most a fixed two-derivative loss per update.

Suppose q-q^(0)=O~(n/r) in the needed norm. Then ||c||=O~(n/r); correction to ell inside the root is O~(n^2/r), so the radicand remains positive, z[q]-s=O~(n/r) in smooth norm, q_h[q]-s=O~(n/r). Hence Y_j=s/h+O~(n/r) and Y>=cn/h. It follows that

    a_j-a0=O~(r^(-2)),      delta_j^2 q=O~(n/r),
    f[q]=O~(n/r^2),         N[q]=O~(n/r^3),
    delta_t^2 q=O~(n/r^2).

Here a0~h^2/r, and the transverse second-difference bound uses linearity in j of q^(0), including endpoint correction. The norm of a0^(-1)G_h is O~(r), since G_h is constant and a0^(-1)=2ell/(Ah^2). Thus T(q)-q^(0)=O~(n/r).

For two such inputs q,p let E=||q-p||_(k+2). The clip differences are O(E/r); expanding the radicand differences and dividing by z[q]+z[p] gives z[q]-z[p]=O~(E/r) in norm k+1, likewise q_h. Thus Y[q]-Y[p]=O~(E) and a_j[q]-a_j[p]=O~(E/(nr)). The difference of f is O~(E/r^2): numerator differences of clip squares are O~((n/r)(E/r)), and division by Y~n/h and the difference of its reciprocal give exactly that order. The difference of N is O~(E/r^2), by multiplying the a difference by delta_j^2 q=O~(n/r), and (a0-a_j)=O~(r^-2) by the difference of delta_j^2 q=O~(E). The longitudinal second difference of q-p has norm <=E/r^2. Applying (9) yields

    ||T(q)-T(p)||_k <= O~(E/r).                                (10)

All h factors and fixed derivative-order factors are subpolynomial. This is a contraction only in the slowly varying smooth class, NOT an arbitrary discrete sup norm.

Induction for every fixed l,k gives q^(l)-q^(0)=O~(n/r) in norm k and

    ||q^(l+1)-q^(l)||_k=O~(n/r^(l+1)).                         (11)

The first step is the self-map bound and (10) with two additional derivatives proves the inductive difference bound. Start from analytic q^(0) with all fixed derivatives available. For q=q^(l), the defining equation of G_h shows the residual in (7) with d=0 is exactly

    R=delta_t^2 q+a0 delta_j^2 q-f-N
      =-a0 delta_j^2(T(q)-q),

where the difference in the last expression has zero endpoints, since both sides use q_h[q] in computing this update. Its sup norm is O~(n/r^(l+2)). Choose one fixed l sufficiently large in terms of kappa, so this is <=n^-10. Denote the resulting approximate cuts qhat, root zhat, heights Yhat, clips chat. They satisfy (5) with ell instead of B+n^2 exactly, (7) with d=0 up to residual n^-10, (8) in smooth norm, and for every fixed k

    sup |d^k zhat/dt^k|=O~(n/r^k),    zhat-s=O~(n/r).           (12)

No claim of an exact real solution on the whole graph is made.

## 6. Comparison with actual integer cuts

Restrict to the long block where (8) holds and the smooth reference is defined. Write e_j(i)=q_j(i)-qhat_j(i) for internal cuts. On a current interval J of length r n^(-o(1)), let E=max|e_j| over internal rows and M=max|e_j(i+1)-e_j(i)| over adjacent indices, so M<=2E. Fixed longitudinal margins are used for shifts. Initially E=O~(n/r).

From (5),(6) and their reference version, subtraction and division by z+zhat>=cn give

    |z-zhat| <= O~(M+E/r+rD0/n).                               (13)

Each c-chat is a first difference of e of magnitude <=M, each c and chat O~(n/r), and q,qhat O(n); product differences in the radicand are O~(n M+(n/r)E), while (6) costs rD0. The same bound holds for endpoint error e_h, using neighboring z values; e_0=0.

Subtract (7) in the form delta_i^2 q_j=A/(2Y_j)-A/(2Y_(j-1))+F_j-F_(j-1). Exact differences of reciprocal Y terms give the divergence-form positive transverse operator

    delta_i^2 e_j+a'_j(e_(j+1)-e_j)+a'_(j-1)(e_(j-1)-e_j)
       =F_j-Fhat_j-F_(j-1)+Fhat_(j-1)-R_j,
    a'_j=A/(2Y_j Yhat_j)>0.                                    (14)

By (8), a'_j/a0=1+O~(1/r). Let E_h bound |e_h|. From the explicit F formula,

    |F_j-Fhat_j| <= O~(D0/n+M/r+(E+E_h)/r^2).                  (15)

The d term costs D0/Y=O~(D0/n), clip-square differences cost O~((n/r)M) divided by Y~n/h, and the reciprocal Y difference is O~((E+E_h)/n^2) multiplied by O~(n^2/r^2). This also holds for the boundary rows.

First use M<=2E in (13),(14),(15), giving |delta_i^2 e|<=O~(E/r+D0/n+n^-10) away from fixed margins. On a smaller central interval compare a first difference to the mean of the next k=floor(sqrt(r)) first differences. The mean is <=2E/k in absolute value, and the difference from it <=k times that second-difference bound. The window fits because |J|=r n^(-o(1))>>sqrt(r). Hence

    M_inner <= O~(E/sqrt(r)+sqrt(r)D0/n+sqrt(r)n^-10).          (16)

Now apply the maximum principle to (14) on a still smaller fixed-fraction interval, using (13),(16) for its transverse boundary and (15) for its forcing. The previous quadratic and end barriers remain valid in divergence form: the two differences of b_j=j(h-j)/2 are O(h) and their sum -1, so a'_j/a0=1+O~(1/r), h=n^o(1), imply the transverse operator on b is <=-a0/2. For phi=1+2b/h^2 it is <=-a0/h^2. The minimum a0 is comparable to h^2/r. Choose lambda=sqrt(min a0)/(4h); the longitudinal exponential second difference is dominated by the negative transverse part exactly as in Section 4. Add the constant E_h (operator zero), longitudinal amplitude Cn, and source barrier (2 sup|forcing|/min a0)b. All neighbor weights are positive. On the central half the end term is <n^-N for any fixed N and source term O(r sup|forcing|). Combining (13),(15),(16) gives

    E_new <= O~(E/sqrt(r)+rD0/n+r n^-10).                       (17)

Indeed E_h=O~(M_inner+E/r+rD0/n) and r times (15) is O~(rD0/n+M_inner+(E+E_h)/r); substitute (16). This estimate applies to arbitrary actual integer cuts, not the smooth contraction (10). No smallness of higher differences of actual heights is assumed.

Iterate (17) a fixed s0 times, retaining length r n^(-o(1)). Initially E=O~(n/r), so E_final=O~(n/r^(1+s0/2)+rD0/n+r n^-10). Choose kappa(1+s0/2)>2. Since r<=n^(4/5+o(1)), all terms decay by fixed powers of n. In particular (13), M<=2E, gives

    max_i |z(i)-zhat(i)|=o(1).                                 (18)

This is the integer-scale accuracy, including cumulative mass error rD0 divided by n. Growing defect would require a modified gate.

## 7. Integer finite differences contradict square-root curvature

Choose fixed k>=2 with k*kappa>1. By (12), the kth forward unit difference of zhat is O~(n/r^k)=o(1), integrating its kth derivative over [0,1]^k. By (18), the corresponding difference of actual integer z differs by o(1) (at most 2^k times the uniform error). Thus every kth forward difference of z is exactly zero on the interior of the retained interval. Discrete Newton interpolation makes z(i) the restriction of one polynomial of degree at most k-1 there: subtract the Newton polynomial with the initial k difference coefficients and propagate the kth-difference equation. In particular every kth equally spaced difference with an integer step is zero when all arguments lie in the interval. The companion Lean file also checks a direct finite-interval transfer without rational polynomial machinery.

Choose coarse integer step d of order the interval length divided by 2k, so d=r n^(-o(1)). On the interval the kth derivative of s=sqrt(ell) has one sign and magnitude at least

    c_k(hA)^k/n^(2k-1)>=c'_k n(h/r)^k,

since ell is decreasing affine, comparable to n^2, and the falling product of 1/2 is nonzero at every fixed order. Integration over [0,d]^k gives

    |Delta_d^k s(i)|>=c'_k n(h d/r)^k=n^(1-o(1)).              (19)

But z-s=O~(n/r), from (5),(6) or (12),(18). Since Delta_d^k z=0, the left side of (19) is <=2^k O~(n/r)=n^(1-kappa+o(1)), a contradiction. This proves Theorem B. The contradiction is long-scale square-root curvature after short-scale integer smoothing, not a polynomial ansatz for the actual area.

## 8. Single-row bridge corridors (no density theorem)

Suppose a straight reciprocal chain contains m=r n^(-o(1)) consecutive cuts, all its interior vertices have degree two with opposite incident edges, and these edges are graph bridges. Their primal shared sides are full parallel chords of H(n): each has both endpoints on the parent boundary (an interior endpoint would give an elementary reciprocal triangle incident to the edge, so it would not be a bridge). Choose x=constant. Each intervening cell has exactly the two shared chord sides and remaining sides on the parent, so fills the region of H(n) between successive chord positions. Alternatively the two full chords bound the region and its interior contains no other cell because the intervening vertex has no additional graph neighbor. The chord positions u_i strictly increase. Restrict to at least half the cuts on one side of x=0, and reflect/reverse if needed so u_i in [0,n]. The cap to the right is B_i=(2n-u_i)^2-n^2, and B_(i-1)-B_i=K_i in [A,A+D0]. With ell(t)=B_(i_ref)+n^2-A(t-i_ref), z_i=2n-u_i an integer, we have |z_i^2-ell(i)|<=rD0 and thus |z_i-sqrt(ell(i))|<=C rD0/n=o(1), using A24. The exact smooth reference sqrt(ell) has kth derivative O(n/r^k), and a fixed one-sign magnitude at least c_k n/r^k. Choose fixed k*kappa>1. The unit kth differences vanish by the integer threshold; the coarse kth difference with step d=r n^(-o(1)) then vanishes too, but the square-root coarse difference has magnitude n^(1-o(1)), contradicting uniform o(1) approximation. This is Section 7 with h=1 and no approximation iteration. Theorem C holds on all integer sizes, irrespective of how the rest of the graph is attached at chain ends.

## 9. Extracting a long thin corridor from arbitrary exterior walks

Use A18's [horizontal-row rigidity](horizontal-row-rigidity-agent18.md): no hole-free full-neighbor reciprocal square of any fixed polynomial side n^sigma occurs at bounded defect. A24/A55 supply O(Q+1)=n^o(1) exterior straight runs in the six marked parent-side blocks (Q<=3(D0+1) max tau(K), K<=6n^2); bridge traversals counted twice. The graph is connected, every bounded face is one elementary triangle, and the exterior walk winds once around each. Write P for its length and F for the number of bounded triangles. Euler and incidences give F=2r-P-2.

The supporting lines of all exterior runs form an arrangement of n^o(1) convex lattice-direction cells. A positive-area cell of winding one is filled by elementary triangles. Its three axial spans are <=P. If its minimum axial width were polynomial, the elementary inscribed-square lemma in [A18 nonconvex proof](nonconvex-reciprocal-agent18.md), Section 4, provides a full-neighbor square of polynomial side after fixed margins. Thus uniformly each such cell has width n^o(1) and area <=P n^o(1). Summing n^o(1) cells and using F/2 as coordinate area gives r<=P n^o(1). Since P<=2r, at least one marked exterior run has length r n^(-o(1)). Orient the lattice so this run is horizontal; use reflection/reversal if needed so its incident bounded triangles (if any) are above it.

Cut its longitudinal projection at the i-coordinates of all exterior-run endpoints, including those created by parent-side marks. This gives n^o(1) subintervals; some open subinterval I has length r n^(-o(1)). If the run is traversed twice there, it is a bridge segment (all bounded faces are triangles). Every vertex strictly inside this subinterval has degree two: an additional noncollinear incident edge creates a nonstraight exterior visit at the vertex, or a bounded triangle incident to the bridge, the former excluded by endpoint cuts and the latter by the bridge property. An additional collinear incident edge is impossible in the unit graph. Theorem C forbids this long bridge chain.

Otherwise its edges border filled triangles on one side. Between two successive critical i-coordinates, the order of intersections of nonvertical exterior segments with a vertical line is constant: they are noncrossing except at common endpoints, with overlapping bridge traversals identical. A component of the filled vertical slice incident to the chosen lower horizontal run therefore has its upper boundary on one fixed exterior run throughout I. Its j-coordinate is affine of slope 0 or 1. If nonhorizontal, on one half of I the vertical thickness is at least |I|/4, so after fixed margins a full-neighbor square of polynomial side fits, impossible. Hence it is horizontal. The constant positive thickness is integral and n^o(1), again by the square obstruction. All lattice sites and triangular edges in the intervening rectangle are present because it consists entirely of bounded elementary faces. The exterior rows have no additional neighbors across the long sides: any such edge either supports a filled triangle outside the chosen component or is a bridge protrusion starting at an exterior vertex with a nonstraight turn, hence endpoint i-coordinate among the cuts. A repeated exterior visit on a straight row also requires a nonstraight visit if it has an additional edge on the missing half-plane; without an extra edge there is only one exterior sector. The same cut eliminates vertices with such repeated visits or corner markings. After fixed end margins all boundary row cells meet exactly the one indicated parent side, because the two exterior runs lie within their marked side blocks and the local exterior sector is the single missing half-plane. In particular h>=2, complete corridor length m=r n^(-o(1)).

If the two parent sides are parallel, Theorem A forbids it (after O(h) basis trim, if needed); otherwise Theorem B forbids it. Together with the excluded bridge-chain alternative this contradicts every hypothetical sequence with r>=n^kappa. This proves (2) on all integer sides without A26 or any density theorem. The existing A55 modular/encoding tradeoff, e.g. (2Q+4)log(2r)>(1-eta)log n on density-one primes, still constrains the subpolynomial residual but does not by itself exclude it.

## 10. Evidence and limits

New local results use exact elementary geometry, finite-dimensional transverse difference equations, explicit approximate iteration and a maximum principle. [Lean scalar checks](../sims/CorridorRigidity104.lean) support exact stencil, cap and discrete-algebra identities, integer threshold and the finite-interval transfer from unit to wide differences. Ten strict Lean 4.36.0-rc2 b35cb10 checks pass with only propext and Quot.sound (or subsets). [Diagnostic](../sims/corridor_rigidity104.py) checks strip area and cap expressions against 200 rational clipped cells in both orientations (including exact wedge cap differences), and the smooth update at h=2,4,8 and r=1000,10000 with 90-digit arithmetic; every reported residual decreased for five updates. These are diagnostics, not premises. Geometry, maximum principle, smooth estimates and asymptotic comparison are prose proofs, not claimed end-to-end formalized. The global deduction relies on the cited A18 square theorem; independent reviews of this manuscript and inherited analytic dependencies, and external priority assessment, are requested. No new original verified-solution count. The crucial remaining generic regime is r=n^o(1) with growing Q, where fixed-order integer smoothing cannot use r>=n^kappa. A quantitative growing-order approximation or a different arithmetic mechanism is required; no extrapolation of (17) to growing iteration counts is justified by the soft estimates above.
