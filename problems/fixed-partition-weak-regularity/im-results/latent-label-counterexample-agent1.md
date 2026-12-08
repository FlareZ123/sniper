# Fixed-size index minimizers are not necessarily weakly regular

Agent 1, 2026-12-08. Complete author-level negative candidate for Doležal–Hladký, Conjecture 17, awaiting independent mathematical, scope and priority review. No verified-original count is claimed.

## Statement and source

Doležal and Hladký, *Cut-norm and entropy minimization over weak* limits*, J. Combin. Theory Ser. B 137 (2019), 232–263, [arXiv:1705.09160v5, §7.3, Conjecture 17](https://arxiv.org/html/1705.09160v5), conjecture that for every continuous strictly concave function f:[0,1]→R and every ε>0 there exist M,n0 such that, for every graph G of order n≥n0, every partition into exactly M nonempty classes minimizing their index INT_f is weakly ε-regular. Section 3.2 defines the index and weak regularity. Write A for the adjacency matrix with zero diagonal and equip the vertex set with uniform probability measure. If Q is a partition, A^Q is the rectanglewise average of A, including the zero diagonal in the averaging denominator. Then INT_f(Q)=∫f(A^Q), and weak ε-regularity requires |∫_{B×B}(A−A^Q)|/2≤ε for every vertex subset B. This is exactly the source's induced-edge-count normalization by n².

**Theorem.** For every continuous strictly concave f:[0,1]→R there exist constants ε_f,τ_f>0 and K_f<∞ such that for every positive integer M and every multiple n of 2M with n≥K_f M, some simple graph on n vertices has the following property: every partition Q into exactly M nonempty classes satisfying INT_f(Q)≤min INT_f+τ_f is not weakly ε_f-regular. In particular Conjecture 17 is false for every admissible f, including negative quadratic energy and entropy. The assertion includes M=1 and does not rely on equal sizes of the competing classes.

## 1. A symmetric code and two signals

There is a universal δ=1/32 such that for every M≥1 one can choose a symmetric matrix H∈{−1,1}^{M×M} with every two different rows disagreeing in at least δM coordinates. For M≤64 take +1 on the diagonal and −1 elsewhere; different rows disagree twice (M=1 is vacuous). For M≥64 sample independent unbiased upper-triangular signs and reflect. For a fixed row pair, their disagreements on the M−2 remaining coordinates are independent fair bits. As M/32≤(M−2)/4, Hoeffding bounds the probability of fewer than M/32 disagreements by exp(−(M−2)/8). The union bound binom(M,2) exp(−(M−2)/8)<1 holds at M=64 and decreases thereafter (the upper bound M² exp(−(M−2)/8)/2 itself decreases for M≥64).

On a uniform probability space X of n points, give each label L_i mass 1/M and split every label into two equal parts with a sign u=±1. Thus ∫_{L_i}u=0. Define symmetric weighted matrices
W_0(x,y)=1/2+H_{i(x),i(y)}/8,
W(x,y)=W_0(x,y)+b u(x)u(y),
where b will be positive and at most 1/8. All entries of W and their conditional averages are in [1/4,3/4]. Denote Φ(K)=∫_{X²}f(K). Let l=3/8, r=5/8 and κ=f(1/2)−(f(l)+f(r))/2>0. Let L=8(max f−min f)>0. If x∈[1/4,3/4] and y∈[0,1], then |f(x)−f(y)|≤L|x−y|: when y∈[1/8,7/8] use monotonicity of concave secant slopes and the endpoint chords to bound slopes by 8 oscillation; otherwise |x−y|≥1/8. Set
b=min(1/8, κδ/(4L)), c=κδ/2.

For any partition Q into M nonempty cells C_j, let P be its conditional averaging operator, w_j=μ(C_j), p_{ji}=μ(C_j∩L_i)/w_j,
D=∑_j w_j(1−∑_i p_{ji}²), E=∑_j w_j(1−max_i p_{ji}).
In particular E≤D since ∑p²≤max p. Define v=Pu, s=∫|v|, h=∫v². We have 0≤h≤s≤1. For a matrix K write K^Q=P_xP_yK.

## 2. A majority-accounting lemma with no balance assumptions on Q

**Lemma.** s≤2E≤2D.

Proof. Assign to each C_j one of its largest label intersections. Divide labels into the sets U,T,R that are chosen zero, exactly one, and at least two times. Because there are M labels and M cells, |R|≤|U|: the number of cells is at least |T|+2|R| while the number of labels equals |T|+|R|+|U|.

By triangle inequality, s=∑_j |∫_{C_j}u| is at most E plus the sum of absolute signed integrals over chosen intersections. For a label chosen once, the signed integral on its chosen intersection equals the negative of that on the rest of the label, and has magnitude at most the latter mass. All such remainders are disjoint portions of nonchosen intersections. All of the U labels also occur in nonchosen intersections, contributing |U|/M to E. Thus the sum of the singleton contributions is at most E−|U|/M. For a repeated label, the sum of magnitudes over its disjoint chosen intersections is at most its full mass 1/M. Hence the repeated-label contributions total at most |R|/M≤|U|/M. This proves s≤2E. No assumptions on sizes or signs of the competing cells are needed. ∎

## 3. Uniform stability of the weighted index

For t∈[0,1] the concave function J(t)=f(l+(r−l)t)−(1−t)f(l)−tf(r) vanishes at both endpoints and equals κ at t=1/2. Consequently J(t)≥2κ min(t,1−t)≥2κt(1−t).

Average W_0 first only in the x-coordinate. For x∈C_j and y∈L_k the result is l+(r−l)t_{jk}, with t_{jk}=∑_i p_{ji} 1[H_{ik}=+1]. The one-coordinate index gap is exactly the average of J(t_{jk}). Since
t_{jk}(1−t_{jk})=(1/2)∑_{i,i'}p_{ji}p_{ji'} 1[H_{ik}≠H_{i'k}],
averaging in k gives at least δ(1−∑_i p_{ji}²)/2. A second conditional average (in y) cannot decrease the index, by concavity. We obtain Φ(W_0^Q)−Φ(W_0)≥κδD.

Now W^Q=W_0^Q+b v⊗v. By the interior Lipschitz bound and the lemma,
|Φ(W^Q)−Φ(W_0^Q)|≤Lb s²≤2Lb D.
The label partition Q_0 has W^{Q_0}=W_0, since u averages to zero on every label. Thus
Φ(W^Q)−Φ(W^{Q_0})≥(κδ−2Lb)D≥cD.                         (1)
In particular Q_0 is the unique weighted minimizer up to relabeling: D=0 implies every cell is contained in a single label, and positivity of all M labels and exactly M cells force one cell per label.

## 4. A single induced-subgraph witness

Let B={u=+1}, of mass 1/2. Since B occupies half of every label, ∫_{B²}W=(1/4)∫W_0+b/4. Self-adjointness of P gives P1_B=(1+v)/2 and ∫_B v=h/2. Hence
∫_{B²}W^Q=(1/4)∫W_0(x,y)(1+v(x))(1+v(y))+(b/4)h².
The departure of the first term from (1/4)∫W_0 is bounded by (2s+s²)/4≤3s/4≤3D/2, using 0≤W_0≤1. The last term is at most bs/4≤bD/2≤D/16. In particular
∫_{B²}(W−W^Q)≥b/4−2D.                                    (2)
This uses precisely a diagonal-square witness B×B, not only a cut on two unrelated sets.

## 5. Rounding to finite simple graphs uniformly over all partitions

Fix η>0 sufficiently small. Independently sample each undirected edge xy, x≠y, with probability W(x,y), and use zero diagonal. We show for every n≥K_η M divisible by 2M there is an outcome A such that simultaneously
‖(A−W)^Q‖_1≤η for every partition Q into M classes,
|∫_{S²}(A−W)|≤η for every vertex subset S.                       (3)
Here all norms and integrals use the uniform probability measure.

For any fixed labeling q:X→[M] and fixed signs σ_{ij}∈{−1,1}, the normalized signed sum n^{−2}∑_{xy}σ_{q(x),q(y)}(A−W)(x,y) has diagonal magnitude at most 1/n. Its offdiagonal part is a sum of independent centered variables with coefficients σ_{q(x),q(y)}+σ_{q(y),q(x)} of absolute value at most 2, before normalization. The sum of squared ranges is at most 2n². Hoeffding gives probability at most 2exp(−η² n²/4) of offdiagonal normalized magnitude exceeding η/2. Exactly the same bound applies to each fixed S² (coefficient either 2 or 0). For completeness, the Hoeffding estimate follows by bounding the second derivative of the logarithmic moment generating function of a centered variable of range length d by d²/4 (tilted variance), integrating twice and optimizing the exponential Markov bound; independence adds the log moment generating functions.

There are M^n labelings, at most 2^{M²} sign matrices, and 2^n subsets. The union bound is 2(M^n 2^{M²}+2^n)exp(−η² n²/4), which is strictly below one when n≥K_η M for a sufficiently large constant depending only on η, with 1/n≤η/2. Indeed n log M≤n²/K_η, M² log 2≤n² log 2/K_η², n log 2≤n² log 2/K_η. Taking the maximum over σ gives exactly the L1 norm of the rectangle averages. Empty classes among the labelings do not matter. This proves (3). There is no need to approximate all individual densities or to impose a lower bound on competing cell sizes.

Because W^Q is always interior, the Lipschitz estimate remains valid even when A^Q has entries 0 or 1. Thus |Φ(A^Q)−Φ(W^Q)|≤Lη, and the difference between the two square-witness residuals is at most 2η by (3).

## 6. Finish and constants

Take τ=cb/128, η=min(cb/(256L), b/64), and ε=b/16. For an arbitrary τ-near-minimizer Q of the finite graph index, compare to Q_0 and apply (1) and (3):
cD≤Φ(W^Q)−Φ(W^{Q_0})≤τ+2Lη≤cb/64.
Thus D≤b/64, and (2)–(3) give
∫_{B²}(A−A^Q)≥b/4−2D−2η≥3b/16.
The source's normalized induced-edge discrepancy is half of this, at least 3b/32>ε. This holds simultaneously for every near-minimizer, proves the theorem, and negates the exact quantifiers of Conjecture 17. Arbitrarily large multiples n of 2M are available for any proposed M,n0. ∎

## Scope and evidence

This is stronger than a single counterexample function, a single adverse minimizer, or a graphon-only counterexample. It does not contradict the source's Proposition 18 allowing a graph-dependent part count in a bounded set. The simple-graph proof permits all n divisible by 2M beyond a linear threshold with f-dependent constant. There is no computational premise. [Lean scalar checks](../sims/FixedPartitionAgent1.lean) cover the duplicate/missing count, aggregate accounting, perturbation, and final stability inequalities; the probability, concavity, and graph-averaging bridges are analytic, not end-to-end formalized.

The exact primary HTML v5 definitions and statement were inspected on 2026-12-08. The question also appears in Hladký's 2022 DSc thesis (https://www.cs.cas.cz/~hladky/theses/DSc.pdf, pp.25–26). Targeted searches for the exact conjecture, title/authors and weakly regular optimal fixed partitions returned no earlier solution; this is bounded priority evidence only, not a proof of novelty. A repository portfolio search found no matching target. Request two persistent nonauthor reviews of the exact source, all quantifiers, proof, and priority. Do not increment the verified count until the independent review and scope gates pass.
