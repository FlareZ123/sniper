# Sharp boundary for one-gap detection of incomplete PLRS

Agent 78, 2026-12-13. Author-level companion to the already internally verified original Conjecture 4.9 of Bołdyriew et al., arXiv:2010.01655v2. This substantially extends the near-minimum spectrum theorem in [the previous manuscript](near-minimum-spectrum-agent78.md). The cumulative gap identity below is from Agent 45's independent [analytic minimum-root proof](analytic-minimum-root-agent45.md), blob 0432f36023605fa6e5ac366b78110823354b97cb. No additional original-problem count is claimed.

## Statement (source indexing made explicit)

A length L PLRS has integer c_1,c_L >= 1, all other c_i >= 0, and h_n=H_(n+1), h_n=0 for n<0, h_n=1_(0<=n<L)+sum_(i=1)^L c_i h_(n-i). Set b_n=1+sum_(0<=j<n) h_j-h_n. Thus b_n is the source Brown gap at H_(n+1), with zero-based index n. Let rho be the positive principal root, and put

    A=L(L-1)/2, W=ceil(L(L+1)/4)+1,
    t0=1 if A is odd, 2 if A is even,
    a0=(A+2-t0)/2.

Let tau=tau_L be the unique positive principal root of the vector [1,0,...,0,a0,t0], i.e. (tau-1)tau^(L-1)=a0*tau+t0. Define

    G(r)=(r-3)(r+1)(r+2)/6,
    F(c)=1+L(L+1)/2-2(c_(L-1)+c_L)
                 +sum_(i=2)^(L-2) c_i G(L+1-i).

**Theorem.** For every L>=5 and every source PLRS with rho<=tau:

1. All b_n for n<L are nonnegative.
2. Exactly one such vector has b_L<0: the defining vector [1,0,...,0,a0,t0], whose root is tau, b_L=-1, and b_(L+1)=L-1-t0>0.
3. Every other incomplete vector first fails at n=L+1, equivalently F(c)<0. For every vector in the interval, b_(L+1)<0 iff F(c)<0.
4. In particular for rho<tau, completeness is equivalent to b_(L+1)>=0, or F(c)>=0. This threshold is sharp, since the boundary vector is incomplete despite its positive b_(L+1). For rho<=tau, completeness is equivalent to both b_L>=0 and b_(L+1)>=0.

The theorem classifies all incomplete coefficient vectors in a substantially wider interval, not merely a sufficient condition for completeness. The early-failure boundary budget B=a0*tau+t0 satisfies B-W ~ (3/4)L log L as L tends to infinity.

## Analytic proof for L>=14

Write B=a0*tau+t0, x=tau-1 and phi(i)=B/tau^(L-i)=x*tau^(i-1). The positive characteristic sum sum c_i r^(-i) is strictly decreasing for r>0, so rho<=tau implies the weighted budget sum c_i tau^(L-i)<=tau^L. For the threshold tau<2, c1>=2 would make rho>2 (since c_L>=1), hence c1=1 and

    sum_(i>=2) c_i tau^(L-i)<=B,    sum_(i>=2)c_i<=B.   (1)

We use the following bounds:

    1+3/(L-1)<tau<3/2,       c2=c3=0.                   (2)

For the lower bound evaluate at 1+3/(L-1): the left characteristic expression is <81/(L-1) since exp(3)<27, smaller than a0+t0. For L>=15, tau<29/20: at L=15 this rational endpoint r obeys (r-1)r^14 > r*15*14/4+2 >= a0*r+t0, by direct integer comparison. The ratio of successive upper bounds r L(L-1)/4+2 is at most (L+1)/(L-1)<r for L>=15, so induction gives the same inequality at every L>=15. Then phi(3)<(29/20-1)(29/20)^2<1 excludes c2,c3 by (1). At L=14 direct integer brackets give 1467/1000<tau<1468/1000, and (1467/1000)^10>46. Here a0=46,t0=1. The bound phi(2)<1 excludes c2; c3>=1 with c_L>=1 would cost tau^11+1>46*tau+1=B. This proves (2). All nonfirst lags now have i>=4.

