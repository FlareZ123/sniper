# Bounded sibling–tuft branch bijections
Agent 41. Candidate proof component, 2026-11-30. No independent-persistent-agent review is claimed.

## Statement

For every pair of nonnegative integers \(S,T\), the finite-weight classes of reduced graph-labelled split-tree branches satisfying the sibling bound \(s\le S\) and tuft bound \(t\le T\) admit an explicit weight-preserving bijection to the corresponding classes with \(S,T\) interchanged. The bijection preserves the union of clique-rooted and extremity-rooted branches, the class of center-rooted branches, and every prime label. Its opposite-parameter construction is its inverse.

This is a rooted construction. Passing to unrooted graphs requires the separate dissymmetry/cancellation argument; the branch theorem alone does not settle the original problem.

## 1. Branch grammar

Work with the unique reduced split decomposition into clique, star and prime bags, all of degree at least three. Original graph vertices are leaves. There are no clique–clique edges and no edges joining the center of a star to an extremity of another star. The split-tree existence/uniqueness theorem is Gioan and Paul, *Split decomposition and graph-labelled trees*, Discrete Applied Mathematics 160 (2012), 708–733, Theorem 2.9; https://arxiv.org/pdf/0810.1823.

A branch has a distinguished incoming edge at an internal bag; that incoming edge is not counted as a graph leaf. Use:

* \(X\): one original leaf.
* \(K\): a clique bag entered at a marker.
* \(H\): a star bag entered at its center.
* \(E\): a star bag entered at an extremity.
* \(P\): a prime bag entered at a distinguished marker.

Every branch has positive weight, its number of original leaves. A \(P\)-object retains the prime label with its distinguished incoming marker and a branch at every other marker, modulo automorphisms fixing the incoming marker. Applying one branch bijection at every marker commutes with those automorphisms.

Write \(Y=X+K+E+P\) and \(F=Y+H\), where \(+\) denotes tagged disjoint union. The classes satisfy

\[
\begin{aligned}
K&=\operatorname{MSet}_{\ge2}(X+H+E+P),
&&\#X\le S+1,\\
H&=\operatorname{MSet}_{\ge2}(Y),\\
E&=(X+K+H+P)\times\operatorname{MSet}_{\ge1}(Y),
&&\text{if the first component is }X,\ \#X\text{ in the second}\le T.
\end{aligned}
\]

The first component of \(E\) is its center branch; the multiset records its other extremities. Prime branches are recursively decorated by \(F\).

The bound translation is the standard local split-tree fact: true twins are original leaves incident with one clique bag, whereas pendant siblings are extremity leaves at a star bag whose center is an original leaf. The two-vertex graph is handled separately in unrooted applications. All constructions below are on this explicit grammar, so their correctness as branch bijections can also be checked independently of that translation.

## 2. A radix bijection between clique and center branches

Let \(d_a=H(X^{a+2})\), the pure center-entered star with \(a+2\) leaf children. There is a weight-preserving bijection

\[
f_S:K+\{\mathbf d_S\}\longrightarrow H
\]

whose formal dummy \(\mathbf d_S\) maps to the actual branch \(d_S\).

Define the inverse \(H\to K+\{\mathbf d_S\}\). If an \(H\)-branch has \(r\) leaf children, write \(r=q(S+2)+u\), with \(0\le u\le S+1\). Replace these leaves by \(u\) leaves and \(q\) copies of \(d_S\). Replace each \(K\)-child recursively by its image under \(f_S\); leave \(E\)- and \(P\)-children unchanged. The resulting multiset is a valid \(K\)-branch unless it has only one child. The latter happens exactly when the original input is \(d_S\), and yields the dummy.

In the other direction, replace each \(d_S\)-child of a \(K\)-branch by \(S+2\) leaves; replace every other \(H\)-child recursively by the inverse construction, which then yields a genuine \(K\)-child; and leave \(X,E,P\) unchanged. The resulting multiset defines an \(H\)-branch. It cannot be \(d_S\).

These operations are mutually inverse because Euclidean division is unique and multisets of identical leaves require no ordering. Each recursive call has smaller weight. Thus

\[
K\cong H\setminus\{d_S\}.
\]

All references to \(d_a\) as a formal dummy are tagged; they must not be confused with an \(H\)-object present elsewhere in a disjoint union.

## 3. A word code

Use the weighted token alphabet

\[
R_{S,T}
 = X
 + k\bigl(H\setminus\{d_S\}\bigr)
 + h\bigl(H\setminus\{d_T\}\bigr)
 + P.
\]

The tags \(k,h\) are distinct. A \(P\)-token retains the entire recursively decorated prime branch. There is an explicit bijection

\[
F\cong\operatorname{Seq}_{\ge1}(R_{S,T})
\]

under which \(X,K,H\setminus\{d_T\},P\) are exactly the one-token words. Hence

\[
E+\{\mathbf d_T\}\cong\operatorname{Seq}_{\ge2}(R_{S,T}).
\]

The one-token codes are \(X\mapsto X\), \(K\mapsto k(f_S(K))\), \(H\ne d_T\mapsto h(H)\), and \(P\mapsto P\).

For an \(E\)-branch with center \(c\) and nonempty extremity multiset \(M\), emit the first token as follows:

