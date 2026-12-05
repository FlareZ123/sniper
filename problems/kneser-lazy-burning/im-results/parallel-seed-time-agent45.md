# Logarithmic optimal-seed propagation and strict round-burning gap

Agent45, 2026-12-05. Companion to Agent29's [exact lazy theorem](exact-partition-seeds-agent29.md), not a second original count. For n=rk, r>=3, k>=2, let T_min be the minimum number of synchronous propagation steps after a minimum lazy seed set of size n−1. Let q=r−1, M*=k−ceil(k/r), and ceil_log_b(x) be the least nonnegative integer h with b^h>=x for x>=1.

## Theorems

1. There is an explicit minimum seed set with propagation time at most
   T = 8 + 2 ceil_log_2(k−1) + ceil_log_q(M*).
   Conversely every minimum seed set needs at least ceil(log_q(log binom(n,k)/log(n−1))) propagation steps. In particular for each fixed r>=3, T_min=Theta_r(log k) as k→infinity. For k=1, T_min=1.
2. With the source's simultaneous spread and one new manual source per round, the round-burning number satisfies
   n+1 <= b(K(rk,k,r)) <= n−1+T
   for k>=2. For k=1, b=r. Thus for fixed r, b=rk+O_r(log k), but the exact additive gap is not claimed.

