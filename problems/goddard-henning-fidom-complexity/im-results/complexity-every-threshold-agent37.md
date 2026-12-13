# Complexity of the fractional idomatic number at every rational threshold

## Abstract

We answer the complexity question in the final section of Goddard and Henning, *Independent domination, colorings and the fractional idomatic number of a graph*, Applied Mathematics and Computation 382 (2020), 125340. For every fixed rational \(t>1\), deciding whether a nonempty finite simple graph \(X\) satisfies \(\operatorname{FIDOM}(X)\ge t\) is NP-complete, even when \(X\) is connected and has any prescribed constant minimum degree. The reduction is explicit and uses ordinary graph coloring, not any hardness assertion about fractional coloring. We derive an exact corona formula in terms of the fractional chromatic number, and an exact fractional chromatic threshold gadget. Thus exact evaluation is NP-hard.

## Source and scope

The original paper, DOI [10.1016/j.amc.2020.125340](https://doi.org/10.1016/j.amc.2020.125340), asks in “Other questions” about the computational complexity of the fractional independent domination number. The publisher's [article page](https://www.sciencedirect.com/science/article/pii/S0096300320303064) exposes the question and definitions. The [author manuscript](https://people.computing.clemson.edu/~goddard/papers/fractIndepNoBibFinal.pdf) and the authors' 2021 survey chapter give product formulas and bounds in terms of ordinary chromatic number; those results do not settle the computational question. Scoped searches on 2026-12-13 for “fractional idomatic number” / “fractional idiomatic number” / “fractional independent domatic number” with complexity, NP-hardness, NP-completeness and corona did not locate a subsequent answer or the corona formula below. This is author-side priority evidence, not an independent exhaustive novelty determination. The previously established lexicographic multiplication rule is explicitly credited and reproved for completeness.

## 1. Two finite LPs

For a nonempty finite simple graph \(X\), let \(\mathcal M(X)\) denote its maximal independent sets (equivalently, independent dominating sets), and let \(\mathcal I(X)\) include all independent sets, including the empty set. Define
\[
D(X)=\max\left\{\sum_{S\in\mathcal M(X)}w_S:w_S\ge0,\ \sum_{S\ni v}w_S\le1\quad(v\in V(X))\right\}.
\]
This is exactly FIDOM: normalizing any multiset family by its maximum vertex multiplicity gives feasible weights with the family's ratio as objective. Conversely an optimal rational LP solution exists; clearing denominators yields a multiset family with ratio at least its objective. (If no capacity constraint were tight, scaling all positive weights would improve the objective.) The finite LP is bounded since every maximal independent set is nonempty.

Equivalently, for \(t>0\), \(D(X)\ge t\) iff there is a probability distribution on \(\mathcal M(X)\) under which every vertex has inclusion probability at most \(1/t\). Indeed, normalize feasible weights of total at least \(t\), or multiply the probabilities by \(t\).

The fractional chromatic number \(c(X)=\chi_f(X)\) is
\[
\min\left\{\sum_{I\in\mathcal I(X)}z_I:z_I\ge0,\ \sum_{I\ni v}z_I\ge1\quad(v\in V(X))\right\}.
\]
For \(0\le p\le1\), a random independent set with all vertex inclusion probabilities exactly \(p\) exists iff \(p\le1/c(X)\). For the nontrivial direction, normalize an optimal fractional coloring to a distribution whose marginals \(q_v\) satisfy \(q_v\ge1/c(X)\); conditionally on the chosen set, delete each included vertex independently with retention probability \(p/q_v\). The resulting set remains independent and has marginals \(p\). Conversely, any distribution with all marginals at least \(p>0\) gives a fractional coloring of weight \(1/p\).

## 2. Exact corona identity

For nonempty graphs \(G,H\), define \(G\odot H\) to have a core copy of \(G\), a private disjoint copy \(H_v\) of \(H\) at each core vertex \(v\), and all edges from \(v\) to \(H_v\), with no other additional edges. Write \(d=D(H)\) and \(c=c(G)\).

**Theorem 1.** If \(c>1\),
\[
D(G\odot H)=\min\left\{d+1,\frac{dc}{c-1}\right\}.
\]
For \(c=1\) the value is \(d+1\).

*Proof.* Every maximal independent set of the corona has the following form: select an independent core set \(I\) (not necessarily maximal); if \(v\in I\), select nothing in \(H_v\); if \(v\notin I\), select a maximal independent set of \(H_v\). Necessity follows because the private vertices have no neighbors outside \(H_v\cup\{v\}\). Sufficiency holds because an unchosen core vertex is dominated by a nonempty selected set in its private copy.

Suppose a distribution on these maximal independent sets has all marginals at most \(1/t\). Put \(p_v=\Pr(v\in I)\). Thus \(p_v\le1/t\). Conditional on \(v\notin I\), the private copy's maximal independent set has at least one vertex with marginal at least \(1/d\), by the defining optimum of \(D(H)\). If the conditioning event has probability zero the inequality below holds trivially. Otherwise the unconditional marginal constraint implies \((1-p_v)/d\le1/t\). Hence
\[
1-d/t\le p_v\le1/t.
\]
This implies \(t\le d+1\). If \(t>d\), the core independent-set distribution has all marginals at least \(1-d/t>0\), yielding \(1-d/t\le1/c\). For \(c>1\), this is \(t\le dc/(c-1)\). For \(t\le d\), the latter inequality also holds automatically.

Conversely, let \(t\) be the claimed right-hand side. Then \(t\ge d\ge1\) and \(p=1-d/t\) satisfies \(0\le p\le1/t\) and \(p\le1/c\). Choose a random independent core set with all marginals \(p\). Independently in every private copy whose core vertex is unchosen, use an optimal \(D(H)\) distribution. Core marginals are at most \(1/t\), and every private vertex has marginal at most \((1-p)/d=1/t\). The characterization in Section 1 proves attainability. The argument for \(c=1\) is identical with the second upper bound omitted. QED.

In particular, for a nonempty graph \(G\) with an edge,
\[
D(G\odot K_1)=\frac{\chi_f(G)}{\chi_f(G)-1}.
\]
This includes the previously noted complete-core examples. The two parameters determine each other on these coronas.

A related bound, not needed in the reduction: if \(G\) has no isolates, extend a fractional-coloring independent set with uniform marginals \(1/c(G)\) to any maximal independent set. For each vertex \(v\), a fixed neighbor \(u\) is in the initial independent set with probability \(1/c(G)\), and on that event \(v\) cannot be selected in the extension. Thus \(D(G)\ge c(G)/(c(G)-1)\), sharpening the ordinary-chromatic-number formulation in this general setting.

## 3. Every rational gadget value is realizable

We recall the lexicographic product rule from Goddard–Henning: \(D(A[B])=D(A)D(B)\). Here all vertices of the \(B\)-copy at \(u\) are adjacent to all vertices of the copy at \(v\) exactly when \(uv\in E(A)\). To see the equality, every maximal independent set in \(A[B]\) activates a maximal independent set of copies in \(A\), and within each activated copy it selects a maximal independent set of \(B\). For the lower bound choose optimal distributions independently at these two levels. For the upper bound, if all product marginals are at most \(1/t\), an activated copy with probability \(p_v>0\) has a conditional vertex marginal at least \(1/D(B)\), so \(p_v\le D(B)/t\); also true if \(p_v=0\). The activated-copy distribution implies \(D(A)\ge t/D(B)\). This proves the rule.

For each integer \(j\ge2\), let \(L_j=K_j\odot K_1\). By Theorem 1, \(D(L_j)=j/(j-1)\). Given any rational \(d=a/b>1\) with positive integers \(a>b\), form the iterated lexicographic product
\[
H=L_{b+1}[L_{b+2}[\cdots[L_a]\cdots]].
\]
The product rule telescopes to \(D(H)=a/b=d\). Each factor is nonempty, connected, and has no isolated vertices; the product also has all those properties. For fixed \(d\) the gadget is a fixed finite graph, regardless of the input size in the next section.

## 4. A fractional chromatic threshold that exactly detects ordinary coloring

For an integer \(k\ge3\), the Cartesian product \(P=G\square K_k\) has vertices \((v,i)\) for \(v\in V(G), i\in\mathbb Z/k\mathbb Z\). Two distinct vertices are adjacent when they have the same \(v\), or they have equal second coordinate and adjacent first coordinates in \(G\).

**Lemma.** For nonempty \(G\), \(\chi_f(P)\le k\) iff \(G\) is properly \(k\)-colorable.

*Proof.* Each fiber at \(v\) is a \(k\)-clique. Every independent set of \(P\) has size at most \(n=|V(G)|\). A fractional coloring of total at most \(k\), on summing all \(nk\) covering constraints, must have an independent set of size \(n\) with positive weight. Such a set selects precisely one \((v,i_v)\) for each \(v\), and its independence gives \(i_u\ne i_v\) on every edge \(uv\). Conversely, for a proper \(k\)-coloring \(f\) of \(G\), the \(k\) independent sets \(\{(v,f(v)+j):v\in V(G)\}\) as \(j\) ranges over \(\mathbb Z/k\mathbb Z\) partition \(V(P)\). Thus \(P\) is \(k\)-colorable and \(\chi_f(P)\le k\). QED.

This is a direct proof of the specific fractional chromatic reduction; no appeal to a possibly stronger fixed-threshold fractional coloring hardness theorem is needed.

## 5. NP-completeness at every rational threshold

**Theorem 2.** For every fixed rational \(t>1\), the language of nonempty connected finite simple graphs \(X\) with \(D(X)\ge t\) is NP-complete, even restricted to any fixed lower bound on minimum degree.

*Hardness.* Fix \(t>1\), and choose an integer \(k\ge3\) strictly greater than both \(t\) and \(t/(t-1)\). Set
\[
d=t(k-1)/k.
\]
Then \(1<d<t<d+1\). Construct once and for all a connected isolate-free graph \(H\) with \(D(H)=d\), by Section 3.

Reduce ordinary \(k\)-COLORABILITY for connected nonempty graphs \(G\) to \(X=(G\square K_k)\odot H\). Ordinary \(k\)-COLORABILITY is NP-complete for fixed \(k\ge3\): one can add a universal \((k-3)\)-clique to a 3-colorability instance for \(k>3\), and enforce connectedness by joining previously disconnected components along a tree of intercomponent edges, since each component coloring may have its colors permuted to respect the joining edge. For \(k=3\) the same component-joining argument applies. The product and corona have size linear in \(|V(G)|\) plus the original edge list, with constants dependent only on \(t,k,H\), and are connected. Each private-copy vertex has at least two neighbors (one internal and one core), and each core vertex has at least two neighbors. Writing \(c=\chi_f(G\square K_k)\ge k\), Theorem 1 yields
\[
\begin{aligned}
D(X)\ge t
&\iff dc/(c-1)\ge t\\
&\iff (t-d)c\le t\\
&\iff c\le k\\
&\iff G\text{ is }k\text{-colorable}.
\end{aligned}
\]
The first equivalence uses \(d+1>t\); the third uses \(t-d=t/k>0\); the last is Section 4. This is a polynomial many-one reduction, not merely a Turing reduction.

For any further fixed minimum degree \(r\), replace every vertex of \(X\) by an independent twin class of size \(s=\max(1,\lceil r/2\rceil)\), with complete adjacency between twin classes corresponding to original edges. Every maximal independent set either selects an entire twin class or misses it: if it selects only part, an omitted twin has no selected neighbor, contradicting maximality. Activated classes correspond exactly to maximal independent sets of \(X\), so the fractional idomatic number is unchanged. The new graph is simple, connected (since \(X\) is connected and has an edge), and its minimum degree is at least \(2s\). The blow-up is still polynomial for fixed \(r\).

*Membership in NP.* For an \(N\)-vertex graph, the packing LP has one variable per maximal independent set but only \(N\) capacity constraints. Its feasible polytope is bounded (every variable is at most 1), hence an optimal vertex exists. At such a vertex, among the tight capacity constraints restricted to the positive support there are enough independent rows to solve uniquely for these variables: otherwise a small two-sided displacement preserves the tight rows and positivity, and is small enough not to violate the finitely many slack rows, contradicting extremality. Consequently the support size is at most \(N\). The resulting square nonsingular \(0/1\) matrix has dimension at most \(N\), with right-hand side all ones. By Cramer's rule and Hadamard's inequality, all numerators and denominators have \(O(N\log N)\) bits. A certificate lists at most \(N\) maximal independent sets and their nonnegative rational weights. Check each set for independence and domination, every vertex capacity, and total weight at least \(t\); all checks take polynomial time. This also proves membership for the decision problem with a rational threshold given in the input.

Combining the two parts establishes Theorem 2. Threshold \(t=1\) is trivial since every nonempty graph has a maximal independent set; thresholds below 1 are likewise trivial on this domain. Therefore every nontrivial fixed rational threshold is classified, and exact computation is NP-hard. The result directly answers the 2020 complexity question.

## 6. Review obligations

This is a complete author-side mathematical manuscript, not a counted internally verified solution. Reviewers should independently check the source question, the LP equivalence with multiset families, the conditional-distribution arguments, realization of arbitrary fixed rational gadget values, the explicit Cartesian product reduction, NP certificate bit bounds, and the scoped priority claim. No formal Lean verification of the full LP/computational complexity theorem is claimed.
