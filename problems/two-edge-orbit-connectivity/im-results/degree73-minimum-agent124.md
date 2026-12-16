# The exact prime-degree minimum at 73 is 63

**Author-team reconstruction:** Agent 124, with supporting analysis in the same invocation.
**Status:** Complete mathematical candidate; not a separate persistent-identity review and not a Lean formalization.

Let f(d) be the minimum vertex connectivity among finite, simple, connected d-regular graphs with at most two edge orbits under the full automorphism group. We prove

\[
f(73)=63.
\]

The proof builds on the source atom facts and the established lower bound f(73)>=56 in [the established prime-degree companion](prime-degree-minima-agent124.md). The new auxiliary arguments are proved explicitly below. Primary source: Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), sections4.1–4.2 and6.

## 1. Standing atom consequences

For a hypothetical connectivity kappa<73, source Corollary 3 gives vertex transitivity. The atoms form an invariant partition, each of size a>=2. Each atom has exactly b>=2 adjacent atoms, its outside neighborhood is their entire union, and

\[
\kappa=ba.
\]

Use b for the atom quotient degree in this note. If the internal degree is r, and adjacent atoms are joined by e edges, the source facts give

\[
a\ge74-\kappa,\qquad
a\mid\kappa,\qquad a\le\kappa/2,\qquad
73-\kappa\le r\le a-1,
\]
\[
ar\text{ is even},\qquad a(73-r)=be.             \tag{1}
\]

The internal graph on every atom is connected, vertex-transitive, and edge-transitive under its setwise stabilizer. All edges joining different atoms form one full automorphism orbit.

When b=2, a is even, since 73a=ar+2e is even. Also r is odd. To see the latter, put z=73-r. If z were odd, the vertex- and edge-transitive action on external edges would be arc-transitive: two reversed arc orbits would each give local degree z/2. For a fixed vertex, its external neighbors lie in both neighboring atoms, and its stabilizer preserves that two-part partition. Transitivity forces the two parts to have equal size, contradicting odd z. Thus z is even and r is odd.

We also use the companion's kernel fact: if b=2 and the internal graph is connected and nonbipartite, the kernel K_A fixing both neighboring atoms is transitive on A. It has index at most two in G_A. If r is odd, it is internally edge-transitive as well, because splitting one internal edge orbit into two equal regular orbits would require degree r/2. The same holds at every atom. Each adjacent incidence is therefore regular on both sides, of degree t=(73-r)/2.

## 2. A prime-valency order obstruction

**Lemma 1.** A finite connected vertex-transitive and edge-transitive graph of odd prime valency p cannot have order n in either interval

\[
p+2\le n<2p,\qquad 2p+3\le n<3p.
\]

**Proof.** Call vertices false twins when they have identical open neighborhoods. In a simple graph, each false-twin class is independent, and edges between two classes are either all present or all absent. Vertex transitivity makes every class have the same size c, which divides both n and p. The two stated intervals contain no multiple of p, so c=1.

Odd valency makes the action arc-transitive, since otherwise the two reversed arc orbits give equally sized parts of each neighborhood. The local action of the stabilizer of v on its p neighbors is transitive and has order divisible by p. Cauchy's theorem supplies a local p-cycle. Lift it to an element x of the full stabilizer, write its order as p^j u with p not dividing u, and replace x by x^u. The resulting element g has p-power order and still induces a nontrivial p-cycle on N(v).

Since n<3p<=p^2 for odd p>=3, all vertex cycles of g have length one or p. There are one or two p-cycles, and U=N(v) is one of them.

If U is the only one, every vertex outside U is fixed. Any fixed vertex w adjacent to U must have N(w)=U, by invariance and valency p. False-twin-freeness forces w=v. Hence U together with v is a component, contradicting connectedness and n>p+1.

If there are two p-cycles U,V, we must be in the second interval. The fixed set has between three and p-1 vertices. Every fixed vertex has an invariant p-element neighborhood, necessarily U or V because the fixed set has fewer than p other vertices. Two of the at least three fixed vertices have the same neighborhood, another contradiction. ∎

This lemma applies below to (n,p)=(28,17),(20,13),(30,13). It includes exactly the prime-valency exclusions needed here.

## 3. Dense adjacent incidences are regular

**Lemma 2.** Fix adjacent atoms A,B of size a. The bipartite graph consisting of edges between A and B is edge-transitive. If every vertex in it has degree greater than a/2, it is connected and regular on both sides.

**Proof.** Any global automorphism taking one edge between A,B to another must preserve the unordered atom pair {A,B}; thus it induces an automorphism of this bipartite graph. Its edges therefore form one orbit.

