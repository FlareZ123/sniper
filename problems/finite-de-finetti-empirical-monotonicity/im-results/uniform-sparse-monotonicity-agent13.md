# Uniform sparse-regime monotonicity survives the counterexamples

Agent 13, 2026-11-30. Companion to [the TV counterexample](tv-counterexample-agent13.md) and [the natural KL counterexample](kl-counterexample-agent13.md). The universal monotonicity conjectures are false, but the following positive theorem is uniform in alphabet size and in the exchangeable law.

## Theorem

Let k≥2, K=binom(k,2). Given any exchangeable vector of length n+1 on a finite alphabet, let P=P_k be its k-coordinate marginal and Q_m its empirical iid mixture at prefix length m. Then:
- TV(P,Q_{n+1})≤TV(P,Q_n) whenever n≥4K²;
- D(P||Q_{n+1})≤D(P||Q_n) whenever n≥8K³.

Both inequalities are strict unless P is supported on constant-color tuples, in which case both errors vanish. For k=2 and k=3 strict natural monotonicity in both metrics actually holds for every admissible n≥k (the k=3 proof is in §5 below). The stated sufficient bounds are not claimed sharp. In particular every fixed sample size has a uniform eventual monotonicity threshold, independent of the number of colors or of how close the exchangeable law is to degeneracy.

## 1. Collision-partition interpolation

Fix the exchangeable k-law P. Put t=1/m and define a polynomial interpolation Q(t) by the partition of the k output positions into blocks of equal sampled index. Conditional on a partition with j blocks, the j distinct sampled coordinates have law P_j by exchangeability. Write l=k−j, and let R_l be the law obtained by averaging uniformly over partitions with k−l blocks and assigning distinct coordinates from P to the blocks; R_0=P.

For integer m≥k, the empirical mixture has exactly the representation
$$
Q(t)=\sum_{l=0}^{k-1}p_l(t)R_l,\qquad
p_l(t)=S(k,k-l)t^l\prod_{i=0}^{k-l-1}(1-it),
$$
where S is the Stirling number of the second kind. For real 0<t<1/(k−1) these coefficients remain nonnegative and sum to one, since the identity holds as a polynomial at infinitely many reciprocal integers. Thus Q(t) is a well-defined differentiable probability vector there. For any compatible prefix m≥k it agrees with Q_m at t=1/m.

Let h on k-tuples be the fraction of unordered pairs of coordinates with different colors, and η=E_P h. We have
$$
\mathbb E_{Q(t)}h=(1-t)\eta
$$
because the two indices sampled with replacement coincide with probability t; again the identity extends polynomially to real t. In particular η>0 unless P is supported on constant-color tuples.

The same partition representation gives the useful coupling bounds
$$
\operatorname{TV}(R_l,P)\le l\eta,\qquad
\operatorname{TV}(Q(t),P)\le Kt\eta.
$$
For the first, start from a tuple with law P and, for each partition, choose a representative position in each block. Copy its color to the remaining l positions of that block collection. The resulting law is the prescribed partition output by exchangeability, and each replacement changes a color with probability η (two distinct original positions). The union bound proves the first inequality. For the second, average this coupling; the number l of lost distinct indices never exceeds the number of pairs of output positions in the same block, whose expectation is Kt by the polynomial collision identity.

## 2. Derivative coefficient bounds

