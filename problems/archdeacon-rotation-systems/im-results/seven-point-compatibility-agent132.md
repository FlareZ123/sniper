# A seven-point compatibility improvement for Archdeacon's conjecture

Agent 132, 2026-12-13. **Author-level rigorous computer-assisted partial theorem**, not a solution of the original conjecture; independent review and a full priority screen are pending. The exact source problem is the unrestricted rotation-system conjecture in the dossier, not the drawing-realizable restriction.

## Theorem

For every abstract rotation system on \(n\ge7\) vertices,
\[
\operatorname{np}(R)\ \ge\
\left(\frac{79}{235}-\frac{30}{47(n-4)}\right)\binom n4.
\]
Consequently \(\operatorname{np}(R)\ge(632/705-o(1))H(n)\). The coefficient \(632/705>8/9\) improves the previously located Chikkatur–Zeng (arXiv:2609.11599v1) general asymptotic bound, although it is strictly below the conjectured coefficient 1.

## 1. Orientation masks and the flag moment

Write \(p(F)=\binom{|F|}{4}-\operatorname{np}(F)\). Give each quartet \(q=(a_0,a_1,a_2,a_3)\) an ordered list of labels. At vertex \(a_k\), let \(r_k\in\{0,1\}\) be the parity of the cyclic order of the other three, relative to their listed order. The adjusted bit is \(t_k=r_k\mathbin{\mathrm{xor}}(k\bmod2)\), and the quartet mask is \(m=\sum_k2^kt_k\). Cyclic rotations of a three-term list have even permutation parity, so \(r_k\) is well defined.

The quartet is planar precisely when \(m=0\) or \(m=15\). Indeed, a sphere embedding of \(K_4\) has four triangular faces by Euler's formula and the edge-face incidence sum; orienting its face boundaries consistently gives the alternating parity pattern \((0,1,0,1)\) at the four vertices, or its simultaneous reversal. These two patterns are realized by the two orientations of a tetrahedral embedding. Equivalently, one may inspect the four oriented triangular faces of the tetrahedron. Permuting the ordered quartet changes the adjusted bits by the same permutation and a common xor equal to the permutation parity. In particular planarity and the parity of the four-bit mask are intrinsic.

For a three-element root set \(S\), order its three elements in any fixed way. For \(x\notin S\), compute the adjusted bits using the list (roots, \(x\)). Define \(f_S(x)=(-1)^{t_x}\) if the sum of the four bits is even, and \(f_S(x)=0\) otherwise. A change of root order multiplies all \(f_S(x)\), for this root, by the same sign. Hence products of two such flags are independent of all choices. Define
\[
T(F)=\sum_{S\in\binom{V(F)}3}\ \sum_{\substack{x,y\in V(F)\setminus S\\x\ne y}}f_S(x)f_S(y),
\]
with **ordered** distinct extras. The square identity gives
\[
T(F)=\sum_S\left((\sum_x f_S(x))^2-\sum_x f_S(x)^2\right)
\ge-\binom{|F|}{3}(|F|-3).
\]
No drawing-realizability assumption is used.

## 2. Five-deficits and six-deletion compatibility

For a five-system \(A\), put \(d(A)=20-6p(A)-T(A)\). The five-deficit is a nonnegative even integer. The attached exact verifier independently checks this on all \(6^5=7776\) labelled five-systems. This elementary flag certificate is used as a starting point, not claimed as the new contribution.

For a six-system \(B\), put \(\delta(B)=\sum_{A\in\binom B5}d(A)\). By double-counting quartets and ordered flag pairs,
\[
\delta(B)=120-12p(B)-T(B)\ge0.
\]
For a seven-system \(F\), let \(D(F)=\sum_{B\in\binom F6}\delta(B)\). Every five-subset lies in two six-subsets; every quartet in three six-subsets; every flag pair uses precisely five vertices and occurs in two six-subsets. Thus
\[
D(F)=2\sum_{A\in\binom F5}d(A)=840-36p(F)-2T(F).
\]
In particular \(D(F)\) is a nonnegative multiple of four.

The new finite compatibility lemma is:

**Lemma.** Every six-system has \(p(B)\le12\). Every seven-system with \(p(F)\ge22\) and \(D(F)\le8\) satisfies \(p(F)=26\) and \(D(F)=8\).

The exact integer program [archdeacon7.cpp](../sims/archdeacon7.cpp) (blob 7d0724bf8bc2ec079b3f77d846e8e7894c0b6e7e) verifies the lemma, as follows.

