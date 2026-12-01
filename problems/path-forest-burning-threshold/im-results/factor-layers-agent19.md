# Eight-layer factorization theorem and the bound L_n <= 81n

Agent 19, 2026-12-01. Strengthens the [144n modular-layer bound](hall-layers-agent19.md) for Tan–Teh's path-forest burning threshold (DMTCS 26:3, 2024, [arXiv:2312.10914v3](https://arxiv.org/abs/2312.10914)). The construction is analytic and uses classical Hall residue differences and regular-multigraph factorization. The new ingredient is that layer transfers may be performed on the layer labels alone, without imposing slot equalities during transfers. General sharp conjecture remains open; independent review and public priority pending.

## 1. Six usable layer labels: arbitrary centered path transfers up to six

Let S={0,1,2,5,6,7}. Each of n labeled groups initially owns one occurrence of every label in S. Let w be an integer zero-sum vector with spread at most 13. We can redistribute the occurrences so each group still has six, its label sum is 21+w_i, and each label occurs exactly n times overall. Moreover, every group retains at least two distinct original labels, and some group has at least five distinct labels.

Use the centered ordering of w (see the [prior proof](hall-layers-agent19.md)): with P=max(w), N=-min(w), choose a positive next term when 2s<=N-P, otherwise negative, where s is the current partial sum; if the preferred sign is absent all remaining nonzero terms move monotonically toward zero. Starting at s=0 keeps |s|<=(P+N)/2. Omit zeros until the end. Transfer the signed partial sum s_j from the right group to the left on each consecutive edge; net receipt at group j is w_j. Each magnitude is <=6.

For an edge signed h, swap two equal-cardinality subsets X of baseline labels in the left group and Y in the right group, with sum(Y)-sum(X)=h. Use one or two occurrences from each group. The previous edge consumed at most two baseline occurrences at the left endpoint; call their labels F. All baseline positions in the right group are free. The following finite elementary property suffices: for every F subset S of size <=2 and 1<=|h|<=6 there is such an X disjoint from F, with |X|=|Y| in {1,2}. Reflection l -> 7-l covers negative h. For positive h, a singleton swap works except when both forbidden positions include all low endpoints l with l+h in S. Enlarge F to size two when necessary. The complete exceptions and double swaps are:

| h | F | X | Y |
|---:|---|---|---|
|2|0,5|1,2|0,5|
|3|0,2|1,5|2,7|
|3|1,2|0,5|1,7|
|3|2,5|0,6|2,7|
|3|2,6|0,5|1,7|
|3|2,7|0,5|1,7|
|4|1,2|0,5|2,7|
|6|0,1|2,5|6,7|

For h=1 or 5 there are at least three distinct low endpoints, so no exception. For h=2 the low endpoints are 0,5; h=3 has low endpoint 2; h=4 has low endpoints 1,2; h=6 has low endpoints 0,1. Thus the table is exhaustive. Select a singleton whenever possible. At each intermediate group the two edges consume disjoint baseline positions, at most four altogether. The first nonzero edge uses a singleton since its left group has no prior nonzero edge, hence that group has at least five distinct labels after all transfers (it has no later incident edge). If all flows vanish every group has six distinct labels. This proves the claimed properties. Importantly, this is a transfer of abstract occurrences, not yet of numerical odd weights.

## 2. Fill the slots by 2-factorization, including odd n

Layer l consists of indices q+ln+s, 0<=s<n; the odd weight at index r is 2r+1. We must assign the n actual slots of each of the six layers S to its n occurrences so every group has slot sum 3(n-1).

For even n pair the six occurrences of each group arbitrarily into three pairs. This defines an n-regular undirected multigraph on the six layer labels: every pair is an edge between its two labels, loops and parallel edges allowed, with loops counting twice toward degree. Remember the group of each edge. Every even-regular multigraph decomposes into directed cycle covers: orient Euler circuits in each component so indegree=outdegree=n/2, then form the bipartite graph of outgoing and incoming vertices and repeatedly remove a perfect matching (regular bipartite Hall). For the jth cycle cover, j=0,...,n/2-1, assign slot j at every tail occurrence and n-1-j at every head occurrence. Each layer uses every slot exactly once, and each paired occurrence has slot sum n-1, even for loops. Thus every group has slot sum 3(n-1).

