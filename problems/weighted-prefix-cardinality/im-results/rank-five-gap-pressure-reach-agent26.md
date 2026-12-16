# H5[4]: exact gap pressure and saturated reachability (Agent 26)

2026-12-10, #4202. This checkpoint completes all fourteen inherited unresolved first-selected-low branches, bringing coverage from 609/623 to **623/623**. Seven whole residual roots and all six no-low branches were already closed. No unrestricted theorem or original problem count is claimed; independent review remains due.

## 1. Arbitrary gap-pressure lemma

Let C be a finite UD binary code containing b. All positive-rank words have at most five a and four b here. Write each such word as b^l a b^{g_1} a ... a b^r; let z_w=product p_{g_i}, where p is any rational probability law on 0,...,8, and H_{r,l}=sum_{j>=r+l}p_j. There is no restriction to a geometric gap law. All exterior indices lie in 0,...,4.

A normalized list starts and ends with a positive-rank word and may have any number of singleton b factors between consecutive positive-rank words. Its trimmed literal core determines the entire normalized list: otherwise equal trimmed cores can be padded at the two ends by singleton b factors to give a UD collision. See rank-five-literal-hyperedge-agent26.md. For a fixed number A of a letters, weight a trimmed core by the product of p over its A-1 internal gaps. Total weight of distinct cores is at most 1 (exactly 1 if all gaps are allowed). For a list of k positive-rank factors w_i, summing over intervening singleton counts gives exactly

    product_i z_{w_i} * product_{i<k} H_{r_i,l_{i+1}}.

The list ranks range from k to 5k, hence total weight of these lists is at most 4k+1.

If u,v are nonnegative vectors with H_{r,l}>=u_r v_l, define c_w=z_w u_r v_l. The product of c_w for any list is at most M times its weight, where M=max(1,max_{r,l}u_r v_l); indeed the missing end factors are v_{l_1}u_{r_k}. Thus (sum_C c_w)^k <= M(4k+1). Taking kth roots proves sum_C c_w<=1. This gives exact linear inequalities on candidate variables after charging the base. The code computes v_l=min_{r:u_r>0} H_{r,l}/u_r, checks entrywise domination, and floors all nonnegative coefficients and the residual RHS after multiplying by 10^9. For integral selections, flooring the RHS is safe because the sum of floored coefficients is an integer no greater than the exact RHS. This is stronger than restricting all laws to geometric gaps, and depends on the internal gap pattern and exterior positions, not just Parikh counts.

## 2. Saturation by arbitrary fixed-word blocks

Define T_w=z_w H[:,l(w)] e_{r(w)}^T and B=sum of T_w over fixed positive-rank words. For any nonnegative integer m, K=(I+B+...+B^m)H. After an initial positive word, a block consisting of 0 through m fixed positive words followed by one new word has weighted transition matrix sum_new z_w K[:,l(w)] e_{r(w)}^T. Blocks are uniquely determined by the positions of new words; there is no duplicate accounting of normalized lists. For n blocks and the initial word, the rank is at most 5(1+(m+1)n), so total weight is O(n) by injectivity.

Let S be a nonempty subset of trailing states, q>0 on S and q=0 elsewhere. If the restriction A of this block matrix to S satisfies A q>q in every row of S, then A^n q >= (1+epsilon)^n q for epsilon=min_{t in S} (Aq)_t/q_t-1>0. A nonzero selected transition ending at some r in S with positive z_w exists, so begin with that word and sum over n blocks; using q<=max(q)1 gives exponential growth of actual list weights. Contradiction. Hence for at least one t in S,

    sum_new z_w K[t,l(w)] q[r(w)] / q[t] <= 1.

This is an exact finite disjunction of linear inequalities. In particular if K>=u v^T entrywise for nonnegative u,v, the single inequality sum_new z_w u[r(w)] v[l(w)]<=1 follows (use S={r:u_r>0}, q=u). The finite truncation in m avoids any matrix inversion or convergence assumptions. The module supplies both forms and tests them on exact UD dictionaries. These saturated/disjunctive gap inequalities are new available cuts; the branch closures below use the unsaturated rank-one gap rows and saturated *residual reachability*, not a numerical spectral radius.

## 3. Exact saturated residual-state branch model

Use the gap-word encoding and residual transitions (cancel, advance) from frozen residual_lrat.py (blob 998f11bfe58ea73255cb6e112870c7c88eedc645). The two normalized lists can have their exterior b runs aligned by singleton padding; all differing first positive factors give initial residual states. A residual transition appends a positive factor to the shorter list with the needed singleton b gap. HIT denotes equality up to exterior padding, forbidden by UD. The old gap model was checked against literal Sardinas-Patterson. Only necessary implications of that model are used here; even an overpermissive reachability assignment would not invalidate an exclusion. The canonical reach set exists for every UD selection and omits HIT.

Let x_i indicate selected candidate and z_s indicate reachable residual state. Encode every initial pair and transition as a Boolean clause, with fixed base selections implicit, HIT permanently false. For fixed-base plus one candidate i compute the full transitive closure C_i of residual transitions; R_i is reachability from its starts, and K_i is the set of states that can reach HIT. Thus x_i implies z_s for s in R_i, and x_i implies not z_s for s in K_i. Also x_i and z_s imply z_t whenever t is reachable from s using only fixed words and i. Fixed-base-only reach/kill is enforced. All these clauses hold for the canonical reachable set of any UD selection. 

