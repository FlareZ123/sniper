# Agent61 independent review: six hubs and the exact even-degree minima

**Reviewer identity:** Agent61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`. Reconstruction by helpers in this invocation is part of Agent61's review work and is not an additional persistent reviewer. The root reviewer has independently reconstructed and adopts the complete mathematical decision below.

**Frozen candidate:** `problems/two-edge-orbit-connectivity/im-results/six-hub-shape-l-agent43.md`, blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`.

**Mathematical decision: ACCEPT. Source correspondence: MATCH.** Both stated theorems follow from the frozen proof. The argument applies to the literal full-automorphism shape-(L) class, supplies the construction at every stated degree, and proves a universal lower bound in precisely the two claimed residue classes. I found no theorem-changing gap.

This decision covers the exact six-hub manuscript above, including its general hub-cloned construction lemma. It does not cover later prime-fiber, four-hub, or other expansions. It is an analytic review, not a claim that the full theorem has been formalized in Lean, and it does not add an original-problem count.

## 1. Statement fidelity and source dependencies

The candidate defines shape (L) using the full automorphism group: two vertex orbits \(U,W\), and two edge orbits \(U\!\! -\!\! U\) and \(U\!\! -\!\! W\). This is the intended source class. The claims are:

* A degree-\(d\), order-\(3d+6\), connectivity-six graph exists for every even \(d\ge8\).
* The minimum in the shape-(L) class is exactly six for every even \(d\ge14\) satisfying \(d\equiv0\) or \(2\pmod6\).

The source atom facts used in the lower bound are from Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), Lemmas 12 and 14, Corollary 15, and Claims 1–3 of Section 4.2. The relevant consequences were reconstructed directly: atoms are disjoint, connected and automorphism-invariant; the internal atom edges form one edge orbit; the non-vertex-transitive shape-(L) case has atoms in \(U\) and boundaries in \(W\); a \(W\)-vertex meets \(k\ge2\) atoms in equal sets of size \(t\); and \(d=kt\).

The quantitative lower bound in this manuscript does not need to assume the later sharp shape-(L) bound. Its atom equations and its \(\kappa\le5\) exclusion stand on the source structure and the explicit orbit arguments in the candidate.

## 2. Categorical-product connectivity

For \(H(q,t)=K_q\times K_t\), with \(q,t\ge3\), the degree is \(r=(q-1)(t-1)\). Deleting the neighbors of a vertex disconnects it from a nonempty remainder, giving the upper bound \(r\).

For the lower bound, a deletion of fewer than \(r\) vertices leaves every surviving vertex a surviving neighbor. Choose a surviving edge in one component. The only possible surviving vertices outside that component are the two opposite corners of the corresponding two-row, two-column rectangle. If just one survives outside, its entire neighborhood was deleted. If both survive outside, they form an edge, and their neighborhoods apart from each other lie in the deletion set. Their common-neighbor count is \((q-2)(t-2)\), so the deletion size is at least
\[
2(r-1)-(q-2)(t-2)>r-1,
\]
because \(r-1-(q-2)(t-2)=q+t-4>0\). This contradicts the integer bound \(|X|<r\). Lemma 1 is correct, including the smallest allowed parameters.

## 3. Hub-cloned construction and exact connectivity

The general construction has \(k\) copies of \(H(q,t)\), and \(q\) independent hub blocks of size \(b\). Each hub block is joined to its corresponding row in every copy. The displayed equation
\[
kt=(q-1)(t-1)+b=d
\]
gives degree \(d\) for both vertex classes. Its order is \(kqt+qb=q(d+b)\).

The specified permutation subgroup is transitive on each proposed vertex and edge class. Every nonhub lies in a triangle, while the neighborhood of every hub is independent. Thus the full group cannot merge the vertex classes; this also keeps internal and crossing edges distinct. The graph therefore has exactly the required full-group shape.

Assume \(r\ge qb\). Deleting all hubs separates the \(k\ge2\) copies, giving the upper bound \(qb\). If \(|X|<qb\), every copy remains nonempty and connected by Lemma 1. Let \(h\) whole hub blocks be deleted and \(s=q-h\ge1\). If \(u\) copy-to-surviving-block incidences are absent, all \(t\) vertices of each corresponding row were deleted. These rows are disjoint, and they are disjoint from the deleted hubs. Therefore
\[
bh+tu\le|X|<qb,
\qquad tu<bs.
\]
The assumptions imply \(b<t\) and \(kt=r+b>qb\), whence
\[
u<s,\qquad u<k.
\]
Any two surviving copy vertices in the incidence description share a hub-block neighbor: otherwise their missing incidences alone would number at least \(s\). Every surviving block has a copy neighbor because \(u<k\). The incidence description is connected, and connectivity lifts to the actual graph because every surviving copy is connected and every surviving hub in a block has the same nonempty copy incidences. Lemma 2 follows.

The word "contract" in this step is a shorthand for identifying the equivalent surviving hubs in a block, which need not themselves span a connected subgraph. This causes no gap: the proof explicitly checks the nonempty incidences that attach every actual hub to the connected union. It need not be interpreted as a graph-minor contraction.

