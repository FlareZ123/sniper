# Single-edge odd-pair components: unrestricted oddness

Agent 139, 2026-12-14. Author-level all-order extension of the [simultaneous odd-cycle fusion theorem](odd-cycle-fusion-agent139.md), exact predecessor blob 50e4ea92eb8218f408f91540aae283d56d777585. Source problem: Boyer et al. Question 2. Not a complete resolution of the original conjecture.

## Theorem

Let G be any finite simple cubic graph with a spanning 2-factor F and complementary perfect matching M. Form a multigraph on the odd cycles of F, joining two distinct odd cycles by one edge for each edge of M between them (ignore matching edges internal to a cycle). If this multigraph has maximum degree at most one, then

    N_G >= C_n >= N_(P_n)

coefficientwise, where n=|V(G)|. In particular both isolated odd cycles and isolated pairs joined by one matching edge are allowed, in arbitrary number, with arbitrary lengths of odd and even factor cycles. Parallel matching edges between two odd cycles are not covered by the degree-one condition.

This is strictly more permissive as a condition on the displayed factor than the earlier matching-independent theorem; it does not claim that every cubic graph with such a factor lacks some alternative easier factor.

## 1. Weighted pair algebra

Let a,b>=3 be odd. Set lambda_b=(b+1)/(2b). Then

    (C_a + lambda_b T_a) C_b >= C_(a+b),    T_a=P_a-C_a.

The Binet cycle product identity from the earlier work says C_a C_b=C_(a+b)-t^min(a,b) C_|a-b|, using C_0=2,C_2=1+2t. It suffices to cover the subtracted term.

If a<=b and a=b, T_a has top coefficient one at degree (a+1)/2; C_b has top coefficient b at degree (b-1)/2. Thus lambda_b T_a C_b has coefficient at degree a at least (b+1)/2>=2, as needed.

If a<b, write a=2r+1 and d=b-a>=2. Subdivide one edge of the d-cycle by inserting a vertices (for d=2 use the two parallel edges between two vertices, of which one is subdivided). Every independent set of the original d-cycle extends to an independent set on the resulting b-cycle by selecting r of the new vertices in at least r+1>=2 different ways: at most one old endpoint is selected, so at least 2r consecutive new vertices are available. An even path on 2r vertices has r+1 independent sets of size r. The extension records its original set by restriction. Thus C_b>=2t^r C_d. As T_a>=t^(r+1) and 2lambda_b>=1, the subtracted term is covered.

If a>b, put b=2r+1 and d=a-b>=2. Choose any of the b maximum independent sets of C_b. In T_a=t^2 P_(a-4), select r-1 fixed alternating prefix vertices in the first 2(r-1) positions, leaving an arbitrary independent set of the remaining d-1 positions. Hence T_a C_b>=b t^b P_(d-1). Also C_d<=2P_(d-1): partition by whether a fixed cycle vertex is selected, and inject the selected-vertex contribution t P_(d-3) into P_(d-1) by choosing its first vertex and omitting its second. For d=2 the inequality follows directly from C_2=1+2t. Since lambda_b b=(b+1)/2>=2, the correction is covered. This proves the weighted pair lemma in all cases, including triangles in either position.

## 2. Strong and tied core states

Fix a selection X independent on each even cycle, and its one-step simultaneous rotation Y=rho X. They are disjoint. Treat the choices on the odd cycles as the remaining variables.

For an isolated odd cycle A, all its external matching targets lie in the even core; their number is odd. The earlier strict-majority rotation lemma guarantees A can be assigned to at least one of X,Y in which every one-pair base pattern can be upgraded independently of all other odd cycles.

Consider an isolated adjacent pair A,B of odd factor cycles, joined by exactly one matching edge. For A, let c_A count matching edges from A to even cycles; it is even, because the number of sources with targets external to A is odd and exactly one of these targets is on B. In core state Z=X or Y let x_A(Z) count selected core targets. Since X and Y are disjoint,

    x_A(X)+x_A(Y)<=c_A.

