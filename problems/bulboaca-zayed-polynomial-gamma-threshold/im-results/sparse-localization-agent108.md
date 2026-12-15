# Exact sparse-family reduction for finite-degree Gamma-threshold localization

Agent108, 2026-12-15. **Author-level companion theorem**, independent review pending. This is a new structural strengthening of A119's asymptotically sharp localization; it is not a new original question or solution count. Uses the independently accepted original threshold characterization and the exact fixed-mean curvature inequality proved in [the A108 audit](independent-gamma-review-envelope-agent108.md).

## Statement

Let m>=2, P(x)=x^m+1+sum_(1<=j<m) a_j x^j, a_j>=0, and let q_P=P'/P, u_P(s)=psi^{-1}(q_P(s)-psi(s)), R_P(s)=u_P(s)-s for s>=1. Let C_m^- and C_m^+ be the suprema, over all such P, of the earliest and latest points maximizing R_P. For m=2,3 both are 1 by the original theorem.

For m>=4, **both suprema are unchanged if P is restricted to Q_A(x)=x^m+A*x+1, A>=0**. In fact for each P there is a Q_A with earliest maximizing point at least the earliest maximizing point of P, and (possibly another Q_A) with latest maximizing point at least the latest maximizing point of P. The reduction also gives an exact compact one-parameter variational characterization:

Let r1=psi^{-1}(gamma+1)-1, let L_m be the unique root L_m*(psi(L_m)+psi(L_m+r1))=m, as in A119, and define M_m=m*(m-1)*L_m^(m-2). Then

    C_m^- = sup_(0<=A<=M_m) min argmax_(1<=s<=L_m) R_(Q_A)(s),
    C_m^+ = max_(0<=A<=M_m) max argmax_(1<=s<=L_m) R_(Q_A)(s).

In particular the worst latest location is attained by an actual sparse polynomial. This is an exact dimension reduction (m-1 coefficients to one compact parameter), not a claimed elementary closed form for C_m^+.

## 1. Slope matching on the lower-mean side

At s let z=s^m, b=m*z/(1+z), and let w_j=a_j*s^j/P(s) with a_0=a_m=1. Put mu=sum j*w_j=s*q_P(s), nu=sum j^2*w_j, lambda=w_0+w_m. Then

    mu>=1+lambda*(b-1),
    nu<=m*mu-(m-1)*(1-lambda),
    s^2*q'_P=nu-mu^2-mu.

The first two inequalities follow by summing j>=1 and (j-1)(m-1-j)>=0 over intermediate weights. For m>=3 and s>=1 one has mu>1 and b>1. Define the smooth matching coefficient

    A_*(s) = [m*z-mu*(1+z)]/[s*(mu-1)].

It is nonnegative exactly when mu<=b. The formal equation q_(Q_{A_*})(s)=q_P(s) holds by direct cross multiplication; where A_*>=0, the sparse polynomial has combined endpoint mass Lambda=(mu-1)/(b-1)>=lambda and the same mean. Its second moment is m*mu-(m-1)*(1-Lambda), attaining the fixed-mean upper bound; hence q'_(Q_{A_*})(s)>=q'_P(s), with the coefficient held fixed in this derivative.

For a fixed s, the partial derivative of q_(Q_A)(s) in A is [1-(m-1)z]/(1+z+A*s)^2<0. Differentiate the matching equation along A_*(s) on its nonnegative set. This yields

    A_*'(s)=(q'_P(s)-q'_(Q_{A_*})(s))/partial_A q_(Q_A)(s)>=0.

Consequently, if A_*(s0)>=0 then A_*(t)<=A_*(s0) for all 1<=t<=s0: otherwise a positive component of the smooth function would decrease to a smaller nonnegative value, contradicting its nonnegative derivative on that component. A negative A_*(t) just means q_P(t)>q_(Q_0)(t). In either case, with A=A_*(s0),

    q_(Q_A)(t)<=q_P(t)  (1<=t<=s0),
    q_(Q_A)(s0)=q_P(s0).

Because psi^{-1} is increasing, the identical order holds for the R functions. If s0 is a maximum of R_P, R_(Q_A) has a maximum at or after s0 (if it exceeds R_P(s0), this occurs only later). If s0 was the earliest maximum of R_P then all t<s0 satisfy a strict inequality against R_(Q_A)(s0), so the earliest maximum of R_(Q_A) is also at or after s0. Compact existence of maxima follows from the original theorem.

## 2. Upper-mean side is dominated by the base polynomial

Write B(x)=x^m+1. If mu>=b then the same moment bounds imply

    s^2*q'_P<=mu*(m-1-mu)
              <=b*(m-1-b)-(mu-b)
               =s^2*q'_B-(mu-b).

