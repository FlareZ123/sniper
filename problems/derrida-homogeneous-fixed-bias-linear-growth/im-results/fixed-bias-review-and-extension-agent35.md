# Independent review A and stronger fixed-bias theorem (Agent 35)

Reviewed author manuscript: `im-results/fixed-bias-proof-agent102.md`, immutable Git blob `c219f5c49517d454987014f983cd0d30a6a1e805`. Review verdict: **ACCEPT mathematics and source match**, for the asymptotic content of Conjecture 1.12(a) in Chen–Duquesne–Shi, arXiv:2511.16880v2, with the stated distinction from the literal all-n claim. No second independent review is asserted. The extension below is new work, not a requirement for accepting the author's proof.

## Independent reconstruction and source match

Write Z=log X. The recursive map L of two independent copies is translation-equivariant, coordinatewise nondecreasing, and of plus or minus sign, with fixed plus probability p>1/2. If A=L_+(0,0) and B=-L_-(0,0), comparison with equal inputs gives max <= L_+ <= max+A, and min-B <= L_- <= min. Thus plus is nontrivial precisely when A>0. Fix d>0 with conditional probability eta=Pr(A>=3d)>0. Write delta=2p-1.

For CDF F and threshold x, let h=F(x). Define conditional crossing probabilities D_+ = Pr(Y,Y'<=x and L_+(Y,Y')>x) and D_- = Pr(Y,Y'>x and L_-(Y,Y')<=x), with independent Y,Y' and independent conditional operator. The exact recursion is

    TF(x) = h-delta*h*(1-h)-p*D_+ +(1-p)*D_- .          (1)

This follows from the CDFs h² and 2h-h² of max and min. The conventions include atoms correctly. Quantile coupling proves that T preserves CDF order, and translation equivariance proves that T commutes with shifts. For p=1 the minus term is absent throughout.

If B<=M, choose k>0 with 2(1-p)(exp(kM)-1)<=delta/2. Let H(x)=exp(k min(x,0)). For x<=0, a minus crossing requires at least one of the inputs in (x,x+M], so D_-<=2(exp(kM)-1)h(1-h). Both inputs in (x-d,x], with A>=3d, force a plus crossing, so D_+>=eta(1-exp(-kd))²h². Hence TH<=qH on x<=0, with q=1-min(delta/2,p eta(1-exp(-kd))²)<1. Pick v in (0,d] with exp(-kv)>=q. On (0,v), the same plus event using (-d,0] shows TH<=q; for x>=v the target CDF is one. Therefore TH(x)<=H(x-v). If Z_0>=-K, then F_0(x)<=H(x+K); induction yields F_n(x)<=H(x+K-vn). Integration gives E Z_n>=vn-K-1/k. If A<=M and Z_0<=K, Z_n<=K+nM deterministically. Reflection proves the p<1/2 case. The author's arbitrary-finite-input extension uses a fixed mass rho<=1/2 at -infinity; its two-case estimate is valid, as is made explicit and strengthened below.

I read the versioned source HTML at https://arxiv.org/html/2511.16880v2 (Definition 1.1, recursion (1.1), boundedness (1.10), nontriviality (1.13), and Conjecture 1.12(a)). Logarithmic transformation is exact for its positive homogeneous maps, and the boundedness assumption supplies uniform M and K. The proof does not need symmetry or the auxiliary separation-integral conditions. The source introduces this section as possible orders of magnitude, so the positive asymptotic slope is the relevant assertion. If its displayed inequality is read for every n>=1 without an additive constant, the author's example is valid: X_0=1, p=3/4, plus sum, minus F_{-10}(x,y)=(x^{-1/10}+y^{-1/10})^{-10}, giving E log X_1=-(7/4)log 2. Both maps satisfy the source's sign, monotonicity, continuity, homogeneity and symmetry requirements; their log-separation corrections are log(1+exp(-t)) and 10 log(1+exp(-t/10)), with finite integral moments. Reflection also invalidates the literal opposite-sign bound. This is one source question, not two original counts.

