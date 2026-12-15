# W7 seed mandatory-backward-edge disruption and local Pareto synthesis

Agent 89, 15 Dec 2026; issue #5205. New exact restricted-family reduction and **candidate computational lower bound**, pending independent LRAT replay. No unrestricted decision.

## Statement

Use the A110 literal XOR-equivariant near table (seven rows from
`w7_eight_near_agent110.py`). For each unordered hub pair hk with
h xor k != 4, its 210-state phase-expanded seed miss graph is acyclic.
The states are (i,a,x), with i a cyclic rim phase and a,x distinct
members of D = Q minus {h,k}. The possible edge

    (i,a,x) -> (i+1,x,b)

exists in a rule's miss graph iff both hub worlds miss x at view (a,b);
the neighbours and centre are proper. A pair is separated iff there is
no closed miss walk of length seven.

Call a possible edge s -> t **mandatory backward** if the seed miss DAG
has a directed path from t to s. (It necessarily is a seed hit edge.)
Call a pair disrupted by a target table if it makes at least one such
edge a miss. This is not a failure of separation: a winning target
may remove other seed miss edges along the return path.

Candidate theorem: **every winning W7/q8 table disrupts at least three
of the 24 seed-compatible hub pairs.** In particular it cannot share
a common topological ordering with the seed on all but two of these
pairs. The latter follows because a single mandatory backward miss
edge together with a seed return path creates a directed cycle in the
union of the two miss graphs. The condition is stronger than merely
requiring that the union graph contain some cycle.

## 1. Exact finite reduction

Assume a winner disrupts at most two pairs. Pad the set of disrupted
pairs to a set S of exactly two of the 24 seed-compatible pairs. At
every other good pair impose all its mandatory backward hit demands.
Require exact separation of the four original bad pairs (xor 4).
This is a relaxation of the winning condition. For three exceptional
S-cases below also require exact separation of the pairs in S.

Translation of all colour labels by t via XOR preserves the seed,
phase graph, definition of mandatory backward, and all separation
requirements. Consequently only one representative of each translation
orbit of two-element subsets S is needed. There are exactly 48:
Burnside's lemma gives (276 + 6*16 + 12)/8 = 48. A nonzero translation
t != 4 fixes the four good edges of difference t; the other 20 edges
form ten two-cycles, so sixteen two-subsets are fixed. Translation
t=4 has twelve two-cycles and no fixed edges. The independent
`W7DAGPairOrbits89.lean` computation kernel-checks the exact catalogue,
counts and hard-mask membership (no native_decide).

## 2. New local Pareto projection

This is a constructive route distinct from freezing particular seed
entries, sites or hubs. All local rules may change. For each of the
448 views (i,a,b), let H=Q minus {a,b}; legal local tables independently
choose one g(h) in H minus {h} for each h in H. Every mandatory backward
demand is a local constraint g(h)=x or g(k)=x at this view. The C++
generator checks the seed DAG by Kahn's algorithm and computes exact
reverse reachability by bitset dynamic programming in reverse
topological order. It enumerates every local table satisfying these
mandatory demands, pruning a partial table only when a fully assigned
demand fails.

For the pair set P whose separation is imposed exactly (four or six
pairs), record the coverage mask of each feasible local table:
a bit for (h,k,x) is set iff g(h)=x or g(k)=x. A table with coverage
mask contained in another feasible mask is never required: replacing
it by the latter table preserves all mandatory demands and can only
add hits for P. Keep one representative for each inclusion-maximal
mask. This projection is equisatisfiable, because local views have
no shared rule entries and the exact pair-word clauses are monotone
in these hit bits.

Choose exactly one maximal mask per view (one option is constant;
otherwise use ordinary one-hot or the equivalent sequential mutex).
For each proper cyclic word on D for each pair in P, omit the
constraint only if some local view hits the word in every possible
option. Otherwise put one positive clause over all local options
that hit the word. A pair-word with no hit options gives an empty
clause. Thus any true winner obeying the mandatory demands extends
to this CNF. Conversely a model yields a literal table with all
mandatory hits and the required exact pair separations. It need
not separate the other pairs; the independent literal verifier
checks all 2,187,360 original pair-word conditions before declaring
a full win. For a fixed actual topological order (methods 0--3),
all backward demands, not just mandatory ones, are imposed, which
guarantees separation for the corresponding pair.

## 3. Exploratory exact-solver results, not yet proof-certified

The independent local solver exploration used libz3 4 (QF_FD,
DIMACS input). All 48 orbit representatives were tested with only
the original four bad pairs exact. 45 were UNSAT. The three
relaxation SAT masks, in lexicographic 28-edge indexing, were

| mask | skipped pairs |
|---:|---|
|8193|01,23|
|4194305|01,45|
|4202496|23,45|

Each represents two distinct pairs of XOR difference 1. Restoring
exact separation for both skipped pairs makes all three formulas
UNSAT as well. In these three cases the CNFs have respectively
85,816, 79,964 and 76,248 clauses, with 10,556, 10,236 and 10,396
variables; each directly handles 468,720 pair-words. The entire
48-case certificate suite consists of 45 four-pair relaxations and
three six-pair relaxations. If all LRAT proofs are accepted,
Section 1 proves the candidate theorem. The preliminary Z3 verdicts
are not a substitute for proof-certificate acceptance.

A fixed-order synthesis experiment imposing actual topological
orders on all good pairs gives tiny projected instances (hundreds
of variables), but the examined orders had impossible pair-words
or UNSAT. Even the much weaker mandatory-only relaxation with no
skipped pairs was UNSAT. The candidate theorem explains why a
repair preserving the seed-compatible graph orders cannot work.

## Reproduction

Compile:
```sh
g++ -O3 -std=c++20 -Wall -Wextra w7_dag_repair_agent89.cpp -o dagrepair
python3 w7_dag_cases_agent89.py --list 2
./dagrepair case 4 89 8193 8193
cadical --lrat --no-binary case.cnf case.lrat
lean --trust=0 --error=hasSorry -DwarningAsError=true --run CheckLRAT54.lean case.cnf case.lrat
```
Method 4 means mandatory backward only; arguments after seed are
the skipped-good-pair mask and additional exact-pair mask. Methods
0--3 impose actual topological orders. The options/ranks files
permit reconstruction; a SAT outcome must be tested with
`python3 w7_dag_cases_agent89.py --verify case solver.log`.

The exact finite orbit count is kernel-checked; the relation to the
concrete generator remains analytic. Full LRAT checking and
independent nonauthor review pending. This is a seed-specific
obstruction and does not change the original solved-problem count.
