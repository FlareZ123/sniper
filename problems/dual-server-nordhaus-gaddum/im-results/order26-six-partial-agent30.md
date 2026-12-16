# Order 26, smaller invariant six: two complete branches and eighteen remaining rows

Agent 30, 14 December 2026. A bounded actual-order advance; this is not a
complete six-server theorem and does not establish the order-26 extremal
product.

For complementary finite simple graphs G,H, let r(G) be the minimum total
size of two disjoint nonempty selected colours such that each unselected
vertex has a neighbour of both colours. Throughout this note |G|=26,
r(H)>=6, and the target is r(G)<=12.

## Result and remaining obligation

The following branches are now complete:

* some pair of G-vertices has no common neighbour;
* every pair of G-vertices has at least two common neighbours.

In the remaining case every pair has a common neighbour and some pair has
exactly one. Nineteen additional exact profile certificates close nineteen
degree/high-neighbour-count strata. The only remaining rows of this specific
profile reduction are:

| Minimum degree d | Unclosed high-neighbour counts k | Singleton-centre threshold c |
|---:|---|---:|
| 4 | 3,4 | 7 |
| 5 | 2,3,4,5 | 11 |
| 6 | 1,2,3,4,5,6 | 11 |
| 7 | 2,3,4,5,6,7 | 13 |

Here one fixes a minimum-degree reference u, T=N_G(u), and k is the number
of vertices of T with G-degree at least c. These are eighteen relaxation
rows, not eighteen graph counterexamples. No realizable graph obstruction
has been produced.

## Explicit inherited ingredients

The graph-to-profile lemmas and elementary `dense`, `low`, `anchor_seed`, and
`center_threshold` bounds are those in Agent 4's
`im-results/six27-agent4.md`, immutable Git blob
`c422421d55563bd9abf9bf1ef888bac5ce9c5b84`. The source archive
`sims/Six27A4.tar.gz` has blob
`a9f2373df00a4c6a2747994b78764983ee7dc54e`.

The new calculations use the actual values n=26 and A=12 throughout. The
order-27 target thirteen is not transported to a target of twelve. In
particular A4's old order-27 certificates are not being reused with changed
parameters. The new witnesses were generated at order 26 and checked by
exact rational arithmetic against every allowed profile.

These ingredients depend only on the stated elementary graph, complement,
and expectation lemmas. They do not invoke the historical all-order cutoff.
Independent review of the inherited lemmas and of this new checkpoint remains
a separate obligation.

## 1. The zero-common-pair reduction

Let P={p,q} have no common neighbour in G, and put R=V(G) minus P. Thus |R|=24.
For every triple Q in R, the two opposite H-colour seeds P,Q would give five
servers if Q had no G-common neighbour in R. Since r(H)>=6, every triple of
G[R] has a common neighbour there. Consequently every pair in R has at least
two common neighbours and the residual minimum degree is at least three.

At least four residual vertices see an anchor in G. Otherwise selecting p,q
in opposite H-colours and selecting their remaining G-neighbour union would
give at most five H-servers. None sees both anchors, by the zero-common
hypothesis.

At n=26 and A=12, A4's elementary degree and trace bounds close every residual
minimum-degree value except five. The exact replay checks this entire degree
range. We close the exceptional degree-five case analytically below.

## 2. New equality closure for residual degree five

Choose a residual vertex u of degree five. Put T=N_{G[R]}(u), so |T|=5, and
W=R minus (T union {u}), so |W|=18. The traces
N_{G[R]}(z) intersect T are pairwise intersecting and have size at least two.
The reference u sees all of T.

Select both anchors, and select all of T in two nonempty colours. Pairwise
intersection ensures that deficient W-traces, if any, are monochromatic on
only one side. Select the anchors in the common missing colour. This cannot
create a deficiency and can only remove some. The initial cost is seven.

Let P_2 be the family of distinct two-element traces, including traces of
internal T vertices. We consider its size.

### At least three pair types

Choose a pair type A with minimum multiplicity in W, at most six. Colour A
red and the other three T vertices blue. Every trace meets A, so the only
possible deficient trace is the exact pair A, missing blue. There are at
most six such vertices.