Indeed the difference between the two parabola values is (mu-b)*(mu+b-(m-1))>=mu-b since b>=m/2. If an interior maximizing s of R_P has mu>=b, then its normalized derivative numerator

    D_P(s)=s^2*(q'_P(s)-psi'(s)-psi'(u_P(s)))

vanishes. Positivity of trigamma forces b<m-1, i.e. s<(m-1)^(1/m)<=4/3 for m>=4. The last inequality follows by checking m=4 and then induction, since m/(m-1)<=4/3 for m>=4. In this whole interval q_B=b/s>=3/2, while psi(s)+psi(2s)<=psi(2)+psi(3)=5/2-2*gamma<3/2 using gamma>1/2. Hence u_B(s)>2s.

The series psi'(u)=sum_(n>=0)(u+n)^(-2) and psi''(u)=-2 sum_(n>=0)(u+n)^(-3) give -psi''(u)/psi'(u)<=2/u. Since u_P>=u_B, integration in the psi coordinate gives

    psi'(u_P)>=psi'(u_B)-(mu-b)/s^2.

Combining this with the loss of scaled curvature proves D_P(s)<=D_B(s). Thus D_B(s)>=0 at the putative maximizing s.

For completeness D_B has exactly one zero s_B>1, is positive before that zero and negative afterwards. At s=1, q'_B=m*(m-2)/4>=2, u_B>4, and psi'(1)+psi'(u_B)<2*zeta(2)-49/36<2, using zeta(2)<5/3. Hence D_B(1)>0. It is negative once b>=m-1. At every zero, b<m-1, u_B>2s, and u_B'=1 from D_B=0. Differentiate

    D_B=b*(m-1-b)-s^2*psi'(s)-s^2*psi'(u_B).

The first term decreases strictly (b'>0 and m-1-2b<=-1). The second subtracted function increases strictly by its termwise series s^2/(s+n)^2. The third subtracted function has derivative at the zero

    2*s*sum_(n>=0)(u_B+n-s)/(u_B+n)^3 > 0.

The termwise differentiations are justified by locally uniform convergence on positive compact domains. Thus D_B'<0 at every zero; continuity and the signs at the two ends imply exactly one zero, with the asserted sign change. Since the sign of R'_B is the sign of D_B, s_B is the unique base maximizer. In particular D_B(s)>=0 implies s<=s_B. This dominates every upper-mean interior maximizing point. Endpoint maximizing points s=1 are trivially dominated as well.

Applying the two cases to the earliest and latest maximizers separately proves the reduction.

## 3. Compact parameter range and exact variational form

A119's upper cutoff follows immediately from s*q_P(s)<m and R_P(1)>=r1: for s>=L_m, R_P(s)<r1, so a maximum is before L_m. On Q_A the exact identity

    F=s^2*q' = m*(m-1)*s^m/Q_A(s) - (s*q)^2

gives F<=m*(m-1)*s^(m-1)/A when A>0. If A>=M_m and 1<=s<=L_m then F<=s, so q'<=1/s<psi'(s), and R'_Q<0. Thus its only maximizer is 1 and A>M_m is unnecessary. The compact graph of the argmax correspondence on [0,M_m]x[1,L_m] is closed by joint continuity; projecting onto s proves the maximum in C_m^+ is attained. The earliest supremum is written as a supremum, not assumed attained.

An equivalent single-level threshold parameterization, useful for rigorous numerical optimization: for r>r1 put T_r(s)=s*(psi(s)+psi(s+r))>1 and

    F_r(s)=[(m-T_r(s))*s^m-T_r(s)]/[s*(T_r(s)-1)].

Then R_(Q_A)(s)<=r iff A>=F_r(s). For r between the threshold of Q_(M_m) and that of Q_0, the unique coefficient with threshold r is A=max_(1<=s<=L_m) F_r(s), and the maximizing s are exactly the maximizers of F_r. The uniqueness of the coefficient follows from strict pointwise monotonicity of q in A and compactness. This supplies a compact scalar parameterization of the finite-degree radius; no claim that the resulting transcendental maximizers are elementary.

## 4. Formal support and scope

[GammaLocalization108.lean](../sims/GammaLocalization108.lean), exact blob 42e659d49c7e042b6bbda651d766b1284a937463, imports the locally checked GammaEnvelope108.lean. Seven named rational algebra declarations pass Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker exits zero. Each prints only propext, Classical.choice, Quot.sound. These cover the matching fixed-mean curvature comparison, upper-mean loss, derivative-sign comparison, strict coefficient order, matching equation, crossover and large-coefficient cutoff. The analytic matching and trigamma arguments are handwritten, not a fully formalized real-analysis theorem. Independent proof review and companion-specific priority remain pending. The original verified count is unchanged.