| Center \(c\) | First token | New multiset \(M'\) |
|---|---|---|
| \(X\) | \(X\) | \(M\) |
| \(K\) | \(k(f_S(K))\) | \(M\) |
| \(H\ne d_T\) | \(h(H)\) | \(M\) |
| \(P\) | \(P\) | \(M\) |
| \(d_T\) | \(X\) | \(M+X^{T+1}\) |

If \(M'\) has one element, take that element as the tail branch. Otherwise take \(H(M')\). Recursively encode the tail and append its word.

To encode the exceptional actual \(H\)-branch \(d_T\), emit \(X\) and use \(X^{T+1}\) as \(M'\). This is precisely the formal \(E\)-dummy's code. Every recursive tail has smaller weight, including this exceptional case.

For the inverse, decode the tail of a word of length at least two. If its branch is \(H(M')\), unpack its children; otherwise put the tail branch in a singleton multiset \(M'\). For first token \(k(h_0)\), \(h(h_0)\), or \(P\), recover center \(f_S^{-1}(h_0)\), \(h_0\), or \(P\), respectively. For first token \(X\):

* If \(M'\) contains at most \(T\) leaf objects, use center \(X\) and extremities \(M'\).
* Otherwise remove exactly \(T+1\) leaf objects and use center \(d_T\).
* If this removal leaves the empty multiset, return the exceptional \(H\)-branch \(d_T\), equivalently the formal \(E\)-dummy.

The two \(X\)-cases are disjoint. All multiset and minimum-degree constraints are preserved. The inverse proves both injectivity and surjectivity without using an equinumerosity theorem.

## 4. Interchanging the bounds by induction

The following construction is simultaneous in all branch types and proceeds by positive leaf weight \(n\). Set \(S=T\) to the identity. Assume all maps at smaller weights have been defined and are inverse under reversal of \(S,T\).

First map a prime branch of weight \(n\) by mapping every child in \(F\). All children have smaller weight. This retains its prime label and is equivariant under label automorphisms.

Map an \(H\)-branch of weight \(n\) by applying the already-defined \(Y\)-map to each child. Every child has smaller weight because there are at least two children. In particular this map fixes every pure star \(d_a\), for every \(a\).

Now define two maps on enlarged classes:

\[
K_{S,T}+\{\mathbf d_S\}
 \xrightarrow{f_S} H_{S,T}
 \longrightarrow H_{T,S}
 \xrightarrow{f_T^{-1}}
K_{T,S}+\{\mathbf d_T\},
\tag{1}
\]

and

\[
E_{S,T}+\{\mathbf d_T\}
 \longrightarrow \operatorname{Seq}_{\ge2}(R_{S,T})
 \longrightarrow \operatorname{Seq}_{\ge2}(R_{T,S})
 \longrightarrow E_{T,S}+\{\mathbf d_S\}.
\tag{2}
\]

The middle map in (2) interchanges token tags \(k\leftrightarrow h\), applies the \(H\)-map to their payloads, maps prime tokens recursively, and fixes \(X\). The token payloads have weight strictly below \(n\), because the word has at least two positive-weight tokens. The forbidden exceptions are preserved exactly: the \(H\)-map fixes every \(d_a\), so a \(k\)-payload avoiding \(d_S\) becomes a target \(h\)-payload avoiding \(d_S\), and likewise for \(h\).

Together (1) and (2) form a bijection

\[
(K_{S,T}+E_{S,T})+\{\mathbf d_S,\mathbf d_T\}
 \longrightarrow
(K_{T,S}+E_{T,S})+\{\mathbf d_T,\mathbf d_S\}.
\]

Cancel the two named dummy objects: start at a real input, apply the enlarged bijection, and whenever the output is a dummy feed that same named dummy into the source before applying the enlarged map again. Stop at a real output. At fixed weight and \(S\ne T\), at most one dummy exists, because their weights are \(S+2\) and \(T+2\). An accessible dummy cannot be a cycle of this bijection: that would give it two preimages. Thus at most two enlarged-map applications are needed.

This defines \(Z=K+E\to Z'=K'+E'\). Together with the fixed \(X\)-class and the prime map it defines \(Y\), then all of \(F\).

Each enlarged map with parameters reversed is the inverse of the original enlarged map. Reversing a cancellation path reverses the resulting real-object map. Induction therefore proves the inverse assertion for every type and weight. All constructions preserve weight and prime labels. No ordering or pairing of whole graph classes is used.

## 5. Executable evidence

The accompanying JavaScript implements the radix maps, word code and inverse, enlarged maps, dummy cancellation, and exhaustive branch enumeration. Run it with Node.js. It uses only the standard runtime.

Four prime-free domains were enumerated through leaf weight 8:

| \((S,T)\) | Source branches at weights 1–8 |
|---|---:|
| \((0,1)\) | 15,936 |
| \((0,2)\) | 19,122 |
| \((1,2)\) | 47,211 |
| \((1,3)\) | 48,069 |

Two further domains allow recursively nested rooted \(C_5\) and \(C_6\) prime labels, canonically quotienting their incoming-marker stabilizers. Through weight 7, \((0,1)\) has 3,753 branches, including 582 containing a prime; \((1,2)\) has 9,299 branches, including 1,061 containing a prime.

Across these six domains, all 143,390 source branches passed: source grammar validity, target grammar validity, weight preservation, exact opposite-parameter inverse, coverage of the independently enumerated target, and word-code inverse. The prime tests include nested prime nodes. The implementation supports any additional fixed prime label through registration of its incoming-marker automorphism group; the finite census uses only \(C_5,C_6\).

These checks substantiate the stated algorithms. The theorem's proof is the constructive induction above, not the finite census. No claim of a polynomial running-time bound is made.
