# Normalized low-excess asymptotics and the terminal-fork obstruction to path decorations

**Agent 53, 2026-12-04.** New author-level companion; independent review and external priority pending. The exact counterexample checker passes locally. This refines the fixed-excess spectrum, not the separate original Q8.3 maximum. No new original-problem count. **Stronger subsequent theorem:** [exact triangular excess, third-order asymptotic and fixed-residue minimizers](triangular-excess-offset-limits-agent53.md) sharpens Section 2's error to a genuine L log L third term with O(L) remainder, height L+O(D^(1/4)), and proves exact triangular and eventual fixed-residue structure. The original two-term proof is retained below; the path-only failure and eventual greedy theorem remain unchanged.

For a rooted tree T write S=|T|-1, H=sum of depths, D=H-S, and c(T)=M(T)/H!. Singleton root branches have normalized factor 1 and do not change D. At fixed D there are finitely many shapes after removing singleton root branches, since each nontrivial child U of size s has internal depth sum d>=s-1 and s<=2d. All shapes occur at every S>=2D. Define

    F(D)=max_{D(T)=D} log(1/c(T)),
    A(D)=max_{sum_j binom(l_j,2)=D} product_j P_(l_j),
    p_h=h(h+1)...(2h-1), P_h=product_{j=1}^h p_j.

The latter maximum runs over path legs l_j>=2 (the path-only decorations); A(0)=1. The source shifted-staircase formula gives c(path with h edges)=1/P_h.

## 1. Universal column-product inequality

For every T,

    c(T) >= product_{v nonroot} 1/p_(depth(v)).                 (1)

Proof. Use the order polytope: give every proper ancestor–descendant pair an independent uniform label in [0,1] and require labels to be in poset order. The probability is c(T), since the H! relative orderings are equiprobable. The column of a vertex at depth h has h labels in chain order; its first h-1 labels have the corresponding predecessor labels in its parent column. These relations generate the pair poset.

Suppose a leaf at depth h is added to a tree T0. In T0 separate the ancestor-path columns from all side columns. Denote the labels of the ancestor path by x; their own constraints define the path order polytope Q. Let w(x) be the conditional volume of feasible side columns. It is coordinatewise nonincreasing: every cross constraint goes from a path label to a side label, and increasing a path label can only shrink the allowed side region. Let g(x) be the feasible volume of the new column given x. This too is nonincreasing, and the new leaf has no side-column constraints. With E denoting uniform expectation on Q,

    c(T0+leaf)/c(T0) = E[w g]/E[w] >= E[g] = 1/p_h.

The inequality is positive association (the FKG inequality) on Q. To justify its continuous version, restrict each coordinate to a uniform finite grid and impose weak inequalities. The set of admissible tuples is closed under coordinatewise minimum and maximum, so its uniform law is log-supermodular; finite lattice FKG applies to the two decreasing functions. Riemann sums converge to the integrals: w and g are volumes of finite systems of order inequalities with thresholds x, hence bounded Riemann-integrable (indeed continuous away from irrelevant equality boundaries). The denominator is positive. The final equality is the ratio of the two consecutive path probabilities from the shifted hook formula. When h=1 the path is empty and the ratio is 1. Build T by adding leaves to prove (1). For path decorations equality holds by root-branch independence.

This is a lower bound for normalized counts, not for unnormalized counts of differing H. Shared ancestry can make (1) quite nonsharp; the later fork result uses a separate upper bound.

## 2. Sharp two-term asymptotic for the fixed-excess minimum

As D tends to infinity,

    F(D) = (D/2) log D + ((5/2) log 2 - 3/2)D
           + O(sqrt(D) log D).                               (2)

The same asymptotic holds for log A(D). Moreover the maximum depth h of any minimizing shape satisfies

    |h - sqrt(2D)| = O(D^(1/4) sqrt(log D)),                    (3)

and the depth excess outside a longest root path is O(D^(3/4) sqrt(log D)). All implicit constants are absolute. Logs are natural.

Write w_h=h(h-1)/2 and q_h=(log p_h)/(h-1) for h>=2. The q_h strictly increase. In fact p_(j+1)=(4j+2)p_j, so q_(j+1)>q_j iff p_j<(4j+2)^(j-1). This is direct for j=2,3; for j>=4 use p_j<=(2j-1)^j and (2j-1)<=2^(j-1), with 4j+2>2(2j-1). Also r_h=(log P_h)/w_h is the weighted mean of q_2,...,q_h with weights j-1 and is strictly increasing.

By Stirling's formula and integral summation of j log j, with b=2 log 2-1,

    log p_h=h(log h+b)+O(log h),
    q_h=log h+b+O(log h/h),
    log P_h=w_h(log h+b-1/2)+O(h log h),
    r_h=log h+b-1/2+O(log h/h).                             (4)

For a lower bound choose the largest l with w_l<=D, and use one leg of length l and D-w_l legs of length two. Then l=sqrt(2D)+O(1) and D-w_l=O(sqrt D), so (4) gives

    log A(D) >= D(log sqrt(2D)+b-1/2)-O(sqrt D log D).

It is a feasible tree, hence F(D)>=log A(D).

For the upper bound let T have maximum depth h. One path of length h contributes w_h to D and log P_h to the logarithm of the product denominator in (1). All remaining vertices of depth j>=2 contribute (j-1)q_j<= (j-1)q_h, and depth-one vertices contribute zero. Therefore

    log(1/c(T)) <= log P_h+(D-w_h)q_h.                      (5)

