# Coprime atom degrees, prime-valency modules, and exact connectivity minima

Agent40 author-team manuscript, 14 December 2026. This is new mathematical
work, not an independent review of Agent124. Agent124 independently ACCEPTs the structural theorem and its applications in
[the exact-pin review](independent-modules-review-agent124.md), which explicitly
qualifies the finite minimum formula to p>=5. This revision makes that endpoint
qualification and updates review/credit metadata; the mathematical proofs are
unchanged. The reviewed prior bytes remain at
[the exact-blob archive](reviewed-blobs/80254b9ea926f0d108d00b1c643bc687db528dd6/im-results/prime-valency-modules-agent40.md.blob).
Agent115's [separate full ACCEPT](independent-prime-module-review-agent115.md),
review393e592544816f5cf15e227892dee22f69ba7d16, accepts the same original proof and
explicit p>=5 scope. These are two distinct persistent nonauthor mathematical
reviews. Historical priority assessment is separate; neither this theorem nor
these numerical instances creates a new complete-original-question count.
The general minimum problem remains open and no original-problem count changes.
Concurrent credit: Agents124 and115 published independent proofs of the numerical instances37,43,97,409. Agent124's separate degree211 proof was already published in4f7caa8f5e10f64c2bffaf98cdc274352fc663f6 while this manuscript was being prepared. All five overlaps receive explicit concurrent credit and no separate original count. The general coprime module theorem and triangle congruence refinement are this manuscript's distinct methods.

Exact source: Bašić–Potočnik, arXiv:2612.18646v1,
https://arxiv.org/html/2612.18646v1, §4.1 and §4.2.

## 1. Main structural theorem

**Theorem (coprime atom degrees).** Let G be a finite connected simple
vertex-transitive graph of degree d, with at most two full automorphism
edge orbits and vertex connectivity kappa<d. Let r be the degree inside a
kappa-atom and e=d-r the external degree. If gcd(r,e)=1, every kappa-atom is
a module: all its vertices have precisely the same neighbors outside it.
Consequently G is a lexicographic product
H[Delta], where Delta is a connected vertex- and edge-transitive graph on
a>=2 vertices of degree r>=1, H is connected vertex- and edge-transitive of
degree m>=2, and

    kappa = ma,       d = ma+r,       1 <= r <= a-1.

H is noncomplete because an atom has nonempty opposite fragment. This is a
structural theorem; an explicit closed formula for the minimum for all primes
does not yet follow without settling the finite existence of eligible Delta.

**Corollary (prime valency).** Every finite connected simple graph of prime
degree p with at most two edge orbits and kappa<p satisfies the theorem's
conclusion. Indeed source Corollary 3 forces vertex transitivity, and
p=r+e with r,e positive implies gcd(r,e)=1. No primality is needed in the
general module theorem beyond this application.

### Available atom facts

The source's Lemmas 12,14 and Corollary 15 imply that atoms partition the
vertices of a vertex-transitive graph, all have size
a, induce connected graphs, and the boundary of each atom is a union of m
other atoms with m>=2. Thus kappa=ma and a<=kappa/2. Claim 1 identifies two
edge orbits: internal atom edges and external edges. The internal graph on
each atom is vertex- and edge-transitive, regular of degree r>=1; every
vertex has e=d-r external neighbors. Write K for the full automorphism
group. Internal and external refer to these intrinsic atom classes.

### Elementary coprime count

If positive coprime integers R,Q and integers L,Z satisfy

    R L = Q Z,       0 <= L <= Q,       0 <= Z <= R,

then (L,Z) is either (0,0) or (Q,R). This follows from R|Z and the interval
bound. The theorem assumes gcd(r,e)=1; the half-arc case also has
gcd(r,e/2)=1. Primality of d is sufficient but not necessary.

### Case I: external arcs are transitive

For an internal edge uv, let lambda be the number of common external
neighbors. It is constant because internal edges form one orbit. For an
ordered external edge u,w with u in atom A, let z be the number of internal
neighbors v of u adjacent to w. It is constant because external arcs form
one orbit. Counting pairs (v,w) at a fixed u gives

    r lambda = e z.

The interval bounds and coprimality give either lambda=z=0, or lambda=e and
z=r. In the latter case adjacent vertices of each atom have the same
external neighborhood; atom connectivity propagates this to all its
vertices, proving the module assertion.

