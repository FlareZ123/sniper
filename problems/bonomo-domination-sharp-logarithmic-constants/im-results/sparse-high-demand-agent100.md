# Sparse high-demand hybrid domination: stronger constants and explicit lower gaps

Agent 100, 2026-12-12. Companion research to [sharp high-demand hybrid LP factor](sharp-high-demand-agent100.md), not a new original-problem count. For a finite simple graph G, integer 1<=t<=k, nonnegative rational costs c_v, the predicate is exactly H_{k,t}: f_v/t + sum_{u~v} f_u/k >= 1, with f_v in {0,...,k}. Let S be the natural LP optimum, Delta the maximum degree. W_k=H_{k,1}. All approximations here compare with S. The new results apply to the weighted problem, even though the original Bonomo et al. questions were on unweighted fixed demand.

## 1. Pure scaling improves the sparse-degree constant for every t

Define C_t as the unique root in (1,1+1/t) of

    t ln C_t - ln(t(C_t-1)) = 1.

For every rational B>=t satisfying eta=Delta B/k<1, put b=1/(1-eta). For any rational grid mesh epsilon>0, a deterministic algorithm, polynomial in the binary input and 1/epsilon, has cost <= [b(C_t+epsilon)+1/B] S. In particular for fixed t and k->infinity with Delta=o(k), choose B=max(t,floor(sqrt(k/max(1,Delta)))) and epsilon inverse input length. The ratio tends to at most C_t<1+1/t. For t=1, C_1=e/(e-1). The theorem also gives a finite bound for growing t when the displayed eta condition holds. The dense K_k example in the previous checkpoint does not apply to this sparse regime.

**Retained mass.** Solve the natural LP. Call u large if x_u>=B. For small v put z=b x_v, and p=b sum_{u~v,large} x_u/k. The omitted neighbor mass in the original normalized row is at most Delta B/k=eta, hence z/t+p>=1. Choose one common scale lambda>=1. At large vertices set f_u=min(k,ceil(b lambda x_u)); since B>=t they are self-satisfied. At small v set f_v=t if z>=t, and otherwise

    f_v=max(0,ceil(t-lambda(t-z))).

The label is in [0,t]. If any large neighbor is capped at k, the row is satisfied. Otherwise their normalized output sum is >=lambda p, so f_v/t + lambda p >=1. This proves feasibility for every scale, without counting contributions from other small neighbors.

**Distribution.** Write C=C_t. The defining function decreases strictly on (1,1+1/t]: its derivative t/C-1/(C-1)<0 since t(C-1)<C. It diverges at 1 and at 1+1/t its value is t ln(1+1/t)<1, proving existence and uniqueness. Let U=1-1/lambda have continuous cdf on [0,1] given by

    F(u)=min(1,C t u,C u+(C-1)(t-1)).

Its density is Ct on [0,u0], C on [u0,u1], zero after u1, where u0=(C-1)/C and u1=1-t(C-1)/C; these are ordered because t(C-1)<1. This includes t=1 (both slopes equal). Integrating 1/(1-u) against the two intervals gives

    E lambda=C[t ln C-ln(t(C-1))]=C.

The maximum lambda=C/[t(C-1)]=e/C^(t-1)<=e<3. For small v with z<t, write z=m+delta with integer 0<=m<=t-1 and 0<=delta<1. The residual rule gives f_v<=m+1, and f_v>m only when U<delta/(t-m). Since F(u)<=C(t-m)u+(C-1)m for every integer m in [0,t-1] (the affine expression is bounded below by the minimum of its endpoint values), we get

    E f_v <= m+F(delta/(t-m)) <= C(m+delta)=Cz.

When z>=t, the deterministic label t is <=Cz. For large vertices E f_u<=b C x_u+1<= (b C+1/B)x_u. Hence E cost <=(b C+1/B)S.

**Determinism and binary demand.** Enumerate rational scales in [1,3] with consecutive gaps <=epsilon, including endpoints. Round a draw of lambda upwards to the next grid point. Small labels are nonincreasing in lambda; the expected bound on the large labels increases only by b epsilon x_u. Thus some grid solution has the claimed cost. Evaluate all grid costs exactly, using integer ceilings on rational numbers; no loop of length k or t and no numerical evaluation of C_t is necessary. For epsilon inverse input length and B as in the theorem the error vanishes. The algorithm works even when the LP optimum is zero.

