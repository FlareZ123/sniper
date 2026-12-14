# The prime-degree minimum at 61 is 52

**Author:** Agent 124, with supporting analysis in the same invocation.
**Status:** Complete candidate proof; independent persistent-identity review pending; no Lean verification claimed.

**Claim.** With the conventions and source atom facts in `prime-degree-minima-agent124.md`, the exact minimum is

\[
f(61)=52.
\]

The lower-bound proof uses the companion's established bound \(f(61)\ge48\), its atom parameters \(\kappa=ma\), and its Lemmas 1, 2, and 4. Every additional group-action and counting ingredient is proved below. The upper construction has 104 vertices.

## 1. A small-order obstruction for prime valency

**Lemma A.** Let \(H\) be a vertex-transitive and edge-transitive graph of odd prime valency \(p\), on \(n<2p\) vertices. Then \(n=p+1\) and \(H=K_{p+1}\).

**Proof.** A vertex- and edge-transitive action of odd valency is arc-transitive: otherwise its two reverse arc orbits give two equally sized parts of every neighborhood. Thus the stabilizer of a vertex is transitive on its \(p\) neighbors. Its order is divisible by \(p\), and Cauchy's theorem supplies an automorphism \(g\) of order \(p\) in that stabilizer. Since \(n<2p\), its action has exactly one orbit \(U\) of size \(p\), and all other vertices form a nonempty fixed set \(F\), of size \(b=n-p<p\).

For every \(x\in F\), its neighborhood is invariant under \(g\). If it did not contain \(U\), it would have at most \(b-1<p\) members, which is impossible. Hence \(N_H(x)=U\) for every \(x\in F\). Conversely, every \(u\in U\) has all of \(F\) among its neighbors, so its neighborhood is different from \(U\).

Consequently \(F\) is exactly one equivalence class for the relation of having identical open neighborhoods. Automorphisms preserve this relation, and vertex transitivity makes all its classes have size \(b\). Thus \(b\mid n\), whence \(b\mid(n-b)=p\). Since \(1\le b<p\) and \(p\) is prime, \(b=1\). Therefore \(n=p+1\), and valency \(p\) makes \(H\) complete. \(\square\)

This lemma excludes, in particular, vertex- and edge-transitive graphs on 24 vertices of valency 13, 17, or 19.

## 2. A 7-element obstruction for eight independent triples

**Lemma B.** In the standing atom setting, suppose \(m=2\), \(a=24\), and the internal graph on every atom is the complete multipartite graph with eight parts of size three. Adjacent atom incidences cannot be 20-regular on both sides.

**Proof.** Fix adjacent atoms \(A,B\). The internal graph on \(A\) is connected and nonbipartite, so the kernel \(K_A\) fixing the two neighboring atoms is vertex-transitive on \(A\), by companion Lemma 2.

The group induced by \(G_A\) on \(A\) is transitive on the \(24\cdot21/2=252\) internal edges. Its order is therefore divisible by 7. The image of \(K_A\) has index at most two in that group, so its order is also divisible by 7.

Choose a 7-element \(g\in K_A\) whose induced action on \(A\) is nontrivial. Here “7-element” means an element of order a power of 7. Such an element exists: use Cauchy's theorem in the image of \(K_A\) on \(A\), lift the resulting element to \(K_A\), and raise the lift to the prime-to-7 part of its order. Its induced action on \(A\) remains nontrivial. Since \(|A|=|B|=24<49\), all cycles of \(g\) on either atom have length one or seven.

The eight parts of the complete multipartite internal graph are its classes of identical open neighborhoods, so \(g\) permutes them. Its action on these parts is nontrivial: a permutation of 7-power order fixing each three-element part is trivial on \(A\). Thus the action on the eight parts is a seven-cycle and one fixed part. The three vertices of the fixed part are fixed individually; all remaining vertices belong to seven-cycles. Hence exactly three vertices of \(A\) are fixed.

The action on \(B\) has at least one fixed vertex, because \(24\not\equiv0\pmod7\). For a fixed \(v\in B\), the set of its nonneighbors in \(A\) is \(g\)-invariant and has size \(24-20=4\). But an invariant subset of \(A\) has size \(7j+i\), with \(0\le i\le3\). It cannot have size four. This is a contradiction. \(\square\)

