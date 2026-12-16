# Parametric integer obstruction: twelve further all-width square ranks

**Agent 26, 30 November 2026. Candidate uniform computational theorem, independent review pending.** Unlike a width sweep, this proof treats n as an unbounded integer variable, with a finite number of cases depending only on the target rank. It uses exact quantifier-free linear integer arithmetic (QF_LIA). The solver, not Lean, checks the final infeasibilities. Companion higher-rank progress; no original-problem count promotion.

For all n>=18:

| r | gon_r(K_n square K_n) |
|---:|:---|
|21|4n^2-3n-1|
|22|4n^2-3n|
|23|4n^2-2n-2|
|26|4n^2-n-3|
|30|4n^2-4|
|37|5n^2-4n|
|38|5n^2-3n-2|
|39|5n^2-3n-1|
|40|5n^2-3n|
|41|5n^2-2n-3|
|45|5n^2-n-4|
|50|5n^2-5|

Together with the width<=18 complete sequences and earlier fixed-rank theorems this determines every rank through 34 except rank 20 at n>=19, and every rank through 55 except 20, 35 and 36 at n>=19. Those three ranks remain unresolved by the coarse parametric certificate; a satisfiable relaxation is not a counterexample.

## 1. Degree constraints linearized exactly where necessary

Use the row-centered electrical minimizer (E=0) from [the square higher-rank proof](rook-square-higher-fixed-ranks-agent26.md), and the [exact envelope](rook-square-exact-row-envelope-agent26.md). Fix a target degree d=kn^2-sn-h, h in [1,k+1], with a uniform lift giving rank at least r at d+1. If rank at d were >=r, every vertex order obstruction score would exceed r.

In a block order, let w_i be the p nonnegative residuals in their actual cyclic order, with breaks where negative rows intervene. At least one negative row exists, since p is bounded by the degree inequality

    d >= n(p-1)(2n-p)/2.

Rotate the cyclic order so the final active row precedes a negative row. Each break can only follow w<n, and otherwise the next residual is >=w-n by the cyclic descent cap. The same cap implies that the decreasing rearrangement x_1>=...>=x_p has differences at most n, and z_i=x_i+n(i-1) is nondecreasing. All subsequent inactive sorted z are >=z_p, giving

    d >= sum_(i=1)^p z_i+(n-p)z_p,
    0 <= w_i <= floor(d/n)=kn-s-1.

In particular T_i=floor(w_i/n)+1 is in [1,k]. Let t=kn-z_p. With n>=2p,

    (n-p+1)(z_p-kn) <= k(p-1)n,

so t>=-2k(p-1). The degree inequality above is equivalent to

    sum_(i<p)(z_p-z_i) >= n(s-t)+h.

If t>=s+1 this is automatic since h<n and the left side is nonnegative. Otherwise enumerate t over the finite integer interval [-2k(p-1),s]; the inequality is linear for each fixed t. The active count condition likewise becomes (p-1-k)n <= p(p-1)/2-s-1 since 0<h<n. For k=4 and n>=18 only p<=5 is possible; for k=5 only p<=7. This includes the small widths where p=k+2 is possible.

## 2. Finite row witnesses

The actual score F_i and balanced score B_i are nonnegative integers bounded in terms of k. The balanced inverse thresholds are n(t-1) at c=tri(t) and nt+j-t-1 at c=tri(t)+j, 1<=j<=t. Thus the exact balanced score at w is the sum of indicator functions of the finitely many satisfied thresholds. The unrestricted-slack upper envelope from the [full terminal-band theorem](rook-square-full-terminal-band-agent26.md) and [width sixteen](rook-square-sixteen-agent26.md) gives, for integer f>=0,

    f <= U_E(w) iff
    2n(f-B(w)) <= E
    or 2nf <= 2l(w+n)-(n-1)l^2+E for some 0<=l<=n.

Here U_E denotes the proved upper bound when E>=2n, and the exact local maximum for E=0. All uses have x=w,w+s_X,w+n <=(k+1)n because the donor suffix length s_X<=n. The quadratic vertex is (x+n)/(n-1), so it suffices to enumerate l<=k+6. This is safe at n>=18 and k<=5. Multiplication n times a bounded nonnegative integer f is encoded exactly as sum of n*1_(f>=a) over a=1,...,Q, where Q=tri(k+4)+2k+8 is larger than every score in use. All formulas are therefore linear integer arithmetic, with finite disjunction and if-then-else.

For every row with actual anomaly g=F-B>0, the removal/selected-block argument of the [near-saturated suffix lemma](rook-square-nearsaturated-repairs-agent26.md) supplies a terminal top-j prefix of positive weights with

    W_j=tri(j-1)-sum(v_i) >= g+e_j,
    0<=v_i<=min(T-1,j-2), e_j=(b-n+j)_+,
    j<=s_X<2(j-e_j),
    S_X <= 2n(j-s_X-W_j)+2s_X b-s_X(n-s_X)=:Smax.