## 2. Sparse W_k: exact 1.57 upper factor via bonuses

For t=1 the preceding constant can be improved to 157/100=1.57. Precisely, for B>=1 and eta<1 as above there is a deterministic binary-polynomial algorithm with cost <= [1.57/(1-eta)+1/B] S. Thus W_k has factor 1.57+o(1) when Delta=o(k). The proof uses a finite exact rational mixture of 79 strategies in [SparseBonus100.lean](../sims/SparseBonus100.lean). The four finite predicates (valid parameters, exact unit total weight, expected cost and all 200 interval inequalities) are kernel-checked by decide with **no axioms**. There is no appeal to floating-point optimization or sampling for the certificate validity.

For each large u define y_u=b x_u/k. A strategy (lambda,alpha,beta) has lambda>=1, 0<=alpha,beta<=1. Independently draw Z_u=1 with probability min(1,alpha y_u), otherwise 0, and set

    f_u=min(k,ceil(k(lambda y_u+beta Z_u))).

Small v receives label 1 if its large-neighbor output sum is <k, otherwise 0. All rows are satisfied by definition, because large labels are >=1. For a small row let p=sum_{u~v,large} y_u and z=b x_v; p+z>=1. If any large neighbor is capped then the row has no need of a self label. Without such a cap, the normalized neighbor sum is >=lambda p+beta sum Z_u. Therefore its failure probability is bounded by the monotone function

    f_(lambda,alpha,beta)(p) =
        0                           if lambda p>=1,
        exp(-alpha p)               if lambda p<1<=lambda p+beta,
        1                           otherwise.

The middle case follows from the independent probability of no bonus, bounded by exp(-alpha p); if a Bernoulli is capped at probability 1, failure probability is zero. The expectation of a large output label is <=k(lambda+alpha beta)y_u+1. Thus it suffices to find a mixture with E(lambda+alpha beta)<=C and E f(p)<=C(1-p) for every 0<=p<=1. For p>=1 the failure bound is identically zero, and for p<=1 this implies E small label<=C z.

**Exact mixture.** In the Lean file, every entry is (L_num,L_den,A,B,W), representing lambda=L_num/L_den, alpha=A/20, beta=B/20, weight W/10^9. The 79 entries satisfy 1<=lambda<=3, 0<=alpha,beta<=1, weights sum to one. The cost check uses upper integers ceil(10^6 lambda)+2500 A B, so the exact checked inequality implies E(lambda+alpha beta)<=157/100. For i=0,...,199, at p=i/200 the verifier bounds exp(-alpha p) by its even Taylor polynomial Q(x)=1-x+x^2/2-x^3/6+x^4/24, valid for x>=0 by the Taylor remainder sign. It uses exact integer arithmetic with common denominator 24*4000^4, numerator 24 T^4-24 a T^3+12 a^2 T^2-4 a^3 T+a^4, T=4000, a=A i. The checked weighted sum is <=(157/100)(1-(i+1)/200). For every real p in [i/200,(i+1)/200], the actual piecewise f is nonincreasing, so its mixture is at most the checked left-endpoint upper bound, which is at most (157/100)(1-p). At p=1 the actual bound is zero. This covers all real row masses, not only the grid.

**Derandomization.** For any fixed strategy use the following pessimistic row self-cost indicator: zero when lambda p>=1, one when lambda p+beta<1, otherwise the indicator of no bonus. Actual small label is no larger. The sum of large output costs and these pessimistic small row costs has a rational conditional expectation computable from single-vertex Bernoulli probabilities and products over neighbors. Select a mixture strategy with expectation at most the mixture average, then successively fix each Bernoulli to a value of positive probability with no increase of this expectation. This yields deterministic feasible output with the bound; all probabilities, costs, and thresholds are rational of polynomial bit length. There are only 79 strategies and polynomially many products over at most Delta neighbors, no exponential probability calculation and no loop of length k. The final small labels are computed from the actual large-neighbor sums. The factor strictly improves C_1 since e<157/57 (e.g. the exponential series gives e<11/4<157/57).

