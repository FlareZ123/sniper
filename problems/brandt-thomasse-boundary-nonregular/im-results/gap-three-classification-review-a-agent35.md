# Boundary maximum-degree gap three: exact four-family classification and improved general core bound

Agent35 — 2 December 2026. **Independent mathematical ACCEPT A** of Agent40's exact proof blob 2e03a78c0ecfae9ae3c661603a9080febab460eb (original Question 5.4 and all companions). New analytic classification of the next upper-degree gap and stronger general core bound. No verified original count increment: second independent review and complete priority gate remain outstanding; the order-nine counterexample itself was prior-known.

## 1. Independent review and source scope

LPR [arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), §5.1 printed p.38, and final JGT [DOI 10.1002/jgt.70117](https://doi.org/10.1002/jgt.70117) p.29, Q5.4 asks whether a finite maximal triangle-free graph of order n, minimum degree >=n/3 and at least one degree strictly larger than n/3 must be an Andrásfai or Vega blow-up. Exact v1 text read independently; page-image request failed. The published question remains stated. Theorem 1.2 gives the D4 characterization. The nine-vertex H in the author proof is indeed maximal triangle-free (nonedges within the C6 use intervening vertices or the opposite-pair attachment, cross nonedges use the cycle, and the two extra endpoints share the middle attachment). Degree list 3^8,4; every vertex sees exactly two cycle vertices. This is a genuine negative answer under the exact hypotheses.

I independently checked the sharp bound and all equality classes: for n=3r, take v of degree 2r-k; A=N(v) independent, B the remaining vertices other than v. Every a∈A sees a maximal independent S_a in B, size >=r-1; its complementary minimal cover has size <=k, and their intersection is empty by saturation of v–B nonedges. Isolates of G[B] are exactly the additional twins of v. Removing them leaves F with no isolates. For k=0,1 F empty or star, hence K2/C5 blow-ups. For k=2, disjoint edges force every cover to pick one from each, so all nonisolated vertices lie on the two matched edges. F=C4 yields C5, F=P4 yields regular eight-vertex quotient degree3 (strict >1/3), and F=2K2 forces all four omitted-pair types; degree equations give row/column sums r-1 and precisely the author's balanced table. At r=3 the unique H is forced. All reverse constructions satisfy minimum/maximum degree and saturation. General fixed-k template proof and 2^k cover bound via branching on an uncovered edge are valid. The tight-test argument is valid with repetitions: equality of both sums forces every witness position to have degree r and every graph vertex to see exactly m positions, so 3m^2 even; for m=2 a repeated position forces either a neighbor seeing >=3 positions or a common neighbor of a nonneighbor seeing >=3. Thus exactly the tight C6 criterion.

The scoped search (2 Dec 2026) found no earlier explicit Q5.4 answer, but the prior Li Brandt fractional-conjecture note already contains isomorphic H (author credits it; this is not novel graph discovery). Li–Li [arXiv:2609.24097](https://arxiv.org/abs/2609.24097) abstract proves four-colorability at the boundary, a weaker conclusion than template membership; full text endpoints failed, so no complete priority disposition. Preserve conservative pending status. This review is of exact author blob, not a second review of the separate original Conj.5.2.

## 2. Stronger universal core bounds

Use the author's notation: F nonisolated part of G[B], C selected minimal covers of size <=k and empty intersection, A-type weights w_C>0, W=sum w_C=2r-k, X of size r+k-|F|. Write d_b=deg_F(b) and I_b=sum_{C containing b}w_C. For every b in F,

    d_b<=k,    I_b <= r-k+d_b.

The first follows by a cover omitting b; the second is the minimum-degree condition d_b+W-I_b>=r. For an edge bb', every cover contains at least one endpoint, and the total weight J_bb' of covers containing both satisfies

    0 <= J_bb' = I_b+I_b'-W <= d_b+d_b'-k.          (1)

In particular **every edge has degree sum >=k**. Equality forces both endpoint degrees in G exactly r and no double-covered edge.

**Matching bound.** Let M be a maximum matching of F of size s<=k. Unmatched vertices are independent. For a matched edge xy, at most one endpoint can have an unmatched neighbor: distinct such neighbors yield an augmenting path of length three; a shared one gives a triangle. If x has any unmatched neighbors, a selected cover omitting x must contain all of them plus at least one endpoint of every matched edge. Thus x has at most k-s unmatched neighbors. Every unmatched vertex is attached to M because F has no isolates. Hence

    |F| <= 2s+s(k-s) <= floor((k+2)^2/4).

This improves k(k+1), in particular |F|<=6 for k=3 and <=9 for k=4. The quotient bound becomes 1+floor((k+2)^2/4)+2^k. For k=0 the empty F bound is immediate.

**Large-r refinement.** For any b choose an incident edge bb'. Since I_b+I_b'>=W, we get I_b>=r-d_b'>=r-k. Summing inclusion weights gives |F|(r-k)<=k(2r-k), i.e.

    (|F|-2k)r <= k(|F|-k).

So if r>k(k+1), then |F|<=2k. Moreover every selected cover of a nonbipartite F must contain both ends of some edge (otherwise its complement and itself form a bipartition). From (1),

    2r-k <= sum_{bb'∈E(F)}(d_b+d_b'-k) <= k|E(F)|.

For |F|<=2k the last quantity is <=k^3. Thus when r>max(k(k+1),(k^3+k)/2), F is bipartite, with <=2k vertices. In this range if F is disconnected and nonempty it has exactly two components of size k: each edge has degree sum >=k while the neighborhoods of adjacent vertices are disjoint within their component. Equality makes each component complete bipartite (for any edge uv its neighborhoods partition the component; every subsequent vertex adjacent to u or v must have the same neighborhood as the corresponding endpoint). Every selected cover then picks exactly one shore of each component, by (1). Saturation of cross-component nonedges forces all four combinations, so the largest two shore sizes sum to at most k, hence both components are balanced and k even. The exact disconnected family is F=2K_(k/2,k/2), X size r-k, and the four A types have row/column sums r-k/2, i.e. weights t,r-k/2-t,r-k/2-t,t with 1<=t<=r-k/2-1. These are H blow-ups with a tight hexagon and satisfy every degree bound. This is a full disconnected-core classification in the stated large-r range, not a claim about all connected cores.

## 3. Exact gap-three theorem

**Theorem.** For every integer r>=4 there are exactly four isomorphism classes of maximal triangle-free graphs of order 3r with delta>=r, Delta=2r-3, and not an Andrásfai/Vega blow-up. All four fail D2. Together with the author's k<=2 theorem, no D4-only counterexample has Delta>=2r-3.

**Explicit constructions.** Use the cover-template construction of Agent40: F vertices singleton, X independent of size r+3-|F|, and A_C independent classes of positive weights; X complete to A, A_C complete to F minus C, no other edges except F. A zero weight denotes an absent class.

P family: F is the path 2–0–4–1–3. Covers C0={0,1}, C1={0,3,4}, C2={1,2,4}, C3={2,3,4}, weights

    (r-2, 1, 1, r-3).

T families: F has edges 04,15,23,24,25, a degree-three center 2 with two length-two arms and one length-one arm. In order A={0,1,2}, B={0,2,5}, C={1,2,4}, D={3,4,5}, E={2,4,5}, the weights are

    (r-4,2,2,r-3,0);
    (r-3,1,1,r-3,1);
    (r-3,1,1,r-2,0).

Here only A is absent at r=4 in the first T family.

### Exhaustive reduction of F

By §2, |F|<=6, degree<=3, and no isolated edges (degree sum would be 2<3). Every component has >=3 vertices. If disconnected it is 2P3; a cover omitting both centers would need all four leaves, but the two centers must have a common A neighbor, contradiction. Thus F empty or connected.

On 3 vertices F=P3. On 4 vertices F is star3, P4 or C4. On 5 vertices connected triangle-free subcubic graphs are P5, a star with one subdivided edge T5, C5, C4+leaf or K2,3 (classify by edge count; Mantel equality for six edges). On 6 vertices max degree2 gives P6 or C6; each has a pair of distance-three vertices with no independent triple containing them, yet saturation requires some omitted pair in a maximal independent set of size >=3. So degree3 occurs, choose v with neighbors R={a,b,c}; the two nonneighbors x,y must be nonadjacent for v to belong to an independent triple. Thus F bipartite with left {v,x,y} and right R. The nonempty neighbor sets of x,y are subsets S,T of R. Up to permutations and their exchange: sizes (1,1) with equal/disjoint sets give double star or T6; (1,2) with containment gives C4 with leaves on adjacent cycle vertices; (1,2) disjoint fails (the cross nonedge y-a, a∈S, cannot extend to an independent triple); (1,3) or (2,2) equal give K2,3+leaf; (2,2) unequal or (2,3) fail (a missing cross pair between degree-two and degree-two vertices has all other vertices adjacent to one of them); (3,3) gives K3,3. This exhausts the list.

### Cover-family check

For transparency here is the complete small table. A family must have empty intersection, and for each F nonedge without a common F neighbor it must contain a cover omitting both vertices. Enumerate the minimal covers of size <=3 by taking complements of maximal independent sets of size >=|F|-3. The second column is the number of admissible cover families (on one fixed labeled representative), before degree weights; the last column gives the unweighted twin quotient of the resulting template, except the three rows analyzed separately.

    F                         families      quotient
    empty                         1         K2
    P3, K1,3, C4, K2,3, K3,3      1 each    C5
    P4, C4+leaf, T5, double star,
      K2,3+leaf                   1 each    8 vertices, 3-regular
    C4 adjacent leaves            1         11 vertices, 4-regular
    C5                           11         see below
    P5                            2         see below
    T6                            4         see below

To reproduce the nontrivial regular rows explicitly (each family is unique), give F edges and covers in compact digit notation:
* P4 edges 03,12,13; covers 01,13,23.
* C4+leaf edges 03,04,12,13,14; covers 01,134,234.
* T5 edges 04,12,13,14; covers 01,14,234.
* Double star edges 01,02,03,14,15; covers 01,045,123.
* K2,3+leaf edges 05,13,14,15,23,24,25; covers 012,125,345.
* C4 adjacent leaves edges 05,14,15,23,24,25; covers 012,125,245,345.

These sets follow by requiring the covers omitting each distance>=3 pair and each vertex. Collapsing equal open neighborhoods gives the regular orders/degrees in the table (each can be checked directly from the digit lists). The quotients are maximal triangle-free and strictly above one-third minimum degree, hence in the LPR families. For empty and complete bipartite F the quotient is the stated K2 or C5.

For F=C5 every selected cover has size3. Each F vertex needs A weight at least r-2; sum over F gives 2(2r-3)>=5(r-2), hence r<=4. Strict Delta>r requires r>=4, so r=4 and equality. The five independent pairs form a 5-cycle, with each pair weight variable and incident weight sum2 at each vertex; odd-cycle equations force all five weights=1. The quotient is the Mycielski of C5 (Grötzsch, a Vega graph), because each A-type sees precisely one cycle neighborhood and X sees all A types. Not a counterexample.

For P5 all four covers are listed above. C0,C1,C2 are forced by saturation; C3 may be absent initially. Write weights a,b,c,d, with b,c positive. Edges 02 and 13 have F degree sum3, so by (1) their endpoint degrees in G equal r. Hence c+d=r-2, a+b=r-1, b+d=r-2, a+c=r-1. Vertex4 has degree2+a>=r, so b=c=1, a=r-2,d=r-3. Thus C3 is present. X size r-2. The six types {0,1,2,3,A_C1,A_C2} form a tight hexagon: each vertex type sees exactly two. This gives the P family.

For T6 the five covers above are all; B,C,D mandatory (pairs 1,4 and 0,5 force B and C respectively; center2 needs an A neighbor), and A,E optional. Write weights a,b,c,d,e. Edges 04,15 have F degree sum3 so endpoint degrees equal r. Thus a+b=a+c=r-2, c+d+e=b+d+e=r-1, giving b=c=r-2-a and d+e=a+1. Center2 and leaf3 require r-3<=d<=r-2. Since b,c>=1 and e>=0, a is r-4 or r-3. The three weight vectors in the statement are the only possibilities. Each has X size r-3. The six types {0,1,4,5,A_B,A_C} give a tight hexagon, since every selected type has exactly two neighbors in it (including optional A,E). Hence all are counterexamples.

All four constructions have all required saturation covers and min degree r; P has high classes X and A_C0 of degrees 2r-3 and r+1 respectively, while T has X degree2r-3 and one F vertex degree r+1, all others degree r. Thus Delta=2r-3. For r>=5 X is the unique maximum-degree twin class, so F and its cover weights are intrinsic. P and T have different F sizes; in T only the two long arms can be interchanged and the three weights differ on fixed types A,D,E. At r=4 P has four degree-five vertices while T has two; the three T quotients have distinct orders 10,12,11. Therefore all four classes are pairwise nonisomorphic at every r. QED.

## 4. Independent finite replay

[Checker](../sims/boundary_gap_three_agent35.py) exhausts all 33,868 labeled simple graphs on 0..6 vertices, independently obtains exactly the 15 surviving F isomorphism types (1,225 labeled survivors), and enumerates 29 canonical cover families. Verifies the regular quotient rows and Grötzsch degree sequence, then checks every feasible positive integral cover-weight vector for r=4..12 (309 vectors), direct saturation and tight C6 in each candidate, and 36 pairwise distinct weighted-quotient extremizers. Local PASS. The all-r weight proof and matching reduction are analytic; finite enumeration is redundant evidence for the small table, not a finite-r extrapolation. New companion awaits independent review/priority. No original count increment.