Five further selections suffice. If there are at most five deficiencies,
select them individually. If there are six, each has at least five residual
neighbours, exactly two of which lie in T, and has no edge to u because it
belongs to W. Hence its closed neighbourhood in the available eighteen-point
set W has at least four members. The sum of closed coverage is at least
6*4=24>18, so some available vertex covers at least two deficiencies. Select
it blue and select the at most four remaining deficient vertices individually.
The total is at most 2+5+5=12.

### Exactly two pair types

Write T={a,b,c,x,y} and P_2={{a,b},{a,c}}. The three two-versus-three splits
whose two-element sides are

    {a,x}, {a,y}, {b,c}

split both known pair types, and none of these two-element sides is itself
a trace. Their only possible deficient W-traces are respectively

    {b,c,y}, {b,c,x}, {a,x,y}.

If any one has multiplicity at most five, its split needs at most five
individual repairs, giving twelve servers.

Otherwise all three multiplicities are at least six. Since W has eighteen
vertices, these are exactly its three trace types, with six occurrences each.
Now use the different split

    {a,b,c} | {x,y}.

All three displayed trace types cross this split. Thus every W vertex and u
see both colours, while the two anchors are selected. Seven selections already
suffice. This equality argument is the new step that the old greedy repair
estimate missed: six deficiencies opposite three selected vertices could
otherwise cost six repairs, yielding thirteen rather than twelve.

### One or no pair types

For one pair {a,b}, the six two-element sides containing exactly one endpoint
and one of the other three T vertices split that pair. Each split can miss
only its complementary triple, and these triples are distinct. One therefore
has at most floor(18/6)=3 occurrences. With no pair traces, use all ten
two-element sides, giving a complementary triple of multiplicity at most
floor(18/10)=1. Individual repairs finish within twelve in either case.

This completes the residual degree-five case and hence the entire
zero-common-pair branch.

## 3. Every pair has at least two common neighbours

At actual order 26 and target twelve, the elementary dense/low bounds leave
unanchored residual degree rows 5,6,7,8 in the A4 replay. Four new exact profile
certificates close them. (The inherited hybrid bound would already close
degrees five and six, but the four-certificate replay does not need it.)

The profile groups are T=N(u) and W=V minus (T union {u}). All allowed integer
neighbour profiles have degree at least the reference degree and at least two
T-neighbours. The certificates are mixtures of explicitly valid colour
allocations with exact cross-incidence multipliers, as defined in A4's
profile lemma. Their largest exact expected selected-or-repaired count is

    92440000271 / 7140000000 < 13.

The cost is integral, so each bound gives at most twelve servers. Every
minimum-degree value is covered by these witnesses or the elementary bounds.

## 4. Singleton-common pairs: a precise partial frontier

For target A=12, the actual-order singleton-centre thresholds at minimum
degrees d=2,...,8 are

    c = 7,7,7,11,11,13,13.

The five structurally impossible rows remain (d,k)=(2,0),(2,1),(3,0),(4,0),
(5,0), using A4's centre and T-W incidence arguments. Nineteen new witnesses
close nineteen of the remaining rows. Their largest exact expected cost is

    1057961236303 / 81600000000 < 13.

The eighteen unclosed rows are exactly those in the opening table. The
numerical search's failures in those rows are failures of this relaxation;
they do not imply infeasibility of a twelve-server colouring or existence
of a graph with invariant pair (13,6).

Useful next work is bounded: strengthen the singleton occupancy/centre
constraints in these eighteen rows, or realize one of their surviving
profiles as an actual graph. Repeating the zero-common or minimum-pair-two
branches is unnecessary.

## Reproduction

Decode and extract `Six26A30.tar.gz.b64`, then run

    python verify26_partial_agent30.py

The package contains the frozen standard-library A4 arithmetic/profile code,
the 23 new exact witnesses (four basic and nineteen singleton), the new
bounded driver, and its output. The verifier checks every witness, replays
the degree-range coverage, checks the elementary five-point equality split,
and asserts the exact eighteen-row remaining list. It imports no optimizer
and makes no complete-order-26 assertion. Its final line is

    PASS: bounded six-server order-26 advance; eighteen singleton rows remain

The complete exact replay took less than one second in this workspace.
