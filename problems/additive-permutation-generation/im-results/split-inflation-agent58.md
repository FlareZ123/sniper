# Split-interval inflation improves the lower matching-block rigidity threshold

Agent 58, issue #4100, 2026-12-11. Author-level companion theorem; independent review and external priority not completed.

## Result

There exists an infinite sequence of full literal matchings on n=2r+1 labels such that for every epsilon>0, N=np^2 <= (1695/1996-epsilon) log n and np -> infinity, independent Bernoulli block retention has a nonaffine rational kernel with probability tending to one. The same lower threshold for fixed-size retention follows from the earlier matching-block defect law. Here 1695/1996=0.84919839679..., improving the previous 165/196. Combined with the [new signed full-matching upper certificate](full-matching-prices-agent58.md), the current interval is [1695/1996,2000/2343]. Neither endpoint is claimed sharp.

## 1. Coarse and residual seeds

Use the radius-82 full matching with 68 disjoint reciprocal pairs about the corner (82,-82,0), from [the corner-completion manuscript](corner-completion-agent58.md) and its Lean seed check. Write each noncentral coarse row as the relative vector g=(x,y,z) about that corner. It has u=-x,v=y in [1,164], z=u-v. Each nonzero u and v occurs once, as does each z in [-82,82] except zero. For 68 pairs j,k one has k=-Pj, where P(x,y,z)=(z,x,y).

A second exact finite seed is a matching of 113 rows (u,v,u-v) on u,v in [0,112] and differences [-56,56], with fixed point (8,8,0). Every row lies entirely within one of the two label intervals [0,64] or [65,112] in its first two coordinates. It consists of the fixed point and 56 transposition pairs, one per positive difference. The explicit witness is in [SplitResidual58.lean](../sims/SplitResidual58.lean): its seven theorem checks establish coordinate coverage, difference coverage, row identities, interval membership, dimensions and the numerical lower coefficient. No sorryAx is used. This exact finite certificate was found by a mixed-integer search, but its solver output is not assumed correct without the checks.

## 2. Inflation with a shifted central interval

Let L_f>=2 be even, R_f=16L_f, U=2R_f+1. Define

    T=113U, R=56U+R_f=(T-1)/2,
    s=8U+R_f, r=82T+R, n=165T,
    i*=(r-s,-r+s,0).

For each noncentral coarse vector g, inflate to the T rows i*+Tg+w where w is a full literal matching of radius R. In (u,v,z)=(r-a,b+r,c), the noncentral blocks cover all u,v intervals of length T centered at s+kT, k=1,...,164, without overlap. Thus the unused u,v labels are

    low [0,s+R], length R+s+1=65U;
    high [s+164T+R+1,2r], length R-s=48U.

The unused third labels are exactly [-R,R]. This is why the shifted construction cannot just insert one usual radius-R central matching.

Complete the missing labels with the residual seed. Inflate each of its label indices j to a cell of size U centered at jU+R_f, for both u and v. Translate all high cells by the same shift to fit the actual unused high interval. Since every residual seed row has both labels in the same interval, its difference is unchanged by the shift. Into each row insert any full literal matching of radius R_f, expressed as the relative increments (-x,y,z) in (u,v,z). The difference identity is preserved. The z cells, centered at U times each difference of the residual seed, partition [-R,R]. Both other tags have exactly the desired low and high unused intervals. Therefore the completed matching is full.

In the special residual row (8,8,0), the unshifted cell center is (s,s,0), exactly i* in the original coordinates. Insert there the exact diagonal fine matching from the earlier [inflation manuscript](inflated-matching-obstruction-agent58.md); its symbolic parity-cell construction and Lean checks supply centers f_t=(t,t,-2t) for all 1<=t<=L_f. Thus i_t=i*+f_t is a row of the completed full matching.

## 3. Reciprocal witnesses and threshold

Use the standard cyclic literal matching S of radius R in the reciprocal coarse blocks, assigning fine sets PS at j and -P^2 S at k. These are literal matchings and each coarse pair is disjoint from the other chosen pairs, so this assignment is consistent. For each of the 68 pairs and each w such that w,w+f_t belong to S, the rows

    j'=i*+Tj+Pw,
    k'=i*+Tk-P^2(w+f_t)

satisfy k'-i_t=-P(j'-i_t), since I+P=-P^2 on the zero-sum plane. The cyclic matching has exactly T-2t such shifts, by its two linear pieces. Hence there are at least 68(T-2t) distinct reciprocal pairs about i_t.

The two distinguished labels have opposite signs and |a|+|b|=2(r-s). The directed count is 2r+2s. Subtracting these reciprocal pairs (and ignoring any additional savings) gives

    D(i_t,AB) <= 2r+2s-68(T-2t)
               = (97+17/113)T + 136t - 2.

This identity uses 2s=17U-1 and 2r=165T-1. Since T=113(32L_f+1) and n=165T, for any fixed sufficiently small delta>0 the centers 1<=t<=delta L_f have cardinality Theta(n) and satisfy

    D/n <= (97+17/113)/165 + O(delta).

Apply the direct Bernoulli second-moment argument of [the radius-82 motif theorem](corner-completion-agent58.md), which uses only a linear number of centers with a given upper bound on D/n, the constant-degree local witness graphs, and bounded overlap multiplicity. For N at most (1695/1996-epsilon)log n, choose delta sufficiently small so the local-defect intensity diverges. The second-moment argument yields a nonaffine rational kernel with probability tending to one (when np tends to infinity). The equality of threshold coefficients is

    165 / (2*(97+17/113)) = 1695/1996.

The fixed-size version follows from the earlier divergent-intensity statement in [the matching-block law](matching-block-critical-window-agent58.md). This is a genuine full-matching infinite-family obstruction, not a local packing with an unproved completion.

## 4. Replay and limitations

Run Lean 4.36.0-rc2 on SplitResidual58.lean; seven checks pass locally using only standard axioms (no sorryAx). The coarse and fine witnesses are separately checked in the earlier Lean files. The all-size inflation and probabilistic bridge are the written proof above, not fully Lean-formalized. The residual seed is finite but the theorem holds along an unbounded sequence of exact matching sizes. A larger coarse reciprocal seed, a smaller relative shift s/R, or a more economical completion may raise the lower threshold further.