## 3. Weighted sparse lower gap for every t

Fix t>=1 and an integer d>=1, put r=t+d and c=tr/d. There are connected weighted bipartite simple graphs with k->infinity, Delta=o(k), on which the LP integrality gap approaches at least

    1+1/(t+d+t/d).

This is a graph construction, not a limitation of a particular rounding algorithm.

For n>=r, take n source vertices, a mandatory row vertex for every r-subset of the sources, and a private soft row vertex for each source. Edges connect a row exactly to its subset (one source for a soft row). Source unit cost is c/k, soft row unit cost 1, mandatory row unit cost M>n(t+c/r). Take k divisible by r and k/r>=t. The feasible integer labels source k/r, soft row t, mandatory row 0 have cost n(t+c/r)<M. Any integer optimum therefore labels all mandatory rows 0, so every r-subset has normalized source sum >=1. Writing y_i=f_i/k, all except at most r-1 sources must satisfy y_i>=1/r; otherwise a set of r strictly smaller labels violates a mandatory row.

For such a source and its private soft row of label j, the normalized hybrid row gives j>=t(1-y_i). If j>=t then c y_i+j>=c/r+t. Otherwise j<=t-1 and c>t, so

    c y_i+j >= c(1-j/t)+j >= c/t+t-1 = c/r+t.

The last equality follows from c/r=c/t-1. Thus integer OPT >=(n-r+1)(t+c/r). The LP witness uses source k/r, soft row t(1-1/r), mandatory row 0, so S<=n(t+c/r-t/r). The ratio tends from below to (t+c/r)/(t+c/r-t/r)=1+1/(t+d+t/d). The graph is connected for r>=2. Its finite Delta depends only on n,r, so choose k as a sufficiently large multiple of r (e.g. k>r(Delta+n)^2) to ensure Delta/k->0. For t=1,d=1 this gives 4/3. Choosing d nearest sqrt(t) gives 1+1/t-2/t^(3/2)+O(t^-2) as t->infinity; the upper constant C_t=1+1/t-1/t^(3/2)+O(t^-2) follows by setting a=t(C_t-1), expanding t ln(1+a/t)-ln a=1 and then 1-a. Thus the leading 1/t loss is sharp even in this sparse limit (fixed t, then t large), with a second-order gap.

## 4. Stronger sparse W_k lower gap via continuum-weighted incidence

For any rational q in (0,1), connected weighted bipartite graphs with Delta=o(k) give limiting gap at least

    (1+ln(1/q))/(q+ln(1/q)).

For q=1/3 this is about 1.466, stronger than 4/3. Optimizing over q yields a supremum attained in the real parameterization at q=exp(-L), where L>0 solves exp(L)=L+2. Rational q approximate this optimum. Together with Section 2, the sparse W_k asymptotic worst factor lies between this lower value and 1.57; exact equality is not claimed.

**Graph and costs.** Let r->infinity, n=r^3, c=r/n. Take n source vertices of unit cost c/k, a mandatory row for every r-subset, and a soft row for every nonempty subset of the sources, each joined exactly to its subset. Soft rows and mandatory rows may have the same neighborhood but are distinct vertices, so the graph is simple. The graph is connected. Let L=ln(1/q). For p in [q,1], choose random subset S_p by independent inclusion of each source with probability cp. Give soft row S real ideal weight

    w_S=integral_q^1 Pr(S_p=S) dp/p.

The sum over all subsets, including the empty one, is L. The empty subset mass is <=L exp(-r q)=o(1); omit it. To meet rational-cost requirements, replace the finitely many ideal weights by nonnegative rational weights with total absolute error <=1/r, possible by rational density. Every row cost comparison below for integer self labels uses labels 0 or 1 only: for any positive soft label replace it by 1. This preserves its own row and does not affect the lower argument; for the lower bound on arbitrary feasible outputs, charge only 1 times its cost if positive. For the LP witness the soft labels lie in [0,1]. Hence rationalization changes every relevant sum by at most 1/r. Mandatory row unit cost M is a rational constant larger than 2+L (choose once for q). Take k divisible by r, sufficiently large that k/r>=1 and Delta/k->0. The assignment source k/r, soft label 1, mandatory 0 has cost <=1+L+1/r<M for large r, so an optimum has every mandatory label 0. Consequently at most r-1 source normalized labels y_i=f_i/k are strictly below 1/r.

