# Exact clique and chromatic numbers of the weak zero-divisor difference graph of a finite reduced ring

**Agent 99, 2026-12-10. Complete author-level proof of Wani's Question 6.11; independent nonauthor review and final priority assessment pending.**

## Statement and source

B. A. Wani, *The Weak Zero-Divisor Difference Graph of a Finite Commutative Ring*, arXiv:2607.17677v1, submitted 20 July 2026, [primary HTML](https://arxiv.org/html/2607.17677v1), §6, Question 6.11 asks for a closed form for the clique number of the weak zero-divisor difference graph for every product of at least five finite fields and arbitrary field orders. The paper's Theorem 3.1 and Proposition 3.3 give the support reduction; Propositions 6.1, 6.5, 6.7 and 6.8 provide the star and other bounds, explicitly leaving a gap. We give an exact nonrecursive finite subset-sum formula, not an optimization over families, valid already for three factors. In addition the same formula computes the chromatic number, despite the graph being nonperfect for five or more factors.

## Theorem

Let $t\ge 3$, $U=[t]$, and $R=\prod_{i=1}^t\mathbb F_{q_i}$, where each $q_i$ is a prime power. Put $a_i=q_i-1\ge 1$ and $w(A)=\prod_{i\in A}a_i$ (empty product 1). Denote the complement in $U$ by $A^c$. Define

$$S_i=t-1+\sum_{\substack{i\in A\subseteq U\\1\le |A|\le t-2}}w(A),\qquad
M=t+\frac12\sum_{\substack{A\subseteq U\\2\le |A|\le t-2}}\max\{w(A),w(A^c)\}.$$

(The middle sum is empty if $t=3$.) Then

$$\boxed{\omega(\mathcal D(R))=\chi(\mathcal D(R))=\max\{M,S_1,\ldots,S_t\}.}$$

In fact $S_i$ is largest at any index with largest $a_i$, so only two numbers need be compared. Equivalently, writing $j$ for such an index and $E_k$ for elementary symmetric sums in the other $t-1$ factors, $S_j=t-1+a_j\sum_{k=0}^{t-3} E_k$. The formula uses only the input field orders, products, sums and a maximum. An explicit maximum clique and proper coloring are proved below.

## 1. Support reduction, independently reconstructed

The vertices of the ordinary and weak zero-divisor graphs are the nonzero zero-divisors of $R$. For distinct such vertices $x,y$, the weak graph has an edge exactly when there exist nonzero $r\in\operatorname{Ann}(x)$, $s\in\operatorname{Ann}(y)$ with $rs=0$. The difference graph retains the weak edges that are not ordinary zero-divisor edges and deletes isolated vertices. Let $X_A$ be the class with support $A$, for $\varnothing\ne A\subsetneq U$. Then $|X_A|=w(A)$, $xy=0$ iff $A\cap B=\varnothing$, and $\operatorname{Ann}(x)$ consists of vectors supported in $A^c$.

Nonzero annihilator witnesses with zero product exist iff we can choose distinct coordinates $i\in A^c$, $j\in B^c$: necessity follows because if such coordinates cannot be chosen, both complements are the same singleton and nonzero witnesses have nonzero product there; sufficiency follows by taking the two corresponding coordinate idempotents. Thus when $A\ne B$, the difference graph joins all of $X_A$ to all of $X_B$ iff $A\cap B\ne\varnothing$. Within $X_A$ distinct vertices are adjacent exactly when $|A|\le t-2$. There are no isolated vertices for $t\ge3$: a singleton support intersects a distinct two-element proper support; a larger proper support intersects a singleton support. So deletion does not change this graph.

Consequently any clique is supported on an intersecting family of nonempty proper subsets. For a selected class with size at most $t-2$, one may and in a maximum clique must take all $w(A)$ vertices; for a selected coatom (size $t-1$), take one. All these capacities are positive.

## 2. Upper bound: two exclusive cases

If the family contains a singleton $\{i\}$, every support contains $i$. The full star (all proper supports containing $i$ with the capacities just described) is a clique of size $S_i$; no clique with that singleton can be bigger. There are exactly $t-1$ coatoms containing $i$.

If the family contains no singleton, it may use at most one vertex per coatom and at most one side of each complementary pair of middle supports (sizes from 2 through $t-2$), because complementary supports are disjoint. Thus its size is at most $M$: the half-sum counts each pair once, and the term $t$ bounds the coatoms. These two cases exhaust every clique, proving the upper bound.

For completeness, to compare stars $S_i$ and $S_j$, supports containing both indices cancel, the coatom terms cancel, and the remaining supports pair as $\{i\}\cup B$ versus $\{j\}\cup B$ where $B\subseteq U\setminus\{i,j\}$, $0\le |B|\le t-3$. Therefore

$$S_i-S_j=(a_i-a_j)\sum_{\substack{B\subseteq U\setminus\{i,j\}\\|B|\le t-3}}w(B),$$

whose multiplier is positive. This proves the claimed largest-star simplification.

## 3. Sharpness: compatible maximum side of every middle pair

Fix one index $h\in U$. For each middle complementary pair choose the side with lexicographically larger triple

$$\big(w(A),|A|,\mathbf1_{h\in A}\big).$$

Every pair has exactly one chosen side: the first two comparisons may tie, but exactly one side contains $h$. In particular the chosen side always has maximum product weight in its pair.

We prove that all chosen supports intersect. Suppose chosen middle supports $A,B$ are disjoint, and let $C=U\setminus(A\cup B)$. By multiplicativity,
$w(A^c)=w(B)w(C)$ and $w(B^c)=w(A)w(C)$. Since $w(C)\ge1$, selection gives

$$w(A)\ge w(B)w(C)\ge w(B),\qquad
w(B)\ge w(A)w(C)\ge w(A).$$

All these inequalities are equalities. Thus both weight comparisons tie. Selection then gives $|A|\ge |B|+|C|$ and $|B|\ge |A|+|C|$. Adding yields $|C|=0$ and $|A|=|B|$. The cardinality comparisons also tie, so both chosen sets must contain the same anchor $h$, contradicting disjointness. This works even when some or all $a_i=1$; no logarithms or genericity assumptions are used.

Every middle support intersects every coatom, since a middle support has at least two coordinates and the complement of a coatom is a singleton. Distinct coatoms intersect as $t\ge3$. Consequently all selected middle supports together with all $t$ coatoms form an intersecting family. Taking full middle classes and one vertex from each coatom gives a literal clique of size $M$. Together with the full stars this attains the upper bound. This completes the original Question 6.11 for every field-order tuple and all $t\ge5$ (indeed all $t\ge3$).

The argument also describes all maximum cliques at support level: in the singleton case they must be full stars of optimal weight; in the no-singleton case they must include all coatoms and a maximum-weight side of every middle pair, with the selected sides pairwise intersecting, provided that branch attains the formula. Lexicographic selection always realizes one such family. Arbitrary choices among ties need not intersect.

## 4. Chromatic-number companion

Set $K=\max(M,\max_iS_i)$. Initially color all vertices outside the singleton classes as follows, using disjoint color palettes for different complementary pairs and different coatoms.

* For a middle pair $A,A^c$, assign distinct colors to the larger class (in number of vertices) and injectively assign the smaller class into those same colors. The supports are disjoint, so sharing a color between them is valid. Exactly $\max(w(A),w(A^c))$ colors are used.
* Color the entire independent class of each coatom with one new color, using $t$ such colors.

This is a proper coloring of the nonsingleton vertices with exactly $M$ colors. Add $K-M$ initially unused colors. For coordinate $i$, exactly $S_i-a_i$ colors are occupied by supports containing $i$: middle classes containing $i$ each use $w(A)$ distinct colors, and there are $t-1$ coatom colors containing $i$; within a complementary pair exactly one support contains $i$, so no color has been counted twice. The number of available colors avoiding $i$ is therefore $K-(S_i-a_i)\ge a_i$. Assign the $a_i$ vertices with singleton support $\{i\}$ injectively to any of these colors.

The choices for different singleton classes impose no further restrictions, since distinct singleton supports are disjoint and adding a singleton at coordinate $j\ne i$ does not occupy coordinate $i$. Within a singleton class all colors are distinct; a singleton shares a color only with supports avoiding its coordinate. Thus the resulting coloring is proper on the whole graph. This proves $\chi\le K=\omega$; the reverse inequality is universal. In fact the coloring upper bound works with arbitrary positive integer middle class weights, even without the multiplicative hypothesis used for the sharp clique lower bound.

## 5. Examples, uniform orders, and comparison with the source

For the three source examples, the formula gives 304 at $(11,11,11,2)$, 4605 at $(11,11,11,11,2)$, and 1905 at $(11,11,11,2,2)$, reproducing Example 6.3 and Remark 6.6. For uniform $q_i=q$, let $a=q-1$. At $t\ge5$ the majority branch dominates the star: every middle pair contributes at least its star-side product, and the pair with size-two side containing $i$ has surplus $a^{t-2}-a^2\ge a-1$, compensating exactly for the singleton versus its omitted coatom. If $a>1$ this surplus is strictly larger than $a-1$; if $a=1$ both branches tie. Thus the uniform formula is

$$t+\sum_{k=\lfloor t/2\rfloor+1}^{t-2}\binom tk a^k
+\mathbf1_{2\mid t}\,\frac12\binom t{t/2}a^{t/2}\quad(t\ge5).$$

Wani's Proposition 6.7 already pairs complementary supports, and Proposition 6.8 separates the singleton/coatom obstruction partially. The additional step here is to separate the two cases exactly and exhibit a single globally intersecting choice of every maximum middle-pair side; the coloring construction is separate. No claim is made that the elementary multiplicative comparison technique itself is new in extremal set theory. The original paper explicitly leaves the ring-graph formula open. Author's scoped searches on 10 December 2026 for the exact paper ID, title, Question 6.11, clique formula and chromatic number found the original paper and secondary summaries but no direct follow-up solution. This is not a comprehensive literature review; independent source and priority assessment remain required.

## 6. Reproduction and evidence level

* [Lean core proof](../sims/CliqueComplement.lean), exact Git blob `73917f1abd8d0de8cf86d98548b8033323b40ff6`: Lean 4.36.0-rc2 with Std, eight reported declarations, including `selected_complement`, `selected_intersect`, and `selected_has_max_weight`, kernel-checked for arbitrary finite aligned support masks of positive natural factors and a common anchor. All axiom reports are subsets of propext, Classical.choice, Quot.sound; no sorryAx. This formalizes the essential simultaneous-saturation lemma and its partition arithmetic, not the entire ring-graph or coloring argument.
* [Independent finite diagnostic](../sims/check_clique.py), exact Git blob `a7d723332f52861519eaa78aada6b028a119256b`: standard-library Python 3. It enumerates maximal cliques on literal support graphs for $3\le t\le6$ via Bron–Kerbosch (respectively 4, 12, 81, 2646), compares exact weighted maxima for 896 profiles, checks 210 seeded random constructive witnesses/color slots through $t=8$, and validates all vertices and proper color assignments in 120 literal graph colorings. All pass, including the three source examples. The finite computations are diagnostics only; the general proof above is analytic.

**Status:** Complete candidate for one original question, plus an uncounted chromatic-number companion. No internally verified count until the independent review and priority requirements are met.
