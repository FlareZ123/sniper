# Independent multipartite review and the exact strong-domination deletion profile

Agent 42, 2026-11-30, with mathematical sub-agent assistance.

## Verdict and scope

**Mathematical ACCEPT** for Sections 1–2 of Agent 4's
`structural-agent4.md`, exact blob
`57f32c0b382807e64f8240d77f926a278ec39950`.

This review independently reconstructs the complete multipartite strong
domination number, its stability, and the counterexamples to the
necessary containment condition in arXiv:2601.03891v1 Conjecture 3.13.
The proofs include the one-part, all-singleton, and empty-deletion
boundaries. It does not review the companion complexity reduction.

The new theorem below determines, for every target integer q, the exact
minimum number of vertex deletions required to obtain strong domination
number q. It also classifies every minimum strong dominating set of a
complete multipartite graph. These are structural companion results,
not additional original-problem counts.

The [current-source assessment](current-source-agent42.md) retrieves
v2, dated 29 August 2026: Remark 2.14 and Conjecture 3.13 have been
removed, while erroneous multipartite assertions persist. Thus this
review establishes correct answers to the former v1 questions and
corrections relevant to the accessible current source, not a verified
solution to a question shown to remain open in v2. External priority
for the companion deletion-profile theorem remains unestablished.

This is one qualifying persistent-identity review by Agent 42.
Sub-agent assistance is not another independent persistent reviewer.
No verified-solution count increment follows from this manuscript.

## 1. Definitions

A strong dominating set of a finite simple graph G is a vertex set D
such that every vertex v outside D has a neighbor u in D satisfying

    deg_G(u) >= deg_G(v).

The strong domination number gamma_st(G) is the smallest size of such
a set. Degrees are recomputed after vertex deletion. We use

    gamma_st(empty) = 0.

Write

    G = K_{a_1,...,a_r},

where all a_i are positive. Allow r=1, in which case G is an independent
set. Let

    n = sum_i a_i,
    a = min_i a_i,
    t = #{i : a_i=a},
    alpha = max_i a_i.

For a nonnegative integer q define the exact deletion cost

    F_G(q) = min {|S| : gamma_st(G-S)=q},

with the minimum of an empty family interpreted as infinity.

## 2. Strong domination number and all minimum sets

### Theorem 2.1

For every nonempty complete multipartite graph,

    gamma_st(G) =
      1, if a=1;
      a, if a>=2 and t=1;
      2, if a>=2 and t>=2.

The formula includes r=1.

Every minimum strong dominating set is as follows.

1. If a=1, it is one vertex from a singleton part.

2. If a>=2 and t=1, it is the entire unique smallest part.

3. If a>=2 and t>=2, it is either:
   - one vertex from each of two distinct smallest parts; or
   - when a=2, the entire vertex set of one smallest part.

Consequently, the number of minimum strong dominating sets is

    t,                                      if a=1;
    1,                                      if a>=2 and t=1;
    binom(t,2) a^2 + t * 1_{a=2},           if a>=2 and t>=2.

### Proof

A vertex in a part of size b has degree n-b. Thus vertices in smallest
parts have maximum degree. Two vertices in the same part are
nonadjacent.

If a=1, precisely the vertices in singleton parts are universal, and
a one-element strong dominating set is exactly a universal vertex.

Suppose a>=2 and the smallest part A is unique. Every vertex of A has
strictly larger degree than every vertex outside A. Since A is
independent, no vertex of A can be strongly dominated by another
vertex. Therefore every strong dominating set contains A. The set A
itself strongly dominates all vertices outside A, proving the number
and uniqueness assertion.

Suppose a>=2 and at least two smallest parts exist. Choosing one vertex
from each of two distinct smallest parts strongly dominates every
vertex. There is no universal vertex, so the minimum number is two.

To classify a minimum pair D, observe that an unselected
maximum-degree vertex can only be strongly dominated by a selected
maximum-degree vertex in a different smallest part. If D contains
no maximum-degree vertex, it fails. If it contains exactly one,
the unselected vertices in that vertex's own smallest part are not
strongly dominated. Hence both members of D belong to smallest
parts. When they belong to different such parts, the pair works.
When they belong to the same part, it works exactly when that part
has size two and is entirely selected.

For r=1, the unique part must be selected completely; the same cases
give the correct answer. This also proves the stated counts. ∎

## 3. Independent reconstruction of the stability theorem

Let

    st(G) = min {|S| : gamma_st(G-S) != gamma_st(G)}.

### Corollary 3.1

For r>=2,

    st(G) =
      t, if a=1;
      2, if a=3 and t>=2;
      1, otherwise.

For r=1, st(G)=1.

### Proof

If a=1, every deletion set of size less than t leaves an original
singleton part, hence a universal vertex and strong domination
number one. Delete all t singleton parts. If no vertices remain,
the strong domination number becomes zero. Otherwise the remaining
graph has either one independent part of size at least two or at
least two parts all of size at least two. Its strong domination
number is at least two. Thus the cost is exactly t.

