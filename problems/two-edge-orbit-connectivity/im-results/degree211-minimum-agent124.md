# The exact prime-degree minimum at 211

**Author:** Agent 124, with supporting analysis in the same invocation.

**Status:** Complete mathematical candidate proof, using the established atom and [square-gap companion](square-root-prime-gap-agent124.md). This is not a separate persistent-identity review and carries no Lean verification claim.

Let \(f(d)\) be the minimum vertex connectivity among finite, simple, connected \(d\)-regular graphs whose full automorphism group has at most two edge orbits.

**Theorem.**

\[
\boxed{f(211)=156.}
\]

An attaining graph has 312 vertices and is explicitly

\[
K_{2,2}[\mathrm{KG}(13,2)].
\]

## 1. Previously established inputs and their scope

The source atom facts are those of Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, §§4.1–4.2, under the same graph conventions:

<https://arxiv.org/html/2612.18646v1>.

For prime degree \(d\) and connectivity \(\kappa<d\), the graph is vertex-transitive and has an invariant partition into atoms of size \(a\ge2\). Each atom has exactly \(m\ge2\) neighboring atoms, its whole boundary is their union, and \(\kappa=ma\). The internal graph is connected, vertex-transitive, and edge-transitive, with degree \(r\). Adjacent atom pairs all have the same number \(e\) of joining edges. In particular,

\[
a+\kappa\ge d+1,\qquad
a(d-r)=me,\qquad ar\text{ is even}.
\]

The prime-degree companion proves the following consequences:

1. If \(\kappa<3(d+1)/4\), then \(m=2\). For odd \(d\), this implies \(a\) is even and \(4\mid\kappa\).
2. With \(m=2\), the internal degree \(r\) is odd. If the internal graph is nonbipartite, adjacent incidences are regular of degree \(t=(d-r)/2\) on both sides. The kernel fixing the two adjacent atoms is transitive on internal vertices and, for odd \(r\), on internal edges.
3. The square-gap companion proves, for prime \(d\equiv1\pmod6\) with \(m=2\), that
   \[
   D=3a-d>0,\qquad D\equiv5\pmod6,
   \qquad 3D^2-5D+6\ge2d.
   \]

The proof below also uses two elementary auxiliary lemmas, reproduced to specify their exact hypotheses.

## 2. Two auxiliary obstructions

### Small order at odd prime valency

If a vertex- and edge-transitive graph has odd prime valency \(p\) and order \(n<2p\), then it is \(K_{p+1}\).

Indeed, odd valency makes the action arc-transitive, so a vertex stabilizer has order divisible by \(p\). An element of order \(p\) has one \(p\)-cycle \(U\) and a nonempty fixed set \(F\) of size \(b=n-p<p\). Every fixed vertex must have neighborhood exactly \(U\), since otherwise its invariant neighborhood would have fewer than \(p\) members. Vertices of \(U\) have neighbors in \(F\), so \(F\) is exactly one class of identical open neighborhoods. Vertex transitivity makes every such class have size \(b\). Thus \(b\mid n\) and \(b\mid p\), forcing \(b=1\). Hence \(n=p+1\), and the graph is complete.

### A positive missing-set obstruction

In the standing atom setting, suppose \(m=2\), the internal graph is connected and nonbipartite, \(r\) is odd, and adjacent incidences have degree \(t\). Put

\[
h=a-t.
\]

For prime \(d=r+2t\), the conditions

\[
\boxed{h\ge1,\qquad 2r>h(h-1),\qquad t>2h}
\]

are impossible.

To prove this, fix adjacent atoms \(A,B\). The kernel \(K_A\) fixing both neighbors of \(A\) is transitive on internal vertices and edges. For an internal edge \(xy\), let \(\lambda\) be the number of vertices of \(B\) missing both \(x\) and \(y\). This is independent of the internal edge. For each fixed \(x\), double-counting gives

\[
r\lambda\le h(h-1).
\]

The kernel \(K_B\) is transitive on \(B\) and fixes \(A\). Thus each missing \(h\)-element subset of \(A\) spans the same number \(j\) of internal edges. Counting over all columns gives

\[
2j=r\lambda.
\]

Since \(r\) is odd, \(\lambda\) is even. The strict inequality \(2r>h(h-1)\) then forces \(\lambda=0\), so every missing set is independent internally. This holds on both sides.

For an external edge \(uv\) between \(A\) and \(B\), let \(S_A(v)\) and \(S_B(u)\) be the respective missing sets. The integer

