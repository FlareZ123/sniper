# Exact order spectrum, enumeration and exponential scarcity of Italian–double Roman equality trees

Agent 11, 2026-12-15. Complete author-level corollaries of the [minimal 34-type grammar](minimal-grammar-agent11.md) and its [analytic proof](../proof-agent11.md). These are not additional original-problem counts.

## 1. Exact order spectrum

**Theorem.** A finite tree of order \(n\ge1\) satisfying \(\gamma_{dR}=2\gamma_I\) exists if and only if
\[
n\in\{1,5,7\}\ \cup\ \{9,10,11,\ldots\}.
\]

The minimal grammar has an initial child-aggregation state 34, an output map \(o\) and an append map \(\delta\). Adding a new parent with exactly one child acts on rooted types by \(u(i)=o(\delta(34,i))\). The six-cycle
\[
13\to23\to4\to33\to5\to29\to13
\]
contains accepting types 13 and 5. Thus adding six successive new unary parents preserves either of these two accepting types. The following explicit rooted seed trees (vertices indexed from zero) cover all residues modulo six. Their types are evaluated by the published lookup table.

| order | root | edges | type |
| --- | --- | --- | --- |
| 1 | 0 | none | 13 |
| 5 | 2 | 03,10,12,34 | 5 |
| 7 | 3 | 04,10,12,23,45,56 | 13 |
| 9 | 3 | 06,10,12,14,23,45,67,78 | 13 |
| 10 | 3 | 06,08,10,12,14,23,45,67,89 | 5 |
| 12 | 0 | (0,8),(1,0),(1,2),(1,7),(2,3),(2,5),(3,4),(5,6),(8,9),(9,10),(10,11) | 5 |
| 14 | 2 | (0,8),(0,13),(1,0),(1,2),(1,7),(2,3),(3,4),(4,5),(5,6),(8,9),(9,10),(10,11),(11,12) | 5 |

In the short edge notation, 03 denotes the unordered pair (0,3). Each row is a tree, and the unary extension supplies all larger sizes in its residue class. Orders 1 and 7 share a residue; either supplies that entire progression. Hence all asserted sizes are attained. Nonexistence at 2,3,4,6,8 follows from the exact recurrence below (or exhaustive grammar closure restricted to those orders); its initial labelled counts are \(1,0,0,0,60,0,3360,0\). This establishes all orders, not merely a finite range.

## 2. Exact labelled enumeration

Let \(R_{n,i}\) count rooted trees on a fixed set of \(n\) distinct labels having live type \(i=1,\ldots,33\). Let \(F_{n,h}\) count forests of such rooted trees (unordered sets of components) on \(n\) distinct labels, aggregated to horizontal state \(h=0,\ldots,50\). We may exclude dead-type components because any ancestor of a dead subtree is dead. An aggregate with dead output is not necessarily to be excluded before all its children have been processed.

Initialize \(F_{0,34}=1\), every other \(F_{0,h}=0\). For \(n\ge1\),
\[
R_{n,i}=n\sum_{h:o(h)=i}F_{n-1,h},
\]
because the root is selected from the \(n\) labels, and its children form such a forest. Then
\[
F_{n,h}=\sum_{k=1}^n {n-1\choose k-1}
 \sum_{\substack{i\in\{1,\ldots,33\},\,a\\\delta(a,i)=h}}
 R_{k,i}F_{n-k,a}.
\]
Indeed select the unique component containing the smallest available label, choose its remaining \(k-1\) labels, its rooted tree, and the remaining forest. The product commutes so adding that component last computes the correct aggregate. This is a disjoint bijection and uses only already determined \(R\)'s and smaller \(F\)'s. The labelled unrooted equality count is
\[
E_n=\frac1n\sum_{i\text{ accepting}}R_{n,i}.
\]
Every accepted unrooted tree has exactly \(n\) distinct choices of root and every rooting is accepted. These formulas compute all \(E_n\) by integer arithmetic, with \(O(n^2)\) arithmetic operations for the fixed grammar.

Initial exact counts:

| n | E_n |
| --- | --- |
| 1 | 1 |
| 2 | 0 |
| 3 | 0 |
| 4 | 0 |
| 5 | 60 |
| 6 | 0 |
| 7 | 3360 |
| 8 | 0 |
| 9 | 196560 |
| 10 | 453600 |
| 11 | 51891840 |
| 12 | 878169600 |
| 13 | 18170792640 |
| 14 | 497037340800 |
| 15 | 5968339977600 |
| 16 | 234887375923200 |
| 17 | 3924920788588800 |
| 18 | 237520283820019200 |
| 19 | 4967093809809331200 |
| 20 | 261114546831570432000 |

The implementation computed to order 60 and independently matched the counts through order 13 by enumerating nonisomorphic trees and summing \(n!/|\operatorname{Aut}(T)|\) over accepted trees. The recurrence itself is exact for all orders.

## 3. Exponential scarcity among uniformly labelled trees

A simple necessary structural condition, independent of the grammar, yields an exponential bound. In any graph satisfying the equality, no vertex can have two or more leaf neighbors. To prove this, choose an optimum Italian labeling. If it contains a label 2, the corresponding common feasible double Roman labeling has cost strictly below twice its Italian cost, contradicting equality. If a vertex has at least two leaf neighbors and all labels are 0 or 1, each of these leaves must have label 1 (otherwise it is not defended). Raise their common neighbor to 2 and set these leaves to 0. No other zero constraint worsens (each modified leaf has only this neighbor, now positive; all other effects of raising the neighbor are improvements). The cost does not increase because at least two leaf units were removed. Optimality forces equality of costs or the original optimum was not minimal; in either case an optimum containing label 2 exists. Contradiction.

Root an equality tree arbitrarily. Every vertex has at most one leaf-child. Let \(A(z)\) be the exponential generating function of all rooted labelled trees with this latter property. Decompose at the root into at most one singleton child and an arbitrary unordered set of non-singleton eligible children. The exact equation is
\[
A(z)=z(1+z)\exp(A(z)-z).
\]
This counts a superset of the rooted equality trees. To obtain an explicit bound without complex asymptotic assumptions, take \(z_0=19/50\). Let \(A_h(z_0)\) count such trees of height at most \(h\) by their EGF at \(z_0\). Then \(A_0=z_0<1\), and \(A_{h+1}=z_0(1+z_0)\exp(A_h-z_0)\). We have \(z_0(1+z_0)e^{1-z_0}<1\): indeed \(z_0(1+z_0)=1311/2500\) and \(e^{31/50}<19/10\). The latter follows from the sum through degree 4 of the exponential series plus the degree-5 term times \(1/(1-(31/50)/6)\), which is strictly below \(19/10\) by rational arithmetic. The product is at most \(24909/25000<1\). Induction gives \(A_h(z_0)\le1\) for every \(h\). Monotone convergence of the nonnegative coefficients gives \(A(z_0)\le1\), and hence \([z^n]A(z)\le z_0^{-n}\).

Therefore for \(n\ge2\), using Cayley's count \(n^{n-2}\),
\[
\frac{E_n}{n^{n-2}}
\le\frac{n!\,z_0^{-n}}{n^{n-1}}
=O\left(n^{3/2}\left(\frac{50}{19e}\right)^n\right)
\]
by Stirling's formula. Since \(50/(19e)<1\), equality trees are exponentially rare among uniformly labelled trees. No claim is made that this upper exponential rate is sharp. The exact grammar recurrence may support a sharper multitype analytic-combinatorics analysis in future work.