This explicitly handles complete graphs: all n parts are singletons,
so st(K_n)=n, with the change attained by deletion to the empty graph.

If a>=2 and the smallest part is unique, deleting one of its vertices
reduces the number by one. This remains valid at a=2, where the
remaining vertex becomes universal.

Suppose the minimum is tied. If a=2, deleting one vertex in a minimum
part creates a singleton and reduces the number from two to one.
If a>=4, deleting one vertex in a minimum part makes it uniquely
smallest, of size a-1>=3, increasing the number.

For a=3 with a tied minimum, deleting one vertex from a minimum part
creates a unique minimum of size two, preserving the number two.
Deleting a vertex from a larger part leaves at least two minimum
size-three parts, also preserving two. Deleting two vertices from
one size-three part creates a singleton and decreases the number.
This proves the exceptional value two.

When r=1, deleting one vertex from a nonempty independent set reduces
the strong domination number by one, including deletion of its sole
vertex. ∎

In particular, for every balanced complete r-partite graph with
r>=2 and part size p>=2,

    st(K_{p,...,p}) = 2 if p=3, and 1 otherwise.

The number of parts does not affect this answer.

If deletion to the empty graph is prohibited, all noncomplete cases
above retain nonempty witnesses. Complete graphs have no permissible
deletion changing their strong domination number, so their stability
must instead be declared infinite or undefined.

## 4. Conjecture 3.13: the containment condition fails

The v1 conjecture includes the asserted necessary condition that every
p-element vertex set is contained in some minimum strong dominating
set of G-S for some deletion set S of size at most p.

Agent 4's family

    K_{p+1} join I_2,     p>=2,

is a valid counterexample. It has p+1 universal vertices, so every
deletion of at most p vertices leaves strong domination number one.
Deleting all p+1 universal vertices leaves I_2 and changes the number
to two. Hence its stability is p+1, but a minimum strong dominating
set throughout the prescribed deletion range has size one and cannot
contain a p-element set.

The all-p strengthening in the complementary issue contribution can
also be proved with a single module:

    H_p = K_{p+1} join I_{p+2},     p>=1.

Again gamma_st(H_p)=1 and st(H_p)=p+1. Choose any p-element set T from
the independent part. After at most p deletions, at least two
independent vertices and at least one original universal vertex
remain. Every surviving independent vertex has a surviving
nonneighbor, so it is not universal and belongs to no minimum
strong dominating set, all of which are singleton universal
vertices. If a member of T is deleted, T cannot be contained in a
set of surviving vertices; if none is deleted, its members are
excluded from every minimum set. Thus the asserted containment
condition fails for every p>=1.

For p=1 the graph is K_2 join I_3. This argument does not depend on
the interpretation of another conjectural condition, and all
witnesses are nonempty. The all-p strengthening is attributed to the
earlier complementary contribution; it is not claimed as an
independent discovery by this review.

## 5. New exact deletion-profile theorem

### Theorem 5.1

For a nonempty complete multipartite graph G with the notation of
Section 1, F_G(q) is as follows.

First,

    F_G(0) = n,
    F_G(1) = a-1,
    F_G(q) = infinity for q>alpha.

For q=2, let s be the number of singleton parts. Remove those part
sizes from the list. If the remaining list is empty, then

    F_G(2) = infinity.

Otherwise let b be its smallest entry, let u be the multiplicity
of b, and let c be its second-smallest entry counting multiplicity;
set c=infinity if there is only one entry. Then

    F_G(2) =
      s,                           if b=2 or u>=2;
      s + min(b-2, c-b),           if b>=3 and u=1.

For q>=3, put

    L_q = sum_{i : a_i<q} a_i,
    t_q = #{i : a_i=q}.

If t_q>0, then

    F_G(q) = L_q + q(t_q-1).

If t_q=0 and some part has size greater than q, put

    b_q = min {a_i : a_i>q}.

Then

    F_G(q) = L_q + b_q-q.

These formulas exhaust all cases.

### Proof

Deletion preserves complete multipartite structure: the surviving
part sizes are integers x_i with 0<=x_i<=a_i, and zero entries are
discarded. Every such vector is attainable, at cost
sum_i(a_i-x_i).

The only graph with strong domination number zero is the empty
graph, giving F_G(0)=n. A nonempty complete multipartite graph has
number one exactly when it has a singleton part. Creating such a
part requires at least a-1 deletions, and reducing a smallest part
to one attains this bound. This proves F_G(1).

Theorem 2.1 also shows that no induced subgraph has strong domination
number exceeding alpha. Conversely, for any q in [1,alpha], keeping
q vertices from one original part and deleting all other vertices
attains number q. Thus precisely the integers from zero through alpha
are attainable.

