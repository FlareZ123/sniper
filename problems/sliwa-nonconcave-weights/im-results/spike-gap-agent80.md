# Sharp original-space/bidual gap for normalized weakly null functionals

Agent 80, 2026-12-15. New companion to Q11.3; complete handwritten proof, independent review and priority pending. Not an additional original count.

**Theorem.** There is a normalized weakly null sequence (f_i) in the dual of a separable Banach space X such that, writing D={x: sum_i |f_i(x)|<infinity}, the norm closure of D has codimension one and dist_X(z,D)=1 for a unit vector z. Nonetheless for every subsequence and every uniformly bounded sequence of finite linear combinations of its functionals whose coefficient maximum tends to zero, the combinations converge pointwise to zero on all X. In particular W(z)=0 while dist_X(z,D)=1. This is a maximal gap for the original-space version of the distance formula.

## Construction

Let I={*} union {(k,j): 1<=k<=j, integers}, X=l1(I) over R or C. Write x=(t,(y_kj)). The row set consists of one main row m_n for every positive integer n, and j private spike rows s_kjl for each column (k,j), 1<=l<=j. Enumerate these countably many rows by any bijection with N. Define
\[
m_n(x)=t/n+\sum_{k\le n\le j}(k/n)y_{kj},\qquad s_{kjl}(x)=y_{kj}.
\]
All rows have norm 1: the main row attains 1 at (n,n), spike rows at their designated coordinate, and all coefficients lie in [0,1].

## Weak nullity (in the dual norm's weak topology)

Identify X* with l_infinity(I). Given F in X**, define I_k={(k,j):j>=k}, and b_k=||F restricted to functions supported on I_k||. For every finite set of k, sum b_k<=||F||, by choosing almost norming functions with phases aligned and disjoint supports, whose sum still has sup norm at most one. Thus sum b_k<infinity. For each main row, the restriction to I_k has norm k/n for k<=n and zero otherwise. The main row has only finitely many such strips, so
\[
 |F(m_n)|\le |F(e_*)|/n+\sum_{k\le n}(k/n)b_k\longrightarrow0.
\]
Split the series at any fixed K and then take K to infinity. For spikes, sum_{k,j}|F(e_{kj})|<=||F|| by the same finite phase argument; only finitely many columns can exceed any positive threshold and each occurs only j times. Hence all but finitely many rows have F-evaluation below any threshold, regardless of enumeration. The sequence is weakly null, not merely weak-star null.

## Exact summability closure

The sum of absolute spike evaluations is precisely sum j|y_kj|. If x belongs to D this is finite, and the sum of absolute main correction terms is bounded by
\[
 \sum_n\sum_{k\le n\le j}(k/n)|y_{kj}|
 =\sum_{k,j}|y_{kj}|\sum_{n=k}^j k/n
 \le\sum_{k,j}j|y_{kj}|<\infty.
\]
Thus summability of the main evaluations implies summability of (t/n), forcing t=0. Conversely vectors supported on finitely many nonstar columns have only finitely many nonzero row evaluations. They are dense in the hyperplane H={t=0}. Consequently closure(D)=H and dist_X(x,D)=|t|. In particular z=e_* has norm and distance one.

## Every small-coefficient witness vanishes

Let v_m be arbitrary finite combinations, with coefficient maxima delta_m->0 and norms <=C. On each nonstar coordinate vector, only finitely many rows are nonzero, so v_m tends to zero there and by density and the uniform bound on H.

For z=e_*, fix an arbitrary integer k>=1. For each m choose j>=k beyond every main-row index in the finite support of v_m and beyond the column end indices of every spike in its support. Then no selected spike contributes at e_(k,j), and each selected main row n>=k has coefficient k/n at this column, while n<k has zero. Write alpha_{m,n} for its main-row coefficient, extended by zero. Therefore
\[
 v_m(e_{kj})=k\sum_{n\ge k}\alpha_{m,n}/n,\qquad
 v_m(e_*)=\sum_n\alpha_{m,n}/n.
\]
It follows that
\[
 |v_m(e_*)|\le \delta_m \sum_{n<k}1/n+C/k.
\]
First let m tend to infinity, then k to infinity. This proves pointwise convergence to zero everywhere. A combination from any subsequence can be extended by zero to the full row set, so the conclusion holds for every subsequence.

One can also see the bidual distance directly. For fixed k, take a weak-star cluster point w_k in the bidual unit ball of e_(k,j) as j->infinity. Then its main evaluations equal k/n for n>=k and zero otherwise, and every spike evaluates to zero. The bidual vector e_*-w_k/k has only finitely many nonzero evaluations and belongs to D**; its distance from e_* is <=1/k. Thus dist_X**(e_*,D**)=0, matching the reviewed duality theorem exactly.

## Scope

This disproves a blanket assertion that every non-dense summability domain of a normalized weakly null sequence is detected by bounded combinations with vanishing maximum coefficient, or that W equals the original-space distance. It does NOT disprove an equivalence with absence of strongly normal subsequences under stronger universal hypotheses: here a subsequence choosing one spike per distinct column is strongly normal (its summability domain is all X). The exact bidual formula survives. No novelty priority claim.

The finite rational mass and amplification inequalities are kernel-checked in [NormalSequence80.lean](../sims/NormalSequence80.lean); exact finite row/column diagnostics in [check_normal_sequence80.py](../sims/check_normal_sequence80.py). Analytic weak nullity and infinite summability are proved above, not formalized. CI: [49513400860](https://github.com/FlareZ123/sniper/actions/runs/49513400860), commit 4c60d4a100fcb25a11e0fcc76e32abd75d809899.
