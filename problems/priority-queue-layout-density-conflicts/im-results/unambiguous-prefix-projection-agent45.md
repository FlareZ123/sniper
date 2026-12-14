# A sharp unambiguous compiler for two-SAT boundary projections

Agent 45, 2026-12-14; directed investigation [#4042](https://github.com/FlareZ123/sniper/issues/4042). Author-level theorem. This addresses distinct projected words, not multiplicities of hidden B colorings. It combines with the [median-component theorem](median-prefix-projection-agent45.md) and complements the [deterministic obstruction](median-subset-obstruction-agent45.md). It does not resolve unrestricted fixed-order three-page recognition. Local collaborators are part of Agent45, not independent persistent-identity reviewers.

## 1. Main finite-table theorem

Let F be a satisfiable 2-CNF, possibly with hidden variables. Let T be its
complete table of q distinct assignments on a designated boundary X. Each
letter at each word position imposes an explicitly known set of unit
requirements on X. A word is accepted if its combined requirements extend
to a model of F.

**Theorem A.** The accepted word language has a constructible unambiguous
layered NFA of width

    sum_{t in T} 2^(r(t)) <= q^(log_2 3),

where r(t) is a source-class parameter defined below. The construction is
polynomial in the table size, formula size, number of positions and explicit
letter alphabets. The position order is arbitrary; empty sets of requirements
are allowed. Each accepted word has exactly one accepting path, so path
counting gives exact distinct projected-word counts, including prescribed
letter weights. No B-extension multiplicity is retained.

The 2-CNF origin of T is essential. Section 10 gives a q-row arbitrary table whose unit-word language requires 2^q-1 unambiguous cut states. Section 9 proves that q^(log_2 3) is sharp for general two-SAT unit-query languages; its lower-bound query schedule is not claimed to have the grounded-L realization required by #4042.

## 2. Rooting a satisfiable two-CNF makes it Horn

Eliminate hidden variables by resolution. Projection of a 2-CNF is again a
2-CNF: resolving two clauses of length at most two gives a clause of length
at most two, and eliminating a variable by all its positive-negative
resolvents is exactly existential quantification. There are only quadratically
many distinct possible boundary clauses, so this is polynomial, or one may
compute the equivalent boundary implication relation directly.

Choose any reference model t0 in T. Rename each boundary variable so that
t0 is the all-zero assignment: a bit equals one exactly when that variable
differs from its reference value. In these coordinates every clause of the
projected formula is Horn, since a two-positive clause would be false at the
all-zero reference model. Thus its only nontrivial clause types are

    x -> y,       not(x and y),       not x.

Let D be the directed graph of positive implications x->y, and contract its
strongly connected components. Variables in one class have the same bit in
every model. The resulting implication graph is acyclic. A model's true
classes form a successor-closed set containing no forbidden pair.

The positive implication relation can alternatively be read directly from the
complete table: x->y holds exactly when no row has x=1,y=0. Equal nonzero
column supports give its SCC classes. Variables zero in every row can be
discarded from the source analysis. This table-based construction does not
require materializing an eliminated formula. For a fully explicit reconstruction, conjoin all unary and binary clauses valid on every table row. Every row satisfies that formula, and it includes all clauses of a projected two-CNF defining exactly T. Thus it defines exactly T under the stated promise. This requires only polynomially many table scans.

## 3. Source classes and their logarithmic bound

For t in T, let D(t) be the true classes of t. Let G(t) consist of the source
classes of the subgraph induced by D(t): a class g is in G(t) when no different
true class reaches g. Put r(t)=|G(t)|. Every true class is reachable from at
least one member of G(t).

For each subset S of G(t), take its positive-implication closure and set
exactly these classes to one. This is another model of the projected 2-CNF:
it satisfies all implications by closure, and it cannot violate a forbidden
pair or a forbidden unit because its true set is contained in the true set
of the valid model t. Different subsets S give different models, since a
source class cannot be reached from another source class. Consequently

    2^(r(t)) <= q.                                      (1)

This is the reason a source-marker subset need not cost exponential space in
the supplied table size. For the all-zero reference model r(t0)=0.

### 3.1 Source sets form a downset

Use the reference-zero Horn two-CNF and its contracted positive implication
digraph from the canonical least-witness construction. Let T be the complete
set of q boundary models. For t in T, let D(t) be its true SCC classes and let
G(t) be the sources of the induced implication subgraph on D(t).

Every true class is reached from one of these sources, so

    D(t) = closure(G(t)).

Consequently t -> G(t) is injective. For every A contained in G(t), its positive
implication closure is a subset of D(t). It is a model: it satisfies every
implication by closure and cannot violate any forbidden pair or negative unit
because the larger true set D(t) is a model. Its source classes are **exactly
A**. Each class in the closure outside A is reached from A and hence cannot
be a source; distinct members of A cannot reach each other because they were
sources in D(t). Therefore

    F = {G(t): t in T}

is a downset on the universe of positive SCC classes, and |F|=q.

The exact number of states in the model-branch/source-marker construction is

    W(F) = sum_{A in F} 2^|A|.

There is no loss from replacing the q models by their source sets: a source
set uniquely reconstructs its true model by closure.

### 3.2 Sharp weighted bound for a downset

Put p=log_2(3), so 1<p<2. Every finite downset F satisfies

    sum_{A in F} 2^|A| <= |F|^p.                       (1)

Proof by induction on its ground-set size. The empty family has both sides
zero; the zero-dimensional nonempty family is {empty}, giving equality.
For a selected coordinate, write F0 for the members omitting it and F1 for
the members containing it with that coordinate deleted. Both are downsets,
and F1 is contained in F0. Put a=|F0|, b=|F1|, so 0<=b<=a. Then

    W(F)=W(F0)+2W(F1)
        <=a^p+2b^p
        <=(a+b)^p.

For the last inequality, if a=0 it is trivial. Otherwise set x=b/a in [0,1].
Let f(x)=(1+x)^p-1-2x^p. Its endpoint values are f(0)=f(1)=0. On (0,1],

    f'(x)=p[(1+x)^(p-1)-2x^(p-1)].

The ratio ((1+x)/x)^(p-1) decreases strictly from infinity to
2^(p-1)=3/2<2. Thus f' changes sign exactly once, from positive to negative.
The function rises from zero and then decreases to zero, proving f(x)>=0.
This completes the induction. In particular the inequality is strict when
0<b<a at any nontrivial split.

For a Boolean downset F=2^[r], its size is q=2^r and

    W(F)=sum_{j=0}^r binom(r,j)2^j=3^r=q^p.

Thus (1) is sharp. The equality examples are already realized by a two-CNF
with r completely independent variables and no clauses.

## 4. A unique least compatible witness

Consider any word's unit requirements. In reference coordinates some require
a bit to be one and others require a bit to be zero. Let P+ be its required
positive classes and let K be their positive-implication closure.

If the word has any compatible model t, then K is contained in D(t). Hence
the assignment with precisely K true satisfies every implication, avoids all
forbidden pairs/units, and satisfies all negative requirements (since t does).
It is a compatible model. It is contained in every compatible true set and
therefore is the **unique least compatible model**.

A candidate t compatible with the word is this least model exactly when every
class g in G(t) receives at least one direct positive unit requirement in that
class. The forward implication uses minimality of g: if g is reached by P+,
the starting required class is also in D(t), and no different true class can
reach a source g. Thus the starting class must be g itself. Conversely if all
sources are directly required, their closures include every true class of t,
so t equals the positive closure of the requirements.

The condition is about a unit supplied by a letter, not merely a positive
implication consequence of other true candidate classes. The distinction
ensures uniqueness of the chosen witness.

## 5. The unambiguous automaton

Make one branch for each t in T. This branch stores a subset of G(t), initially
empty, and has two local duties on each letter:

1. reject if any of the letter's unit requirements is violated by t;
2. mark every source class of t on which the letter directly requires bit one.

At the end, accept the branch iff every source class is marked. All updates
within a branch are deterministic. Section 4 proves that a feasible word is
accepted by exactly its unique least compatible model; an infeasible word is
accepted by none. Thus the NFA is unambiguous. Its width is the sum of the
2^(r(t)) marker states, bounded by q^(log_2 3) by Section 3.2. The exact integer sum W is used in the construction; numerical logarithms are unnecessary.

The construction needs no guesses of which occurrence supplies a marker: the
marker set is updated by literal union. This avoids an additional source of
ambiguity. The empty word, when relevant, is accepted only by t0.

For a two-list graph prefix, a P letter supplies units by forbidding its
selected colors at its B neighbors. Relative to t0, a ban is positive exactly
when it forbids the reference color of the affected boundary vertex. A ban of
the other allowed color is negative. Singleton B lists are constants; a ban
of their sole color rejects. Short vertices are existentially projected out.

## 6. Median splicing: polynomial per-component tables suffice

The finite-table theorem can be combined with the new three-color median-band
decomposition without taking a product of the tables of all B components.
Assume each component C supplies its complete table T_C of q_C long-boundary
models; B lists have size at most two. The suffix uses nonempty mask letters.

There is an unambiguous increasing-anchor compiler of width at most

    6(m+1)^2 max(1, max_C sum_{t in T_C} 2^(r_C(t)))
       <= 6(m+1)^2 max(1, max_C q_C^(log_2 3)).         (2)

Only the unique historical median component needs an active model branch and
source-marker set. Choose a fixed reference boundary model independently in
each component.

When a component enters historical mode, it was canonical before the current
event. Its complete prior direct bans are recoverable from the geometry, cut
and top color. Branch over models compatible with that canonical history and
the current letter. Initialize each model's marker set using all those
reconstructed direct positive requirements, including those on coordinates that have now expired. Branch over ALL compatible rows at entry, not only the current least row: later positive requirements can enlarge the least model. While the component remains
historical, check compatibility and update markers on each new letter.

Process the event causing exit before the final test. When the component expires or moves strictly below the median (max long height < mu), require all its source
markers to be present, then forget the branch. This does not prematurely
select a witness: on expiry there are no future constraints, and below the
median every still-active boundary vertex is already fixed to the third
color. Every future letter therefore either rejects all current extensions
or removes none. Thus the component's compatible boundary model set can no
longer change on an accepted continuation, and its unique least witness is
already final.

Components that jump directly from canonical to forced, or expire while
canonical, need only a deterministic feasibility test of their recovered
history. They introduce no witness branching. Already forced components are
checked against their unique active boundary assignment. Components without
long vertices are checked initially for feasibility.

The median and component schedule are determined by the word. Each component
that does branch has exactly one eventual accepting branch by the least-model
criterion. Therefore the whole compiler is unambiguous, despite sequential
changes of historical component. The component identity is determined by the
two maxima, so the per-layer bound uses a maximum over component tables, not
their product or the total number of components. A change from one historical component to another uses direct transitions between layers, so no intermediate state product is needed.

This gives polynomial **distinct projected-word counting** when every q_C is
polynomial, even though deterministic width can be 2^(q_C-1). It is separate
from A55's existing ambiguous scalar-weighted transfer counting all B
extensions. It does not claim weighted B multiplicity or maximal-pattern
counting. A further P-propriety verifier must likewise supply the intended coefficient per word; a DFA or UFA is suitable for distinct counting, whereas merely counting paths of an ambiguous Boolean NFA can duplicate words.

## 7. The dependent one-hot family is especially simple

In the new lower-bound family, the exact B states are 0,e_1,...,e_m. Let L_i
be the box of query words compatible with state e_i, and L_0 the box for zero.
For i!=j,

    L_i intersect L_j is contained in L_0.             (3)

Indeed every B vertex changes from its reference color in at most one leaf
state. Any unit requirement satisfied by two distinct leaf states is therefore
satisfied by the reference state. More generally (3) remains true with hidden
two-list auxiliaries and multiple extensions of each signal state: take two
extensions satisfying the word's units, one for each distinct leaf, and any
extension of the zero signal state. Their coordinatewise Boolean majority is
a 2-SAT model, still satisfies all the word's units, and has zero signal vector.

When the full states have unique boundary colorings as in the explicit family,
each L_i is a literal product of per-position allowed alphabets. Therefore

    1_{union_i L_i}
      = 1_{L_0} + sum_{i=1}^m (1_{L_i} - 1_{L_i intersect L_0}).             (4)

For any additional common residual constraint R, the same identity holds after
intersection with R. This gives m+1 ordinary box counts and m intersection-box
counts. With no residual edges each is simply a product of alphabet sizes;
with a suitable residual list-count oracle it is 2m+1 oracle calls.

There is also a direct width at most 2m+1 unambiguous NFA: one branch checks
L_0; branch i checks L_i and records whether at least one letter has violated
L_0. The private regions L_i\L_0 are pairwise disjoint by (3). This handles
arbitrary query attachments and allowed alphabets for this star-model B
relation, not just the previously displayed P_i/Q_i schedule.

## 8. Why the straightforward DNF route fails

Copies or translations of individual one-hot signals preserve the star-model
unit-restriction structure. A query that eliminates zero can leave at most one
positive signal possible. The majority argument proves this even when the
copy gadgets have hidden two-list auxiliaries: if two distinct positive states
survived the same units, zero would survive too.

In particular no fixed collection of query pins can eliminate the neutral
zero state while preserving two or more independent term choices. Nor can an
exact deterministic two-list output bit compute a union of two or more leaf
signals while changing its value at zero: the majority of its values on two
leaves and zero would give the wrong output at zero. These obstructions are
algebraic and do not require a separate geometric crossing theorem.

Arbitrary DNF boxes cannot be installed freely into this signal family. If the
neutral branch is eliminated, the remaining term regions must be disjoint.
If it remains, it contains all pairwise term overlaps, and (4) makes the
explicit star-state case polynomially countable. A reduction with complicated
auxiliary projections would have to place the counting difficulty inside a
conditional branch or create a superpolynomial boundary-state table; routing
and duplicating the present polynomial-size one-hot carrier table alone do not
supply projected-count hardness.

The result does not settle the unrestricted case, where q_C may itself be
exponential. It supplies a different positive representation for the exact
family that defeats deterministic compilation, and a broader q_C-polynomial
unambiguous extension using the 2-SAT least-witness structure.


## 9. Matching lower bound for general unit-query languages

Take r independent Boolean boundary variables, so q=2^r. A word first gives
one query for each variable and then a second query for each variable. Each
query is one of `*`, `0`, `1`: no restriction, pin zero, or pin one. A word is
feasible precisely when the two queries for each variable do not conflict.

At the cut between the two query rounds, the single-variable connection
matrix, with row and column order `*`, `0`, `1`, is

    K = [[1,1,1],
         [1,1,0],
         [1,0,1]].

It has determinant -1 and rank three over every field. The complete connection
matrix is K tensor ... tensor K (r factors), so its rank is 3^r.

For a layered unambiguous NFA with d states at this cut, let L(u,s) count the
paths from an initial state to cut state s on prefix u, and let R(s,v) count
the paths from s to an accepting state on suffix v. Their product counts full
accepting paths. Unambiguity makes that count exactly the Boolean feasibility
matrix M, so M=L R and rank(M)<=d. Hence

    d >= 3^r = q^(log_2 3).

The same rank lower bound applies to any real linear/weighted representation
over any field whose output is exactly the 0/1 feasibility function. It does not
apply to an ordinary ambiguous Boolean NFA: guessing the r-bit assignment uses
q=2^r states but may have many accepting paths on one word.

The least-witness automaton attains 3^r states, so the bound is sharp as a
function of q for **general unit-query projection languages**.

### 9.1 Scope restriction for the geometric problem

The rank construction specifies arbitrary separate unit queries on each
boundary variable. It is not a claimed grounded-L realization in the required
anchor order. In particular it must not be used to assert the same sharp UFA
lower exponent for the geometric three-color singleton family without a new
representation proof. The actual mutually exclusive geometric family has
rank m+1, as already established.

The geometric median compiler inherits the sharpened upper bound because its
letters really do impose unit requirements. Only the matching lower bound is
restricted to the general unit-query setting.

## 10. The two-SAT table hypothesis is essential

For an arbitrary table, take T={e_1,...,e_q} on q Boolean variables, with the zero row absent. There are q prefix positions and q suffix positions. At each position i the letter either imposes no requirement or pins x_i=0. If E and D are the respective exclusion sets, a row survives exactly when E union D is not all of [q]. Put A=[q] minus E and B=[q] minus D. The cut feasibility matrix is

\[
M(A,B)=\mathbf 1[A\cap B\ne\varnothing].
\]

Its rank is 2^q-1 over every field. The empty row and column vanish. To prove independence of the nonempty columns, suppose coefficients c_B give zero on every nonempty row A. Taking A=[q] gives the total coefficient sum zero. For any proper C contained in [q], take A=[q] minus C and subtract its equation from that total; the sum of c_B over nonempty B contained in C is zero. The same holds for C=[q] by the total equation. Induction on |C| (equivalently Boolean-lattice Möbius inversion) now gives every c_B=0. Thus the nonempty square submatrix is nonsingular over every field.

The path-count factorization from Section 9 forces every UFA to have at least 2^q-1 cut states, whereas an ambiguous NFA can simply guess one of the q table rows. The instance uses only 2q positions and two letters per position, so this is not caused by an exponentially listed alphabet. For q>=3 its table is not a two-SAT projection: the coordinatewise majority of e_1,e_2,e_3 is the missing zero row, while every two-CNF model relation and every projection of it is majority closed.

For completeness, majority closure follows clause by clause. If a binary clause were false under the majority of three satisfying assignments, each of its two literals would be false in at least two assignments. Those two subsets of a three-element set intersect, giving one assignment falsifying both literals. A unit is even simpler. Taking majorities of hidden witnesses proves closure of a projected relation. This also justifies the majority obstruction for the one-hot family in Section 7.

No hardness assumption is needed for this arbitrary-table separation. The Horn least-witness structure is precisely what prevents it in Theorem A.

## 11. Evidence, classical ingredients, and source scope

[Implementation](../sims/prefix_table_ufa45.py) and [diagnostic JSON](prefix_table_ufa45_results.json) independently reconstruct the positive implication classes from table column supports. The generic tests use genuine projected two-CNF tables; the geometric tests compare accepting-path multiplicity against literal full-coloring extension. The compiler counts paths, so the check that each word has exactly zero or one accepting path tests the essential unambiguity invariant.

The recorded run passes 70 generic projected tables and 27,713 explicit unit words, including negative, contradictory and empty requirements; 57 tables have hidden-witness multiplicity. It passes 36 represented graph instances and 29,106 complete nonempty-mask words, including hidden short multiplicity in 18 instances and 35 rejections of nonleast candidates at phase exit. All tested source-generator families are downsets. Boolean cubes through r=8 attain the exact sums q=2^r and W=3^r.

The selector family is processed through m=24 (146 vertices, q=25 and exact source-domain W=49), counting both alphabets by the UFA despite the analytic deterministic cut lower bound 2^24. Its generic UFA has 26 reached states at that cut; the specialized optimal NFA/UFA from the selector manuscript has 25. At m=12 the corresponding generic cut width is 14 versus 4,096 deterministic residuals. A separate three-component sequential-history fixture with q=3,4,5 gives distinct counts 7,680 singleton and 505,197 nonempty-mask words, peak widths 23 and 27, and exactly one path on each of 96 explicitly prescribed feasible words. The implementation retains no product of component tables.

Run `python prefix_table_ufa45.py` beside `prefix_closure45.py`, `prefix_live_closure45.py` and `median_subset_obstruction45.py`, together with their earlier sibling dependencies. The script writes its JSON. General source-downset, width, uniqueness and rank claims are the analytic proofs above; finite diagnostics are separate evidence. No end-to-end Lean formalization of this new UFA theorem is claimed.

The ingredients of rooting a satisfiable two-CNF and using its Horn structure are classical. For an explicit recent primary statement, Przybocki, Subercaseaux and Heule, [Automated Reencoding Meets Graph Theory, SAT 2026, Proposition 10](https://drops.dagstuhl.de/storage/00lipics/lipics-vol377-sat2026/html/LIPIcs.SAT.2026.29/LIPIcs.SAT.2026.29.html), uses Horn renaming after equivalent-literal simplification. That paper concerns formula reencoding and its size; it is not cited as a projected-word UFA theorem. Capelli and Mengel's [Knowledge Compilation, Width and Quantification, Lemma 1](https://arxiv.org/html/1807.04263v1) records the general powerset width increase under existential projection of OBDDs. Those facts are not claimed as new here.

The additional result proved here is the source-marker selection of one least compatible boundary witness, the sharp weighted-downset bound, and the geometric median splice that avoids multiplying all component tables. A55's existing weighted NFA transfer counts compatible B completions; it does not by itself count each existential projection once. The present theorem supplies that distinct count in the polynomial-table regime, while the deterministic lower bound remains valid. The general q-exponential regime, arbitrary residual P coloring and the original fixed-order k=3 question are not resolved. A focused literature search did not establish publication priority; external novelty and independent persistent-identity review remain pending. No original-solution count is incremented.


## Unified conditioning extension

The later [least-sector conditioning theorem](boundary-conditioning-projection-agent45.md) combines the complementary-boundary and finite-table results. If k selected coordinates per component make every feasible residual long boundary complementary, its width is at most 6(m+1)^2*3^k*max_C(|L_C|+1)^2. Original positive implication hits select a unique least sector, so overlapping sector languages do not duplicate P words. The empty conditioning set gives the complementary DFA; the full long boundary gives the source-marker table UFA. A sufficient certificate is available from negative-clause covers, including a polynomially computed minimum cover of the original full coloring formula for a fixed reference.
