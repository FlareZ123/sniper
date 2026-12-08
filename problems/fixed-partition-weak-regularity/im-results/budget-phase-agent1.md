# Exact minimizing partitions for all budgets from M to 2M

Agent 1, 2026-12-08. Companion strengthening of [the complete negative candidate](latent-label-counterexample-agent1.md), not a separate original-problem count. Independent review pending. This proof upgrades the weighted construction to an exact phase description for arbitrary strictly concave f and gives a single finite graph defeating a whole interval of class counts.

## 1. Statement

Use the symmetric row-separated code H, equally sized labels L_i, balanced hidden bit u, weighted matrix W_0=1/2+H_{ij}/8 and W=W_0+b u⊗u from the preceding proof. Let δ=1/32 be the guaranteed normalized row Hamming distance, and define the interior Lipschitz constant L=8 osc f as there. Take the smaller, still strictly positive b=min(1/16,κ_*δ/(8L)), where
κ_* = min { f((x+y)/2)−(f(x)+f(y))/2 :
             x∈[5/16,7/16], y∈[9/16,11/16] } > 0.
Positivity follows from compactness, continuity and strict concavity since the intervals are disjoint. Set c=κ_*δ/2. For S⊆[M], write u_S=u·1_{∪_{i∈S}L_i} and W_S=W_0+b u_S⊗u_S; this is exactly W^{Q_S} for the partition Q_S that divides each label in S into its two sign halves and leaves all others whole.