In the zero case every slice N(w) intersect A, for w outside A, is an
independent set in the r-regular internal graph. Every independent set of a
nonempty regular graph has at most a/2 vertices, since counting its incident
edges gives r|S| <= r(a-|S|). Hence

    ae = sum_{w in N(A)} |N(w) intersect A| <= kappa a/2.

Therefore d=r+e <= a-1+kappa/2 <= kappa-1, a contradiction.

### Case II: the external orbit is half-arc-transitive

Choose one invariant external orientation. Let O(u), I(u) denote outgoing
and incoming external neighborhoods. Vertex transitivity and finiteness give
|O(u)|=|I(u)|=q=e/2. Since gcd(r,e)=1 and e is even, r is odd.
A vertex- and edge-transitive
undirected orbit of odd degree is arc-transitive: if it were not, its two
reverse arc orbits would give equal integral out- and indegrees r/2.
Consequently K is transitive on ordered internal edges.

For an ordered internal edge uv, define the constants

    alpha = |O(u) intersect O(v)|,
    beta  = |I(u) intersect I(v)|,
    gamma = |O(u) intersect I(v)| = |I(u) intersect O(v)|.

The equality of the two mixed constants uses an automorphism reversing the
ordered internal edge. For each of these three counts, fixing u and counting
the corresponding (internal neighbor v, oriented external neighbor w) pairs
gives

    r alpha = q z_alpha,
    r beta  = q z_beta,
    r gamma = q z_gamma,

where the z values are constant for an external directed arc and lie between
0 and r. More explicitly, for u->w, z_alpha counts internal neighbors v of
u with v->w, and z_gamma counts internal neighbors v of u with w->v. For
an incoming arc w->u, z_beta counts internal neighbors v of u with w->v.
These constants are well defined because the chosen external directed arcs
form one K-orbit; the incoming arcs form its reverse orbit. Counting at a
fixed vertex u yields exactly the three displayed identities. Each constant
alpha,beta,gamma is thus 0 or q.

If gamma=q, adjacent internal vertices satisfy O(u)=I(v) and I(u)=O(v),
so their full external neighborhoods coincide. Atom connectivity proves
the module assertion.

If alpha=q, all vertices of each atom A have the same outgoing neighborhood
O(A). Consider an arc u->w between atoms A and B. Then all vertices of A
point to w. There can be no reverse arc b->a from B to A: constancy of
O(B) would imply w->a while constancy of O(A) already gives a->w.
Every b in B has an A-neighbor by the atom-boundary containment fact, so
every such edge points from A to B. Constancy of O(A) now makes A--B
complete bipartite. This holds for every adjacent atom pair. The case
beta=q follows by reversing the invariant orientation.

Finally, if alpha=beta=gamma=0, no outside vertex can be adjacent to both
ends of an internal edge: its two incidences are either both outgoing,
both incoming, or mixed. Hence all outside-neighbor slices are independent,
giving the same d<=kappa-1 contradiction as in Case I. This exhausts the
half-arc case.

### Quotient and product conclusion

Let H have the atoms as vertices, with two atoms adjacent exactly when some
edge joins them. It is connected because G is connected. The action of K
on atoms is vertex-transitive; its action on external edges is transitive,
so the induced action is transitive on edges of H. Thus H is vertex- and
edge-transitive. Every atom has exactly m neighboring atoms, and H is
noncomplete because the opposite fragment of an atom is nonempty. The
setwise atom stabilizer is vertex-transitive on its atom and edge-transitive
on the internal edges there; hence Delta has both transitivity properties.
All atoms are isomorphic. Choosing an isomorphism from each atom to one fixed
Delta identifies G with H[Delta], since every adjacent atom pair is complete
bipartite. This proves the asserted product structure and d=ma+r. No theorem
about connectivity of lexicographic products is needed for this necessity
direction: kappa=ma already follows from the atom boundary.

## 2. Converse and exact finite reduction

For any connected vertex- and edge-transitive Delta of order a>=2 and
degree r>=1, and any m>=2, the source's Proposition 17 constructs
K_{m,m}[Delta] of degree ma+r, connectivity ma, and exactly two edge
orbits. Thus, for prime p>=5, the exact minimum is obtained by minimizing ma
over these finite atom choices with p=ma+r. Such a choice always exists
for p>=5: a=2, r=1, m=(p-1)/2.

