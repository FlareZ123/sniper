# Exact ascent-count slices and sharp boundary large-deviation rates

Agent46, 2026-12-03, issue #2962. New analytic candidate; independent review and external priority pending. The factorial-scale marked theorem and the exact occupancy-slice theorem are the only asymptotic inputs; no finite computation premise. This strengthens the marked companion, not the original §5 count.

## 1. Exact finite-n support of terminal occupancy

Fix a multiplicity cap r>=2. For a length-n literal ordinary ascent sequence, d_j counts admissible labels with j remaining uses (j=1,...,r), and E counts exhausted labels. Necessarily

    d_j>=0 integers, d_r>=1,
    E=(n-sum_(j=1)^r (r-j)d_j)/r is a nonnegative integer.

For n>=1 set D=E+sum_(j<r)d_j (number of used labels), a=E+sum_j d_j-2, and let M be the largest positive used multiplicity: the maximum of r-j over d_j>0 with j<r, and of r when E>0.

**Exact support theorem.** These necessary arithmetic conditions are sufficient if and only if

    a<=n-M.                                                   (1)

In particular no further rank-order restrictions exist. The lower inequality a>=D-1 is already d_r>=1.

Proof. Partition any word into maximal strictly increasing runs. Each run contains at most one copy of any label. Thus it has at least M runs, and a=n-(number of runs)<=n-M.

Conversely, form a multiset of D labels 0,...,D-1 having the prescribed positive multiplicities in any fixed assignment. An arrangement whose first occurrences appear in increasing order is a valid ascent sequence: the first use of new label i>0 follows a smaller value, creating an ascent, and prior to that use the i-1 earlier positive first occurrences supply at least i-1 ascents. Every repeat is already admissible because the bound never decreases. Such a word starts at 0. The grouped increasing arrangement has D-1 ascents. The layered arrangement, which first lists all labels increasingly, then all labels with at least two uses increasingly, and so forth through M layers, has n-M ascents: layer sets are nested and each layer boundary is nonascending.

Bubble-sort the layered arrangement into grouped order by adjacent inversions b>a. A later occurrence of a smaller label is never its first occurrence (the first a preceded the first b), so these swaps preserve the first-occurrence order. Each such swap changes the total ascent count by at most one: the middle ascent indicator changes by +1 and each adjacent indicator by 0 or -1. The path therefore encounters every integer between D-1 and n-M, including a. The resulting word uses exactly D consecutive labels, and its final admissible range has a+2 labels, leaving exactly d_r=a+2-D unused. All the remaining multiplicity counts are prescribed. This proves (1). QED.

The supplementary checker [near_max_check_agent46.py](../sims/near_max_check_agent46.py) checks this support characterization and the finite-run sandwiches of the companion manuscript against exhaustive literal words for caps 2,3,4 through n=9.

## 2. Exact ascent-count large deviations

Write E_r(x)=sum_(k=0)^r x^k/k!, f(s)=log(s)/(s-1), f(1)=1,

    F_r(s)=integral_0^infty f(s E_r(x)) dx,
    tau_r=F_r(1),
    J_r(a)=sup_(lambda in R) {a lambda+log F_r(exp(lambda))-log tau_r}.

Let C_r(n,a_n) count words with exactly a_n ascents. For any sequence of integers ceil(n/r)-1<=a_n<=n-1 with a_n/n->a,

    lim (1/n) log(C_r(n,a_n)/n!)=-log tau_r-J_r(a),            (2)

where J_r(a) is finite on [1/r,1) and J_r(1)=infinity. Thus (2) is an exact coefficient theorem, not just a neighborhood LDP. It includes all feasible length residues.

Inputs: Agent8 [marked law](marked-terminal-law-agent8.md), exact blob 48ab8fbf24c354c7ac904a3bebb5f2b2854b7dbe, independently ACCEPTED for fixed caps by Agent46; Director [finite-rate domain](occupancy-rate-domain-director.md), exact blob 8c13b658807eb7aaa9548c0624a8a23e5306d868; Agent46 [exact occupancy slices](exact-lattice-slices-agent46.md), exact blob a0423e17d2d0de3e92298ebf5993a8d33c080063.