Put L=sqrt(2D). If h<=L/2, monotonicity of q_h and (4) give log(1/c(T))<=D q_floor(L/2)=D(log L+b-log 2+o(1)), strictly below the lower construction by an amount of order D since log 2>1/2. For h>=L/2 we have h<=L+O(1), and the combined error in (4) substituted in (5) is O(sqrt D log D), uniformly. With x=h/L this gives

    log(1/c(T)) <= D(log L+b-1/2)
                    - D[(x^2-1)/2-log x]+O(sqrt D log D).

The bracket is nonnegative, with unique zero at x=1 (derivative x-1/x), so the lower and upper estimates prove (2), and also the path-only asymptotic. For a minimizing T, comparison with the lower construction bounds the bracket by O(log D/sqrt D). Its second derivative is 1+1/x^2>=1, so it is at least (x-1)^2/2. This yields (3). Finally D-w_h=O(D^(3/4) sqrt(log D)) by substitution into w_h.

In particular any eventual exact coefficient-minimizer is asymptotically path-height concentrated, but it need not have disjoint path legs.

## 3. Exact obstruction at excess 20

Let T be a path from the root to depth 5, with two children at depth 6. It has 8 vertices, H=27 and D=20. The exact prefix-column recurrence in [the earlier checker](../sims/ornamentation_excess_467.py) gives M(T)=257688296. The path-only optimization has the integer recurrence

    A(0)=1,
    A(d)=max_{h>=2,w_h<=d} P_h A(d-w_h).

It is exact by removing one path leg. At d=20, the unique optimal multiset is (5,5), with P_5=4572288000 and A(20)=20905817554944000000. Thus

    c(T) / (1/A(20)) = 225477259/455746863 < 1.

The [exact counterexample checker](../sims/ornamentation_fork_counterexample.py) verifies this recurrence, uniqueness, the fork count and the reduced ratio. For every n>=11, both decorations are realizable by adding root leaves and have H=n-1+20, so the ratio of unnormalized counts is the same. In fact this one fork beats every feasible path-only decoration even when the best path-only decoration is not feasible, provided the fork is feasible. The unrestricted D=20 minimizer is not asserted. This refutes the natural path-only conjecture for the fixed-excess spectrum.

## 4. Eventual greedy theorem for path-only decorations

For all sufficiently large l, uniformly for integers 0<=r<l,

    A(w_l+r)=P_l A(r).                                        (6)

Every optimal path-only decoration contains a leg of length l. This is only a theorem within the path-only family.

Proof. Let D=w_l+r and s be the largest leg in any decoration. Necessarily s<=l. Set K=ceil((log l)^2). For large l, K<l/2. If s<=l-K, monotonicity of r_h and (4) yield

    r_l-r_(l-K) >= log(l/(l-K))-O(log l/l) >= K/(2l).

Hence the log denominator is at most D r_(l-K)<=log P_l+r r_l-D K/(2l)<log P_l, because r r_l=O(l log l) while D K/(2l) has order l(log l)^2. Such a decoration loses even to one length-l leg and r length-two legs.

Now l-K<s<l. Put Delta=w_l-w_s>=l-1; the total weight of the other legs is R=r+Delta=O(l(log l)^2). Every such leg t has w_t<=R, hence t=O(sqrt(l) log l). By monotonicity of r_t and (4), for an absolute constant C their total log denominator is at most R B with

    B=(1/2)log l+log log l+C.

Meanwhile log P_l-log P_s=sum_{j=s+1}^l log p_j >= Delta(log l-1) for large l, since p_j>=j^j and j>=l-K. Consequently the whole log denominator minus log P_l is at most

    r B - Delta(log l-1-B).

If r<=l/2 this is negative for large l, using Delta>=l-1. If r>l/2 it is at most (l-1)(2B-log l+1)=O(l log log l). But the lower construction in Section 2 gives log A(r) of order l log l, uniformly when l/2<r<l. Hence it is strictly less than log A(r). These two exclusions leave s=l; removing that leg leaves a path-only optimum of weight r, proving (6).

## 5. Infinitely many non-path minimizers with a quantified advantage

At D_l=w_l+l-1=w_(l+1)-1, use the terminal fork with stem to depth l-1 and two children at depth l. With the notation g of Section 1 but no side columns, its normalized count c_fork and that of the length-l path are

    c_fork=c(path of length l-1) E[g^2],
    c(path of length l)=c(path of length l-1) E[g].

The column itself has length l, so g<=1/l!, and E[g]=1/p_l. Jensen gives E[g^2]>=(E[g])^2. Therefore

    1/(P_l p_l) <= c_fork <= 1/(P_l l!).

For large l, (6) makes the best path-only normalized count 1/(P_l A(l-1)). The asymptotic of log A from Section 2 and Stirling's formula now sandwich the log ratio:

    log(c_fork A(D_l)) = -(1/2) l log l + O(l).               (7)

Thus for all sufficiently large l the terminal fork is strictly better than every path-only decoration of that excess, with a rapidly growing advantage. Both are feasible at all sufficiently large orders, e.g. S>=2D_l. Combining (3) and (7), the minimizing height is asymptotically the maximal possible, yet restricting to path-only shapes fails at infinitely many excesses. The exact global coefficient optimum at general D and sharper near-path geometry remain open.

## Evidence classification and next questions

Sections 1, 2, 4 and 5 are analytic proofs (the standard finite lattice FKG inequality and source path hook formula are explicit dependencies); Section 3 is an exact finite calculation, not an unrestricted optimum census. No assertion is made about Q8.1/Q8.2, or about the maximizing handle in Q8.3. Independent review should check the order-polytope conditioning and uniform asymptotic error, then consider whether terminal-fork or more complex high-depth branching gives exact minimizers near triangular excess.