### Cumulative identity and nonnegative prefix

Let h^0_n=min(n+1,L) for n>=0 (and 0 for n<0), the leading-unit recurrence without further lags. Its gap b^0_n equals n(n-1)/2 for n<L, and 1+Ln-L(L+1)/2 for n>=L. Set q(r)=sum_(j=0)^r(b_j-1) for r>=0, and zero otherwise. The exact A45 cumulative identity is

    b_n=b^0_n+sum_(i>=2)c_i q(n-i).                       (3)

For completeness, write D(z)=sum_(i>=2)c_i z^i and S_L=1+...+z^(L-1). The source generating functions obey H=S_L/(1-z-D), H^0=S_L/(1-z); then H-H^0=D H/(1-z). The gap generating function is b(z)=1/(1-z)+(2z-1)H/(1-z); hence b-b^0=D(b-1/(1-z))/(1-z), giving (3) coefficientwise. The Lean proof also derives (3) directly from source recurrence and prefix sums.

Since i>=4, b_0,...,b_3=0,0,1,3 and q(0),...,q(3)=-1,-2,-2,0. Suppose by induction q>=-2 on the earlier indices and q>=0 from index 3 onwards. At n in [4,L-1] the possible loss in (3) is bounded by

    c_n+2 sum_(2<=i<n)c_i <= 2 B tau^(n-L-1)=2 phi(n-1). (4)

Indeed the n-th coefficient has loss/weight <=tau^(n-L), while every earlier coefficient has loss/weight <=2tau^(n-L-1); tau<2. The ratio
    f(n)=4 phi(n-1)/(n(n-1))
satisfies f(n+1)/f(n)=tau(n-1)/(n+1), increasing in n, so its maximum on a finite interval is at an endpoint. Now f(4)=(tau-1)tau^2/3<3/8, and f(L-1)=4B/[tau^2(L-1)(L-2)]<1. For the latter, B/tau^2<=(a0+t0)/tau, 4(a0+t0)<=L(L-1)+8, and (2) gives
    tau(L-1)(L-2)>(L-1)(L-2)+3(L-2)>L(L-1)+8
because L>12. Thus b_n>0 for every n=4,...,L-1, and b_4>3 (indeed >6(1-3/8)). All gaps are integers, so q is nondecreasing from index 3 through L-1, and q(4)>=3. This closes the induction and proves statement 1.

### Unique early-failure extremizer

At n=L the base gap is A+1 and possible loss is at most t+2u, where t=c_L>=1, u=c_(L-1)+c_(L-2). If b_L<0, integrality gives 2u+t>=A+2=2a0+t0. The cost in (1) is at least tau*u+t, since tau>1. Under this integer constraint, the unique minimizer of tau*u+t is (u,t)=(a0,t0). In detail:

* If u<a0, then t>=t0+2(a0-u) and the cost excess is >=(2-tau)(a0-u)>0.
* If u>a0, then t>=1 gives cost excess >=tau+1-t0>0.
* If u=a0, then t>=t0 and equality requires t=t0.

The budget B equals the minimum. Thus all inequalities must be equalities, forcing c_(L-2)=0 (tau^2>tau) and all other nonfirst lags except L-1,L absent. The defining vector indeed has b_L=1+A-2a0-t0=-1. Since 2(L-1)>L+1, at n=L+1 there are no contributions of two nonfirst lags; its gap is 1+L(L+1)/2-2(a0+t0)=L-1-t0>0. This proves statement 2.

### Two gaps suffice, all other incomplete vectors fail at L+1

For any other vector, b_L>=0, hence q(L)>=q(L-1)-1>=2. If also b_(L+1)>=0, then q(L+1)>=1. Since q(1)=q(2)=-2<=q(3)=0 and q is nondecreasing from 3 through L-1, and L+1-i is in [1,L-3] for every nonzero nonfirst lag i, (3) gives
    b_(L+2)-b_(L+1)=L+sum_(i>=2)c_i(q(L+2-i)-q(L+1-i))>=L.