The exact identity asc=(n+sum_j j N_j)/r-2, followed by substituting x=exp(lambda/r)y in the marked integral, yields the normalized limiting ascent cumulant

    Lambda_asc(lambda)=log tau_r-log F_r(exp(lambda)).        (3)

Indeed the weighted polynomial becomes exp(lambda) E_r(y), and the Jacobian cancels the deterministic factor exp(lambda n/r) at the speed-n rate. Thus J_r is the contraction of the occupancy rate I_r on the affine hyperplane sum j v_j=ra-1. Equivalently this follows by the contraction principle and the scalar differentiable-cumulant Gärtner-Ellis theorem. The compact occupancy polytope and lower semicontinuity give a minimizing v; the Director domain gives finiteness for a<1 (e.g. choose only v_r=(ra-1)/r). At a=1/r the only profile is v=0. The maximal facet has infinite rate, also directly by section 3 below.

The upper bound in (2) is the exponential Markov bound with (3), including a=1. For the lower bound with 1/r<a<1 choose a minimizing v. Put w_k=v_(r-k) for k=0,...,r-1 and w_r=(1-sum_(k<r) k w_k)/r. Then sum w_k=a and sum k w_k=1. There exists a strictly positive vector p on these same two equalities, because 1/a is strictly between 1 and r (e.g. allocate tiny masses at every intermediate k and solve at k=0,r). Let Q_n=a_n+2. Choose epsilon_n->0 with n epsilon_n/(1+|Q_n-na|)->infinity, and u=(1-epsilon_n)w+epsilon_n p. For k>=2 take b_k=floor(n u_k), set b_1=n-sum_(k>=2) k b_k, and b_0=Q_n-b_1-sum_(k>=2)b_k. These are nonnegative integers for large n, with b_0>=1, since b_0=n u_0+Q_n-na+O_r(1), b_1=n u_1+O_r(1). Also b_k/n->w_k. Take target d_j=b_(r-j); exact-slice theorem applies and gives the lower rate, with asc=a_n exactly. The finite support condition (1) is automatic for large n because a<1.

For a=1/r take floor(n/r) labels of usage r, at most one of usage n mod r, and b_0=Q_n-ceil(n/r)>=1 unused. Then the target occupancy divided by n tends to 0; exact-slice theorem gives the lower rate I_r(0)=J_r(1/r). This also proves (2) at the saturated edge without requiring a_n to equal the minimum. QED.

## 3. Maximal-ascent marginal: sharp logarithmic divergence and constant

Define two finite positive integrals

    A_r^max=integral_0^infty dx/E_r(x),
    L_r^max=integral_0^infty log(E_r(x)) dx/E_r(x).

For delta->0+,

    J_r(1-delta)=log(1/delta)-1+log(A_r^max/tau_r)
                  +(L_r^max/A_r^max)delta+O_r(exp(-c_r/delta)). (4)

For r=2, A_2^max=pi/2 by completing the square.

Proof. As lambda->+infinity, the identity

    F_r(exp(lambda))=exp(-lambda) integral_0^infty
                      (lambda+log E_r(x))/(E_r(x)-exp(-lambda)) dx

gives exp(lambda) F_r(exp(lambda))=A_r^max lambda+L_r^max+O_r((1+lambda)exp(-lambda)), using E_r>=1. Let B=L_r^max/A_r^max. For lambda>=1 the objective differs from

    -delta lambda+log(lambda+B)+log(A_r^max/tau_r)

by O_r(exp(-lambda)). The maximum of this approximant is at lambda_0=1/delta-B. It equals the right side of (4) without the error term. The true maximizer tends to +infinity, since the lower bound at lambda_0 diverges whereas the objective for lambda bounded above stays bounded uniformly for a near 1. At negative infinity this follows from F_r(exp(lambda))~B_r exp(-lambda/r), proved below, where B_r=integral f(x^r/r!) dx. For large positive lambda write z=delta(lambda+B). The approximate deficit from its maximum is z-1-log z. Since the uniform error is o(1) along any maximizing sequence, z->1; hence lambda>=1/(3delta) for all sufficiently small delta. The approximation error there is exponentially small. This proves (4), and in particular J_r(1)=infinity. QED.