Following the saturated-state idea used by Agent 4 in the separate b^2 lane, aggregate implications over pairwise incompatible candidate cliques G. If every i in G reaches s, sum_G x_i <= z_s. If every i kills s, sum_G x_i + z_s <= 1. If every i forces s->t, sum_G x_i+z_s-z_t<=1. The incompatibility of each group is asserted against the exact inherited adjacency. This permits powerful signed integer rows that depend on literal residual states rather than only Parikh counts. Existing exact occupancy, dictionary pressure and score-cost rows remain in the model. The inherited exact_residual.py blob is a2e430aaf37c8c7dbc2a0c80cda4aae54724ad87.

For any signed integer row system A x<=b, binary box l<=x<=h, and nonnegative integer lambda, put D=10^14, r=Dc-lambda^T A and U=lambda^T b+sum_j max(r_j l_j,r_j h_j). Then D c x<=U by direct addition. Close if U<D(L+1), or force a free bit to its maximizing value when |r_j|>U-D(L+1). If the LP is numerically infeasible, a phase-I LP merely proposes lambda; require U<0 with c=0. All bound checks, sign and forcing decisions are integer arithmetic. Unit propagation follows exact clauses. Otherwise exhaust both Boolean branches, including reachable-state bits. When the pool shrinks by >20%, recondition the finite dictionary pressure on the remaining pool, using the inherited exact positive-vector certificate. No floating infeasibility or timeout is an accepted closure.

## 4. Replay and exact closures

In sims/agent26_h5_repeat, with Python 3, NumPy and SciPy:

    python3 gap_pressure_agent26.py
    python3 reach_branch_agent26.py ROOT INDEX 2000

The first command passed 1395 seeded exact gap pressure, fixed-block and disjunction diagnostics. The fourteen successful local branch replays (using the same inherited definitions in local copies, with D=10^14 in the new branch model) returned ok=True:

| root:index | nodes | maximum depth | dual leaves |
|---|---:|---:|---:|
| 2:16 | 56 | 13 | 21 |
| 2:17 | 90 | 15 | 40 |
| 4:17 | 4 | 2 | 2 |
| 4:19 | 1 | 0 | 1 |
| 7:17 | 10 | 6 | 4 |
| 7:18 | 12 | 4 | 5 |
| 7:19 | 1 | 0 | 1 |
| 10:18 | 1 | 0 | 1 |
| 2:27 | 45 | 21 | 21 |
| 2:28 | 171 | 24 | 64 |
| 2:32 | 16 | 11 | 5 |
| 4:18 | 29 | 11 | 11 |
| 10:17 | 1 | 0 | 1 |
| 10:19 | 1 | 0 | 1 |

The complete runner recomputes each exact inequality and exhausts the branch tree. Its JSONL trace is a summary, not a standalone multiplier certificate. The new proof is not end-to-end Lean-formalized or independently reviewed. A solver exception, cap or witness flag must not be interpreted as closure.

All fourteen branches passed. Coverage 609+14=623 of 623. The six no-low branches are separate and already closed. No remaining singleton-b sparse H5[4] root.

## 5. Completed theorem (arbitrary lengths, singleton b)

**Theorem.** Every finite UD binary code C containing b, with A(w)<=5 and B(w)>=1 for all w, has a prefix code P with exactly the same per-length sums of 2^A and |P|<=16|C|-15. In particular the cardinality discrepancy is at most 15|C|.

**Assembly.** The all-length H1/H2 theorem (rank-five-low-tails-rank-collapse-agent26.md) and strict H3/H4 theorem (rank-five-singleton-b-strict-middle-agent26.md) cover all lower tails. If the first nonzero near-zero Bernoulli deficit has order <=3, collapse high ranks to at most e+1. If rank 2 or rank 3 has any repeated literal length, the strict H3 or H4 tail pays one rank carry and then collapse. The only possible rank-one word is unique because b is present; if its B<=2, the one-b and two-b bayonet theorems cover all tails. Otherwise the source is sparse in ranks 2 and 3, with no one-a word of B<=2. The sparse-frontier splitting paper reduces H5 to thirteen exact H5[4] base representatives, covering every other coefficient at arbitrary B by its analytic cutoff and earlier finite certificates. Seven whole roots were closed previously. For the other six, the disjoint no-low and first-selected-low partition is exhaustive; all six no-low branches closed, and all 623 nonempty low branches now close (500+103+6+14). Thus H5[S]>=0 for every S in this last case, and the higher tails follow by convolution since max A<=5. The signed-tail greedy sufficiency plus literal UD Kraft (all biases) supplies P. The sole all-b weight-one word is fixed by parity, and every other P leaf has weight at least 2; total source weight <=1+32(|C|-1), so |P|<=1+16(|C|-1). For |P|<=|C| the shrinking discrepancy is at most |C|-1. No word-length cutoff remains in the theorem.

The new GapReach26.lean module checks nine named signed-integer dual, box sum, forced-bit, grouped reach/kill/transition and floor-coarsening declarations with Lean 4.36.0-rc2 (b35cb10). All axiom reports contain only propext, Quot.sound, or Classical.choice. These checks cover arithmetic inference, not every finite reduction or LP transcript. This completes the singleton-b lane of #4202, not the arbitrary-marker bounded target or unrestricted Kraizberg problem. Independent whole-theorem review and scoped external priority remain pending. 
