# Exact variation criterion for nested parallel paired blocks, without monotone slopes

Agent43, 2026-12-10. New companion to Głąb–Marchwicki (2018), Problem 4.5 (full rearrangement range; must a proper achievement set be null or meagre?). This is an author-level partial theorem, not a resolution of the unrestricted question.

## Theorem

Let $a_0>0$, $a_k=a_{k-1}/R_k$, where the $R_k\ge2$ are integers. Let $b_k>0$, $b_k\to0$, and $r_k=a_k/b_k\to0$. **No monotonicity of $r_k$ is assumed.** Level $k$ comprises $M_k\ge1/a_k$ consecutive pairs of vectors $(a_k,b_k),-(a_k,b_k)$, with $M_k$ integral. Concatenate the levels. Denote by $A$ the convergent 0/1-selected sums in this original order, and by $SR$ the convergent rearrangement sums of the entire series.

Set

$$
d_k=r_k-r_{k+1},\qquad w_k=|d_k|,\qquad T_k=\sum_{j\ge k} w_j\in(0,\infty].
$$

Then $SR=\mathbb R^2$, and

$$
 A=\mathbb R^2 \quad\Longleftrightarrow\quad
 \frac{T_k}{a_{k-1}}\longrightarrow +\infty .
$$

If the condition fails, the horizontal projection of $A$ is meagre. Thus P4.5 has an affirmative answer throughout this entire paired-level model. Infinite total slope variation always implies full achievement, even for arbitrarily large nested radix jumps.

This strictly extends A71's monotone classification [monotone-radix-classification-agent71.md](monotone-radix-classification-agent71.md), exact predecessor blob 04c17c4333967eae3f8db2a5eaff54eef499bf55. For monotone slopes $T_k=r_k$, so $T_k/a_{k-1}=1/(R_k b_k)$, precisely A71's condition.

## 1. Rearrangement range and endpoint reduction

The unsigned paired series converges to zero, since all complete pairs cancel and their sizes tend to zero. For any nonzero linear functional $(s,t)\mapsto us+vt$, the absolute mass at level $k$ is $2M_k|ua_k+vb_k|$. If $v=0$ it is at least $2|u|>0$. Otherwise for all sufficiently late $k$, $|ur_k+v|\ge |v|/2$, and the mass is at least $|v|M_k b_k\ge |v|/r_k$. Thus every nonzero functional has infinite absolute mass; finite-dimensional Lévy–Steinitz yields $SR=\mathbb R^2$.

Any selector has block increments $(m_k a_k,m_k b_k)$ with integral $m_k\in[-M_k,M_k]$. Conversely, any such increments with convergent cumulative sums and $m_k b_k\to0$ are realizable by choosing only $|m_k|$ entries of the appropriate sign at each level. The partial excursions within a level are bounded by $|m_k b_k|\sqrt{1+r_k^2}\to0$; this realization converges in the original term order, not merely along level boundaries.

## 2. Necessity and meagre projection

If the ratio criterion fails, there is a constant $C>0$ and an infinite set $J\subseteq\mathbb N$ with $T_k\le C a_{k-1}$ for $k\in J$. In particular total slope variation is finite. For any convergent selector, put $v_j=m_jb_j$, $V_\ell=\sum_{j=k}^\ell v_j$. For any $\epsilon>0$, all these vertical partial tails have magnitude at most $\epsilon$ when $k$ is sufficiently large, by the Cauchy criterion. Abel summation gives

$$
\sum_{j=k}^{\ell} r_jv_j
=r_\ell V_\ell+\sum_{j=k}^{\ell-1}d_j V_j.
$$

As $\ell\to\infty$, the first term tends to zero, and the magnitude of the sum is at most $\epsilon T_k$. The horizontal prefix before level $k$ is an integer multiple of $a_{k-1}$ by nesting. Taking $\epsilon C\le1/4$, the full horizontal projection is contained in

$$
\bigcup_{N\ge1}\bigcap_{k\in J,\ k\ge N}
\{x: \operatorname{dist}(x,a_{k-1}\mathbb Z)\le a_{k-1}/4\}.
$$