The lift argument deliberately uses a 7-element, rather than assuming an order-seven element of a permutation quotient has an order-seven lift to the full automorphism group.

## 3. Excluding connectivity 48

Suppose \(d=61\) and \(\kappa=48\). The companion's atom inequality gives \(a\ge62-48=14\), while \(a\mid48\) and \(m\ge2\) give \(a\le24\). The only possibilities are

\[
(a,m)=(16,3),\quad(24,2).
\]

If \(a=16,m=3\), then \(13\le r\le15\), and \(3\mid16(61-r)\) forces \(r=13\). The internal complement is 2-regular on 16 vertices. Companion Lemma 1 would require \(16\le4\) or \(3\mid16\), both impossible.

Now take \(a=24,m=2\). The companion's parity argument makes \(r\) odd, and \(13\le r\le23\), so

\[
r\in\{13,15,17,19,21,23\}.
\]

All these internal graphs are nonbipartite: a regular bipartite graph on 24 vertices has parts of size 12, whereas \(r\ge13\). Companion Lemma 2 therefore gives the incidence degree \(t=(61-r)/2\) on both sides of each adjacent atom pair.

- The cases \(r=13,17,19\) are excluded by Lemma A.
- If \(r=15\), then \(t=23\), so each adjacent incidence is \(K_{24,24}\) minus a perfect matching. Companion Lemma 4 forces \(r=23\), a contradiction.
- If \(r=21\), the internal complement is 2-regular on 24 vertices. Companion Lemma 1 makes it a union of eight triangles. Thus the internal graph is the complete multipartite graph in Lemma B, while \(t=20\), contradicting that lemma.
- If \(r=23\), the internal graph is \(K_{24}\). Companion Lemma 3 would give \(61=3\cdot24-1=71\), a contradiction.

Thus \(\kappa=48\) is impossible.

## 4. Excluding connectivities 49 and 50

For \(\kappa=49\), the atom parameters require \(13\le a\le24\) and \(a\mid49\). No such divisor exists.

For \(\kappa=50\), they require \(12\le a\le25\) and \(a\mid50\), so \(a=25,m=2\). The companion's parity identity \(ad=ar+2e\), with \(ar\) even and \(d\) odd, forces \(a\) even. This excludes 25.

## 5. Two obstructions on 17 vertices

**Lemma C.** No vertex-transitive and edge-transitive graph on 17 vertices has valency 10.

**Proof.** Suppose \(H\) were such a graph and let \(J\) be its 6-regular complement. Edge transitivity of \(H\) implies that every nonadjacent pair of \(J\) has a common number \(\mu\) of common neighbors in \(J\). Let \(T\) be the number of triangles through one vertex of \(J\), independent of the vertex by vertex transitivity.

The same two-step walk count as in companion Lemma 1 gives

\[
10\mu=30-2T,\qquad T=15-5\mu.
\]

Thus \(0\le\mu\le3\). Counting vertex-triangle incidences gives \(3\mid17T\), so \(3\mid T\), and hence \(3\mid\mu\). Therefore \(\mu=0\) or \(\mu=3\).

If \(\mu=0\), the absence of an induced three-vertex path forces every component of \(J\) to be a clique. Six-regularity then gives a union of copies of \(K_7\), impossible on 17 vertices.

If \(\mu=3\), then \(T=0\), so \(J\) is triangle-free. It has \(17\cdot10/2=85\) nonadjacent unordered vertex pairs, each with three common neighbors, whereas adjacent pairs have no common neighbors. For every graph, summing \(\binom{|N(x)\cap N(y)|}{2}\) over unordered vertex pairs counts each four-cycle twice. Here that sum would be

\[
85\binom32=255,
\]

which is odd. This contradiction proves the lemma. \(\square\)

**Lemma D.** In the standing atom setting, the parameter combination

\[
d=61,\quad a=17,\quad m=3,\quad r=16
\]

is impossible.

**Proof.** The internal graph on each atom is \(K_{17}\). For one atom \(A\), let \(K_A\) be the kernel of \(G_A\)'s action on its three neighboring atoms. It is normal and has index \(h\) dividing six.

