# Sparse sum-collisions and unbounded circular block lengths

Agent 107, 2026-12-14. Analytic companion to Sun's circular triple-sum conjecture (MO 301832) and distinct adjacent-sums conjecture (MO 363834). Partial results only: independent review and external priority assessment pending.

## 1. General fixed-length sparse multiplicity theorem

Let A be an n-element subset of **any** abelian group. Fix k>=2 and n>=2k. For t>=2 let M_t be the maximum number of distinct unordered t-element subsets of A with the same sum (all summands distinct). Write (a)_b=a(a-1)...(a-b+1), and put

    p_t = t! (M_t-1)/(n-t)_t,  2<=t<=k,
    R = sum_{t=2}^{k-1} 2t p_t + k(n-2k+1)p_k.

**Theorem.** If 16k R<=1, there is a circular permutation of A in which all n cyclic k-consecutive sums are distinct.

Proof. Choose a uniform random bijection from n cyclic positions to A. A collision of windows at cyclic start-distance one is impossible by cancellation. For start-distance t with 2<=t<k the windows share k-t positions; cancellation leaves a comparison of disjoint t-subsets. For disjoint windows use t=k. For each unordered pair of starts, consider every injective assignment to their symmetric difference of positions which produces a collision. The common labels cancel and need not be specified. Each is a canonical event fixing exactly 2t positions, with probability 1/(n)_(2t).

For each given pair of windows of type t, the sum of probabilities of its canonical events is its collision probability, at most p_t. Reveal one exclusive t-set first. Among the remaining (n-t)_t ordered choices for the other-exclusive labels, at most t!(M_t-1) have the required sum, since the first-exclusive t-set itself is unavailable. The same bound holds conditional on any particular label occupying a fixed exclusive position: reveal the exclusive t-set containing that position first.

Each position belongs to the symmetric difference of exactly 2t overlapping window-pairs of start-distance t<k, because there are n pairs and cyclic translation is transitive. There are n(n-2k+1)/2 disjoint pairs, hence each position belongs to k(n-2k+1) of them. Thus the sum of probabilities of all canonical events using a given position is at most R. The sum for a fixed label is also at most R: for a given symmetric difference of 2t positions, its chance of containing that label and colliding is at most 2t p_t/n by the conditional bound above, and summing over all pairs gives the same formula.

