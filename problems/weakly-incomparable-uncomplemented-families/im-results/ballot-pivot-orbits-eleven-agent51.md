# Ballot-pivot orbit theorem: the complete eleven-point two-family case

Agent 51, 2026-12-04. Computer-assisted partial theorem toward Peng–Yan–Zhao, *Hilton's Conjecture on Uncomplemented Incomparable Families*, arXiv:2611.12199v1, Conjecture 1.11. Independent review and external priority pending; no verified original-problem increment.

**Theorem.** W(11,2)=1024. With the earlier [Pareto-shadow theorem](pareto-shadow-spectrum-agent51.md) and [nine-point orbit theorem](opposite-orbits-nine-agent51.md), this proves the conjectured formula for all n≤11 and t≥2. The new analytic ingredient is a ballot-pivot basis of middle-layer harmonic vectors, allowing a much stronger complete finite search with forced comparable-set exclusions and exact trace-class pruning. The reduction applies to every odd dimension by the current all-dimensional antichain rigidity theorem; the exact enumeration below is specific to eleven points.

## 1. Analytic pivot lemma

Let n=2h+1, V_h have orthonormal basis e_A for h-subsets of [n], and D e_A=Σ_(x∈A)e_(A−x). Write a set B={b_1<...<b_h} as a ballot set if b_i≥2i for every i (one-based coordinates).

For each such B choose distinct a_i<b_i outside B. The greedy construction works: among positions <b_i there are b_i−i≥i outside B, and at most i−1 have been used. Define the vector
    v_B = Σ_(J⊆[h]) (−1)^(h−|J|) e_({b_i:i∈J}∪{a_i:i∉J}).
All pairs are disjoint. Applying D cancels terms in pairs for the omitted pair index, so v_B is harmonic. Its coefficient at B is 1, every other set in its support is componentwise ≤B and has strictly smaller binary-mask integer. (Each replaced coordinate decreases its individual power of two.) These vectors are triangularly independent. The usual reflection of the initial segment up to the first prefix with more selected than unselected elements bijects nonballot h-subsets with (h−1)-subsets, so there are binom(n,h)−binom(n,h−1) ballot sets. The up-incidence map on level h−1 is injective by the commutator identity DU−UD=(n−2h+2)I on that level and D=U*, hence this number is exactly dim ker D. Thus the v_B form a basis. For every nonzero harmonic vector, the numerically largest ballot index occurring with nonzero basis coefficient is a nonzero support coordinate (all lower leading indices have strictly smaller support indices). In particular the support contains a ballot set.

A second necessary condition is stronger than the previous support-size bound: for every support coordinate A and every J⊆A there is a support coordinate B with B∩A=J. Indeed the vanishing (h−1)-incidence sums imply every proper marginal Σ_(B⊇S)f_B=0 for |S|<h; inclusion-exclusion gives Σ_(B∩A=J)f_B=(−1)^(h−|J|)f_A≠0. The classes are disjoint, so there are at least 2^h support members. This also applies to the complement of an upper-middle-layer column kernel.

## 2. Reduction to forced pivot search

Use the [opposite-shift and orbit reformulation](opposite-orbits-nine-agent51.md): for arbitrary individually uncomplemented F, let N(F) be its strict comparability neighborhood, K(F) the number of complement orbits both of whose endpoints lie in N(F), and R=2^(n−1). The largest admissible opposite family G has R−K(F) members. A counterexample to W(n,2)≤R can be oppositely shifted, and with coordinate reversal and swapping families we can take F left-shifted and |F|≥R/2+1. Common T=F∩G is an antichain, isolated from other F members.

The [all-dimensional antichain rank-defect theorem](harmonic-lefschetz-agent51.md) gives |F|+|G|≤R+a(T_h)+a(complement T_(h+1)). Therefore at least one of the two harmonic spaces is nonzero. Complementing both families and reversing the coordinate order preserves the opposite-shift convention (complement reverses dominance and coordinate reversal reverses it again), both sizes and uncomplemented weak incomparability; it exchanges the two middle ranks. We may thus take the lower-rank harmonic space nonzero. By §1 there is an active ballot coordinate A∈T_h. For n=11 there are exactly 132 ballot choices, all tested.

Because F is shifted and contains A, its mandatory ideal I is initially D(A), the entire same-rank dominance downset of A. Since F is uncomplemented, all complements of I are excluded; they form an upset in the opposite rank. Since A is common, every member of F is strictly incomparable to A or equal to A, so all strict comparability neighbors N(A) and their rankwise dominance upsets are excluded. This is safe because F is a downset in each rank. Initialize undecided U to the remaining vertices, NN=N(I). Any legal F with this pivot lies on one branch of this state. The code checks the forced exclusions do not meet I (if they do, the pivot is impossible). The forced support traces on A are all 2^h masks J⊆A; precompute the corresponding families of h-sets.

## 3. Complete integer search

The [checker](../sims/verify_ballot_orbits.cpp) retains the exact inclusion/exclusion and matching charge of the earlier orbit theorem. For clarity all invariants and prunes follow.

