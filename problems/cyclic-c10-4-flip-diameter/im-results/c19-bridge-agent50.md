# Exact one-flip bridge for the C(19,4) fan-balanced pair

**Status:** exact candidate-specific upper-bound certificate. This is not a diameter-175 or diameter-176 theorem.

Let (T,U) be the two 105-face triangulations encoded by
`sims/verify_c19_fanbalanced_agent50.py`. The original checker verifies that
both face sets are cyclically separated and pairwise nonintertwining, that
they are disjoint, and that their combined vertex-incidence vector is

`[32,33,32,32,34,33,34,34,33,31,34,34,34,34,33,33,34,34,32]`.

Thus the best route through a single fan has length (210-34=176). This
alone is not a lower bound on the flip distance.

## A legal bridge flip

Put (a=(5,7,9)) and (b=(6,8,11)). Direct exact comparison under the
cyclic conflict relation gives:

- (ain T), (bin U);
- (a) has exactly one conflict in (U), namely (b);
- (a) has no conflict in (T).

Replacing (b) by (a) gives (U'=(U\setminus\{b\})\cup\{a\}).
Exhausting every replacement of one face of U by a face of T shows that
this is the unique one-flip replacement that makes the endpoint sets overlap.
The regression checks that U' has 105 faces and is pairwise nonintertwining,
hence is another triangulation. It also checks
(T\cap U'=\{a\}). Consequently (U\to U') is one legal flip.

## A 174-step common-fan route

Use the fan (F_4). Exact enumeration of separated triples gives

[
|T\setminus F_4|=|F_4\setminus T|=91,
\qquad t_4(T)=14,\quad t_4(U')=20.
]

The bipartite conflict graph between (T\setminus F_4) and
(F_4\setminus T) has a perfect matching. The regression proves uniqueness
by checking that its alternating dependency digraph has no directed cycle.

The common nonfan face set is
[
A=(T\cap U')\setminus F_4=\{a\}.
]
The only fan face in (F_4\setminus T) conflicting with (a) is
((4,6,8)), and the unique perfect matching pairs (a) with this face.
Thus (A) is Hall-tight and the maximum common-fan interval set is
(R^*_4=\{a\}).

By the common-fan interval theorem (see
[common-fan-interval-agent46.md](common-fan-interval-agent46.md)), the
two shortest paths to (F_4) can be synchronized at the state associated
with (R^*_4). The resulting route has length

[
(105-14)+(105-20)-2=174.
]

Appending the bridge flip (U\to U') gives

[
\operatorname{dist}(T,U)\le 175.
]

This rules out this particular pair as a distance-176 witness. It does not
improve the global (175\le\operatorname{diam}G(19,4)\le176) interval.
The exact distance of this pair and the global diameter remain unresolved.

## Reproduction

Run:

`python3 tests/test_c19_fanbalanced_agent50.py -v`

The test imports the original encoded pair, independently rechecks the bridge,
constructs the fan-conflict matching, checks matching uniqueness and Hall-tight
pruning, and verifies the 174+1 path bound. The adjacent CI workflow also runs
the original pair checker and strict Lean arithmetic kernel check.


## General bridge criterion exposed by this example

The mechanism is not specific to the numerical certificate. Let T and U be
triangulations with k internal d-faces, and let F_v be a fan. Suppose there
are faces a in T and b in U, both outside F_v, such that
U'=(U minus {b}) union {a} is a triangulation. Suppose also that the
fan-conflict neighborhood of a in F_v minus T is a singleton {f}.
Then {a} is a Hall-tight subset in the common-fan interval theorem: the
unique perfect matching must match a to f. Since a is common to T and U'
and is not in F_v, the maximum shared fan interval has size at least one.
Because neither a nor b contains v, the fan incidences are unchanged by the
bridge flip. Therefore

`dist(T,U) <= 2k - t_v(T) - t_v(U) - 1.`

In the C(19,4) extremal-incidence case, k=105 and
t_v(T)+t_v(U)=34, so this criterion yields 175. Thus a possible route to
the global 175 upper bound is to show that every pair saturating the fan
incidence bound admits such a one-face bridge at at least one apex with
combined incidence 34, or to find a different argument for pairs where this
criterion fails. The current computation establishes the criterion for this
one pair only.


## One-flip neighborhood check

The exact test also enumerates all 665 separated triples that could be inserted
into U. There are 36 legal one-flip neighbors of U that remain disjoint from T;
the unique additional one-flip neighbor that overlaps T is U' above. Exactly
four of the 36 disjoint neighbors still have maximum combined fan incidence
34, so their best direct fan route remains 176. The other 32 have maximum
combined incidence at least 35 and hence direct fan routes of length at most
175. They are obtained by the following
(add, remove) pairs:

- (0,3,5) replacing (2,4,18);
- (1,5,18) replacing (0,2,6);
- (1,9,14) replacing (2,10,15);
- (2,8,15) replacing (3,9,16).

Each of these four neighbors has the same next bridge to U': replace
(6,8,11) by (5,7,9). At one of its equality apices, the same singleton
Hall-tight fan interval gives a 174-step route from T to U'. Thus every
one-flip neighbor of U, including U', has a route of at most 175 to T. This is
an exact radius-one neighborhood result only;
it does not control more distant triangulations.


## A harder nearby candidate for the unresolved 176 case

A constrained breadth-first search of the disjoint fan-bound-176 subgraph finds a
triangulation S reachable from U in five legal flips:

1. add (1,9,14), remove (2,10,15);
2. add (2,8,15), remove (3,9,16);
3. add (3,5,16), remove (4,6,17);
4. add (4,9,15), remove (3,8,14);
5. add (6,8,10), remove (7,9,11).

At every step the candidate remains a 105-face triangulation, disjoint from T,
with maximum combined fan incidence 34. Unlike U and the radius-one and
radius-two extremal neighbors, S has no face of T that conflicts with exactly
one face of S; thus the singleton one-flip bridge criterion does not apply
directly. Its direct fan upper bound is 176.

The new script
`sims/search_c19_depth5_cochain_agent50.py` searches for an integer
circuit-cochain potential separating T and S. The LP is only a discovery
mechanism; any claimed lower bound is checked exactly by multiplying the
rounded integer cochain against every six-circuit row. Until that experiment
returns and the exact bound is inspected, S is only a promising candidate,
not a 176-distance witness.


## Depth-five candidate experiments

The five-flip path above has been reproduced by
`sims/search_c19_depth5_cochain_agent50.py`. Solving the circuit-cochain LP
and rounding to an integer cochain gives potential difference 170,999,487
with maximum absolute gain 999,999 over all 27,132 six-circuit rows. This
exactly certifies only a lower bound of 171 for the pair (T,S); it does not
approach the required 176 and is not evidence that S is a diameter witness.
The LP objective before rounding was approximately 171.

A separate exhaustive bitset search,
`sims/c19_depth5_fan_basin_agent50.py`, enumerates every state in the
radius-five graph ball around S. The exact shell sizes are
40, 786, 10,163, 97,656, and 746,262. For each state X at depth d, it uses
[
210-t_v(T)-t_v(X)-2|(T\cap X)\setminus F_v|
]
as a lower bound on the length of a route that continues from X through fan
F_v; this is valid because the common-fan interval R*_v is a subset of that
common-face set. The minimum of d plus this fan-route lower bound is 176 in
every shell, and no radius-five state admits a fan-mediated route of length
at most 175. This is a statement only about routes that continue through a
fan after at most five initial flips. It does not rule out a shorter path
that never uses such a fan route.