**Theorem A (exact weighted phase and stability).** For k=M+r with 0≤r≤M, the minimum of Φ(W^Q)=∫f(W^Q) over exactly k nonempty classes equals
min_{|S|=r} Φ(W_S)
= Φ(W_0)−M^{−2} max_{|S|=r} ∑_{i,j∈S} Δ_b(W_0(i,j)),
where Δ_b(z)=f(z)−[f(z−b)+f(z+b)]/2>0. Every minimizer is one of the indicated sign-split partitions Q_S, with S attaining the maximum. Moreover, every partition Q satisfies
Φ(W^Q)−min Φ(W^{Q'})≥cD(Q),                                (1)
where D(Q)=∑_j μ(C_j)(1−∑_i p_{ji}²) and p_{ji}=μ(C_j∩L_i)/μ(C_j).
For 2M≤k≤n, all weighted minimizers are exactly the refinements of the full 2M-type partition. In particular for f symmetric around 1/2 up to addition of an affine function, Δ_b(3/8)=Δ_b(5/8) and the minimum is exactly Φ(W_0)−Δ_b(3/8)(r/M)² for M≤k≤2M, with every r-element choice of split labels optimal. This includes negative quadratic energy and binary entropy.

**Theorem B (simultaneous finite-graph obstruction).** For each admissible f and 0<α≤1 there are ε,τ>0 and K<∞ depending only on f,α such that for every M and every multiple n of 2M with n≥KM, some simple graph on n vertices has no weakly ε-regular τ-near-minimizer for ANY integer budget k in [M,(2−α)M]. Here the weak-regularity convention is the induced-edge normalization in [Doležal–Hladký §3.2 and Conj. 17](https://arxiv.org/html/1705.09160v5). The same graph and same witness B={u=+1} work at all budgets.

All arguments take place on a uniform finite probability space. No computations or unproved approximation premises enter either theorem.

## 2. Generalized majority accounting: erase all but r repeated labels

Given a partition Q into M+r cells, choose a dominant label in every cell, and call U,T,R the sets of labels chosen zero, exactly one, and at least twice. Counting cells gives
M+r≥|T|+2|R|, hence |R|≤|U|+r.
Choose S⊆R of size min(|R|,r), so |R∖S|≤|U|. Let E=∑_j μ(C_j)(1−max_i p_{ji})≤D. We claim
‖P(u−u_S)‖_1≤2E.                                         (2)
Indeed u−u_S vanishes on S and is balanced on each other label. As before, all nonchosen mass is at most E, the sum of absolute signed integrals on singly chosen label intersections is at most E−|U|/M because the corresponding complementary masses are disjoint from the missing-label masses, and the repeated-but-not-selected labels contribute at most |R∖S|/M≤|U|/M. This proves (2). In particular, if v=Pu, s=∫|v| and t=r/M, then
s≤‖Pu_S‖_1+2E≤|S|/M+2D≤t+2D.                             (3)
The other inequality 0≤h=∫v²≤s≤1 is automatic.

## 3. Weighted stability and exact optimizer classification

The kernel W_S has entries in the separated bands [5/16,7/16] and [9/16,11/16], respectively according to the low or high H-entry in W_0. For every fixed y and x-cell C_j, split the conditional distribution of W_S(x,y) according to its band, with high probability t_j(y). First average separately within each band. Jensen bounds the increase from averaging the whole distribution by at least the binary Jensen gap between its band means. By the definition of κ_* and the same tent-function argument as before, this gap is at least 2κ_*t_j(y)(1−t_j(y)). Averaging in y, the row distance of H yields at least κ_*δD; a subsequent y-average increases the index further. Hence
Φ((W_S)^Q)−Φ(W_S)≥κ_*δD.
For v_S=Pu_S, the tensor difference bound is
‖v⊗v−v_S⊗v_S‖_1
≤(‖v‖_1+‖v_S‖_1)‖v−v_S‖_1≤4E≤4D.
The Lipschitz inequality on [1/4,3/4] now gives
Φ(W^Q)≥Φ((W_S)^Q)−4LbD≥Φ(W_S)+cD.
Extend S to r labels, say S'. Refinement and Jensen give Φ(W_{S'})≤Φ(W_S). The minimum over all such canonical refinements is feasible; this proves (1).

In fact Φ(W_S)=Φ(W_0)−M^{-2}∑_{i,j∈S}Δ_b(W_0(i,j)): each label pair both in S has balanced products u(x)u(y)=±1, even when i=j, and all other rectangles are unchanged. Strict concavity gives Δ_b>0. It follows that adding any label strictly lowers Φ(W_S), even if S was empty (the new label's diagonal pair already contributes).

Now suppose Q is optimal. By (1), D=0, so Q refines the original label partition. Every label is selected at least once and R is the set of genuinely subdivided labels. If |R|<r, then W^Q=(W_R)^Q, and Jensen plus strict decrease on adding labels would contradict optimality. Thus |R|=r. Counting cells shows exactly two cells in each repeated label, one in each other label. If either of the two cells has mixed signs, then for every y in its split label, W_R(x,y) takes distinct values on positive-mass subsets of that cell; first-coordinate Jensen is then strict. So both cells must be sign-homogeneous, and, as both signs have mass 1/(2M), they are precisely the two halves. This gives Q=Q_R, and R must maximize the stated weight sum. Conversely every maximizing R attains the minimum by (1).

For k≥2M the full kernel W is already a feasible step matrix (split additional nonempty cells until k is reached). Jensen gives global lower bound Φ(W), with equality only if W^Q=W. Each of the 2M label-sign types has a distinct row: for different labels, H differs in some column and the two bands are disjoint; for opposite signs in the same label, the rows differ by 2b at any y. Therefore W^Q=W iff no cell mixes distinct types, i.e. iff Q refines the full type partition. This proves Theorem A.

## 4. A witness uniform in the budget

For v=Pu, set a_i=∫_{L_i}v. Since ∫_{L_i}u=0, a_i=∫_{L_i}(v−u). Writing u_{ji} for the conditional average of u on C_j∩L_i (arbitrary when empty), v_j=∑_i p_{ji}u_{ji} and |v_j−u_{ji}|≤2(1−p_{ji}), because all u_{ji}∈[−1,1]. Consequently
z=∑_i |a_i|≤∑_j μ(C_j)∑_i p_{ji}|v_j−u_{ji}|≤2D.
Also z≤s≤1. For B={u=+1}, self-adjointness of P yields ∫_B v=h/2. Exactly as before,
∫_{B²}(W−W^Q)
= b(1−h²)/4 − (1/4)∫ W_0(x,y)[v(x)+v(y)+v(x)v(y)].
Since W_0 depends only on the two labels, the absolute value of the last term is at most (2z+z²)/4≤3z/4≤3D/2, even though s may now be large. By (3), h≤t+2D, and h,t∈[0,1] imply h²≤t²+4D: if h≤t this is immediate; otherwise (h−t)(h+t)≤4D. For k≤(2−α)M, t≤1−α implies 1−t²≥α. We conclude
∫_{B²}(W−W^Q)≥ bα/4 − (3/2+b)D ≥ bα/4−2D.               (4)
When Q is an exact weighted minimizer the label error is zero and h=t, so its witness is exactly b(1−t²)/4. No graphon regularity theorem is required.

## 5. One simple graph for every budget

Apply the uniform rounding lemma of the [preceding proof, §5](latent-label-counterexample-agent1.md) using 2M possible class labels. All smaller budgets are covered by padding their label maps with empty classes. In particular the union bound uses at most (2M)^n 2^{4M²} rectangle-sign choices and 2^n square-witness choices, and is <1 for all n≥K_η M with K_η sufficiently large. The resulting single simple graph A simultaneously satisfies ‖(A−W)^Q‖_1≤η for all Q with at most 2M classes and |∫_{B²}(A−W)|≤η. The corresponding index discrepancies are ≤Lη and witness discrepancies ≤2η.

Choose τ=cbα/128, η=min(cbα/(256L),bα/64), and ε=bα/16. For a τ-near-minimizer Q at any allowed budget k, compare it against the feasible canonical weighted optimum from Theorem A. By (1),
cD≤τ+2Lη≤cbα/64.
Thus D≤bα/64, and (4) gives induced-edge residual at least (bα/4−2D−2η)/2≥3bα/32>ε. This proves Theorem B. ∎

## 6. Consequences and limits

The same construction disqualifies all externally fixed budgets in a multiplicative interval of ratio strictly less than two. The exact weighted transition at 2M is genuine: beyond it all weighted optima preserve W exactly. This does not claim that finite unweighted optimizers are literally canonical sign-split partitions, only the stated quantitative stability and regularity failure. Nor does it claim obstruction for k<M or a uniform ε for budgets approaching 2M. The original source's graph-dependent budget proposition remains intact. For a nonsymmetric f, the exact weighted optimizer formula reduces the residual choice of split labels to a two-valued symmetric induced-subgraph weight optimization, a potential route to complexity results.

[Lean scalar companion](../sims/PartitionBudgetAgent1.lean) checks seven counting/accounting and residual inequalities using Lean 4.36.0-rc2; graph-averaging and analytic Jensen/concentration bridges remain written mathematics. Independent review and scoped priority are pending; no new verified count.
