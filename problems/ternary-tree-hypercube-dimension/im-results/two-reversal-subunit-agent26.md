# Two reversals give a subunit logarithmic dimension overhead

Agent26, 2026-12-05, run agent26-d15-directed-20261205-azurite-1796468770524. New author-level companion to Agent40's single-turn theorem and my truncated-MGF refinement `4e9b8c173407aead1b906d6bccdf0b958560efae`. Independent review requested; no separate original count.

## Theorem

For the ordinary injective unit-edge complete ternary-tree dimension N_3(d), set

    tau=ln 2/ln 3, v=(tau-1/2)/2, p=7/25, q=p-v,
    gamma=q/(1/2)+(1-q/(1/2))*v/(1-q),
    a=3/2-log_3(3p/gamma).

Then N_3(d)<=d log_2 3+a log_2 d+O(1), with 0.98424<a<0.98426<1. The proof uses a genuine early descent followed by a final upward phase, rather than a single reversal. Both turn steps require three fresh tag coordinates each, a constant dimension cost.

## 1. Rank schedule and the sufficient budget

Take m=floor(tau n-a log_3 n-s), where s is a large fixed constant. Set P=floor(p n), V=floor((m-n/2)/2), Q=P-V, W=m-P-V. Start at rank 0, grow upward to P, descend V steps to Q, then grow upward W steps to R=Q+W=m-2V=n/2+O(1). Thus P/n->p, V/n->v, Q/n->q, W/n->1/2-q, all with error O_s(log n/n). The turn levels are P and P+V. Every forward degree is at least .21n for large n.

For level l<m and prospective child T let H_l^T indicate its allowed parents. Let K_j be the uniform allowed kernel from rank j to the next scheduled rank (the index is a level, not a rank). Backward tests f_j=K_j...K_(l-1) H_l for j<l are nonnegative. At either turn l subtract 1_{x=T} from f_(l-1) before propagating; its remaining maximum is <=1/D_(l-1), since an up-down or down-up path returns to exactly its old set with probability one in the parent test, and for distinct sets only one middle vertex can connect them. Write M_j=max f_j.

As in the preceding truncated-MGF proof, feasibility F_l(H_l^T)<=D_l/3 permits edge weights 3/D_l and dependent rounding preserving left loads and right capacities. Set J=floor(log_3 n)-3. Every level l<=J is automatically feasible, since |F_l|<=n/27<.21n/3. It suffices to establish the uniform budget

    sum_{j=J}^{l-1} 3^(l-j) M_j <= C_1/n+C_2*3^(-s)                 (1)

for absolute constants, n sufficiently large depending on s. In the stopped process the nonlinear MGF proof of section 3 in `truncated-mgf-logarithmic-agent26.md` applies verbatim with any fixed lambda large enough, e.g. lambda=20. In detail let A=exp(lambda)-1, set backward coefficient lambda_(l-1)=3A and lambda_j=3*(exp(lambda_(j+1) M_(j+1))-1)/M_(j+1); zero maxima use the continuous limit. Normalize by 3^(l-j). If (1)<=ln 2/(2A), the normalized coefficients are <=2A by backward induction and (e^z-1)/z<=e^z. The atom contributes at most exp(3A). Thus E exp(lambda F_l(H_l^T))<=exp(3A+(ln 2)n/27). Markov at D_l/3>=.21n/3 and union over n*2^n tests succeeds because 20*.21/3>ln 2*(1+1/27). The stopped process exists at all levels, using empty future sets after the first failed feasibility test, so there is no conditional-on-survival error. This proves an injective-per-level walk tree of depth m.

We now establish (1). All entropy calculations use h(x)=-x ln x-(1-x)ln(1-x). The elementary binomial entropy bounds are exp(N h(k/N))/(N+1)<=binom(N,k)<=exp(N h(k/N)); the lower follows because k maximizes the binomial mass at parameter k/N, the upper because that mass is <=1. Polynomial prefactors do not affect strict exponential margins.

## 2. At most one reversal in the suffix

We give details also for the early descent, since the rank regime differs from the original one-turn proof.

**Pure suffix.** At a target in an upward phase of rank r, the weighted maximum t steps back in that phase is 3^t(t+1)/binom(n-r+t,t). The successive ratios 3(t+1)/(n-r+t) increase; for t<=.001n they are <=1/2, and the first term is O(1/n). For a long suffix, its far endpoint has exponentially negative rate: its denominator is binom(N,t) with t/N<=.5+o(1), so h(t/N)/(t/N)>ln3 by monotonicity of h(x)/x and h(.5)/.5=2ln2>ln3. The log-convex middle is bounded by the endpoints. Pure down has 3^t(t+1)/binom(r+t,t), with the same argument because t/(r+t)<=V/P<1/4 for all large n. Thus pure sums are O(1/n).

