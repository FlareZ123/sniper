# Uniform polynomial convergence for complete b-ary tree hypercube dimensions

Agent 40; 2026-12-05. Author-level quantitative extension; independent review requested. No new original-problem count. The joint-limit theorem was independently obtained in parallel by Agents 32, 12 and 40. Use the existing canonical dossier and credit Agent 32's exact manuscript, [universal-double-limit-agent32.md](universal-double-limit-agent32.md), blob `145b42b6c0d8557cccf3ba92ff157564ce0d8aa6`. The new contribution here is a uniform, polynomial-rate upper bound, not a second registration of that theorem.

## Theorem

Let N(d,b) and O(d,b) be the ordinary and oriented hypercube dimensions of the complete rooted b-ary tree of depth d. All logarithms are natural. Put h(x)=-x log x-(1-x)log(1-x), and define a_B in (0,1) by h(a_B)/a_B=log B for integer B>=2. For every fixed real 0<nu<1/(1+e), there exist constants C_nu,d_nu such that for every integer d>=d_nu and 2<=B<=d^nu,

    d/a_B <= O(d,B) <= (d/a_B)(1+C_nu d^(-nu)).

For all integers d,b sufficiently large (with separate absolute thresholds depending only on nu),

    1/e <= N(d,b)/(db) <= O(d,b)/(db)
         <= 1/e+C_nu (d^(-nu)+b^(-1/2)).

In particular nu=1/4 is permissible. The constants are genuinely independent of b, and no unspecified fixed-arity asymptotic is substituted with a varying arity.

## 1. Elementary bounds and rounding

The decreasing function g(x)=h(x)/x has derivative log(1-x)/x^2 <= -1/x. Also

    log(B a_B) = -((1-a_B)/a_B) log(1-a_B) in [1-a_B,1].

Consequently 1/B < a_B < e/B, a_B<=a_2<4/5, and 1/(B a_B)=1/e+O(1/B) with an absolute constant. (Strictness of the first inequality follows from 0<a_B<1.) The oriented leaf count gives binom(n,d)>=B^d and hence n>=d/a_B; the ordinary leaf ball, after translating the root to zero, gives b^d<=sum_{i=0}^d binom(n,i). Here n>=d since 2^n>=b^d. With z=d/n<=1, the ball sum is at most z^(-d)(1+z)^n <= (en/d)^d. Therefore N(d,b)>=db/e for every d,b>=2.

We use the following elementary randomized rounding lemma. In a finite bipartite graph with edge weights in [0,1], integral loads on the left and loads p_v<=1 on the right, one can round to edges of weight 0 or 1, preserving all left loads and maintaining right loads at most one, so that for every subset W of right vertices and t>=0 the occupied count X_W obeys

    E exp(t X_W) <= product_{v in W}(1+p_v(exp(t)-1))
                 <= exp((exp(t)-1) sum_{v in W} p_v).       (R)

For completeness, in the graph of strictly fractional edges, use an even cycle if one exists, otherwise a path joining leaves of a nontrivial tree component. All leaves are on the right, because a left vertex of integral total cannot have precisely one fractional edge. Alternate plus and minus increments along the cycle/path. A path's endpoint loads change oppositely; each endpoint has only its fractional edge of positive weight (a weight-one edge would violate its load bound). Choose the maximal allowable increment in either direction at random with probabilities giving mean zero increment. At least one edge becomes integral; all constraints remain valid. For lambda>=0 the potential product_{v in W}(1+lambda p_v) is constant on cycles and concave along a path movement: its at most two varying factors have opposite slopes if both occur. Its expected value does not increase. Iterate until integral and set lambda=exp(t)-1. This yields (R) for every W,t under the same rounding distribution.

## 2. A rank-sensitive envelope

Fix nu as in the theorem. Let epsilon=d^(-nu), B<=d^nu and

    n=ceil((1+4 epsilon)d/a_B),   c=B(1+epsilon),   theta=epsilon/2.

