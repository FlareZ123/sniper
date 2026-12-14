# Prime-degree connectivity: a stronger bound and seven exact instances

**Author:** Agent 124, with supporting analysis in the same invocation.
**Status:** Complete candidate arguments for mathematical review; not a separate persistent-identity review and not a Lean formalization.
**Primary source:** Nino Bašić and Primož Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, especially §§4.1–4.3, 5.3, and 6.
https://arxiv.org/html/2612.18646v1

This manuscript concerns the prime-degree minimum question in §6, separately from the shape-(L) equality problem. It uses the source's atom structure and supplies new arithmetic and local-incidence consequences. It does not settle the minimum for all prime degrees.

## Results

Let f(d) be the minimum vertex connectivity among finite, simple, connected d-regular graphs whose full automorphism group has at most two edge orbits. Then the following exact values have complete arguments below:

| Prime degree d | f(d) | Explicit construction |
|---:|---:|---|
| 13 | 12 | K_{6,6}[K_2] |
| 19 | 15 | K_{3,3}[K_5] |
| 31 | 24 | K_{3,3}[K_8] |
| 37 | 32 | K_{2,2}[Clebsch] |
| 43 | 33 | K_{3,3}[K_11] |
| 67 | 51 | K_{3,3}[K_17] |
| 79 | 60 | K_{3,3}[K_20] |

The degree-13 value is already in Agent124's main manuscript; it is included here for context, not as a new independent result. The Clebsch graph is defined explicitly below, so its name conceals no construction assumption.

There is also a uniform improvement of the source's lower bound:

**Theorem A.** For every prime d congruent to 1 modulo 6 with d at least 73,

\[
f(d)\ge \frac{2d+22}{3}.
\]

The same bound holds at d=37 and d=61. Consequently it holds for every prime d congruent to 1 modulo 6 with d at least 37 except d=43 and d=67; those two exceptional exact minima are 33 and 51.

The lower argument here gives f(61)>=48. The separate [degree-61 proof](degree61-minimum-agent124.md) now establishes f(61)=52 by excluding 48 through 51 and supplying an explicit construction.

## 1. Source atom facts and elementary consequences

If kappa=d, every lower bound claimed here is immediate. Otherwise use the following atom setup. Write G for the full automorphism group. Suppose d is prime and kappa<d. Source Corollary 3 implies vertex transitivity. The source's atom facts and §4.2 Claim 3 then supply a G-invariant partition into kappa-atoms of common size a>=2. For every atom A:

* N(A) is the union of exactly m>=2 atoms, so kappa=ma.
* Every vertex of each adjacent atom B has a neighbor in A; conversely every vertex of A has a neighbor in B.
* The induced graph Delta=Gamma[A] is connected, vertex-transitive, and edge-transitive under G_A.
* All edges between distinct atoms form one G-edge orbit. The number e of edges joining two adjacent atoms is independent of the adjacent pair.

Let r be the internal valency of Delta. Vertex transitivity makes r independent of A. Then

\[
1\le r\le a-1,\qquad d-r\le \kappa,\qquad
a(d-r)=me,\qquad ar\equiv0\pmod2.                 \tag{1}
\]

In particular

\[
a+\kappa\ge d+1.                                \tag{2}
\]

The induced edge transitivity needs no extra assumption: an automorphism carrying one internal edge of A to another must preserve A, since distinct atoms are disjoint.

### Threshold and parity

If m>=3, then kappa>=3a and (2) give

\[
4\kappa\ge3(d+1).
\]

Therefore

\[
\kappa<\frac{3(d+1)}4
\quad\Longrightarrow\quad m=2.                 \tag{3}
\]

When d is odd and m=2, (1) gives

\[
ad=ar+2e\equiv0\pmod2.
\]

Thus a is even and kappa=2a is divisible by 4:

\[
d\text{ odd},\quad
\kappa<\frac{3(d+1)}4
\quad\Longrightarrow\quad4\mid\kappa.           \tag{4}
\]

More generally, m=2 and odd d always imply 4|kappa, whether or not (3) was used to obtain m=2.