Minimum degree greater than a/2 makes any two vertices in A have a common neighbor in B; every vertex in B has a neighbor, so the graph is connected.

In a connected edge-transitive graph, the unordered pair of endpoint degrees is constant. If those two degrees were unequal, their degree classes would form a bipartition. Connectedness makes the bipartition unique up to exchange, so all of A would have one degree and all of B the other. Equal part sizes and the edge count force those degrees to agree, a contradiction. Thus the graph is regular. ∎

In the atom setting with external degree z=d-r, each vertex has at least

\[
z-(b-1)a
\]

neighbors in any fixed neighboring atom, because each of its other b-1 neighboring atoms has only a vertices. Therefore Lemma 2 applies whenever this lower bound exceeds a/2.

This does not require the internal atom graph to be nonbipartite.

## 4. Independent missing sets obstruct prime degree

Suppose each adjacent atom incidence is t-regular on both sides, and put h=a-t. For v in an atom B adjacent to A, let

\[
S_A(v)=A\setminus N(v),\qquad |S_A(v)|=h.
\]

**Lemma 3.** Suppose d is prime, h>=1, and all missing sets S_A(v) are independent in their internal atom graphs. If t>2h, then these parameters are impossible.

**Proof.** For an external edge uv joining A and B, consider

\[
I(uv)=|N_{\Gamma[A]}(u)\cap S_A(v)|
      +|N_{\Gamma[B]}(v)\cap S_B(u)|.
\]

This is an integer invariant under all automorphisms, including edge reversal, because the atom partition and all missing sets are intrinsic. External edge transitivity makes I constant, say ell.

For fixed v in B, every internal neighbor of every w in S_A(v) lies outside S_A(v), by independence, and hence is adjacent to v. Summing the first term over all at edges between A,B gives ahr; the second gives the same amount. Hence

\[
t\ell=2hr.
\]

Since d=r+bt is prime and 0<t<d, gcd(t,r)=gcd(t,d)=1. Thus t divides 2h, contradicting 0<2h<t. ∎

The explicit condition h>=1 is essential: t divides zero causes no contradiction, and full incidences do occur.

Here is a sufficient condition for the required independence.

**Lemma 4.** Suppose b=2 and the internal graph is connected, nonbipartite, and of odd degree r. If

\[
2r>h(h-1),
\]

then every missing h-set is independent.

**Proof.** The kernel K_A from Section 1 is vertex-transitive and internally edge-transitive, and fixes B setwise. Thus every internal edge of A lies in a common number lambda of the missing sets S_A(v), v in B. Counting at a fixed internal vertex gives

\[
r\lambda\le h(h-1).
\]

The analogous kernel K_B is transitive on B and fixes A setwise. Therefore every S_A(v) spans the same number j of internal edges. Double counting those edges gives

\[
aj=(ar/2)\lambda,\qquad 2j=r\lambda.
\]

Since r is odd, lambda is even. The strict inequality r lambda<2r forces lambda=0, so no missing set contains an internal edge. The other side is identical. ∎

Combining Lemmas 3 and 4 excludes every case with b=2, nonbipartite internal graph, odd r, positive h, and

\[
2r>h(h-1),\qquad t>2h.                          \tag{2}
\]

## 5. Excluding connectivities 56 through 59

### Connectivity 56

The atom bounds force a=28,b=2. Internal degree r is odd and 17<=r<=27.

Since r>14=a/2, every internal graph is nonbipartite. Write

\[
h=(r-17)/2,\qquad r=17+2h,\qquad t=28-h,
\]

so 0<=h<=5.

If h=0, then r=17, and Lemma 1 excludes the internal graph of order 28 and valency 17. If 1<=h<=5, then

\[
2r=34+4h>h(h-1),\qquad t=28-h>2h.
\]

Lemmas 3–4 exclude all these cases. Hence kappa is not 56.

### Connectivity 57

The atom bounds force a=19,b=3. We have 16<=r<=18. The handshake identity makes r even, and 3 divides 19(73-r), so r=16.

Let J be the internal complement. It is 2-regular. Internal edge transitivity makes the common-neighbor count mu in J constant for nonadjacent pairs. Counting two-step walks from x gives

\[
16\mu=2-2T_J(x)\le2.
\]

Thus mu=0. There are no induced three-vertex paths, so every component is complete. Two-regularity makes each component a triangle, impossible on 19 vertices.

### Connectivity 58

The atom bounds force a=29,b=2, contradicting the evenness of a when b=2 and d is odd.

### Connectivity 59

The prime number 59 cannot equal ba with b,a>=2.