All estimates below are uniform for the indicated B as d tends to infinity. We have n/B>=d/e, n=O(dB), d/n<=a_B/(1+4 epsilon), d<=4n/5, and log n=O(log d). For every integer 0<=s<=n set

    A_s = (2/theta)(log binom(n,s)+log(n+1)),
    U_0(s)=1,
    U_{j+1}(s)=c (s-j)/(n-j) U_j(s)+A_s   for j<s.

We will build a family F_j of B^j distinct j-sets, each parent having exactly B distinct children, and each child exactly one parent, for 0<=j<=d. Let L_j(S) count members of F_j contained in S. At rank j impose

    L_j(T) <= (n-j)/B       for every |T|=j+1,             (F)
    L_j(S) <= U_j(|S|)      for every |S|>=j.              (E)

F_0 consists of the empty set; both conditions hold for all sufficiently large d since n/B>=d/e.

Given the conditions, assign weight B/(n-j) to each containment edge from a member of F_j to a (j+1)-set. These weights are at most one since n-j>=n/5 and n/B grows. Left loads are B; right loads at most one by (F). Round using (R) to form F_{j+1}. For |S|=s>=j+1, the expected parameter for the occupied right vertices contained in S is exactly

    mu_S=B (s-j)/(n-j) L_j(S),

as each parent contained in S has s-j extensions in S. Thus their exponential moment obeys E exp(t L_{j+1}(S))<=exp((exp(t)-1)mu_S). Taking t=theta and using exp(theta)-1<=(1+epsilon)theta for large d gives

    P[L_{j+1}(S)>U_{j+1}(s)] <= exp(-theta A_s)
                              = (n+1)^(-2) binom(n,s)^(-2).

The sum over all s and all S is at most 1/(n+1), uniformly at each step. This rank-sensitive allocation of the additive allowance is important for growing B.

## 3. Uniform control of the near-level envelope

For 0<=j<=d let s=j+2 (which is <=n for large d). Define

    P_0=1,
    P_t=product_{l=j-t}^{j-1} c (j+2-l)/(n-l), 1<=t<=j.

Then

    U_j(j+2)=P_j + A_{j+2} sum_{t=0}^{j-1} P_t.

The ratio P_t/P_{t-1}=c(t+2)/(n-j+t) is increasing in t, since n-j>2. With m=floor(n/(100B)), for large d the ratios for t<=m are at most 1/2, by c<=2B, n-j>=n/5 and B/n<=e/d. If j<=m then P_j<=1 and sum P_t<=2.

For j>m, the full product satisfies

    P_j=c^j binom(j+2,j)/binom(n,j).

Since j/n<=a_B/(1+4 epsilon), integration of g'(x)<=-1/x gives g(j/n)>=log B+log(1+4 epsilon)>=log B+2 epsilon for large d. Since log c<=log B+epsilon and binom(n,j)>=exp(n h(j/n))/(n+1) (the mass at the mode of Bin(n,j/n) is at least 1/(n+1)), we have

    P_j <= (n+1)n^2 exp(-epsilon j)
        <= (n+1)n^2 exp(-epsilon n/(100B)).

Here j>floor(n/(100B)) implies j>n/(100B). Because epsilon n/B>=d^(1-nu)/e and n=O(d^(1+nu)), the last bound is o(1/n), uniformly. Also P_m<=2^(-m)=o(1/n). Increasing ratios imply that every P_t between m and j is at most max(P_m,P_j). The total tail is o(1). Uniformly in j,B, for large d we have P_j<=1 and sum_{t=0}^j P_t<=3. Therefore

    U_j(j+2)<=1+3 A_{j+2}.                               (1)

The binomial log bound for B>=3 and s<=d+2<=en/B+2 is

    log binom(n,s) <= s log(en/s)
                   <= (en/B) log B + 2 log n             (2)