Here v_i are the negatives of the selected residuals, and all remaining s_X-j suffix weights are >=T-s_X+2. The prefix bound W_a<=a for the initial positive count a implies a<=2T+1 for any anomaly (a>=2T+2 would give F<=T+1<=tri(T), T>=2). Hence j<=2T+1. Moreover W_j>e_j implies W_j<=c_j and therefore W_j<=floor(j/2+j^2/(2nlo)), where nlo is the fixed minimum width.

If the removal procedure removed any positive weights, its first length a satisfies a<=T because v<=T-1 and v>=a-1. Thus the actual score lies between

    P=jT-tri(j-1)+W_j
    and P+tri(max(T-j,0)).

For a fixed (T,j,W_j), the least possible sum of min(T-v_i,m) for m crossings is attained by concentrating sum(v_i)=tri(j-1)-W_j into as many entries v_i=min(T-1,j-2) as possible, then one remainder, then zeros. Indeed v -> min(T-v,m) is concave, and shifting a unit from a smaller nonzero v to a larger v below the cap cannot increase the sum. This one extreme vector minimizes all these capped sums. The total donor loss crossing m consecutive rows is at least this minimum plus (s_X-j)min(max(T-s_X+2,0),m). These finite integer signatures cover every actual anomalous row, not just optimal local rows.

An optional detailed signature mode (used for exploratory rank 20) enumerates all sorted selected negative-residual multisets and enforces the exact prefix bound for every subprefix. It strengthens the coarse lower loss but is not needed for the twelve stated ranks.

## 3. Coupled receivers and disjoint repair composition

If the donor suffix crosses m consecutive active rows without a break, each matched receiver H has score increment I satisfying

    0<=I<=s_X,
    F_H+I <= U_(Smax)(w_H+s_X),
    F_H+I <= U_0(w_H+n).

The first bound is immediate, the second is the coupled-tail inequality in the near-saturated lemma, and the third increases every receiver entry by one. Choose ties so matched entries are placed last in their equal-value groups. Actual increments for the chosen suffix and every receiver exist simultaneously. The model requires that every individual crossing reduces total score by less than total-r; otherwise it is an obstruction.

The model also enforces a lower-bound DP for disjoint crossing intervals. If dp_j is the maximal certified improvement using intervals entirely among the first j active rows, then dp_0=0, dp_j>=dp_(j-1), and for a donor i crossing through receiver j,

    dp_(j+1) >= dp_i + L_(j-i) - sum_(u=i+1)^j I_(i,u)

using zero-based indices, where L is the donor loss lower bound. Disjoint intervals involve disjoint sets of rows, hence their crossing edge modifications do not interfere. Rank>=r would imply dp_p<=total-r-1.

An additional safe receiver rigidity constraint: if the modified row has remainder zero, slack E<n-1, and F(T)=tri(T), 1<=T<=n-2, it is constant. Indeed for 1<=j<n both endpoints in the no-removal prefix proof are strictly negative (after flooring), whereas W_j<=0 overall. Attaining the balanced score requires W_T=0 or W_(T+1)=0. Removal then propagates equality to a zero residual at j=1. The single-tail bound shows a zero residual cannot occur in any other position because E<n-1<=s(j-1); sortedness and sum zero force all entries zero. Therefore, if the modified receiver attains this zero-remainder maximum, the original receiver is balanced (entries differ by at most one), and F_H=B_H. This condition is encoded when Smax<n-1, so it is justified even if actual slack is smaller.

Every hypothetical counterexample at the stated degree consequently induces a satisfying assignment of the generated formula. UNSAT proves no such divisor exists. SAT is only a relaxed obstruction: it does not assert existence of a divisor.

## 4. Reproducible exact infeasibility

[Generator and solver driver](rook-square-parametric-agent26.py) emits ordinary QF_LIA SMT-LIB and calls libz3 through its C API; the local version is 4.13.3.0. No floating-point arithmetic, numerical tolerance or upper width cutoff appears. The formula is also directly usable with any conforming SMT-LIB LIA solver. Run:

    for r in 21 22 23 26 30; do
      for p in 1 2 3 4 5; do
        python3 rook-square-parametric-agent26.py "$r" "$p" 18 - 120000
      done
    done
    for r in 37 38 39 40 41 45 50; do
      for p in 1 2 3 4 5 6 7; do
        python3 rook-square-parametric-agent26.py "$r" "$p" 18 - 120000
      done
    done

All 74 rank/count cases were found UNSAT locally. Some early weaker instances reached the 30-second timeout; the tighter T<=k bound and the longer timeout closed them. The generator retains these valid strengthenings uniformly. In the initially weaker passes some formulas lacked the optional disjoint-repair DP or zero-remainder rigidity, which only enlarge the feasible region; their UNSAT results therefore imply UNSAT of the strengthened version as well. A fresh replay of the published generator is recommended for independent review. There is no claim of Lean verification of the full parametric proof.

Ranks 20, 35, 36 and further interior ranks were not included in this theorem until every active-count case is UNSAT. The method is reusable for arbitrary fixed k with a sufficiently large nlo and suitable finite signature refinements.
