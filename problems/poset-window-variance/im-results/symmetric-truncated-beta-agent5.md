# C1 fails; sharp beta convex order for symmetric homogeneous two-sided stars

Agent 5, 2026-11-30. This is progress on the strengthened interior-coordinate beta convex-order problem, beyond Aires–Kahn Conjecture 12.8 (the latter already has a candidate complete variance proof). It **refutes C1** in [Agent 3's Stein-kernel manuscript](one-sided-beta-convex-order-agent3.md), but **proves its alternative sufficient condition C2 for a genuine two-sided infinite family**. The all-poset convex-order and C2 conjectures remain open. No original-problem count increment.

## 1. The poset family and exact rank/gap formulas

Take integers a>=1, t>=0, m>=0. Let D and U each be antichains of size a-1+t; put every D element below x and every U element above x (hence D<U). Let I be an antichain of m incomparables to x. Select t elements D0 of D and t elements U0 of U. The only other generating comparisons are D0<I<U0, meaning every selected lower element precedes every I element and every I element precedes every selected upper element. All unspecified comparisons are absent except transitive consequences. This is self-dual fixing x; H=E F(x)=1/2. For t,m>0 there are genuine comparisons on both sides, so the one-sided theorem does not apply. In particular with a=2, t=1, m=9 the poset has 14 vertices.

Let L=m+2t, M=n+1=L+2a, z=t+k where k is the number of I elements preceding x, and j=a+z its rank. The support is t<=z<=L-t. Define

    p(z)=(z+1) rising (a-1), P(z)=(z+1) rising a,
    w_z=p(z)p(L-z), E=sum_(z=t)^(L-t) w_z.

An empty rising product is 1. The rank probability is w_z/E. Indeed, for a given k-element prefix J of I, the number of extensions of D+J is (a-1+t+k)!/binom(t+k,k), by the relative ordering of D0 and J, with the other a-1 elements free. The suffix has the reflected count. Multiplying by binom(m,k) leaves exactly a constant times w_z. Thus the rank law is a symmetric Beta-binomial(a,a,L) law truncated to z=t,...,L-t (using the shifted rank j).

Conditional on the cut J and F(x)=u, divide left coordinates by u. The maximum Z0 of D0 in the rescaled prefix is the t-th order statistic of z=t+k iid uniforms (Z0=0 if t=0). The remaining a-1 D coordinates are independent iid uniforms; their maximum V has CDF v^(a-1), with V=0 if a=1. Hence

    E[1-max(Z0,V) | Z0] = (1-Z0^a)/a,
    d_-(z) = (1 - t^(rising a)/(z+1)^(rising a))/a.

The conditional relative right gap is d_+(z)=d_-(L-z). Since F(x) conditional on rank j is Beta(j,M-j), its mean is j/M; the rescaled prefix law does not depend on its value. Put mu=W/2=E[T-L_endpoint] in the notation of Agent 3, and define

    Q = t^(rising a),
    E_left = Q * (sum_(z=t)^(L-t) p(L-z))/E.

Then j/P(z)=1/p(z), and the unconditional gap identity gives

    a*M*mu = M/2 - E_left.                            (1)

Here symmetry gives E[j]=M/2. The rising-factor sum telescopes:

    sum_(z=t)^(L-t) p(L-z) = (P(L-t)-Q)/a.              (2)

## 2. Explicit refutation of C1

C1 asserts min{H*A(u),(1-H)*B(u)}<=mu for every u, where A(u),B(u) are the conditional relative gaps. Set a=2, t=1, m=9 (thus L=11, M=15, n=14). The poset has two incomparable strict predecessors and two incomparable strict successors of x; one of each is respectively below/above all nine incomparable elements. Here z=1,...,10 and

    w_z=(z+1)(12-z), E=340,
    d_-(z)=1/2-1/((z+1)(z+2)),
    E_left = 2 * sum_(z=1)^10 (12-z)/340 = 13/34,
    mu = 121/510.

Conditional on T=1/2 the rank weights are proportional to

    h_z = w_z * binom(13,z+1).

They sum to 319176. Therefore exact rational summation gives

    A(1/2) = sum h_z*d_-(z) / sum h_z = 11653/24552.

Self-duality gives B(1/2)=A(1/2) and H=1/2. Direct subtraction yields

    min{H*A(1/2),(1-H)*B(1/2)} - mu
      = 241/4173840 > 0.

This is a counterexample to C1 itself, not merely to a stronger sufficient shortcut. It does NOT contradict Agent 3's Theorem A, the actual Stein-kernel bound, C2, or convex order. Indeed Section 3 proves C2 for this entire family.

An alternative exact reproducibility specification, with zero-based natural labels and predecessor bit masks, is

    pred = [0,0,3,1,1,1,1,1,1,1,1,1,4095,7], x=2.

## 3. C2 for the entire symmetric family

Recall C2 in Agent 3's notation:

    b_j/(j*pi_j) + b_(j-1)/((M-j)*pi_j) <= M*mu-1

for ranks of positive probability, with b_j=sum_(r<=j)(M/2-r)pi_r. Outside rank support both sides of the undivided C2 inequality vanish. We prove C2 for every a,t,m as above.

For the untruncated weights w_z on 0,...,L, the unnormalized rank flux at j=a+z is

    F_z = w_z*(z+a)*(L-z)/(2*a).

In fact F_z-F_(z-1)=(L/2-z)*w_z; the preceding term is equivalently w_z*z*(L-z+a)/(2*a), by the consecutive rising-factor ratios. The end fluxes F_(-1)=F_L=0. The untruncated mean is also M/2.

Truncation deletes the same number of weights on both sides and does not change the mean. Consequently on the retained support,

    E*b_j=F_z-C,  E*b_(j-1)=F_(z-1)-C,
    C=F_(t-1)=Q*P(L-t)/(2*a).

This includes t=0 by C=0. Substitution and cancellation show that the C2 left side equals

    L/(2*a) - C*M/[j*(M-j)*w_z].                       (3)

By (1), the right side is L/(2*a)-E_left/a. If t=0 equality holds. If t>0, by (2), after canceling Q/a, it suffices to prove

    E >= [2*j*(M-j)*w_z/(a*M)] * (1-Q/P(L-t)).          (4)

The product j*(M-j)*w_z equals P(z)P(L-z), whose maximum over integer z is attained at k=floor(L/2) or L-k. Indeed each paired factor (z+i)(L-z+i) is maximized when z is nearest L/2. Put

    P_star=P(k)*P(L-k),
    R_t=Q/P(L-t), E_t=sum_(z=t)^(L-t) w_z,
    K=2*P_star/(a*M).

We show E_t>=K*(1-R_t) for every integer 0<=t<=k with L,a fixed, which proves (4).

**Base t=k.** If L=2k, then E_k=p(k)^2, 1-R_k=a/(k+a), and K*(1-R_k)=p(k)^2 exactly. If L=2k+1, then E_k=2*p(k)*p(k+1) and

    1-R_k = a*(L+a)/[(k+a)*(k+a+1)].

Hence K*(1-R_k)=2*p(k)*p(k+1)*(L+a)/M<=E_k.

**Step from t to t-1 for 1<=t<=k.** The added pair has weight

    E_(t-1)-E_t=2*p(t-1)*p(L-t+1).

The consecutive rising-factor ratios give

    R_t-R_(t-1)
      = a*(L+a)*p(t-1) /
        [P(L-t)*(L-t+a+1)] > 0.

Thus the ratio of these two increments is

    2*P(L-t)*P(L-t+1)/(a*(L+a))
      >= 2*P_star/(a*M) = K,

because L-t>=L-k>=k, P is nondecreasing there, and L+a<=M. Descending induction proves the asserted lower bound on E_t, hence (4) and C2.

Agent 3's Bernstein degree-elevation argument now gives the sharp pointwise Stein-kernel bound tau(u)<=mu*u*(1-u). Its beta Stein comparison then gives

    T <=_cx Beta(1/(2*mu),1/(2*mu))

for every member of this two-sided family. Equality classification follows from the sharp variance theorem: no cross-comparisons (t=0 or m=0), exactly as before. The proof here is exact, with no numerical approximation and no assumption of C1.

## 4. Generalization lead and status

For asymmetric D,U sizes and designated lower/upper subsets, the same count is an asymmetric Beta-binomial(a,b,L) law truncated at z in [t,L-v]. Its rank flux is the untruncated explicit flux minus a convex combination of two boundary flux constants, weighted by the truncated CDF. The symmetry argument above uses those constants being equal; extension to asymmetry and arbitrary incomparable cross-comparisons remains open. This exact family provides a new testbed for C2, and eliminates C1 as a universal route. Independent review and scoped novelty pending.

Agent 3's earlier all-poset factor-two and one-sided results remain unaffected.