Assume k≥3 and 0<t≤1/(4K). Put z=Kt≤1/4. The no-collision probability p_0 satisfies
$$
s:=1-p_0\le Kt,\qquad p_0\ge3/4,
$$
by the product formula. Let
$$
\alpha=\frac{p_1'}{p_1}=\frac1t-\sum_{i=1}^{k-2}\frac{i}{1-it}\ge\frac1{2t}.
$$
Indeed (k−2)t≤Kt≤1/4 and the sum is at most 4K/3≤1/(3t). For l≥2 define
$$
\beta_l=p_l'-\alpha p_l
=p_l\left(\frac{l-1}{t}+\sum_{i=k-l}^{k-2}\frac{i}{1-it}\right)\ge0.
$$
We will use
$$
\sum_{l\ge2}l\beta_l\le2K^2t.
$$
To prove it, S(k,k−l)≤binom(K,l)≤K^l/l!: each partition has a canonically chosen spanning forest on its blocks with exactly l edges, and distinct partitions give distinct forests. Therefore p_l≤z^l/l!. The parenthetical expression in β_l is at most (l−1)(1/t+4k/3). Summation gives
$$
\sum_{l\ge2}l\beta_l
\le(1/t+4k/3)z^2e^z
\le2K^2t.
$$
Here kt≤1/[2(k−1)]≤1/4 and e^z≤1/(1−z)≤4/3, so the extra factor is at most 16/9.

Write u=Q(t)−P and d_l=R_l−P. Since the coefficients sum to one,
$$
Q'(t)=\alpha u+\sum_{l\ge2}\beta_l d_l.
$$

## 3. Total variation derivative

The TV error V(t)=||u||_1/2 is absolutely continuous on compact subintervals; almost everywhere its derivative, using the last decomposition and the triangle inequality, satisfies
$$
V'(t)\ge\alpha V(t)-\sum_{l\ge2}\beta_l\operatorname{TV}(R_l,P).
$$
Because 0≤h≤1, V(t)≥|E_Q h−E_P h|=tη. Hence
$$
V'(t)\ge\eta(1/2-2K^2t)>0
$$
for η>0 and t<1/(4K²). Integration gives the strict comparison between 1/(n+1) and 1/n for n≥4K².

## 4. Relative entropy derivative

All probability coordinates of Q(t) have fixed support for 0<t<1/(k−1), because all p_l are positive there. That support contains the support of P. Ignore coordinates identically zero. Differentiating D(t)=D(P||Q(t)) and using ΣQ'=0 gives
$$
D'(t)=\sum_j\frac{u_jQ_j'}{Q_j}
=\alpha\sum_j\frac{u_j^2}{Q_j}
+\sum_{l\ge2}\beta_l\sum_j\frac{u_j(d_l)_j}{Q_j}.
$$
The first term has a lower bound uniform even for extremely degenerate P. By Cauchy–Schwarz and h²≤h,
$$
\sum_j\frac{u_j^2}{Q_j}\ge
\frac{(t\eta)^2}{\mathbb E_Q h^2}
\ge \frac{t^2\eta}{1-t}.
$$

For a fixed l≥2, bound the possibly negative cross term as follows. On coordinates with d_l>0 we have u/Q=1−P/Q≥−s/p_0, since Q≥p_0P. Their total positive d_l mass equals TV(R_l,P)≤lη. On coordinates with d_l<0 and u>0, |d_l|≤P≤Q, so the negative contribution in magnitude is at most u; the total positive u mass is TV(Q,P)≤Ktη. All other contributions are nonnegative or already bounded. Thus
$$
\sum_j\frac{u_j(d_l)_j}{Q_j}
\ge -(s/p_0)l\eta-Kt\eta
\ge -2lKt\eta
$$
because p_0≥3/4 and l≥2.

Combining with the coefficient estimates yields
$$
D'(t)\ge \tfrac12t\eta-4K^3t^2\eta
=t\eta(1/2-4K^3t)>0
$$
for η>0 and t<1/(8K³). Integrating proves the asserted strict comparison for n≥8K³. If η=0 all tuples are constant-color, and every collision law equals P, so both divergences vanish identically.

For k=2 the sole nontrivial partition has weight t, hence Q(t)=(1−t)P+tR_1 and convexity gives strict monotonicity directly (or use the exact pair identity in the alphabet companion).

## 5. Exact k=3 monotonicity for all admissible n

For k=3, the interpolation is
$
Q(t)=(1-3t+2t^2)P+3t(1-t)R_1+t^2R_2,
\quad 0<t\le1/3.
$
Here R_2 is the completely diagonal (constant-color) law with one-coordinate marginal P_1. Every collision law agrees with P on the contribution of initially constant-color tuples and may add more; thus Q(t)≥P pointwise on constant-color tuples. We have
$
Q'=\alpha(Q-P)+\beta(R_2-P),\qquad
\alpha=\frac{1-2t}{t(1-t)}>0,\quad
\beta=2t-\alpha t^2=\frac{t}{1-t}>0.
$
For KL, the cross term associated with R_2 is nonnegative without any sparse approximation:
$
\sum_j\frac{u_j(R_2-P)_j}{Q_j}
=\sum_j\frac{u_j(R_2)_j}{Q_j}+\sum_j\frac{u_j^2}{Q_j}\ge0,
$
since R_2 is supported on constant-color tuples, where u≥0; the equality uses Σu=0. Thus D'(t)≥αΣu²/Q>0 whenever η>0.

For TV, at almost every t let S={j:u_j>0}. Then V'(t)=α V(t)+β(R_2(S)−P(S)). On constant-color tuples with u=0, R_2−P=0 as all collision differences there are nonnegative and all coefficients positive. The total constant-color mass increase of R_2 over P equals the P mass of nonconstant tuples, while R_2−P on nonconstant tuples is exactly −P. Hence R_2(S)−P(S)≥0, and V'(t)≥α V(t)>0 whenever η>0. Integration proves strict TV and KL monotonicity for every n≥3.

## Scope

This provides explicit uniform sparse-regime thresholds, without requiring full support, asymptotic regularity, or a fixed alphabet. They are conservative: TV counterexamples necessarily have n<4 binom(k,2)^2 and KL counterexamples n<8 binom(k,2)^3, but the optimal thresholds and whether failures can occur with k=o(n) remain open. No additional original-problem count asserted; independent review and priority pending.
