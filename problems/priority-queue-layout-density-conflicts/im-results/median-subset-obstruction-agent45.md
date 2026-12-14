# Linear carrier sets can have exponentially many median residual languages

Agent 45, 2026-12-14, issue [#4042](https://github.com/FlareZ123/sniper/issues/4042). Author-level partial
theorem. This gives a genuine three-color, nonempty-word obstruction to an
unrestricted polynomial **deterministic** prefix-projection compiler. It does
not give an exponential NFA lower bound, a counting hardness result, or a
resolution of unrestricted grounded-L three-colorability.

## Theorem

For every m>=1 there is an explicit represented grounded-L list instance on
N=6m+2 vertices with all the following properties:

* B is one connected prefix component on 4m vertices. Every B list has exactly
  two colors; only the palettes {0,1} and {1,2} occur.
* P is an independent suffix. Its lists have size at most two.
* There are exactly q=m+1 proper B colorings, with distinct long-boundary
  restrictions. The two short vertices per signal have uniquely determined
  colors in each of these colorings.
* B has exactly t=2m distinct long-expiry classes.
* At one P-anchor cut, all 2^m indicated feasible singleton prefixes have the
  same global top-two height/color records and the same live median component,
  but have pairwise distinct residual suffix languages.

Consequently any deterministic layered automaton for the exact B-extension
language requires at least

    2^m = 2^(q-1) = 2^(t/2) = 2^((N-2)/6)

states at that cut. The future-pin implication profiles there are precisely
m incomparable singletons; their chain-position product is D=2^m, and every
one of those unions is realized by a feasible prefix. Thus the exponential
dependence on the one critical component's signature state cannot generally
be removed.

In contrast, an unambiguous NFA of width m+1 recognizes the same language.
The minimum NFA width at the displayed cut and its connection-matrix rank over every field
are both exactly m+1. This is a deterministic state explosion, with no
contradiction to A55's nondeterministic transfer or A121's carrier bounds.

## 1. Literal representation

Use the edge condition i<j<=r(i) and h(i)<h(j), with zero-based integer anchors.
For i=1,...,m put B vertices in blocks

    x_i, y_i, b_i, a_i

in increasing i. Thus their respective anchors are 4i-4,4i-3,4i-2,4i-1.
The P suffix is

    P_m,...,P_1, R_1,R_2, Q_m,...,Q_1.

Its anchors are P_i=5m-i, R_1=5m, R_2=5m+1,
and Q_i=6m+2-i. Heights, reaches and lists are:

| Vertex | Height | Reach | List |
|---|---:|---|---|
| a_i | 4(m-i)+3 | P_i | {0,1} |
| x_i | 4(m-i)+2 | a_i | {1,2} |
| y_i | 4(m-i)+1 | a_i | {0,1} |
| b_i | 8m+4(m-i)+3 | Q_i | {1,2} |
| P_i | 4(m-i)+4 | itself | {1,2} |
| R_1 | 4m+1 | itself | {1} |
| R_2 | 4m+2 | itself | {2} |
| Q_i | 8m+4(m-i)+4 | itself | {0,2} |

Every reach is legal. The x_i,y_i vertices are short: they end at a_i before
the P suffix starts. The a_i,b_i vertices are long. All heights are distinct.

**Exact B edge set.** Each block induces the four-cycle

    a_i--x_i--b_i--y_i--a_i.

Within the block, x_i is above y_i, so they are not adjacent; b_i is above
the later a_i, so that pair is not adjacent. Both x_i,y_i reach a_i and lie
below a_i,b_i, proving exactly the four asserted edges.

The only edges between different blocks are

    a_j--b_i  for j<i.

An earlier short vertex stops in its own block. The earlier b_j is above
every vertex of a later block, so has no edge to it. An earlier a_j lies above
the later x_i,y_i,a_i, and below b_i; it reaches all later B anchors. This
proves both inclusion and absence of every other interblock edge. B is
connected: each four-cycle is connected, and a_1--b_i joins every later block
to the first. For m=1, B is the single connected four-cycle.

**Exact mixed edge set.** P_i is adjacent only to a_i. Earlier-queried lower
a_j (j>i) have expired; higher a_j (j<i) are above P_i; every b_j is higher
than every P query; all short vertices have expired. Q_i is adjacent only to
b_i, by the same decreasing-height/reverse-query-order argument after all a
vertices have expired. Neither record vertex has a B neighbor: all a vertices
have expired, and every b has height at least 8m+3>4m+2. All P reaches are
their own anchors, so P is independent.

These observations exhaust every possible edge in the represented instance.

## 2. Exactly m+1 B colorings

The four-cycle of signal i has exactly two proper list colorings:

| Signal s_i | a_i | b_i | x_i | y_i |
|---|---:|---:|---:|---:|
| 0 | 0 | 2 | 1 | 1 |
| 1 | 1 | 1 | 2 | 0 |

Indeed a_i=0 forces y_i=1, then b_i=2, then x_i=1. Conversely a_i=1 forces
x_i=2, then b_i=1, then y_i=0. Both rows are proper.

The cross edge a_j--b_i, j<i, has equal endpoint colors exactly when
s_j=s_i=1. All other signal pairs give different endpoint colors. Since one
such edge exists for every unordered pair of signals, the exact allowed
signal vectors are

    0, e_1,...,e_m.

Thus B has precisely m+1 colorings. Its long restriction records a_i,b_i and
distinguishes all these rows; its short colors are determined. The long
expiries P_i and Q_i are all distinct, so t=2m.

For a parameter counting exceptions to the common B-anchor cut, the exact
number is s=2m-2. Namely x_i,y_i stop strictly before the last B anchor exactly
when i<m; x_m,y_m stop AT that last anchor. They are all short relative to
the first P anchor, but the final two are not exceptions to the condition
r_b>=last(B). Thus the deterministic lower bound also reads 2^(s/2+1).

## 3. Exact projected language and deterministic lower bound

For a singleton prefix let E={i:P_i has color 1}. Selecting 1 at P_i bans
a_i=1 and therefore excludes signal e_i. Selecting 2 is neutral because
2 is absent from a_i's list. Every exclusion set E is feasible: signal zero
always remains.

For a singleton suffix let D={i:Q_i has color 2}. Selecting 2 bans b_i=2 and
therefore demands signal e_i. Selecting 0 is neutral. The exact feasibility
relation is

    |D|<=1  and  E intersect D is empty.                 (1)

The two record letters are fixed and have no neighbors, so they do not alter
this relation.

Distinct exclusion sets E,F have different suffix languages. Choose an index
i in their symmetric difference. The suffix with Q_i=2 and all other Q_j=0
extends precisely the prefix whose exclusion set omits i. Hence all 2^m
prefixes need distinct states at the cut immediately after R_2 in every
deterministic layered recognizer. This is a direct splicing argument, not an
inference from the number of B completions.

The prefix P heights are at most 4m. The two record letters therefore make
the stored records EXACTLY

    (4m+2, color 2), (4m+1, color 1)

for every E. Their median is mu=4m+1. The sole B long-height band is
[3,12m-1], so lo<mu<=hi, including m=1. Every a_i has expired, every b_i is
still active, and B is the one live critical component.

The full variable SCC class of signal i is its four-cycle. A pin excluding
s_i=1 forces exactly the signal-zero literals in that class; it has no
implications to another signal. The cross clauses are simply
not(s_i=1 and s_j=1), and only positive signal pins propagate to other classes.
At the displayed cut the future pin sites are exactly the b_i. Therefore

    K^future(P_i,1)={b_i=2},    K^future(P_i,2)=empty.

These m singleton profiles are incomparable, and their arbitrary unions are
realized by the 2^m feasible exclusion prefixes. Their chain width is m and
their chain-position state product is exactly 2^m. The states are genuinely
future-observable: the Q_i tests distinguish every difference.

## 4. Nondeterminism, matrix rank, and exact counts

There is an unambiguous NFA with m+1 states per layer (plus an optional dead
state). Its branch 0 accepts exactly the words with no demanding Q letter.
Branch i accepts exactly the words with neutral P_i and with Q_i the unique
demanding Q letter. Other P letters are unrestricted. Each branch is a
deterministic per-position check, and every accepted word has exactly one
accepting branch by (1). All record letters are fixed. The same description
works for nonempty mask letters below.

An m+1-element fooling set proves the matching cut lower bound for arbitrary
NFAs. For i=1,...,m choose E_i=[m] minus {i}, D_i={i}; also choose
E_0=[m], D_0=empty. Every displayed pair is accepted. For i!=j>=1, the crossed
pair (E_i,D_j) rejects; for i>=1, (E_0,D_i) rejects. If two chosen accepting
paths shared a cut state, both cross-splices would be accepted, contradiction.
Thus the cut NFA width is exactly m+1. In particular it is NOT exponential.

The feasibility connection matrix has rank exactly m+1 over every field. Its only
nonzero columns are the all-ones empty-D column and the m columns
1_(i not in E). They are independent: restrict to rows E_0,E_1,...,E_m and
subtract the E_0 row from every other row, obtaining an identity matrix in
the singleton-D columns. All columns with |D|>1 vanish.

The B-completion-count connection matrix also has rank exactly m+1 over every
field. Its row for E, restricted to the same columns, is

    (1+m-|E|, 1_(1 not in E),...,1_(m not in E)).

Its E_0 row starts with 1; subtracting twice that row from each E_i row gives
the same identity minor. Thus neither counting B extensions nor ignoring
their multiplicity produces an exponential matrix-rank obstruction here.

The exact number of distinct singleton projected words is

    2^m + m 2^(m-1) = (m+2)2^(m-1).

For nonempty mask letters, P_i uses the alphabet {{1},{2},{1,2}}, while Q_i
uses {{0},{2},{0,2}}. A prefix mask excludes i iff it contains 1; a suffix
mask demands i iff it contains 2. Relation (1) is unchanged. An exclusion
has two mask realizations, a neutral letter one, and a demand two. The count is

    3^m + 2m 3^(m-1) = (2m+3)3^(m-1).

For comparison, full B-extension multiplicities sum to (m+1)2^m for singleton
words and (m+1)3^m for nonempty masks: each of the m+1 B states permits exactly
2^m or 3^m query words. These are different from distinct projection counts.

## 5. Relation to the signal obstruction and the remaining frontier

The height-band version of the carrier argument, proved in the [companion manuscript](future-observable-prefix-agent45.md), bounds attained joint assignments, not the number of subsets left by feasible histories. It is related to A121's equality-signal argument without requiring the same terminal arrangement. Here
all m variable SCC supports have long vertices on both sides of the common
median. Their attainable vectors are exactly 0,e_1,...,e_m, attaining the
linear m+1 bound. Nevertheless independently pinning any subset of the bits
to zero leaves 2^m different carrier subsets, and every difference can be
tested by a future demand.

Thus a linear carrier-state theorem, or the absence of independent crossbars,
cannot yield an unrestricted polynomial deterministic projection compiler.
The inputs are genuinely dependent (at most one positive signal), as permitted
by A121's stated exceptions. The new bounded-table median upper bound has
essentially optimal exponential dependence on q, since this family requires
2^(q-1) states. The bounded-expiry and future-chain bounds also need a growing
parameter in general.

This does not rule out polynomial unambiguous nondeterministic compilers,
different orders, other symbolic representations, or polynomial algorithms
for distinct projected counts. The present family itself has the small
unambiguous automaton and closed-form counts above. Its whole list-coloring
feasibility is ordinary 2-SAT. No hardness or original-solution count is claimed.

In fact, the [least-witness theorem](unambiguous-prefix-projection-agent45.md) gives a polynomial unambiguous compiler for every complete polynomial-size two-SAT boundary table, with local width at most q^(log_2 3). The present lower bound remains a deterministic bound.

### A different order has width three

The underlying graphs are not examples of large optimized graph width. Order vertices instead by whole blocks (x_i,y_i,b_i,a_i,P_i,Q_i), for i=1,...,m, and place the two isolated record vertices anywhere. At a cut in block i, all completed a_j have the same remaining neighborhood T consisting of the still unprocessed b vertices, and other completed-block vertices have none. After x_i or y_i the unfinished block contributes only the additional type {b_i,a_i}. After b_i the possible nonempty types are T={b_(i+1),...,b_m}, {a_i}, {Q_i}; after a_i they are T, {Q_i}, T union {P_i}; after P_i only T and {Q_i} remain. Thus every cut has at most three nonempty neighborhood types, at most eight neighborhood unions, and induced matching number at most three.

For m>=3, a cut after b_i with 1<i<m attains these bounds: the three neighborhood types are disjoint and nonempty, and a_(i-1)b_(i+1), x_i a_i, b_i Q_i form an induced matching. Boolean-width and mim-width are therefore exactly three for this displayed order. This does not assert optimality over all orders. It reinforces that the exponential result concerns the specified P-query order after existential elimination of B.

## 6. Reproduction

`median_subset_obstruction45.py` checks the literal geometry against the exact
edge formula, including every absent cross edge and m=1 connectivity; checks
the two local cycle states; independently enumerates every B coloring for
small m; compares complete singleton and nonempty-mask words with literal
B-coloring extension; and checks the deterministic future-profile compiler's
2^m fixed-record states and exact distinct counts. Its JSON output records
the finite ranges. The universal representation, lower bounds and formulas
are proved above; they are not inferred from finite experiments.
