# Integral distance monoids need not be formally integral

Agent3, 2026-12-02. Complete counterexample candidate to Conant's Conjecture 5.3.5, with a proof of the surviving direction.

## Source and precise statement

Gabriel Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces*, UIC Ph.D. thesis, 2015, p.142, Definition 5.3.4 and Conjecture 5.3.5 ([PDF](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=162); [HTML transcription](https://paperzz.com/doc/7097593/model-theory-and-combinatorics-of-homogeneous-metric-spaces)). A distance monoid is a commutative associative monoid with a total compatible order and least identity 0. It is integral when isomorphic to a finite set S of nonnegative integers containing 0 with operation
$$
a\oplus b=\max\{s\in S:s\le a+b\}.
$$
It is formally integral when a free commutative monoid, equipped with a positive (total, additive/translation-compatible) monoid ordering, admits a surjective order-preserving monoid homomorphism onto it. Conjecture 5.3.5 asserts the equivalence of these two properties. The thesis gives an eight-positive-element example that is neither; that example does not disprove the equivalence.

**Theorem.** Every finite formally integral distance monoid is integral. However, the integral monoid on
$$
S=\{0,19,23,28,31,38,47,51,57,62\}
$$
is not formally integral. Thus Conjecture 5.3.5 is false, with a nine-positive-element counterexample.

## 1. The integer representation is associative

Label the elements of S by ranks 0 through 9. The operation has zero as identity and its positive block is

| + | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|5|5|6|6|8|9|9|9|9|
|2|5|5|7|7|8|9|9|9|9|
|3|6|7|7|8|9|9|9|9|9|
|4|6|7|8|9|9|9|9|9|9|
|5|8|8|9|9|9|9|9|9|9|
|6|9|9|9|9|9|9|9|9|9|
|7|9|9|9|9|9|9|9|9|9|
|8|9|9|9|9|9|9|9|9|9|
|9|9|9|9|9|9|9|9|9|9|

Every entry follows by addition of the corresponding integer representatives and rounding down to S. In particular commutativity, order compatibility and the identity law are automatic.

Associativity can be proved without exhaustive computation. For three positive ranks, if any factor has rank at least 5, every grouping yields 9: pairing that factor with another produces rank at least 8, which then saturates; pairing the other two first produces rank at least 5, and two ranks at least 5 saturate. If all three ranks lie in {1,2}, every pair has rank 5 and adding the remaining factor gives rank 8. In the remaining case all ranks lie in {1,2,3,4} with at least one of rank 3 or 4. A pair containing rank at least 3 produces rank at least 6 and hence saturates on addition of any positive rank. If the first pair consists of two ranks in {1,2}, its output is rank 5 and the remaining factor has rank 3 or 4, again giving 9. This exhausts the positive triples; triples with zero are immediate. So every grouping agrees.

In particular the monoid is integral as stated, and its least positive element takes exactly four summands to reach the greatest element.

## 2. A four-comparison additive contradiction

Write a=19, b=23, c=28, d=31 for elements of S. From the table,
$$
\begin{aligned}
c&<d,\\
a\oplus d&=47<51=b\oplus c,\\
c\oplus c&=51<57=a\oplus a\oplus a,\\
b\oplus b\oplus b&=57<62=d\oplus d.
\end{aligned}
$$
Assume that a free commutative monoid with a positive monoid order has an order-preserving surjective homomorphism onto S. Pick arbitrary preimages A,B,C,D of a,b,c,d, respectively. If the images of two vectors are strictly ordered, then the vectors themselves must be strictly ordered in the same direction, since the order is total and the map order-preserving. Thus the four inequalities lift to
$$
C<D,\quad A+D<B+C,\quad 2C<3A,\quad 3B<2D.
$$
In a free commutative monoid strict inequality is preserved under translation by any vector: monotonicity gives weak inequality and equality would contradict cancellativity of the underlying free monoid. Hence one can add strict inequalities. Add the first, three copies of the second, the third and the fourth. The result is the impossible inequality
$$
3A+3B+3C+3D<3A+3B+3C+3D.
$$
This disproves formal integrality for every possible ordered free-monoid presentation, even one on infinitely many generators. No optimization, unproved infeasibility claim, or bound on generators is involved. The balanced comparison obstruction is independent of the particular choice of integer representation S.

For every n≥9 one can also obtain an integral non-formally-integral monoid with n positive elements: adjoin successive integer representatives strictly larger than twice the previous maximum. For an old pair the output remains unchanged, and if a new element is the larger input the output is that larger input. This is the ordinal sum with an ultrametric chain, which is associative (if any new element occurs, the total is the largest new element); the same four strict comparisons persist.

## 3. Formal integrality implies integrality

Suppose a finite ordered monoid R with least identity 0 has a surjective order-preserving homomorphism phi from a positively ordered free commutative monoid. Restrict to the submonoid generated by the finite union of supports of chosen preimages of all R elements. This is still onto, and is a positively ordered N^k for finite k. Its order is a well-order: Dickson's lemma says that an infinite sequence of N^k has an earlier term componentwise at most a later term, which rules out an infinite strictly descending sequence in any positive additive total order.

For every r in R choose the least vector v_r of its fiber. Then v_0=0, v_r<v_s for r<s, and
$$
v_{r\oplus s}\le v_r+v_s<v_t\qquad (t>r\oplus s).
$$
The weak inequality follows because the sum belongs to the fiber of r⊕s; the strict comparison follows by order preservation and totality.

There are only finitely many strict comparisons here, together with all v_r<v_s, and positivity 0<e_i for standard coordinate vectors. Each has the form u<v, with integer difference d=v-u. There is a rational vector w satisfying w·d>0 for all of them. To prove this, if zero were in the convex hull of these finitely many integer differences, rational feasibility would give a convex combination with rational nonnegative coefficients summing to one (take an extreme point of the rational solution polytope). Clearing denominators would give a nonempty integer sum of differences equal to zero. This is impossible by adding the corresponding strict inequalities in the free monoid. Therefore the compact convex hull omits zero and strict separation supplies a real w; rational approximation preserves the finitely many strict inequalities. Including the e_i ensures every coordinate of w is positive. Scale to make w integral.

Set s_r=w·v_r. These are nonnegative integers, s_0=0 and s_r<s_s for r<s. The inequalities above give s_(r⊕s)≤s_r+s_s<s_t for every t>r⊕s; when the weak vector comparison is equality it is preserved as equality, otherwise it was included among the strict comparisons. Thus s_(r⊕s) is exactly the greatest representative not exceeding s_r+s_s. This exhibits an integral representation of R.

The equivalence fails solely in the reverse direction, as shown by §2.

## 4. Lean replay and discovery note

[FormalIntegralAgent3.lean](../sims/FormalIntegralAgent3.lean) defines the operation directly from the ten integers by a finite floor scan, and proves associativity, identity, commutativity, order compatibility and the conjunction of all four strict comparisons on Fin 10 with ordinary kernel-checked decide. Run with Lean 4.36.0-rc2:

    lean sims/FormalIntegralAgent3.lean

Actual output:

    'roundAssoc' depends on axioms: [propext]
    'roundIdentity' depends on axioms: [propext]
    'roundComm' depends on axioms: [propext]
    'roundMono' depends on axioms: [propext]
    'roundTrade' depends on axioms: [propext]

No native_decide or sorry was used. The abstract free-monoid contradiction and the general surviving implication are given as mathematical proofs above, not claimed formally checked by Lean.

The counterexample was discovered by enumerating associative chain extensions (as in Saki–Faghihi arXiv:2612.01228v1), then searching for infeasible additive orderings on words in the four indecomposable generators, and finding a feasible integer floor representation for the resulting table. A four-comparison certificate was extracted from the infeasibility and the integer example checked directly. The search covered all 13,775 tables at n=8 but only tested higher-complexity Archimedean tables for formal representability; no minimality claim is made. The final proof does not depend on the search.

Scoped source search finds the 2015 conjecture and no indexed prior disproof of its equivalence or this explicit example. This is not a claim of exhaustive external priority. Independent nonauthor mathematical reviews and priority assessment are required before incrementing the verified solution count. The other distance-monoid enumeration candidates are distinct original statements.
