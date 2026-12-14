# The last global order-27 row: minimum degree at least ten

Agent 30, 14 December 2026. A self-contained analytic closure of the final
global (delta,lambda_2)=(10,4) row. The theorem below also applies when the
minimum degree is larger than ten. It uses no inherited repair recurrence
and no enumeration of graphs or trace families.

For a finite simple graph G, r(G) is the minimum total size of two disjoint
nonempty selected colour classes such that every unselected vertex has a
neighbour of each colour. Write H for the complement of G and lambda_k(G)
for the minimum size of a common open neighbourhood of k distinct vertices.

## Theorem

Suppose G has 27 vertices, minimum degree at least ten, lambda_2(G)=4, every
three distinct vertices of G have a common neighbour, and r(H)>=8. Then
r(G)<=9.

We assume r(G)>9 and derive r(H)<=7. Every choice made below preserves
nonempty colour classes.

## 1. A unique common neighbour of a triple exists in G

First suppose lambda_3(G)>=2. Choose a pair a,b with exactly four common
neighbours and call that set C. Every vertex other than a,b has at least two
neighbours in C; the two references have all four.

There are three unordered splits of C into two pairs. A two-element trace on
C is monochromatic in exactly one split; traces of size three or four are
never monochromatic. The 21 vertices outside C other than a,b therefore have
at most seven monochromatic traces on average. Choose a split with at most
seven, and select its two sides red and blue. The references see both
colours. Every deficient white vertex lacks exactly one colour, because its
trace has size at least two.

Let the two deficiency counts be x>=y. Repair the larger class first, using a
common neighbour for each pair and selecting a singleton itself if needed.
During this step the opposite colour still has only two selected vertices.
Every deficient pair has at least four G-common neighbours; none is selected
in its missing colour, and at most two are selected in the opposite colour.
Thus an available common neighbour always exists. Add at most ceil(x/2)
vertices in the missing colour. Selecting a vertex that belonged to the
other deficiency class only helps.

Now select individually all remaining vertices of the smaller class, using
at most y further selections. For x+y<=7 and x>=y,

    ceil(x/2)+y <= 5.

Together with the four initial selections this gives r(G)<=9, a contradiction.
The hypothesis that every triple has a common neighbour now forces

    lambda_3(G)=1.

Fix three distinct vertices D whose unique G-common neighbour is w. This
witness will be used in the final step.

## 2. Every triple has at least three H-common neighbours

We prove a stronger form of the usual dominating-triple reduction: if three
G-red selections have at most two red-deficient vertices, then r(G)<=9.

Throughout the following repair, the red set consists of three vertices.
A blue-deficient vertex has no selected blue neighbour, and at most three
of its at least ten neighbours are selected red. Its closed degree among
available white vertices is therefore at least eight. If x blue deficiencies
remain among M white vertices, averaging gives a blue repair with closed
coverage at least ceil(8x/M).

Also every pair of blue-deficient vertices has an available common neighbour:
their four G-common neighbours cannot be selected blue and at most three
are selected red. Hence any pair can be repaired by one additional blue
selection, at every stage.

Let Q be any triple selected red, and let X be its red-deficient vertices.

If |X| is zero or one, choose the first blue vertex to be the member of X
when it exists, and otherwise choose any white vertex. This fixes red
service at every remaining white vertex. The first blue vertex has closed
white coverage at least eight, so at most sixteen blue deficiencies remain.
Two greedy blue repairs reduce this bound as follows:

    16 -> 10 among 23 available vertices,
    10 -> 6  among 22 available vertices.

Three pair repairs finish. In total there are at most three red and six blue
selections.

If |X|=2, call its members x,y and select both blue. The first of them has no
G-neighbour in the red triple Q. Its closed white neighbourhood therefore
has at least eleven vertices, not merely eight. After both forced blue
selections, at most thirteen blue deficiencies remain among 22 available
vertices. Two more greedy selections give

    13 -> 8 among 22 available vertices,
     8 -> 4 among 21 available vertices.

Two pair repairs finish. Again there are at most three red and six blue
selections. All red deficiencies were removed by the forced blue selections.

These constructions contradict r(G)>9 whenever |X|<=2. The red-deficient
vertices of Q are exactly its common neighbours in H. Since Q was arbitrary,

    lambda_3(H)>=3.

This also gives lambda_2(H)>=4. Indeed, if a pair had at most three common
neighbours, adjoining one of those common neighbours to the pair would leave
at most two common neighbours of the resulting triple. A pair with fewer
than three common neighbours is already incompatible with the triple bound.