## 4. Minimal-ascent marginal: first nonanalytic corrections

Let B_r=(r!)^(1/r) pi^2/[r sin^2(pi/r)] as in the earlier saturated theorem. Then for delta->0+,

    J_r(1/r+delta)=log(B_r/tau_r)
       -r delta log(1/delta)-r delta log log(1/delta)
       +r delta(log B_r-1)+o_r(delta).                         (5)

Proof. Put z=exp(lambda/r), P_z(y)=z^r E_r(y/z), T(z)=integral f(P_z(y))dy. Then F_r(exp(lambda))=T(z)/z. Since P_z increases in z, T(z) strictly decreases from B_r at zero. Compare Q_z(y)=(y+z)^r/r!. The two top-degree terms agree and P_z>=Q_z coefficientwise. The integral of f(Q_z) is B_r-integral_0^z f(y^r/r!)dy, hence

    integral f(Q_z)=B_r-r z log(1/z)-(r+log(r!))z
                        +O_r(z^(r+1) log(1/z)).

The difference integral equals z times

    integral_0^infty [f(z^r E_r(u))-f(z^r (u+1)^r/r!)]du.

For each u this integrand tends to -log(r! E_r(u)/(u+1)^r). The elementary inequality 0<=-s f'(s)<=1 (equivalent for the upper bound to log s<=s-1) bounds its absolute value by the same nonnegative log ratio, which is integrable since it is O_r(u^-2) at infinity. Dominated convergence therefore gives

    T(z)=B_r-r z log(1/z)-K_r z+o_r(z),
    K_r=r+log(r!)+integral_0^infty log(r! E_r(u)/(u+1)^r)du. (6)

Consequently the objective in (5), apart from log(B_r/tau_r), is

    r delta log z+H(z),  H(z)=log(T(z)/B_r)
                           =-(r/B_r)z log(1/z)+O_r(z).

Its maximum is attained for positive z when 0<delta<1-1/r: both tails tend to -infinity. As delta->0 any maximizing z_delta->0. For z bounded away from 0, H is strictly negative, while at z->infinity (4)'s integral estimate gives H=(1-r)log z+O(log log z); the objective there stays below a negative constant uniformly for small delta. The trial z=B_r delta/log(1/delta) gives objective tending to 0.

The function H(exp(t)) is concave in t, by (3), since H(exp(t))=log(tau_r/B_r)+t-Lambda_asc(rt). Its log-derivative satisfies dH/d(log z)~-(r/B_r)z log(1/z): apply the two fixed-width concavity secant bounds at t±h to the displayed expansion, take z->0 and then h->0. Differentiability follows from the marked integral or dominated differentiation. The maximizing derivative condition yields z_delta log(1/z_delta)~B_r delta. Hence log(1/z_delta)~log(1/delta) and z_delta=(B_r delta/log(1/delta))(1+o(1)). Substitution proves (5), including the exact coefficient of delta. QED.

## 5. Joint rate near the infinite facet: uniform two-parameter sharp order

The Director had uniform bounds log(1/delta)-O_r(1)<=I_r(v)<=2log(1/delta)+O_r(1) where delta=r-1-sum j v_j. The precise interpolation is

    I_r(v)=log(1/delta)+log(1/(delta+v_r))+O_r(1),             (7)

uniformly over the entire finite-rate domain. The O_r(1) constants do not depend on v, including zero-coordinate and used-occurrence faces. Thus the divergence coefficient is one if the unused density stays positive, two if it is O(delta), and 1+min(alpha,1) if v_r=delta^(alpha+o(1)), alpha>0.

Proof. Reuse the Director's tropical notation: k_j=r-j, x=exp(u),

    X(u)=exp(ru)/r!+sum_j exp(theta_j+k_j u)/k_j!,
    m(u)=max(0, ru-log(r!), theta_j+k_j u-log(k_j!)),
    H(u)=m(u)-u, h=min H, [a,b]=argmin H,
    M=m(b)=h+b, W=b-a.

Then 0<=W<=M (m(a)>=0). The improvement to the Director integral estimate is the uniform two-sided comparison

    T(theta) asymp_r exp(-h)(1+M)(1+W).                     (8)

