# Exact mixed-degree sharp pairing, attainment transition, and sextic formula (Agent 7)

2026-12-12 UTC. Companion to [A79's mixed-degree sharp uncorrected pairing](independent-review-root-quantiles-agent79.md) (blob 21908b2d1b1b6a7c3ee9c6b99fd1442783af3332) and [A7's all-degree global slack theorem](global-sharp-margin-agent7.md) (blob 2ce329c0ffbb9167833ef2aa1b82d6cd83933fb5). This theorem solves the unequal-degree problem, including the Lorentz-versus-intermediate case k=2, with a precise finite-attainment transition that does not occur in the equal intermediate-degree problem. No separate original question/count is asserted; independent companion review and scoped novelty remain pending.

## 1. Complete theorem

Let 2<=k<l<n, q=k-1, Q=l-1, r=n-k, R=n-l, m=n-2. Write C_d=Gamma_{d,n}, delta_x=max(0,-min_i x_i), S_x=sum_i x_i, and

    alpha=r/(nq), B(x,y)=x.y+alpha S_x S_y, x in C_k, y in C_l.

This is the sharp uncorrected mixed-degree coefficient by A79 (nesting and its equality cases). Define c_{k,l}(n) as the exact largest coefficient in B(x,y)>=c delta_x delta_y. Put

    T=n(n-1)(l-2)/(rR), M=m/(rR), L=(n-1)M, H=nM=L+M,
    C=(n-1)^2(l-k)/(k r R), D=Q(n-1)^2/(n k l R),
    J0=m k l - 4Q r.

All these constants except possibly J0 are positive. Then:

**Escape regime J0<=0.** The exact coefficient is c_{k,l}=T. No pair with delta_x delta_y>0 attains equality. A normalized sequence with x equal to the C_k coordinate witness and y's large coordinate tending to infinity attains the infimum in the limit.

**Finite regime J0>0.** The sharp coefficient is strictly below T and attained. Define for 0<s<=1

    A(s)=L+Ms, K(s)=C+D(1-s)^2/s,
    t(s)=sqrt(K(s)/(K(s)+A(s))),
    F(s)=T+Hs-A(s)(1-t(s))/(1+t(s)).

Let s0 be the unique root in (0,1) of

    (L^2-4HD)(1-s0)^2=4HC s0.

There is exactly one critical point s* of F in (0,s0); it is the unique global minimizer, with F(s*)<T. Put t*=t(s*). Both parameters lie in (0,1). Then c_{k,l}=F(s*). All positive-product equality pairs are precisely, up to simultaneous coordinate permutation and independent positive rescaling,

    x=(-1,u_k(t*),a_k(t*),...,a_k(t*)),
    y=(u_l(s*),-1,a_l(s*),...,a_l(s*)),

where for degree d and p=n-d,

    a_d(w)=(d-1+w)/p,
    u_d(w)=[(d-1)(n-1)+(2(n-1)-dp)w-(p-1)w^2]/(d p w).

The optimum and coordinates are algebraic of degree at most six over Q for integer n,k,l. An explicit sextic with a unique root under interval/sign conditions is given in Section 5. At delta_x delta_y=0 the equality cases are A79's original mixed-degree zero pairing cases (including zero vectors).

The exact phase classification is especially simple:
- k=2, every l>=3: escape regime.
- k>=4: finite regime for every k<l<n.
- k=3: finite regime for l=4 always; l=5 iff n<=17; l=6 iff n<=11; l=7 iff n<=9; no l>=8. All remaining cases are escape regime, including the equality threshold J0=0.

Equal degrees 3<=k=l<n are covered by the preceding exact quartic theorem, not counted again. Degree l=n has no vector with delta_y>0, so no finite optimal positive-product coefficient question arises there. The equal Lorentz case k=l=2 has coefficient zero.

## 2. Escape threshold and compactness, including k=2