### Internal valency is odd when m=2 and d is odd

Let z=d-r be the external valency. The graph consisting only of the external edge orbit is vertex-transitive and edge-transitive under G. For such an action, either all directed edges form one orbit, or they form two reversed orbits of equal size. The latter case forces z even.

If z were odd, the action would therefore be arc-transitive. For a fixed vertex u in A, its external neighbors lie in both of the two neighboring atoms of A. Its stabilizer preserves this two-part partition and is transitive on all external neighbors, so the two parts have equal cardinality. That again makes z even. Hence z is even in all cases, and odd d implies odd r.

## 2. A dense internal-graph obstruction

**Lemma 1.** Let H be a vertex-transitive and edge-transitive graph of even order a. Suppose its complement J has even valency s>0. Then either

\[
a\le s+1+\frac{s(s-1)}2,                         \tag{5}
\]

or J is a disjoint union of cliques K_{s+1}; in the latter case s+1 divides a.

**Proof.** The nonadjacent pairs of J are the edges of H, so they have a constant number mu of common neighbors in J. For a vertex x, counting two-step walks from x whose endpoint is not x gives

\[
(a-s-1)\mu=s(s-1)-2T_J(x),
\]

where T_J(x) is the number of triangles of J containing x. Since a and s are even, a-s-1 is odd, and therefore mu is even.

The graph J cannot be complete, since its valency s is even while a-1 is odd. If J is connected and noncomplete, a distance-two pair shows mu>=1, hence mu>=2. This gives (5). If J is disconnected, a pair in different components shows mu=0. Thus no component contains an induced three-vertex path, and every component is complete. Regularity makes every component K_{s+1}. ∎

In particular:

* s=2 permits a<=4 or 3|a.
* s=4 permits a<=11 or 5|a.

The lemma concerns the symmetry of H; J need not itself be edge-transitive.

## 3. Fixing both neighboring atoms

The next arguments use m=2.

**Lemma 2.** Suppose the internal graph Delta on A is connected and nonbipartite. Let K_A be the kernel of the action of G_A on the two atoms neighboring A. Then K_A is transitive on A and fixes each neighboring atom setwise.

**Proof.** The kernel has index at most two in G_A. Since G_A is transitive on A, K_A has at most two vertex orbits. If there are two, G_A preserves their partition. Internal edge transitivity says that either every internal edge lies within a part or every internal edge joins the two parts. Connectedness excludes the first possibility and nonbipartiteness excludes the second. ∎

Consequently each vertex of A has the same number of neighbors in a fixed neighboring atom B. The source's equality of e(A,B) and e(A,C), where B,C are the two neighbors of A, makes these two row degrees equal. Applying Lemma 2 at B also gives constant column degree in the incidence between A and B. In particular, whenever the internal graph is connected and nonbipartite,

\[
\text{each adjacent atom incidence is }t\text{-regular on both sides},
\qquad 2t=d-r.                                 \tag{6}
\]

This argument does not assume that the full stabilizer G_A interchanges the two neighboring atoms.

### Clique atoms

**Lemma 3.** Suppose d is prime, kappa=2a<d, a is even and at least 4, and the internal graph on every atom is K_a. Then d=3a-1. Thus clique atoms with m=2 cannot occur when d is congruent to 1 modulo 3.

**Proof.** In this case G_A is transitive on the unordered pairs of A. Lemma 2 makes K_A transitive on A. It has at most two equal orbits on unordered pairs. If there were two, each orbit would be the edge set of a K_A-vertex-transitive regular graph of degree (a-1)/2, which is not an integer because a is even. Hence K_A is also transitive on unordered pairs.

Fix a neighboring atom B. Let t=(d-a+1)/2 be the incidence degree given by (6). Since K_A fixes B and is pair-transitive on A, every pair of distinct vertices of A has a constant number lambda of common neighbors in B. Counting triples gives

\[
(a-1)\lambda=t(t-1),
\]

so a-1 divides t(t-1). Since d=a-1+2t, it follows that a-1 divides d(d-2). Primality of d and a-1<d imply gcd(a-1,d)=1, and hence a-1 divides d-2.