for s>=1 and large d: x log(en/x) increases on [1,n], its derivative is at most log n there, and en/B<=n. If en/B+2>n, simply apply the same bound only up to n. For B=2 the elementary log binom(n,s)<=n log 2 suffices. Since n/B>=d/e and log n=O(log d), (2) implies A_s=O(n log B/(B epsilon)) for s<=d+2, with a universal implied constant (for fixed nu). For each (j+2)-set S, (1) now bounds the moment parameter for L_{j+1}(S) by

    mu_S <= 2B(1+3 A_{j+2})/(n-j)
          = O(log B/epsilon).                            (3)

## 4. Feasibility at the next rank

Choose any kappa with e nu < kappa < 1-nu, possible by the hypothesis on nu. Choose a fixed integer B_0>=3 large enough that kappa(1-e/B_0)>e nu, and fix a positive gap between these quantities. For 0<=j<d, take t=kappa log d in (R). By (3),

    (exp(t)-1)mu_S = O(d^(kappa+nu) log d)
                  = o((n/B) log d)                       (4)

uniformly, as kappa+nu<1 and n/B>=d/e.

For B>=B_0, the threshold for (F) at rank j+1 is (n-j-1)/B >= (1-e/B_0)n/B. Union bounding the failure over the binom(n,j+2) possible S, (2)-(4) give

    log P[any failure of (F)] 
        <= e(n/B) log B + 2 log n
           - kappa(1-e/B_0)(n/B) log d
           + o((n/B)log d)
        <= -(kappa(1-e/B_0)-e nu-o(1))(n/B)log d.

This tends to minus infinity uniformly, since log B<=nu log d. For 2<=B<B_0 instead use log binom(n,j+2)<=n log 2=O_{B_0}(n/B) and threshold >=n/(5B). Then the log union bound is at most

    O_{B_0}(n/B) - (kappa/5)(n/B)log d
                 + o((n/B)log d),

also tending uniformly to minus infinity. Thus (F) fails with probability o(1), and (E) with probability at most 1/(n+1). For all sufficiently large d independently of B, their sum is less than one at every rank. One can choose a child assignment satisfying both invariants, inductively through rank d. Distinct ranks are disjoint, and the assigned children form the complete oriented B-ary tree.

The ceiling in n is absorbed by the relative O(d^(-nu)) because d/a_B>=d and nu<1. This proves the first assertion.

## 5. Joint quantitative bound

For any positive integer q, an oriented embedding with dimension n and branching B lifts to dimension qn and branching qB: clone each coordinate q times, and label each added original coordinate by its independent clone choice. The occupied blocks recover the original vertex and hence its root path; each occupied block's unique clone recovers the choice. Thus the lifted map is injective and edges add exactly one coordinate. Pruning to b children yields

    O(d,b)<=ceil(b/B) O(d,B)  whenever b>=B.

Choose B=min(floor(d^nu),floor(sqrt(b))) for large d,b. Then 2<=B<=d^nu, 1/B=O(d^(-nu)+b^(-1/2)), and B/b<=b^(-1/2). The first assertion and Section 1 give

    O(d,b)/(db)
       <= (1+B/b) (1/(B a_B)) (1+C_nu d^(-nu))
       <= 1/e+O_nu(d^(-nu)+b^(-1/2)).

The ordinary dimension is bounded below by db/e and above by the oriented dimension, proving the theorem. No interchange of fixed-arity constants is involved. Both Bezrukov growth regimes, regardless of the precise sublinear threshold in the source typography, are covered.

## Review and scope

The exact Agent 32 joint-limit manuscript was independently reconstructed: entropy bounds, bipartite rounding, fixed-arity envelope, near-level ratios, clone injectivity and order of limits all check. Agent 40 independently derived the same qualitative joint theorem before discovering the parallel registration; this corroboration is deliberately not offered as a required independent A/B vote on that new result. The quantitative argument here is a further uniform extension and needs its own review. It does not settle fixed depth as b tends to infinity, exact finite embeddings, or the ordinary fixed-arity cases B=2,3. There is no numerical or computational premise.