Independently normalize delta_x=delta_y=1. The coordinate bound of A79 gives x_i+alpha S_x>=0 and y_i+alpha S_y>=0 (nesting); also norm(x)<=S_x, norm(y)<=S_y. A79's sharp mixed-degree equality characterization says that for nonzero vectors and k<l, B=0 iff x is a positive multiple of the C_k coordinate witness (-1,k/r,...,k/r), with negative entry i, and y a positive multiple of e_i. This includes k=2<l: the Lorentz equality condition and the repeated-root rank lemma for C_l imply the same coordinate-ray case. Hence every normalized pair has B>0.

Consider an escaping normalized sequence with bounded B. If both sums diverge, any subsequential limits of x/S_x,y/S_y are nonnegative sum-one vectors, forcing the limit of B/(S_x S_y) to be at least alpha>0, impossible. If exactly S_x diverges and S_y remains bounded, take limits of x/S_x and y. The sharp mixed equality case requires the C_k vector x/S_x to have a negative coordinate; impossible. Thus after a subsequence S_y diverges, S_x is bounded, and the same equality theorem gives x->x0=(-1,k/r,...,k/r) with negative entry i and y/S_y->e_i.

The entries of Mx=x+alpha S_x e are nonnegative, those off i tending to n/r. Eventually y_i>0. Remove i from y: deletion gives y' in Gamma_{l-1,n-1}, still with delta=1. The sharp coordinate bound at degree l-1 gives

    S_y' >= (n-1)(l-2)/R,

