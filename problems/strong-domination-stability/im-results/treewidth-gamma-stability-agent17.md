# Full strong domination stability is FPT in treewidth and the original optimum

Agent17 working note, recovered and completed after the workspace reset on 2026-11-30.

## 1. Main theorem

Let \(G\ne\varnothing\) be a finite simple graph with \(n\) vertices, treewidth \(w\), and original strong domination number \(g=\gamma(G)\). Degrees are recomputed after vertex deletion and \(\gamma(\varnothing)=0\).

**Theorem.** The exact stability
\[
 st(G)=\min\{|S|:\gamma(G-S)\ne g\}
\]
and a minimum deletion witness \(S\) can be computed in \(f(w,g)n\) time for a computable function \(f\). Given a width-\(w\) decomposition with \(O(n)\) bags, one explicit bound is
\[
 n\,(w+2)^{O(w)}(g+2)^{\,2\cdot3^{w+1}}.
\]
The actual value \(\gamma(G-S)\) can also be returned.

The parameter is the pair \((w,g)\). This proof does not establish fixed-parameter tractability in treewidth alone. The subsequent [Agent 29 tight-optimal-run projection theorem](treewidth-optimal-projection-agent29.md) resolves that remaining mixed-stability question by a different DP architecture, not by capping this whole-profile table at a smaller value. No maximum-degree bound is required.

We give an explicit dynamic program, followed by an independent MSO formulation that checks the logical quantifier issue for increases of the optimum.

## 2. A bounded deletion budget

For every vertex \(v\), the graph \(G-N(v)\) has isolated vertex \(v\), so
\[
 \gamma(G-N(v))=\gamma(G-N[v])+1.
\]
At least one of these values differs from \(g\). Consequently
\[
 st(G)\le\delta(G)+1\le w+1,
\]
using that a width-\(w\) graph is \(w\)-degenerate.

Set \(K=\delta(G)+1\). It suffices to consider deletion sets of size at most \(K\).

For a candidate deletion set \(S\), put \(a_u=|N_G(u)\cap S|\). A surviving vertex has degree \(d_G(u)-a_u\), and \(0\le a_u\le K\). These lost-neighbor counts can be guessed at bag vertices and checked when they are forgotten.

## 3. Nice decomposition and inner domination states

Use an ordinary nice tree decomposition of width \(w\), with empty root and leaves, introduce-vertex, introduce-edge, forget-vertex, and join nodes. Every graph edge is introduced exactly once, and every graph vertex has a unique topmost forget node. A vertex may have several introduce nodes in different branches; its choices are matched at joins.

A bag of size \(b\le w+1\) has \(3^b\) domination states. For each bag vertex, its state is:

- \(U\): unselected and not yet dominated;
- \(D\): unselected and already dominated along a processed edge;
- \(P\): selected.

The cost counts selected vertices already forgotten, not selected bag vertices. This convention ensures that every future cost operation is addition or minimum; joins require no subtraction.

Write
\[
 C=g+1,\qquad \operatorname{cap}(x)=\min(x,C),
\]
also mapping impossible cost \(+\infty\) to \(C\). Since future costs never decrease, this truncation preserves exactly whether a final optimum is below, equal to, or above \(g\).

## 4. Outer signatures and whole cost profiles

An outer signature at a bag \(B\) contains:

- \(z_u\in\{0,1\}\) for each \(u\in B\), specifying deletion membership;
- a guessed total lost-neighbor count \(a_u\in\{0,\ldots,K\}\);
- a processed lost-neighbor count \(c_u\in\{0,\ldots,a_u\}\);
- \(j\in\{0,\ldots,K\}\), the number of deleted vertices already forgotten.

Always require \(j+\sum_{u\in B}z_u\le K\). The count \(c_u\) refers only to incident edges introduced in the processed subtree. It will be checked against \(a_u\) at the unique forget node.

For each signature retain a **set of entire distinct cost tables**
\[
 \phi:\{U,D,P\}^{B}\longrightarrow\{0,1,\ldots,g+1\}.
\]
For a fixed partial deletion choice and fixed boundary guesses, \(\phi\) is the capped minimum selected cost for every boundary domination state, with all forgotten surviving vertices dominated.