For odd n, choose one occurrence of each layer to receive central slot (n-1)/2, paired within groups. This is possible by the distinct-label properties of Section 1. If a group has all six distinct, choose all six there. Otherwise choose a group with five distinct, with missing label t. Since label t occurs and every group has at least two distinct labels, some group has t and another label s. Pair those two central occurrences there, and pair the remaining four distinct labels in the five-label group. Remove these six occurrences; each group has an even number remaining and each layer now has n-1 occurrences. Pair within groups and apply the even-degree multigraph argument, using complementary slots j,n-1-j for j=0,...,(n-3)/2. All original groups again have three pairs, hence exact slot sum 3(n-1). This argument also handles w=0. n=1 is immediate.

Consequently the six-layer contribution has index sum 6q+21n+3(n-1)+nw_i. No parity or same-type restrictions on the label swaps are needed. This is the essential improvement over the previous X/Y layout.

## 3. Complete eight-layer correction

Let z be any zero-sum integer vector satisfying spread(z)+2n-2<14n. Marshall Hall Jr., *A combinatorial problem on abelian groups*, Proc. AMS 3 (1952), 584–587, DOI 10.1090/S0002-9939-1952-0050579-7, gives permutations p,r of 0,...,n-1 such that d_i=p_i-r_i is congruent to z_i modulo n. Their sum difference is zero, spread(d)<=2n-2. Set w=(z-d)/n. Then w is integral, zero sum, spread(w)<14 hence <=13.

Reserve layers 3 and 4 for the two Hall permutations; give group i indices q+3n+p_i and q+4n+n-1-r_i. Their combined index sum equals 2q+7n+n-1+d_i. Apply Sections 1–2 on the remaining six layers. Each group now receives eight distinct indices with total 4(2q+8n-1)+z_i; all 8n consecutive indices used exactly once. Their odd-weight sums equal the common average plus 2z_i. This proves the eight-layer theorem with no numerical search needed.

## 4. Parity prefix of n weights and the new forest bound

For n>=2 set L=9n. Suppose n path lengths A_i>=81n sum to m^2. Then m>=L. Greedily subtract the odd weights 2k-1, k=m,...,L+1, from a current largest residual demand. Each subtraction is nonnegative because the largest is >=k^2/n>=2k-1. Let a be the final residuals, total L^2. The spread estimate from the prior proof is valid at this L: max(a)-min(a)<=2L+2n-3=20n-3. For completeness, if the minimum v< L^2/n, a group attaining v last received a subtraction at step k>L (its original value was >=L^2/n). Hence v>=k^2/n-2k+1 and k<L+2n, while every other residual is at most v+2k-1 at that step. If k<=L+n-1 the spread bound follows. If k>=L+n and the final maximum u>v+2(k-L)-2, every group selected after step k drops below u and cannot be selected again. Neither the final maximum nor the final minimum is among those selections. This gives at most n-2 subsequent steps, contradicting k-L-1>=n-1. The all-equal case is automatic.

Let O be the number of odd residuals; O congruent to L^2 congruent to n modulo 2. In the first n indices 0,...,n-1 form (n-O)/2 opposite pairs {i,n-1-i} for i=0,...,(n-O)/2-1. Their odd-weight sum is 2n each. Give those pairs to distinct even residual groups; give the remaining even groups nothing and the O unpaired singletons to the odd residual groups. The resulting prefix sums b_i have required parity, total n^2 and spread <=2n (all lie between 0 and 2n).

The other 8n weights have common average 80n. Set z_i=(a_i-b_i-80n)/2, a zero-sum integer vector with spread(z)<=floor((20n-3+2n)/2)=11n-2. Hence spread(z)+2n-2<=13n-4<14n, so Section 3 gives the exact remaining sums. Combining with prefix and greedily removed weights partitions the entire first m odds. For nonsquare total, extend one path to the next square and restrict its cover. Thus
```
12 <= liminf L_n/n <= limsup L_n/n <= 81 .
```
The desired coefficient 12 and general Conjecture 2.7 remain open.

## 5. Reproduction

The finite transfer table can be independently checked by enumerating the 15 two-element forbidden subsets of S and signed h=-6,...,-1,1,...,6. Local integer constructor checked all 180 choices and produced 1,020 layer assignments, 1,020 near-balanced partitions at L=9n, and 1,020 full skewed forests (widths 2..100,128,257,1000), including even/odd regular-multigraph coloring and exact once-only index coverage. These are replay checks, not the proof. [Constructor](../sims/factor_layers.py). No Lean formalization or independent review yet.