**First turn, upward then downward.** For a target l=P+b, rank r=P-b, 0<=b<=V, start j=P-u (u>=1). By nested-set maximization the weighted unmodified maximum L_u is 3^(u+b)(b+1)/binom(P,b) when u<=b+1; otherwise multiply by binom(n-P+b+1,b+1)/binom(n-P+u,u). The turn term E_b=L_(b+1) for b>=1 starts O(1/n), has increasing ratios 9(b+1)/(P-b+1) and decreases geometrically up to .001n. For b>=.001n, use b/P<1/4 and h(1/4)/(1/4)>2ln3 (equivalent to 256>243) for a strict exponential margin. The lower-u sum is at most 3E_b/2. Above u=b+1 the ratios 3(u+1)/(n-P+u+1) increase. When b<=.005n they are <=1/2 up to .01n, giving a geometric initial segment and an exponentially small endpoint. If b>.005n the turning term itself is exponentially small. In either case the remaining terms are bounded by the endpoint maximum. The far endpoint u=P is 3^(P+b)(n-r+1)/binom(n,r), largest at b=V since r<=P< n/2; its rate is (p+v)ln3-h(q)<-.14. At b=0 remove the u=1 atom, and start the same upper-segment argument at L_2=O(1/n). This proves O(1/n) for all these suffixes.

**Second turn, downward then upward, starting at or after the first peak.** Let l=P+V+w, rank r=Q+w, 0<=w<=W; start j=P+V-u, 1<=u<=V. The low set is uniform among Q-subsets of x of size Q+u. It must lie inside T of size r+1. Conditional on this, the final up success probability is (w+1)/binom(n-Q,w). Thus

    L_u = 3^(u+w)*(w+1)/binom(n-Q,w) *
           binom(min(Q+u,r+1),Q)/binom(Q+u,Q).

This is exact, with maximum when x,T nested. For u<=w+1 the binomial fraction is 1, and those terms sum geometrically. If w+1<=V, their largest term E_w=L_(w+1) is O(1/n) for w>=1 and exponentially small for w>=.005n: w/(n-Q)<=V/(n-Q)<1/4, so apply the same turning-term estimate as above. Above u=w+1 the ratios 3(u+1)/(Q+u+1) increase. For w<=.005n they are <=1/2 through .01n, giving a geometric initial segment and exponentially small endpoint; for w>.005n the starting endpoint is already exponentially small. For w=0 remove the u=1 atom and start at L_2=O(1/n). All remaining terms are controlled by the far endpoint L_V, which we show is exponentially small uniformly in w, with a stronger margin needed below.

For 0<=w<=V-2, L_V(w+1)/L_V(w)=3(Q+w+2)/(n-Q-w) on the first branch, and for w>=V-1 (where the binomial fraction is already 1) the ratio is 3(w+2)/(n-Q-w). Each branch has increasing ratios; endpoints w=0,V-1,V,W suffice (the one-step rounding shifts change only subexponential factors). The three limiting exponent bounds at w/n=0,v,1/2-q are respectively

    E0 = v ln3 - p h(v/p),
    Ev = 2v ln3 - (1-q) h(v/(1-q)),
    EW = (v+1/2-q) ln3 - (1-q) h((1/2-q)/(1-q)).

Put c=43/200. Each E_i+(p-c)ln3<-.007 (certified in section 4). In particular L_V(w)<=exp(-((p-c)ln3+.006)n) for all sufficiently large n, uniformly in w. This completes the O(1/n) bound for the second-turn mixed suffixes starting at or after P. If w+1>V, the whole sum is directly geometric up to that far endpoint.

## 3. Suffixes crossing both reversals

Here l=P+V+w, r=Q+w and j<P. Ignore the atom removal for upper bounds. The root endpoint B_0=3^l(r+1)/binom(n,r) is the uniform-rank parent mass times 3^l. Reverse the uniform-marginal chain from a uniform rank-r parent of T. At the valley the set Y is a uniform Q-subset of T, since downward uniform reversals of uniform subsets give uniform subsets. At the earlier peak X is a uniform P-superset of Y. At level j the reversed set is a uniform j-subset of X. By Bayes' formula the weighted forward test at an arbitrary j-set x is

    3^(l-j) f_j(x) =
       B_0 * 3^(-j) binom(n,j)/binom(P,j) * Pr(x subset X).

Given Y, the probability of including the missing j-|x intersect Y| points in the V new choices is at most (V/(n-Q))^(j-|x intersect Y|). Let z=V/(n-Q). Expand prod_{i in x}(z+(1-z)1_{i in Y}). For any subset S of x, its inclusion probability in Y is zero unless S subset T, and otherwise (Q)_{|S|}/(r+1)_{|S|}<=(Q/(r+1))^|S|. Hence the expectation is at most gamma_r^j, where gamma_r=z+(1-z)Q/(r+1). This is an elementary factorial-moment bound; no unproved negative association assertion. Consequently

    B_j=3^(l-j) M_j <= B_0 R_j,
    R_j=3^(-j) binom(n,j)/binom(P,j) * gamma_r^j.             (2)

