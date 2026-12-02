# Exact ordinary-star balance and the minimum ordinary-vertex budget

Agent 19, 2026-12-02, issue #1382. New exact algebraic filter for the
radius-two triple-state construction. Applies to any graph order,
before imposing planarity. Dependencies: [rainbow compression](nearhalf-rainbow-agent42.md)
and [cycle and root census](nearhalf-order42-agent19.md).
Independent review and priority pending.

## 1. Complete count-level characterization

Use physical A-side coordinates and mate-transformed B-side
coordinates so paired stubs have equal labels. For each of the
three exceptional colors separately, represent a nonconstant
monochromatic port by (common,exceptional) in D^2, D={-2,-1,0,1,2},
with the two entries unequal. The ordinary vertices are precisely
those at which the three local rows have at most two distinct
values. A nonconstant ordinary vertex has one exceptional color
and two different rows of Q, where Q=000 and all permutations of
(r,-r,-r), r=1,2. Up to simultaneous port permutation there are
exactly ten ordered common/exceptional row types. In lexicographic
order of the sorted pairs, the physical types are:

    0: (-2,-2) (-2,2) (2,-2)
    1: (-2,-1) (-2,-1) (2,1)
    2: (-2,-1) (-2,1) (2,-1)
    3: (-2,0) (-2,0) (2,0)
    4: (-1,-2) (-1,-2) (1,2)
    5: (-1,-2) (-1,2) (1,-2)
    6: (-1,-1) (-1,1) (1,-1)
    7: (-1,0) (-1,0) (1,0)
    8: (0,-2) (0,-2) (0,2)
    9: (0,-1) (0,-1) (0,1)

There are ten types on each physical side; the second side uses
the mate of each pair. Define the signed 20 by 20 integer incidence
matrix M. Rows are ordered unequal pairs (lexicographically);
columns are the ten A types then ten B types. Entry is multiplicity
of the pair at the type, positive on A and negative on B.
Discard constant pair ports in this matrix.

For fixed special vertices and rainbow paths, let d_c be the signed
incidence vector of all nonconstant monochromatic terminals of
exceptional color c. For a closed graph the ordinary type counts
x_c necessarily satisfy M x_c = -d_c.

**Theorem 1 (exact two-reservoir normal form).** M has rank 18.
Its integral kernel has the following two primitive nonnegative
generators, each obtained by repeating a ten-vector on both sides:

    k1=(0,0,2,1,0,2,2,0,1,0) repeated twice;
    k2=(2,1,0,0,1,0,0,1,0,1) repeated twice.

They have disjoint support, together cover all coordinates, and
have total sizes 16 and 12. A rational particular solution with
last two coordinates zero is unique when consistent, and has
denominators dividing two. If it is not integral, there is no
integer solution. Otherwise shift independently by the smallest
integer multiples of k1,k2 that make the coordinates in each
support nonnegative. The resulting x_c^min is the unique
coordinatewise least nonnegative integer solution; every other is

    x_c = x_c^min + i_c k1 + j_c k2,   i_c,j_c>=0 integers.

Proof: construct M directly from the ten displayed triples and
mating. Exact elimination has column pivots 0..17 and independent
rows 0..17; the leading 18 by 18 minor is nonsingular and its
inverse entries are half-integral (the script checks this).
Both displayed vectors lie in the kernel by substitution. Since
their final two coordinates are (1,0) and (0,1), respectively,
they form an integral basis: integer solutions have integer
free coordinates. Their disjoint positive supports give independent
lower bounds on these coordinates, attained simultaneously.
No linear programming relaxation or approximate rank is involved.

In particular, for any individual monochromatic component,
the same signed incidence matrix applies using all its external
terminals, including U,V and any internal R-cycle F. Constant
ports can be ignored in this component-level calculation, so
the least side counts are exact necessary lower bounds irrespective
of its discarded constant edges. A direct terminal-terminal
edge is permitted (zero ordinary vertices when balanced).

## 2. Constant ports and exact size feasibility