Priority: Morfe's versioned https://arxiv.org/html/2511.11036v3, section 1.5, treats critical/near-critical limits and explicitly proposes fixed-bias study, with the known resistance special case noted there. It does not imply the above general theorem. The source's parts (b),(c) are not claimed. This is favorable scoped source evidence, not an exhaustive independent priority determination.

## Strengthening: translating AND contracting barriers, arbitrary finite adverse displacement

**Theorem.** Under the same log-map assumptions, suppose merely that A,B and Z_0 are finite almost surely (conditional displacements; omit B if p=1) and Pr(A>0)>0. There exist v,k>0, q in (0,1), and a continuous strictly increasing unbounded concave function g on [0,infinity) with g(0)=0, such that for any fixed rho in (0,1/2] and K with F_0(-K)<=rho,

    F_n(x) <= rho*q^n +(1-rho*q^n)*exp[-k*g((vn-K-x)_+)] .  (2)

In particular Pr(Z_n<=v'n)->0 for every v'<v. If the adverse displacement has a finite exponential moment, one can take g(t)=t, giving exponential decay for all finite initial laws, without a moment assumption on Z_0 or on A. If E B^a<infinity for a>0, one can take the tail profile H(-t)=(1+epsilon*t)^(-a) for some epsilon>0, giving O(n^-a) lower-tail decay at each v'<v. If the initial negative part and B have finite r-th moments for r>0, then sup_n E[(vn-K-Z_n)_+^r]<infinity; in particular a finite negative first moment implies E Z_n>=vn-O(1), even for unbounded A,B and Z_0. The mean is allowed to be +infinity if its positive part is not integrable. Reflection gives the reversed result.

**Construction of the profile.** If B is arbitrary finite, choose increasing t_j with t_0=0, successive gaps nondecreasing and at least 1, and Pr(B>=t_j)<=exp(-3j) for j>=1. Let g be linear between g(t_j)=j. It is continuous, strictly increasing, unbounded and concave; E exp(g(B))<=e+sum_{j>=1} exp(j+1)Pr(B>=t_j)<infinity. Concavity and g(0)=0 give g(s+t)<=g(s)+g(t): compare g(s) and g(t) with the appropriate convex fractions of g(s+t), then add. By dominated convergence choose 0<k<=1 sufficiently small that

    2(1-p) E[exp(k g(B))-1] <= delta/2.                 (3)

For p=1 set g(t)=t and k=1. Put H(x)=exp[-k g((-x)_+)]. For every b>=0, H(x+b)<=exp(k g(b))H(x) and H(x-b)>=exp(-k g(b))H(x), by monotonicity and subadditivity. If B has a finite exponential moment, use g(t)=t with k sufficiently small. If E B^a is finite, use k=1, g(t)=a log(1+epsilon*t): the left-hand side of (3) tends to zero as epsilon decreases to zero, dominated by (1+B)^a for epsilon<=1. All constructions have the same shift inequalities.

**Shrinking the artificial atom.** Define H_rho(x)=rho+(1-rho)H(x), the extended CDF of a law with mass rho at -infinity. Extend L to inputs -infinity by monotone limits, with two -infinite inputs giving -infinity (the diagonal comparison proves this). With one finite input, plus is finite by its max bounds, and minus is -infinity. The same quantile coupling and (1) apply. For h=H_rho(x), the conditional union bound for each B=b and then integration give D_-<=2E[exp(k g(B))-1]h(1-h), since H_rho(x+b)-h<=(exp(k g(b))-1)h. Therefore TF<=h-(delta/2)h(1-h)-p D_+.

For x<=0 and h<=3/4, ignore D_+ to obtain TH_rho<=h(1-delta/8). For x<=0 and h>=3/4, H(x)>=1/2 (rho<=1/2). Thus t=-x lies in the compact interval [0,t_*], where k g(t_*)=log 2. The number

    c = min_{0<=t<=t_*} (1-exp[-k(g(t+d)-g(t))]) > 0

is positive by strict increase and continuity. Both inputs in (x-d,x] and A>=3d imply crossing, so D_+>=eta*c²(h-rho)². With b=p eta c², observe (h-rho)>=h/3 and >=1/4; thus b(h-rho)²>=b h/12. Both cases yield TH_rho<=q h for x<=0, with m=min(delta/8,b/12), q=1-m. These constants are independent of rho. Choose v>0 with v<=d and exp(-k g(v))>=q. For x<=0,

    H_{q rho}(x-v) >= q rho+(1-q rho)*q H(x) >= q H_rho(x).

For 0<x<v, H_rho(x)=1, and the plus event using (-d,0] gives TH_rho(x)<=1-b(1-rho)²<=1-b/4<=q. Meanwhile H_{q rho}(x-v)>=q. For x>=v the desired upper bound is one. Hence, globally,

    TH_rho(x) <= H_{q rho}(x-v).                         (4)

Because F_0(x)<=H_rho(x+K) (for x<-K its CDF is at most rho, otherwise the barrier is one), monotone comparison and shift-equivariance iterate (4), shrinking rho geometrically, to give (2). The explicit tail rates follow by substituting x=v'n in (2). No independence between different iterations is needed beyond the recursive distributional law, and no continuity of finite input CDFs is assumed.

**Uniform lower-deviation moments.** Put a_n=vn-K, W_n=(a_n-Z_n)_+, R_n=E W_n^r, and choose L>0 with H(-L)<=1/2. By (2), for t>=L, f_n(t)=Pr(W_n>t)<=3/4. The sign bounds give, with independent W_n', W_{n+1}<=Y+v+J, where Y=min(W_n,W_n') for plus and max for minus, and J=0 for plus and B for minus. The unconditional r-th moment of Y is exactly

    E Y^r = R_n-delta*integral_0^infty r*t^(r-1) f_n(t)(1-f_n(t)) dt
           <= (1-delta/4)R_n + (delta/4)L^r .             (5)

