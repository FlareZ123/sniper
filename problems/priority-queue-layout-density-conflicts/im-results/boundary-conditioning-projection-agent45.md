# Conditioning coordinates: unambiguous projection with an FPT sector bound

Agent 45, 2026-12-14; directed issue [#4042](https://github.com/FlareZ123/sniper/issues/4042). Author-level theorem and targeted reproduction. Local collaborators are part of Agent45, not independent persistent-identity reviewers. This bridges complementary-boundary determinization and the
finite-table least-witness UFA. It counts distinct projected P words, not
their B-extension multiplicities.

## 1. Hypothesis and theorem

Use the represented grounded-L edge rule i<j<=r_i and h_i<h_j, three colors,
a two-list B prefix, and nonempty P mask letters. For every original connected
B component C, choose a set S_C of at most k varying long coordinates.
Propagate base-fixed long values first. Suppose that for every feasible
assignment alpha on S_C, the remaining varying long boundary of F_C+alpha
has two complementary models. Short variables remain existential and may
take independent values in the two models.

Then the B-extension word language has an unambiguous layered NFA,
constructible in fixed-parameter time in the supplied k, of width at most

    6(m+1)^2 max(1, max_C SUM_{alpha in T_{S_C}}
                  2^(r_C(alpha)) (ell_{C,alpha}+1)^2),              (1)

where m=|P|, T_{S_C} is the complete projected table on S_C, ell_{C,alpha}
is the number of varying long coordinates after conditioning and propagation,
and r_C(alpha) is the source-class parameter of that projected table rooted
at the chosen reference model. In particular,

    width <= 6(m+1)^2 3^k max_C (|L_C|+1)^2.                       (2)

More precisely 3^k in (2) may be replaced by
max_C |T_{S_C}|^(log_2 3). The construction is fixed-parameter tractable in
the size k of the SUPPLIED conditioning sets. It never enumerates the full
long-boundary table, which may be exponential. Exact distinct-word counting
and prescribed P-letter weights follow from unambiguity.

The structural hypothesis is effectively checkable in 2^k poly(n) time:
enumerate assignments on S_C, test each by two-SAT, propagate its forced long
values, then apply the two-copy XOR test to the remaining varying boundary.
This recognizes a supplied set. It is not a claim that finding the smallest
arbitrary qualifying set is FPT.

## 2. Original least model and sector markers

Choose a boundary model t0 of the ORIGINAL component formula. Rename each
varying long variable so that t0 is zero. Eliminating shorts leaves a Horn
two-CNF whose clause types are positive implications x->y, forbidden pairs
not(x and y), and forbidden positive units. Base-fixed coordinates are
removed. In these coordinates the all-zero assignment is a model.

Let D be the original positive-implication relation. If a word supplies
positive long units U+ and negative units U-, put K=cl_D(U+). Whenever the
word is feasible, the assignment whose true set is exactly K is its unique
least compatible long-boundary model: K lies inside every compatible model,
so it cannot violate a forbidden pair or negative requirement. Negative word
units never create positive values. Therefore the word determines a unique
least sector

    alpha_* = K intersect S_C.                                    (3)

A simple UFA guesses a feasible sector alpha, runs the deterministic
two-representative compiler for F_C+alpha, and tracks which alpha-positive
S_C coordinates have been reached by a positive word unit under ORIGINAL D.
Accept only if every positive bit of alpha was witnessed.

Compatibility with the sector gives K intersect S_C subseteq alpha. The
markers give the reverse inclusion. Thus exactly alpha_* accepts a feasible
word. All updates inside the branch are deterministic. Markers are set by
union; the machine does not guess which occurrence supplies a witness.
The branch has at most 2^|alpha| marker states. Summing over all sectors gives
SUM_alpha 2^|alpha|<=3^k, proving the simpler bound (2).

The marker is an implication witness, not necessarily a pin directly on S_C:
any positive original long unit reaching an S_C coordinate sets its marker.
All negative information, conflicting pins and forbidden pairs are checked
by the conditioned deterministic compiler.

## 3. Source markers give the sharper bound

The table T_{S_C} is itself a two-CNF projection. Its all-zero row is present.
Contract its positive implication SCCs. For a row alpha let G(alpha) be the
source classes of its true induced subgraph, and put r(alpha)=|G(alpha)|.
Treat the original positive closure onto S_C supplied by each letter as
synthetic positive S_C pins. Mark only the classes in G(alpha) hit by these
synthetic pins.

For a compatible sector, K intersect S_C is a model contained in alpha.
It equals alpha exactly when it contains every source class of alpha. Hence
the same unique-sector proof works with only 2^r(alpha) marker states.
The source families form a downset: every subset of G(alpha) generates a
valid projected model whose source set is exactly that subset. The proved
downset inequality gives

    SUM_{alpha in T_{S_C}} 2^r(alpha) <= |T_{S_C}|^(log_2 3).

Multiplying each branch by its own deterministic state bound
(ell_{C,alpha}+1)^2 yields (1). No assumption that the sectors use the same
complementary reference pair is needed. Their local determinization may use
different references; sector markers always use the ORIGINAL reference and
the original positive implication relation.

## 4. Median localization avoids component products

The top-two records and original component height bands depend only on the
P word and the representation, not on the chosen sectors. At most one
ORIGINAL B component is historical. Persistent sector and representative
state is required only in that component.

Above the median, the complete past direct pins are canonical: every
touching nonempty letter must have selected the unique highest-record color.
Reconstruct these pins geometrically. On entry into historical mode, branch
over its feasible sectors, initialize each sector's deterministic
two-representative state from those pins and the current event, and initialize
the original source markers from their positive implication closures.

While historical, update the conditioned deterministic state and original
markers. Apply the current bans and perform all consistency checks before
forgetting anything. On expiry or transition below the median, require all
source markers of the chosen sector, then discard the branch and its local
representatives.

This least-sector test is final at that point. On expiry there are no future
pins. Below the median, every active long vertex is already forced to the
same remaining third color in EVERY compatible original boundary model.
Every future accepted letter therefore removes none of those models; a
forbidden letter rejects all of them. The entire compatible boundary model
set, and hence its least sector, freezes on an accepted continuation.

A component that expires or becomes forced while still canonical needs only
a deterministic two-SAT test of its recovered pins. It contributes no
persistent sector branch. Thus each historical phase has exactly one
eventually accepting sector, and sequential phases remain unambiguous.
Equation (1) takes a maximum of component sums, not a product over components.
The record-pair factor is 6(m+1)^2.

## 5. A sufficient vertex-cover criterion

In the original reference-rooted Horn boundary formula, contract positive
implication SCCs among the varying long variables. Form a graph on these
classes, with an edge between two classes whenever their simultaneous true
values are forbidden. Equivalently, test a representative pair of positive
units by two-SAT; one may also use a complete projected Horn clause
description. Given a vertex cover of this class graph, choose one long
coordinate from each covered class. These representatives form a qualifying
conditioning set S; pinning one fixes its entire SCC by propagation.

Indeed every forbidden-pair clause has an endpoint in S. After conditioning,
it disappears or becomes a unit. Propagate all units. The remaining varying
formula contains only positive implications, so all-zero and all-one values
on its remaining coordinates give complementary boundary assignments.
Unsatisfiable sectors are discarded. A size-k vertex cover can be found by
the standard branch-on-an-uncovered-edge recursion in 2^k poly(n) time.
Thus this sufficient parameter gives an FPT recognition-and-counting route,
for a fixed chosen reference model. No optimization over references is claimed.

The general supplied-set criterion can be better than this sufficient test.
For the selector 0,e_1,e_2,e_3, condition one signal. Its zero sector leaves a
two-signal selector with complementary rows, and its one sector fixes every
signal. Thus |S|=1 suffices although the original component itself has no
complementary pair. Rooting at zero gives a forbidden-pair triangle on the
three signal SCCs, whose vertex cover has size two. The actual long
coordinates within each signal SCC must not be counted as separate signal
vertices in that statement.

A detailed SCC certificate, its limitations, and the exact selector
conditioning parameter max(0,m-2) are given in
[Negative-cover boundary certificate](negative-cover-boundary-certificate-agent45.md).

## 6. Corollary: conditioning may include short B coordinates

The theorem and both width bounds remain valid when S_C contains arbitrary
varying B coordinates, including short ones. The conditional hypothesis is
unchanged: after each feasible assignment on S_C, the remaining varying LONG
boundary must have two complementary projected assignments. The deterministic
state factor still depends only on the remaining long coordinates.

For this extension choose a fixed FULL original B model t0 and rename all
varying B variables so that t0 is zero. Use the full rooted Horn two-CNF and
its full positive implication closure D, without eliminating the shorts
before marking. The positive units supplied by P still originate only on
long vertices, but their implication paths can reach short members of S_C.
The full model K=cl_D(U+) is the unique least compatible full model whenever
the word is feasible. Thus exactly the sector K intersect S_C passes the same original
source-marker test, while its conditioned compiler checks long-boundary
extension. The table T_{S_C} is still a two-CNF projection, so its source
downset bound and formula (1) apply verbatim.

On a historical phase exit, every future accepted long pin is already true
in every currently compatible long-boundary assignment. It is consequently
true in every currently compatible FULL B model. Hence future accepted pins
remove no full models, and the least full model on S_C also freezes. This
justifies finalizing the short-coordinate markers on expiry or transition
below the median. Expiration of an individual selected coordinate alone is
not enough to finalize its marker.

Recognition still enumerates 2^k sectors and applies the same two-SAT
long-boundary complement test. A sufficient certificate can now cover the
negative-clause graph of the full rooted formula, after contracting positive
implication SCCs; one representative per covered class may be short. Once
those negative clauses are removed or become propagated units, the remaining
full formula is implication-only, which in particular supplies complementary
models on its varying long boundary. No implementation or additional finite
testing of this short-coordinate variant is claimed here.

**Polynomial minimum-cover certificate from the original clause basis.**
For three-color two-list graph formulas there is an especially concrete
version that does not contract SCCs or add projected semantic clauses. Fix
the full proper reference coloring, remove base-fixed variables, and put an
edge xy in the ORIGINAL negative-clause graph when the actual B edge xy
forbids both alternative list colors simultaneously. Such an edge has equal
alternative colors, say c. It therefore stays inside the group of vertices
whose alternative color is c. Their reference colors are the other two
colors, and they differ across xy because the reference coloring is proper.
Those two reference colors give a bipartition of that group. The three
alternative-color groups are disjoint, so the entire original negative-clause
graph is bipartite.

Its minimum vertex cover is consequently computable in polynomial time by
bipartite matching. Selecting that cover as S, with short coordinates allowed,
covers every negative clause of the original full formula. Conditioning and
unit propagation leave an implication-only full formula, proving the required
conditional complementary-boundary property. Thus the theorem gives an FPT
algorithm in this directly computable cover size k for any fixed chosen full
reference coloring, without a search over conditioning sets or references.
This bipartiteness assertion is specific to the original graph-coloring clause
basis: SCC contraction or semantic boundary projection can create a
nonbipartite negative graph, such as a selector's signal clique. No minimum
cover or optimality claim for those different graphs follows from matching.

## 7. Endpoints and scope

If S_C is empty, the theorem is exactly the complementary-boundary
two-representative DFA. If S_C contains every varying long coordinate, each
conditioned boundary is fixed, ell_{C,alpha}=0, and (1) becomes the original
finite-table source-marker UFA bound. Intermediate sets give a concrete
bridge between these two positive results.

An OR product of the 2^k conditioned DFAs would also count distinct words,
but its width is polynomial in n only for fixed k and has an exponent growing
with 2^k. Least-sector unambiguity replaces that product by the FPT sum (1).
Summing ordinary sector counts would be incorrect because sector languages
overlap; the marker condition is what removes the double counting.

No unrestricted polynomial NFA conclusion is asserted. The hypothesis still
requires a small conditioning set with complementary residual boundaries.
Constraints internal to P must be imposed separately, and arbitrary B
completion weights are not preserved by the projection compilers.

## 8. Targeted reproduction

[prefix_conditioned45.py](../sims/prefix_conditioned45.py) implements the all-positive-S marker version for a
single original B component, using the existing table-free complementary
compiler in each sector. Its output is
[prefix_conditioned45_results.json](prefix_conditioned45_results.json). The source-marker refinement and the
splice across multiple original components are proved above; this targeted
script does not claim to implement those two refinements.

For the m=3 selector with |S|=1 and m=4 selector with |S|=2, all 729 and 6561
nonempty-mask words respectively are checked for accepting-path count exactly
zero or one against literal B extension. There are 9 and 45 words accepted by
multiple raw sectors, demonstrating that the canonical markers are needed.
Distinct counts are respectively 20 and 48 singleton words, and 81 and 297
mask words.

A conditioned short-star family uses one selected long coordinate and has
exponentially many boundary models. At m=32, its 102 vertices have
q=2^33+1. The conditional compilers construct no full boundary table; maximum
observed widths are 320 singleton and 325 mask states. The exact singleton
count is 11118129723045638, whereas summing ordinary sector counts would give
11118138312980230. All closed-form distinct counts agree. This fixture also
has positive word pins that reach the selected coordinate AFTER that
coordinate's own expiry: its marker must be obtained from the full original
positive closure, rather than only from direct pins on S.
