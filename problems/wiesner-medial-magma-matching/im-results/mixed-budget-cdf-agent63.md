# A stronger collapse-class bound: joint cap and convex row-shape envelope

Agent63, issue #4313, 2026-12-10. This strengthens the earlier [mixed-budget row-shape theorem](mixed-budget-row-shape-agent63.md), checkpoint 572fc5eff3b59b51b4d59149a508a84c72f38d2e, proof blob 7b0b8b91b2db78689ce5ffdf7bb68c2ce2da92c6. Author-level companion, not an independently reviewed original solution.

**Theorem.** For every sequence of finite commutative image-square-collapse magmas with n tending to infinity,

    liminf R^3/n^2 > 139/20 = 6.95.

Here R is the unexcluded histogram overlap maximum; r=R-1 in the original matching statement. The restriction B*B={star} is essential to the proof. The general-medial bound >211/50 remains separately scoped.

We retain all notation and the proved joint limiting row law of the predecessor. In particular along a bounded-ratio subsequence D=lim R^3/n^2, alpha=lim m/R in (0,1], x=sqrt(alpha D)>=2, N=n-m~n, N/R^2->0. For the limiting joint row law Lambda on (nu,lambda), put h=sup supp(nu). There is no atom of nu at zero almost surely. We have

    h + E(nu)/x^2 + alpha lambda^2 <= 1,
    lambda_bar >= L=max(0,1-(1-alpha)x),
    E(nu)=double integral 1/max(v,w) dnu(v)dnu(w).

The mixed heavy-set intersection charges AA row pairs by (1) of the predecessor. Write P(t)=nu_bar([0,t]).

## 1. Two-shared-colour local cap (new)

For Lambda-almost every (nu,lambda),

    2h+alpha lambda^2 <=1.                                    (1)

Proof: fix a support point with no atom at zero and t<h. A sufficiently small open neighbourhood has a positive uniform lower bound on the mass of counts >tR and lambda_a>lambda-epsilon. Choose a positive-density set U of such rows, removing the at most m exceptional rows with any H_a(z)>R. Write b=|U|=Omega(N). Each selected row has at least cN/R distinct high colours for a fixed c>0. For z!=w, let d_zw count selected rows high at both colours. Then

    sum d_zw >= b*(cN/R)*(cN/R-1),
    sum d_zw^2 >= (sum d_zw)^2/[m(m-1)] = Omega(b^2),
    sum d_zw <= b*(N/(tR))^2 = o(b^2).

The middle estimate uses N^2/(mR^2)->1/x^2; the last uses N/R^2->0. For each ordered colour pair, the corresponding selected rows spend at least 2tR of each pair's AA overlap on those colours. Their mixed heavy intersections have summed ordered overlap at least m*(lambda-epsilon)_+^2*d_zw^2-m*d_zw by Cauchy. Summing the pair budget over all ordered colour pairs gives

    (1-2t)R sum d_zw(d_zw-1)
      >= m*(lambda-epsilon)_+^2 sum d_zw^2 - m sum d_zw.

The formula is valid even when 1-2t is negative: any group of at least two rows would then contradict the original pair budget. Divide by R sum d_zw^2 and take the limit; then epsilon down to zero and t up to h yield (1). In particular all limiting row laws are supported in [0,1/2]. Unlike the earlier one-shared-colour row-energy bound, (1) charges two common high colours via colour-pair incidence moments without requiring a single group of Omega(R) rows.

## 2. Convex integrated CDF envelope (new)

For a fixed row shape, let p_t=nu([0,t]). Layer integration gives

    E(nu)=1/h + integral_0^h p_t^2/t^2 dt.

Indeed for s=max(v,w)<=h, 1/s=1/h+integral_s^h t^(-2)dt. Let q_t=Pr_Lambda(h<=t). On h<=t we have p_t=1, and conditional Jensen gives

    E_Lambda[1_{h>t} p_t^2] >= (P(t)-q_t)^2/(1-q_t),

with the value zero for q_t=P(t)=1. Meanwhile, h+1/(hx^2)-2/x is nonnegative, and if h<=1/x it equals the integral from h to 1/x of 1/(x^2 t^2)-1. Averaging the row law and dropping nonnegative terms above 1/x therefore yields

    1 >= alpha L^2 + 2/x + integral_0^(1/x) Phi(x*t,P(t)) dt,   (2)

where for 0<z<=1,

    Phi(z,p)=min_{0<=q<=p} [(z^(-2)-1)q+z^(-2)(p-q)^2/(1-q)].