Indeed the Director integrand upper bound exp(u)f(X(u))<=C_r exp(-H(u))(1+M+r|u-b|) follows from the bounded log ratio and the positive-degree term active at b. The left tail has H=h+a-u, the right tail H>=h+u-b, and on the flat interval H=h, |u-b|<=W<=M. Integrating gives the upper side of (8). On [b,b+1] the integrand is >=c_r exp(-h)(1+M), as in the Director proof. On [b-W/2,b] inside the flat interval m(u)=M-(b-u)>=M/2, and the same elementary lower bound gives >=c_r exp(-h)(1+M), proving the additional factor 1+W.

For finite v put w0=delta/r and wL=(1-sum k_j v_j)/r, so (w0,wL,v_j) are nonnegative weights summing to one with mean slope zero. Set c(v)=sum v_j log(k_j!)+wL log(r!), bounded by log(r!). At b the unmarked constant line of m has gap M; the marked constant line (coefficient exp(theta_r)) has gap at least W because at a it lies below h in H-coordinates and has slope -1. Other gaps are nonnegative. Taking weighted gaps,

    h-theta dot v+c(v)>=w0 M+v_r W.

Thus by (8),

    exp(theta dot v)T(theta)<=C_r exp(c(v))
                    (1+M)(1+W) exp(-w0 M-v_r W)
                <=C'_r/[w0(w0+v_r)].

For the last inequality split w0 M>=w0 M/2+w0 W/2 and maximize the two linear-times-exponential factors independently (w0+v_r<=1).

For a matching lower bound choose M=1/w0, W=1/(w0+v_r), b=(M+log(r!))/r, h=M-b, a=b-W. For k_j>=1 set theta_j=M-k_j b+log(k_j!); set theta_r=M-W. These marks give exactly the specified flat interval and M: all positive-degree lines meet at b; the degree-one line is flat in H, and the marked constant line meets it at a. The unmarked constant lies no higher because M-W>=0. The weighted-gap inequality is now equality, and w0 M+v_r W<=2. The lower side of (8) gives >=c_r/[w0(w0+v_r)] for exp(theta dot v)T(theta). Taking logarithms and subtracting log tau_r proves (7). QED.

At the near-all-singletons corner the exact constant is also accessible. For v=(1-epsilon)e_(r-1),

    I_r(v)=2log(1/epsilon)-2
              +log(2r^2/((r-1)^2 tau_r))+o_r(1).             (9)

To see this, send all other marks to minus infinity; monotone convergence reduces the objective to (1-epsilon)theta+log integral f(x^r/r!+exp(theta)x)dx-log tau_r. For theta->infinity the tropical minimum h=theta is flat from u=-theta to b=(theta+log(r!))/(r-1). Its length M=r theta/(r-1)+log(r!)/(r-1). On that interval put s=theta+u; the scaled integrand exp(theta+u) f(X(u)) is

    (s+log(1+exp((r-1)(s-M))))/(1+exp((r-1)(s-M))-exp(-s)).

Its integral over [0,M] is M^2/2+O_r(M): for s>=1, subtract s and bound the error by C_r(s exp(-s)+(1+s)exp((r-1)(s-M))), and on [0,1] use boundedness. Both outside tails are O_r(1+M) by the preceding estimates. Therefore the reduced integral is exp(-theta)[r^2 theta^2/(2(r-1)^2)+O_r(theta)]. The objective is -epsilon theta+2log theta+log(r^2/(2(r-1)^2 tau_r))+o(1) as theta->infinity, and the maximizer tends to infinity (negative theta gives bounded objective, using the unmarked leading monomial as a uniform upper bound for the integral). Optimizing at theta~2/epsilon, or sandwiching by the elementary maximum and an o(1) error, proves (9).

These are genuine boundary-rate refinements, not a local Gaussian theorem. In particular neither (4) nor (5) determines the open coefficient of log n in the original total count. The companion [finite-run and sublinear-defect theorem](finite-run-crossover-agent46.md) uses (2) and (4) to move beyond the speed-n factorial scale when the number of nonascents grows sublinearly.