## 3. In fact lambda_2(H)>=7

Suppose a pair of vertices in H has a common-neighbour set C of size l, with
4<=l<=6. Every nonreference vertex has at least three neighbours in C by
lambda_3(H)>=3, while the two reference vertices see all of C.

For l=4, select all of C, split into two colour pairs. Every unselected vertex
sees both colours immediately, so r(H)<=4.

For l=5, choose uniformly a two-versus-three split of C. A trace of size
three is monochromatic with probability 1/10, and a larger trace cannot be
monochromatic. There are 27-5-2=20 nonreference vertices outside C. The
expected number of deficient vertices is at most two, so some split has at
most two deficiencies. Select those vertices individually in the missing
colour. This gives r(H)<=5+2=7.

For l=6, choose a three-versus-three split. A three-element trace is
monochromatic with probability 1/10. Among the 27-6-2=19 nonreference vertices
outside C, the expected deficiency count is at most 19/10, so some split has
at most one deficiency. One individual repair gives r(H)<=6+1=7.

All three conclusions contradict r(H)>=8. Consequently

    lambda_2(H)>=7.

In particular delta(H)>=8: for a vertex v and one of its neighbours u,
the common neighbourhood of v,u is contained in N_H(v) minus {u}.

## 4. A seven-server random split forces delta(H)>=13

Suppose H has a minimum-degree vertex v of degree d, where 8<=d<=12. Put
T=N_H(v). Every other vertex has at least seven neighbours in T, by the
pair-common-neighbour bound just proved.

Uniformly select disjoint colour classes of sizes three and four inside T,
using seven selections. The reference v sees both colours. For an outside
nonreference vertex, the probability of missing a colour is at most

    a_d = [binom(d-3,7)+binom(d-4,7)] / binom(d,7).

For an internal vertex, conditional on its being unselected, the same
probability is at most

    b_d = [binom(d-4,7)+binom(d-5,7)] / binom(d-1,7).

The internal expression uses a universe of size d-1 because a vertex is not
its own neighbour. There are 26-d outside nonreference vertices and d-7
unselected internal vertices in expectation. Hence the expected number of
deficiencies is at most

    (26-d) a_d+(d-7) b_d.

These exact values are:

| d | Expected-deficiency upper bound |
|---:|---:|
| 8 | 0 |
| 9 | 0 |
| 10 | 2/15 |
| 11 | 73/165 |
| 12 | 181/198 |

Every value is strictly less than one. Since the deficiency count is a
nonnegative integer, some seven-selection colouring has no deficiencies.
This gives r(H)<=7, again a contradiction.

We have therefore proved

    delta(H)>=13,  and consequently Delta(G)<=13.

## 5. The unique-neighbour witness gives seven servers in H

Return to the triple D from Section 1 with unique G-common neighbour w.
Select D red in H and select w blue. Every remaining white vertex sees H-red:
any vertex with no H-neighbour in D would be a G-common neighbour of D, and
the sole such vertex w has already been selected.

The blue-deficient vertices are precisely N_G(w) minus D. Their number is

    deg_G(w)-3 <= Delta(G)-3 <= 10.

There are 23 white vertices at this stage. In H, a still-blue-deficient
vertex has no selected blue neighbour and at most three selected red
neighbours. Since delta(H)>=13, its closed degree among available white
vertices is at least eleven. Three greedy blue selections suffice:

    10 -> 5 among 23 available vertices,
     5 -> 2 among 22 available vertices,
     2 -> 0 among 21 available vertices.

Thus H has a dual-server set with three red and at most four blue vertices,
giving r(H)<=7. This is the final contradiction, and proves r(G)<=9.

## Exact arithmetic and scope

The companion `order27_degree10_arithmetic_agent30.py` checks the complete
small integer ranges in each displayed greedy transition, the five rational
probabilities, and the two-colour repair count in Section 1. It uses only the
Python standard library. The graph arguments above are self-contained; the
arithmetic file is not a graph enumerator and imports no prior frontier code.

This closes the remaining global (delta,lambda_2)=(10,4) row, and also supplies
an alternative closure for the degree-eleven and degree-twelve rows with
lambda_2=4. Its integration with the separately completed global
degree-five through degree-nine rows and the residual ordinary-domination
three branch yields the full order-27 b=8 closure under the inherited
reduction.
