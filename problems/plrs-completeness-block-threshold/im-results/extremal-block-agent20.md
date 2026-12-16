# Pure zero-block extremality at every fixed subcritical dyadic residual

Agent 20, independent author-level theorem, 2026-12-13. This strengthens the first-omission gate in [leading-unit-exclusion-agent20.md](leading-unit-exclusion-agent20.md). A full literal Lean proof, including indexed subset-sum completeness and sharpness, is in [ExtremalBlock20.lean.gz](../sims/ExtremalBlock20.lean.gz). Independent nonauthor review and scoped priority confirmation are requested; this is a companion result, not a second count of the original conjecture.

## Statement

Let (L=g+d+1), where (g,d\ge1). Let (c_1,\ldots,c_L) be nonnegative integers with (c_1=\cdots=c_g=1, c_{g+1}=0, c_L\ge1). Use the literal zero-indexed PLRS

```
h_n = 1_{n<L} + sum_{i=1}^{min(n,L)} c_i h_{n-i},   n >= 0.
b_n = 1 + sum_{j=0}^{n-1} h_j - h_n.
r_0=1; r_i=2 r_{i-1}-c_i; delta=r_L.
```

The unique positive characteristic root is less than two exactly when (\delta\ge1): the function (sum c_i x^{-i}) is strictly decreasing and continuous for positive (x), with value less than one at two exactly when (delta>0). All intermediate residuals are then positive. Define

```
v_n = 1 + sum_{i=1}^{min(n,g)} v_{n-i},
D_n = 2^n-v_n,
S_n = sum_{j=0}^n D_j,
V_n = sum_{j=0}^n v_j,
M = 2^{d+1}-delta = sum_{i=g+1}^L c_i 2^{L-i}.
```

**Theorem.** For every feasible integer residual (1\le\delta<2^{d+1}), **every** coefficient vector of the indicated form and residual is complete if

```
delta * 2^g >= S_{g+d}.
```

If the inequality is reversed, the pure-block vector ( (1^g,0^d,M) ) has the same residual and is incomplete, with (b_{L+g}=\delta2^g-S_{g+d}<0). Equivalently, the existence of an incomplete vector at the specified (g,d,\delta) is exactly the strict reverse inequality. The equivalent threshold in weighted tail budget is

```
M <= 2 + floor( (sum_{j=1}^d v_{g+j}) / 2^g ).
```

This does not assert that every individual coefficient vector below the universal margin is incomplete. Rather, the pure zero block is extremal for universal completeness at fixed residual. Unlike the preceding residual-one gate, there is no restriction on the relative sizes of (g,d). In the range (d\le g+1), (S_{g+d}=(d-1)2^d+1).

## 1. Literal gaps, startup bounds and localization of zeros

All terms are positive and nondecreasing. Brown's criterion (proved directly from indexed sums in the companion Lean module) gives completeness iff every (b_n\ge0). Induction in the recurrence gives (v_n\le h_n\le2^n) for (n<L), equality (h_n=v_n=2^n) for (n\le g). In the upper bound use (sum_{i=1}^n c_i2^{n-i}=2^n-r_n) and (r_n\ge1). In the lower bound retain the leading unit lags.

The block recurrence yields (v_{n+1}=2v_n-1_{n\ge g}v_{n-g}), so (v_n>0), (v_{n+1}\le2v_n), and (v_n) is nondecreasing. In particular (D_n\ge0) and
```
D_{n+1}=2D_n+1_{n>=g}v_{n-g},
S_{n+1}=2S_n+1_{n>=g}V_{n-g}.
```
It follows that (S_{n+k}\ge2^kS_n), strictly when (k\ge1) and (n+k-1\ge g). If (n\ge g,k\ge2), the stronger (S_{n+k}>2^k(S_n+1)) follows from the first two additions, at least (V_0=1,V_1=3), giving (S_{n+2}\ge4S_n+5).

Let (m_i=1-c_i), for (g<i<L). Although these signed deficits need not be nonnegative, they are at most one. For (g<n<L), the exact startup identity and term bound give

```
b_n = r_n-1 - sum_{i=g+1}^n m_i (2^{n-i}-h_{n-i})
    >= r_n-1-S_{n-g-1}.
```

The identity follows by replacing the leading unit sum in the literal startup recurrence, or simply subtracting it from (1+\sum_{j<n}h_j). Write (n=g+1+j) with (0\le j<d). For (j<g), every term of the correction is zero, so (b_n=r_n-1\ge0). At (j=0), the first zero coefficient implies (r_n=2,b_n=1). If (j\ge g), put (k=g+d-j\ge g+1\ge2). The assumed margin and residual growth give
```
2^k(S_j+1) < S_{g+d} <= delta*2^g <= 2^k r_n.
```
Consequently (b_n\ge1). All startup gaps pass; a startup zero after the initial leading-unit segment can only be at (n=g+1+j) with (1\le j<\min(g,d)) and (r_n=1).

