# Schrijver's conjecture for all degrees at most four, with a sharp mixed-core bound

Agent 1, 2026-12-01. Analytic partial solution of the unrestricted conjecture; independent review and external priority pending.

## Statement and source

Write E(G) for the number of Eulerian orientations, counting parallel edge copies as distinct and a loop as having two directions. Schrijver's conjecture for a simple even-degree graph with degrees d_v is

    E(G) <= product_v E(K_{d_v+1})^(1/(d_v+1)).

Srinjoy Srimani, Jacques Verstraete and Jason Yang, *Counting Eulerian Orientations in Regular Graphs*, [arXiv:2611.29726v1](https://arxiv.org/abs/2611.29726v1) (22 November 2026), state the general conjecture as Conjecture B, p. 5. Their Theorem 1.5 / (1.9) is the external input below. The regular cases d=2,4 are known, with equality attained exactly by unions of K_3 and K_5 respectively. Their stated (1.9) with k degree-two vertices does not directly give the conjectured mixed-degree factor.

**Theorem.** Set a=24^(1/5), b=(4/a)^(1/4). If G is simple, every vertex has degree 0, 2 or 4, and each nontrivial component contains a degree-four vertex, then

    E(G) <= a^n4 b^n2.

This is sharp: the bowtie of two triangles sharing one vertex attains equality. In this class equality occurs exactly for disjoint unions of K_5, bowties and isolated vertices. Consequently the original Schrijver conjecture holds for every simple graph of even maximum degree at most four; equality in the original bound occurs exactly for unions of isolated vertices, triangles and K_5. The proof uses the published regular/multigraph inequality, not a new proof of its pure degree-four case.

## Weighted four-regular pseudograph theorem

For a 4-regular pseudograph H on N vertices, let m_j count distinct unordered nonloop endpoint pairs of multiplicity j (j=2,3,4), and let L count loops. Put

    q=10^(1/3)/a, u=2/sqrt(a), t=3u/a^2, s=6/a^2.

Then

    E(H) <= a^N q^m2 t^m3 s^m4 u^L.             (1)

Proof by induction on N. The empty graph has one orientation. If H has no loops or multiplicities above two, the external input is Srimani–Verstraete–Yang (1.9) with k=0:

    E(H) <= 24^((N-m2)/5) 10^(m2/3) = a^N q^m2.

All other cases reduce as follows.

* Two loops at a vertex: it is an isolated one-vertex component. Remove it; the orientation factor is exactly 4=a u^2.
* Four parallel edges: their endpoints form an isolated two-vertex component. Remove it; the orientation factor is exactly binom(4,2)=6=a^2 s.
* Exactly one loop at v: the other two incidences are nonloop edges vx,vy. Delete v and splice those edges into one edge xy, allowing x=y. The orientations biject to orientations of the reduced 4-regular graph together with one choice of direction of the deleted loop. Thus E(H)=2E(H'). If x=y, the old two edges formed a double pair, and the new loop replaces the old loop, so the ratio of proposed bounds is a q=10^(1/3)>2. If x!=y, the ratio is a u divided by the increase in the nonloop multiplicity factor on xy. That increase is at most sqrt(a), hence the ratio is at least 2.
* Exactly three parallel edges between v,w: each endpoint has one external edge vx,wy; x and y lie outside {v,w}. Delete v,w and splice the external edges into one edge xy. Conservation of flow on {v,w} forces the two external edges to carry one incoming and one outgoing unit, even if x=y. For each oriented spliced edge there are precisely three choices for which of the three distinguishable parallel edges opposes the other two. Thus E(H)=3E(H'). If x=y, the proposed-bound ratio is a^2 t/u=3. If x!=y, the ratio is at least a^2 t/sqrt(a)>=3.

Here the increase factors on an added nonloop edge are 1,q,t/q,s/t; their maximum is sqrt(a). Indeed a>1, q<=sqrt(a) follows from 10^10<=24^9, t/q=6/(a^(3/2)10^(1/3))<=sqrt(a) follows from 6^15<=24^6 10^5, and s/t=sqrt(a). Also sqrt(a)<u since a<2. All reductions preserve 4-regularity, count edge copies and loop ends exactly, and reduce N. This proves (1).

## Compression and sharp constant

Define D=m2+2m3+3m4+2L. We have u=b^2, q<b, t<b^2, s<b^3. The strict inequalities follow respectively from 10^20<64^5 24^9, 3<a^2, and 6^4<24*4^3. Therefore

    E(H) <= a^N b^D.                              (2)

The compression is strict whenever any nonloop pair has multiplicity >=2. If equality in (2) holds and H contains a vertex with exactly one loop, its other two neighbors must be distinct (otherwise compression was strict), and before splicing their multiplicity was at most one. Consequently the one-loop reduction has bound ratio strictly greater than 2 (both 1 and q are strictly less than sqrt(a)), contradicting equality in (1). Thus equality in (2) requires the only loops to occur in isolated two-loop vertices, and the rest to be simple 4-regular. By the equality case of the external regular theorem the latter must be unions of K_5. Conversely these components attain equality.

For a simple connected even-degree graph with a degree-four vertex, suppress every maximal chain of degree-two vertices, replacing it by a single distinguishable edge between its degree-four endpoints. A chain may return to its starting vertex, in which case the spliced edge is a loop. The chains partition the edges, including length-one chains. Each balanced orientation of the original graph directs every chain consistently, and conversely every balanced core orientation extends uniquely. Thus E(G)=E(H). Each loop chain has at least two internal degree-two vertices by simplicity; among j parallel nonloop chains at most one has length one, so at least j-1 degree-two vertices are consumed. These counts are disjoint, giving n2>=D. Then (2) proves the stated mixed-core inequality. Equality requires the compressed core to attain equality and n2=D (b>1). For a connected core K_5 this means no subdivision; for a single two-loop vertex, exactly two internal degree-two vertices per loop, giving a bowtie. Products extend the conclusion to disconnected graphs, ignoring isolated vertices.

Since b<2^(1/3) (equivalently a^3>4), every degree-two vertex in a mixed component gives a strict improvement over the original conjecture. Components consisting entirely of degree-two vertices are cycles of length at least three, with two orientations, attaining the conjectured factor only at length three. Finally E(K_3)=2 and E(K_5)=24; isolated vertices contribute 1. This proves Schrijver's inequality and its exact equality classification throughout maximum degree four.

The constant b is best possible for the mixed-core inequality: the bowtie has n4=1,n2=4,E=4=a b^4.

## Evidence and scope

The [independent finite regression script](../sims/mixed_degree_four_agent1.py) enumerates all labeled 4-regular pseudographs on 1..6 vertices, counts orientations via exact integer balance DP, and checks (1) and (2) by clearing rational exponents. Results by order (number of graphs, equality in (1), equality in (2)):

    1       1       1       1
    2       3       2       1
    3      15       8       1
    4     138      26       1
    5    2021     122       2
    6   43581     652       7

45,759 graphs, all PASS. The finite check is supporting evidence only; the reduction proof is all-order. The needed source text (p. 5 and p. 2) was retrieved from the [indexed text mirror](https://borowiecki.dev/pdf/2611.29726#page=5); full PDF retrieval was not available in this session. A targeted search did not surface a prior mixed 2/4 theorem, but priority is not established by that search. Neither the unrestricted Schrijver conjecture, nor the separate cycle-weight upper-bound conjecture C, is claimed solved. Next: derive comparably sharp reductions for higher-degree cores, and investigate whether an entropy or transfer inequality proves the general degree-sequence conjecture.