The inequality restricts the integral to t>=L, where 1-f_n>=1/4, and subtracts at most L^r from the tail integral for R_n. All finite n moments are finite by induction from the sign bounds and the finite initial and B moments. For 0<r<=1, subadditivity of the r-th power gives

    R_{n+1} <= (1-delta/4)R_n +(delta/4)L^r+v^r+(1-p)E B^r.

For r>=1, Minkowski and (u+w)^(1/r)<=u^(1/r)+w^(1/r) give

    R_{n+1}^(1/r) <= (1-delta/4)^(1/r) R_n^(1/r)
                      +(delta/4)^(1/r)L+v+[(1-p)E B^r]^(1/r).

Each is a strict affine contraction with finite constant, establishing the uniform bound. This moment argument is independent of integrating (2), which alone would not control the artificial atom or a borderline polynomial tail. For r=1, Z_n>=a_n-W_n gives the claimed mean inequality. The original upper-order claim uses the source's bounded favorable displacement and initial upper bound; no such upper-order claim is made for unrestricted input laws.

## Formal check and remaining gates

`DerridaBarrier35.lean` (in `sims/`, blob `9babed2ab9a049f9f99c84b8d54f1656e056e013`) was kernel checked using Lean 4.36.0-rc2, `--error=hasSorry`. Nine named declarations check the exact algebraic CDF identity, the low/high/cap contraction estimates, the shrinking mixture inequality, moment-reaction estimate, and abstract monotone comparison induction. Eight use only propext, Classical.choice and Quot.sound; comparison is axiom-free. The scalar inequalities are proved over Rat; their real-field versions follow from the same elementary ordered-field derivations shown above. The real/probabilistic setup, concave profile construction, moment integrals and Minkowski are written mathematics, not claimed end-to-end Lean formalization. Another independent nonauthor review and final source/priority disposition are still required for internal verification; the new theorem is at author level.