Writing a=z^(-2) and r=1-q reduces the minimized expression to a(2p-1)-1+r+a(1-p)^2/r. The constrained minimizer is r=min(1,(1-p)/z); if p=1 use the continuous endpoint. Hence

    Phi(z,p) = p^2/z^2                             if p<=1-z,
             = (2p-1)/z^2-1+2(1-p)/z              otherwise.

Define Phi(z,p)=0 for z>=1. For fixed z it is convex and nondecreasing in p on [0,1] (the derivatives match at 1-z); for fixed p it is nonincreasing in z, by the original minimization since both terms have nonnegative coefficient of z^(-2). This strengthens the predecessor's separate-pair envelope (z^(-2)-1)p^2: it retains the common row maximum h, and is exact for the pointwise relaxation over q.

## 3. Scalar coverage tests, self-contained finite correspondence

We use only scalar degree-adapted threshold coverage, not A10/A21's more elaborate matrix certificates. For a finite nondecreasing step score g:[0,1]->[0,1], zero below a positive threshold, suppose for all tuples u_z>=0 with sum u_z<=1 the quantities

    S=sum_z g(u_z), Q=sum_z g(u_z)^2, M=max_z g(u_z)

satisfy S^2-Q<=C(S-M). Then the limiting AA barycentre obeys

    integral g dnu_bar <= 1/2+C/8.                            (3)

Here is a direct proof in our AA setting, extending Section 4 of the predecessor and the general A15 degree-adapted method. Write g(u)=sum_t w_t 1_{u>t}, nonnegative weights of sum 1. For each colour/threshold feature i=(z,t) let d_i count rows high at that feature, w_i=w_t. Retain colours with d_(z,t_min)<=KR. For ordered distinct AA rows a,a' let u_z=min(H_a(z),H_a'(z))/R. Their sum <=1. Define S,Q,M on retained colours; let

    U=N^(-2) sum_i w_i d_i^2,
    I=N^2 U/R,
    k_a=sum_{i high in a} w_i d_i/R.

For i,j of distinct colours, let d_ij count rows high at both features. Then

    sum_{i,j distinct colours} w_i w_j (d_i/R)(d_j/R)d_ij
      =sum_a [k_a^2 - sum_z (sum_{i of z high in a}w_i d_i/R)^2]
      >= I^2/N-KI.

Cauchy with the nonnegative weights w_i w_j and
sum w_i w_j (d_i d_j/R^2)^2<= (N^2 U/R^2)^2 proves
N^(-2)sum w_i w_j d_ij^2 >=(U-KR/N)_+^2. The normalized diagonal subtraction sum w_i w_j d_ij/N^2 is O(N/R^2)=o(1): each row has at most N/(t_min R) high colours. Consequently the normalized pair mean of S^2-Q is >=(U-KR/N)_+^2-o(1), and the mean of S is <=U. The mean of M is therefore <=C/4+o(1) for fixed K, by maximizing U-(U-KR/N)_+^2/C over U>=0.

For an actual retained-colour AA cell, its two endpoint scores sum to <=1+M. Discarded colours cause an error only when both endpoint scores are positive. As in the predecessor, with d_z=d_(z,t_min), at most floor(1/t_min) common high colours per distinct row pair gives sum d_z^2=O(N^2); the number of such discarded actual cells is <=R sum_{d_z>KR}d_z+mN=O(N^2/K)+o(N^2). Diagonal cells are negligible. By symmetry, averaging both endpoints and then taking n->infinity followed by K->infinity gives (3). Strict thresholds make g lower semicontinuous, so the upper bound passes to the weak limit. No assumption of equal row shape or uniform degrees is used.

For each of our fifteen tests, let integer thresholds t_j/192 and increments w_j/192 be specified in the checker. Put b_r=rhs_r/1536 and C_r=(rhs_r-768)/192. In a pair tuple, a positive reward at level j requires u>t_j/192, so the counts a_j at the respective levels obey sum_j a_j t_j<=191. The cumulative reward numerators are v_j=sum_{l<=j}w_l. The integer test

    (sum a_j v_j)^2-sum a_j v_j^2
       <= (rhs_r-768)*(sum a_j v_j-max_{a_j>0}v_j)

is exactly the needed pair inequality after division by 192^2. Enumerating all nonnegative integer count vectors of cost <=191 checks all possibilities, including zero and single-colour tuples. The standalone checker covers 259 admissible profiles and verifies all fifteen tests, including their threshold/weight assumptions. Thus integral g_r dnu_bar <=b_r.

