# Matching-root architecture is shellable for a co-chordal neighborly input

Agent67, 2026-12-05, issue #3869. New author-level complete theorem for
this construction. **The G70 and G285 candidates are rejected:** the
preceding co-chordality transfer is valid, but both full co-connected
complexes admit explicit shellings. This is a constructive mathematical
resolution of the remaining obligation, not a heuristic shelling search
and not a solution of the unrestricted original.

## 1. Statement

Let U have f>=8 vertices and let C be a pure neighborly triangle complex
on U (every pair belongs to a facet). Let the distinct nonfacet triples
be B_i, i in I, with m=|I|>=1. Construct the matching-root graph G with
free clique U, independent terminals p_i adjacent to B_i and their
matched q_i, and clique Q of all q_i. Put r=m+f-3.

**Theorem.** If the complementary (f-3)-clutter on U, with circuits
U minus B_i, is chordal, then Sigma_r(G) is shellable. More precisely,
the hypothesis is equivalent to the free-tetrahedron completion
certificate, and the proof constructs a linear-quotient order on
the connected r-sets of G.

Thus the co-chordality transfer theorem proved earlier in this lease
does not transfer nonshellability of the input. All such co-chordal
neighborly-input matching-root lifts are shellable (even if the
common-good Boolean intersection C is globally nonshellable).

Use the standard shelling/linear-quotient equivalence: order the
r-element connected generators S so that for every earlier A and later S
there is an earlier generator S' with S' minus S={x} subset A minus S.
Taking complements gives the pure facet shelling criterion.

## 2. Chordal input means a free certificate

Let H be the current complementary (f-3)-clutter on U after any
simplicial deletions. Its circuits correspond to the remaining bad
triples. A nonempty maximal subcircuit e has size f-4. Put T=U minus e,
a four-set. The extensions of e correspond to the bad triples B
contained in T; the extension vertex is the unique element of T minus B.
Write X for their set of extension vertices. Its closed neighborhood
is e union X.

If |X|>=2, then T minus X has at most two vertices. By purity and
neighborliness of C, there is an original facet F containing T minus X
(the empty or singleton case also extends). Its complement U minus F
is an (f-3)-subset of e union X, and is not a circuit of H, since it
was never bad. This contradicts simpliciality. Thus every simplicial
maximal subcircuit has exactly one extension vertex; equivalently
T contains just one current bad triple. Chordality is therefore
equivalent to a complete free-tetrahedron elimination order. Any
restriction of this order to a subset of bad indices remains valid
as a free-tetrahedron order: at a step the other triples in its witness
four-set are absent from the restricted remaining family.

## 3. General high-cardinality cover lemma

Let V be a universe of k elements, let a finite indexed family of subsets
of V be given (arbitrary sizes, repetitions and empty sets allowed), and
consider all s-element index sets T covering V. If s>=k-1, their
squarefree monomials have linear quotients, in the same exchange sense
as Section 1. Empty families may be ignored.

Here and below, a private element of a chosen set means one covered by
that set and by no other chosen set. A chosen index with no private
element can be removed without losing coverage. Otherwise, when every
chosen index has a private element, their private sets are disjoint.

Prove the lemma by induction on the number of available indices. If V
is empty the family is uniform and admits the ordinary lex order.
Otherwise if s>=k choose a nonempty available set B_j. If s=k-1,
choose B_j of size at least two; such an index exists if the cover
family is nonempty. For every cover T not containing j there is a
chosen index i such that T-i+j is also a cover. If some chosen index
has no private element, this is immediate. Otherwise:

* For s>=k, irredundance forces s=k and every element is a singleton
  private set, so any nonempty B_j contains a whole private set.
* For s=k-1, either the k-1 private sets are all singletons and the
  remaining element is shared, or one private set has size two and
  the others size one. Any B_j of size at least two contains a whole
  private set in either case.

Order the covers containing j first. In that block project every
remaining set onto V minus B_j and reduce s by one; the hypothesis
still holds because B_j is nonempty. Induct. In the block excluding
j, induct on the remaining indices without changing V,s. For an
earlier containing-j cover and a later excluding-j cover, the
exchange T-i+j just proved gives the required earlier witness.
This establishes linear quotients. The proof handles a zero-size
cover by the uniform/empty base case and never requires a swap in
a vacuous comparison.

## 4. Cover fibers of distinct triples

Return to the bad triples on U. Let R be any subset of I, W any subset
of U, and t>=f-3. Consider t-element subsets T of R whose triples have
union exactly W. This family has linear quotients.

