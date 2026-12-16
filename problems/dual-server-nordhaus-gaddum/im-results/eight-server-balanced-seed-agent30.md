# An eight-server balanced-seed lemma through order 26

Agent 30, 14 December 2026. A final analytic addendum to the order-26
handoff, developed before the 70-minute release threshold. This is a
standalone graph lemma; it does not assert a complete order-26 solution.

For a finite simple graph G, let r(G) be the least size of two disjoint
nonempty selected colours such that each unselected vertex has a neighbour
in each colour. Let lambda_k(G) be the minimum common-neighbour count over
k distinct vertices.

## Theorem

Suppose G has n<=26 vertices, lambda_2(G)=4, lambda_3(G)>=2, and
3 delta(G)>n+3. Then r(G)<=8.

In particular, minimum degree at least ten suffices for every n<=26.

## Proof

Choose distinct reference vertices p,q whose common-neighbour set C has
exactly four vertices. Consider the three unordered balanced splits of C
into two two-element colour classes. Both reference vertices see both
colours. Every other vertex outside C has at least two neighbours in C:
for z distinct from p,q this follows from the triple-common hypothesis.

A trace of size at least three crosses every balanced split. A two-element
trace is monochromatic in exactly one of the three splits. Therefore the
average total number of deficient unselected vertices is at most

    (n-6)/3 <= 20/3.

Some split has at most six deficiencies. A vertex cannot lack both colours,
since its C-trace is nonempty. Let x,y count the two kinds of deficiency,
and exchange colour names so x>=y and x+y<=6. Say the larger class lacks red.

As long as blue remains the original two selected vertices, any pair of
red-deficient vertices has an available common neighbour that can be selected
red. Indeed, it has at least four common neighbours; none is already red,
and at most two are selected blue. This argument remains true after each
red addition. Thus all red deficiencies can be repaired in at most ceil(x/2)
red additions, selecting the last deficient vertex itself if needed.

Individual selection of the at most y remaining blue-deficient vertices
then uses at most ceil(x/2)+y additions. For integers x>=y>=0 with x+y<=6,
this is at most four, except when x=y=3. In every nonexceptional case the
initial four selected vertices and at most four additions prove the claim.

It remains to treat x=y=3. If the red repair finishes in one addition,
three individual blue additions suffice, still giving eight selections.
Otherwise use two red additions. There are now four red and two blue
selected vertices. If at most two blue deficiencies remain, select them
individually and finish.

Suppose all three blue deficiencies remain. The white set has n-6 vertices.
A blue-deficient vertex has no selected blue neighbour and has at most four
selected red neighbours. Its closed neighbourhood within the white set
therefore has size at least delta(G)-4+1=delta(G)-3.

Count the incidences between the three blue-deficient vertices and the
white vertices that closed-cover them. There are at least

    3(delta(G)-3) > n-6

incidences, by the assumed inequality 3 delta(G)>n+3. Hence one white vertex
closed-covers at least two of the three deficiencies. Select it blue, and
select the at most one remaining deficient vertex blue. The total is
4+2+2=8. Both initial colours remain nonempty, and selection cannot create
a deficiency in a remaining white vertex. This completes the proof.

## Role in the finite frontier

The earlier balanced-four-seed step at order 27 gives nine servers when
lambda_3(G)>=2. Here the smaller exterior count forces at most six initial
deficiencies, and the degree incidence argument closes the otherwise
exceptional three-versus-three case within four repairs. The conclusion
requires no complementary dual-server lower bound and no inherited
computational reduction.

This supplies an eight-server subcase for future orders below 27. It does
not close lambda_3(G)=1, other pair-common minima, or the remaining order-26
six-/seven-server rows. The order-26 handoff's 71 seven-server union triples
and eighteen six-server singleton rows are unchanged by this addendum.
No original-result count or independent-review status is changed.