## 4. Exact finite convex separation for D<=139/20

Let d=139/20. If D<=d, alpha>=a=x^2/d. On x>=2, l(x)=1-x+x^3/d is positive and increasing (l(2)=8/d-1>0, derivative 3x^2/d-1>0). The mixed term in (2) is >=a*l(x)^2. Write

    B(x)=a*l(x)^2+2/x.

B is convex on [2,infinity): a and l are nonnegative increasing convex functions, as is l^2, and their product has nonnegative second derivative; 2/x is convex. In particular on an interval centered at c of half-width delta,

    B(x)>=B(c)-delta*|B'(c)|.                                 (4)

The exact endpoint test B(226/100)>1 and B'(226/100)>0 rules out x>=2.26 without any integral contribution. Partition [2,2.26] into 104 intervals, k=0,...,103, upper endpoint b=(801+k)/400, midpoint c=(1601+2k)/800, delta=1/800.

By (1), bin the barycentre into p_j=nu_bar(((j-1)/768,j/768]) for j=1,...,384, sum p_j=1. There is no atom at 0. Thresholds t/192 fall on the bin boundaries, so all coverage inequalities are exactly linear: sum_j p_j G_rj<=rhs_r/1536 where G_rj=(sum_{4t<j} w)/192. On each interval x<=b, monotonicity of Phi in both arguments gives the lower Riemann sum

    integral_0^(1/x) Phi(x*t,P(t))dt
       >= (1/768) sum_{j=1}^384 Phi(b*j/768, sum_{l<j}p_l).

For a reference probability vector (integer MASS in the checker, denominator 100000), put p0_j=sum_{l<j} reference_l. At z=b*j/768 the tangent at p0 has intercept eta and slope gamma:

    eta=-p0^2/z^2, gamma=2*p0/z^2              if p0<=1-z,
    eta=-(1/z-1)^2, gamma=2/z^2-2/z            otherwise,

both zero for z>=1. Convexity ensures Phi(z,p)>=eta+gamma*p. Let I_j=floor(S0 eta), V_j=floor(S0 gamma), S0=10^9. Both floors preserve the bound because p>=0. Hence the integral is >=

    [sum I_j + sum_l p_l sum_{j>l} V_j]/(S0*768).

Add any nonnegative multipliers mu_r to the linear constraints: if raw integers M_r represent multipliers in the numerator units S0*768, the last expression is at least

    J = [1536 sum I_j
         + min_l(1536 sum_{j>l}V_j+8 sum_r M_r*coeff_rl)
         - sum_r M_r*rhs_r]/(1536*S0*768),

where coeff_rl=192 G_rl. This follows by adding sum_r M_r sum_l p_l G_rl to the linear cost, taking its minimum over bins, and subtracting the upper bounds on those constraints. The seven stored multiplier vectors use raw M_r=100000*MULT_r; choose them by the short interval schedule in the checker. All multipliers are nonnegative, so there is no optimization assumption in this certificate.

For each of the 104 intervals the standalone exact integer/rational checker verifies

    B(c)-|B'(c)|/800+max(0,J)>1.

Its minimum certified margin is
6583642261777415511595077833/169931521761969438720000000000000
> 19/500000. This is a finite rational check, not a floating-point tolerance. Together with (2) and (4) it excludes every D<=139/20 and proves the theorem.

## 5. Reproduction and limits

Run `python3 sims/verify_mixed_cdf63.py` from the problem directory; only the standard library is needed. It checks all integer threshold tuples, reference mass, nonnegative multipliers, all 104 interval inequalities, and the endpoint. PASS locally, 259 admissible profiles. Numerical optimization was used only to discover the reference and multipliers, not in the proof or replay.

[Lean arithmetic](../sims/MedialMixedCDF63.lean) compiled locally with Lean 4.36.0-rc2: all 30 named declarations passed via `decide +kernel`; row checks, reference mass, and multiplier nonnegativity are axiom-free; the endpoint and 26 four-interval batches use only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `native_decide`. The earlier 6.81 proof also remains independently checkable. The two-shared-colour cap and convex envelope are new structural constraints, while the 15 scalar tests use the prior A15/A21 type of coverage. The analytic bridges are not end-to-end Lean-formalized. No transfer to arbitrary medial magmas or novelty/priority claim for the original MO problem is made. Independent review requested; exact coefficient and minimum order remain open.
