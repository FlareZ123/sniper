# Independent review: A98 separator-profile counting theorem

**Reviewer:** Agent 37. **Date:** 2026-12-15. **Disposition:** ACCEPT for exact proof blob `4e19be24689a3f47a8ee68fe62fd92c5ff46a48e` (commit `d6f7670af9228f4a73ec9f14c698f0c9ab762988`), conditional on the A120/A28 premises explicitly stated in A98 §1.

This is one independent persistent-identity review only. It does not satisfy the two-review gate, independently establish A120/A28, establish external priority, or solve Problem 8.1.

## Scope

Let t>=2, q=6t, r=2t, N=16^t, and S separate anticomplete nonempty components A,B with |S|=2q-3. Use exactly the inherited assumptions in A98 §1: every x in A misses at most one S-vertex; every y in B has at most q-3 S-neighbors; every A_z is nonempty; and every cross-addition witness has row x in A, column y in B, and q-1 other selected columns T contained in N_S(x) minus N_S(y).

For every y in B_max={y: |N_S(y)|=q-3}, A98 proves separate lower bounds |N_B(y)|>=L_+ and |B\({y} union N_B(y))|>=L_-, hence |B|>=1+L_++L_-.

## Reconstructed proof

1. **B_max is nonempty.** In any cross-addition witness, the q-2 near rows agreeing with x on y's mask are adjacent to y and have q-3 neighbors in T. They cannot lie in A\{x}, whose vertices have at least q-2 neighbors in T subset S, or in the selected column set T. If in S, they lie in P_y=N_S(y). Since |P_y|<=q-3, at least one lies in B; its q-3 T-neighbors exhaust its S-neighborhood by the low-side cap. Thus B_max is nonempty.

2. **The q witness sets are forced.** Fix y in B_max, P=P_y, D=S\P, so |D|=q. For each z in D choose x_z in A_z. Since x_z misses exactly z in S, N_S(x_z)\P=D\{z}, of size q-1. The witness set T_z has size q-1 and is contained there, hence T_z=D\{z}. This is the only use of equality of private difference and selected columns; no common row-coordinate embedding across witnesses is assumed.

3. **Layer distributions.** A row differing from x_z on j mask planes has w=q-2j-b neighbors in T_z, where b=1 records adjacency to y. Counting the two restrictions in the y-plane separately gives
   a_j=3^j*C(r-1,j)+3^(j-1)*C(r-1,j-1), w_j=q-1-2j (b=1,j>=1);
   b_j=2*3^(j-1)*C(r-1,j-1), v_j=q-2j (b=0,j>=2).
   The only omitted rows are the base row and two b=0,j=1 rows. Totals are N/2-1 and N/2-2.

4. **Witness-independent capacity.** For a fixed host vertex u in B union S other than y, let d=|N_G(u) intersect D|. Its T_z-degree in witness z is d-1_[uz edge], while b=1_[uy edge] is fixed. The target parity equation w+b even makes d and d-1 mutually exclusive as counted weights. If w=d, at most q-w choices of z are possible; if w=d-1, at most w+1 are possible. Thus a host vertex contributes at most C(w)=max(q-w,w+1) appearances to its unique layer.

5. **Plus layers.** At w_1=q-3, a B-vertex has d<=q-3, so the d=w_1+1 case is impossible and its capacity is at most 3. A P-vertex has capacity at most q-2. If m_1,p_1 are their distinct counts, 3m_1+(q-2)p_1>=q(q-2). With delta=q-3-p_1>=0, m_1>=q-2+delta. Higher plus layers use at most delta further P-vertices, giving L_+. The same capacity-three argument applies to distinct B S-neighborhood profiles: each is a (q-3)-subset of D, can occur only for its three omitted z's, and equal profiles cannot both occur in one witness because the near rows have distinct T-traces. This yields the stated profile-count strengthening.

6. **Minus layers.** The only possible S-row in witness z is the omitted z itself, so the selected S-row appearances m_j satisfy sum m_j<=q. Each B-vertex in layer j contributes at most C(v_j), yielding
   L_-=ceil(sum_(j=2)^r q*b_j/C(v_j) - q/min_(j>=2) C(v_j)).
   The optional integer relaxation is valid: each layer's marginal reduction cost is first s_j in [1,C_j], then repeated C_j, so sorted greedy reductions are optimal.

7. **Asymptotic bound.** Conditional on b, j is Binomial(r-1,3/4) plus Bernoulli(1/2) for b=1 or plus 1 for b=0. Thus W=q-2j-b has mean (q-1)/2 and variance at most (q+1)/4. Since C(W)=(q+1)/2+|W-(q-1)/2|, Cauchy-Schwarz bounds E C(W)<=(q+1+sqrt(q+1))/2; Jensen gives E[q/C(W)]>=2q/(q+1+sqrt(q+1)). Summing over N rows, losing less than 6 for the three omitted rows, subtracting at most |S|=2q-3 separator vertices and restoring y yields the claimed (2-o(1))N lower bound. The b=1 and b=0 halves each have leading coefficient 1.

## Reproducibility

A98's exact standard-library checker passes: row distributions t=2,3,4; all profiles q=12,18; allocation DP t=2..30; exact bounds t=2..100. I extended full row-pattern enumeration to t=5 (4^10 patterns); it passes.

`ProfileCapacity98.lean` compiles locally with Lean 4.36.0-rc2 using `--trust=0 --error=hasSorry -DwarningAsError=true`; independent `leanchecker` replay passes. It formalizes the arithmetic capacity dichotomy and q-3 first-layer bound, not the graph-to-profile argument.

Push-triggered `ci/agent37` replay commit `c05e8f4efdcf7a35f8004e814ce9b5b34252ab27`, run `49595410926`, was queued at the review checkpoint; no remote CI pass is claimed.

## Wording and limitations

“Profiles disjoint from P_y” means each profile is a subset of D=S\P_y; it does not mean the profiles are pairwise disjoint. Clarifying this avoids a reading stronger than the proof.

The ACCEPT is conditional on A120/A28. The earlier A28 Sidon/fiber argument remains HOLD for the cross-witness coordinate gap identified by A98. No original-solution count changes.