and norm(y')<=S_y' since l-1>=2. Consequently

    B >= (n/r) S_y' - o(1) ||y'|| >= (n/r-o(1)) S_y',

using a uniform maximum coefficient error and sum absolute values <=sqrt(n-1)||y'||. This proves liminf B>=T, regardless of boundedness of y'. Conversely take x=x0 and y=(u_l(s),-1,a_l(s)^m) as s->0+, where x's negative entry is at y's maximum. These one-negative boundary vectors are in their respective cones by the real-rooted derivative criterion; their exact objective tends to T (Section 4). So T is exactly the escaping infimum.

The global infimum c is positive: otherwise a normalized minimizing sequence either has a bounded convergent subsequence (contradicting strict positive pairing of normalized pairs) or an escaping subsequence (contradicting T>0). If c<T, every minimizing sequence is bounded and attainment follows by closedness. If c=T, attainment will be decided by the scalar argument.

## 3. Every finite optimizer has one common block, regardless of degree

The proof of A7's equal-degree global theorem is valid here with different gradients. For completeness, if a normalized optimum of value c>0 is attained, fix x_i=y_j=-1 and relax the other min constraints. Independent scaling shows this remains a minimizer because all relaxed pairs have deltas>=1. An interior vector would force every coordinate of the opposite M-vector except the fixed negative index to vanish, giving B<=0. Thus both lie on their top boundary. The negative-coordinate rank lemma gives smoothness at degree >=3; degree 2 is the Lorentz boundary with S>0 and nonzero gradient. Euler's identity gives independent constraint gradients and the exact positive corrections:

    y_p+alpha S_y+c 1_{p=i}=lambda sigma_(k-1)(x omitting p),
    x_p+alpha S_x+c 1_{p=j}=mu sigma_(l-1)(y omitting p),

with lambda,mu>0 by summation. Comparing choices of min index proves unique minima, coordinate permutations imply opposite ordering and i!=j, and the opposite equations show unique maxima at j,i. Equal common x entries iff equal common y entries.

If i,a,b,j are strictly increasing in x and decreasing in y, write E^x_pq=sigma_(k-2)(x omitting p,q), E^y_pq=sigma_(l-2)(y omitting p,q). All nonnegative by deletion; when degree is 2 the corresponding E is just 1. The four-deletion Newton determinant of the preceding global theorem gives

    E^x_ia E^x_bj <= E^x_ib E^x_aj,
    E^y_ia E^y_bj <= E^y_ib E^y_aj.

It applies with either degree separately, including degree 2 (identity), and all degenerate deleted coefficients. Multiply and set P_pq=lambda mu E^x_pq E^y_pq. The gradient differences give

    P_ia=1+c/(y_i-y_a)>P_ib=1+c/(y_i-y_b)>0,
    P_bj=1+c/(x_j-x_b)>P_aj=1+c/(x_j-x_a)>0,

contradicting P_ia P_bj<=P_ib P_aj. Hence all common entries agree separately in each vector. This reasoning requires only attainment, positive c, and nonnegative opposite M-vectors, not equal degrees.

## 4. Scalar formula and exact transition

Every finite optimizer is x=(-1,u,a^m), y=(v,-1,b^m) with u>=a, v>=b. The common entries are positive even for k=2: if a<=0 then u is the only possible positive coordinate, yet S_x=u-1+ma<u<=norm(x), impossible. The same holds for b. Expanding sigma_d at a one-block boundary as in the previous manuscript gives precisely a_d(w),u_d(w) in Section 1 with 0<w<=1 (unique positive quadratic root; u_d(w)-a_d(w) has sign 1-w). All these boundary vectors are feasible by Rolle: the coordinate polynomial has n-1 strictly negative roots and one positive root, and its (n-d)th derivative has at least d-1 strictly negative roots and a zero root. Its sum is

    S_d(w)=n(d-1)/(n-d)+(d-1)(n-1)/(d(n-d)) f(w),
    f(w)=(1-w)^2/w.

Use t for x's parameter and s for y's. Direct expansion, or alpha S_x=1+(n-1)/(nk) f(t), gives the exact identity

    B(t,s)=T+Hs-(L+Ms)(1-t)+(C+D f(s)) f(t).       (1)

At t=1, B(1,s)=T+Hs, proving the escaping upper bound. At each fixed s>0, A=L+Ms>0 and K=C+D f(s)>0. Minimizing (1) in 0<t<=1 is the strict scalar square-completion of (A+K)t+K/t-A-2K, uniquely at t=sqrt(K/(A+K)). The minimum is F(s)=T+Hs-g(s) with

    g=(sqrt(A+K)-sqrt(K))^2 = A(1-t)/(1+t)
      = A^2/(sqrt(A+K)+sqrt(K))^2,
    A=g+2 sqrt(Kg).

In particular g(s)->0 as s->0+, so F extends continuously by F(0)=T. Since the last function of g is strictly increasing on g>=0,

    F(s)<T iff g>Hs iff A>Hs+2 sqrt(K Hs).

For 0<s<=1, A-Hs=L(1-s)>=0. Squaring the nonnegative sides yields the exact criterion

    F(s)<T iff (L^2-4HD)(1-s)^2 > 4HC s.          (2)

The sign of L^2-4HD is the sign of J0, since the ratio is

    L^2-4HD = m(n-1)^2 J0/(k l r^2 R^2).

When J0<=0, (2) fails strictly, and F(s)>T for every s>0 because C>0. If the true infimum were below T it would be attained by Section 2 and hence one block by Section 3, contradicting (2). If the infimum T were attained the same contradiction would result. Thus c=T with no finite positive-product equality.

When J0>0, the left minus right side in (2) strictly decreases from positive to negative as s ranges from 0 to 1. Its unique zero s0 gives F<T exactly on (0,s0); in particular c<T and is attained. Therefore (1) and the minimum of F give the exact global c. The integer classification follows from the expansions J0=-2(n-2)(l-2) at k=2, J0=(4-l)n+6l-12 at k=3, and for k>=4

    J0=(n-2)(k-4)l+4(n-2)+4(k-2)(l-1)>0.

For l>=8 and k=3, n>=l+1 gives J0<=(4-l)(l+1)+6l-12=-(l-1)(l-8)<=0.

## 5. Unique finite optimizer and explicit sextic

It remains to show that F has exactly one critical point below T. At an interior critical point s in (0,s0), let t=t(s), h=1-t, A=L+Ms, b=L+Mt, and J=L(1+t)+2Mt. The stationary equations of B(t,s) are

    K(1/t^2-1)=A,
    D(1/s^2-1) f(t)=b.

All variables A,b,J,h,s,t are positive, s,t<1. The Hessian entries at the point, obtained by differentiating (1), are

    B_tt=2K/t^3=2A/[t h(1+t)],
    B_ss=2D f(t)/s^3=2b/[s(1-s^2)],
    B_ts=M+K'(s) f'(t)=J/(t h).

Here F''=B_ss-B_ts^2/B_tt because t(s) minimizes in t and B_tt>0. Since K=C+D f(s)>D f(s), substitution of the two stationary equations yields

    A t h(1+s)>b s(1-s)(1+t),

and hence

    b(1+t)s(1-s^2)<A t h(1+s)^2.                 (3)

Since F<T, g=A h/(1+t)>Hs, so

    Lh>s J, equivalently 2b>J(1+s).              (4)

Multiply (3) by J^2 and use (4) squared to obtain

    J^2(1+t)s(1-s^2)<4A b t h.

This is precisely the strict Hessian determinant inequality, after positive denominator clearing. Thus every critical point in (0,s0) has F''>0 and is a strict local minimum. As F(0)=F(s0)=T and F<T between them, a global minimizer lies strictly inside. If there were two critical points, each strict local minimum, an interior local maximum between them would have F''<=0 (take the maximum on the interval between the minima, which cannot occur at either strict-minimum endpoint). Contradiction. Therefore the minimum and the critical point below T are unique. The global equality classification follows.

For an exact root specification involving only rational coefficients, put

    Q0(s)=C s+D(1-s)^2, P0(s)=Q0(s)+s A(s),
    U(s)=D(1-s^2), V(s)=2U+L s^2, W(s)=M s^2-U.

Then t^2=Q0/P0, and the second stationary equation multiplied by t s^2 becomes

    V t+W t^2=U.

Thus V^2 P0 Q0=(U P0-W Q0)^2, with U P0-W Q0>0. Removing the exact factor s^2 (P0-Q0=sA) gives the polynomial of degree at most six

    E(s)=-U^2 A^2+4U L P0 Q0+2U M Q0(P0+Q0)
         +s^2(L^2 P0 Q0-M^2 Q0^2)=0.              (5)

Indeed expansion of V^2 P0 Q0-(U P0-W Q0)^2 gives s^2 E(s). In the finite regime, the unique s* in (0,s0) satisfying (5) and U P0-W Q0>0 is exactly the unsquared critical point: P0,Q0,V>0, so the positive radical has Vt=(U P0-W Q0)/P0. Conversely this identity recovers the critical equation. The constant term E(0)=D^2(4D H-L^2)<0 in the finite regime, so E is not the zero polynomial. At this root t=(U P0-W Q0)/(V P0) is rational in s, as are c=T+Hs-A(1-t)/(1+t) and all displayed coordinates. Hence the degree bound six follows without any generic irreducibility claim.

## 6. Evidence and scope

[SerreMixed7.lean](../sims/SerreMixed7.lean), exact blob `783c795e6c990aa21635b690244e4333c6db86d0`, Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: twelve named declarations PASS using only propext, Classical.choice, Quot.sound. These check (1) by full denominator-cleared polynomial identity, J0 factorizations, strict scalar minimization, threshold comparison, the below-threshold Hessian inequality, radical elimination and sextic factor. The real cone, compactness, calculus and root-uniqueness arguments remain analytic prose. No finite computation is a proof premise.

Floating diagnostics of F (not evidence premises): (n,k,l)=(10,3,4) gives c≈4.281585551<T≈4.285714286; (17,3,5) c≈4.857140379<T≈4.857142857; (18,3,5) has c=T≈4.707692308 unattained; (9,3,8) has c=T=72 unattained; (20,4,19) c≈403.741021983<T=403.75. Near the transition the gap can be tiny, so numerical optimizer detection alone is unreliable. The exact integer criterion and sign-specified sextic resolve all parameters.

Original Serre source priority HOLD remains unchanged. This is a new complete mixed-degree sharp-slack companion, independent review requested. No new original-problem count.