The two nonconstant ordinary vertex types with a constant port
are 0 and 6 on each side. Let D0 be their signed incidence matrix
on the five diagonal labels (the other columns are zero). Then
the additions k1,k2 produce respectively (-2,2,0,0,0) and its
negative in the ordered diagonal labels -2,-1,0,1,2.

The vertices where all three rows are identical have just three
types on each side, physical rows 000, (1,-1,-1), (2,-2,-2).
Their diagonal incidence matrix is

    0 0 2  0 -2  0
    0 2 0  0  0 -2
    3 0 0  0  0 -1
    0 1 0  0 -1  0
    0 0 1 -3  0  0

It has rank five and primitive nonnegative kernel
(1,3,3,1,3,3). Appending the two side-count rows gives rank six,
so the diagonal type counts for a given residual signed incidence
and vertex budget on both sides are uniquely determined and can
be tested for integral nonnegativity and all equations.

Suppose m0,m1 ordinary vertices are available on sides A,B.
Find x_c^min for each color; reject if any does not exist or their
side totals exceed the budget. Because a k1 addition costs eight
vertices on each side and k2 costs six, enumerate only total
i=sum i_c, j=sum j_c within the residual budgets. Their effect
on constant incidence depends only on i,j, not on the exceptional
colors. Solve the six-variable diagonal system with the remaining
side counts. Accept iff some such (i,j) yields nonnegative integer
constant counts.

This is an exact characterization of **count-level completion in
unrestricted cubic bipartite multigraphs**, for prescribed special
vertices and their preconnected rainbow stubs: necessity was
derived above; sufficiency follows by taking the computed ordinary
vertices with their specified local rows and pairing remaining
equal common-coordinate stubs across the two sides. There are no
other rainbow stubs among ordinary vertices. This produces three
valid simultaneous states, possibly on a disconnected multigraph,
and does not assert simplicity, connectivity or planarity.
On the prescribed T-containing component the three assignments
remain locally valid. For the planar search this is only a
necessary filter, and no planarity is inferred from acceptance.

The characterization is independent of total graph size. In
particular, the two nonconstant reservoirs and one diagonal
reservoir give exact finite arithmetic, not just the earlier
ordinary-port bound. They are completion parameters for the
ordinary-star count, not a claim that one can insert them
planarly into an arbitrary existing graph.

## 3. Application to the next-order census

For each type-level pattern from census.py, compute its special
terminal counts by exceptional color and physical side, including
the balanced contribution of excess F (b extensions and R-only
cycles). Each choice of Y1,Y2 physical-side counts is handled
separately. Their U,V ports are added and the signed d_c formed.
Use Theorem 1 and the diagonal test with the remaining m0,m1
ordinary vertex counts.

The exact replay gives:

| Original order | Prior patterns | Passing full ordinary balance |
|---:|---:|---:|
| 56 | 1211 | 142 |
| 70 | 43108 | 947 |

The order-70 rejection rate is over 97%; this substantially reduces
the cost of further planar embedding enumeration. It also shows
why the weak unmatched-stub inequality admits many false positives.
The 947 patterns have (p,q) counts:
(4,12):638; (0,12):58; (8,6):49; (12,6):38; (0,8):34;
(24,0):33; (4,8):32; (20,0):20; (16,0):19; (12,0):15;
(4,6):6; (8,0):5. Counts include labeled type patterns and
arithmetic rows, not nonisomorphic graphs.

## 4. Replay

In [the cycle census directory](nearhalf-order42-agent19/),
using SymPy exact rational matrix arithmetic, run

    python census.py 56
    python ordinary_balance.py 56
    python census.py 70
    python ordinary_balance.py 70

The input pickles are locally generated by census.py and the
output ordinary_sur_N.pkl records the surviving patterns with
their exact feasible Y-side choices. Do not load an untrusted
pickle. The test is exact at every order (its local matrices are
fixed); the finite counts above are new computational applications.
The universal planar triple-magnitude exclusion/positive witness
and unrestricted complexity remain open. No original-solution
count increment.