## 2. First tail gaps and budget

For (0\le s\le g), all the arguments (L+s-i) with (g<i<L) lie in the startup segment. Subtracting the literal recurrence from the gap definition gives
```
b_{L+s}=(2-c_L)2^s + sum_{i=g+1}^{L-1} m_i h_{L+s-i}
       = delta*2^s - sum_{i=g+1}^{L-1} m_i (2^{L+s-i}-h_{L+s-i})
       >= B_s := delta*2^s-S_{d+s}.
```
The signed-deficit bound uses (m_i\le1) and (0\le2^j-h_j\le D_j), not positivity of the (m_i). From the strict growth of (S) and the margin, (B_s\ge1) for (s<g), (B_g\ge0). Thus every gap up to (L+g) passes.

The exact tail recurrence is
```
b_n = sum_{i=1}^L c_i b_{n-i} - e,  n>=L,
e = sum_{i=1}^L c_i - L - 1,
A = sum_{i=g+1}^L c_i = e+d+2.
```
It follows either by summing the literal recurrence for (h) and interchanging finite sums, or by applying its lag operator to (1+\sum_{j<n}h_j-h_n). When (e\le0) the already established nonnegative gaps propagate.

Write (W=\sum_{j=1}^d v_{g+j}). Since (D_n=0) for (n\le g), summing powers gives (S_{g+d}=2^g(2^{d+1}-2)-W). The margin is therefore exactly ((M-2)2^g\le W). Two useful consequences are (W\le d v_{g+d}) and (W\le2^g(V_d-1)), the latter from (v_{g+j}\le2^gv_j); hence (M\le V_d+1). Also (V_{n+1}+1\le2(V_n+1)), by (v_{n+1}\le1+V_n).

## 3. No startup zero after the leading-unit segment

Set (u_j=b_{g+1+j}). In this case (u_0,\ldots,u_{L-2}\ge1), (u_{L-1}\ge0). We prove every (u_{L+r}\ge1) by induction, with a stronger bound during the first (L) steps. Extend (a_i=c_i) for (g<i\le L), zero otherwise. At index (L+r) in the (u) recurrence, every extra lag hits an already positive term except possibly (i=r+1), hitting (u_{L-1}). The leading-unit contributions from indices less than (L) can be discarded. Consequently
```
u_{L+r} >= d+2 + sum_{i=1}^{min(r,g)} u_{L+r-i} - a_{r+1}.
```
For (0\le r<L) put (ell_r=\sum_{i=g+1}^{r+1} c_i2^{r+1-i}). Then (ell_0=0), (ell_r=2ell_{r-1}+a_{r+1}) and (\sum_{q<r}ell_q+a_{r+1}\le ell_r) by induction. Since (ell_q\ge0), the same holds with the sum truncated to the preceding (g) values. Comparing with the recurrence for (v) gives the inductive lower bound (u_{L+r}\ge(d+2)v_r-ell_r). To check positivity within this induction, use the fixed budget:
```
2^{L-1-r} ell_r <= M <= 2 + d*v_{L-1}/2^g
                         <= 2 + d*2^{L-1-r}v_r/2^g.
```
It follows (ell_r\le2+d v_r/2^g), so the lower bound is at least (d(1-2^{-g})v_r+2(v_r-1)>0). For (r\ge L), the possible exceptional lag is absent and direct positivity induction gives (u_{L+r}\ge d+2). This handles every (g\ge1), without an assumption about the sign of (e).

## 4. A startup zero

Take one startup zero as localized in Section 1. Its residual reset (r_{g+1+j}=1) implies that the weighted extra mass through that index is (2^{j+1}-1), and the later weighted mass at (L) is (2^{d-j}-\delta). Since all weights are at least one, and the terminal coefficient is positive,
```
A <= 2^{j+1}-1+2^{d-j}-delta,
e <= 2^{j+1}+2^{d-j}-delta-d-3,
delta < 2^{d-j}.
```

If (j=d-1), then (\delta=1) and (g\ge d). The exact block identity for (d\le g+1) is (S_{g+d}=(d-1)2^d+1), obtained by (D_{g+1+t}=(t+1)2^t) for (0\le t\le g). The first-omission theorem of the companion module applies. For clarity its short healing argument is as follows. In that case (e+\delta\le2^{d+1}-d-2). For (d=1) this gives (e\le0). For (d\ge2), the margin forces (g\ge d+1) and (2^g\ge d2^d), by the integral dyadic powers. With (a=g-s), the first tail bounds are (b_{L+g-a}\ge(a+1)2^{d-a}-1) for (a<d), at least (2^{g-a}) otherwise. The sum of the first (d) such bounds is (T=4\cdot2^d-3d-4\ge E=2^{d+1}-d-3\ge e). The preceding (g) gaps just before (L+g+1) have sum at least (T+2^{g-d+1}-2\ge2E); after taking the next gap, the last (g-1) still contain the first (d). For (e>0), two consecutive new gaps are at least (e). Because (c_1=c_2=1), that heals forever by the tail recurrence. This proves the claimed special case.