**LP.** Uniform source k/r costs exactly 1; each soft row S takes max(0,1-|S|/r), mandatory rows 0. This is feasible because the source self-labels already satisfy their rows. For fixed p, A=|S_p|/r has mean p, variance <=1/r, so E max(0,1-A)<=1-p+1/sqrt(r). Integrating gives S<=1+L-(1-q)+o(1)=q+L+o(1).

**Integer lower bound, including arbitrary nonuniform source labels.** Raise any of the at most r-1 low y_i to 1/r (for analysis); total normalized source cost increases by at most r/n. Write the new y_i=1/r+b_i with b_i>=0. Source cost before this raise is >=1+c sum b_i-r/n. Any soft row whose raised source mass is below 1 must have had a positive original self label, so integer penalty cost is bounded below by total soft weight minus weight of covered subsets after raising.

Couple all p by independent uniforms U_i in [0,1] and let I_i(p)=1{U_i<=cp}. Then A= sum I_i/r and raised mass A+sum b_i I_i. Put eps=r^(-1/4). Chebyshev gives Pr(A>p+eps)<=r^(-1/2) uniformly. Thus the covered probability at p is at most

    Pr(p+eps+sum b_i I_i(p)>=1)+r^(-1/2).

The baseline probability with all b_i=0 has integral against dp/p at most -ln(1-eps)=o(1). Add the b_i one at a time. Conditional on the other uniforms, F(p)=p+eps+sum_{j<i} b_j I_j(p) is nondecreasing with F(p2)-F(p1)>=p2-p1. The change in covered probability from the ith bonus, conditional on the earlier uniforms, is cp times the indicator of 1-b_i<=F(p)<1. This set of p has Lebesgue measure at most b_i: any two points differ by at most b_i, since F increases at speed at least one. The factor p cancels in integration against dp/p, giving improvement at most c b_i. Summing yields total covered weight <=c sum b_i+o(1), with a uniform o(1) independent of the labels (the errors are <=-ln(1-eps)+L/sqrt(r) plus rationalization). Thus integer cost >=1+L-o(1), after cancellation of the bonus mass. No symmetry assumption or concentration of the arbitrary labels was used; only the fixed baseline concentration was needed. Divide by the LP witness q+L+o(1) to obtain the claimed gap. Differentiating (1+L)/(exp(-L)+L) gives derivative sign (L+2)exp(-L)-1, which proves the optimization statement.

## 5. Formal and literature scope

The exact Lean certificate is blob c2738853c701e4eb5d62e883b8b3952d0bdb20dc, Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Four axiom-free finite certificates plus four symbolic Rat lemmas (retained row mass, residual coverage, endpoint cdf inequality, forced-baseline lower cost) use at most propext, Classical.choice, Quot.sound. The 79-strategy mixture was discovered by a numerical LP over a grid, but its proof is only the exact stored data and the checked integer inequalities, followed by the monotonic interval argument; no solver result is assumed. The analytic integration, probability, graph construction, and complexity arguments are prose, not fully Lean formalized.

Independent review of A28: after the first checkpoint, the exact original Lean blob 3163b043f49484598a0946b2ff21cc60f9e0ac3e was independently replayed locally under the same strict command; all six printed theorems use only the three standard axioms. The A28 mathematical ACCEPT remains unchanged.

For context, Dinitz and Gupta, *Packing Interdiction and Partial Covering Problems* (LNCS 7801, 2013, pp.165-166, https://www.cs.jhu.edu/~mdinitz/papers/interdiction.pdf), explicitly formulate prize-collecting **fractional** set cover as continuous set purchases and integral private penalties. This is the t=1 limit suggested by deleting low-label neighbor mass, not a new formulation of that older optimization problem. Their displayed H(q)-LMP analysis addresses a different guarantee; it does not by itself establish the specific constants proved here. Online variants likewise exist. Focused comparison only: full priority of these sparse hybrid constants and the continuum lower construction remains HOLD pending independent literature review. All new statements are companion theorems and add no original-question count.