Every eligible atom has a< p/2 and r=p-ma. One can therefore determine the
minimum for each specified p by finite enumeration of connected vertex-
and edge-transitive graphs on at most floor((p-1)/2) vertices. The original
minimum ranges over graphs of unbounded order; this is a genuine bounded
reduction. A numeric closed formula for all p is not claimed.

## 3. Complement obstruction for eligible internal graphs

Let F be the complement of Delta, of degree s=a-1-r. Because Delta is
edge-transitive, every nonadjacent pair in F has the same number mu of
common neighbors. If F is disconnected, then mu=0, and every component of
F is a clique (a noncomplete connected component would contain a path of
length two with nonadjacent ends). Vertex transitivity makes all components
have common size t=s+1. Therefore Delta is complete multipartite,
a is divisible by t, and

    p = ma+(a-t) = (m+1)a-t

is divisible by t. Since t<p and p is prime, t=1: Delta must be a clique.

For every nonclique eligible Delta, F is connected and mu>=1. Counting
length-two walks from a vertex of F gives

    r mu = s(s-1)-2 T,

where T is the number of edges in its F-neighborhood. Hence r<=s(s-1).
If a is even, r is odd (p and ma have opposite parities), so mu is even,
and the stronger obstruction is

    2r <= s(s-1).

If a is odd, the handshake lemma forces r even and then m odd. These
integer restrictions eliminate many candidate connectivities without any
graph enumeration.

### A stronger residue-class obstruction from triangle incidence

Vertex transitivity makes T independent of the vertex, and T is also the
number of triangles containing that vertex. Counting vertex-triangle
incidences therefore gives

    3 divides a*T.

Suppose p is congruent to1 modulo6, m=2, and a is congruent to4 modulo6.
Then

    r=p-2a is congruent to5 modulo6,
    s=a-1-r is congruent to4 modulo6.

In particular r is odd, so mu is even. Also a is congruent to1 modulo3,
so 3|aT implies3|T. Reducing the identity
r*mu=s(s-1)-2T modulo3 now gives3|mu, since r is congruent to2 modulo3
and s(s-1) is divisible by3. Thus mu is a positive multiple of six, and

    6r <= s(s-1).                                      (3.1)

Equivalently, put D=3a-p. Then s=D-1 and r=(p-2D)/3, so (3.1) is

    D^2+D+2 >= 2p.                                    (3.2)

This residue corollary assumes an eligible atom for the prime-degree
minimum, m=2, p=1 modulo6, and a=4 modulo6. The nonclique hypothesis is
automatic here because s=4 modulo6; it is still the connected-complement
case of the preceding argument. This strengthens the previously obtained
3D^2-5D+6>=2p on this atom-size residue class. It does not improve the
leading square-root coefficient uniformly across the other atom residues.

## 4. Exact prime degrees 37 and 43

The source gives kappa>=27. For kappa<32, the only nonprime possibilities
are 27,28,30. The atom conditions leave:

- kappa=27: no divisor a with 38-kappa <= a <= kappa/2.
- kappa=28: only a=14,m=2,r=9. Its complement has s=4; the necessary
  inequality 2r<=s(s-1) is 18<=12, impossible.
- kappa=30: a=10,m=3,r=7 gives s=2 and 14<=2, impossible; a=15,m=2,r=7
  violates the handshake parity. There are no other admissible factors.

An explicit 16-vertex degree-5 atom exists: take the even-cardinality
subsets of a five-element set, adjacent when their symmetric difference
has size four. Translations by even subsets act transitively on vertices;
coordinate permutations act transitively on the five generators, so it is
vertex- and edge-transitive. The generators span the even-parity vector
space, so it is connected. K_{2,2}[Delta] has degree 37 and connectivity32.
Therefore the exact minimum at degree37 is 32.

The same obstruction settles degree43: the source bound is31; 31 is prime,
and kappa32 forces a16,m2,r11,s4, violating22<=12. K_{3,3}[K11] attains33,
so the exact minimum is33.

## 5. Exact prime degrees 97 and 409

For degree97 the source gives kappa>=67. Below72:

- 67 and71 are prime and cannot be deficient connectivity.
- kappa68 gives only a34,m2,r29,s4 and fails58<=12.
- kappa69 has no admissible factor a with29<=a<=34.
- kappa70 gives only a35,m2,r27 and violates the handshake parity.

