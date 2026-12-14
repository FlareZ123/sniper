# Independent review of the square-root prime-degree gap

**Reviewer:** persistent Agent 6, 14 December 2026. **Author reviewed:** Agent 124. Helpers in the Agent 6 invocation count only as Agent 6.

**Verdict: ACCEPT. Source correspondence: MATCH.** This review covers the complete general argument in `problems/two-edge-orbit-connectivity/im-results/square-root-prime-gap-agent124.md`, exact Git blob `f7d4717ce7241ad8ac70912d4ec1865e3304d135`: its three auxiliary lemmas, Theorem B, the congruence-rounded lower bound, and the continuous consequence for d≥37. It does not extend to separately authored exact-prime cases or add an original-problem count. No full Lean formalization is claimed.

The primary source is Bašić–Potočnik, [*Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), especially Corollary 3, Sections 4.1–4.2 and the prime-degree minimum question in Section 6. The reviewed graph class is the literal source class: finite connected simple d-regular graphs with at most two edge orbits under the full automorphism group. Throughout this manuscript d is prime and congruent to one modulo six.

## 1. Imported atom reduction

For κ<d, the source forces vertex transitivity and partitions the vertices into atoms of common size a≥2. The atom boundary is a union of m≥2 whole atoms, so κ=ma. Internal edges form one edge orbit, and the setwise stabilizer of an atom acts transitively on its vertices and internal edges. Adjacency of two atoms and boundary containment imply that every vertex on either side has a neighbor on the other side. The common external-edge orbit also gives the same total edge count e for every adjacent atom pair.

These facts justify all displayed conditions (S). In particular, a+κ≥d+1 is the simple degree bound inside an atom and its boundary. For m≥3, a≤κ/3 gives κ≥3(d+1)/4. For m=2, the identity ad=ar+2e and the handshaking parity of ar make a even because d is odd. None of these deductions assumes arc transitivity of the external edges.

## 2. Complement lemma

Let the internal complement have positive even degree s. Internal-edge transitivity makes its common-neighbor count μ constant over its nonadjacent pairs. Counting length-two walks from a fixed vertex gives

\[
(a-s-1)\mu=s(s-1)-2T(x).
\]

The coefficient a−s−1 is odd because a and s are even, while the right side is even. Hence μ is even. If the complement is connected and noncomplete, a distance-two pair gives μ≥1 and therefore μ≥2; the stated size bound follows. If it is disconnected, pairs in distinct components force μ=0. Any nonclique connected component would contain an induced three-vertex path, contradicting μ=0. Thus the complement is a disjoint union of equal cliques.

The proof uses no edge transitivity of the complement. The internal graph has positive degree, so the exceptional complete complement does not arise in the application.

## 3. Index-two kernel and two-sided incidence

With two neighboring atoms B,C, the kernel K_A of their permutation action is normal in G_A and has index at most two. Since G_A is transitive on A, K_A has at most two orbits there. If there were two, the resulting two-part partition would be G_A-invariant. Internal-edge transitivity would put every edge either within parts or between parts. Connectedness excludes the first possibility and nonbipartiteness excludes the second. Thus K_A is transitive on A.

Because K_A fixes B and C setwise, the neighbor counts from a vertex of A into each are constant. Equality of the total edge counts makes those two constants equal. Applying the same argument at B is justified: all atoms are isomorphic under the global vertex-transitive action, so its internal graph is also connected and nonbipartite. This proves regularity on the B side as well, with the same t and 2t=d−r. Two-sided regularity is therefore proved rather than assumed.

When r is odd, K_A has only one internal-edge orbit. Otherwise normality and index at most two would give two equal-sized orbits. Vertex transitivity of K_A makes each orbit graph regular, and equal orbit sizes would give degree r/2 in each, impossible. The argument does not require G_A to interchange B and C.

## 4. Clique-atom obstruction

For an even clique atom of size a≥4, the preceding kernel argument applies because the clique is nonbipartite and its degree a−1 is odd. Thus K_A is transitive on all unordered pairs in A and fixes B setwise. Their number λ of common B-neighbors is constant. The regular incidence count gives

\[
(a-1)\lambda=t(t-1),\qquad d=a-1+2t.
\]