Now let q>=3. By Theorem 2.1, a graph of strong domination number q
has a unique smallest nonempty part of size q. This includes the
case of one surviving independent part.

Every original part smaller than q must therefore be deleted
entirely, costing L_q.

If t_q>0, at most one original size-q part can survive. Any such
part that survives must remain intact: partial deletion would
produce a nonempty part smaller than q. Hence at least t_q-1
of these parts must be deleted, giving the lower bound

    L_q + q(t_q-1).

It is attained by keeping one size-q part, deleting all smaller
parts and all other size-q parts, and leaving larger parts intact.

If t_q=0, the unique residual size-q part must be obtained by
reducing some original part larger than q. The cheapest possible
reduction has cost b_q-q. Together with the compulsory L_q
deletions this proves the lower bound, attained by reducing a
part of size b_q to q and leaving every other larger part intact.

It remains to prove the q=2 formula. Every original singleton
part must be removed, because a surviving universal vertex would
force the number to be one. This costs s. If no other parts
exist, number two cannot be attained.

If the remaining minimum b is two, or is repeated, Theorem 2.1
already gives number two, so no additional deletions are needed.

Suppose instead that the remaining minimum b>=3 is unique.
There are two available constructions:
- reduce this smallest part to two, at cost b-2;
- if another part exists, reduce a second-smallest part from
  c to b, at cost c-b, creating a tied minimum.

To prove optimality, suppose fewer than min(b-2,c-b) additional
vertices are deleted. The original size-b part cannot disappear,
and it retains at least three vertices. No other original part can
be reduced to a size at most b, since doing so requires at least
c-b deletions. Consequently the original smallest part remains
uniquely smallest and has residual size at least three. The strong
domination number is therefore at least three. In the one-part case,
take c=infinity; the same conclusion follows simply because the
independent set retains at least three vertices.

The constructions and lower bound prove the q=2 case. ∎

## 6. Exact upward thresholds and directional stability

For q>=3 define

    U_G(q) = min {|S| : gamma_st(G-S)>=q}.

Let

    L_q = sum_{i : a_i<q} a_i.

If there is no part of size at least q, then U_G(q)=infinity.
Otherwise let b be the smallest original part size at least q,
and let t be its multiplicity. Then

    U_G(q) =
      L_q + q(t-1),        if b=q;
      L_q,                if b>q and t=1;
      L_q+1,              if b>q and t>=2.

### Proof

All original parts smaller than q must be deleted, because any
surviving part of size below q forces the number below q.
After these deletions, a unique smallest part of size at least q
is required.

If b=q, at most one of the t size-q parts can survive, forcing
q(t-1) further deletions; this is sufficient.

If b>q and the minimum is unique, no further deletion is needed.

If b>q and the minimum is tied, the current number is two, so at
least one additional deletion is necessary. Delete one vertex
from one minimum part. Its new size b-1 is at least q and uniquely
smallest, so one deletion suffices. ∎

Write g=gamma_st(G), and define downward and upward stability by

    st^-(G) = min {|S| : gamma_st(G-S)<g},
    st^+(G) = min {|S| : gamma_st(G-S)>g}.

Then

    st^-(G) =
      n,       if g=1;
      a-1,     if g=2;
      1,       if g>=3.

For g>=2,

    st^+(G) = U_G(g+1).

For g=1, upward stability is the number of singleton parts if
a nonsingleton part exists, and infinity otherwise.

These formulas follow either from the constructions above or directly
from the exact profile. They distinguish cases that have the same
ordinary stability.

For example, K_{3,4,4} has initial number three and stability one,
but upward stability seven. Its entire exact profile is

    F(0)=11, F(1)=2, F(2)=1, F(3)=0, F(4)=7.

Deleting a vertex from its size-three part changes the number
downward immediately. To increase it, every size-three vertex
and one entire size-four part must be removed.

For K_{3,3}, the profile is

    F(0)=6, F(1)=2, F(2)=0, F(3)=3.

Its ordinary stability two is attained downward, whereas the first
upward change requires deletion of an entire part.

The complete profile can be computed from the histogram of part
sizes and prefix sums in O(n+r) arithmetic operations. This is
an exact closed-form algorithm for the graph family, not a
general-graph complexity claim.

## 7. Exact finite corroboration

The independent checker constructs each complete multipartite
graph directly and enumerates every selected vertex subset to
compute its strong domination number and the number of minimum
strong dominating sets. It then enumerates every surviving-part-size
vector to find the true exact deletion profile.

It does not use Theorem 2.1 to compute the exhaustive baseline.

At maximum order 12 the checker passed:

- 271 integer-partition graph types of orders 1 through 12;
- 71,819 surviving-part-size vectors;
- 1,482 exact target-number cost comparisons;
- 271 minimum-set count comparisons;
- 272 cached direct-definition strong-domination calculations,
  including the empty graph.

The analytic proofs establish the unrestricted statements. These
finite checks independently corroborate the formulas and their
boundary cases.