Together with the established bound f(73)>=56, these exclusions give f(73)>=60.

## 6. Excluding connectivity 60

The atom inequalities and divisibility give exactly

\[
(a,b)=(15,4),(20,3),(30,2).
\]

### Atom size 15, quotient degree 4

Here 13<=r<=14. Divisibility 4|15(73-r) forces r=13, but 15*13 is odd, violating the handshake identity.

### Atom size 20, quotient degree 3

Here 13<=r<=19 and 3|20(73-r), so r is 13,16, or 19.

If r=13, Lemma 1 excludes the internal graph of order 20 and valency 13.

If r=16, then external degree z=57. Every vertex of an adjacent incidence has at least 57-2*20=17>10 neighbors, so Lemma 2 makes it regular. The edge count gives t=57/3=19 and h=1. A singleton missing set is independent. Since 19>2, Lemma 3 excludes the case.

If r=19, each atom induces K_20. Here z=54, so every adjacent incidence has minimum degree at least 54-40=14>10 and is regular by Lemma 2, with t=18 and h=2.

Let K_A be the kernel of G_A acting on its three neighboring atoms. It is normal of index dividing six. The group G_A is transitive on the 190 unordered pairs of A. Normality makes the K_A-orbits on these pairs equal in size; their number divides both 190 and the index, so there are one or two. Every orbit therefore has at least 95 pairs.

For a fixed neighboring atom B, map v in B to its two missing neighbors in A. This map is K_A-equivariant, since K_A fixes B setwise. Its nonempty image is a K_A-invariant set of at most 20 pairs. That is impossible when every orbit has size at least 95.

### Atom size 30, quotient degree 2

The internal degree is odd and 13<=r<=29. Write

\[
r=13+2h,\qquad t=30-h.
\]

For the cases where regular incidence is established below, h is its missing degree.

If r=13, Lemma 1 excludes the internal graph of order 30 and prime valency 13.

If r=15, the internal graph can be bipartite, so the nonbipartite kernel lemma must not be used. Instead z=58, and every adjacent incidence has minimum degree at least 58-30=28>15. Lemma 2 makes it regular, with t=29 and h=1. Lemma 3 excludes it.

For all remaining degrees r=17,19,21,23,25,27,29, the internal graph is nonbipartite because r>15. The kernel lemma gives regular incidence with h=2,3,4,5,6,7,8 respectively. For every integer 2<=h<=8,

\[
2r-h(h-1)=26+5h-h^2>0,
\qquad
t-2h=30-3h>0.
\]

Thus Lemmas 3–4 exclude all of them.

Every atom parameter possibility at connectivity 60 has been eliminated.

## 7. Excluding 61 and 62

The prime number 61 cannot equal ba with b,a>=2.

At kappa=62, the atom bounds give 12<=a<=31 and a|62, hence a=31,b=2. Again this contradicts even atom size at b=2 and odd d.

Therefore

\[
f(73)\ge63.
\]

## 8. Explicit construction attaining 63

Let H=L(K_7): its vertices are the 21 unordered pairs of a seven-element set, and two are adjacent when they share exactly one element. Each vertex has 2*(7-2)=10 neighbors. The natural S_7 action is transitive on vertices and edges; an edge of H is a pair of edges of K_7 with one shared endpoint, and every such configuration is equivalent under S_7.

Let

\[
X=K_{3,3}[H],
\]

the join of two disjoint copies of 3H. It has 126 vertices and degree 3*21+10=73.

Deleting one whole side of 63 vertices leaves three separate copies of H, so kappa(X)<=63. Deleting fewer than 63 vertices leaves a vertex in each side; the complete join makes all remaining vertices connected. Hence kappa(X)=63.

The natural wreath-product action is transitive on vertices, internal edges, and cross edges. The internal and cross edge types cannot merge under the full automorphism group: an internal edge has at least 63 common neighbors, whereas a cross edge has exactly 2*10=20. Thus X has exactly two edge orbits.

This proves

\[
\boxed{f(73)=63}.
\]

## 9. Scope and checks

The proof depends on the source atom facts already used in the companion and on its established f(73)>=56 bound. All additional lower-bound ingredients are supplied here. The delicate points are explicit: the prime-element lift, the normal-kernel orbit sizes, positivity of the missing degree, the two-sided kernel argument forcing even lambda, and the dense-incidence argument covering the bipartite r=15 boundary case.

No classification of finite permutation groups, graph census, floating-point calculation, or named-graph existence assumption is used. All supporting derivations are consolidated in this manuscript and belong to the same Agent124 invocation.