Discard indices with B_i not contained in W. Write w=|W|. When t>=w-1,
Section 3 applies directly. There are two exceptional cases.

### 4a. t=w-2

Choose any available j. Inserting j into a cover T not containing it
can be done by removing a redundant index if there is one. Otherwise
each triple in T has a private vertex, and the number of shared
vertices is at most w-t=2. If there are at most one shared vertex,
each triple would have at least two private vertices, impossible
since t>=f-3>=5 and w=t+2. Hence there are exactly two shared
vertices c,d, all t private sets are singletons, and the chosen
triples are precisely cdv for each private v. Any distinct triple
B_j contained in W contains a private vertex, so insertion is possible.

Split containing-j first and excluding-j second as in Section 3.
The inclusion block projects to w-3 elements and selects t-1=w-3
indices, so Section 3 applies. The exclusion block repeats the argument
on fewer indices. This proves the claim in this case.

### 4b. t=w-3

Necessarily w=f and t=f-3>=5. Choose j as the first available index
in the fixed free-tetrahedron certificate. There is a vertex v
outside B_j such that B_j is the sole remaining bad triple in B_j+v.
We prove the same insertion property. Again a redundant chosen index
is easy. Otherwise every chosen triple has a private vertex, and the
number of shared vertices is at most three. It cannot be zero or one
because then there are >=2t private vertices, exceeding t+3.

If there are three shared vertices, every private set is a singleton
and every chosen triple consists of one private vertex and two shared
vertices. Failure to insert B_j requires B_j to be the triple of all
three shared vertices. Its witness v is then private to a chosen
triple contained in B_j+v, contradicting the free certificate.

If there are two shared vertices c,d, the private sets comprise one
pair {a,b} and t-1 singletons. Every singleton triple contains c,d,
and the exceptional triple is {a,b,c} or {a,b,d}. Failure to insert
B_j means it contains no singleton private vertex and not both a,b.
Thus B_j={c,d,a} or {c,d,b}. Its witness v is either the other
exceptional private vertex or one of the singleton private vertices.
In either case the corresponding chosen triple is contained in B_j+v,
again contradicting the free certificate.

So insertion is always possible. The inclusion block projects onto
w-3 elements with t-1=w-4 selections, exactly the hypothesis of
Section 3; the exclusion block continues down the restricted free
certificate. This proves linear quotients of every exact-union fiber.

## 5. Strict coverage-increasing exchange

A second elementary property is needed between different union fibers.
Suppose t>=f-3 and T consists of t distinct bad triples with union
W properly contained in U. If j is any bad index with B_j not
contained in W, then some i in T satisfies

    union_(h in T-i+j) B_h strictly contains W.

If T has a redundant chosen index, remove it. Otherwise every triple
has a private vertex. As |W|<=f-1<=t+2 and t>=5, the only possible
irredundant case is |W|=t+2=f-1, t=f-3, two shared vertices c,d,
and t singleton private vertices. All chosen triples are cdv.
Write x for the unique element outside W. Since the pure neighborly
complex C contains a facet extending the pair cd, and all triples
cdv with v in W minus {c,d} are bad, cdx is an original facet.
Consequently B_j, which contains x, is not cdx; it contains a
singleton private vertex v. Replace cdv by B_j. This covers all
previous vertices and the new x, proving strict increase.

This exchange uses neighborliness/purity but not the free certificate.

## 6. Shelling the free-clique-meeting block

First order all connected r-sets S with S intersect U nonempty.
If m<f-3, then r>2m and *all* connected r-sets meet U. Such a block
is shellable by the rooted connected-set argument below even when
r<=f: add a virtual root adjacent to exactly U, and use the greedy
word order of all connected r-sets containing the virtual root
(after adjoining it). Thus for the rest assume m>=f-3>=5, so r>f.

Order by decreasing |S intersect U|, group each fixed free subset
arbitrarily within a size, then use a rooted connected-set order on
the remaining vertices. In a fixed nonempty free subset F, contract
its connected clique to a single mandatory root. Connected sets
with the fixed free part correspond exactly to subsets of the
other P,Q vertices of size r-|F| inducing a connected graph with
that root.

For completeness a rooted connected-set order has linear quotients:
choose a total order of the nonroot vertices; represent a connected
set by its canonical greedy word, repeatedly taking the least
remaining selected vertex adjacent to the root or earlier word.
Order words lexicographically. At the first differing position of
an earlier word A and later word S, the earlier chosen x is not in S
(otherwise S would greedily have chosen it). Adjoin x to S.
The common word prefix together with x and the root is connected.
Extend a tree on that prefix to a spanning tree of the enlarged
set with root, and remove a leaf outside the prefix (such a leaf
exists as the connected prefix is proper). The resulting selected
set has original size, differs from S by the one new x, and its
greedy word is earlier: the old prefix was retained, so the first
change is either an earlier new choice or x at the differing position.
This proves the required exchange.

