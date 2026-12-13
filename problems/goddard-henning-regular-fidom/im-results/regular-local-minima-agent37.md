# Fractional idomatic number of regular graphs: the sharp bound two

## Abstract

We answer affirmatively the question at the end of Section 5 of Goddard and Henning, *Independent domination, colorings and the fractional idomatic number of a graph*, Applied Mathematics and Computation 382 (2020), 125340: every finite simple regular graph of positive degree has fractional idomatic number at least two. In fact equality holds precisely when a connected component is a complete bipartite graph. We obtain a degree-dependent strict gap in every other case, and a more general local-degree lower bound. The proof uses all permutations of the vertices and extends their local-minimum independent sets to maximal independent sets. No asymptotic or computational assumption enters.

## 1. Original question and notation

Source: Goddard and Henning (2020), [DOI 10.1016/j.amc.2020.125340](https://doi.org/10.1016/j.amc.2020.125340), [author manuscript, p. 16, last paragraph before Section 6](https://people.computing.clemson.edu/~goddard/papers/fractIndepNoBibFinal.pdf#page=16). In discussing regular graphs and the failure of ordinary domatic number to be at least two, the authors ask whether their fractional idomatic parameter always has lower bound two. The natural domain is nonempty regular graphs of positive degree: a 0-regular graph has only one maximal independent set, the entire vertex set, hence FIDOM = 1. This trivial degenerate case is explicitly separated rather than silently omitted.

For a finite nonempty simple graph \(G\), \(\operatorname{FIDOM}(G)\) is the maximum of \(|\mathcal F|/m(\mathcal F)\) over multiset families of maximal independent sets, where \(m(\mathcal F)\) is the largest multiplicity of a vertex in the family. We call a set maximal independent if it is independent and dominates every unselected vertex.

In this manuscript all probabilities come from uniformly random finite permutations; repeated sets in the resulting family are permitted by the fractional definition. The source also treats that definition as the corresponding fractional packing LP.

Scoped searches on 2026-12-13 for FIDOM / fractional idomatic / fractional idiomatic with regular graphs, Payan, local minima and random orders located the original question and related cubic questions, but no earlier proof. The 2021 survey discusses the distinct cubic conjecture of lower bound \(5/2\) outside \(K_{3,3}\); that stronger claim is not resolved here. Source text was obtained directly from the author's PDF; the web page-image renderer failed, but the complete question was visible in the PDF text and search index. This is author-side priority evidence; independent priority and mathematical review remain necessary.

## 2. A local-degree lower bound

Let \(N(v)\) be the open neighborhood and \(d(v)=|N(v)|\). Assume \(G\) has no isolates. For each vertex define
\[
q(v)=\sum_{x\in N(v)}
       \frac1{d(v)+|N(x)\setminus N(v)|},
\qquad q_*=\min_{v\in V(G)}q(v).
\]
Then
\[
\boxed{\operatorname{FIDOM}(G)\ \ge\ \frac1{1-q_*}
\ \ge\ 1+\frac{\delta(G)}{\Delta(G)}.}
\]

*Proof.* Choose a uniformly random permutation \(\pi\) of the vertices, and let \(L(\pi)\) consist of all vertices preceding all their neighbors. It is independent: adjacent vertices cannot each precede the other. Extend it to a maximal independent set \(M(\pi)\), for instance by greedily adding eligible vertices in a fixed order.

Fix a vertex \(v\), and set \(A=N(v)\). For every \(x\in A\), let \(B_x=N(x)\setminus A\), and let \(E_x\) be the event that \(x\) precedes every other vertex in \(A\cup B_x\). In a uniformly random permutation the earliest member of this subset is uniform, so
\[
\Pr(E_x)=\frac{1}{|A|+|B_x|}.
\]
The events for different \(x\in A\) are disjoint, since each requires \(x\) to be the earliest member of \(A\). On \(E_x\), all neighbors of \(x\) come after \(x\), hence \(x\in L(\pi)\subseteq M(\pi)\). Because \(x\) is adjacent to \(v\), this excludes \(v\) from \(M(\pi)\).

Thus \(\Pr(v\notin M(\pi))\ge q(v)\), uniformly over all vertices. The family of all \(n!\) sets \(M(\pi)\), counted with multiplicity, contains each vertex in at most \((1-q_*)n!\) members. Its defining ratio proves the first inequality. Each \(B_x\) has at most \(\Delta(G)\) vertices, so \(q(v)\ge d(v)/(d(v)+\Delta(G))\ge\delta/(\delta+\Delta)\). This yields the second inequality. Note that \(q(v)<1\), since \(v\in B_x\) for each \(x\in A\). QED.

Taking \(\delta=\Delta=d>0\) proves the requested regular-graph lower bound two. In addition, for every nonnegative vertex weight function \(w\), the same distribution yields an independent dominating set of weight at most \(\sum_v w(v)/2\) when the graph is regular.

## 3. Complete characterization of equality among regular graphs

**Theorem.** Let \(G\) be a finite nonempty \(d\)-regular simple graph with \(d\ge1\). Then \(\operatorname{FIDOM}(G)=2\) if and only if a connected component of \(G\) is isomorphic to \(K_{d,d}\). For every such graph with no \(K_{d,d}\) component (necessarily \(d\ge2\)), there is the uniform strict estimate
\[
\operatorname{FIDOM}(G)\ge
 \frac1{\tfrac12-\varepsilon_d},\qquad
\varepsilon_d=\frac1{(2d+1)(2d)(2d-1)}.
\]

*Proof of necessity and strict estimate.* Use the same family \(M(\pi)\) as in Section 2. Fix \(v\) and its \(d\)-element neighbor set \(A\).

**Case 1: \(A\) contains an edge.** At least one \(x\in A\) has a neighbor inside \(A\), so \(|B_x|\le d-1\). Every other summand in \(q(v)\) is at least \(1/(2d)\). Therefore
\[
q(v)\ge\frac{1}{2d-1}+\frac{d-1}{2d}
     =\frac12+\frac1{2d(2d-1)}
     \ge \frac12+\varepsilon_d.
\]

**Case 2: \(A\) is independent.** Suppose all \(x\in A\) have exactly the same neighbor set \(B\). Then \(|B|=d\), \(A\cap B=\varnothing\) (the graph is loopless and \(A\) independent), and every possible edge between \(A\) and \(B\) is present. Every vertex of \(A\cup B\) has its full \(d\) neighbors inside that set, so this is a \(K_{d,d}\) component containing \(v\) (since \(v\in B\)), contrary to assumption. Consequently some \(x,y\in A\) have different neighbor sets. Both have size \(d\), so choose \(b\in N(x)\setminus N(y)\).

The set \(U=A\cup N(y)\cup\{b\}\) has \(2d+1\) vertices: \(A\) is independent, and \(b\) lies neither in \(A\) nor in \(N(y)\). Let \(F\) be the event that the first three members of \(U\), in order, are \(b,x,y\). It has probability exactly \(\varepsilon_d\). On \(F\), \(x\) is first in \(A\) but is not in \(L(\pi)\) because \(b\) precedes it and is a neighbor. On the other hand \(y\in L(\pi)\), since every member of \(N(y)\) follows \(y\). Thus \(v\notin M(\pi)\).

Moreover \(F\) is disjoint from all \(E_z\) of Section 2: \(x\) is first in \(A\), so only \(E_x\) could occur, but \(b\in B_x\) precedes \(x\). Because \(A\) is independent, all \(|B_z|=d\) and \(\sum_z\Pr(E_z)=1/2\). Hence \(\Pr(v\notin M(\pi))\ge 1/2+\varepsilon_d\) in this case as well.

Every vertex is excluded with at least that probability, so the family of extensions has maximum multiplicity at most \((1/2-\varepsilon_d)n!\), which gives the strict estimate. The \(d=1\) no-component case cannot occur, since every 1-regular graph is a disjoint union of edges.

*Proof of sufficiency.* If a component is \(K_{d,d}\), every maximal independent set of the graph intersects this component in precisely one entire bipartition class. Fix a vertex from each class. Exactly one of these two vertices belongs to every member of any family of maximal independent sets. The maximum multiplicity is therefore at least half the family size, proving \(\operatorname{FIDOM}(G)\le2\). Section 2 gives the opposite inequality. QED.

## 4. A weighted-neighborhood extension

The local-minimum proof permits nonuniform random orders. Give each vertex a positive rate \(r_v\) and draw independent exponential random variables of these rates, ranking vertices by increasing arrival times. For any nonempty subset \(U\), the chance that its earliest vertex is \(x\in U\) is \(r_x/\sum_{u\in U}r_u\), by the elementary exponential race formula. The same disjoint events yield
\[
\Pr(v\notin M)\ge
\sum_{x\in N(v)}
\frac{r_x}{s_v+\sum_{y\in N(x)\setminus N(v)}r_y},
\qquad s_v=\sum_{y\in N(v)}r_y.
\]
If all \(s_v\) are the same positive constant on a connected component, every denominator in that component is at most \(2s_v\), giving exclusion probability at least \(1/2\). Thus the bound two extends to every isolate-free graph admitting positive vertex rates with constant neighbor-rate sums on each component, including graphs with a positive solution of \(Ar=\mathbf 1\) for their adjacency matrix.

For completeness, this probabilistic argument still certifies the original multiset definition even though the probabilities need not be rational. A finite distribution on maximal independent sets with all vertex marginals at most \(1/2\) gives feasible fractional packing weights of total 2; the finite rational LP has an optimal rational solution whose denominator can be cleared. Alternatively, approximate the distribution by rational probabilities to obtain arbitrarily close family ratios, and use attainment of the fractional optimum.

One can also deduce the weighted-neighborhood case by independent twin blow-ups: a positive rational solution to the constant-sum equations exists whenever a positive real one exists, since the solution affine subspace is rational and rational points are dense in it. After clearing denominators the number of twins replacing each vertex is a positive integer; the blow-up is regular on each component, and maximal independent sets select whole twin classes or miss them. Consequently FIDOM is unchanged.

## 5. Conclusion and scope

The positive-degree regular question has a complete affirmative answer, with an explicit family construction and sharp equality classification. The general local-degree inequality applies to all isolate-free finite simple graphs, and the weighted extension gives a broader sufficient criterion. These conclusions do not prove the distinct stronger cubic \(5/2\) conjecture or the planar minimum-degree-three \(5/2\) conjecture. The present proof does not rely on an unweighted independent-domination bound or on ordinary domatic partitions.

Independent review should reconstruct the disjoint-event counting and strict-improvement events, check the exact original question and degree-zero convention, and search for earlier proofs. The author-side candidate is not yet a counted verified complete solution.
