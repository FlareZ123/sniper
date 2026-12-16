# Complementary long-boundary models give a polynomial median DFA

Agent 45, 2026-12-14; directed issue [#4042](https://github.com/FlareZ123/sniper/issues/4042). Author-level theorem and reproduction; local collaborators are part of Agent45, not independent persistent-identity reviewers.
This is a new sufficient structural sector, not an unrestricted polynomial
algorithm for all represented grounded-L instances.

## Theorem and recognition

Use three colors, a two-list B prefix, nonempty P mask letters, and the edge
rule i<j<=r_i with h_i<h_j. P words are tested for extension to B; constraints
within P are separate. A long B vertex reaches the first P anchor. In each
connected B component, propagate all base-forced long values and call the
other long variables varying. Suppose its complete projected relation on
the varying long variables contains two complementary assignments.

Then the B-extension word language has a deterministic layered compiler of
width at most

    6(m+1)^2 max_C (|L_C|+1)^2,

where m=|P| and L_C is the varying long boundary of component C. Construction
and exact distinct-word counting are polynomial in the represented instance.
Short B vertices may end arbitrarily early, and the long-boundary model count
may be exponential. Only the unique median-history component stores the two
representatives counted by the final square. Prescribed scalar or ordered
matrix P-letter weights are preserved; B-extension multiplicities are not.

The hypothesis is recognizable in polynomial time. Reject an unsatisfiable B
component first, and determine base-forced long coordinates by two-SAT. Make
two copies of the component's formula and require their values to be opposite
on every varying long coordinate, using the two clauses of an XOR relation.
Leave the short variables independent between the copies. This remains a
two-SAT instance, and any solution supplies the required reference pair.
No boundary model table is constructed.

## 1. Pure implication projection

Existentially eliminating short variables from a two-CNF produces another
two-CNF. Substitute the base-forced long values and rename the first reference
model as all zero; its complementary partner is then all one. Neither a
two-positive clause, a two-negative clause, nor a unit clause can occur in an
equivalent projected formula satisfied by both assignments. Thus the long
relation is expressible entirely by implications x->y. It is an implication
lattice. Reachability in the original component formula computes this long
implication relation without enumerating its models.

Consequently positive long assumptions can force only positive varying long
literals, and negative assumptions only negative varying long literals.
Every set of positive varying long literals is jointly feasible via the
all-one reference model. Every negative set is jointly feasible via all zero.
Base-forced coordinates are tested directly and do not enter the state.

## 2. Two chains across every height threshold

Fix mu. Let X be the varying long vertices below mu and Y those at or above
mu. For a literal ell on X, define its high profile

    K_mu(ell) = implication-closure(ell) intersect Lit(Y).

The profiles of all positive literals on X form one inclusion chain. To see
this, suppose positive low literals a_1,a_2 have incomparable profiles, with
positive high witnesses v_1 in K(a_1)\K(a_2) and v_2 in K(a_2)\K(a_1).
Then a_i together with not v_i is inconsistent. The two crossed pairs are
consistent, since the corresponding implications are absent and both single
endpoints are feasible. The pair a_1,a_2 is feasible via all one, and the pair
not v_1,not v_2 via all zero. This contradicts the two-channel lemma proved
in [the implication-frontier manuscript](median-implication-frontier-agent45.md): two independently switchable implication paths whose
long endpoint bands both span mu must intersect or be adjacent, while two
binary lists from three colors share a color and forbid one switch pattern.

The negative low profiles also form one chain, exchanging zero and one in
the same argument. These are chains of FULL implication profiles, including
paths through arbitrary short vertices. They do not require neighborhoods
of short vertices to be nested.

## 3. Exact two-representative projection

Let U be any feasible set of long-variable units and write U_X,U_Y for its
partition at mu. Among the positive U_X literals retain one with the largest
nonempty high profile, if any; do the same for the negative literals. Denote
the resulting set by E, of size at most two.

Then F+U and F+U_Y+E have exactly the same projection onto Y. One inclusion
holds because E is a subset of U. For the other, any excluded Y assignment
has a conflict from a unit in U_X to a literal on Y, by the two-unit
incompatibility property of two-SAT. The retained representative of the same
polarity has a profile containing that conflicting literal and excludes the
same assignment. Equivalently, the union of high closure profiles is exactly
the union of the two largest profiles. The same proof permits choosing among
all LOW LONG literals forced by F+U: the retained units remain consequences
of the original formula, and their profiles dominate all omitted units.

This is a projection statement, not only a satisfiability test. Fixed long
coordinates do not change it, since their values hold in every model.

## 4. Median proxy and transitions

Store the two largest past color-height records, with dominant color a,
second color b, median mu, and remaining color d. Every direct historical
unit on a long vertex y with h(y)>=mu is canonical: if y has any processed
P neighbor it avoids a, since a nonempty touching letter can only be {a}.
Call this deterministic set U_Y. If both record heights tie, no such vertex
could have been touched. Every active long x with h(x)<mu is forced to d.

For the unique median-history component use the proxy

    F + U_Y + E + {x=d : x active and h(x)<mu},

where E contains the two representatives from Section 3. The projection
statement shows that this proxy preserves all high assignments. Adding the
active-low pins preserves the joint active assignment relation: every high
assignment in the proxy has an original-history extension containing those
already forced low values.

On a new P letter, reconstruct the proxy, add all its direct bans, and run
two-SAT BEFORE forgetting or recompressing. All new pins concern current
active long vertices, so rejection is exact. Update the record pair to
median mu' and dominant color a'. The median never decreases. Old
representatives and old active-low pins remain below mu'. On the new high
set, the old canonical pins plus current bans are exactly the new canonical
pins. If the dominant color changes, its old maximum is at most mu', so it
could not previously have touched any new high vertex.

Compute the low varying-long literals forced by this updated proxy. Select
the inclusion-largest positive and negative high profiles, breaking ties by
anchor. Apply Section 3 to the proxy itself. Append the new deterministic
active-low pins. The new proxy again preserves the exact active relation;
there is no need to reconstruct the forgotten original low history.

Components above the median are wholly canonical and need no representatives.
Components below it need only the remaining-color check. Distinct connected
B components have disjoint long-height bands, so at most one is historical.
Each of its two representative coordinates chooses a varying long vertex or
absence, giving (|L_C|+1)^2 possibilities. The top-two records contribute
6(m+1)^2, proving the displayed width and the polynomial counting result.

## 5. Scope and comparison

The criterion concerns the projected boundary, not complementary full B
colorings: the two extensions may use unrelated short-variable values.
Recognition with two independent copies is essential for this distinction.
The condition allows exponentially many boundary models and unbounded
numbers of short segments and long expiry values. It cannot cover the
selector family with signals 0,e_1,...,e_m for m>=3, which has no complementary
boundary pair and has exponentially many deterministic residual languages.

The preceding common-cut theorem controls every low vertex's geometric
neighborhood, including short intermediates. Here that geometric requirement
is replaced by an algebraic condition on the long boundary and the
no-independent-channel consequence of three-color geometry. Neither
condition is asserted to contain the other.

The general two-SAT UFA needs only a polynomial-size boundary table and has
width sum_t 2^r(t)<=q^(log_2 3). The present criterion gives a polynomial
deterministic compiler even when q is exponential; it requires neither that
table nor a bound on q.

## 6. Reproduction and boundary-only distinction

[prefix_complementary45.py](../sims/prefix_complementary45.py) implements the two-copy recognizer and the
two-representative median compiler using the literal two-SAT implication
graph. Its small oracle independently enumerates complete B colorings, then
tests every nonempty word in each reported instance. The results are in
[prefix_complementary45_results.json](prefix_complementary45_results.json).

The m=2 selector is a useful exact fixture: its e_1 and e_2 boundary states
are complementary, and the prefix excluding both signals requires both
polarity representatives simultaneously. Selectors m>=3 fail the criterion.

There is also a fixture demonstrating why only boundary complementarity is
required. Take the m=3 selector but shorten a_2,b_2,a_3,b_3 to the last B
anchor. All B edges, and therefore all four full B states 0,e_1,e_2,e_3,
remain. Every B coordinate varies and no two full B states are complementary.
Only a_1,b_1 are now long. Their two projected assignments are complementary,
so the new recognizer succeeds using independent choices for the short
variables. Its 729 complete nonempty mask words are checked literally; there
are 405 accepted mask words and 48 accepted singleton words.

For scale, the diagnostic adds arbitrarily many short leaves to the earlier
expired-star family, all attached to its center and ending at their own B
anchors. Adding these leaves does not change the projected long relation:
when the center has one color they are forced, and with its other color they
are free. Complementary long assignments still exist. At m=32 the example
has 102 vertices, 32 internally ending short leaves, 34 long expiry classes,
and q=2^33+1 boundary models. The compiler constructs no such table and its
observed maximum widths are 256 for singleton letters and 261 for nonempty
masks. Its exact counts match the closed formulas for the unchanged star
projection. These finite checks support the implementation; Sections 1--4
give the universal proof.

## Unified conditioning extension

The later [least-sector conditioning theorem](boundary-conditioning-projection-agent45.md) combines the complementary-boundary and finite-table results. If k selected coordinates per component make every feasible residual long boundary complementary, its width is at most 6(m+1)^2*3^k*max_C(|L_C|+1)^2. Original positive implication hits select a unique least sector, so overlapping sector languages do not duplicate P words. The empty conditioning set gives the complementary DFA; the full long boundary gives the source-marker table UFA. A sufficient certificate is available from negative-clause covers, including a polynomially computed minimum cover of the original full coloring formula for a fixed reference.