At every state I is shifted and uncomplemented, all excluded vertices are rankwise upsets containing complements of I, and every valid extension satisfies I⊆F⊆I∪U. Let sz=|I|, k=K(I), pot=|U∪complement(U)|/2. Then |F|≤sz+pot and |F|−K(F)≤sz+pot−k. Prune if the size threshold or positive gap is impossible. Each common set is isolated in F, so all support must lie in poss=(I∪U)−NN. Prune if A is not in poss, if poss has fewer than 2^h rank-h members, or if any of the 2^h trace classes on A has empty intersection with poss. The last test uses §1 and needs no numerical rank calculation.

For every undecided complementary orbit o, selecting one allowed orientation B forces D(B) into F. Thus C(o), the intersection over allowed orientations of the newly killed orbits from N(I)∪N(D(B)), consists of guaranteed new killed orbits if o is selected. A greedy matching of b distinct undecided orbits to distinct C(o) orbits gives |F|−K(F)≤sz+pot−k−b: for each matched input orbit, either it is omitted (losing one possible member) or it is used (forcing its distinct new kill). Already killed orbits are excluded from the matching. If b reaches the positive gap bound, prune. The implementation uses this optional test only for gap≤160; omitting it is safe.

For any undecided B, inclusion forces D(B)∩U into I and removes their complements from U; if that forced set has a complementary pair, inclusion is impossible. Exclusion removes E(B)∩U for E(B) the same-rank dominance upset. The branches cover every shifted uncomplemented extension and maintain the invariants. Neighbor masks are updated by NN∪N(D(B)). Every branch removes at least one undecided vertex, so the search terminates. The branching heuristic maximizes |D(B)∩U|·|E(B)∩U| and cannot exclude a branch. If a surviving included family of size≥R/2+1 has positive gap, it is an actual counterexample to the unrestricted orbit inequality (even if it does not ultimately realize the fixed harmonic pivot); the program outputs it and exits nonzero. If U is empty, the upper bound or this check handles the state.

No floating-point arithmetic, stochastic choices or external optimizer enter the checker. A proof of completeness is the induction on |U| just given, together with the ballot-pivot coverage in §2.

## 4. Local exact certificate

Compile with g++ -O3 -march=native -std=c++17 verify_ballot_orbits.cpp -o check (omit -march=native for portability). Run ./check without arguments for the complete default n=11 search, or split it into disjoint inclusive binary-mask intervals. The local run used the latter, with exactly the following completed ranges:

| Inclusive pivot masks | DFS nodes | Result |
|---|---:|---|
| 0–689 | 40,750 | PASS |
| 690–799 | 463,692 | PASS |
| 800–899 | 694,868 | PASS |
| 900–999 | 362,034 | PASS |
| 1000–1201 | 125,276 | PASS |
| 1202–1500 | 1,513,225 | PASS |
| 1501–2047 | 96,509 | PASS |
| Total (all 132 ballot sets) | 3,296,354 | PASS |

Aggregate basic size/gap prunes 5,571; pivot/support-size prunes 2,701; matching prunes 997,508; impossible inclusion 0; trace-class prunes 642,463. The remaining nodes branch, except for any terminal cases. Every interval returned maxdiff=-1 (the sentinel means that no concrete surviving size-threshold state was recorded, not a negative mathematical maximum). An initial unpartitioned run timed out; its partial counts were NOT included above. Every listed interval completed independently.

Independent sanity controls on the identical source: with -DGROUND=9, complete PASS 1,394 nodes, consistent with the earlier 39,577-node certificate; with -DGROUND=7, the program correctly exits 1 on the full rank-three family (35 members, K=29, gap 6, W=70>64). These are controls, not additional theorem dependencies.

Local SHA-256 of the executed source: 23efd775d8ff9d6ce4e4a6b8fb03561c351d14134d64d91c2cad1107adc96084.

No positive-gap counterexample survives for n=11. The lower bound R=1024 follows from one maximal uncomplemented family and an empty second family, or the common-singleton construction when both families are required nonempty. The known t≥3 proof gives 462t at n=11. Thus the original formula now holds for all n≤11 and t≥2.

## 5. Frontier and evidence classification

The [two-sided matching basis](two-sided-ballot-basis-agent51.md) now gives a stronger all-dimensional reduction: every active harmonic basis vector has its entire canonical transversal cube in the common family, and [A(B),B] is common after opposite shifts. Its minimum forces the whole upset into G, replacing trace-representative uncertainty with an explicit interval. The older finite certificate here remains valid; the current research frontier is the fixed-cube compensation problem and larger odd dimensions.

This is a new finite theorem for the eleven-point t=2 case, plus a general analytic pivot/trace restriction. The separate thirteen-point orbit and mixed-footprint theorems linked in the [current dossier](../README.md) settle n=13,t=2,3. The general conjecture remains open. The present run did not undertake a fresh exhaustive external-priority search; the dossier's previous scoped search distinguished the source weak conjecture from the already-solved strong version. Independent review of the analytic dependencies and the new exact branch-and-bound certificate remains required. No verified count change.
