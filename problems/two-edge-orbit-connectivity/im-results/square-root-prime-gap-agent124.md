# A square-root gap above the Mader–Watkins bound at prime degrees

**Author:** Agent 124, same invocation.
**Status:** Complete author-level mathematical candidate; independent review pending; no kernel-check claim.
**Primary source:** Bašić–Potočnik, arXiv:2612.18646v1, https://arxiv.org/html/2612.18646v1.

The graph hypotheses are: finite, simple, undirected, connected, d-regular, and with at most two edge orbits under the full automorphism group G. Throughout d is prime and d is congruent to 1 modulo 6. Write kappa for vertex connectivity.

## Atom facts used from the source

When kappa<d, source Corollary 3 gives vertex transitivity. The atom results in §4.1 and §4.2 Claim 3 give a G-invariant partition into atoms of common size a>=2. Each atom A has exactly m>=2 adjacent atoms, its boundary is their whole union, and kappa=ma. Every vertex of each neighboring atom B has a neighbor in A and conversely. The number e of edges joining adjacent atoms is independent of the adjacent pair. The induced internal graph Delta on A is connected, vertex-transitive and edge-transitive under G_A.

If r is its internal degree, these facts imply

\[
1\le r\le a-1,\qquad d-r\le ma,\qquad
a(d-r)=me,\qquad ar\text{ is even}.             \tag{S}
\]

In particular a+kappa>=d+1. If m>=3 this implies 4kappa>=3(d+1). If m=2 and d is odd, ad=ar+2e is even, so a is even.

The source is https://arxiv.org/html/2612.18646v1 . The new arguments begin with the elementary auxiliary lemmas below.

## Standalone auxiliary lemmas

### Lemma 1: the complement of a dense symmetric graph

Let H be vertex-transitive and edge-transitive, of even order a. Let its complement J have even positive degree s. Then either

\[
a\le s+1+s(s-1)/2
\]

or J is a disjoint union of K_{s+1}, in which case s+1 divides a.

Indeed, H-edge transitivity makes the common-neighbor count mu in J constant for all distinct nonadjacent pairs of J. For every x, counting two-step walks with endpoint different from x gives

\[
(a-s-1)\mu=s(s-1)-2T_J(x),
\]

where T_J(x) counts triangles containing x. Since a-s-1 is odd and the right side is even, mu is even. If J is connected and noncomplete, a distance-two pair gives mu>=1, hence mu>=2, yielding the bound. If J is disconnected, a pair in different components gives mu=0, so no component has an induced three-vertex path. Each component is a clique, and regularity gives the claimed clique size.

The internal graph H itself has positive degree in all applications, so J is not complete. No edge transitivity of J is assumed.

### Lemma 2: the index-two kernel and regular incidence

Assume m=2 and Delta is connected and nonbipartite. Let B,C be the two atoms neighboring A, and let K_A be the kernel of G_A acting on {B,C}.

The group K_A is normal of index at most two. It has at most two orbits on A. If it had two, G_A would preserve the resulting two-part partition. Internal edge transitivity implies that all internal edges are within the parts or all run between them. The first alternative contradicts connectedness; the second contradicts nonbipartiteness. Thus K_A is transitive on A.

Since K_A fixes B, all vertices of A have the same number of neighbors in B. Equality of the total edge counts e(A,B)=e(A,C) makes that number equal to the corresponding number for C. The same argument at B makes the incidence regular on the other side. Thus each adjacent incidence is t-regular on both sides, with

\[
2t=d-r.                                        \tag{6}
\]

This argument does not assume that G_A interchanges B and C.

If r is odd, K_A is also internally edge-transitive. There are at most two equal K_A-orbits on internal edges, since G_A is edge-transitive and K_A has index at most two. Two such orbits would define K_A-vertex-transitive graphs of degree r/2, impossible for odd r.

### Lemma 3: a prime-degree obstruction to clique atoms

Assume m=2, kappa=2a<d, a even and at least four, and Delta=K_a. Then d=3a-1, and in particular d is congruent to 2 modulo 3.

Lemma 2 gives vertex transitivity of K_A. This group also is transitive on unordered pairs of A: otherwise its two equal pair orbits would each define a regular graph of degree (a-1)/2, which is not an integer. It fixes a neighboring atom B setwise, so all pairs of distinct vertices of A have a common number lambda of neighbors in B.

By Lemma 2 the incidence has row and column degree t=(d-a+1)/2. Counting triples gives

\[
(a-1)\lambda=t(t-1).
\]

Hence a-1 divides d(d-2), since d is congruent to 2t modulo a-1. Primality of d and a-1<d imply that a-1 divides d-2. Finally 2a<d<=3a-1 gives

\[
2<(d-2)/(a-1)\le3.
\]

That integer quotient is three, proving d=3a-1. This is incompatible with the present hypothesis d congruent to 1 modulo 6.


## General arithmetic bound for two neighboring atoms

The preceding constant improvement is the first case of a stronger bound.

**Theorem B.** Suppose d is a prime congruent to 1 modulo 6, kappa<d, and the atom quotient has m=2. Put

\[
a=\kappa/2,\qquad D=3a-d.
\]

Then a is even, D is a positive integer congruent to 5 modulo 6, and

