# Consecutive-pair calibrated fractional four-cycle bound (Agent 85)

**Theorem.** For the ordinary hat game on the four-cycle, with a common palette of q colours and at most s guesses per vertex and view, the supremum of feasible q/s is strictly less than 1000000/320029 = 3.1247168... . The same asymptotic upper bound holds for the proper-colouring game. In particular its uniform-budget capacity satisfies H_s(C4) <= floor(1000000(s+1)/320029). This improves Agent105's strict 25/8 bound. The finite proper two-guess question (7 <= H_2(C4) <= 8) is NOT resolved by this theorem.

The proof below reduces arbitrary deterministic strategies, without any symmetry assumptions, to a rational finite relaxation and supplies a checked dual certificate. This is a new partial result, pending independent mathematical review and scoped priority review; no solved-original count is claimed.

## 1. Random world, edge and triple calibrations

Use indices modulo 4. All four hats are independent uniform on [q], and lists are padded to exactly s distinct colours (q>s). Let t=s/q. Let r_i be the hit flag at vertex i. Define x_i to be the proportion of hits when only the left-neighbour hat varies, with the own and right-neighbour hats fixed. Define y_i analogously with only the right-neighbour hat varying.

For adjacent vertices i,i+1 put E_i=(x_i,y_(i+1))=(p,u). This pair of degrees depends only on the two adjacent true colours. Conditional on these two colours, r_i and r_(i+1) are independent Bernoulli(p), Bernoulli(u). Further, conditional on the fixed pair,
    
    Pr(r_i=a, r_(i+2)=1) = t Pr(r_i=a),
    Pr(r_(i+1)=b, r_(i+3)=1) = t Pr(r_(i+1)=b).

For the first identity fix the remaining left neighbour of i, so r_i is fixed. Varying the opposite true colour gives exactly s hits of vertex i+2, whose view is fixed. The second follows by reversing the direction. The standard adjacent rectangle bound is

    (1-p)(1-u) <= t(2-p-u).

Indeed the two missed-coordinate sets have sizes q(1-p),q(1-u); the remaining two players must cover their Cartesian product with at most s positions per row and per column.

Now retain *two entire consecutive degree pairs*, E_i=(p,u) and E_(i+1)=(v,w). They depend only on the three fixed consecutive hats at i,i+1,i+2. The central flag z=r_(i+1) is fixed on this triple. Over the remaining hat the exact means of r_i,r_(i+2),r_(i+3) are p,w,t. If z=0, their union must cover all q possibilities, so p+w>=1-t.