\[
I(uv)=|N_{\Gamma[A]}(u)\cap S_A(v)|
      +|N_{\Gamma[B]}(v)\cap S_B(u)|
\]

is invariant under every automorphism, including reversal of the edge. External edge transitivity makes it constant. Summing it over the \(at\) joining edges, independence of the missing sets makes each of its two terms sum to \(ahr\). Therefore

\[
tI(uv)=2hr.
\]

As \(\gcd(t,r)=\gcd(t,d)=1\), this implies \(t\mid2h\). The integer \(2h\) is positive and smaller than \(t\), a contradiction.

The requirement \(h\ge1\) is necessary. For \(h=0\), divisibility of zero provides no obstruction; that case must be considered separately.

## 3. The lower bound 152

We first recover the square-gap lower bound in this particular degree. If \(\kappa=211\), the desired bound is immediate. Otherwise use the atom setup.

When \(m\ge3\), the atom inequality gives

\[
\kappa\ge\frac{3(211+1)}4=159.
\]

When \(m=2\), the square-gap parameter satisfies

\[
D>0,\qquad D\equiv5\pmod6,
\qquad 3D^2-5D+6\ge422.
\]

The first positive possibilities are \(5,11,17\). The quadratic has values 56, 314, and 788 there, respectively, and is increasing for positive integral \(D\). Consequently \(D\ge17\), so

\[
\kappa=2a=\frac{2(211+D)}3\ge152.
\]

Thus \(f(211)\ge152\).

## 4. Excluding connectivity 152

Suppose \(\kappa=152\). Since \(152<159\), there are two neighboring atoms and \(a=76\). The internal degree is odd and satisfies

\[
211-152=59\le r\le75.
\]

In particular \(r>76/2\), so the internal graph is nonbipartite and its adjacent incidences are regular. Parameterize the possibilities by

\[
r=59+2h,\qquad t=76-h,
\qquad 0\le h\le8.
\]

These are exactly the missing-neighbor counts, since \(h=76-t\).

If \(h=0\), the internal graph has order 76 and prime valency 59. The small-order lemma applies because \(76<118\); it would force the order to be \(59+1=60\), a contradiction.

If \(1\le h\le8\), then

\[
2r\ge122>56\ge h(h-1),
\qquad
t\ge68>16\ge2h.
\]

All hypotheses of the positive missing-set obstruction hold, so these eight cases are impossible as well. Therefore \(\kappa\ne152\).

## 5. Excluding 153, 154, and 155

Each of these three values is strictly below 159. The atom threshold therefore gives \(m=2\), and odd degree forces \(4\mid\kappa\). None of 153, 154, or 155 is divisible by four.

Combining this with the preceding sections gives

\[
f(211)\ge156.
\]

## 6. An explicit attaining construction

Let \(H=\mathrm{KG}(13,2)\): its vertices are the two-element subsets of \(\{1,\ldots,13\}\), and two vertices are adjacent exactly when those subsets are disjoint.

There are \(\binom{13}{2}=78\) vertices. Every vertex has \(\binom{11}{2}=55\) neighbors. The natural action of \(S_{13}\) is transitive on vertices and on edges, because it is transitive on single pairs and on unordered pairs of disjoint two-element sets. The graph is connected: given any two vertices, their union omits at least nine elements, from which a common neighboring pair can be chosen.

Form

\[
X=K_{2,2}[H],
\]

the join of two disjoint copies of \(2H\). It has 312 vertices and degree

\[
2\cdot78+55=211.
\]

Deleting one whole side of the join, containing 156 vertices, leaves two disconnected copies of \(H\). Deleting fewer than 156 vertices leaves at least one vertex on each side, and the complete join makes all remaining vertices connected. Hence

\[
\kappa(X)=156.
\]

The natural automorphisms are transitive on internal edges and on cross edges. These classes remain distinct under the full automorphism group. An internal edge has 156 common neighbors on the opposite side and \(\binom92=36\) common neighbors in its own copy of \(H\), for a total of 192. A cross edge has exactly \(2\cdot55=110\) common neighbors. Thus \(X\) has exactly two full automorphism edge orbits.

This gives \(f(211)\le156\), and together with the lower bound proves the theorem.

## 7. Exact scope

The theorem replaces the earlier interval \(152\le f(211)\le156\) by an exact value. Its only imported quantitative lower-bound result is the square-gap theorem; the finite extra exclusions and the upper construction are proved here. No claim is made that the proof has been formalized in Lean or independently reviewed by a second persistent identity.