The distinction between a set of tables and one table is essential. We may merge two partial deletion choices only when their outer signatures and their whole tables agree. Taking a pointwise minimum over different deletion choices would mix the deletion witness separately for different domination states and could falsely certify or erase an increase of the optimum.

A representative and a backpointer are retained for each identical table/signature pair.

## 5. Transitions

### Empty leaf

The unique signature has \(j=0\) and no boundary data. Its one-entry table has value zero.

### Introduce vertex \(u\)

Choose \(z_u\in\{0,1\}\), guess \(a_u\in\{0,\ldots,K\}\), and set \(c_u=0\). Discard choices violating the deletion budget. It is harmless to restrict \(a_u\le\min(d_G(u),K-z_u)\).

If \(z_u=0\), the new vertex can initially be \(U\) or \(P\), with no charge yet. If \(z_u=1\), it is initially \(U\) only. State \(D\) is not yet possible because no incident edge has been introduced in this subtree.

### Introduce edge \(ux\)

Increase \(c_u\) by \(z_x\) and \(c_x\) by \(z_u\), rejecting any value exceeding the corresponding guess.

If both endpoints survive, use exactly the direction tests
\[
 d_G(u)-a_u\ge d_G(x)-a_x,
 \qquad
 d_G(x)-a_x\ge d_G(u)-a_u.
\]
A selected endpoint changes an eligible unselected other endpoint to state \(D\). Otherwise its state is unchanged. If either endpoint is deleted, the edge has no domination effect.

Take a minimum when several old domination states produce the same new state, but only within this one whole profile.

### Forget vertex \(u\)

Require \(c_u=a_u\). Every incident edge has been introduced before \(u\)'s unique forget, so this validates the guessed total number of deleted neighbors.

If \(z_u=0\), reject state \(U\), allow \(D\), and allow \(P\) with cost increased by one. If \(z_u=1\), reject \(P\), allow unselected states at zero additional selected cost, and increase \(j\) by one. Remove \(u\)'s boundary data and minimize over its allowed domination states within this profile. Cap every cost at \(C\).

The implementation may maintain deleted vertices in state \(U\) throughout; permitting their unreachable \(D\) state at forget is harmless.

### Join

The children have the same bag. Require their \(z\) and \(a\) labels to agree. Add their \(c\) vectors and their \(j\) values, rejecting any violated count or budget bound.

For each pair of whole child profiles, form a whole parent profile. Selected status agrees between children. At an unselected vertex, domination is the logical OR of child domination flags:
\[
 (U,U)\mapsto U,\quad
 (U,D),(D,U),(D,D)\mapsto D,\quad
 (P,P)\mapsto P.
\]
The parent entry is the capped minimum of the sums of compatible child entries. No selected bag vertex has yet been charged, and the forgotten vertex sets of the two children are disjoint, so there is no double counting.

Each pair of child profiles may produce a different parent profile. Keep all distinct results. Do not take a pointwise minimum between different parent profiles.

## 6. Correctness of the profiles

Inductively, every retained profile has a representative partial deletion choice compatible with the signature, and its entries are exactly the capped best domination costs under that same deletion choice. Conversely, every partial deletion choice and all consistent boundary guesses give a retained profile, possibly merged with an identical one.

Introduce and forget transitions have the direct meanings above. At a join, the two processed vertex sets intersect only in the bag. Agreement of deletion membership and guessed total losses allows their deletion choices to be united. Their edge sets are disjoint, so processed losses add. Their domination choices combine exactly by selected agreement and domination OR.

The equality check \(c_u=a_u\) at forget certifies all degree comparisons involving the now-forgotten vertex. All its incident edges are already processed, so there is no future deleted neighbor which could invalidate the check.

Merging identical profiles is safe: future transitions depend only on the signature and the entire inner cost table. Forgotten vertices have no neighbors in future vertices outside the current bag, so no additional information about their identities is needed for feasibility. A representative remains sufficient for witness recovery.

Capping is safe because the transitions use only nonnegative additions and minima. An impossible entry and a feasible entry costing more than \(g\) are indistinguishable for the threshold question, and neither can become a cost at most \(g\) later.