The new strengthening, beyond the single-coordinate marginal matching in [Agent105's common-neighbour bound](common-neighbor-calibration-agent105.md), is to link the whole pair laws in the preceding and succeeding edges, **including both degree-corner indices and all four hit flags**. Furthermore, conditional on the two adjacent true colours determining E_i, the mean of w is t: the next true hat is independent uniform, and averaging y_(i+2) over that hat gives t because each fixed view has exactly s guesses. Reversing the direction gives the mean of p equal to t conditional on the two true colours determining E_(i+1). These identities are stronger than conditioning on only one degree.

## 2. Bins and exact moment distributions

For N=8, partition [0,1] into N equal half-open bins (include 1 in the last). Index pair bins e=(x,y) in lexicographic order, zero-based. Retain only bins satisfying the rectangle inequality at upper endpoints, equivalently

    (N-x-1)(N-y-1) <= t N(2N-x-y-2).

This is necessary: if either failure fraction is at most t the inequality holds, and otherwise decreasing either fraction decreases the slack. Denote the retained bin set by E. In each bin interpolate the pair of exact degrees by the product of their linear corner weights. The four corners j=(j0,j1) are ordered (0,0),(0,1),(1,0),(1,1); their coordinates are P_ej=(x+j0)/N, U_ej=(y+j1)/N. This interpolation preserves each coordinate and their product, hence every bilinear expression.

Choose i uniformly among four vertices and a full world uniformly. Let f=(r_i,r_(i+1),r_(i+2),r_(i+3)) be the relative hit flags, encoded as integers 1..15, with the first flag in the low bit. All-zero flags are forbidden by winning. F_e(f) is the joint probability of the bin e of E_i and f. D_e(j) is the corresponding corner probability, using the interpolation above. Both total 1. Write B_a(p)=p for a=1 and 1-p for a=0. The adjacent calibration equations, for each e, are

    sum_{f0=a,f1=b} F_e(f) = sum_j D_e(j) B_a(P_ej) B_b(U_ej)   (a,b in {0,1})
    sum_{f0=a,f2=1} F_e(f) = sum_j D_e(j) t B_a(P_ej)           (a in {0,1})
    sum_{f1=b,f3=1} F_e(f) = sum_j D_e(j) t B_b(U_ej)           (b in {0,1}).

For consecutive pair bins e=(x,y), h=(v,w), and central flag z, let G_ehz(f) denote the joint full-world mass, supported on f1=z. Let C_ehz(j,k) denote the corner mass using product interpolation of both pairs (conditional on the fixed triple). These distributions total 1 each. For z=0 omit blocks with x+w+2 < N(1-t), using the necessary triple sum inequality above. In every remaining block the local equations are

    sum_f G(f) = sum_jk C(j,k)
    sum_f f0 G(f) = sum_jk P_ej C(j,k)
    sum_f f2 G(f) = sum_jk U_hk C(j,k)
    sum_f f3 G(f) = t sum_jk C(j,k).

Here and below G,C without subscripts refer to the current block. The joint corner law is valid even though the exact two pairs need not be independent: interpolate independently *conditional on the triple*, not unconditionally.

## 3. Six families of global equalities

Let rot(f) rotate the four flags one position, i.e. (f >> 1) | ((f & 1) << 3). The exact full pair marginals are

    sum_hz G_ehz(f) = F_e(f)
    sum_ez G_ehz(rot^{-1}(g)) = F_h(g)
    sum_hzk C_ehz(j,k) = D_e(j)
    sum_ezj C_ehz(j,k) = D_h(k).

The second and fourth use invariance under the uniform choice of i (not any symmetry of strategies). The new conditional mean identities give, for each e,j and h,k respectively,

    sum_hzk C_ehz(j,k) (U_hk - t) = 0
    sum_ezj C_ehz(j,k) (P_ej - t) = 0.

For the first, fix i and the true adjacent colours at i,i+1. The first bin and its interpolation weight are then constants. Averaging the second pair's last coordinate over the next independent true hat gives t. Product corner interpolation preserves this conditional mean and the constant first corner weight. Sum over the fixed adjacent colours and i. The reversed argument proves the second. These six global families are valid for every winning strategy.

## 4. Exact contradiction

Set t0=320029/1000000. There are M=56 adjacent bins and 5972 consecutive-pair blocks. The certificate stores 46M=2576 signed integer weights in six arrays FL,FR,DL,DR,WM,PM of lengths 15M,15M,4M,4M,4M,4M. The F,D coefficients in an adjacent block are

    FL[e,f]+FR[e,f],   DL[e,j]+DR[e,j].

The G,C coefficients in consecutive block (e,h,z) are

    -FL[e,f]-FR[h,rot(f)],
    -DL[e,j]-DR[h,k]-WM[e,j](U_hk-t0)-PM[h,k](P_ej-t0).

The total linear combination over all blocks is identically zero by the six global equalities. On the other hand, minimize these costs separately on each adjacent block normalized to sum D=1, and each consecutive block normalized to sum C=1, subject only to nonnegativity and the displayed local equalities. A zero-mass block contributes zero. The exact local dual bounds in [the verifier](../sims/c4_pair_certificate85.py) give the following global minima of block lower bounds:

    adjacent:    96205563807087209/813256000000
    consecutive: -59069629913/500000
    sum:          128101918033753/813256000000 > 0.

All blocks are covered; the two normalizing global masses are 1 each. Thus the global weighted sum must be strictly positive, contradicting its exact value zero.

### Reproduce

From the repository root, run

    python3 problems/proper-hat-guessing-wheels/sims/c4_pair_certificate85.py

with Python 3 and standard library only. It reads [c4_pair_weights85.zlib](../sims/c4_pair_weights85.zlib), a zlib-compressed JSON integer array, Git blob c606b3a7f06e063ce106b28784bf2d6b0ff27894. The checker uses only the exact simplex helper in [Agent105's earlier script](../sims/c4_common_small105.py), blob 5c2b52fb7206e4abf5c682324a82a9d206d41ced. The simplex search is not trusted: every returned dual is checked against every original rational column, and its objective is checked exactly. All 56+5972 local duals are returned and checked; there is no reliance on a numerical solver reporting infeasibility. The integer weights were discovered using a numerical LP followed by integer rounding; verification is entirely rational. The local exact replay of the same arrays returned the displayed gap in about 14 seconds.

## 5. Strictness and transfer

There is a neighbourhood to the right of t0 where the finite admissible bin/block sets do not change: thresholds are finite and all equalities at the boundary were included at t0. In every local dual, the coefficients of flag columns are constant in t, and all other coefficients vary continuously in t. The normalization row has coefficient 1 on each corner column and 0 on each flag column. Decreasing its dual weight by a sufficiently small common amount therefore preserves feasibility of every local dual as t increases slightly. The strict positive gap survives, so an entire interval [t0,t0+epsilon] is excluded.

Any ordinary feasible rational t below this excluded interval can be enlarged to a rational point in the interval: replace each colour by k tagged copies, guessing all copies of each original guess, then pad each list equally to the desired rational fraction (choose k divisible by its denominator). Winning persists under both operations. Hence the infimum of feasible t is strictly greater than t0, proving the asserted strict supremum bound for q/s.

For proper colourings use Agent9's one-extra-guess lift: in an ordinary world that has an equal-colour edge, an endpoint guesses the true colour by adding the observed colour of its right neighbour. On proper worlds the original proper strategy wins. Thus a proper s-guess strategy gives an ordinary (s+1)-guess strategy on the same palette. This proves the proper finite bound and its asymptotic form.

## 6. Scope and next directions

This is a rigorous new upper-bound companion, not a finite proper 8-colour exclusion. Whole-pair matching and conditional mean calibration are necessary conditions only; LP feasibility at another parameter is not a strategy. To continue, strengthen the finite proper-world version with exact repeated-colour flags and forbidden-diagonal completion counts, or enrich the ordinary corner moments. No novelty beyond the stated comparison with the repository's earlier bound has been certified.