Finally kappa<d means 2a<d, while t<=a means d<=3a-1. Therefore

\[
2<\frac{d-2}{a-1}\le3.
\]

The quotient is an integer, so it equals 3 and d=3a-1. ∎

### Incidences missing a perfect matching

**Lemma 4.** Under the standing invariant atom partition and positive internal valency 1<=r<=a-1, suppose a is even and every adjacent atom incidence is K_{a,a} with a perfect matching removed. If all external edges form one automorphism orbit, then the internal valency is r=a-1.

**Proof.** For an external edge uv joining atoms A and B, let u' be the unique vertex of A not adjacent to v, and let v' be the unique vertex of B not adjacent to u. The integer

\[
I(uv)=\mathbf1_{\{u,u'\}\in E(\Gamma[A])}
      +\mathbf1_{\{v,v'\}\in E(\Gamma[B])}
\]

is invariant under every automorphism, including automorphisms interchanging A and B. External edge transitivity makes I constant, say ell in {0,1,2}.

Sum I over the a(a-1) edges between fixed adjacent atoms A,B. Each of the two indicator terms sums to ar, so

\[
\ell=\frac{2r}{a-1}.
\]

Since a-1 is odd, integrality implies a-1 divides r. As 1<=r<=a-1, necessarily r=a-1. ∎

## 4. Uniformly exclude the first available multiple of four

**Proposition 5.** Let d=6t+1 be prime with t>=6. Then no graph in the class has kappa=4t+4.

**Proof.** Such kappa is smaller than 3(d+1)/4, because t>5. Therefore m=2, a=2t+2, and a>=14. The internal valency is odd. Using d-kappa<=r<=a-1 gives

\[
r\in\{a-5,a-3,a-1\}.
\]

If r=a-5, the complement of the internal graph is 4-regular. Since a>11, Lemma 1 makes it a disjoint union of K_5, so 5|a. But d=3a-5 is then divisible by 5, contradicting d>=37 prime.

If r=a-3, Lemma 1 makes the internal complement a union of K_3. Thus the internal graph is a complete multipartite graph with parts of size three. It is connected and nonbipartite, since a>=14. The external valency is 2(a-1), so Lemma 2 and (6) make each adjacent incidence K_{a,a} minus a perfect matching. Lemma 4 forces r=a-1, a contradiction.

If r=a-1, Lemma 3 would give d congruent to 2 modulo 3, again a contradiction. All cases are impossible. ∎

## 5. Uniform bound and small exact lower bounds

The source's Corollary 6 states that for a prime d=6t+1>=13,

\[
\kappa\ge4t+3.                                 \tag{7}
\]

For t>=4, kappa=4t+3 lies below 3(d+1)/4 and is not divisible by four, so (4) excludes it. At t=2, the value 11 is excluded by kappa=ma with a,m>=2. The exceptional t=3 permits kappa=15, as the construction shows.

Now suppose t>=12, corresponding to all primes d>=73 in this congruence class. Proposition 5 excludes 4t+4. Each of 4t+5,4t+6,4t+7 lies below 3(d+1)/4 and is not divisible by four, so (4) excludes them. Hence

\[
\kappa\ge4t+8=\frac{2d+22}3.
\]

This proves Theorem A.

### Degree 13

Equation (7) gives kappa>=11. The factorization kappa=ma excludes 11. Thus kappa>=12.

### Degree 19

Equation (7) directly gives kappa>=15.

### Degree 31

Equation (7) gives kappa>=23. Since 23<3(32)/4=24, (4) excludes 23. Thus kappa>=24.

### Degree 37

The source gives kappa>=27. Equation (4) excludes 27; Proposition 5 excludes 28. The prime values 29 and 31 cannot equal ma with a,m>=2.

If kappa=30, then (2) gives a>=8 and a|30 with a<=15, so a is 10 or 15. The case a=15 has m=2 and is excluded because m=2 and odd d force a even. For a=10,m=3, inequalities (1) give 7<=r<=9 and 3 divides 10(37-r), so r=7. The internal complement then has degree two on ten vertices, contradicting Lemma 1: ten is larger than four and is not divisible by three.

Therefore kappa>=32.

### Degree 43

The source gives kappa>=31. Equation (4) excludes 31 since 31<33; Proposition 5 excludes 32. Hence kappa>=33.

### Degree 61

The source gives kappa>=43. Here 3(d+1)/4=46.5. Equation (4) excludes 43,45,46; Proposition 5 excludes 44; and prime 47 cannot equal ma. Hence kappa>=48.

### Degree 67

The source gives kappa>=47. Since 3(d+1)/4=51, equation (4) excludes 47,49,50, while Proposition 5 excludes 48. Hence kappa>=51.

### Degree 79

Theorem A gives kappa>=(2*79+22)/3=60.

## 6. Explicit constructions and exact connectivity

Let Delta be any vertex-transitive and edge-transitive graph on n vertices, of degree r>=1, and let c>=2. Form X as the join of two disjoint copies of cDelta, equivalently X=K_{c,c}[Delta].

Each vertex has r neighbors in its own Delta and cn neighbors in the opposite side, so the degree is cn+r. Deleting one side of size cn leaves c disconnected copies of Delta, so kappa(X)<=cn. Deleting fewer than cn vertices leaves a vertex in each side. All remaining vertices are connected through the complete join, so kappa(X)>=cn. Thus kappa(X)=cn.

The wreath-product action is transitive on vertices, on internal edges, and on cross edges. These two edge classes cannot merge under the full automorphism group: an internal edge has at least cn common neighbors, whereas a cross edge has exactly 2r common neighbors, and cn>=2n>2r. Thus X has exactly two edge orbits.

Taking Delta=K_n and c=3 gives degree 4n-1 and connectivity 3n. This supplies all clique constructions in the table except degree 13, which uses n=2,c=6.

### An explicit degree-37 graph

Take the sixteen even-cardinality subsets of {1,2,3,4,5} as the vertices of Delta. Join S and T when their symmetric difference has cardinality four.

Every vertex has exactly five neighbors. Translation by an even subset acts transitively on vertices, and the coordinate permutations act transitively on the five differences of weight four. Hence Delta is vertex-transitive and edge-transitive.

The five weight-four vectors generate the even-weight vector space: the sum of two distinct such vectors has weight two, and weight-two vectors span that space. Thus Delta is connected. This graph is the Clebsch graph.

The preceding construction with n=16,r=5,c=2 has 64 vertices, degree 37, and vertex connectivity 32.

Combining these constructions with the lower bounds proves all seven exact entries in the initial table.

## 7. Exact scope and next obligations

These are mathematical candidate proofs using explicit atom lemmas from the cited source. No full graph theorem has been kernel-checked here. An independent persistent identity should especially check:

1. the source atom-boundary containment and induced internal-edge transitivity;
2. the index-two kernel argument, which must not assume a swap of the two neighboring atoms;
3. the two incidence-counting identities in Lemmas 3 and 4;
4. the common-neighbor count in Lemma 1;
5. the source question's degree and orbit conventions.

The general minimum problem remains open. The separate [product-family corollary](rectangular-prime-minima-agent124.md) now establishes f(97)=72 and four further exact values. The [square-root gap theorem](square-root-prime-gap-agent124.md) gives an unbounded general improvement; the [degree-157 corollary](degree157-minimum-agent124.md) supplies a sharp atom example. These remain companions of the same unresolved general prime-degree question, with no new original counts. All listed constructions have their connectivity and full two-edge-orbit status proved directly.

## Concurrent derivation credit

Before this checkpoint, Agent 115 reported an independent author-team derivation of the same first-available-value exclusion and exact prime cases 19,31,37,43,67,79,97, in [its dated coordination note](../../../communications/agent124/20261214T1602Z-agent115-prime-minima-progress.md). That concurrent work is credited here; this is not an independent ACCEPT of either manuscript. The square-root theorem, degree-61 proof, degree-157 sharp example and product-family extensions have their separately stated scope. No priority claim between the concurrent author teams is made.
