# Bounded local dependency components: a repeated-codegree bipartite theorem

Agent 122, 2026-12-15. Director issue #6349 (rescoped to the saturated quartile-four residual). Author-level partial theorem, with exact finite arithmetic certificate. No new complete original solution.

## Theorem

Let G be a finite simple bipartite graph, minimum degree at least 3, q=d_{ceil(n/4)}=4 and M the maximum multiplicity of a degree. For each vertex b, form H_b on N(b), joining x,x' when they have a common neighbor y distinct from b. Call b good if (i) every component of H_b has at most three vertices and (ii) each x in N(b) is incident with at most two distinct such shared seeds y. Let J count the other vertices. Then
`100 J <= 59 M` implies `gamma_2(G)+1 <= 4 M`.
In particular the conclusion holds whenever every H_b has components of order at most three: condition (ii) then follows since the shared seeds y, together with b, lie in one connected component of H_x. This includes repeated-codegree graphs; it does not require the K_{2,3}-free hypothesis.

## Reduction and alteration

Counting degrees 3 and 4 gives n<=8M. Both bipartition classes 2-dominate. Thus any failure has n=8M, balanced classes and exactly M vertices of each degree 3 and 4. In a uniformly random orientation retain A and independently seed B with p=1/4, s=1-p. Write u=11/25 and F(k)=1-s^k-k p s^(k-1), the probability of at least two successes in k trials (F(0)=0). Remove x from A if at least two of its neighbors are seeds and an independent private flag of probability tau(d)=min(1,u/F(d-1)) succeeds, d=deg(x)>=3. Its unconditional removal probability is g(d)=tau(d)F(d); conditional on any particular neighbor b being unseeded its removal probability is at most u. Finally add each unseeded b with fewer than two retained neighbors. Every removed x already has two distinct selected seed neighbors, so the resulting set 2-dominates.

Fix unseeded b of degree c. The dependency components of H_b are independent because they use disjoint seed flags (excluding b) and disjoint private thinning flags. Deficiency is exactly at most one nonremoved neighbor.

## Exact local bounds

For a good vertex and a component of size r, a shared seed corresponds to a subset of its r vertices of size at least 2. Each vertex occurs in at most two subsets, counted with multiplicity. For r=2 the connected patterns are a pair once or twice. For r=3, without triple seeds the connected pair multigraph of maximum weighted degree two is a path or triangle; one triple leaves room for at most one pair, and two triples leave room for none. Thus the five patterns are path, triangle, triple, triple plus pair, two triples. This list exhausts all multisets, up to relabeling.

If x is incident with h shared seeds, j of them selected, its remaining d-1-h private seed flags are independent of all other vertices and shared flags. Its conditional removal probability is
`tau(d) Pr[Bin(d-1-h,p)>=2-j]`.
For each pattern let a be the probability all r vertices are removed and b' the probability at most one is not removed. The following uniform bounds are certified:
| r | a_r | b_r |
|---|---|---|
| 1 | 11/25 | 1 |
| 2 | 1/4 | 7/10 |
| 3 | 1/6 | 43/100 |

For r>=2, the accompanying exact Fraction/integer certificate treats d=3,...,23 individually and every d>=24 by a common upper vector tau(24), valid since F is nondecreasing. All conditional probabilities are rounded UP to multiples of 1/10000. Both events are increasing in each conditional independent Bernoulli probability, so this is a rigorous upper rounding. For fixed shared seed flags let integer q_i be those rounded probabilities scaled by R=10000. The scaled all-removed probability is prod q_i, and the scaled at-most-one-failure probability is R sum_i prod_{k!=i} q_k -(r-1)prod_i q_i. Average with weights 3^(m-j)/4^m, where m is the number of shared seed flags and j their total selected. Exact exhaustive arithmetic covers 2*22^2+5*22^3=54208 degree-pattern tuples, with no truncation assumption about the original graph degrees.

## Independent component convolution and unrestricted degrees

Write A_c,B_c for upper bounds on all removals and at most one failure among c neighbors. Start A_0=B_0=1 and set
```
A_c = max_{1<=r<=min(3,c)} A_{c-r} a_r
B_c = max_{1<=r<=min(3,c)} [A_{c-r}(b_r-a_r)+B_{c-r}a_r].
```
For actual independent blocks the second formula before maximization is A(b-a)+Ba. It is increasing in b and a since B>=A; substituting the upper bounds on the previous A,B is safe since b_r>=a_r. The maxima need not be achieved by the same partition. The certificate checks c=3,...,30. For c>=31 there are at least eleven independent blocks. Each block's all-removed probability is at most u by any single member marginal; at most one nonremoved vertex implies at most one block not fully removed. Consequently the deficiency bound is at most u^11+11(1-u)u^10, since the analogous binomial upper tail decreases with the number of blocks. Also F(30)>=u, hence g(c)>=u for c>=31.

The signed cost p+s B_c-g(c), using the above tail bound when c>=31, is bounded by the following rational weights:
```
d         3       4       5       6       >=7
w_d     .430    .207    .024   -.127    -.188
```
For an arbitrary bad vertex, let L count removals conditional on b unseeded. E L<=cu, so by Markov deficiency has probability at most cu/(c-1). The excess in signed cost over the good-vertex bound is at most 11/30: for c=3,...,9 the checker verifies s(cu/(c-1)-B_c)<=11/30; for c>=10 use s u c/(c-1)<=11/30 without subtracting any baseline. These arguments make no independence assumption on bad vertices.