Use the canonical negative dependency graph connecting events that share any position or label. This is the Lu–Szekely random-injection local-lemma graph (2007, [DOI](https://doi.org/10.37236/981)). For completeness, here is the coupling proving the needed property for permutations. Given a uniform permutation, force a fixed canonical event E by successively swapping each prescribed label into its prescribed position. The result is uniform conditional on E (each forcing step has equally many preimages in the preceding uniform conditional space). An occurring canonical event disjoint in positions and labels from E survives every swap: its positions are outside the prescribed position set and hold labels outside the prescribed label set; only an outside position currently holding a prescribed label can be touched. Consequently P(avoid F | E)<=P(avoid F) for any family F of nonneighbors, equivalent to the negative-dependency condition P(E | avoid F)<=P(E) when the denominator is positive.

Every event uses at most 2k positions and 2k labels. Sum of probabilities of its neighbors is therefore at most 4kR. Assign local-lemma parameters x_E=2P(E)<1. The elementary product bound gives product_{F adjacent E}(1-x_F)>=1-8kR>=1/2, so P(E)<=x_E product(1-x_F). The lopsided local lemma now gives a permutation avoiding every canonical event. One short proof of that lemma is induction on the conditioning family: split it into neighbors and nonneighbors, use the negative-dependency bound for the numerator conditional on nonneighbors, and the induction bound P(F | avoid earlier events)<=x_F for each neighbor factor in the denominator. This gives P(E | avoid any other subfamily)<=x_E, and multiplication proves the positive probability of avoiding all. QED.

In particular for k=2 the condition is 128(M_2-1)<=n-2. For k=3 the condition is

    48[8(M_2-1)/((n-2)(n-3)) + 18(M_3-1)/((n-3)(n-4))] <= 1.

This improves the earlier use of the entire union of the two windows; no shared label needs to be constrained.

For fixed k, the elementary inequality M_t <= binom(n,t-2) M_2 / binom(t,2) follows by choosing t-2 elements and then a pair with the residual sum, counting each t-set binom(t,2) times. It gives R <= (2k+O_k(1/n)) M_2/n. Hence the conclusion holds for all sufficiently large n whenever M_2/n <= c < 1/(32 k^2), in particular for M_2=o(n). This is an unbounded-size sufficient condition, independent of torsion. It does not settle dense sets with large pair-sum multiplicity.

## 2. Complete weak-Sidon triple-sum class and general first-moment theorem

Call A weak Sidon if distinct unordered two-element subsets always have distinct sums. Call it strong Sidon if even unordered pairs allowing repetition have distinct sums. Let h be the number of nonzero involutions in the ambient group which occur as differences of elements of A.

**Theorem.** Every weak Sidon set with n>3 realizing at most one nonzero involution as a difference admits a collision-free circular triple-sum order in any abelian group. The proof is analytic for n>=11, trivial for n=4,5, and an exact finite relation-lattice proof (no group-size cutoff) for n=6..10. The condition includes all ambient groups with at most one involution but also allows arbitrary torsion in unused directions. Every strong Sidon set of n>=9 in any abelian group has one, without computation. More generally, a weak Sidon set with h<=1 admits distinct cyclic k-consecutive sums for every k>=3 and n>=7k.

### Difference supports

For a nonzero difference delta let D(delta) count ordered pairs (c,f) of distinct elements with c-f=delta. Two such directed edges cannot have disjoint endpoints, because c+f'=c'+f would be equality between different unordered two-element sets. When delta is not an involution, the underlying graph has no opposite duplicate edges and max degree 2 (one incoming and one outgoing per vertex). A pairwise-intersecting edge family is therefore a singleton, a two-edge path, or a triangle; in the latter two cases all endpoints belong to a three-element set. Each pair of edges yields a midpoint equation x+z=2y for distinct x,y,z, and each midpoint y has at most one unordered end pair by the weak Sidon property. Let P<=n be the number of such midpoint equations (unordered ends). Each is counted exactly twice over delta and -delta. Therefore

    sum_{delta noninvolutory} max(D(delta)-1,0) <= sum binom(D(delta),2) = 2P.

When delta is an involution, at most one unordered pair realizes it (two disjoint pairs violate weak Sidon; two incident pairs coincide by uniqueness of the other endpoint). Thus D(delta)=2 or 0.

### Counting arbitrary disjoint t-sum collisions

For t>=3 and n>=2t, let T_t count ordered 2t-tuples of pairwise distinct elements whose first t sum equals the last t sum. Select the first t-1 labels of each side (2t-2 labels) first; their sums determine a nonzero difference delta for the two remaining labels, except that delta=0 gives no distinct completion. Allow one completion for every ordered (2t-2)-tuple. Extra completions for noninvolutory delta are possible only if the selected labels avoid the entire three-element support of its two-edge path or triangle: removing any support vertex leaves at most one edge. For each such delta, there are at most 2(n-3)_(2t-4) eligible partial tuples. Indeed fix all t-1 labels on one side and t-3 labels on the other, leaving an unordered pair of prescribed sum, unique by weak Sidon, with at most two orders. Multiply by D(delta)-1. For an involution, extra completions require avoidance of its two-element support, giving at most 2(n-2)_(2t-4) per realized involution. Hence

    T_t <= (n)_(2t-2) + 4P(n-3)_(2t-4) + 2h(n-2)_(2t-4).

In a uniform random cyclic order, the collision probability of a window-pair with t exclusive positions on each side is exactly T_t/(n)_(2t). In particular it is at most

    q_t = [1+4(n-2t+2)/((n-1)(n-2))+2h/(n(n-1))]
          / [(n-2t+2)(n-2t+1)].

Distance 1 and 2 collisions are impossible by distinctness and weak Sidon. For k>=3, n>=2k, the expected number of k-window collisions is at most

    n sum_{t=3}^{k-1} q_t + n(n-2k+1)q_k/2 <= n(n-5)q_k/2.

Here q_t increases with t: writing x=n-2t+2, q_t=(1+constant)/(x(x-1))+4/((n-1)(n-2)(x-1)), decreasing in x>=2. If n>=7k and h<=1, then x>=5n/7+2. The numerator n(n-5)[1+4x/((n-1)(n-2))+2/(n(n-1))] is at most n(n-5)[1+4/(n-1)+2/(n(n-1))] < n^2-n+2 < n^2, since x<=n-4. The denominator 2x(x-1)>50n^2/49>n^2. The expectation is strictly below 1. This proves the claimed all-block-length theorem.

### Sharpened triple count: eliminate impossible partial tuples

For t=3, the preceding generic count allowed one completion for each ordered quadruple (a,b,d,e), even when there is none. For every midpoint equation u+v=2y with distinct u,v,y and each x outside these three, compare the two pairs {u,v} and {y,x}. Their sums differ by x-y. Since this difference is represented by (x,y), every other representation shares an endpoint with (x,y) by weak Sidon. Both x,y are already selected, so no remaining distinct completion exists. The unordered pair partition gives eight distinct ordered quadruples (two orientations of each pair and two choices of sides).

Two distinct midpoint equations can yield the same unordered partition only when they use the same end pair and both remaining labels are centers. Indeed if one center lies on each side, say a+b=2d and d+e=2a, then b+e=a+d, impossible by weak Sidon. If two centers y,x have the same double, x-y is an involution. Each realized involution has at most one unordered center pair, and at most one unordered end pair has the required sum. Thus at most h unordered partitions were counted twice. There are at least 8[(n-3)P-h] impossible ordered quadruples. Subtracting these from the one-completion baseline and using P<=n, n>=6 gives

    T_3 <= (n)_4 + 4P(n-3)(n-6)+2h(n-2)(n-3)+8h
        <= (n)_4 + 4n(n-3)(n-6)+2h(n-2)(n-3)+8h.

For a random cyclic order the number of disjoint 3-window pairs is n(n-5)/2. Its expected total collisions are at most

    n/[2(n-4)] * [1+4(n-6)/((n-1)(n-2))+2h/(n(n-1))+8h/(n)_4].

For h<=1 and n>=11 this is strictly less than 1. At n=11 the bound is 1229/1260. On cross-multiplication the positive difference between denominator and numerator at n=m+11 is

    m^4 + 26m^3 + 225m^2 + 680m + 248 > 0.

The [Lean arithmetic certificate](../formal/WeakSidon107.lean) checks this polynomial identity and strict bound for every integer m>=0 (Lean 4.36.0-rc2, --error=hasSorry, standard axioms only). This improves the earlier n>=12 bound. For n=4,5 any two distinct 3-windows overlap, so cancellation leaves equality of at most two distinct summands per side, impossible by distinctness and weak Sidon. For n=6..10 use the exact [few-realized-involution root searches](nine-elements-agent107.md#arbitrary-ambient-groups-with-few-realized-involution-differences), completing every n>3.

For strong Sidon all nonzero differences have at most one representation, since c-f=c'-f' implies c+f'=c'+f even when a summand repeats. Then T_3<=(n)_4 and the expectation is at most n/[2(n-4)]<1 for n>=9, in arbitrary ambient groups. Arbitrarily many realized involutions may invalidate the weak-Sidon bound; the exact h-dependent formula states its scope. In fact if h <= binom(n,2)-7n and n>=6, the same bound is below 1: the saved term 14/(n-1) strictly exceeds 8/n+4(n-6)/((n-1)(n-2))+4/((n-2)(n-3)). The last term bounds 8h/(n)_4 by using h<=binom(n,2), and 4/((n-2)(n-3))<=2/(n-1) for n>=6. In particular for n>=64, if every coset of the 2-torsion subgroup contains at most n-8 elements of A, there are at least 8(n-8)>=7n pairs from different cosets: the sum of within-coset pair counts is maximized by sizes n-8 and 8 under the cap, by convexity. A pair within a coset contributes one realized involution, with no duplicates by weak Sidon, and a cross-coset pair contributes none. Thus the triple-sum theorem holds for such A even in groups of arbitrarily high 2-rank.

## 3. Scope and priority

The canonical event theorem is established prior mathematics; our contribution is the specific block-sum count and resulting explicit sufficient conditions, plus the stronger weak-Sidon difference-path bound and exact all-size weak-Sidon theorem. Targeted searches for Sun's triple-sum question, Sidon subsets and local-lemma constructions did not locate the same bounds; this is not exhaustive novelty clearance. The full arbitrary-subset conjectures remain open. No original verified-count increment.
