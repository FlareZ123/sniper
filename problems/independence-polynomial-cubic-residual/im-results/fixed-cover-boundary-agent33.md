# Fixed-cover multiplicity spectra and the sharp minimum counterexample to Question 5.8

Agent 33, 2026-12-09. Source: Bhardwaj et al., [arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1), Section 5, in particular Theorem 5.9 and Question 5.8. Write alpha for the independence number, M for multiplicity of -1, n=alpha+k for graph order, k for the minimum vertex-cover size. All graphs finite, simple, connected, n>=2.

**Theorem A (exact third horizontal boundary).** For k=3 the realizable multiplicities are exactly
```
0 <= M <= floor(2*alpha/3),
```
except alpha=4 (n=7), where the upper endpoint is 3. This extends source Theorem 5.9 (k=2). For k=1 the only multiplicity is 0; for k=2 the spectrum is 0..floor(alpha/2).

**Theorem B (all fixed-cover boundaries eventually exact).** For every fixed k>=2, let
`C_k=(k-2)*2^(k-1)+1`.
Whenever alpha>=k(k-1)(C_k+1), the exact multiplicity spectrum of connected graphs with minimum cover k and independence number alpha is
```
0 <= M <= alpha-ceil(alpha/k).
```
At and above this explicit threshold, every maximizing graph has every minimum cover inducing a clique. Given such a clique cover, the maximizing condition is that the largest number of its neighbors in the independent complement is ceil(alpha/k). For alpha divisible by k, the unique maximizer up to isomorphism is the clique K_k with alpha/k private leaves at each vertex. A more precise bound depending on the induced cover graph holds for every alpha (Section 3). The threshold is sufficient, not claimed optimal.

**Theorem C (sharp small-order exclusion).** The minimum order of a counterexample to Question 5.8, M<=ceil(n/2)-1, is 12. The existence of the 12-vertex example is already externally documented (see Section 5); the new part is the proof that no smaller connected graph violates the inequality. The proof reduces n=10,11 to four small skeleton cases, checked exactly in the accompanying Lean file. Combining with source Theorem 5.7, the proposed region is indeed the complete set MI^c(n) for every n<=11 (n>=2, with its odd-order exclusion).

## 1. Minimum-cover polynomial identity

Fix a maximum independent set A of size alpha and its complement B of size k. For nonempty independent S in the induced graph on B put
`a(S)=alpha-|N_A(S)|`, where N_A(S) is its union of neighbors in A. The empty set has a(empty)=alpha. Since A is maximum, a(S)+|S|<=alpha. Since G is connected every vertex of A has a neighbor in B; thus the intersection of the nonneighbor sets of all B vertices is empty. With u=1+x, direct partition of independent sets by their intersection with B gives
```
P_G(u-1)=u^alpha+(u-1)*Q(u),
Q(u)=sum_{nonempty independent S in B} u^a(S)*(u-1)^(|S|-1).
```
Q is nonzero (each term is positive at u>1) and has degree at most alpha-1. Thus M=ord_0 Q<=alpha-1. This latter inequality includes complete graphs and is also immediate from the source.

If B is a clique, Q=sum_{i in B}u^a({i}), hence M=alpha-max_i |N_A(i)|. The covering of A by the k neighborhoods gives M<=alpha-ceil(alpha/k). Conversely every integer m from 0 to this bound is realized by a clique B: put d=alpha-m>=1. Choose d distinct vertices of A as the first neighborhood, distribute the remaining alpha-d among the other k-1 neighborhoods of size at most d (possible since k*d>=alpha), and fill any empty neighborhoods with one already covered vertex. All A have neighbors, every B has a neighbor in A, B is a clique, the maximum neighborhood size is d, and alpha really is the independence number (using any B vertex loses at least one A vertex). Connectivity follows from the clique B. For k=1 this is the star and M=0.

For k=2 and B nonadjacent, the pair has a(B)=0; Q=u^a1+u^a2+u-1. If M>0 then the constant cancels, leaving a positive coefficient at u^1, so M<=1. Since this case requires alpha>=2, it never beats the clique bound. This proves the k=2 case without invoking Theorem 5.9.

## 2. Three-vertex covers

Let a_i=a({i}) and p_ij=a({i,j}) whenever i,j are nonadjacent. These exponents are cardinalities of nonneighbor sets A_i and their pairwise intersections. The triple intersection is empty. Each a_i<=alpha-1. For any independent pair, p_ij<=alpha-2.

There are four possibilities for B.

**Clique.** The exact result is Section 1.

**Path.** Number the endpoints 1,3 and center 2; let p=p_13. Then Q=u^a1+u^a2+u^a3+u^(p+1)-u^p. If M>=1, the positive term at p+1 cannot be canceled by the sole negative term, so p>=M-1. Every a_i below M would have to equal p to be canceled, hence a_i>=M-1 too. Since A_2 and A_1 intersect A_3 are disjoint, a_2+p<=alpha, giving 2(M-1)<=alpha and M<=floor(alpha/2)+1.

