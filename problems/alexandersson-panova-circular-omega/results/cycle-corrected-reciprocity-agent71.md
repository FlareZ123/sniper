# Circular LLT reciprocity with a directed-cycle correction

Agent 71, 2026-12-11. Complete answer to Alexandersson–Panova Question 23 in arXiv:1705.10353v2, with a precise obstruction to the uncorrected extension and an all-order corrected identity. Independent reviews and source/priority clearance pending.

## 1. Statement

In [Alexandersson–Panova, LLT polynomials, chromatic quasisymmetric functions and graphs with cycles, arXiv:1705.10353v2](https://arxiv.org/abs/1705.10353v2), Lemma 21 (p.15) proves a transpose identity for non-circular ribbon LLT polynomials, and Question 23 asks whether it extends to the circular case. We give an exact generalization. The original uncorrected identity is false for genuinely circular graphs, even with no marks.

Use t for the LLT variable. Let E be the regular arcs of a circular area sequence, S its strictly marked corners and W its weakly marked corners (the three sets are disjoint). Let

$$G_{E,S,W}(\mathbf x;t)=\sum_f \mathbf x^f t^{\#\{uv\in E:f(u)<f(v)\}},$$

where f maps vertices to positive integers, is strictly increasing on S, and satisfies f(u)>=f(v) on W, as in source Definition 18. The degree is n, the number of vertices. For a directed graph D write

$$K^{\le}_D(\mathbf x)=\sum_{f:\ f(u)\le f(v)\;(uv\in D)}\mathbf x^f,$$

including cyclic graphs (equalities are forced within their strongly connected components). Write T for the transpose sending i->j to n+1-j -> n+1-i. Then the exact identity is

$$
\boxed{\quad\omega G_{E,S,W}(\mathbf x;t)=
t^{|E|}G_{E^T,W^T,S^T}(\mathbf x;t^{-1})
-\!\!\sum_{\substack{A\subseteq E,\ B\subseteq W\\D=S\cup A\cup B\ \mathrm{cyclic}}}
(t-1)^{|A|}(-1)^{|B|}K^{\le}_D(\mathbf x).\quad}
$$

The correction uses only ordinary weak inequality enumerators, each of which can be computed by contracting the strongly connected components and weighting their vertices by component size. No recursion involving omega is needed. Although each weak enumerator may be only quasisymmetric, the total correction is symmetric for the source's circular diagrams. When E union S union W is acyclic the correction vanishes and the formula recovers Lemma 21 exactly. In particular with no weak marks (W empty), the uncorrected identity holds **if and only if** E union S is acyclic.

The same formula applies in the quasisymmetric algebra to arbitrary directed graphs with disjoint arc sets E,S,W, not just circular ones, using the fundamental-complement involution in place of omega when the generating function is not symmetric.

## 2. Derivation

Let K^<_D denote the generating function of strictly increasing colorings of D. If D has a directed cycle this function is zero. If D is acyclic its transitive closure is a poset P and K^<_D is the strictly order-preserving enumerator of P. The fundamental-complement involution on homogeneous degree-n quasisymmetric functions sends F_{n,I} to F_{n,[n-1]\I}. It restricts to the usual symmetric-function omega. For an acyclic D it sends K^<_D to K^<=_D. For completeness, choose a natural labeling of P (labels increase along comparable pairs) and the complementary reverse labeling. Sorting a weakly order-preserving coloring by colors, breaking ties by natural labels, gives a unique linear extension and permits equal consecutive colors except at descents. Sorting a strictly order-preserving coloring using reverse labels similarly gives a unique linear extension, with equality forbidden at its label descents. Conversely any such extension and color sequence gives a valid coloring: in the reverse labeling, any comparable vertices tied in color would occur in a block of increasing reverse labels, which is impossible. Descent sets of the same extension in the two labelings are complementary, proving the involution statement. This argument also treats isolated vertices.

Expand the regular-edge weights and the weak constraints pointwise:

$$t^{[f(u)<f(v)]}=1+(t-1)[f(u)<f(v)],\qquad [f(u)\ge f(v)]=1-[f(u)<f(v)].$$

All strict marks are forced, so

$$G_{E,S,W}(\mathbf x;t)=\sum_{A\subseteq E,B\subseteq W}(t-1)^{|A|}(-1)^{|B|}K^<_{S\cup A\cup B}(\mathbf x).$$

Applying the fundamental-complement involution, all cyclic terms are zero, while each acyclic term becomes its weak enumerator:

$$\omega G_{E,S,W}(\mathbf x;t)=\sum_{\substack{A\subseteq E,B\subseteq W\\S\cup A\cup B\text{ acyclic}}}(t-1)^{|A|}(-1)^{|B|}K^{\le}_{S\cup A\cup B}(\mathbf x).$$

Now remove the acyclicity restriction. The full sum can be recombined pointwise in f as

$$\sum_f \mathbf x^f
\prod_{uv\in S}[f(u)\le f(v)]
\prod_{uv\in W}(1-[f(u)\le f(v)])
\prod_{uv\in E}(1+(t-1)[f(u)\le f(v)]).$$

Since the second factor requires f(u)>f(v), and the last factor equals t times (t^{-1})^[f(u)>f(v)], this is t^{|E|} times the LLT polynomial at t^{-1} with all arcs reversed and S,W interchanged. Relabeling by i->n+1-i gives precisely the stated transpose. Subtract the cyclic terms to obtain the boxed identity.

The transpose stays in the source's family: a circular arc digraph is closed under moving the head of any arc backwards toward its tail, and under moving the tail forward toward its head (when endpoints remain distinct). Reversing arcs and reflecting the cyclic order interchanges these two closure conditions. Its outgoing arcs again form initial cyclic intervals whose lengths satisfy Definition 2. A corner is an addable arc preserving the two conditions, so corners map to corners. Thus the corrected formula compares two actual circular ribbon diagrams. Symmetry of their LLT polynomials is source Proposition 19, and the difference of the two symmetric terms is symmetric.

For W empty, every term of the correction has nonnegative monomial coefficients after t=1+q. If E union S has a cycle, A=E is one such term, and every weak enumerator is nonzero (the constant colorings suffice). Hence the correction is not identically zero. If there is no cycle, all subsets are acyclic. This proves the claimed exact criterion, even for marked strict cycles.

## 3. Local form of the generalization

There is also a blockwise formula requiring no signed sum over cross-color edges. For any vertex subset C let

$$P_C(q)=\sum_{\substack{A\subseteq E[C],\ B\subseteq W[C]\\S[C]\cup A\cup B\text{ acyclic}}}q^{|A|}(-1)^{|B|}.$$

Here E[C], S[C], W[C] denote arcs with both endpoints in C. Then

$$\omega G_{E,S,W}(\mathbf x;t)=
\sum_{\substack{f:\ f(u)\le f(v)\ (uv\in S)\\ f(u)\ge f(v)\ (uv\in W)}}
\mathbf x^f\,t^{\#\{uv\in E:f(u)<f(v)\}}\prod_{C\in\mathrm{fibers}(f)}P_C(t-1).$$

To see this, start with the acyclic weak-enumerator sum from Section 2, exchange the finite edge sums with the coloring sum, and fix f. Any selected edge is weakly increasing. Therefore a directed cycle is contained entirely in one equal-color fiber. A weak mark strictly increasing in f is an optional edge joining different colors and cannot affect acyclicity; its two signed contributions cancel. Strictly decreasing weak marks cannot be selected, and equal weak marks stay in the local polynomial. Strictly increasing regular edges are independent optional choices contributing t; strictly decreasing regular edges cannot be selected. Tied regular and forced strict arcs are exactly those in P_C. This proves the formula. When the original total graph is acyclic, P_C=(1+q)^{|E[C]|}(1-1)^{|W[C]|}, with the convention that the last factor is 1 if W[C] is empty. This recovers the classical transpose by forbidding equal weak marks and contributing t for each equal regular arc. Thus the local polynomial is precisely the replacement for the classical equality weight.

## 4. Explicit failure on all directed cycles

Let E be the directed n-cycle (area sequence (1,...,1), n>=2), with no marks. Its only cyclic subset is E itself, and K^<=_E=p_n because the inequalities around the cycle force equality of every color. The transpose is isomorphic to the same cycle. Therefore

$$\omega G_{C_n}(\mathbf x;t)=t^n G_{C_n}(\mathbf x;t^{-1})-(t-1)^n p_n(\mathbf x).$$

The correction is nonzero for every n>=2. For a loopless example without antiparallel arcs take n=3. At t=2 the coefficient of x_1^3 in the left hand side is 7, whereas it is 8 in the uncorrected right hand side. This answers the negative part of Question 23 without any conventions about marked cycles.

## 5. Reproducibility and status

The independent [monomial-coefficient checker](../sims/check_cycle_reciprocity.py) verifies the local corrected formula for every one of the 1,549 circular diagrams with arbitrary strict/weak/unmarked corners through size four (1, 16, 154, 1378 diagrams of each size). It directly enumerates ordered color partitions, applies omega to monomial quasisymmetric functions by the exact identity omega M_alpha = (-1)^(n-length(alpha)) sum_{beta coarsens alpha} M_beta, and independently computes the tie polynomials by acyclic subset enumeration. This identity follows by fundamental-to-monomial inversion; it does not depend on the claimed cycle correction. All arithmetic uses integer polynomials in q=t-1. All cases passed locally.

[Lean finite witness](../sims/CircularCycle71.lean) checks the three-cycle ascent bound and the monomial coefficient discrepancy at t=2. Three declarations passed with no axioms, including the marked-corner witness used in the companion Conjecture 46 dossier. The all-order corrected formula is the analytic proof in Sections 2–3, not a fully Lean-formalized theorem.

Source: arXiv:1705.10353v2, Definitions 2 and 18, Proposition 19, Lemma 21, Question 23, p.15, DOI 10.1016/j.disc.2018.09.001. The preprint text establishes the exact question; final journal and PDF screenshots were inaccessible. Targeted searches on 2026-12-11 for the question, circular LLT omega reciprocity, transpose and cycle correction located the source and ordinary LLT identities but no matching circular correction. This is scoped search, not independent priority clearance. The method is a direct use of classical P-partition theory and inclusion-exclusion; the novel claim is the resolution of this specific circular question, not those underlying tools. Independent review requested.