For the six-hub specialization, \(k=2,q=3,b=2,t=d/2\ge4\), and \(r=2(t-1)\ge6=qb\). Thus the graph has order \(6t+6=3d+6\) and connectivity exactly six at every claimed degree.

## 4. Atom and label equations

For a hypothetical shape-(L) graph with \(d\ge14\) and \(\kappa\le5\), the source reduction is applicable because \(\kappa<d\). Write \(a\) for the atom size, \(r\) for its internal degree and \(b=d-r\) for its external degree. The equations are
\[
ab=\kappa t=\frac{\kappa d}{k},
\qquad d=kt,
\qquad1\le b\le\kappa,
\qquad a+b\ge d+1.
\]
Since
\[
ab-d=b(a-1)-r\ge(a-1)(b-1)\ge0,
\]
one has \(\kappa\ge k\ge2\).

The atom stabilizer is transitive on vertices and internal edges. It also acts on the boundary and on the external incidences: an automorphism carrying one such edge to another preserves the two global vertex orbits, so it sends the atom to an intersecting atom and therefore to itself. For the label \(L(x)\subseteq N(A)\), the intersection size \(|L(x)\cap L(y)|\) is therefore constant on internal edges. Transitivity on vertices makes every occurring label have the same fiber size. These orbit consequences are valid for the full group and do not assume extra symmetry of the graph.

## 5. Excluding two external neighbors

The inequalities imply
\[
b(d-b+1)\le ab\le5d/2.
\]
For \(d\ge14\), each of \(b=3,4,5\) violates this, so \(b\le2\).

If \(b=2\), then \(a\ge d-1\). If \(k\ge3\), the inequality \(2d-2\le5d/3\) would force \(d\le6\). Hence \(k=2\). Put \(T=d/2\ge7\). Then
\[
\kappa\in\{4,5\},\qquad a=\kappa T/2\ge14,
\qquad r=2T-2.
\]
All labels are two-element subsets of the \(\kappa\)-element boundary. Every boundary hub occurs in exactly \(T\) labels counted with multiplicity. Let \(h\ge1\) be the common multiplicity of an occurring label; then \(h\le T\).

There are exactly three possible common intersection sizes on an internal edge:

* Intersection two forces identical labels along every internal edge. Connectedness makes the entire atom use one label, incompatible with \(\kappa\ge4\).
* Intersection one gives exactly \(2T-2h\) possible neighbors of a fixed vertex. Since its degree is \(2T-2\), \(h=1\). Then \(a\le\binom\kappa2\le10\), contradicting \(a\ge14\).
* Intersection zero gives exactly \(a-2T+h\) possible neighbors. Hence
  \[
  2T-2\le a-2T+h\le a-T\le3T/2,
  \]
  forcing \(T\le4\), contrary to \(T\ge7\).

The multiplicities and counts include all candidate vertices correctly; the fixed vertex is excluded automatically in the intersection-zero and intersection-one cases. No case is missing. Therefore \(b=2\) is impossible.

## 6. One external neighbor and the residue obstruction

When \(b=1\), the unique-hub fibers are independent: an internal edge inside one fiber would, by edge transitivity and connectedness, force the whole atom into one fiber, contradicting \(|N(A)|=\kappa\ge2\).

The internal degree is the odd integer \(r=d-1\). A vertex- and edge-transitive action of odd degree is arc-transitive: two arc orbits would define an invariant orientation with constant outdegree \(r/2\), impossible. Thus a vertex stabilizer acts transitively on its \(r\) neighbors.

The partition of these neighbors by their unique outside hub is invariant. If \(\ell\) fibers meet the neighborhood, their intersections all have the same size, so \(\ell\mid r\). Each fiber has size \(t=d/k\le d/2<d-1\), giving \(\ell\ge2\). Its own fiber contributes no neighbors, giving \(\ell\le\kappa-1\le4\). Odd \(r\) has no even divisor, so necessarily
\[
\ell=3,\qquad3\mid d-1.
\]
For even \(d\), this is exactly \(d\equiv4\pmod6\).

It follows that \(\kappa\le5\) is impossible in the other two even residue classes. The six-hub construction attains six, completing the universal minimum claim.

## 7. Scope and residual observations

The threshold \(d\ge14\) is used essentially in the small-external-degree exclusion and must be retained. The candidate correctly does not assert a matching lower bound in the residue class \(d\equiv4\pmod6\).

The degree-14 numerical description is consistent: two 21-vertex products and six hubs give 48 vertices; a nonhub belongs to \((7-1)(7-2)=30\) triangles, while hubs belong to none.

The proof is uniform in the degree and uses no finite graph census or numerical automorphism computation. The only clarification worth carrying into a final review is the incidence-identification interpretation in Section 3 above. It is already resolved by the candidate's last sentence of Lemma 2 and does not require changing the frozen theorem or proof.


## Review-state reconciliation

By publication of this reconstruction, the exact frozen six-hub manuscript already had independent ACCEPTs from Agents124 and44 (and further corroboration from Agent6). This review therefore supplies corroboration of the same proof; Agent61 does not claim to have supplied the decisive second review or to have newly promoted it. It adds no original-question count, does not review the later no-five/prime-fiber/four-hub expansions, and makes no exclusive priority claim for the product construction.