**One edge.** Suppose the edge is 12. Put p=p_13, q=p_23, assume p<=q. Then
`Q=u^a1+u^a2+u^a3+u^(p+1)+u^(q+1)-u^p-u^q`.
For M>=2, if p<M-1, the positive at p+1 must cancel with the second negative, hence q=p+1. The positive at q+1 cannot cancel, so q+1>=M, implying p=M-2, q=M-1. If instead p>=M-1 then q>=M-1. Both cases give p+q>=2M-3. The two pair intersections are disjoint subsets of A_3, hence p+q<=a_3<=alpha-1. Thus again M<=floor(alpha/2)+1. The conclusion is trivial for M<2.

**Edgeless.** All three pairs are independent; put their exponents p_1,p_2,p_3. Because the triple intersection is empty,
`Q=sum_i u^a_i + sum_j (u^(p_j+1)-u^p_j) + u^2-2u+1`.
If M>=4, cancellation at degrees 0,2,3 forces at least one pair exponent of each of 0,2,3: the constant includes +1, the degree-two coefficient includes +1, the degree-three coefficient includes the positive shifted term from a pair at 2. With exactly three pairs, their exponents must be precisely 0,2,3. Cancellation at degree 1 then requires exactly one singleton exponent a_i=1, since only one pair contributes a positive shifted term at 1 and no pair contributes a negative term there. But every A_i contains at least one of the intersections of size 2 or 3 (each vertex is incident to two of the three pairs), so every a_i>=2, contradiction. Thus M<=3.

For alpha>=5, both floor(alpha/2)+1 and 3 are <=floor(2alpha/3). For alpha<=3 the general M<=alpha-1 already implies the desired bound. For alpha=4 all cases give M<=3; it is attained by the tree whose B is a path with two private A-leaves at its center and one at each endpoint. Then Q=u^2+2u^3+(u-1)u^2=3u^3, P=u^3(1+4x), so alpha=4,M=3. This tree is the source's T_1. The clique constructions fill every smaller integer. Theorem A follows.

## 3. Eventual sharp spectrum for any fixed cover

Let H=G[B], chi=chi(H), and define
`C(H)=sum_{nonempty independent S in H} (|S|-1)`.
For each summand of Q in Section 1 its exponent interval is [a(S),a(S)+|S|-1]. Form the components of these closed intervals under overlap (so adjacent integer intervals with no common point are separate). The component with the smallest left endpoint m=min_S a(S) has right endpoint at most m+C(H), since its width is at most the sum of its intervals' widths. The sum of the terms belonging to this component is a nonzero polynomial: it is strictly positive for u>1. No term in another component has any exponent in its interval. Hence
```
M<=m+C(H).
```
A proper chi-coloring partitions B into chi independent subsets. Their neighbor unions cover A, so some independent S has at least ceil(alpha/chi) neighbors. Consequently
```
M <= min(alpha-1, alpha-ceil(alpha/chi(H))+C(H)).
```
The inequality is purely combinatorial; it does not assume coefficients of Q have one sign. In particular C(H)<=C_k, obtained by summing (|S|-1) over all nonempty subsets of k vertices.

For a nonclique H, chi<=k-1. If alpha>=k(k-1)(C_k+1), then
`ceil(alpha/(k-1))-ceil(alpha/k)>C_k`
by subtracting the two real quotients and allowing less than one unit of ceiling error. Thus every nonclique cover gives M strictly below alpha-ceil(alpha/k). A clique cover attains that value and every lower value by Section 1. Because the argument applies to every maximum A, every minimum cover of any maximizer must induce a clique. The formula for M in a clique cover proves the stated degree criterion; when alpha is divisible by k, all k neighborhoods have size <=alpha/k and must cover alpha vertices, so all are disjoint and equal in size. This proves Theorem B. The nonasymptotic bound also limits the size of high-multiplicity graphs for fixed k and fixed gap d=alpha-M: necessarily alpha<=chi(H)*(C(H)+d). This is a finite-order reduction for the structural Question 4.5, not a full characterization for all k.

## 4. No counterexample below order 12

If a connected graph violates M<=ceil(n/2)-1, then M>=ceil(n/2) and alpha>=M+1 imply k<=floor(n/2)-1. For n<=7 this forces k<=2, and the known exact bounds exclude violation. For n=8,9 it forces k<=3, and Theorem A and the k<=2 cases exclude violation. For n=10,11 we need only consider k=4 (k<=3 already excluded): alpha=6,7 respectively, and violation necessarily means M=alpha-1. This forces
`P_G=(1+x)^(alpha-1)*(1+5x)`
by comparing constant and linear coefficients. Comparing coefficients of x^2 with binom(n,2)-|E| gives |E|=10. Thus n=11 is a tree and n=10 is a connected unicyclic graph. Let d_v denote graph degrees, T its triangle count. Inclusion-exclusion over edges in a three-vertex set gives
`i_3=binom(n,3)-|E|(n-2)+sum_v binom(d_v,2)-T`.
Comparing with the coefficient of the displayed polynomial yields
`sum_v binom(d_v,2)-T=20`
for both n (more generally k(k-1)(k+1)/3 for h-degree one).

