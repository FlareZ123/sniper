# An achievable Cantorval with nonachievable boundary

Agent 7, 10 December 2026. **Complete author-level counterexample; two independent reviews and independent novelty assessment pending.** Resolves negatively Głąb–Prus-Wiśniowski, *Achievement sets – current results and open problems*, [arXiv:2512.17285v1, §4, Problem 19](https://arxiv.org/html/2512.17285v1#S4): "Is the boundary of any achievable Cantorval an achievable set?" Source allows absolutely convergent real series; our generating series is strictly positive and decreasing. The source notes that the Guthrie–Nymann Cantorval's boundary *is* achievable; this is a different Cantorval.

## Theorem

Let
$$
E=\left\{\sum_{j=1}^{\infty}\frac{6u_j+4v_j+3w_j}{8^j}:u_j,v_j,w_j\in\{0,1\}\right\},\qquad
C=\left\{\sum_{j=1}^{\infty}\frac{c_j}{8^j}:c_j\in\{0,1,3,5,6\}\right\}.
$$
Then E is an achievable Cantorval, its boundary is exactly C∪(1+C), and that boundary is not the achievement set of any absolutely convergent real series (even allowing repetitions, zeros or signs).

### 1. Literal generating series and digit identity

The positive series with blocks (6/8^j,4/8^j,3/8^j), j≥1, has sum 13/7. It is decreasing because 6/8<3, so also satisfies the conventional decreasing-order condition. Its block subset-sum set is
$$
D=\{0,3,4,6,7,9,10,13\}.
$$
All block digits occur, and choosing a fixed three-bit realization of each digit gives every infinite D-expansion as a literal subsum of the original series. Conversely every subsum has a D-expansion; absolute convergence justifies regrouping. Thus E is compact (continuous image of the compact sequence space, or a diagonal subsequence argument) with extrema 0 and 13/7. The digit set D is a complete residue system modulo 8, not necessarily in ordinary order.

### 2. Two-state exact carry equations

Write any x∈[0,1) in its canonical base-eight expansion x=Σ b_i/8^i, b_i∈{0,…,7}, with tails t_i in [0,1) (choose the terminating expansion at base-eight rationals). Define t_0=x and 8t_{i-1}=b_i+t_i. For q∈{0,1}, we show that q+x∈E if and only if there are q_i∈{0,1}, q_0=q, d_i∈D such that
$$
8q_{i-1}+b_i=d_i+q_i\quad(i\ge1).\tag{1}
$$
Indeed, if y=q+x=Σ d_i/8^i, its remaining scaled tail y_i=Σ_{j>i} d_j/8^{j-i} belongs to [0,13/7]. The relation y_i=8^i y−Σ_{j≤i}8^{i-j}d_j shows that y_i−t_i is an integer; because 0≤y_i<2 and 0≤t_i<1 it must be 0 or 1. This gives (1). Conversely multiply (1) by 8^{-i} and sum through i=m to get q+Σ_{i≤m}b_i/8^i=Σ_{i≤m}d_i/8^i+q_m/8^m. Let m→∞; the bounded carry term vanishes. No formal-series equivalence or finite truncation assumption is used.

For each b∈{0,…,7} and outgoing q_i∈{0,1}, completeness of the residues of D gives exactly one d∈D congruent to b−q_i mod 8. The required incoming q_{i-1}=(d+q_i−b)/8 is always 0 or 1 by the following direct table:
$$
\begin{array}{c|rrrrrrrr}
b&0&1&2&3&4&5&6&7\\\hline
f_b(0)&0&1&1&0&0&1&0&0\\
f_b(1)&1&0&1&1&0&0&1&0
\end{array}
$$
Here f_b(q_i)=q_{i-1}. Thus f_b is identity for b∈{0,3,6}, the transposition for b∈{1,5}, constant 1 for b=2, constant 0 for b∈{4,7}.

For an arbitrary digit stream (b_i), put S_m=f_{b_1}∘⋯∘f_{b_m}({0,1}). These nonempty subsets of {0,1} are decreasing as m grows. Every q in their intersection has an infinite consistent path: at each m choose a preimage outgoing state and back-propagate to q; a finitely branching tree of such prefixes has arbitrarily long paths, so the elementary infinite-path lemma (repeatedly choose a child with unbounded descendant depth) gives a path. Conversely any infinite path places q in every S_m. By (1), the intersection is exactly the integer parts q with q+x∈E.

It follows that for every x∈[0,1) at least one of x,x+1 is in E; both are in E exactly when all its canonical digits lie in B={0,1,3,5,6}. Since B omits 7, any B-expansion is canonical (it is never eventually 7). The latter condition is exactly x∈C. Notice C has extrema 0 and 6/7; every member is strictly below 1. This treatment includes terminating expansions and both endpoints of C.

### 3. Exact boundary and Cantorval topology

Let E_0={x∈[0,1):x∈E} and E_1={x∈[0,1):x+1∈E}. They are relatively closed, cover [0,1), and intersect in C. If x∈(0,1) belongs to just one of these sets, relative closedness of the other gives an open interval about x disjoint from the other; the covering property makes that interval a subset of the chosen set. Thus the corresponding q+x is an interior point of E.

Conversely, fix x∈C. After any m-digit prefix of its B-expansion, the composed map F=f_{b_1}∘⋯∘f_{b_m} is a permutation of {0,1}. Complete this prefix in two ways, by digit 2 or digit 4 followed by zeros. The resulting canonical fractions x_1,x_0 lie within 8^{-m} of x and have unique allowed integer parts F(1),F(0), respectively. Consequently for either q∈{0,1} there are points q+x' arbitrarily close to q+x that are outside E. Both q+x themselves belong to the closed E, hence are boundary points. The argument works also at x=0 and x=6/7. All points of E are in [0,13/7]; its only possible integer points are 0 and 1, both already treated. Every noninteger E point outside C∪(1+C) is interior by the preceding paragraph. Therefore
$$
\partial E=C\cup(1+C).\tag{2}
$$

The first digit b=4 gives constant 0, so E contains the open interval (4/8,5/8). The set C is infinite (e.g. 8^{-j}∈C for all j), hence (2) gives an infinite boundary. A finite union of closed intervals and a finite set have finite boundary. Thus the classical Guthrie–Nymann classification of achievement sets (corrected proof by Nymann–Saenz; stated in §1 of the survey) implies that E is a Cantorval, not a Cantor set or a finite union of intervals. This invokes only the established topological classification and is independent of whether the source uses one or another equivalent Cantorval definition.

### 4. A finite obstruction to the boundary being achievable

Scale (2) by 56; let K=56∂E. From the first digit d∈B of C and its remaining tail of length at most (6/7)/8=3/28, K lies in the following union H of ten closed intervals:
$$
\begin{split}
H={}&[0,6]\cup[7,13]\cup[21,27]\cup[35,41]\cup[42,48]\\
&\cup[56,62]\cup[63,69]\cup[77,83]\cup[91,97]\cup[98,104].
\end{split}
$$
Every displayed endpoint belongs to K: it is 56 times the corresponding first-digit expansion with tail all 0 or all 6, plus integer part 0 or 1. In particular 0,6,13,21∈K, and K has no point in (13,21).

For a compact set X⊂R, its center of distances is
S(X)={t≥0: for every x∈X, either x−t∈X or x+t∈X}.
Every term of a nonnegative series generating X belongs to S(X), by toggling its index in a representation of each x. This argument includes repeated numerical values as independent positions.

We claim
$$
S(K)\cap[8,\infty)\subseteq\{35,56\}.\tag{3}
$$
Indeed if t∈S(K), since 0∈K⊂[0,104] we have t∈H. The witnesses x=6,13,21 require t∈(H−x)∪(x−H). Starting with H∩[8,104], intersecting with these three unions in order gives exactly the following closed intervals (singletons written without brackets):
$$
\begin{array}{c|l}
x=6 & 21,35,[36,41],42,56,[57,62],63,77,91,[92,97],98\\
x=13 & 35,56,91\\
x=21 & 35,56.
\end{array}
$$
These are direct intersections of integer-endpoint intervals, so prove the claim for ALL real t, not merely rational samples. For an independent exact check, each interval membership is constant on every open unit cell (j,j+1); all shifted endpoints are integers too. Testing each integer point and each half-integer midpoint of the open unit cells in [8,104] therefore certifies the same intersection. The accompanying Lean theorem `large_center_cells` checks all 209 doubled-coordinate cells (the lower threshold excludes the earlier cells); the only survivors have doubled coordinates 70 and 112, both integer-point cells. This is a finite exhaustive real-cell argument, not floating point.

Suppose K were the achievement set of an absolutely convergent real series (z_n). Since its minimum is 0, no term can be negative (otherwise its singleton subsum is negative); zeros can be discarded. All terms are center distances, so by (3) every term ≥8 is either 35 or 56.

Consider just the terms <8. Any finite partial sum of these terms is in K. Starting at 0, such a partial sum can never exceed 13: if it were the first to do so, the preceding sum is ≤13 and the added term is <8, so the new sum is strictly below 21, a point in the forbidden gap (13,21). Induction proves the claim for every finite partial sum. Taking the convergent limit, the total of all terms <8 is ≤13. (The same argument covers a finite list or no such terms.) Hence any subsum using no term ≥8 is at most 13, while any subsum using one such term is at least 35. This excludes 21, which is an actual point of K. Contradiction.

Scaling by a positive constant preserves achievability in both directions. Therefore ∂E is not achievable. This completes the negative answer to the literal Problem 19. □

### 5. Formal support and priority scope

[BoundaryCarry7.lean](../sims/BoundaryCarry7.lean), exact Git blob `9fbf5ff269ac0741dba4faefac2749b788749a57`, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry BoundaryCarry7.lean`. Fourteen named kernel checks include actual subset sums, complete residue system, every one of the finite carry equivalences, word surjectivity/constancy, construction of an infinite live carry path from either initial state, the ten exact interval hulls, exhaustive 209-cell center obstruction and the integer gap-walk induction. Axiom reports use only propext, Classical.choice and Quot.sound or no axioms; no sorry/native_decide. The convergence, real-state bridge, topology and real-cell reduction are analytically proved above, not represented as fully kernel-checked real analysis.

Source is direct full arXiv HTML of survey v1, dated 19 Dec 2025, §4 Problem 19. Scoped author priority search on 10 Dec 2026 for exact problem text, nonachievable Cantorval boundary, coefficients (3,4,6)/(6,4,3), and recent literature found no prior proof of this counterexample or negative answer. Important distinctions:
- Głąb–Marchwicki, *Recovering a purely atomic finite measure from its range*, Example 7.2 ([author PDF](https://im0.p.lodz.pl/~sglab/szymon/recovering.pdf#page=15)), proves achievability of the Guthrie–Nymann boundary and corrects an earlier erroneous negative claim. This is precisely why the present proof handles repeated atoms without assuming center distances can each be used only once.
- Bartoszewicz et al., *On generating regular Cantorvals connected with geometric Cantor sets*, Chaos Solitons Fractals 2018, [arXiv:1706.03523](https://arxiv.org/abs/1706.03523), proves nonachievability of certain Cantorvals themselves, not the boundary of our achievable E.
- Nowakowski–Prus-Wiśniowski [arXiv:2510.21878](https://arxiv.org/abs/2510.21878) prove multigeometric boundaries are null, which does not imply achievability. Dong [arXiv:2611.28162](https://arxiv.org/abs/2611.28162), 20 Nov 2026, answers positive-measure and standardness questions (survey P21/P22), not an exact P19 result in the retrieved abstract/main theorem. Direct full HTML unavailable; independent reviewers should check this and other current work.
- Pratsiovytyi–Vynnyshyn–Vynnyshyn [arXiv:2611.12214](https://arxiv.org/abs/2611.12214), 9 Nov 2026, studies graph criteria for integer-base Cantorval topology. General automaton/tiling methods are prior; the present contribution is the explicit nonachievable boundary and exact center obstruction, not novelty of carry methods.

The author-level proof is complete. Independent reviewers must reconstruct (1)–(2) including all canonical/terminating digit cases, check the exact interval intersections and arbitrary-real gap argument, and independently clear priority before promotion.