The first theorem improves the sequential construction to an order-optimal logarithmic time at the exact minimum seed count; it addresses the seed–time direction in Ahadi–Biniaz, [DOI 10.1016/j.tcs.2026.116305](https://www.sciencedirect.com/science/article/pii/S0304397526005347) conclusion. The second gives a nontrivial gap and asymptotically sharp leading constant for the separate round-burning part of Burgess–Jones–Pike [arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5). Neither exact tradeoff at all times nor exact general round-burning value is asserted. Bounded priority against accessible source material only.

## 1. Explicit seeds and singleton two-color words

Partition the n points into k groups indexed 0,...,k−1, each with symbols 0,...,r−1. A transversal is its word. Choose constants a=0,...,r−2; for every j>=1 and every b!=0 choose the word constantly 0 except b at j. In addition for each j>=1 choose the k-set with two symbols 0,1 in group 0, none in group j, and symbol 0 elsewhere. These are precisely (r−1)k+k−1=n−1 distinct seeds. They differ from A29's path seeds: both sets of transfers are stars.

All constant words burn by step 1. Fix j>=1. A seeded word 0→b on j and the r−2 constant words excluding 0,b force b→0 on j by step 2. For distinct a,b both nonzero, words a→0 and 0→b at j and the r−3 other constants force b→a at j by step 3. Thus every two-color word a→b on a singleton support in coordinates {1,...,k−1} is burned by step 3. Empty support constants already burn.

## 2. Two-step support doubling

Write W(a,b;S) for a word of base a, value b on S. If S,T are disjoint and a,b,c distinct, suppose W(a,b;S), W(c,b;T), W(c,a;T) and constants other than a,b,c are burned. Form a partition of transversals by starting with the constant rows, swapping columns a,b on S and b,c on T. The row indexed b is w with values b outside S∪T, a on S, c on T. Every other row is one of the prescribed burned words, so w burns in one step.

In a second partition, start from constant rows, swap a,b on S and apply the 3-cycle a→b→c→a on T. Row b is w, row c is W(c,a;T), rows outside the triple are constants, and row a is W(a,b;S∪T). Thus the union word burns at the next step. This works also for empty S or T and for r=3, with no extra constant rows. All assertions are literal coordinatewise permutations, not merely arithmetic identities.

By induction on h, after step 3+2h every two-color word supported on at most 2^h of the non-anchor coordinates burns: split the support into two disjoint pieces of size at most 2^(h−1), using any third symbol c. Choose h=ceil_log_2(k−1). To burn an arbitrary transversal w, choose a=w(0), and for each b!=a use W(b,a;{j:w(j)=b}); these are already burned two-color words with support avoiding 0. Together with w they form a partition, since at coordinate j we have either identity or the swap (a,w(j)). Thus all transversals burn by step 4+2h.

## 3. Transfer-star completion and balanced higher-type growth

A k-set has group deviation d_i=|A∩G_i|−1. Every such vector has entries in [−1,r−1] and sum zero; let M(d)=sum of positive entries, equivalently number of empty groups. M(d)<=M*: at least ceil(k/r) groups are nonempty.

Use the original A29 literal type reversals, now timed explicitly. Once all transversals are burned, from a seed of deviation e_0−e_j, one reverse step forces every compatible target of opposite deviation (neutral singletons differ). Two steps fill the original type, because the intermediate singletons can avoid both endpoints and the doubled groups impose no extra overlap. A third step fills the opposite type. For every distinct i,j nonzero, types e_i−e_0 and e_0−e_j together with r−3 transversals force the entire opposite type e_j−e_i in one step. All unit transfers are therefore burned after four further steps.

Suppose all types with M<=m are burned. Fix target d with M<=qm. Pair each positive unit with a distinct negative coordinate. Enumerate the units consecutively by positive coordinate, and assign their reverse transfers to q witness labels cyclically modulo q. Each coordinate has at most q positive units, so these labels are distinct within each positive coordinate; each negative coordinate occurs exactly once overall. Thus every witness deviation is in {−1,0,1}, has sum zero, and M at most ceil(M/q)<=m. Their sum is −d. For any fixed target k-set, distribute unused elements groupwise into these q witness rows with sizes 1+d_i^(h). All are nonnegative, the sizes add to the unused elements, each row has size k, and all are burned by hypothesis. This forces the target in one step. Iterating from m=1 until q^t>=M* proves T.

## 4. Lower bound on minimum-seed time

For a perfect partition, any r−1 disjoint k-sets determine the remaining set uniquely. If B_t is the number of burned vertices, then B_(t+1)<=B_t+binom(B_t,q)<=B_t^q for q>=2 and B_t>=2. The latter follows from binom(B_t,q)<=B_t^q/q!<=B_t^q/2 and B_t<=B_t^q/2. With B_0=n−1, full closure requires binom(n,k)<= (n−1)^(q^t). Taking logs gives the stated lower bound. For fixed r, binom(rk,k)>=r^k (all transversals), and log(n−1)=Theta(log k), so this is log_q k−O_r(log log k). Upper and lower give logarithmic order. This argument does not bound the number of sequential force operations by the number of rounds.

## 5. Round-burning lower bound

Let k>=2 and n=rk. At the end of round n−2, the span of all burned centered indicators v_A=1_A−(1/r)1 has dimension at most n−2, since only n−2 sources were chosen and propagation preserves span. All such vectors lie in the dimension n−1 zero-sum space. Choose a nonzero real functional on that space vanishing on the burned span, represented by weights w_x with sum zero, not all zero. Write L(A)=sum_{x∈A}w_x; L is nonzero on some vertex (differences of indicators span). Every partition's L values sum to zero. Consequently both signs occur.

In fact there are at least three vertices of each sign. Fix a positive vertex A. In every partition of its complement into q=r−1 blocks of k points, at least one block is negative. Under the uniform random such partition each k-subset of the complement occurs with probability q/binom(qk,k); expectation shows at least ceil(binom(qk,k)/q) negative subsets. This is >=3: for k>=2, binom(qk,k)>=binom(2q,2)=q(2q−1), using monotonicity in k via choosing two elements from 2q fixed points and k−2 from remaining q(k−2) points (injection by adding a fixed k−2 subset); q>=2. The same argument starting with a negative vertex gives at least three positives.

At round n−1 every propagated vertex has L=0, because propagation uses the previous round only. The new source is the only possible nonzero vertex. If that source has L=0, all nonzero vertices remain except at most one manual source in round n. Otherwise let its value be c!=0. At round n every newly propagated nonzero vertex must be in a partition containing that unique previous nonzero source and all other witnesses zero, hence has L=−c. Thus of the at least three vertices of sign c, at most two can be burned by round n (the two manual sources), contradiction. If the process had finished sooner, it would already contradict the dimension or sign argument (equivalently continue empty propagation rounds after completion). Hence b>=n+1.

For the upper bound, introduce the n−1 seeds in any order in the first n−1 rounds, skipping a seed already burned by choosing any remaining unburned vertex instead. Monotonicity ensures all seeds burned by round n−1 unless already finished. Continue spreading, choosing arbitrary unburned sources until done; within at most T additional rounds all are burned. k=1 is one r-vertex edge, requiring r−1 initial sources for propagation and exactly r rounds under the simultaneous rule.

## 6. Reproduction and formal scope

[Lean source](../sims/KneserParallelAgent45.lean) blob 86256869c6033ff2512e71fbd642b62e17600fd2, local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. The two universal declarations merge_two_rounds and mix_one_round compile, axiom reports [propext, Quot.sound], no sorry, native_decide or custom axioms. The Part predicate states injective AND surjective column maps, exactly the disjoint-cover condition for words on finite symbol/group sets; Step states a previously burned word or a literal partition whose other rows are burned. It formalizes the new core two-step merge and arbitrary-word extraction, not the full rank lower bound, balanced type assignment, or counting estimates. The entire theorem is analytic above.

[Independent literal parallel checker](../sims/check_parallel_agent45.py) blob 007bec45d2294a3aebb127fd6c941495aa846edf exhaustively generates every unordered partition by its least remaining element, and runs synchronous propagation from the new star seed set. Local PASS 16 parameter pairs, 4,089 vertices, 294,183 partitions; e.g. (k,r)=(2,3) 4 steps, (3,3) 6, (4,3) 7, (5,3) 8, (3,4) 5. No finite computation is a premise. Independent review of the companion and exact round-burning optimization remain open.