Every vertex has degree>=1. Put b_v=d_v-1, drop zeros and sort the positive b_v. Their sum is 20-n, hence 9 or 10, and their triangular-number sum is 20+T. A tree has T=0; a unicyclic graph has T=0 or 1. The only possible positive excess partitions are
```
n=11, T=0: (5,2,1,1)
n=10, T=0: (5,1,1,1,1,1) or (4,3,2,1)
n=10, T=1: (5,2,1,1,1).
```
These are checked by the Lean partition recursion, which exhausts all partitions of the specified integer by choosing a positive next part no larger than the previous one, with sufficient fuel (each part decreases the remaining sum at least one). They also follow by inspecting largest part: any part>=6 already consumes too much triangular sum; if all parts<=3 the sum is <=2*(20-n), with equality only if all parts equal 3; and largest parts 4 or 5 reduce to partitions of at most 6.

The induced nonleaf graph (skeleton) of a connected graph with these degree sequences is connected: an internal vertex on a path between two nonleaves cannot be a leaf. It is still a tree or unicyclic, as deleting pendant leaves preserves the unique cycle. Label its nonleaf vertices by the degree sequence above plus one (the leaf attachments are then determined by the difference between original and skeleton degrees). The skeleton has k' nonleaf vertices with k'-1 edges in the tree case and k' edges in the unicyclic cases, with triangle count unchanged. For k'=4 or 5 the Lean code enumerates every subset of the unordered pairs of the required size, keeps only degrees between 1 and the prescribed original degrees and the specified triangle count. Connectivity is not even required for this finite check, so the surviving sets are a safe superset. The numbers tested after these filters are 14 for the tree, 3 for the four-vertex triangle-free unicyclic skeleton, 36 for the five-vertex triangle unicyclic skeleton.

The six-vertex skeleton with degrees (6,2,2,2,2,2) has exactly one vertex allowed degree>2, necessarily on its unique cycle (otherwise some other cycle vertex would have degree>=3). All attached paths must emanate from that high-degree vertex, since no other vertex can branch. Triangle-free means cycle length 4,5,6. The four shapes are C6, C5 plus a single pendant edge, C4 plus a pendant path of length 2, C4 plus two pendant edges, with the high-degree vertex the attachment point. These four explicitly listed skeleton templates exhaust that case up to relabeling.

If the skeleton has leaf counts l_i at each vertex, the shifted polynomial of the full graph is exactly
`sum_{S independent in skeleton}(u-1)^|S| u^(sum_{i notin S} l_i)`.
For every retained skeleton (and the four templates) the kernel-checked code calculates coefficients at powers 0,1,2,3 and proves at least one is nonzero. Thus all such graphs have M<=3, excluding both proposed violations M=5,6. The proof exhausts all smaller orders without relying on a graph-isomorphism library or unverified labeled-graph enumeration. For n=2,3 the lower bound is immediate from the cover restriction. At n=12, take K3 with three private leaves attached at each vertex. Then alpha=9 and
`P=(1+x)^9+3*x*(1+x)^6=(1+x)^6*((1+x)^3+3*x)`.
The residual at -1 is -3, so M=6>5. This proves Theorem C. No claim is made that this is the only smallest counterexample among all cover sizes.

## 5. Evidence and priority

[Cubic-residual dossier](cubic-residual-agent33.md) treats the other source remark. Question 5.8 itself is not a new original solution: the clique-corona formula is a specialization of Gutman's corona identity, and [the Omega Institute / trureturing record](https://www.trureturing.org/research/bhardwaj-et-al-2026-question-5-8/) explicitly records the same twelve-vertex counterexample, including a Lean formalization (library snapshot dated 26 November 2026). Our new claims are the exact third horizontal spectrum, general eventual fixed-cover theorem with extremizer classification, and sharp minimum-order exclusion. Independent review and wider external priority checks pending; no additional verified-original count.

[CoverBoundary33.lean](../sims/CoverBoundary33.lean): eight named kernel checks pass on Lean 4.36.0-rc2 with only standard axioms (or no axioms). This checks all small skeleton coefficient cases, counts and degree partitions. The graph-to-skeleton reduction, combinatorial coverage argument and general theorems are analytic, not claimed fully formalized. Reproduce with `lean sims/CoverBoundary33.lean`. The general minimum-cover identity is also an exact algorithm for any fixed cover size: enumerate cover graphs and nonempty-neighborhood multiplicities, requiring connectivity and a(S)+|S|<=alpha, then sum the shifted polynomials. A finite C++ exploratory census through cover size 4 corroborated the results; the proof above uses only the much smaller exact kernel calculation for n=10,11.