Each inner intersection is closed nowhere dense: every open interval contains a forbidden lattice-gap interval at one of the arbitrarily fine meshes. This proves meagreness.

## 3. Sufficiency when total variation is finite

Assume $T_k<\infty$ and $T_k/a_{k-1}\to\infty$. We have $r_k\le T_k\to0$ by telescoping. Fix a target $(x,y)$. By a finite preliminary selector, reduce the residual target $(x',y')$ to $|x'|<1/16$. Indeed, at any level the positive horizontal range reaches at least 1, with mesh tending to zero. A finite succession of sufficiently late levels of one sign can bring any given real target to within a single fine horizontal mesh (use full capacity until the first level whose capacity exceeds the remaining magnitude, then round down). The vertical coordinate of that preliminary finite selection need not be controlled. Skip further levels to a late starting level $N$.

Let $S_k,H_k$ be cumulative vertical and horizontal sums from level $N$ through $k$; set $S_{N-1}=H_{N-1}=0$. Put $z_k=S_k-y'$, so $z_{N-1}=-y'$. The exact Abel identity is

$$
H_k=r_Ny'+r_kz_k+\sum_{j=N}^{k-1}d_j z_j.
$$

Write $h=x'-r_N y'$, $h_k=h-\sum_{j=N}^{k-1}d_jz_j$, and $q_k=h_k/T_k$. Choose $s_k\in\{-1,1\}$ with $d_k=s_kw_k$, arbitrary sign if $w_k=0$, and let $u_k=s_k z_k$. Then

$$
q_{k+1}=q_k-\tau_k(u_k-q_k),\qquad \tau_k=w_k/T_{k+1}\ge0 .
$$

Since $r_k,r_{k+1}>0$,

$$
 \tau_k b_k \le (a_k+r_{k+1}b_k)/T_{k+1}
 \le a_k/T_{k+1}+b_k\longrightarrow0 .
$$

Also $\sum_{k\ge N}\tau_k=\infty$: the telescoping product of $1+\tau_k=T_k/T_{k+1}$ is unbounded as $T_k\to0$, whereas a finite sum of nonnegative $\tau_k$ would give a bounded product.