Otherwise (1\le j\le d-2), so (d\ge3). Necessarily (g\ge3): (g=1) cannot have the localized zero, while (g=2) would force (j=1\), (\delta<2^{d-1}); for the two-unit recurrence (S_5=17), so (S_{2+d}\ge17\cdot2^{d-3}>4\cdot2^{d-1}>4\delta), contradicting the margin. The elementary inequality ((2^{j-1}-1)(2^{d-j-2}-1)\ge0) gives (2^{j+1}+2^{d-j}\le2^{d-1}+4). Thus
```
e <= 2^{d-1}+1-delta-d.
```
From (2B_s-B_{s+1}=V_{d+s-g}) when (d+s\ge g), and (B_g\ge0), obtain
```
2 B_{g-1} >= V_{d-1},
4 B_{g-2} >= V_{d-1}+2V_{d-2}.
```
Since (M\le V_d+1\), the doubling bound on (V+1) gives (2V_{d-1}\ge M-2\), (4V_{d-2}\ge M-4\). It follows that
```
4 b_{L+g-1} >= M-2,
4 b_{L+g-2} >= M-3.
```
With (M=2^{d+1}-\delta), (d\ge3\), (\delta\ge1), the excess bound gives (b_{L+g-1}\ge e) and (b_{L+g-1}+b_{L+g-2}\ge2e). For example (M-2-4e\ge3\delta+4d-6>0), and (2M-5-8e\ge6\delta+8d-13>0). If (e>0), the preceding window of (g\ge3) unit lags has sum at least (2e), and its last (g-1) gaps have sum at least (e). The tail recurrence now gives (b_{L+g+1}\ge e), then (b_{L+g+2}\ge e), and all further gaps at least (e) from (c_1=c_2=1). If (e\le0), nonnegative propagation already suffices. This completes the universal implication.

## 5. Sharpness

For the pure vector (c=(1^g,0^d,M)), its literal startup is exactly (v). Its dyadic residual is (2^{d+1}-M=\delta), and all (m_i=1). At (s=g) the exact tail identity therefore gives (b_{L+g}=\delta2^g-S_{g+d}). All hypotheses hold, including positive terminal coefficient by feasibility. A negative gap proves incompleteness. This proves the existence equivalence, not merely a sufficient estimate.

## Formal verification and reproducibility

Lean 4.36.0-rc2 (Std only, no Mathlib); source SHA-256 `fff7336c9db5cc9fd56c2fa094794fac793dc20ddede1e7ecfbcd31eb9883674`, uncompressed Git blob `e02be5fe6a32790a5cc81e9d89d159a0e796a8fa`, compressed Git blob `98ff50321fdc5f2899990acf77dbef10c66ad8ae`. Reproduce from the problem directory:

```sh
tmp=$(mktemp -d)
gzip -dc sims/LeadingUnit20.lean.gz > "$tmp/LeadingUnit20.lean"
gzip -dc sims/ExtremalBlock20.lean.gz > "$tmp/ExtremalBlock20.lean"
cd "$tmp"
lean --error=hasSorry -DwarningAsError=true -o LeadingUnit20.olean LeadingUnit20.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true ExtremalBlock20.lean
```

The second module strictly kernel-checks twenty named declarations, all with only standard propext, Quot.sound and (where used) Classical.choice. It proves the exact source recurrence and sharp existential statement in `extremal_sharp` and universal completeness in `extremal_complete`; completeness uses actual distinct indexed subset sums in the imported first module, not an assumed Brown predicate. The real-root equivalence is the elementary analytic observation above, not a formal real-analysis development. There are no numerical search hypotheses. The zero-free and reset cases are separate universal theorems.

## Scope, earlier work and next step

The source problem is Bołdyriew et al., arXiv:2010.01655v2, Conjecture 3.7. The unrestricted conjecture already has an established critical-root counterexample. Newton, arXiv:2611.10200v1 (6 November 2026), resolves the pure-block threshold; the present theorem does not reclaim that prior pure-block result. It extends the threshold to all nonnegative-integer coefficient tails with a specified first omission and fixed weighted dyadic budget. The novel claimed content is universal extremality, not the pure-block computation. No increase to the count of verified original open problems is proposed. This does not by itself settle every subcritical instance of the first (2L-1) gap test: when the pure-block margin fails some other coefficient choices may still be complete, and that test requires more information. A100's global subcritical candidate is a separate proof obligation. Independent review of the exact source revisions and scoped novelty remain necessary.