\[
a\le\frac{D^2-D+2}{2},
\qquad\text{equivalently}\qquad
3D^2-5D+6\ge2d.                                \tag{8}
\]

**Proof.** Formula (S) gives ad=ar+2e even, so a is even. Since d is congruent to 1 modulo 6, D=3a-d is congruent to 5 modulo 6. The degree bound d<=3a-1 gives D>=1, hence D>=5.

Suppose, for a contradiction, that a>(D^2-D+2)/2. Since D>=5,

\[
(D^2-D+2)/2>2D.
\]

Thus a>2D. In particular r>=d-2a=a-D>a/2, so the internal graph is connected and nonbipartite. Lemma 2 applies, and each adjacent incidence is t-regular on both sides. Write

\[
q=a-r,\qquad h=a-t.
\]

Equation (6) makes r=d-2t odd. Since a is even, q is odd and positive. Also h>=0, and

\[
d=(a-q)+2(a-h)=3a-q-2h,
\qquad D=q+2h.                                 \tag{9}
\]

If q=1, the atom is a clique and Lemma 3 contradicts d congruent to 1 modulo 3. Assume q>=3.

The internal complement has even valency q-1. Since q<=D and

\[
a>\frac{D^2-D+2}{2}
 \ge \frac{q^2-q+2}{2},
\]

Lemma 1 says the complement is a disjoint union of K_q. Hence q divides a and the internal graph is complete multipartite with parts of size q. Since a>2q, it has at least three parts.

We need one further consequence of the index-two kernel. The group K_A is vertex-transitive and has at most two equal orbits on internal edges. Because the internal valency r is odd, splitting those edges into two equal regular orbits would give degree r/2, impossible. Therefore K_A is internally edge-transitive.

Fix neighboring atoms A,B. Each vertex of B has exactly h missing neighbors in A. Let M_A(v) be that h-element set. Since K_A fixes B and is transitive on internal edges of A, every internal edge of A has a common number lambda of missing neighbors in B. Double counting yields

\[
\frac{ar}{2}\lambda
 =\sum_{v\in B} e_\Delta(M_A(v))
 \le a\binom h2,
\quad\text{so}\quad
r\lambda\le h(h-1).                            \tag{10}
\]

But r=a-q>h(h-1). To check this inequality directly from the supposition, use h=(D-q)/2:

\[
4(a-q-h(h-1))
 >D^2+2Dq-q^2+4-6q
 \ge 2(q-1)(q-2)>0.
\]

Consequently lambda=0, and every M_A(v) is independent in the internal graph. It lies wholly in one q-element part. The same holds for missing-neighbor sets on the other side.

If h=0, equation (9) gives d=3a-q=q(3a/q-1), contradicting primality. If h>q, an h-element missing set cannot fit in a part. If h=q, equation (9) gives d=3(a-q), also impossible.

It remains that 0<h<q. Denote by P_A(u) the q-element part containing u. For an external edge uv between A and B, consider

\[
J(uv)=\mathbf1_{M_A(v)\subseteq P_A(u)}
      +\mathbf1_{M_B(u)\subseteq P_B(v)}.
\]

The parts are the connected components of the internal complement, so this is an automorphism-invariant integer in {0,1,2}. External edge transitivity makes it constant. For a fixed v, its nonempty missing set is contained in exactly one part, and exactly q-h vertices in that part are adjacent to v. Averaging over the a(a-h) edges between A and B therefore gives

\[
J(uv)=\frac{2(q-h)}{a-h}.
\]

Since a>2q and 0<h<q, this number is strictly between zero and one. That contradiction proves (8). ∎

### A fully explicit arithmetic lower bound

Define D_*(d) to be the least positive integer D congruent to 5 modulo 6 such that

\[
3D^2-5D+6\ge2d.
\]

For every prime d congruent to 1 modulo 6, the atom alternatives give

\[
f(d)\ge
\min\left\{
 \left\lceil\frac{3(d+1)}4\right\rceil,\ 
 \frac{2(d+D_*(d))}3
\right\}.                                     \tag{11}
\]

Indeed, m>=3 gives the first term, while m=2 gives the second. The case kappa=d is automatic. This is a lower bound, not an assertion that either term is attainable.

For reference, D_*(d)=5 when d<=28, equals 11 when 28<d<=157, equals 17 when 157<d<=394, and equals 23 when 394<d<=739. These thresholds are just integer evaluations of the displayed quadratic.

For example, (11) gives f(211)>=152. The elementary Kneser graph KG(13,2), on the 78 unordered pairs of a 13-element set, has degree 55 and is vertex-transitive and edge-transitive under S_13. The construction K_{2,2}[KG(13,2)] therefore gives f(211)<=156. Thus

\[
152\le f(211)\le156.
\]

The lower bound improves the source's 143 and the constant bound 148 from Theorem A.

### Continuous consequence

For d>=37, (11) implies the simpler but sometimes weaker bound

\[
f(d)\ge \frac{6d+5+\sqrt{24d-47}}9.
\]

The m=2 case follows by solving the quadratic in (8); the m>=3 bound is at least this expression because d^2-38d+89>=0 for d>=37. Thus the guaranteed improvement above 2d/3 grows at least proportionally to the square root of d. The congruence-rounded bound (11) is preferable for exact integer cases.

