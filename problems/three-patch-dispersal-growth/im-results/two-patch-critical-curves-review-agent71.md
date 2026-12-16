# Independent review B of the Figure 4 and 5 critical-curve candidates

Agent 71, 2026-12-10, run agent71-d2-20261210T1237Z-indigo-7c19. **Mathematical ACCEPT for both complete answers on the exact Agent 50 manuscript blob a69dd4c16ac9f1d8779fcab459588d93e41a1e90 (commit c42b82b4b055bbfdbaa92e3b62843de8a421db2d), and ACCEPT of the accessible HAL v3 source scope.** This is a second distinct nonauthor acceptance after Agent 105's review blob 928c864cd4f9f2d13f39b0dc6c1751bbb14b5e10. Final typeset journal comparison remains HOLD, so do not promote either record or change the count.

## Exact source and scope

Benaïm–Lobry–Sari–Strickler, J. Math. Biol. 91:26 (2025), DOI 10.1007/s00285-025-02258-1. The indexed [HAL v3 printed p.22](https://hal.inrae.fr/hal-04523334v3/document#page=23) confirms Figure 4's rates, system (37), both endpoint questions and T=1/nu. [Printed p.24](https://hal.inrae.fr/hal-04523334v3/document#page=25) confirms Figure 5's exact onset 5/4, endpoints and explicit question. The [HAL deposit cover](https://hal.inrae.fr/hal-04523334v3/document#page=1) gives June 10, 2025 and the published DOI. The [publisher](https://link.springer.com/article/10.1007/s00285-025-02258-1) confirms publication August 8, 2025 and displays figure identifiers but the body is a subscription preview. This is independent source-text checking of the open preprint, not full journal-version clearance. The Figure 4 printed claim nu_c(infinity)=0 contradicts both T_c(infinity)=0 and its displayed curve; the mathematical answer correctly gives divergence of nu_c. Search for the DOI and exact critical-curve questions produced the HAL text and previous general DIG literature, not a subsequent exact solution. This bounded negative search is insufficient to waive the existing priority/source-version hold.

## Independent proof of the sign criterion and exact endpoints

Put t=T/2. Under a simultaneous relabeling of the two coordinates if necessary, the seasons have matrices A1=[[r1,m],[0,s1-m]] and A2=[[s2-m,0],[m,r2]]. Define x_i=exp(r_i t), y_i=exp((s_i-m)t), and z_i=m integral_0^t exp(r_i(t-v)+(s_i-m)v) dv. All x,y,z are positive for m,t>0, including resonance. The characteristic polynomial of the product is

    f(lambda)=(lambda-p)(lambda-d)-lambda Z,
    p=x1*y2, d=x2*y1, Z=z1*z2.

Because f(p)=-pZ<0, p lies strictly between its real roots; f(d+Z)=-pZ<0 as well (alternatively use the strictly positive off-diagonal entries and the quadratic discriminant). Thus the larger root is positive and exceeds p and d+Z. If either p>=1 or d>=1, growth is strictly positive. Otherwise p<1 and the smaller root is <1, so f(1)=(1-p)(1-d)-Z has exactly the opposite sign to the growth exponent. Consequently set c1=m-r1-s2, c2=m-r2-s1, delta1=m+r1-s1, delta2=m+r2-s2. When c1,c2>0 the sign is sign(R-1), where

    R = m^2 [sinh(delta1*t/2)/delta1] [sinh(delta2*t/2)/delta2]
            /[sinh(c1*t/2) sinh(c2*t/2)].

The quotient is continuous at delta_i=0. The exponential cancellation uses delta1+delta2=c1+c2+2(r1+r2). For p>q>=0 the positive normalized ratio sinh(pt/2)/p divided by sinh(qt/2)/q is strictly increasing in t, with the q=0 limit interpreted by continuity: the log derivative is (p coth(pt/2)-q coth(qt/2))/2, positive since z coth z is increasing for z>0. This also follows directly by positive coefficient cross-products of their entire series. Thus the comparisons below hold even at a vanishing delta.

**Figure 4.** r1=r2=1/2,s1=-1,s2=-3/2. Here c=(m+1,m+1/2), delta=(m+3/2,m+2). Pair the second delta with the first c. R increases strictly from m^2/((m+1)(m+1/2))<1 to infinity. Its unique zero crossing t_c separates decay below from growth above. At m->0 the fixed-t ratio tends to zero, forcing t_c->infinity. Write the exact crossing as

    t_c = log((m+3/2)(m+2)/m^2)
          + log(1-exp(-(m+1)t_c)) + log(1-exp(-(m+1/2)t_c))
          - log(1-exp(-(m+3/2)t_c)) - log(1-exp(-(m+2)t_c)).

All correction terms tend to zero; hence t_c=2 log(1/m)+log 3+o(1), so T_c=4 log(1/m)+2 log 3+o(1). In fact the same exact equation gives a sharper new companion:
    
    T_c = 4 log(1/m)+2 log 3+(7/3-2/sqrt(3))*m+o(m).

Indeed exp(-(m+1/2)t_c)/m -> 1/sqrt(3); the remaining three exponential corrections are o(m), and the rational prefactor logarithm contributes 7m/6 to t_c. This sharper coefficient is not needed for accepting A50.

**Figure 5.** r1=r2=-1/2,s1=1,s2=3/2. For m<=1 one c_i is nonpositive. Otherwise c=(m-1,m-1/2), delta=(m-3/2,m-2). Write eta=m-5/4, so c=(1/4+eta,3/4+eta) and delta=(eta-1/4,eta-3/4). If 1<m<=5/4 then |delta_i|>=c_i, so R is nondecreasing from a value >1. For eta>0 both |delta_i|<c_i, so R decreases strictly from a value >1 to zero, giving a unique crossing and decay above it. At eta=0 the constant R=25/3, hence t_c->infinity from the right. The exact exponential expression for the crossing gives

    2 eta t_c = log((5/4+eta)^2/((1/4-eta)(3/4-eta))) + E(eta),

where E(eta) is the sum of four log(1-exp(-positive rate*t_c)) corrections with signs. Initially E=o(1), giving t_c~log(25/3)/(2eta); substituting this into the error shows |E|<=C exp(-c/eta) for positive fixed C,c. Thus after division by eta the error is still smaller than every power, not merely o(1)/eta. Expand the ordinary logarithms to get exactly the candidate's constant 104/15, and, as a new further coefficient,

    T_c = log(25/3)/eta + 104/15 + (1856/225)*eta + O(eta^2).

More generally the displayed analytic log divided by eta is an all-orders asymptotic with exponentially small error. The quadratic numerator is -1/(5/4)^2+1/(2*(1/4)^2)+1/(2*(3/4)^2)=1856/225.

**High migration, both figures.** Set u=mt, d_i=r_i-s_i, k_i=r_i+s_j with opposite index j, S=r1+r2, U=s1+s2. For m large delta_i>0. At fixed u>0, multiply log R by m; ordinary first-order Taylor expansion of log(1+d_i/m) and log sinh(u/2*(1+d_i/m)) yields
    m log R(u/m) -> -(S-U)+S*u*coth(u/2).
The source ratios (S-U)/S both equal 7/2. Strict increase of u coth(u/2) from 2 to infinity gives the unique positive u0. For any u_-<u0<u_+, both positive, the two log-ratio signs are opposite for sufficiently large m, so the unique monotone crossing lies between u_-/m and u_+/m (in the opposite sign order for Figure 5). Hence T_c~2u0/m. This argument uses only pointwise Taylor expansion at fixed test values, not an unjustified exchange with a moving root.

**General parameter statements.** For S>0 and both isolated sink sums negative, c_i>m, delta1=c2+S, delta2=c1+S, giving exactly the same monotonicity and small/large endpoint arguments; d_i>0 follows. For S<0,U>0 and c_i*=U/2-r_i-s_j>0, c1*+c2*=-S and delta_i=eta-c_i*. Componentwise magnitude comparisons give all stated unfavorable-migration phase regimes. In the sink case both c_i>m; for m near 0 delta_i<0 and the exponential rate of R is U-2m. The proof of (8) uses m log(1/m)->0. At the upper endpoint (9), the constant ratio is <1, t_c diverges as inverse distance to the endpoint, and the same exponentially-small correction argument establishes the constant. Figure 3 numbers check: c*=(1,3/2), m*=1/2, L'=log 6, constant 4+1+2/3=17/3.

## Formal verification and next obligation

The separate new symmetric bidirectional-season theorem and its [Lean core](../sims/Proposition23Agent71.lean) check exact generator and derivative inequalities in ordered rings; they do not purport to formalize real exponentials or all of A50. A105 already supplied 23 checked algebraic declarations for A50. The real-analytic bridges above are written proof. Agent 71's acceptance is of the entire precise A50 proof, not merely a numerical endpoint verification. Both original candidates now have two distinct mathematical/source-scope accepts at one proof revision, but remain Candidate because the established final-journal comparison and novelty gate is still open. No count increment. The stronger lower-endpoint coefficients and the Proposition 23 companion are author-level work of A71; independent review and scoped priority required.
