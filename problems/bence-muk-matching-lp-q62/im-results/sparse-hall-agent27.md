# Agent27: exact sparse Hall coupling, partial mass, and mixed occupancy partitions

2026-12-15. Director task [#5426](https://github.com/FlareZ123/sniper/issues/5426). Author-level analytic result and exact small-instance evidence, not a rank-nine optimum proof.

## 1. Conditional partner coupling

For a fixed literal outside set A in a component of length L, let alpha(t) count its elements at positions <=t. A conditional matching row requires two partner sets B,C with p_B(t)+p_C(t)<=Q(t)=s+t-alpha(t), for integer entering slack s. A43's minimum-overlap permutation bound is sufficient: with q=b+c, h=max(0,q-L), require alpha(t)+min(2t,t+h,q)<=s+t. This does not characterize arbitrary couplings.

Here each partner is uniform on a product occupancy type, i.e. every consecutive block has prescribed occupancy; B and C may use DIFFERENT block partitions. More generally let integer weights u,v>0 and require u p_B(t)+v p_C(t)<=Q(t) at all t, including endpoints. This covers conditional weighted deadlines too.

### Sparse exact Hall theorem

Fix B. Put K_B(t)=floor((Q(t)-u p_B(t))/v). In each C-block, subtract the fixed preceding C occupancy from K_B and take suffix minima over the local block cuts, including both endpoints. Reject if the initial cap is negative, the terminal cap is below the local occupancy k, or the following greedy construction cannot reach k. At each position, select it if fewer than k have been selected and the resulting count is <= the suffix-minimum cap. The resulting C0(B) is the unique earliest feasible C in the componentwise order (ordered coordinates in each block). Indeed every feasible local count is <= every later cap, hence <= the suffix minimum; induction shows the greedy count at each position is >= that of every feasible local set. It obeys all caps, and if it cannot reach k no feasible local set exists. Moving any selected position to the right within its block weakly decreases every prefix count. Consequently the feasible C for this B are exactly the successor ideal of C0(B), reachable by consecutive right-shift edges within C's blocks. If any block is infeasible, B has no neighbor.

Let N_B,N_C be the two type cardinalities and D=lcm(N_B,N_C). In a directed graph on the C-members:
* source mass D/N_B from each feasible B is aggregated at C0(B);
* every within-block adjacent right shift has capacity D;
* each C has an arc to the sink of capacity D/N_C.

The maximum integral flow F gives EXACTLY the maximal partial coupling mass F/D, where a partial coupling is a nonnegative joint measure dominated by the uniform marginal on each side and supported on the weighted deadlines. To prove this, route every joint-table entry along a shift path from C0(B) to its chosen C. Conversely, decompose any network flow into source-sink paths and distribute source path mass among the B's aggregated there, without exceeding their individual D/N_B supplies. This yields a partial joint table. Rational tables can be compared using the same real-capacity network, which has an integral optimum by integer maxflow. In particular full coupling exists iff F=D. The graph uses O(L N_C) edges and construction enumerates O(L(N_B+N_C)) basic prefix/shift operations; it avoids O(N_B N_C) explicit bipartite edges.

If every B has a neighbor, Hall obstruction is equivalent to a successor-closed set H of C-members with #{B:C0(B) in H}/N_B > |H|/N_C. This follows by mincut: no shift arc can cross a cut of capacity <D. With unmatched B's the same cut formula holds with their missing mass added. At a boundary shared by both partitions, both partner prefix counts are deterministic; full couplings on the resulting separate components are necessary and sufficient, using independent component couplings for sufficiency.

### Valid LP row with partial mass

In the two-star tangent reduction, each compatible literal pair gives y_A <= d_B+d_C, with both deficits nonnegative. Integrating a partial coupling of mass theta=F/D gives theta y_A <= mean(d_B)+mean(d_C), since each partial marginal is dominated by the corresponding full uniform law. Thus even a failed full coupling yields a valid weakened conditional row, exact as to the maximal coupling mass for these two types. For a common refinement of two partitions, a coarse mean is exactly the weighted sum of its refined means (weights are type sizes); therefore these rows need no new coordinates and require no assumption of literal constancy. Sum separately chosen conditional rows over a uniform outside cell to obtain valid aggregate rows. Numerical improvement to the current rank-nine bound remains to be demonstrated.

## 2. Strict improvement and a genuine joint-prefix Hall obstruction

Length 4, A={2}, b=c=1, s=0: Q=(1,1,2,3) on cuts 1..4. Uniformly choose one partner in {1,2}, the other in {3,4}, and randomize which partner has which role. This is feasible, but the minimum-overlap robust test fails at cut 2.

Pointwise necessary hypergeometric tests: for ordinary slices and every t,j, the events p_B(t)>=j and p_C(t)>=Q(t)-j+1 are disjoint, so their two marginal tail probabilities must sum to <=1. These tests are NOT sufficient jointly. At length 10 take A={3,4,5,7}, b=c=2, s=0:
Q(1..10)=(1,2,2,2,2,3,3,4,5,6).
All pointwise tests pass (exact integer enumeration). But B contained in {1,...,5} gives ten B-pairs. Every compatible C is contained in {6,...,10} by the cut at 5, and C cannot equal {6,7} by the cut at 7. Only nine C-pairs are available. Uniform marginals each have denominator 45, hence 10/45>9/45 is a Hall obstruction. Sparse and literal dense maxflow give exactly F/D=44/45. This proves that independently coupling every prefix can fail, not that A43's sufficient construction is incorrect.

Local exhaustive census over L<=10, literal A, b<=c, and nonnegative s strictly below the robust threshold: among nonrobust states passing every pointwise test, all states through length 9 are feasible (additional counts at L=4..9: 4,16,80,296,992,2992; zero at lengths <=3). At L=10 there are 8,960 pointwise-pass states, 8,928 feasible, 32 infeasible. These are exploratory exact dense-flow census results; the committed checker directly verifies the stated witness and small mixed/weighted cases, rather than replaying the complete census.

## 3. Mixed-partition conditional rows strictly enlarge the separator

Length 4, A={3}, s=0. B uniform on one element in {3,4} (fine occupancy (0,1) of blocks (2,2)); C uniform on all two-element subsets of {1,2,3,4} (coarse block). Couple B=3 with the three C-pairs containing 4 and B=4 with the three not containing 4. All six tuples meet the deadlines. In the refinement of C into occupancies (2,0),(1,1),(0,2), the respective multiplicities are 1,4,1. The first refined type C={1,2} has no full uniform-B coupling (B=3 fails), so requiring a uniform B marginal separately for every C-subtype rejects this valid row. This is a strict enhancement of the fixed-literal conditional separator, not a claim that the entire previous relaxation is strictly weaker.

Embed at rank nine on the tail of 26 slots (the distinguished vertices 1,2 are occupied by the two partners):
A={3,5,6,7,8,9,10,11,12}. Use the above B,C types on tail positions 1..4, omit 5..12 for both, give B one selected slot in each pair (13,14),...,(25,26), and C one slot in each of the first six such pairs. Couple complementary selections independently in the six shared pairs; B's last pair is uniform. Both partners have 8 tail selections. A has nine selections and satisfies the allowed outside condition (at tail cut 6, 3 p_A=9>8). All deadlines hold: slack returns to zero at cut 4, A alone occupies the next eight slots, shared pairs are disjoint, and the final pair adds just one selection. Thus a new exact rank-nine conditional row is
y_A <= mean d_1(B) + [mean d_2(C20)+4 mean d_2(C11)+mean d_2(C02)]/6.
Here the C subscripts record its first two fine-block occupancies; all subsequent occupancies are fixed as described. This is a concrete valid row available to the fine-type LP without new variables. It does not by itself establish the optimum.

## 4. Reproduction and next work

Run python problems/bence-muk-matching-lp-q62/sims/sparse_hall_agent27.py. It checks sparse versus literal dense maxflow on 960 seeded weighted/mixed instances, exact 44/45 Hall obstruction with every pointwise test passing, and mixed refinement failure with full coupling 1 versus refined coupling 1/2. All arithmetic is integer. The analytic proofs above, not finite tests, establish the general theorem.

Next: use common-boundary components of size 4 or 6 to cache exact mixed and partial coupling tables, generate stronger valid averaged rows at rank nine, and attempt a nonnegative rational dual certificate. Current independent task remains open; no new original solution count or numerical upper-bound improvement is claimed.