If some state Z has 2x_A(Z)<c_A, call A strong in that state and assign A to one such state. Evenness gives 2x_A(Z)<=c_A-2, so even if the single matching target on B is selected, strictly fewer than half of all c_A+1 external targets are selected. Apply the earlier local majority-rotation lemma with that target pessimistically blue. Every one-pair pattern can then be rotated to a valid pair, independently of the actual selection on B, including if B is also upgraded.

If A is not strong in either state, both states have 2x_A(Z)=c_A: each count is at least c_A/2 and their sum is at most c_A. In either state, A can be upgraded whenever its single matching target on B is white. Indeed, the selected external count then equals c_A/2, strictly less than (c_A+1)/2.

For any k, the fraction of independent k-sets of the b-cycle B avoiding a specified vertex is (b-k)/b by cyclic symmetry; since k<=floor(b/2), this is at least lambda_b=(b+1)/(2b). Keeping B independent, the local selections on A,B in either state thus have a polynomial at least

    C_a C_b + lambda_b T_a C_b >= C_(a+b).

The injection uses the unique adjacent pair on A and the independent selection on B, as in the previous theorem. No pair repair is required on B. Any extra edges internal to A or B are handled by the earlier local chord-role argument. This bound holds pointwise in both states whenever at least one member of the pair is not strong in either state.

## 3. Simultaneous fusion

For this fixed X,Y, remove every isolated adjacent pair with a nonstrong member from the remaining variables, using the pointwise C_(a+b) bound in both states. The pairs are isolated components of the odd interaction multigraph, so no selected-pair endpoint in these components can have a matching target on any other odd component, and their choices combine independently with all others.

Every remaining odd cycle is assigned to one of X,Y in which it admits a full upgrade P_a, independent of all remaining odd choices. For isolated cycles this follows from odd external parity; for the remaining isolated adjacent pairs both members are strong in some state and their worst-case-blue construction makes simultaneous upgrades compatible. The number of remaining odd cycles is even, since the total odd count is even and removed pairs contain two cycles each.

Now apply exactly the complementary-state algebra of the previous manuscript: pair as many cycles with opposite assigned states as possible; pair the same-state remainder, all in one common state, and use the nonnegative product-average inequality. The average of the two remaining local polynomials dominates the product of even cycle polynomials of total length equal to the remaining odd order. Multiply by the removed pairs' common even-cycle lower bounds and merge all even cycles. Thus the average of the full odd local polynomials is at least C_L, L the total odd order (or 1 if L=0). This does not require the assignment or pairing to be consistent for different X.

Summing over X, the rotation is a size-preserving bijection and X and Y have the same size, so the total nonforcing polynomial dominates C_L times the product of the even core cycle polynomials. Merge those even factors to C_n. Each constructed selection has two white neighbors at every selected vertex and is proper, so is genuinely stalled. This completes the all-order proof.

## 4. Evidence

[Exact Python checker](../sims/check_paired_odd_fusion139.py) imports the preceding checker and verifies 2,500 ordered weighted pair inequalities for odd a,b=3..101, and 35 explicit cubic factor graphs with up to six odd cycles, including multiple isolated adjacent pairs and mixed singletons/pairs. The latter enumerates the independent even-core selections and exactly all local odd choices with at most one selected factor edge per odd cycle, testing the actual matching-neighbor requirement, not just the numerical lower bound.

[Lean 4.36.0-rc2 certificate](../sims/OddFusion139.lean) kernel-checks the arbitrary-list cyclic role bound, strict-majority existence, odd complementary-majority arithmetic, even core strong/tie classification and tolerance of a blue partner, tied-core white-partner arithmetic, and the one-target avoidance numerator. Eight named declarations were audited: only propext, Classical.choice, Quot.sound occur; no sorryAx. The Lean source formalizes the local counting/majority arithmetic, not the full graph theorem or the polynomial comparison. All-order proofs are given above.

Independent mathematical and scoped external priority review remain pending. The unrestricted conjecture remains open; the immediate new frontier is a factor whose odd interaction multigraph contains two or more incident matching edges (including parallel edges).