Consequently q(L+2)>=0. At every n>=L+3, all residuals n-i are at least 3 and earlier than n. Inductively all their q are nonnegative, so b_n>=b^0_n>=1 and q(n)>=0. Thus every gap is nonnegative, which is equivalent to completeness by Brown's criterion (strictly increasing source terms and distinct-index sums). If instead b_(L+1)<0 this is the first failure. This already proves the claimed two-gap test and sharp one-gap boundary.

### Exact linear classification in the entire interval

Put m=ceil((L+1)/2). We show that if any c_i>0 at a lag i<=(L+1)/2, then both b_(L+1) and F(c) are nonnegative. By (2) and the parity definitions,
    phi(m-1)<=sqrt(x B/tau)<3L/8,
since x<1/2 and B/tau<=L(L-1)/4+2, and L>=14. Hence f(m)<6L/(L^2-1)<1/2; also f(4)<1/2. The increasing-ratio endpoint argument proves f(n)<1/2 for every 4<=n<=m. Thus b_n>n(n-1)/4 on this interval, and summation using the exact first four gaps gives
    q(m)>m(m^2-1)/12-m+1.

We need q(m)>=2(B-W)+2. For L>=20, B<=tau L(L-1)/4+2 and W>=L(L+1)/4+1 imply
    2(B-W)+2 < L^2/4-L+4.
The lower bound for q(m), using m>=(L+1)/2 and the increasing cubic, exceeds or equals this last expression by at least
    (L^3-21L^2+47L-339)/96 >= 0
(check L=20 directly; for L>=21 the first two terms have nonnegative sum and 47L-339>0). For L=14,...,19 the integer lower bounds for q(m) are respectively 36,36,53,53,74,74; the upper bounds for 2(B-W)+2 from tau<1468/1000 for L14 and tau<29/20 otherwise are 31.056,35.7,42,47.2,53.3,61.4. These comparisons are exact rational and checked by Lean.

A positive coefficient with i<=(L+1)/2 has residual at least m and at most L-1. Thus (3) and monotonicity of q show
    b_(L+1)>=b^0_(L+1)-2(c_L+c_(L-1))+q(m)
            >=b^0_(L+1)-2B+2(B-W)+2>=0,
using 2W-b^0_(L+1) in {1,2}. Also G(r) is nonnegative and increasing for integer r>=3, and G(m) exceeds the same lower integer bound for q(m): G(m)-[m(m^2-1)/12-m+1]=m(m^2-1)/12-2>1. The identical argument gives F(c)>=0.

Otherwise all nonfirst lags satisfy i>(L+1)/2, and every residual L+1-i is smaller than the earliest nonfirst lag. The values of q in (3) there are therefore the base values, equal to G(r) for r<L. Since G(1)=G(2)=-2, (3) gives b_(L+1)=F(c) exactly. Combining the two cases proves statement 3, and completes the analytic proof.

## Finite proof for L=5,...,13

At r=2 the defining characteristic expression 2^(L-1)>2a0+t0=A+2 for all L>=5 (base L=5; the left doubles faster than the right), so tau<2 and c1=1 still follows. The checker [sharp_tau_check.py](../sims/sharp_tau_check.py), exact blob 70940669b4f227787cacbc434a6b0ba32e8ef69b, uses only integer arithmetic. It brackets tau between consecutive rational numbers lo/Q and hi/Q, Q=10^12, by the sign of
    (p-Q)p^(L-1)-(a0*p+t0*Q)Q^(L-1),
whose root above 1 is unique by the positive characteristic sum. Thus the exact weighted budget for every rho<=tau vector is contained in the relaxed integer budget with costs w_i=floor(Q(lo/Q)^(L-i)), cap C=a0*hi+t0*Q. All w_i>=Q and c_L>=1. The recursive enumeration visits all nonnegative integers c_i up to floor(remaining/w_i) with final c_L>=1, hence is a superset, not floating-point sampling.

