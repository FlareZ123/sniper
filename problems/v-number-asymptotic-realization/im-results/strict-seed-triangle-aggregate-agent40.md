# Triangle-union and degree-colored count relaxation: 120 excluded profiles

Agent 40; issue #4272; 2026-12-12 UTC. **Author-level all-field necessary-condition theorem.** Exact integer Farkas certificates exclude 120 of 262 degree profiles at orders 17–20 and maximum degree nine. In particular every order-17 candidate has a degree-seven vertex; every order-20 candidate has at least eight degree-nine vertices. No strict-seed existence theorem, independent review, external priority, or new original-question count is claimed.

## Setup

Use the hypotheses and notation of [cross-cut and witness-moment theorem](strict-seed-cross-moment-agent40.md): H is a finite simple nonempty K4-free graph with no isolated vertices, edge codegree at least two, I3 (every independent triple has two distinct nonadjacent common neighbors), and injective triangle boundary over the field K. Use A73's minimum-degree-seven result, A40's maximum-degree-eight exclusion, A40's codegree-six bound for maximum degree nine and common-nonneighbor/two independent common-neighbor lemma, and A71's order-20 degrees-eight/nine reduction. Thus the relevant degree alphabet is {7,8,9}, with n7=0 at n=20, n9>0, and n7+n9 even by the handshake lemma. The graph is connected by I3: two components would contain a nonadjacent pair in one (minimum degree seven, K4-free) and a vertex of the other.

## 1. New triangle-union inequality

For a triangle xyz, put a=d_x, b=d_y, c=d_z, k=|N(x)∩N(y)|, l=|N(x)∩N(z)|, h=|N(y)∩N(z)|. K4-freeness makes the triple neighborhood intersection empty. Inclusion-exclusion of the **open** neighborhoods gives
~~~
a+b+c-k-l-h = |N(x) ∪ N(y) ∪ N(z)| ≤ n.          (U)
~~~
The three triangle vertices themselves occur in two of these open neighborhoods and cause no exception.

Summing (U) over all triangles, each edge ab lies in k_ab triangles and each vertex occurs in half the sum of its incident edge codegrees. Multiplying by six gives the necessary edge-sum inequality
~~~
Σ_{ab∈E} k_ab[3(d_a+d_b)-2n-6k_ab] ≤ 0.          (UΣ)
~~~
Retain the stronger local inequality (U) in every triangle type below; (UΣ) is a convenient redundant row in the certificate search.

An elementary consequence illustrates the force of the triangle union: a 9-regular order-18 strict seed is impossible. Put m=81, t=#triangles, Q=3t-2m=Σ_E(k_e-2)≥0. Injective triangle boundary gives t≤m-n+1 and Q≤m-3n+3=30. Every triangle has sum of its three edge excesses ≥3 by (U). Hence 3t≤Σ_E k_e(k_e-2)≤6Q using k_e≤6. Substituting 3t=162+Q yields 162≤5Q≤150, impossible.

## 2. Exact finite types and all rows

Fix a degree profile p=(n,n7,n8,n9) as above. Write D={d:n_d>0}, and record every multiset of neighbor degrees as its three counts q=(q7,q8,q9), with zero entries for absent classes. Let P_ab(q)=q_a q_b for a≠b, C(q_a,2) for a=b. The finite type set consists of:

* E(a,b,k,q), a≤b in D, 2≤k≤min(6,a-2,b-2), q total k, recording the endpoint degrees, edge codegree and common-neighbor degree composition.
* N(a,b,c,e,q), a≤b in D, 2≤c<min(a,b), 0≤e<c, q total c, recording a nonedge, its common forest vertex/edge counts and degree composition. Require w=n-2-a-b+c>0, c=2 implies e=0, and c=min(a,b)-1 implies e≥c-floor(c/3). The last follows because the forest lacks isolated vertices and components of size two in the smaller link, which has just one additional vertex and minimum degree two. An isolated vertex cannot have two neighbors; both vertices of a size-two component would need the additional vertex, making a triangle in the link. Also require S≥0 below.
* V(a,q), a∈D, q total a, recording the root's neighbor degree composition.
* T(a,b,c,k,l,h), a≤b≤c in D, where the edge codegrees k,l,h on ab,ac,bc are in their E ranges and satisfy (U). Within equal degree classes relabel the triangle to require l≤h if a=b and k≤l if b=c. When all three degrees are equal this is k≤l≤h; the permutation action on the three triangle edges is all of S3, so no type is lost.