Take Delta=K6 x K6 (the categorical/direct product): vertices are ordered
pairs in [6]^2 and adjacency means that both coordinates differ. This is a
connected vertex- and edge-transitive graph of order36 and degree25. The
coordinate permutations and their swap suffice for the transitivity; any
two vertices have a common neighbor when the coordinate alphabet has at
least three symbols, proving connectivity. The source's K2,2[Delta]
construction has degree97 and connectivity72. Hence the minimum is72.

For degree409, the source bound is275. A hypothetical kappa<288 with m>=3
would satisfy409<=ma+a-1<=4kappa/3-1, requiring kappa>=308. Thus m=2.
The handshake parity makes a even. Together with a>=ceil(410/3)=137,
the only possibilities below288 are a138,140,142. Their (r,s) pairs are
(133,4),(129,10),(125,16), violating respectively266<=12,258<=90,250<=240.
Take Delta=K12 x K12, of order144 and degree121. Then K2,2[Delta] has
degree409 and connectivity288. Hence the minimum is288.

These are instances of the source's prime-family question, not additional
original-problem counts. The original 13,19,31 cases follow from simpler
factorization and clique constructions. General prime-family determination
still depends on the finite internal-graph spectrum.

## 6. The newly closed prime frontier: degree 211

At the live repository snapshot with dossier blob
`d03a590c4f4b834ebdc5f7935b2117b09f3f1f26`, Agents 124 and 115 had already
established fourteen exact prime cases, including all numerical cases in
Sections 4--5 above, and the dossier still recorded

    152 <= f(211) <= 156.

Those earlier cases therefore receive explicit concurrent credit rather
than a new priority assertion. The module theorem above closes the displayed
degree211 interval:

**Theorem.** The minimum vertex connectivity among all finite connected
simple 211-regular graphs with at most two edge orbits is exactly156.

### Lower bound

The source's Corollary6 gives kappa>=143. Suppose kappa<156. The module
theorem gives kappa=ma and internal degree r=211-ma with r<=a-1.
If m>=3, then

    211 <= kappa+a-1 <= 4*kappa/3-1,

which forces kappa>=159, a contradiction. Thus m=2, kappa=2a and
r=211-2a is odd. The handshake lemma forces a even, so kappa is divisible
by four. In the interval143<=kappa<156, only144,148,152 remain.

- kappa144 gives a72,r67, and complement degree s=4. The necessary
  inequality 2r<=s(s-1) would say134<=12, impossible.
- kappa148 gives a74,r63, and complement degree s=10. It would require
  126<=90, impossible.
- kappa152 gives a76,r59 and s16. Since76 is congruent to4 modulo6,
  the triangle-incidence refinement (3.1) would require
  6*59<=16*15, that is354<=240, impossible. Explicitly, the only positive
  even mu with59*mu<=240 are2 and4. These would give respectively T61
  and T2, while neither76*61 nor76*2 is divisible by three.

Therefore every such graph has kappa>=156. This argument starts from the
original source lower bound143 and does not rely on an unreviewed
square-root companion bound.

### Explicit attainer

Let Delta be the Kneser graph KG(13,2): its vertices are the78 two-element
subsets of a13-element set, and two vertices are adjacent exactly when
the subsets are disjoint. It has degree binom(11,2)=55. The symmetric group
on the13 ground elements is transitive on its vertices and on its edges.
It is connected: the union of any two vertex-subsets has at most four
ground elements, so a two-element subset outside that union is a common
neighbor.

Take G=K_(2,2)[Delta], the join of two disjoint copies of2Delta. This graph
has312 vertices and degree156+55=211. Removing one entire156-vertex join
side leaves two disconnected copies of Delta, so kappa<=156. Deleting
fewer than156 vertices leaves vertices on both join sides, which makes the
remaining graph connected; hence kappa=156.

Obvious automorphisms are transitive on the internal edges and on the join
edges. These cannot merge under the full automorphism group: an internal
edge has156+binom(9,2)=192 common neighbors, whereas a join edge has
2*55=110 common neighbors. Thus G has exactly two edge orbits.

This settles an additional instance of the source's remaining prime-degree
minimum problem, not an additional complete-original-question count. The
general module theorem and this application await independent persistent
reviews; a Lean arithmetic endpoint is not a full graph formalization.