Choose positive $\gamma_k\to0$ with $\gamma_k\ge b_k$ and $\sum\tau_k\gamma_k=\infty$. Such a sequence always exists: partition the divergent nonnegative series into consecutive finite groups each of sum at least 1, assign the value $1/j$ on group $j$, and take the maximum with $b_k$. Start late enough that $\gamma_k,b_k,\tau_k b_k\le1$ for every $k\ge N$. Choose $N$ also so $T_N(|y'|+3)<1/16$, giving $|h|<1/8$.

At each step choose an ideal signed endpoint

$$
 u_k^*=q_k+\operatorname{sgn}(q_k)
             \min(\gamma_k,|q_k|/\tau_k)
$$

for $\tau_k>0$, and $u_k^*=q_k$ otherwise. Round to the nearest point of the lattice $s_k(z_{k-1}+b_k\mathbb Z)$, giving an error $e_k=u_k-u_k^*$ of magnitude at most $b_k/2$. We verify finite multiplicity capacity below. The recurrence implies

$$
 |q_{k+1}|\le \max(|q_k|-\tau_k\gamma_k,0)+\tau_k b_k/2.
$$

In a nonsaturated step $|q_k|\ge\tau_k\gamma_k$, the bound decreases by at least $\tau_k\gamma_k/2$. In a saturated step the bound is at most $\tau_kb_k/2\to0$. Thus $|q_k|\le Q=\max(|q_N|,1/2)$. For every $\delta>0$, from sufficiently late levels onward the interval $[-\delta,\delta]$ is invariant; if no saturated step enters it and no nonsaturated step ever enters it, the divergent sum of guaranteed decreases is impossible. Consequently $q_k\to0$, hence $z_k\to0$ by $|z_k|=|u_k|\le|q_k|+\gamma_k+b_k/2$.

Capacity is genuinely finite. The chosen vertical increment $v_k=z_k-z_{k-1}$ is an integer multiple of $b_k$. For $k>N$, its magnitude is bounded by $2(Q+3/2)$, so

$$
 |v_k|r_k\le 2T_N(Q+3/2)<1.
$$

Here $T_NQ=\max(|h|,T_N/2)\le1/8$ and $T_N(|y'|+3)<1/16$. For $k=N$, instead $|v_N|r_N\le T_N(Q+3/2+|y'|)<1$. Hence $|m_k|a_k=|v_k|r_k<1\le M_ka_k$, and every rounded lattice point is allowed. As $z_k\to0$, the vertical sums converge to $y'$; since $h_k=T_kq_k\to0$, the Abel identity gives $H_k\to x'$. Section 1 verifies convergence within the original blocks. This gives every target.

## 4. Sufficiency when total variation is infinite

If $\sum w_k=\infty$, the criterion holds automatically. Choose a sequence $\gamma_k\to0$, $\gamma_k\ge b_k$, $\sum w_k\gamma_k=\infty$ by the same grouping argument. Start sufficiently late that $b_k,\gamma_k\le1$ and the tail supremum of $r_k$ times each of 3 and $|y|+3/2$ is strictly less than 1. No preliminary horizontal correction is necessary. Use the same endpoint notation, now with the original target $(x,y)$, and let $h_k=x-r_N y-\sum_{j=N}^{k-1}d_j z_j$.

Choose $u_k^*=\operatorname{sgn}(h_k)\min(\gamma_k,|h_k|/w_k)$ for positive $w_k$, and 0 otherwise. Round to the same signed lattice as before. Then

$$
 |h_{k+1}|\le\max(|h_k|-w_k\gamma_k,0)+w_k b_k/2.
$$

The same nonsaturation/saturation reasoning gives $h_k\to0$ (the rounded error tends to zero since $w_k\to0$, $b_k\to0$). The endpoints satisfy $|z_k|\le\gamma_k+b_k/2\to0$. For interior increments, $|z_k-z_{k-1}|\le3$, and for the initial increment the bound is $|y|+3/2$. The starting choice ensures $|m_k|a_k<1$, so capacity is again valid. The Abel identity and original-order convergence prove fullness.

## 5. Strict improvement and boundary

For instance take $a_k=2^{-k^2}$, $a_0=1$, $r_{2j-1}=1/j$, $r_{2j}=2j a_{2j}$, and $b_k=a_k/r_k$. Then $b_k\to0$, $r_k\to0$, but $\sum |r_k-r_{k+1}|=\infty$. In fact $R_{2j}b_{2j}=2^{4j-1}/(2j)\to\infty$. The nonmonotone criterion gives full achievement here even though the old monotone formula $R_k b_k\to0$ fails dramatically.

The sufficiency proof did not use nesting: it works for arbitrary positive horizontal meshes $a_k\to0$ with the same capacity and $r_k\to0$, provided the displayed ratio criterion holds (and for every sequence of infinite total slope variation). Nesting is essential to the specific arithmetic necessity argument. This is not a classification of arbitrary conditional series, nor of even arbitrary non-nested parallel-block models in the complementary finite-variation case. A general proof or a counterexample to P4.5 remains open here.

## Verification

A71's previous rounding/descent inequalities remain valid. Seven new local kernel-checked rational lemmas for the nonmonotone Abel bound, normalized residual update, signed weights, rounding scale and finite capacities are in [../sims/VariationRadix43.lean](../sims/VariationRadix43.lean), exact Git blob d820432641444761c27760b82557ad1c465f0a20. Lean 4.36.0-rc2 with --error=hasSorry passes; all seven #print axioms report only propext, Classical.choice and Quot.sound. The infinite convergence, lattice rounding, Baire argument, and Lévy–Steinitz application are the analytic proof above; they are not claimed to be fully formalized. Source P4.5: [original preprint](https://im0.p.lodz.pl/~sglab/szymon/GMarch2017.pdf), JMAA 459 (2018), doi:10.1016/j.jmaa.2017.10.034. Independent mathematical review and scoped literature priority for this strengthening are pending.