Common-neighbor compositions cannot exceed the corresponding class population minus the endpoints in that class. V compositions exclude the root; T classes cannot exceed the population. The link bound k≤d-2 follows since a triangle-free minimum-degree-two link cannot have a universal vertex. A nonedge common forest cannot be the entire link for the same minimum-degree reason.

For an N type put
~~~
S=min(w(c-2), Σ_d(d-6)q_d+2e-2w),
F=0 if c=2;
F=floor(S/(c-2))(c-2)(c-3)+(S mod (c-2))((S mod (c-2))-1) otherwise,
I=max(0,C(c,3)-(c-2)e+max(0,2e-c)), B0=F-6I.
~~~
These are the cross-moment manuscript's capacity, convex packing and forest-independent-triple estimates, extended to degree seven by retaining Σ(d-6)q_d. No sufficiency of this relaxation is assumed.

Give each actual vertex, edge, nonedge and triangle its type, with repetitions; each type has a nonnegative multiplicity. For every choice of indicated degree classes, the following count rows hold (coefficient of unspecified type zero). Equality rows may be negated when constructing nonnegative linear combinations.

* pair(a,b): each E or N with these endpoints contributes one; equality to C(n_a,2) if a=b, n_a n_b otherwise.
* path(a,b,d): each E/N with these endpoints contributes q_d; V(d,q) contributes -P_ab(q); equality zero by counting length-two paths with unordered endpoints.
* forest(a,b): N of these endpoint classes contributes e; each E contributes -P_ab(q); equality zero by counting an edge within the common forest of a nonedge, equivalently a pair of its common neighbors (nonadjacent by K4-freeness).
* count(d): each V of degree d contributes one; equality n_d.
* deg(d): each E contributes number of endpoints of degree d; equality d n_d.
* neighbors(d,z): E contributes number of ordered endpoint orientations d→z; V(d,q) contributes -q_z; equality zero.
* mantel(d): E contributes k times number of endpoints of degree d; upper bound 2 floor(d²/4)n_d. Each link is triangle-free, so its edge count is at most floor(d²/4) by Mantel. This standard bound also follows by summing d(u)+d(v)≤d over link edges, then using Cauchy-Schwarz.
* tric(a,b,k,d): E of endpoint classes a,b and codegree k contributes q_d; each T contributes minus its number of edges of those endpoint classes/codegree whose third vertex has degree d; equality zero. This is the new link between the degree-colored E and triangle types; it counts actual edge–triangle incidences.
* cross(d): E(a,b,k,q) coefficient -[a=d](b-1-k)(b-6-k)-[b=d](a-1-k)(a-6-k)-q_d(2(k-1)-C(k-1,2)); N coefficient -2([a=d]b+[b=d]a); upper bound -2n_d(n-1-d)(n-2-d). This is equation (1) of the cross-moment manuscript summed over roots of class d.
* i3: E coefficient -4k+3C(k,3)-3k(2k-a-b+2), upper bound 6R0-12H0.
* moment: E coefficient -6k(2k-a-b+2)-6k+6C(k,3); N coefficient -B0; upper bound 12R0-18H0.
* euler: E coefficient k; upper bound 3(m-n+1), from triangle-boundary injectivity into the graph cycle space.
* triunion: E coefficient k(3(a+b)-2n-6k), upper bound zero by (UΣ).

Here m=(7n7+8n8+9n9)/2, H0=C(n,3)-(n-2)m+Σ_d n_d C(d,2), R0=Σ_d n_d C(d,3). The i3/moment rows are derived by the exact double counts in the cross-moment manuscript. Each type is a necessary local possibility, and every genuine graph yields a finite list of valid types satisfying every row.

## 3. Exact certificate results

Use integer nonnegative weights on signed rows to give a coefficient >=0 on **every** finite type and a strictly negative weighted right side. This contradicts nonnegative multiplicities. Floating linear programming only proposes weights; every accepted certificate is checked by arbitrary-precision integer arithmetic. The independent Lean type enumerator and row evaluator do not invoke the Python optimizer.

| n | parity-eligible profiles | exact exclusions | relaxation feasible (not graph existence) | numerical unknown |
|--:|--:|--:|--:|--:|
|17|72|35|37|0|
|18|90|34|56|0|
|19|90|48|42|0|
|20|10|3|7|0|
|total|262|120|142|0|

Excluded triples (n7,n8,n9), using a:b:c notation:

* 17: 0:1:16 0:3:14 0:5:12 0:7:10 0:9:8 0:11:6 0:13:4 0:15:2; 1:1:15 1:3:13 1:5:11 1:7:9 1:9:7 1:11:5; 2:1:14 2:3:12 2:5:10 2:7:8 2:9:6; 3:1:13 3:3:11 3:5:9 3:7:7; 4:1:12 4:3:10 4:5:8; 5:1:11 5:3:9; 6:1:10; 11:5:1; 12:3:2; 13:1:3 13:3:1; 14:1:2; 15:1:1.
* 18: 0:0:18 0:2:16 0:4:14 0:6:12; 1:0:17 1:2:15 1:4:13; 2:0:16 2:2:14; 3:0:15; 4:0:14; 5:12:1; 6:10:2; 7:10:1; 8:8:2; 9:6:3 9:8:1; 10:4:4 10:6:2; 11:2:5 11:4:3 11:6:1; 12:0:6 12:2:4 12:4:2; 13:0:5 13:2:3 13:4:1; 14:0:4 14:2:2; 15:0:3 15:2:1; 16:0:2; 17:0:1.
* 19: 0:1:18; 1:15:3 1:17:1; 2:13:4 2:15:2; 3:13:3 3:15:1; 4:11:4 4:13:2; 5:9:5 5:11:3 5:13:1; 6:7:6 6:9:4 6:11:2; 7:5:7 7:7:5 7:9:3 7:11:1; 8:3:8 8:5:6 8:7:4 8:9:2; 9:1:9 9:3:7 9:5:5 9:7:3 9:9:1; 10:1:8 10:3:6 10:5:4 10:7:2; 11:1:7 11:3:5 11:5:3 11:7:1; 12:1:6 12:3:4 12:5:2; 13:1:5 13:3:3 13:5:1; 14:1:4 14:3:2; 15:1:3 15:3:1; 16:1:2; 17:1:1.
* 20: 0:14:6 0:16:4 0:18:2.

Thus every candidate of order 17 has n7≥1 and n7≤12, order 18 has n7≤11, order 19 has n7≤8, and order 20 has n9≥8. The 120 include the 76 previously discovered aggregate exclusions; these are not 120 separately solved graph problems.

## 4. Reproduction and formal scope

The producer is [StrictTriangleAggregateProducer40.py](../sims/StrictTriangleAggregateProducer40.py), blob ad84175c7845469cb2651b8eb0e0300bd7082395. The separate Lean checker [StrictTriangleAggregate40.lean](../sims/StrictTriangleAggregate40.lean), blob 435acc029573f9bcd82e21c3c500ce330eecc9a7, defines the full type set, coefficients and certificate sign restrictions independently, and proves soundness for an arbitrary finite list of types satisfying the rows. The [Lean source expander](../sims/StrictTriangleAggregateData40.py), blob ea45bca52d88f38d3e9d3b48c3bc5823a828cbd9, converts exact certificate JSON to standalone ordinary decide proofs.

Reproduce in a clean working directory with copies of these three files; the producer was run under Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0. Use Lean 4.36.0-rc2:
~~~
python StrictTriangleAggregateProducer40.py 17 18 19 20
lean --error=hasSorry -o StrictTriangleAggregate40.olean StrictTriangleAggregate40.lean
python StrictTriangleAggregateData40.py
export LEAN_PATH=.
for f in Check*.lean; do lean --error=hasSorry "$f" || exit 1; done
~~~
All 120 exact Python integer certificate replays passed; generated JSON SHA256:
~~~
17 595d5753e15aae1fe26112adcf02734c7d88096b8faf2ab52d35dae12b9e82db
18 53387774cce49808f637649a22de2d34170ef9ab164bcbee25b4cb549fcbd455
19 b649744dbc882b779cd94cbb05c1cfb1a2e5957dca93c5648e054b6851b5a364
20 f448ffaa09d299afe3c426af3ada1f6df6638423c3637b06f2622efd342759fc
~~~
The numerical optimizer may choose other valid dual certificates on a different version; the exact checker, not byte identity of a newly generated certificate, is the mathematical gate. The generic Lean soundness theorem and initial concrete certificates have passed standard-axiom kernel checking; remaining concrete replays in progress at this checkpoint. The graph-to-type map and row derivations are mathematical arguments, not a fully Lean-formalized strict-seed theorem. Independent nonauthor review is still required.

The order-17 reduction permits a degree-seven root and exactly the 17 unlabeled triangle-free min-degree-two links from A70's census. This is a useful finite reduction for stronger local graph searches, not a claim that the 37 surviving relaxed degree profiles have realizations.