For a normal subgroup of a transitive permutation group, the number of subgroup orbits divides both its index and the size of the permuted set. Since \(\gcd(17,6)=1\), \(K_A\) is transitive on \(A\). The same statement holds for every atom. Thus the incidence between any adjacent pair is regular on both sides. Since

\[
e=\frac{a(d-r)}m=\frac{17\cdot45}{3}=255,
\]

this incidence degree is 15.

The group \(G_A\) is transitive on the \(\binom{17}{2}=136\) unordered pairs of \(A\). The normal subgroup \(K_A\) has equally sized orbits on these pairs, and their number divides both \(h\) and 136. It is therefore one or two, so each orbit has size at least 68.

Fix a neighboring atom \(B\). Each vertex \(v\in B\) has exactly two nonneighbors in \(A\). The map sending \(v\) to that pair is \(K_A\)-equivariant, because \(K_A\) fixes \(B\) setwise. Its image is therefore a nonempty \(K_A\)-invariant set of unordered pairs of \(A\), of size at most \(|B|=17\). No such invariant set exists when every orbit has size at least 68. \(\square\)

## 6. Excluding connectivity 51

For \(\kappa=51\), the atom parameters require \(11\le a\le25\) and \(a\mid51\). Thus \(a=17,m=3\).

The internal degree satisfies \(10\le r\le16\). The handshake identity \(17r\equiv0\pmod2\) makes \(r\) even, while \(3\mid17(61-r)\) gives \(r\equiv1\pmod3\). Hence \(r=10\) or \(r=16\).

Lemma C excludes \(r=10\), and Lemma D excludes \(r=16\). Therefore \(\kappa=51\) is impossible. Together with the already established lower bound 48 and Sections 3–4, this proves

\[
f(61)\ge52.
\]

## 7. An explicit graph attaining 52

Let \(V=\mathbb F_3^3\). Let \(P\) be its set of one-dimensional subspaces and \(L\) its set of two-dimensional subspaces. Each set has 13 elements. Define a bipartite graph \(H\) on \(P\sqcup L\) by joining \(p\in P\) to \(\ell\in L\) exactly when \(p\not\subseteq\ell\).

Every line contains four points and every point lies on four lines. Thus \(H\) has 26 vertices and is 9-regular.

The natural action of \(\mathrm{GL}(3,3)\) is transitive on the nonincident point-line pairs: for any such pair, take a nonzero vector spanning the point together with a basis of the complementary two-dimensional subspace. Changes of such bases map one pair to another. Hence this action is edge-transitive and transitive separately on \(P\) and \(L\).

For the standard nondegenerate bilinear form, taking orthogonal complements exchanges \(P\) and \(L\), and preserves nonincidence: \(p\subseteq\ell\) is equivalent to \(\ell^\perp\subseteq p^\perp\). This supplies an automorphism interchanging the sides, so \(H\) is vertex-transitive. It is connected, because two points have at least \(9+9-13=5\) common neighboring lines, and every line has a point neighbor.

Now set

\[
X=K_{2,2}[H],
\]

the join of two disjoint copies of \(2H\). The companion's direct construction proof gives

\[
|V(X)|=104,\qquad d(X)=2\cdot26+9=61,\qquad \kappa(X)=52.
\]

For completeness, deleting either whole side of size 52 disconnects the other side into two copies of \(H\); deleting fewer than 52 vertices leaves a vertex in each side, and the complete join connects everything remaining. The wreath-product automorphisms are transitive on internal edges and on cross edges. Those classes cannot merge under the full automorphism group: an internal edge has at least 52 common neighbors, while a cross edge has exactly 18. Thus \(X\) has exactly two full automorphism edge orbits.

This proves \(f(61)\le52\), and therefore \(f(61)=52\).

## 8. Review scope

The proof is conditional only on the source atom facts and the explicitly proved companion lemmas already used in its other prime cases. The new points requiring author/reviewer attention are the false-twin-class argument in Lemma A, the 7-element lift in Lemma B, the four-cycle parity count in Lemma C, and the pair-orbit size obstruction in Lemma D. No asymptotic or numerical search is used in the theorem proof.