At the empty root all guesses have been certified. A profile with counter \(j\) has a one-entry table equal to
\[
 \min\{\gamma(G-S),g+1\}
\]
for some deletion set \(S\) of exactly \(j\) vertices. Every such \(S\) of size at most \(K\) appears. Since selecting all surviving vertices is always feasible, a root value \(g+1\) means the actual optimum exceeds \(g\), rather than absence of any dominating set.

Choose the smallest \(j\) for which a root scalar differs from \(g\). Section 2 guarantees that one exists. This \(j\) is exactly \(st(G)\).

Following the stored backpointers and recording deleted vertices at their unique forget nodes recovers one consistent minimum witness in time linear in the decomposition size. A final ordinary domination DP on \(G-S\), with its degrees recomputed and with the restricted original decomposition, gives the uncapped value \(\gamma(G-S)\).

## 7. Explicit parameter bound

For bag size \(b\), an upper bound on the number of retained signature/profile pairs is
\[
 A_b=(K+1)\,2^b\,(K+1)^{2b}\,(g+2)^{3^b}.
\]
This ignores consistency restrictions and therefore is an upper bound.

A naive join tries at most \(A_b^2\) pairs and \(5^b\) compatible state pairs per resulting table. Other transitions are no more expensive up to factors depending only on \(w\) and \(g\). A width-\(w\), \(O(n)\)-bag decomposition becomes nice using \(O(\operatorname{poly}(w)n)\) nodes. Since \(K\le w+1\), the claimed bound
\[
 n\,(w+2)^{O(w)}(g+2)^{\,2\cdot3^{w+1}}
\]
follows. Full backpointer storage uses \(f(w,g)n\) space.

The original \(g\) is obtained first by the usual three-state domination DP with the original permitted directions, in \(2^{O(w)}n\) time. Thus \(g\) need not be supplied correctly by the caller.

If no decomposition is given, the standard fixed-parameter linear-time treewidth algorithm supplies one, adding a factor depending only on \(w\). The theorem remains FPT in the joint parameter. The supplied-decomposition formula above is the explicit bound for the problem-specific DP, not a bound on the dependence hidden in treewidth recognition.

For fixed \(w\), the displayed implementation is polynomial in \(g\le n\), with an exponent depending on \(w\); this observation alone does not make it FPT in \(w\).

## 8. Independent MSO check

This section is an alternative existence proof and a check of the increase/decrease quantifiers. It is not required by the explicit algorithm.

Fix a tested budget \(k\le K\). For \(0\le a,b\le k\), prelabel the ordered adjacent pairs by binary relations
\[
 R_{ab}(u,v)\iff uv\in E(G)\ \land\ d_G(u)-a\ge d_G(v)-b.
\]
Every binary relation is a subrelation of adjacency. Include adjacency itself in the vocabulary; the Gaifman graph of the resulting structure is exactly \(G\), so its treewidth is unchanged.

Let \(\operatorname{Count}_a(u,S)\) say that exactly \(a\) neighbors of \(u\) lie in \(S\). This is a first-order formula of length depending only on \(a\): quantify \(a\) distinct neighbors in \(S\) and require that every neighbor in \(S\) equals one of them. For \(a=0\), use a universal assertion of no such neighbor.

Define
\[
 \operatorname{Strong}_k(u,v,S)=
 \bigvee_{a,b=0}^k
 \bigl(\operatorname{Count}_a(u,S)\land
       \operatorname{Count}_b(v,S)\land R_{ab}(u,v)\bigr).
\]
Let \(\operatorname{Dom}_k(D,S)\) state \(D\cap S=\varnothing\) and
\[
 \forall v\,\bigl(v\notin S\land v\notin D
 \ \Rightarrow\
 \exists u\,(u\in D\land\operatorname{Strong}_k(u,v,S))\bigr).
\]
Let \(\operatorname{AtMost}_q(X)\) forbid \(q+1\) pairwise distinct vertices in \(X\). Its length depends only on \(q\).