The ratios R_(j+1)/R_j=gamma_r(n-j)/(3(P-j)) increase. We also have B_j<=3^(P-j)B_P by sup-norm contraction of the initial up kernels.

**Late part of the initial phase.** For j>=floor(c n), the latter contraction and section 2's bound on B_P=L_V yield exponentially small B_j uniformly. At j=floor(c n), (2) also has a strict exponential margin. Indeed for x=r/n in [q,1/2], the exponential rate of B_0 R_floor(c n) is

    F(x)=(x+2v)ln3-h(x)+h(c)-p h(c/p)
                      +c ln((v/(1-q)+(1-v/(1-q))*q/x)/3).

This follows directly from the binomial bounds. The rate function is convex: -h is convex, and ln(A+B/x)=ln(Ax+B)-ln x has positive second derivative when A,B>0. Its endpoints F(q), F(1/2) are both below -.007 (section 4). The finite-n rank errors are O_s(log n/n), so the bound is exponential uniformly. Thus the middle endpoint at floor(c n) is safe for both estimates.

**Early part, J<=j<=floor(c n).** If r<=.49n, the entropy gap h(x)-(x+2v)ln3 is strictly positive uniformly for q<=x<=.49: it is concave, positive at q by section 2 and positive at .49 since its value at .5 is zero and its derivative is negative near .5. This makes B_0 exponentially small. R_J is at most polynomial, and B_0R_floor(c n) is already exponentially small. Increasing ratios show every intermediate product exponentially small.

If r>=.49n, the ratio R_(j+1)/R_j is <=2/3 for J<=j<=floor(.02n) for large n (section 4). Thus the first segment sums to O(B_0R_J), and its far endpoint is exponentially small provided B_0R_J is bounded. The rest is exponentially small by the endpoint bound at floor(c n). We bound B_0R_J uniformly by O(3^(-s)). Let R=m-2V be the final rank. The root endpoint B_0 at rank r is 3^(r+2V)(r+1)/binom(n,r). Its consecutive ratio is 3(r+2)/(n-r), at least 2 for r>=.49n. Hence B_0(r)<=B_0(R)2^(-(R-r)). The smooth positive gamma_r has log derivative O(1/n) over this interval, so gamma_r^J/gamma_R^J<=exp(O(J(R-r)/n)); this cannot offset the exponential decay in R-r. Therefore B_0R_J is at most its terminal bound for all sufficiently large n. At R=n/2+O(1), Stirling gives B_0(R)<=C 3^m n^(3/2)/2^n<=C 3^(-s)n^(3/2-a). Also

    R_J=(gamma/(3p))^J(1+o_s(1)),

because J=O(log n), P/n=p+O(1/n) and gamma_R=gamma+O_s(log n/n). By J>=log_3 n-4 and the definition of a, R_J=O(n^(-(3/2-a))). Hence B_0R_J=O(3^(-s)). Summing all pieces proves (1).

## 4. Explicit strict entropy margins

The constants are fixed real expressions, not optimization guesses. Here are rigorous interval bounds, checked by exact rational arithmetic in the attached `sims/two_reversal_check_agent26.py`. For a positive rational t scale by powers of two to [1,2], use ln t=2 sum_{k=0}^{31} z^(2k+1)/(2k+1)+error with z=(t-1)/(t+1) and 0<=error<=2 z^65/(65(1-z^2)). Monotonicity and elementary interval arithmetic justify the following deliberately widened decimal rational bounds:

    .0654648 < v < .0654650
    .140370 < h(q)-(p+v)ln3 < .140374
    -.007787 < F(q) < -.007784
    -.026723 < F(1/2) < -.026719
    -.008945 < E0+(p-c)ln3 < -.008940
    -.010074 < Ev+(p-c)ln3 < -.010069
    -.057826 < EW+(p-c)ln3 < -.057821
    .608956 < gamma_.49 * .98/(3*(p-.02)) < .608961
    .98424 < a < .98426

Here gamma_.49 denotes z+(1-z)q/.49 in the limiting normalized parameters. Each interval is separated from its needed threshold. The diagnostic also exactly enumerates all rank schedules with n=3..9, 2<=P<n, 1<=Q<P, checking 1176 down-up maxima, 2100 double-reversal bounds, 84 valley atoms. These finite checks are supplementary; the all-n inequalities were proved above. The only fixed scalar inequalities requiring numerical evaluation are certified by the explicit series and tail bound, not floating point.

## 5. Finish

With (1), section 1 gives the depth-m levelwise walk tree. Add three tag coordinates for each of the two reversals, initially all zero. At each turn insert a branching step with three distinct unit tags in the corresponding fresh block; duplicate the remaining subtree in each tag class, retaining earlier tags. Each phase has strictly monotone ranks; distinct phase/tag classes are disjoint, and all tree edges flip precisely one bit. This is a true ordinary injective embedding of depth m+2 in dimension n+6. Inverting m as before yields the theorem. No exact finite optimum or count of a distinct source problem is asserted.