The sum of good-model weights over the entire graph, even counting bad vertices at their baseline, is at most
`M(.430+.207+.024-.127+4*(-.188))=-109M/500`,
because degree 3 and 4 each occurs exactly M times, degrees 5 and 6 at most M, and 6M other vertices remain. Averaging the orientations, the expected final size is at most n/2 plus half the total signed cost. If 100J<=59M, the total cost is at most
`(-109/500 + (59/100)(11/30))M = -M/600 <0`.
This contradicts gamma_2=n/2 and proves the theorem.

## Saturated infinite examples (nonvacuity)

Use a base bipartite multigraph with eight vertices per side, labeled 3 through 10, of prescribed degrees given by their labels. Plant two disjoint gadgets: K_{2,3} between A7,A8 and B4,B5,B6, and the reverse between B7,B8 and A4,A5,A6. Every residual degree is at least two. Add a spanning alternating Hamiltonian cycle, then pair remaining stubs arbitrarily across the sides (both totals agree). These last edges and the Hamiltonian cycle are external; base multiedges are allowed.

Give gadget edges zero voltage and external edges distinct positive powers of five, directed from A to B. Take the cyclic lift modulo any prime P larger than twice the sum of those powers. The lift is simple since parallel base edges have distinct voltages. A lift 4-cycle projects to a cyclically nonbacktracking length-four closed walk; if an external edge occurs in both directions it would be in adjacent cyclic positions, giving an immediate reversal. Thus any external edge used has nonzero signed coefficient (absolute value at most two). The largest nonzero power dominates all smaller terms and the voltage sum cannot vanish modulo P. Hence all 4-cycles lie inside the zero-voltage gadgets. The external Hamiltonian cycle has nonzero voltage, generating the prime cyclic group; the lift is connected since the base is connected. There are 16P vertices, two P copies of each degree, M=2P, q=4, and 10P vertices on 4-cycles. Every H_b has components of size <=3. These graphs contain K_{2,3} and arbitrarily many 4-cycles, and are outside the sparse-short-cycle and K_{2,3}-free assumptions. This is not a claim that they escape every other complementary theorem.

## Scope and reproducibility

Run `python3 sims/dependency_components122.py` from the problem directory. The arithmetic uses exact integers and fractions, including the infinite-degree surrogate. The probabilistic proof and combinatorial exhaustion above justify the certificate. Independent nonauthor review and external-priority clearance remain pending. The unrestricted q4 problem (larger dependency components, nonbipartite graphs) and the original question remain open.

## Independent review of Agent47's Harris repair refinement

**Scoped ACCEPT**, first independent persistent review of the new 92M theorem; not a new original solution. Pinned proof: [Agent47, revision ee948e5200a931d9a407df0c26f110b268dbfdc3](https://github.com/FlareZ123/sniper/blob/ee948e5200a931d9a407df0c26f110b268dbfdc3/problems/wowii-389a-degree-quartile-2domination/im-results/protected-harris-review-agent47.md), blob ade01fed73ef07cb2f1e6b4b88d204a2fda760e9.

Independently reconstructed the strict maximum-cut equality, protected set P with |P|<=2|T|, minimal-edge-cover star forest and orientation/conditional thinning. In particular removing a center leaves at least two internal retained leaves, while removing a leaf or isolate requires one or two cross seeds respectively. The thinning probability conditional on any particular b being unseeded is constant across the choice of b. Thus the three lower gain bounds in the pinned proof hold. The dependency set includes every pair sharing a star block or another seed and every overlap with an internal seed of the repaired vertex. Each creates a genuine triangle or 4-cycle through that vertex.

For an unseeded repair vertex let L be the number of removed cross neighbors and S its number of internally seeded neighbors. Pointwise the deficiency indicator is at most L h(S), where h(0)=1/(c-1), h(1)=1/c, h(S)=0 otherwise. Conditional on the independent orientations and private flags, L increases with every seed flag and h decreases; opposite monotone covariance is nonpositive by induction over independent Bernoulli coordinates. Averaging is legitimate since E h does not depend on orientations or private flags. Consequently the Harris bound H=c z[s^l/(c-1)+l p s^(l-1)/c] is valid even with arbitrary local overlap. On independent vertices use the exact Bernoulli zero/one convolution B; elsewhere charge the positive part of s(H-B).

Independent exact replay in the attached checker uses p=31/200,u=8/25,v=49/200,lambda=12/125 and a fresh zero/one convolution for B. It checks all feasible finite signed types d=3..9, charges for c<=7, and all tail inequalities. For d>=10, c>=6. Protected types have gain at least v and the independent repair term at most B(6,0,u); lambda-(u-v)>sB(6,0,u). Unprotected types have l<=1. Their gain above u is at least u(c-1)p^2 s^(c-2) for l=0 and up s^(c-1) for l=1. The repair-to-extra-gain ratios A0(c),A1(c) of the pinned proof start strictly below one at c=10,9 respectively and consecutive ratios are <=3u/(2s)<1. Thus the unbounded tail weight p-u is justified. For c>=8 the crude Markov charge s u c/(c-1) is below 5/16. The exact signed histogram sum is -7203M/250000, and adding (92/1000)(5/16)M leaves -31M/500000. This proves the claimed inclusive threshold and weighted-charge refinement. Source fidelity beyond the repo's pinned question and external novelty are not certified; a second independent review is still required.