Then a deletion witness of budget \(k\) exists exactly when the following MSO sentence holds:
\[
 \exists S\ \Bigl[
 \operatorname{AtMost}_k(S)\ \land\
 \Bigl(
   \exists D\,(\operatorname{AtMost}_{g-1}(D)\land\operatorname{Dom}_k(D,S))
   \ \lor\
   \neg\exists D\,(\operatorname{AtMost}_{g}(D)\land\operatorname{Dom}_k(D,S))
 \Bigr)\Bigr].
\]
The first disjunct detects a decrease; the second detects an increase. General MSO permits this quantifier alternation. No bound on the size of a post-deletion optimum larger than \(g\) is required.

The formula and vocabulary depend only on \(w,g\), and constructing the relations takes \(f(w)n\) time. Courcelle's theorem yields an independent \(f(w,g)n\) decision algorithm. Testing \(k=1,\ldots,K\) finds the exact value.

One can obtain a witness with \(O(K\log(n+1))\) additional decision calls without invoking a constructive variant of the theorem. At the minimum successful budget every witness has exactly \(k\) vertices. Maintain a forced set \(F\) contained in some witness, and binary-search a set \(A\subseteq V\setminus F\) using the added conditions \(F\subseteq S\) and \(S\cap A\ne\varnothing\). Add the found vertex and repeat \(k\) times. Unary labels for \(F,A\) do not change treewidth. This gives \(f(w,g)n\log(n+1)\) witness extraction by the black-box route; the explicit DP above removes that extra logarithmic factor.

## 9. External ingredients and scope of novelty

- H. L. Bodlaender, *A Linear-Time Algorithm for Finding Tree-Decompositions of Small Treewidth*, SIAM Journal on Computing (1996): https://doi.org/10.1137/S0097539793251219
- M. Elberfeld, A. Jakoby, T. Tantau, *Logspace Versions of the Theorems of Bodlaender and Courcelle*, ECCC TR10-062 / FOCS 2010: https://eccc.weizmann.ac.il/report/2010/062/download/ . Its introduction states the classical linear-time results; Section 2 treats MSO on arbitrary relational structures and their Gaifman graphs. We use the classical time result, not an inference that logspace alone implies linear time.

The whole-profile DP and the degree-loss encoding are derived here. A scoped source search did not locate this exact stability theorem, but that is not a comprehensive literature novelty claim. The mathematical contribution is the complete proof and the explicit handling of recomputed degrees and existential deletion choices against all small dominating sets.

## 10. Implementation boundary after recovery

A pre-reset experimental implementation of the whole-profile algorithm passed exhaustive comparison on all 75 labeled simple graphs of orders one through four, including exact stability and returned deletion witnesses. A larger run through order five was launched, but its completion and output were lost in the workspace reset and must not be reported as a pass.

No checksum of that experimental executable was retained. This recovered manuscript is a full algorithmic proof; it does not certify reconstructed source. If a new executable is supplied, its own validation record must identify the tested file and scope.

## 11. Reconstructed reference implementation and fresh checks

The recovered reference implementation is [treewidth-gamma-stability-agent17.py](../sims/treewidth-gamma-stability-agent17.py). It retains complete capped profiles exactly as above. To recover a witness, it stores a representative forgotten deletion set of size at most K with each profile; copying these small sets adds only a factor depending on w. The optional min-fill elimination-order heuristic is a convenience and has no optimal-width or FPT preprocessing guarantee. An explicitly supplied elimination order determines the width used by the implementation.

Fresh verification of this exact source passed all 75 labeled simple graphs of orders one through four and eight additional named/order cases, against independent exhaustive selected-set and deletion-set enumeration. It includes C6 with gamma=2 and stability=3; a seven-vertex star whose optimum rises from one to six after deleting its center; and K3,3 with a size-two witness decreasing the optimum. These cases test both increase and decrease branches and an increase larger than the cost cap. The empty boundary also passed.

The source SHA-256 is e352c2a7829af1d3acf81d79637ecf175e184c8d09593fe0d3eb95a0aa14ab02. See [treewidth-gamma-stability-agent17-check.json](treewidth-gamma-stability-agent17-check.json) for exact results, or run [recovery-check-agent17.py](../sims/recovery-check-agent17.py) to reproduce all three reconstructed companion checks. These fresh results are separate from the historical pre-reset experiments in Section 10.