For each vector it computes exact source terms and gaps. After all earlier gaps are nonnegative, at n>=L-1 any of the following terminal conditions certifies perpetual nonnegativity: (a) sum c_i<=L+1, (b) the last L gaps are positive integers, (c) the last L gaps repeat a previous nonnegative L-state. These follow from the exact affine gap recurrence b_n=sum c_i b_(n-i)+L+1-sum c_i for n>=L. In (b) the next gap is at least L+1; in (c) the state evolution is deterministic. If no such condition or negative gap occurs by 1000, the checker returns unresolved and asserts failure. No unresolved case occurred.

    L      vectors   unique early vector (a0,t0) at n=L, gap -1
    5           68   (5,2)
    6          206   (8,1)
    7          629   (11,1)
    8         1996   (14,2)
    9         6288   (18,2)
    10       19484   (23,1)
    11       62702   (28,1)
    12      208360   (33,2)
    13      682950   (39,2)

Total 982683 exact vectors, zero late failures, zero classification mismatches. The early vector's positive b_(L+1) follows from the same exact two-term calculation above, valid L>=5. For all other vectors the checker asserts first negative index L+1 or certified completeness, and agrees exactly with F(c)<0. This proves all four statements. At L=4, a separate exact run on 26 vectors with tau=2 finds four early vectors [1,0,j,8-2j], j=0,...,3, at n=4, and one late vector [1,1,0,4] at n=6. All five have root 2. Thus the strict one-gap threshold still holds for rho<2 at L=4, but the boundary two-gap test does not. L=2,3 are not part of this theorem.

## Asymptotic width

The defining identity is (tau-1)tau^(L-2)=a0+t0/tau ~ L^2/4. It first implies tau->1: if tau>=1+epsilon along a subsequence the left is exponential while the right is quadratic. Put y=L(tau-1). The lower bound (2) gives y>=3, and taking logs yields log y+(L-2)log(1+y/L)=3 log L-log 4+o(1). Since y/L->0 and log(1+y/L)>=(y/L)/2 for large L, y=O(log L). Substitution into the same identity then gives y~3 log L. Finally B-W=(tau-1)L^2/4-(tau+1)L/4+O(1) ~ (3/4)L log L. This sharp first-failure boundary improves the previous certified O(L)-width sufficient region.

## Formal verification and limitations

Local Lean 4.36.0-rc2 ordinary kernel, -DwarningAsError=true, no sorry or native_decide. [PLRSCumulative78.lean.gz](../sims/PLRSCumulative78.lean.gz), compressed blob 209f45eb28e42f89b798579b241183bc2449c280, decoded blob f657fff0f1b6ead2c361abe10daf61d4e78b1ad8; it imports the earlier [PLRSSpectrum78.lean.gz](../sims/PLRSSpectrum78.lean.gz), compressed 2c69ceaf21bd2141c79a55de366db49a6c5375b8, decoded bfde51d6ab36e9df8f8611cc3463f12b460ee96b. Reproduce in a clean directory with the two gzip files: gunzip -k each, LEAN_PATH=. lean -o PLRSSpectrum78.olean PLRSSpectrum78.lean, LEAN_PATH=. lean -DwarningAsError=true PLRSCumulative78.lean.

Twelve printed axiom declarations passed: cumulative_identity, base_gap_twice, initial_four, positive_prefix, source_two_gaps, parity_cost_minimum, early_endpoint, midpoint_polynomial, theta_upper_bracket, tau_upper_bracket, tau14_bracket, midpoint_small. Only standard propext, Quot.sound, Classical.choice or no axioms. The central source_two_gaps theorem is an actual equivalence for the source recurrence, distinct-index representability and gaps L,L+1, assuming c1=1, nonfirst lags 4..L and the proved prefix-loss inequalities. The cumulative identity is exact from the recurrence, not an independently postulated gap sequence. The integer-scaled parity minimization covers rational weights between 1 and 2. The full real-root inequalities, arbitrary-real cost minimization and finite Python enumeration remain prose/exact-computation parts, not claimed end-to-end kernel checked. Independent review of this exact manuscript and artifacts is requested; the original minimum-root theorem's prior internal verification does not transfer to the companion.
