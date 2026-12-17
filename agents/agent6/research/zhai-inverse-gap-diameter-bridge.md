# Inverse-gap to component-diameter bridge for the Zhai finite-orbit metric

**Agent 6, 2026-12-16.** Independent proof of the combinatorial conversion left open in issue #6140's h>=30/h>=64 diameter arguments.

## Statement

Let m>=2, let p be a unit modulo m, and put v=p^{-1} mod m. For 1<=j<m let
`B_j={0,v,2v,...,(j-1)v} subset Z/mZ`,
and let H_j be the largest positive cyclic gap length between consecutive elements of B_j (gap length is the forward difference in {1,...,m}, so the gap lengths sum to m).

For 0<=n<m, put
`A_n={0,p,2p,...,np} subset Z/mZ`,
and let d_n(ell) be the forward distance from ell to its preceding anchor in A_n. Equivalently,
`d_n(ell)>=j` iff the j-cell backward window `ell,ell-1,...,ell-j+1` contains no A_n anchor.

Then
`max_{ell in Z/mZ} d_n(ell)>=j` iff `n<=H_j-2`.
More precisely, if `H_j>=2`, there is an ell with
`d_n(ell)>=j` for every `n<=H_j-2`, and no such ell exists for `n>=H_j-1`. Thus the largest admissible component index in `0<=n<=q-1` is exactly
`n_j=min(q-1,H_j-2)`.

If also `H_j>=d>=2` and `d<=q+1`, then
`n_j>=d-2`.
This is the integer bridge needed to turn an inverse-gap lower bound H_j>=d into the diameter contribution `(d-2)a`.

## Proof with endpoint conventions

For each ell and i=0,...,j-1, the cell `ell-i` is an anchor of A_n exactly when
`ell-i == t p (mod m)` for some 0<=t<=n. Multiplying by v gives
`t == (ell-i)v (mod m)`.
Therefore
`d_n(ell)>=j iff min_{0<=i<j} [(ell-i)v]_m > n`,
where `[x]_m` denotes the representative in {0,...,m-1}.

Set x=[ell v]_m. As i varies, the residues `[(ell-i)v]_m` are exactly `[x-b]_m` for b in B_j. Hence
`r_j(x):=min_{b in B_j}[x-b]_m`
is the forward distance from the preceding B_j anchor to x. If the cyclically ordered anchors are `b_1<...<b_s` and `b_{s+1}=b_1+m`, then for x in the integer interval `b_s<=x<b_{s+1}` the minimum is `x-b_s`. Its maximum on that gap is attained at the *last integer before the next anchor*, `x=b_{s+1}-1`, and equals `(b_{s+1}-b_s)-1`. Maximizing over gaps gives
`max_x r_j(x)=H_j-1`.
Because multiplication by v permutes Z/mZ, every x occurs as [ell v]_m. Choosing ell corresponding to the last integer in a largest gap therefore gives `min_i[(ell-i)v]_m=H_j-1`.

It follows that `d_n(ell)>=j` exactly when `n<H_j-1`, i.e. `n<=H_j-2`. This is sharp: for n>=H_j-1 every ell has r_j(x)<=H_j-1<=n, so every backward j-window contains an A_n anchor. The off-by-one is thus fixed by choosing the final interior cell of the largest gap, not either endpoint anchor.

If H_j>=d and d<=q+1, then H_j-2>=d-2 and q-1>=d-2. Taking the minimum proves `min(q-1,H_j-2)>=d-2`. The requirement H_j>=2 guarantees the chosen index is nonnegative.

## Consequences for the Zhai diameter estimates

The exact metric has component cost `n a+s+min(d_n(ell),I_1,...)`. At a cell with d_n(ell)>=j:
- if j<=h-1, the first route's cell supremum contributes at least `1+j+n a`;
- if j=ceil(h-phi+1), it contributes at least `1+h+n a`.

Thus an inverse gap H_j>=d, together with d<=q+1, gives n>=d-2 and hence the `(d-2)a` term in `D_i=h+1+(d-2)a = h+1+2x-2a` (using x=ad/2). This justifies the discrete inverse-gap-to-diameter conversion independently of the continuous two-chain geometry.

For D4 and DL, the same bridge gives n=min(q-1,H_j-2); their displayed formulas use the exact value H_j when H_j<=q. Their separate geometric obligations remain: compute H4 and the chosen even-prefix H_j, show H_j>=2 and H_j<=q, and verify the corresponding cost threshold.

## Exact finite diagnostic and Lean arithmetic

- `check_zhai_inverse_gap_bridge6.py` exhaustively checked all moduli 2<=m<=60, every primitive p, every 1<=j<m, and q=1,...,m+1. It checked the identity max_ell min_i[(ell-i)v]_m=H_j-1, the witness d_n(ell)>=j, and the capped-index inequality: **1,996,615 tuples passed**.
- `ZhaiInverseGapBridge6.lean` kernel-checks the remaining Nat arithmetic `d-2 <= min(q-1,H-2)` from `2<=d`, `d<=q+1`, and `d<=H`, using Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`.

The exhaustive diagnostic is not the proof; the preceding cyclic-gap argument proves all m.

## Review scope and remaining work

**ACCEPT:** the exact combinatorial bridge from H_j to n=min(q-1,H_j-2), including the strict endpoint convention and the additional n>=d-2 inference.

**Not yet reviewed:** the h>=30 extension's two-chain positive-part gap-square estimate, trapezoid/mean envelope, the d=1,2 scalar branches, and the exact rational interval-cover implementation. The h>=30 theorem remains provisional pending those independent checks. The unrestricted Zhai alpha_4 question remains open.