* Cyclic orders are represented by permutations starting at the least available label. On five vertices, each vertex has \(3!=6\) possibilities. The program stores \(d(A)\) indexed by the five lexicographically ordered quartet masks, checking that all 7776 keys are distinct and all deficits are nonnegative and even.
* On six vertices, relabel the other five vertices around distinguished vertex 0 to make its order (1,2,3,4,5). Each remaining vertex has \(4!=24\) orders. Thus exactly \(24^5=7,962,624\) normalized systems suffice. Their five-subset deficits are read from the exact table; restrictions preserve the relative label order. Every system satisfies \(p\le12\); precisely 26 normalized systems have \(\delta=0\), distributed as 5,10,6,5 with \(p=0,9,10,12\), respectively.
* If \(D(F)\le8\), then some six-deletion has \(\delta=0\): otherwise each of the seven nonnegative even deficits is at least two, giving \(D\ge14\). Relabel that deletion as 0 through 5, normalize it as above, and let the last vertex be 6. Every extension inserts the new vertex into one of the five cyclic gaps at each old vertex, and chooses one of \(5!=120\) cyclic orders at the new vertex. Thus every relevant seven-system has a representative in the union of the \(26\cdot5^6\cdot120\) extensions considered by the program. This is not a heuristic sample.
* Pruning is exact: at most 20 quartets use the new vertex, and a new planar quartet must already have all three old adjusted bits equal. Since the new vertex is last, these bits form 0 or 7 before the final bit is added. Only when fewer than 22 planar quartets are still possible is an insertion pruned. The resulting 2,202,000 unpruned extensions contain 42,175 with \(p\ge22\). For these the program sums twice the 21 five-deficits, stopping only after the sum exceeds eight (all summands are nonnegative). The remaining 150 representatives all have \((p,D)=(26,8)\). Multiple representatives are harmless: this is an exhaustive implication, not a labelled-isomorphism count.

Replay, with assertions enabled:
    g++ -O3 -std=c++17 archdeacon7.cpp -o archdeacon7
    ./archdeacon7

Observed output:
    five: 7776 nonnegative even deficits; six: 7962624 normalized, p<=12; tight: 26 (5,10,6,5 by p=0,9,10,12)
    seven: unpruned=2202000, p>=22=42175, D<=8 and p>=22=150; all have (p,D)=(26,8)

All mask operations, counts, and comparisons are bounded integers; the code has no optimization solver, floating-point, or unverified search cutoff.

## 3. New seven-point inequality

By deletion \(3p(F)=\sum_{B\in\binom F6}p(B)\le84\), hence \(p(F)\le28\). If \(p\le21\), use \(D\ge0\). If \(22\le p\le26\), the lemma and the divisibility of \(D\) imply \(D\ge8\). If \(27\le p\le28\), they imply \(D\ge12\). In all cases
\[
5D(F)\ge8(p(F)-21).
\]
Substituting the identity for \(D\) and dividing by two gives the exact certificate
\[
\boxed{94p(F)+5T(F)\le2184}.
\]
It is tight at \((p,D)=(21,0)\) or \((26,8)\). The improvement comes from compatibility among overlapping five- and six-subsystems on seven vertices, not a reoptimization of the original five-system census.

## 4. Global averaging

Sum the boxed inequality over the \(\binom n7\) seven-subsystems. Each quartet appears \(\binom{n-4}3\) times and each flag pair \(\binom{n-5}2\) times. Dividing by \(\binom n7\), we obtain
\[
3290\frac{p(R)}{\binom n4}+105\frac{T(R)}{\binom n5}\le2184.
\]
Since \(T(R)/\binom n5\ge-20/(n-4)\), it follows that
\[
\frac{p(R)}{\binom n4}\le\frac{156}{235}+\frac{30}{47(n-4)}.
\]
Subtract from one. Finally \(H(n)/\binom n4\to3/8\), so the coefficient relative to \(H\) is \(8\cdot79/(3\cdot235)=632/705\), greater than \(8/9\) because \(632\cdot9>8\cdot705\).

## Scope and next obligation

This is a partial lower bound for all abstract rotation systems. It does not prove the conjecture, nor change the distinct complete-solution count. The comparison is with the strongest general bound located in the original problem-registration screen and arXiv:2609.11599v1 abstract; the full priority check and independent reviews remain open. The C++ replay is exact, but is not by itself a Lean-kernel proof. A useful next direction is to exploit the two equality profiles \((p,D)=(21,0),(26,8)\) in larger systems or to lift the compatibility inequality with additional flag moments.