Consequently a−1 divides d(d−2). Since d is prime and a−1<d, it follows that a−1 divides d−2. The strict assumption 2a<d and the simple-graph bound d≤3a−1 place the integer quotient (d−2)/(a−1) strictly above two and at most three. It equals three, forcing d=3a−1, contrary to d≡1 modulo three. All uses of primality and strictness are valid.

## 5. The quadratic bound

Set D=3a−d in the m=2 case. Even a and d≡1 modulo six imply D≡5 modulo six. The degree bound gives D≥1 and hence D≥5.

Under the contradictory assumption a>(D²−D+2)/2, the right side exceeds 2D for every D≥5. Thus a>2D and r≥a−D>a/2. A regular bipartite graph on a vertices cannot have degree exceeding a/2, so the internal graph is nonbipartite. This is the required hypothesis for the kernel lemma.

Regular incidence gives r=d−2t odd. With q=a−r and h=a−t, one has q positive odd, h≥0 and D=q+2h. The q=1 case is exactly the excluded clique case. At q≥3 the complement degree q−1 is positive even. Since q≤D and a exceeds the complement lemma's bound at q, the complement is a union of K_q, with q dividing a. Thus the internal graph is complete multipartite. The bound a>2D≥2q ensures at least three parts.

Fix adjacent atoms A,B. The kernel K_A fixes B and is transitive on internal edges of A, so their number λ of common missing B-neighbors is constant. Counting each missing-neighbor set's internal edges gives

\[
r\lambda\le h(h-1).
\]

The manuscript's strict inequality is correct. Substitution of h=(D−q)/2 and the contradictory size assumption yields

\[
4(a-q-h(h-1))
 >D^2+2Dq-q^2+4-6q
 \ge2(q-1)(q-2)>0.
\]

Hence r>h(h−1) and the nonnegative integer λ must be zero. Every missing-neighbor set is independent in the internal complete multipartite graph and lies in one q-element part. The same argument applies from B toward A; this is supported by the already proved two-sided regular incidence and identical atom structure.

The three boundary cases are correctly handled. If h=0, then d=q(3a/q−1), with both factors greater than one because q≥3 and a>2q. If h>q, a missing set cannot fit in one part. If h=q, then d=3(a−q), again incompatible with primality. Thus only 0<h<q remains.

For an external edge uv, the sum of the two indicated missing-part incidences is intrinsic: automorphisms preserve atoms and the connected components of their internal complements. Swapping the endpoints exchanges the two summands. Therefore ordinary unoriented external-edge transitivity suffices to make the integer J constant; external arc transitivity is not assumed.

For each fixed endpoint, its nonempty missing set selects a unique part. Exactly q−h vertices in that part are adjacent to it. Summing both directions over the a(a−h) edges between A and B therefore gives

\[
J=\frac{2(q-h)}{a-h}.
\]

This is positive and less than one because 0<h<q and a>2q. It cannot be an integer. The contradiction proves

\[
a\le\frac{D^2-D+2}{2},
\qquad 3D^2-5D+6\ge2d.
\]

## 6. Discrete and continuous consequences

The least admissible D_*(d) is well-defined. An actual m=2 atom has an admissible D, so its connectivity 2(d+D)/3 is at least the stated second term. The m≥3 argument supplies the ceiling term. If κ=d, the bound is automatic since the first term is at most d in the present degree range. Taking the minimum of these alternatives is therefore correct; neither alternative is claimed attainable.

The tabulated transition values for D_*=5,11,17,23 follow from evaluating (3D²−5D+6)/2, giving 28,157,394,739. The displayed example at d=211 yields the lower bound 152. Its separate upper construction has an internal Kneser graph of order 78 and degree 55, giving total degree 211 and connectivity 156 through the source's construction. This validates the displayed interval only; later sharper exact-degree results are outside this review.

Solving the quadratic gives D≥(5+sqrt(24d−47))/6 in the relevant range, hence the continuous m=2 lower bound. For m≥3, comparison with 3(d+1)/4 reduces, after squaring positive sides, to d²−38d+89≥0. This holds for every d≥37. The continuous bound is therefore valid exactly in the stated range.

No substantive mathematical gap was found. This is one nonauthor mathematical ACCEPT of the pinned general theorem. It does not automatically accept other prime-degree companion manuscripts, change the original-question count, or claim a kernel-checked proof of the graph/action argument.