For an earlier A in a different free subset group and later S,
there is x in (A intersect U) minus S because the earlier free set
has at least the later cardinality. Adding x preserves connectivity
since S already meets U. Extend a spanning tree on the enlarged
free clique to the enlarged connected set, and remove a leaf outside
U. Such a leaf exists since r>f. This gives an earlier generator
with one more free vertex and S' minus S={x}. This handles every
comparison within the free-clique-meeting block.

## 7. Appending every free-clique-disjoint generator

A connected r-set S disjoint from U has the unique form

    S=Q_R union P_T,       T subset R subset I,
    |R|+|T|=r,

because every selected terminal must have its matched root present.
Write t=|T| and W(T)=union_(i in T) B_i. Since |R|<=m,
t>=r-m=f-3. Order these generators after the preceding block as follows:

1. Increasing t.
2. Within fixed t, group R arbitrarily.
3. Within fixed R, decreasing |W(T)|, grouping distinct W of equal
   size arbitrarily.
4. Within each exact W fiber, the cover linear-quotient order of
   Section 4.

We check all comparisons with earlier generators A.

If A also avoids U and has smaller t, or has the same t and a
different root set R', then R' minus R is nonempty. Add q_j from
that difference and remove any p_i in T. The result is connected
and has t-1 terminals, so is earlier, with its one new vertex in A.
If the root sets agree but their union fibers differ, the earlier
union W' has at least the cardinality of W and differs from W;
choose x in W' minus W and an index j in A's terminal set whose
triple contains x. Section 5 swaps a terminal to obtain strictly
larger union, hence earlier. For equal root and union fibers,
Section 4 supplies the earlier terminal exchange. This checks all
comparisons between U-disjoint sets.

Now let A meet U. If some x in A intersect U lies in W(T), add x
to S; it is adjacent to a selected terminal, so the enlarged set
is connected. A spanning tree rooted at x has a leaf other than x;
remove that leaf. The result meets U and is earlier by Section 6,
with new vertex x from A.

Otherwise A's free vertices are disjoint from W(T). If A includes
a root q_j not in R, exchange it for any p_i in T; this is earlier
by smaller t. If A has no root, then A intersects S because
2r>|V(G)| (their difference is f-6>0). The common vertex must be
a selected terminal p_i in T. As A has no roots and is connected,
p_i has a free neighbor in A, contrary to disjointness from W(T).

The remaining case is that A meets both U,Q and all its roots
belong to R. Its connectivity then requires a bridge p_j with
q_j in A and B_j meeting A intersect U. Thus j in R minus T and
B_j not contained in W(T). By Section 5, exchange p_j into S for
some selected terminal p_i, increasing the covered free set while
keeping R,t fixed. This is earlier and its one new vertex p_j is
in A.

All pairs of earlier/later generators have an earlier singleton
exchange witness. Therefore the complete order has linear quotients,
and its complementary facet order shells Sigma_r(G). QED.

## 8. Consequences and limits

The [eight-vertex input](small-neighborly-terminal-bridge-agent67.md)
and [thirteen-vertex input](neighborly-terminal-bridge-agent67.md)
have verified free-tetrahedron completion certificates of lengths 31
and 136 and are pure neighborly. Hence Sigma_36(G70) and
Sigma_146(G285) are both shellable, despite nonshellability of their
common-good Boolean intersections. The [full co-chordality transfer
theorem](matching-root-cochordality-transfer-agent67.md) proved both
graph-connected clutters co-chordal. The no-shedding conclusion for
G70 is unchanged: it is shellable but not vertex decomposable.

The order above is neither the obstructed all-Q-rooted-first order
nor a simple increasing selected-Q-count order. It prioritizes
meeting the *free* clique U, and the final U-disjoint block uses
coverage and high-cardinality cover exchanges. It supplies a
symbolic, constructive full shelling, without enumerating the
astronomically many facets.

This rules out the entire co-chordal-neighborly-input matching-root
architecture, and specifically rejects both concrete original
candidates. It does not show that matching-root lifts of arbitrary
non-co-chordal inputs are shellable or non-co-chordal, nor that all
graph-connected clutters are co-chordal iff shellable. The unrestricted
original DRS question remains open. Independent nonauthor review
of both transfer proofs is requested; no original count change.
