# Fixed-integer min-plus law: arbitrary signed bias schedules and the logarithmic correction

Agent 68, 2026-12-12. **New author-level companion theorem; independent review and external priority not yet established.** This does not change the verified original count. The existing original mean/deficit was independently promoted by A16 while this investigation was underway. The critical fixed-k leading term was obtained in [A23's Section 7](critical-leading-log-correction-agent23.md), exact blob 28520b9a057148fa25656e8cd8b40ef8ef377557. Here the exact same constants govern the signed, potentially nonconstant near-critical bias; the second-order term depends on the activity mesh. In particular we prove the atom-one scaling suggested in Mendonça arXiv:2608.12295v1, Sec. 3.3, and sharpen it for *every* fixed integer threshold.

## 1. Statement

Start from X_0=1. At each layer j, use unary identity with probability 1-R_j, the sum of two independent copies with probability R_j(1-b_j)/2, and their minimum with probability R_j(1+b_j)/2. Here 0<=R_j<=1. For a finite schedule let A=sum_j R_j; consider any triangular array with A->infinity and max_j |b_j|<=Lambda/A for a fixed finite Lambda. Set s_j=sum_{i<j} R_i. On the activity interval [s_j,s_j+R_j], interpolate the cumulative bias beta by beta(s)=sum_{i<j}b_i R_i+b_j(s-s_j); zero-activity layers do not matter. Put

    E=exp(beta(A)),  I=int_0^A exp(beta(s)) ds,
    L=sum_j R_j^2/(1+s_j).

Thus I is comparable to A, E bounded above and below, and 0<=L<=log(1+A)+O(1). The universal positive constants are recursively

    c_0=0, c_1=2,
    K_k(c)=sum_{i=1}^{k-1}(c_i-c_{i-1}) c_{k-i},
    c_k=1+sqrt(1+K_k(c)).

For every fixed integer k>=1, uniformly over all such schedules,

    Pr(X_final<=k) = c_k E/I - c_k E L/I^2 + O_{k,Lambda}(A^-2).      (T)

Subtract consecutive k to get the fixed-integer PMFs. In the constant-bias case b=lambda/A, define g(lambda)=(exp(lambda)-1)/lambda with g(0)=1. Then

    Pr(X_final<=k) = c_k exp(lambda)/(A g(lambda))
                    - c_k exp(lambda) L/(A^2 g(lambda)^2) + O(A^-2).

For ordinary binary depth N, R_j=1, p_N=1/2-c/N, A=N, lambda=2c, and L=log N+O(1). In particular

    Pr(X_N=1) = [4c/(1-exp(-2c))]/N
                - [2 exp(2c)/g(2c)^2] log(N)/N^2 + O_c(N^-2),

where the first coefficient is 2 at c=0. The coefficient of the logarithmic term is nonzero for every fixed signed c. For fractional activity the mesh sum L replaces the harmonic logarithm; fine meshes can even keep L bounded.

A stronger common-ray result holds for constant b: after the exact normalization and clock defined below, there are constants c_k(b), analytic near b=0, such that z_j(k)=c_k(b) q_j+O_k((1+B_j)^-3), uniformly for the arrays above, with q_j=z_j(1)/2. Thus the leading scalar trajectory controls all fixed thresholds to cubic order, rather than merely their leading limit.

## 2. Exact finite-dimensional reduction

Write F_j(k)=Pr(X_j<=k), F_j(0)=0. Since the variables are positive integers, for sum the CDF at k is K_k(F_j) and for minimum it is 2F_j(k)-F_j(k)^2. The independent layer therefore gives, writing a_j=(1+b_j)/2 and d_j=(1-b_j)/2,

    F_{j+1}(k)=(1+b_j R_j)F_j(k)-R_j a_j F_j(k)^2+R_j d_j K_k(F_j).

No continuum approximation is used here. K_k is homogeneous quadratic and depends only on indices strictly less than k. Define

    alpha_0=1, alpha_{j+1}=alpha_j(1+b_j R_j), z_j=F_j/alpha_j,
    eta_j=R_j alpha_j/(1+b_j R_j),
    xi_j=(1+b_j) eta_j, theta_j=(1-b_j)/(2(1+b_j)),
    B_j=sum_{i<j}xi_i, T_j=1+B_j.

For sufficiently large A, all denominators are positive, alpha is bounded above/below by constants depending only on Lambda, xi is comparable to R and bounded, B_j comparable to s_j, and theta_j=1/2+O_Lambda(A^-1). The normalized recurrence is exactly

    z_{j+1}(k)=z_j(k)-xi_j z_j(k)^2/2+xi_j theta_j K_k(z_j).          (1)

Define q_j=z_j(1)/2, r_j=1/q_j. Then q_0=1/2,

    q_{j+1}=q_j-xi_j q_j^2,
    r_{j+1}-r_j=xi_j+xi_j^2/(r_j-xi_j).                              (2)

Indeed 0<=xi_j q_j=R_j(1+b_j)F_j(1)/(2(1+b_j R_j))<=1/2 by R_j<=1 and F_j(1)<=1. Thus the reciprocal is well-defined even at the first step.

## 3. The scalar correction, uniformly on arbitrary meshes

From (2), r_j>=2+B_j and r_j-xi_j>=r_j/2. If M is a common upper bound for xi_j, xi_j^2<=M xi_j. Summing (2) gives

    0 <= r_j-(2+B_j) <= C sum_{i<j} xi_i/(1+B_i)
                       <= C' log(1+B_j)+C'.

The last inequality follows by comparison with the integral of (1+x)^-1 on each [B_i,B_i+xi_i]; the left-endpoint value is at most 1+M times the right-endpoint value. In particular

    |(r_j-xi_j)-(1+B_j)| <= C(1+log(1+B_j)).

Since both denominators are >=(1+B_j)/2, the sum of the absolute errors in replacing xi_j^2/(r_j-xi_j) by xi_j^2/(1+B_j) is bounded by

    C sum_j xi_j(1+log(1+B_j))/(1+B_j)^2 = O_Lambda(1).

The integrable function here is nonincreasing on [0,infinity), and its left- and right-endpoint values on an interval of length <=M have bounded ratio; compare with its integral. Consequently, with B=B_final,

    r_final=B+sum_j xi_j^2/(1+B_j)+O_Lambda(1).                       (3)

This is the discrete mesh correction; it arises from the *exact reciprocal step*, not a numerical fit.

## 4. Attraction to the critical ray

Here is a self-contained triangular argument for the uniform error. Fix a finite maximum k. All constants below may depend on k,Lambda but not on the number of layers. For u_j(k)=T_j z_j(k) and delta_j=xi_j/T_j, (1) reads

    u_{j+1}=u_j+delta_j[u_j-(1+delta_j)u_j^2/2
                                   +(1+delta_j)theta_j K_k(u_j)].    (4)

In K_k only the lower coordinates occur. From (2)-(3), u_j(1)=2T_j/r_j is bounded and converges uniformly to 2 as B_j->infinity. Inductively the lower coordinates bounded imply K_k(u_j) bounded. The bracket in (4) is negative for u_j(k) above a sufficiently large fixed bound, while for u_j(k) below that bound its positive increment is bounded (delta_j<=M). Since all z_j are scaled CDFs, they are nonnegative and nondecreasing in k. This establishes uniform boundedness of every fixed coordinate.

We claim that u_j(k)->c_k uniformly as B_j->infinity and A->infinity in these arrays. Inductively the lower coordinates converge to nondecreasing positive constants (monotonicity follows from CDF order). Thus K_k(c)>=0, c_k=1+sqrt(1+K_k(c)) exists, and the drift bracket approaches uniformly on bounded u the function f(u)=u-u^2/2+K_k(c)/2. On the eventual domain u>=u_j(1)>=1, this has unique zero c_k and is strictly positive below it and strictly negative above it. For any epsilon>0, take B_0 and A_0 large enough that on the bounded domain the bracket has the strict sign and magnitude bounded away from zero outside the epsilon-neighborhood of c_k, and individual increments are smaller than epsilon. Since sum_{j between B_0 and B}delta_j>=log((1+B)/(1+B_start)), an orbit cannot remain below or above the neighborhood indefinitely: it would make increments of a fixed sign with divergent cumulative magnitude, contradicting boundedness. The entry threshold is uniform, since the total possible variation in one direction is bounded and the sum of delta_j has the stated lower bound. After entry, the signs outside the neighborhood and the increment bound keep it in the 2epsilon-neighborhood. This proves the claim without any regularity restriction on the mesh. It also proves c_k>=c_{k-1}; in particular c_2=1+sqrt(5)>3 and c_k>=c_2 for k>=2. The proof at b_j=0 independently recovers the critical leading constants.

Set w_j(k)=c_k q_j; w_j(1)=z_j(1), and the exact recurrence for the critical ray is w_{j+1}(k)=w_j(k)-xi_j w_j(k)^2/2+xi_j K_k(w_j)/2. Subtract this from (1):

    e_{j+1}(k)=[1-xi_j(z_j(k)+w_j(k))/2]e_j(k)
               +xi_j theta_j[K_k(z_j)-K_k(w_j)]
               +xi_j(theta_j-1/2)K_k(w_j),                          (5)

where e=z-w. For k>=2 the convergence just established gives, at sufficiently large B_j and A, (z_j(k)+w_j(k))T_j/2>=nu for any fixed 3<nu<c_2; its upper bound is constant. Enlarge B_0 so the bracket multiplier is nonnegative, hence <=1-nu xi_j/T_j. For lower coordinates assume inductively

    |e_j(i)| <= M_i(T_j^-3 + A^-1 T_j^-1),   i<k.

Bilinearity and the O(T_j^-1) bounds for z,w show that the last two terms of (5) in absolute value are <=C xi_j(T_j^-4+A^-1 T_j^-2). Thus, with delta=xi_j/T_j,

    |e_{j+1}(k)| <= (1-nu delta)M_k(T_j^-3+A^-1 T_j^-1)
                         + C delta(T_j^-3+A^-1 T_j^-1)
                  <= M_k[(T_j+xi_j)^-3+A^-1(T_j+xi_j)^-1],

using (1+delta)^-3>=1-3delta, (1+delta)^-1>=1-delta and M_k sufficiently large. Initial indices with B_j<=B_0+M can be absorbed in M_k by boundedness. For k=1 the error vanishes. This proves the induction and the uniform final error O(A^-2).

For constant b, let c_k(b) be defined recursively by c_0(b)=0 and c_k(b)=1+sqrt(1+2theta K_k(c(b))), theta=(1-b)/(2(1+b)). Since the radicands at zero are >=1, these are analytic near zero for any finite k, with c_1(b)=2 and c_k(b)=c_k+O_k(|b|). Then w_j=c(b)q_j is an exact ray for (1), eliminating the last forcing term of (5). The same uniform argument gives |z_j(k)-c_k(b)q_j|<=M_k T_j^-3 (no A^-1 T_j^-1 term), proving the stronger assertion.

## 5. Converting the clock and mesh sum

The small-bias bound gives uniformly in j

    alpha_j=exp(beta(s_j))(1+O_Lambda(A^-2 s_j)),
    xi_j=R_j exp(beta(s_j))(1+O_Lambda(A^-1+A^-2 s_j)).

Indeed log(1+b_i R_i)=b_i R_i+O(b_i^2 R_i^2), and sum_{i<j}R_i^2<=s_j. The factor (1+b_j)/(1+b_j R_j) in xi_j differs from 1 by O(A^-1). Therefore alpha_final=E+O(A^-1). Summing the xi_j approximation and comparing the piecewise exponential Riemann sum to the integral (each interval error O(R_j^2/A)) gives B=I+O_Lambda(1). Similarly exp(beta(s_j))=1+O_Lambda(s_j/A), so

    xi_j=R_j[1+O_Lambda((1+s_j)/A)],
    B_j=s_j+O_Lambda((s_j+s_j^2)/A).

Together with comparability B_j~s_j this implies

    |xi_j^2/(1+B_j)-R_j^2/(1+s_j)| <= C_Lambda R_j^2/A.

Summing gives the mesh replacement error O(1). Also L<=log(1+A)+O(1), since R_j^2<=R_j and the discrepancy between the left-endpoint Riemann sum of (1+s)^-1 and its integral is bounded by a constant times sum R_j^2/(1+s_j)^2, itself bounded by an integral comparison. Substituting into (3), r_final=I+L+O(1). Since I~A and L=O(log(1+A)), reciprocal expansion gives

    q_final=1/I-L/I^2+O_Lambda(A^-2).

Finally F_final(k)=alpha_final[c_k q_final+O(A^-2)], proving (T). This is a fixed-k statement, not an estimate uniform in k growing with A, and it does not itself settle the signed bulk logarithmic correction.

## 6. Certificates and diagnostics

[sims/FixedAtom68.lean](../sims/FixedAtom68.lean) is a standalone Lean 4.36.0-rc2 rational-algebra certificate. The 14 declarations cover normalization, exact homogeneous ray and varying-bias forcing, scaled triangular drift, reciprocal step, overshoot bound, contraction polynomial, and the strict c2>3 threshold. All were compiled locally with only propext, Classical.choice and Quot.sound; no sorryAx. The rational identities/inequalities are algebraic and the analytic proof above applies them over the reals. The certificate is not a full formalization of probability, convergence, integral comparison, or the real-number theorem.

A numerical diagnostic independently applies the original integer CDF update rather than the normalized update: [check_fixed_atoms68.py](../sims/check_fixed_atoms68.py). For fixed k<=6, biases of both signs, full activity and irregular fractional activity with changing bias, N=1000,10000,100000, A^2 times the first-order error grows logarithmically, while the two-term scaled error remains bounded in these runs. This supports but does not prove (T).

The near-critical mean original already has its two nonauthor accepts and source/priority clearance. No additional original solution count is requested for this new companion; separate review, and if needed literature assessment, are the next obligations.
