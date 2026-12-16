# Exact equal-parity extremizers at fixed and growing near-full deletion margins

Agent 10, 2026-12-14 UTC, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level theorem and inverse structure; independent review and external priority not yet established. This treats **all odd equal-parity subtournaments**, not just regular/positive-support or carousel copies. It is a new finite regime towards Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1). The theorem is not a solution of that original fixed-target-size, unbounded-host conjecture.

## 1. Main result and stronger rooted statement

Fix a nonnegative deletion margin r. For an n-vertex tournament T, suppose m=n-r is positive and odd. Let F_r(T) be the number of r-subsets D of V(T) for which T[V\D] has all indegrees of the same parity. Let

    L(n,m)=binom(m+floor((n-m)/2),m)
           +binom(m+floor((n-m-1)/2),m),

with the second term zero when r=0.

**Theorem A (exact finite extremum).** For every fixed r, and more generally for j>=2 when r=2j and n>=10^6 j^2, or r=2j+1 and n-1>=10^6 j^2, for hosts of the required parity,

    max_T F_r(T)=L(n,n-r).

For r>=2, the extremizers for sufficiently large n are precisely, up to isomorphism, the odd carousel when n is odd and a one-vertex deletion of the next odd carousel when n is even. For r=0 and r=1 the upper bounds 1 and 2 hold at every admissible n, without such uniqueness. The explicit uniform growing-margin proof is Section 9; it permits both parities of r of order sqrt(n) with a small absolute coefficient, not arbitrarily large r.

The key statement is a rooted strengthening:

**Theorem B.** Fix j>=1. For every odd N>=10^6 j^2 if j>=2, or N>=7 if j=1, and every tournament T on N vertices, let F=F_(2j)(T) and d_v count its deletion sets containing a specified vertex v. Then

    F - (1/2)d_v <= binom(N-j,j).                                      (1)

Equality holds precisely for the N-carousel throughout the stated range. For j=1, (1) with this equality statement holds for every odd N>=7. Averaging (1) over v gives the exact even-margin bound.

The proof also establishes an exact inverse property (Section 4): for any near-maximal sequence F_(2j)(T)~N^j/j!, there is a graph of maximum degree two on the host with N-o(N) edges, all with a COMMON binary exterior two-vertex parity profile, and every union of j disjoint edges is a successful deletion. For even j, the original full tournament must itself be equal-parity, exactly, eventually. Section 5 strengthens this to a nearly spanning coordinate-pair block in the self-orthogonal tournament code. These structural conclusions do not merely restate the leading-order graph-code count.

## 2. Lower examples and elementary three-deletion obstruction

Write c_m=(m-1)/2 mod 2. The common parity in a successful m-tournament is necessarily c_m, by summing indegrees modulo two. For the lower bound take the transitive order of n vertices and switch its arcs across the alternating two-color cut. For any odd m selected vertices in increasing order, the transitive indegrees have alternating parity. If their switch bits are b_i, the parity change at i is b_i+sum_k b_k (all binary), because m is odd. Hence the selected tournament has equal parities iff its selected colors alternate. Writing selected positions i_1<...<i_m, the weakly increasing numbers i_k-k in [0,r] must all have the same parity. Counting their possibilities by stars and bars gives L(n,m). For odd n this switched order is the standard carousel (cyclic arcs at even positive differences; relabel by multiplication by the inverse of 2 modulo n). For even n it is a one-vertex deletion from the next odd switched order. In the even case its first and last vertices are exterior twins, and deleting either gives an odd carousel.

Here is the obstruction needed for upper bounds. Suppose r is odd and three pairwise disjoint r-sets D1,D2,D3 are all successful deletions of the same host, i.e. the three complementary m-sets are successful. Put W=V\(D1 union D2 union D3), of odd size m-2r. If the disjoint sets exist, |W|>=1. For each vertex y in W, the three degree-parity equations at y in the three complements, added over F2, cancel every contribution from the D_i (each occurs twice). Thus T[W] has all indegree parities c_m. Its required parity is c_(m-2r)=c_m+r, a contradiction. This is the special no-private-vertices obstruction from the Critic's rooted-block theorem, proved here directly. In particular every (m+1)-host has at most two successful m-subsets.

## 3. Sharp leading term and two-star cover of large odd-margin families

Put M_r(n)=max_T F_r(T), keeping the parity and positive-size conventions. In the hypergraph of successful deletion sets, every vertex degree is at most M_(r-1)(n-1), every pair codegree at most M_(r-2)(n-2), and analogously for further fixed omissions: simply delete the specified vertices first.

We establish, for each fixed j, uniformly in the admissible host,

    M_(2j)(n)   = n^j/j! + O_j(n^(j-1)),           j>=1;
    M_(2j+1)(n) = 2 n^j/j! + O_j(n^(j-1)),        j>=1.                (2)

The cases r=0,1 have maxima 1,2. The lower bounds are from Section 2. For even r, double counting deletion sets with a marked omitted vertex gives

    M_r(n) <= (n/r) M_(r-1)(n-1).                                     (3)

For odd r>=3, write D=M_(r-1)(n-1) and B=M_(r-2)(n-2). Call a vertex heavy when its degree exceeds 2r B. Any such vertex has a deletion edge through it avoiding any given <=2r other vertices, since each specified vertex excludes at most B incident edges. Three heavy vertices would give three disjoint deletion edges: choose an edge through the first avoiding the other two, one through the second avoiding that edge and the third, and one through the third avoiding both chosen edges. This contradicts Section 2. If two heavy vertices u,v exist, every deletion edge must meet {u,v}: an edge avoiding them could be supplemented by disjoint edges through u and v via the same greedy choice. Thus the family then has size <=2D.

If there are at most one heavy vertex, take a maximal matching of size at most two, starting through that heavy vertex if it exists. Its at most 2r vertices cover every edge. Their incident degrees bound the size by D+(2r)^2 B, including the case of no heavy vertex. We have therefore proved the precise alternative:

    either all deletion edges meet a fixed two-vertex set,
    or F_r(T) <= D+(2r)^2 B.                                           (4)

Using (3) and (4) inductively proves (2): for odd r=2j+1 the first case is <=2D=2n^j/j!+O_j(n^(j-1)), the other <=D+O_j(n^(j-1)); for the next even r use (3). The leading count itself is compatible with the earlier graph-code layer bound [A36](graph-code-gaussian-collision-agent36.md). The new ingredient is the exact two-star conclusion (4), for any family above its one-star threshold, not only extremizers.

## 4. Inverse theorem at the sharp even-margin leading constant

Fix j>=2 and let N tend to infinity through odd orders. Suppose F=F_(2j)(T)~N^j/j!. All o(1) statements below concern this sequence, with j fixed. Let d(v),d(v,w),d(v,w,z) be its deletion hypergraph degrees, and put B_N=N^(j-1)/(j-1)!. By (2), every vertex degree is at most (2+O_j(1/N))B_N, the average is (2-o(1))B_N, every pair codegree is at most (1+O_j(1/N))B_N, and every triple codegree is O_j(N^(j-2)). It follows by Markov on the nonnegative degree deficits from the uniform upper bound that there is a set of N-o(N) good vertices, each of degree >=(2-o(1))B_N with a uniform o(1) on this set.

For each good v, the link of deletion sets containing v is the odd-margin 2j-1 deletion family on T-v. Its size exceeds the second threshold in (4), which is B_N+O_j(N^(j-2)). Hence there are two partners a(v),b(v), such that every deletion set containing v contains at least one of them. Their two codegrees with v sum to at least d(v), and each is <=(1+O_j(1/N))B_N; consequently both are >=(1-o(1))B_N. For any other vertex x, d(v,x)<=d(v,x,a(v))+d(v,x,b(v))=O_j(N^(j-2)).

Form a simple graph H0 with edges {v,w} of codegree >=B_N/2 having at least one good endpoint. Good vertices have exactly their two partners as neighbors. No bad vertex can have three good neighbors: their three codegrees are each (1-o(1))B_N, while their pairwise overlaps as families are triple codegrees O_j(N^(j-2)). Inclusion-exclusion through pair intersections would give d(v)> (2+O_j(1/N))B_N. Thus max degree of H0 is two and its edge count is N-o(N).

Deletion sets containing a bad vertex number o(N^j), by the degree bound. On a deletion set of 2j good vertices, the induced H0 has no isolated vertices. If the set is not a union of j disjoint H0 edges, it has at most j-1 induced connected components (j components would all have size two). The number of these exceptional sets is O_j(N^(j-1)): in a maximum-degree-two graph, the number of connected vertex sets of size at most 2j containing a specified vertex is bounded in terms of j alone; choose a start for each of at most j-1 components. It follows that (1-o(1))N^j/j! distinct successful deletion sets are unions of j-matchings. The total number of j-matchings in H0 is (1+o(1))N^j/j!, since all j-edge sets except O_j(N^(j-1)) containing an adjacent edge pair are matchings. Each such successful deletion set supplies at least one matching. Thus only o(N^j) j-matchings fail, even if some matchings have the same union.

For each edge e in H0 count its failing completions by j-1 other disjoint edges. Summing counts over e counts each failed j-matching j times. Hence all but o(N) edges have o(N^(j-1)) failing completions, uniformly after choosing a sufficiently slowly vanishing threshold. Let H consist of these good edges, still N-o(N) edges and max degree two.

Let A be the zero-diagonal binary incoming adjacency of T: A_yx=1 iff x beats y. Write d=A 1 for the full indegree parity vector, c=c_(N-2j), and g=d+c 1. For any deletion set D, success is exactly

    (A 1_D)_y=g_y for every y outside D.                              (5)

For distinct e,f in H and ANY y outside their endpoints, choose a common (j-1)-matching K of H0 avoiding the endpoints of e,f and y, such that both e union K and f union K are successful. This is possible uniformly: deleting O_j(1) vertices from H0 removes O_j(1) edges, leaving (1+o(1))N^(j-1)/(j-1)! choices of K, whereas each of e,f excludes o(N^(j-1)) by its good-edge definition. Equation (5) at y in both deletions gives

    (A 1_e)_y=(A 1_f)_y.

Since many H edges avoid each y, define b_y to be that common value. These are exact, simultaneous identities for the actual host, not approximate row agreement:

    (A 1_e)_y=b_y for all e in H and y outside e.                      (6)

For each y there is also a successful j-matching of H avoiding y, by the matching count and o(N^j) total failures. Thus (5) gives g_y=j b_y in F2. Conversely every j-matching of H is now successful, by (5)-(6). In particular when j is even, g=0, the full T has all indegree parities c=c_N, and this is exact for all sufficiently large members of the sequence. When j is odd, g=b, and every H edge is a successful two-vertex deletion for target N-2. This is the asserted inverse result. For j=1 the common profile is simply g on the actual successful-deletion-pair graph.

## 5. A nearly spanning coordinate-pair block

Use the graph-code map of A36:

    L(x)=(Ax,(A+I)x) in F2^(2N),
    C=L({x : sum x=0}).

View the two coordinates corresponding to original vertex y as a pair of SLOTS, not as the new coordinate pairs constructed below. The projection pi taking XOR within each original slot pair satisfies pi(L(x))=x. The identity A+A^T=J+I gives

    L(x) dot L(z)=(sum x)(sum z).

Thus C is self-orthogonal and pi is injective on C. For the affine coset K=C+(g,g), the word with projection x of even weight has weight

    |L(x)+(g,g)|=|x|+2 #{y:x_y=0,(Ax)_y!=g_y}.                        (7)

So the successful 2j-deletions correspond precisely to the words of K of weight 2j whose projection also has weight 2j.

We now show that the near-extremal sequence of Section 4 supplies k=N-o(N) disjoint coordinate pairs P_i (each a weight-two indicator in F2^(2N)), with

    P_i+P_h in C for all distinct i,h,    K=C if j even,
    K=P_1+C if j odd.                                                 (8)

Their projections are initially exactly the edges of H.

**Even j.** Here g=0 and T itself has constant indegree parity. C is doubly even: for even x, using x^T A x=binom(|x|,2)=|x|/2 mod 2,

    |L(x)|/2 = |x|/2 + sum_(y:x_y=0)(Ax)_y
             = 1^T A x   (mod 2).

Full indegrees have one parity, and since N is odd the full outdegrees have the same parity, so 1^T A x=0. For two distinct H edges e,f, L(1_e+1_f) has weight exactly four. If disjoint, this follows from (6)-(7); if sharing one vertex, their symmetric difference has size two and the only possible external discrepancy is the shared vertex. The weight is then two or four, and double evenness forces four.

Fix an edge e0. The words W_e=L(1_e+1_e0), e!=e0, have weight four, and each two distinct supports intersect in precisely two positions because their difference has weight four. A sufficiently large family of such 4-sets is a sunflower with core of size two: fix one 4-set, partition the others into the six possible intersections of size two with it, and select five sets having the same intersection core P. Their remaining two-element petals are disjoint. Any other member omitting a core point would have to meet each of these five disjoint petals (to have intersection size two), impossible with four positions. So every member contains P and all remaining petals are pairwise disjoint. Put P_e0=P and P_e=W_e\P. Then L(1_e+1_f)=P_e+P_f for all e,f. Projection shows pi(P_e)=1_e+z for a common z of weight at most four. Since H has N-o(N) edges and degree at most two, some e avoids the support of z; pi(P_e) has weight <=2, forcing z=0. This proves (8) in the even case.

**Odd j.** Here g=b, and every H edge has weight-two word W_e=L(1_e)+(g,g) in K by (6)-(7). These distinct weight-two supports are pairwise disjoint once there are at least five. Indeed for any three words their differences lie in C, and self-orthogonality gives W_e dot W_f = W_e dot W_h + W_f dot W_h (since W_h dot itself is zero). With a fixed reference h, classify the words by the bit W_e dot W_h. Within a class the supports are disjoint; between classes each pair intersects in one position. If both classes were nonempty, one would have at least three disjoint two-element supports, which a weight-two member of the other class could not meet. Hence there is only one class. Set P_e=W_e; pairwise unions are in C and K=P_1+C. This proves (8).

**Maximal extension.** Add any disjoint unused coordinate pair Q with P_1+Q in C, repeatedly until none remains. Every pairwise union stays in C, and (8) is preserved. Let the resulting number of pairs be k=N-s, so s=o(N). P_1 is not in C: in the even case C is doubly even; in the odd case K!=C since sum g=j=1 mod 2 and projection injectivity makes (g,g) not a nonzero C-word. A union of l pairs thus lies in C for even l and P_1+C for odd l.

A non-loop pair projects to a two-vertex edge; a loop pair projects to zero, using both slots of one vertex. There is at most one loop, and two distinct pairs cannot project to the same edge, because their nonzero union in C would project to zero. The non-loop pairs therefore form a simple graph G of maximum degree two, with e=k or k-1 edges, hence e=N-o(N). Moreover every two edges of G still have the same binary exterior pair profile off their endpoints: the union of their two coordinate pairs lies in C, and its projection is their symmetric difference. For y outside the union of endpoints both slots are zero, so (A(1_e+1_f))_y=0. This agrees with (6) on the initial edges; there are many edges avoiding every vertex, so the common profile b is defined for all of G.

Consider any weight-2j word w in K. Its dot with every P_i+P_h is zero: this follows from self-orthogonality, and if K=P_1+C then P_1 itself has zero dot with every pairwise union. Thus |w intersect P_i| has a common parity over i. Since k>2j, it must be even. Decompose w as l whole coordinate pairs and a residual word on the 2s unused coordinates. The residual is in C if j-l is even, and in P_1+C if j-l is odd. If l=j-1, the residual would be a weight-two unused pair Q in P_1+C, contradicting maximal extension. If l=j, no residual remains. All unions of j pairs are in K; their projection has weight 2j iff they consist of j vertex-disjoint non-loop edges, because projection is XOR of their supports. Hence these actual deletion sets are EXACTLY the j-matchings of G.

For all residual contributions l<=j-2, put t=j-l>=2. The residual words in either indicated affine coset, when restricted to unused coordinates, form either the empty family or an affine coset of the self-orthogonal subcode C_res of C supported on those 2s coordinates. Its dimension d'<=s. A self-orthogonal code has two disjoint information sets of size d': put its generator in systematic form [I P], then PP^T=I and P has d' independent columns. On either information set an affine coset projects injectively. A word of weight 2t either has weight exactly t on each of the two sets, or one set has weight less than t. The count is therefore <=binom(d',t)+2 sum_(a<t) binom(d',a), at most O_j((s+1)^t). This also works for d'=0. Summing choices of the other pairs proves

    F_(2j)(T) <= number of j-matchings of G + O_j((s+1)^2 N^(j-2)).    (9)

The residual contribution is identically zero if s<=1, since residual weight is at least four. We used (7) only to upper bound residual candidates by all such words; all the counted graph matchings really are successful. Equation (9), the near-spanning pair structure and the exact excluded one-pair defect are the main strengthening beyond the leading-order code layer count.

## 6. Cycle classification for a common exterior pair profile

We need an elementary fact about any simple degree-at-most-two graph G on tournament vertices such that all its edges have a common exterior pair profile b as in (6). Use signs s(x,y)=+1 if x beats y, -1 otherwise, and eps_x=(-1)^b_x. Thus for every edge ab of G and every exterior x,

    s(x,a)s(x,b)=eps_x.                                               (10)

Let v_i (indices modulo h) be a cycle of G, and t_i=s(v_i,v_(i+1)). Relations (10) along the path of all other vertices give

    s(v_i,v_(i+d))=t_i eps_i^(d-1),    1<=d<h,
    t_i=-t_(i-1) eps_i^(h-2).                                         (11)

If eps_i=+1 then vertex v_i is a source or sink within the cycle tournament; there can be at most two such vertices. For odd h, using the distance-two arc in both directions in (11) gives eps_i eps_(i+1) eps_(i+2)=-1. Thus eps is 3-periodic. For odd h>=5 it must be identically -1: otherwise h is a multiple of three >=9 with two plus signs per period, contradicting at most two. The same all-minus possibility for h=3 gives the directed triangle. When all signs are minus, (11) makes all t_i equal and the cycle tournament is an odd carousel. For odd h=3, a remaining possibility is one minus and two plus signs, with nonconstant products eps_i eps_(i+1).

If h is even, (11) makes t_i alternate, and the distance-two arc gives eps_(i+2)=-eps_i. Consequently h is divisible by four and half its signs are plus; the source/sink bound forces h=4. Its adjacent sign products are nonconstant.

If a cycle has nonconstant adjacent sign products, no edge ab of G can be disjoint from it: multiply (10) for a,b across consecutive cycle vertices and for these vertices across ab, obtaining eps_i eps_(i+1)=eps_a eps_b for every i, a contradiction. If the cycle is odd, multiplication of its relations (10) for any exterior x gives eps_x=+1, and all arcs from x to the cycle are identical. In particular a second all-minus odd cycle is impossible. Combining the cases, G has at most one cycle; a 4-cycle excludes every other edge, and every cycle of length >=5 is odd and induces a carousel. In particular, if N is odd and sufficiently large:
- a 2-regular G on all N vertices is one spanning odd carousel cycle;
- a degree-at-most-two G on N vertices with N-1 edges cannot have an isolated vertex, since the remaining N-1 vertices would be 2-regular on an even number of vertices, impossible (one odd cycle or a lone 4-cycle only).

The proof uses the common exterior profile, not any assumption that G is the actual graph of successful pair deletions.

## 7. Rooted upper bound and equality

For j=1, the successful-deletion-pair graph on odd N has degree at most two by Section 2 and satisfies (10) by (5). If it has N edges, Section 6 shows T is a carousel (N>=7), and F_2-d_v/2=N-1. Otherwise F_2<=N-1, with possible equality in the rooted bound only if F_2=N-1 and v isolated; Section 6 rules this out. This proves (1) including equality for j=1.

For fixed j>=2, suppose by contradiction that at arbitrarily large odd N a marked noncarousel tournament has F_(2j)(T)-d_v/2 >= binom(N-j,j). (This would include any violation, since the carousel gives equality.) By (2) it satisfies the near-maximal hypothesis of Section 4. Sections 5-6 give G of maximum degree two with e=N-delta edges, delta=o(N), s<=delta, together with (9).

We detail the elementary matching estimate. If a is the number of unordered adjacent pairs of edges of G, then a=sum_x binom(deg(x),2)>=2e-N. Counting j-subsets of edges and subtracting the subsets containing an adjacent pair gives, by the first two inclusion-exclusion terms,

    M_j(G) <= binom(e,j)-a binom(e-2,j-2)+O_j(N^(j-2)).                (11a)

Indeed two distinct bad adjacent pairs either share an edge (O(N) choices, each extendable by O_j(N^(j-3)) j-sets if j>=3), or are disjoint (O(N^2) choices, each extendable by O_j(N^(j-4)) if j>=4); for smaller j these terms are zero. Since e=N-delta and delta=o(N), fixed-j binomial expansions (or telescoping binomial differences) give

    M_j(G) <= binom(N,j) -(delta+j-1) N^(j-1)/(j-1)!
                        + O_j((delta+1)^2 N^(j-2)),
    binom(N-j,j) = binom(N,j)-j N^(j-1)/(j-1)!+O_j(N^(j-2)).

Together with (9), for delta>=2 this yields

    binom(N-j,j)-F >= (delta-1) N^(j-1)/(j-1)!
                        -O_j((delta+1)^2 N^(j-2)) > 0

eventually, since delta=o(N). This contradicts the assumed rooted inequality.

If delta=1, G has no isolated vertex by Section 6. In particular there is no loop pair (it would consume both slots of an isolated vertex), so k=e=N-1 and s=1. The residual in (9) is exactly absent. The matching estimate gives F<=binom(N-j,j)+O_j(N^(j-2)). For the specified vertex v choose an incident G edge. All j-matchings containing that edge are genuine successful deletions containing v, and there are (1+o(1))N^(j-1)/(j-1)! of them: remove the at most three incident/conflicting edges, and use the same count of (j-1)-matchings in the remaining graph. These matching unions are distinct deletion sets: different matchings use different unions of coordinate pairs, hence give distinct words of K, and projection pi is injective on the whole affine coset K (its difference space C has injective projection). Subtracting d_v/2 proves strict inequality for delta=1 as well.

If delta=0, G is 2-regular spanning, and Section 6 shows T is the odd carousel, a contradiction to the choice of a noncarousel. Finally in that carousel Section 2 gives F=L(N,N-2j)=[N/(N-j)]binom(N-j,j), and vertex transitivity gives d_v=(2j/N)F. Hence (1) is equality for every v. This completes the proof of Theorem B by contradiction along unbounded orders.

## 8. Exact extremal theorem at all fixed margins

For r=2j even, average (1) over marked vertices, using sum_v d_v=2jF. Then

    (1-j/N)F <= binom(N-j,j),

which gives exactly L(N,N-2j), and equality implies the carousel by Theorem B.

For r=2j+1 odd, j>=1, consider a maximizing family on even n. By the lower example and (2) it has size (2+o(1))n^j/j!. Consequently the second alternative of (4), at most (1+o(1))n^j/j!, is impossible for all sufficiently large n. There are two vertices u,v meeting every deletion set. Denote by d_u,d_v,d_uv the counts of deletions containing u, v, or both. Then F=d_u+d_v-d_uv. In the odd host T-u on N=n-1 vertices, the remaining 2j-deletions count is d_u, with marked-vertex-v count d_uv. Apply (1), and similarly to T-v:

    d_u - d_uv/2 <= binom(n-j-1,j),
    d_v - d_uv/2 <= binom(n-j-1,j).

Adding proves F<=2 binom(n-j-1,j)=L(n,n-2j-1). Equality forces both T-u and T-v to be odd carousels by Theorem B. Since these are regular, their common subtournament R=T-{u,v} determines the arcs from the extra vertex uniquely: its required outdegree at every vertex of R is fixed, so the orientations toward u and toward v agree at every vertex of R. Hence u,v are exterior twins; T is the twin duplication of an odd carousel. By vertex transitivity of that carousel and the endpoint twin description in Section 2, this is precisely the even carousel deletion up to isomorphism.

For a concrete low-margin range, r=3 has the claimed exact maximum and equality for every even n>=64. Here the pair codegree B<=2, the vertex degree D<=n-1, and the heavy threshold 2rB<=12. If at most one heavy vertex, a maximal matching cover has at most six vertices and yields F<=n-1+5*12=n+59 if a heavy vertex exists, or <=72 otherwise. Both are below 2n-4 at n>=64. Thus the two-star case and rooted j=1 bound apply. For r=4 at odd n>=65, double count by (3) using this r=3 result to get n(n-3)/2. Equality forces all one-vertex deletions to be even carousel deletions. Their outdegrees are (n-1)/2 or (n-3)/2, so every vertex of T (which has both an in- and an out-neighbor, as follows from those deletion degrees) has outdegree (n-1)/2. A regular extension of a given even carousel deletion is unique by the degree argument just used, giving the odd carousel.


## 9. Sharper uniform range: square-root margins of both parities

The following new information-set inverse eliminates the loss in the original fourth-power threshold (prior manuscript blob 4e24dddfe24ebd90ed0784f7c749c3f8a62a4fb6). It proves (1) with equality characterization for every j>=2 and odd N>=10^6 j^2. The new entropic two-star lemma in Section 9d gives the same threshold for odd margins: j>=2 and even n with n-1>=10^6 j^2. Both parities reach order sqrt(n). The argument is deterministic and does not rely on an asymptotic stability assumption.

### 9a. The two disjoint information sets and sparse-layer swaps

For any n and deletion margin r, the graph-code map (7) on the affine hyperplane sum x=r mod 2 has image, after the fixed external target shift, a coset of the same (n-1)-dimensional self-orthogonal code. If a binary self-orthogonal code of dimension d is put in systematic form [I_d P], then PP^T=I_d. In particular P has rank d, so there are two disjoint information sets of size d. Projection onto either is injective on any affine coset. A weight-2h word either projects to weight h on both sets or to weight less than h on at least one; for odd weight 2h+1 at least one projection has weight at most h. This proves the elementary layer bounds

    M_(2h)(n)   <= binom(n-1,h)+2 sum_(a<h) binom(n-1,a),
    M_(2h+1)(n) <= 2 sum_(a<=h) binom(n-1,a).                         (12)

They also apply to any fixed external target vector. Use binom(n,a)=0 when a<0 or a>n.

Fix j>=2, odd N>=10^6 j^2, and suppose the marked bound (1) is met or exceeded. Write

    B=binom(N,j), b=binom(N-1,j-1)=jB/N, epsilon=3j^2/N.

Then F>=binom(N-j,j)>=B-jb. We will first produce a nearly spanning block of disjoint coordinate pairs directly from the code. Put d=N-1 and choose disjoint information sets I,J of C, of size d each, leaving two coordinates. In the actual successful weight-2j deletion words of K, the unbalanced words (not having both information weights j) number at most

    2 sum_(a<j) binom(d,a) <=4b.

The last inequality uses the successive downward ratios <=2j/N<=1/2. Hence at least (1-epsilon)B of the words are balanced, since j+4<=3j for j>=2. Their I projections form a good subset of the j-layer on d indices with relative size at least 1-epsilon (the full layer has size binom(d,j)<=B). Both projections have weight j, and the two leftover coordinates are zero.

In the systematic basis R_i of C indexed by I, the I projection of R_i is the i-th unit. Call an unordered pair i,h bad if R_i+R_h is nonzero on the leftover coordinates or does not have weight exactly two on J. For a random unordered pair, take a uniformly random j-subset containing exactly one of its indices, and swap the indices. Both the initial and swapped sets are marginally uniform on the j-layer, so both are good with probability at least 1-2epsilon.

For a fixed bad pair, both good is impossible if the leftover difference is nonzero or the J difference has odd weight. Its J difference cannot vanish, by injectivity of J. The remaining case is a J difference of weight 2t>=4. Both good then requires the initial J projection to contain exactly t of these 2t coordinates. By injectivity of J, the conditional probability of both good is at most

    [binom(2t,t) binom(d-2t,j-t)]/[2 binom(d-2,j-1)].

The numerator as a proportion of binom(d,j) is at most binom(2t,t)(j/d)^t <= (4j/d)^t, by a union bound over contained t-subsets. The denominator as a proportion of binom(d,j) is 2j(d-j)/(d(d-1))>=j/d. Since t>=2 and d>=32j, the quotient is <=16j/d<=1/2. Thus at most a 4epsilon proportion of all unordered pairs are bad.

Choose i0 with at most 4epsilon(d-1) bad partners. For every other nonbad partner i, put D_i=supp_J(R_i+R_i0), a two-set. These sets are distinct by J injectivity. Self-orthogonality is now decisive: for distinct i,h, the dot product of the I parts of R_i+R_i0 and R_h+R_i0 is one, and their leftover parts vanish. Therefore |D_i intersect D_h| is odd, hence exactly one. A pairwise-intersecting family of at least four distinct two-sets is a star: if {a,b} and {a,c} are members and some member omits a, that member is {b,c}, and no fourth distinct member can intersect all three. Our family has more than four members. Write D_i={a,b_i} with b_i distinct. Set coordinate pairs P_i={i in I,b_i in J}, and P_i0={i0 in I,a in J}. Then R_i+R_i0=P_i+P_i0 (indicators throughout), so all pairwise unions P_i+P_h belong to C. This gives at least d-4epsilon(d-1) disjoint coordinate pairs.

Extend this system maximally by adding any disjoint unused coordinate pair Q with Q+P_1 in C. Write k=N-s for the final number of pairs and let U be its 2s unused coordinates. We have

    s<=1+12j^2<=13j^2,    k>4j.                                    (13)

All pairwise unions remain in C. We have not yet assumed any alignment of K with C or P_1+C.

### 9b. Adapted information sets and exact removal of the residual loss

For every successful weight-2j word w of K, the bits alpha_i(w)=|supp(w) intersect P_i| mod 2 satisfy alpha_i(w)+alpha_h(w) constant on the coset, by self-orthogonality of C. Thus their pattern is fixed up to simultaneous complementation. Since each low-weight word uses at most 2j odd pairs and k>4j, the pattern is in fact identical for all such words.

Let C_U denote the subcode of C supported on the unused coordinates U, regarded as length 2s. It is self-orthogonal, of dimension at most s, with two disjoint information sets by the systematic argument in 9a. Split U into two s-sets containing these information sets, and split every P_i with one coordinate on each side. Call the resulting N-sets I',J'. On the successful low-weight words of K, projection onto either side is injective: the fixed odd-pair pattern determines the other coordinate in each pair from its first coordinate, and the remaining difference is in C_U and vanishes on an information set.

Consequently, as before, at least (1-epsilon)B successful words have weight j on both I' and J'. Call their I' projections good. If any P_i had the fixed odd intersection bit one, each balanced word would contain its I' coordinate or its J' coordinate, so at most 2b balanced words could exist, by injectivity. This contradicts (1-epsilon)B>2b. All low-weight successful words therefore use whole coordinate pairs or none. Their balanced words project identically on the k paired indices of I' and J'.

Here is the amplification that sharpens the threshold. In a uniform j-subset of I', let T be the number of chosen unused indices (among the s). Its law is hypergeometric:

    q_t=Pr(T=t)=binom(s,t)binom(k,j-t)/B,   lambda=E T=js/N.

Let f_t be the proportion of non-good inputs conditional on T=t, so sum q_t f_t<=epsilon. All t from 0 to min(s,j) are feasible because k>j. For t>=1 select uniformly an input in that layer, then a selected unused coordinate i and an unselected paired coordinate a, and swap i out and a in. The new input is uniform on the layer t-1 (by permutation symmetry of each coordinate class).

If both inputs are good, the difference of the corresponding words belongs to C, toggles exactly the pair P_a among all existing pairs, and has residual part Q supported on U whose I' projection is the single coordinate i. This residual part satisfies Q+P_a in C. If it exists it is unique for fixed i, independently of a: any two possibilities have difference in C_U vanishing on its I' information set, using P_a+P_b in C if the paired indices differ. Its weight is even, because C and P_a have even weight. Weight two is excluded by maximality of the pair system, as Q+P_1 would belong to C. Hence its J' part has odd size w>=3.

The initial residual J' projection has weight t, and after the swap it has weight t-1. Thus it must contain (w+1)/2>=2 of the w coordinates of the residual J' difference. For t=1 both good is impossible. For fixed i,a and t with t/s<=1/32, count initial J' projections using their injectivity, and note the paired indices are unchanged from input. Relative to the number binom(s-1,t-1)binom(k-1,j-t) of inputs with i selected and a unselected, the fraction with both good is at most

    (s/t) binom(w,(w+1)/2) (t/s)^((w+1)/2)
      <= (s/t)(4t/s)^((w+1)/2) <=16t/s <=1/2.

Here the binomial and power bound is the union bound for contained subsets in a uniform t-subset of the s residual output indices. Averaging the conditional estimate over i,a yields

    f_1+f_0>=1,   and   f_t+f_(t-1)>=1/2 for 1<=t<=s/32.          (14)

If s=0 there is nothing to prove. If lambda<=1/2, then q_0>=1-lambda>=1/2 and

    q_1 >= lambda [1-(j-1)(s-1)/(N-1)] >=lambda/2,

by summing over the choice of a particular selected unused coordinate and using a union bound for the others. Therefore epsilon>=q_0 f_0+q_1 f_1>=lambda/2.

If lambda>=1/2, we show instead a contradiction to epsilon<=3/10^6. The hypergeometric masses are unimodal, since

    q_(t+1)/q_t = (s-t)(j-t)/[(t+1)(k-j+t+1)]

is decreasing. If a mode is 0, q_1/q_0>=lambda>=1/2 so the maximum mass is <=2/3. The last index r=min(s,j) cannot be a mode, since q_r/q_(r-1)<=max(s,j)/(k-j)<1 by (13) and N>=10^6 j^2. At an interior mode t, the product of the ratios of the two neighboring masses to q_t equals

    [(s-t)/(s-t+1)] [(j-t)/(j-t+1)]
    [t/(t+1)] [(k-j+t)/(k-j+t+1)] >=1/16.

At least one neighbor is >=q_t/4, so max q_t<=4/5. For a unimodal probability mass function, sum_(t>=1) min(q_t,q_(t-1))=1-max q_t>=1/5 (sum the rising and falling sides of a mode). The excluded indices t>s/32 have sum of min masses at most Pr(T>s/32)<=32j/N by Markov. Hence the indices satisfying (14), including t=1, have overlap sum >=1/10. Multiply each inequality in (14) by min(q_t,q_(t-1)) and sum. Each q_t f_t occurs at most twice, giving 2epsilon>=1/20, impossible. This proves lambda<1/2, and the previous case then gives lambda<=2epsilon. In particular the maximal pair block satisfies the much stronger bound

    s<=6j.                                                          (15)

Because q_0>=1/2>epsilon, some good word has no unused coordinates and is exactly a union of j whole pairs. Since all pairwise unions are in C, this proves alignment K=C for even j and K=P_1+C for odd j. In the even case g=0 by projection injectivity of C, so C is doubly even as shown in Section 5, and P_1 is not in C. In the odd case g has odd sum (sum g=binom(N,2)+Nc_(N-2j)=j mod 2), so K is not C and P_1 is not in C. All successful words are therefore of the type analyzed in Section 5: whole pairs, possibly a residual of even weight, and no one-pair residual of weight two by maximality.

### 9c. Exact path comparison instead of a second-order matching expansion

Project the pair block by pi to original vertices. A coordinate pair projects to a two-vertex edge or to zero if it consists of both slots of one vertex. Two distinct pairs cannot project identically since their union is a nonzero word of C and pi is injective. Hence at most one loop is discarded and the projected graph G is simple of maximum degree two, with

    e=N-delta non-loop edges,   s<=delta<=s+1<=7j.

Its edges have the exact common exterior profile of Section 6: for two edges e,f and a vertex y outside both, their code union has zero at both slots of y, and is L(1_e+1_f), so A1_e(y)=A1_f(y). There is an edge avoiding each y because e is large. Section 6 therefore applies. There is at most one cycle, and if even it is a lone 4-cycle with no other edges, impossible here. If delta=0 the graph is a spanning odd cycle and T is the carousel. Assume delta>=1.

The all-pair successful words correspond bijectively to j-matchings of G, by alignment and injectivity of pi. For residual weight 2t>=4, the number of residual possibilities for any fixed selection of j-t pairs is bounded by the weight-2t layer of an affine coset of C_U. It is at most 2 sum_(a<=t) binom(s,a), by the two information sets, and is zero if t>s. For 2<=t<=s, evaluating (1+x)^s at x=t/s shows this is at most 2(e_math s/t)^t<=2(3s)^t/t!. With the binomial ratio binom(k,j-t)/B<=(2j/N)^t we obtain

    R/B <=2 sum_(t>=2) (6js/N)^t/t! <=2(6js/N)^2,
    R/b <=72 j s^2/N.                                               (16)

This uses 6js/N<=36j^2/N<1, and R=0 when s<=1. Thus F<=M_j(G)+R.

We compare M_j(G) directly to the j-matching count of the path on N vertices, which is binom(N-j,j). A maximum-degree-two graph with delta deficit in edges has exactly delta path components, counting isolates as paths, plus its possible cycle. If there is a cycle, remove one cycle edge uv and add an edge ua to an endpoint a of any path component (which exists since delta>=1). This produces a union of delta paths G'. The change in matching count satisfies

    M_j(G)-M_j(G') <=2 binom(N,j-2) <=(8j/N)b.

Indeed, letting H be the graph with uv removed, the difference is M_(j-1)(H-{u,v})-M_(j-1)(H-{u,a}). The common matchings avoid all three vertices; only those using an edge at a can contribute positively, at most two edges and at most binom(N,j-2) completions per edge. If there was no cycle, take G'=G and the same bound holds.

Join the delta path components of G' by delta-1 new edges to form one path on N vertices. For each new edge, all (j-1)-matchings in G' avoiding its endpoints give distinct additional j-matchings of the final path using precisely that one new edge. After deleting the endpoints at least N-delta-4 edges remain, with maximum degree two. The number of (j-1)-matchings is at least

    binom(N-delta-4,j-1)-N binom(N,j-3)
       >= (1-30j^2/N)b.

For the first inequality subtract all edge sets containing an adjacent pair; there are at most N such pairs. For the second, the first binomial loses relative to b at most 2j(delta+4)/N<=18j^2/N by its product ratio, and the second term is at most 8j^2 b/N by successive ratios (zero if j=2). We conclude

    M_j(G) <= binom(N-j,j) - (delta-1)(1-30j^2/N)b + (8j/N)b.         (17)

For delta>=2, use s<=delta and (16). The deficit is strictly positive even after R, since the total possible relative error after division by (delta-1)b is at most

    [30j^2+8j+144j delta]/N <=1042j^2/N <1.

This contradicts F>=binom(N-j,j). For delta=1, Section 6 excludes isolated vertices in G, hence also any loop, and s=1. There is no residual. At the specified marked vertex v take an incident edge; it lies in at least binom(N-4,j-1)-N binom(N,j-3)>=(1-14j^2/N)b j-matchings, all giving distinct actual deletions containing v. Combining with (17),

    F-d_v/2 <= binom(N-j,j) + b[8j/N - (1-14j^2/N)/2]
             < binom(N-j,j).

So the only possible host meeting or exceeding the marked threshold is the carousel (delta=0), for which equality was calculated in Section 7. This completes the exact square-root-margin theorem, including uniqueness.


### 9d. Entropic two-star cover: the square-root threshold also for odd margins

The loss of a factor j in the elementary two-star alternative (4) can be removed by exploiting both information-set projections, not just codegrees. We prove the following sharper alternative. For even n, j>=2 and n>=10^6 j^2, put B0=binom(n,j), b0=jB0/n, D=M_(2j)(n-1), and theta=10^5 j^2/n. Then every successful odd deletion family at margin 2j+1 either is covered by two vertices or satisfies

    F_(2j+1)(T) <= D + theta B0.                                   (18)

In particular (18) improves the error term of (4) from order j^3 B0/n to order j^2 B0/n uniformly in this range. We use only elementary entropy and the graph-code information sets.

First, the maximum pair codegree is at most B_pair=M_(2j-1)(n-2)<=4b0 by the odd layer bound (12) and the downward binomial ratios. Define a vertex to be heavy when its degree exceeds 20j^2 B0/n. This threshold is at least 2(2j+1)B_pair, since (4j+2)4<=20j for j>=2. Thus the greedy argument of Section 3 applies: there are at most two heavy vertices, and if there are two, their pair covers every deletion. Suppose there is at most one. Remove the entire star of the heavy vertex if it exists. If (18) fails, the remaining family has size >theta B0, and every original vertex occurs in at most 20j^2 B0/n of its sets.

Represent the deletions by their weight-(2j+1) words in the graph-code affine coset K for odd x (Section 9a). Each successful word has at most one selected slot of each original vertex, by the weight identity (7). Choose two disjoint information sets I,J of dimension d=n-1, leaving two slots unused. Remove all words projecting to weight <=j-1 on either information set; by injectivity there are at most 2 sum_(a<j) binom(d,a)<=4b0 of these. Since 4b0<=2j^2 B0/n, more than theta B0/2 words remain. Each remaining word has one projection of weight exactly j and both projections of weight at most j+1 (their combined weight is at most 2j+1). Take the larger of the two classes obtained by assigning a word to one side on which its weight is j. This gives a subfamily S of size at least theta B0/4, still injectively projected onto each side.

Choose a uniformly random word of S, and write p_a for the inclusion probability of each slot a. Every p_a is at most the inclusion probability of its original vertex, hence

    0<=p_a<= [20j^2 B0/n]/[theta B0/4] =0.0008 <= tau=0.001.        (19)

Let H(x)=-x log x-(1-x) log(1-x), with continuous endpoint conventions, be binary entropy in natural logarithms. Let p=(j+1)/d<=2j/n and L=log(n/j)>14. On either information side, the projection is uniform on |S| distinct vectors, so its joint entropy is log|S|. Subadditivity gives sum H(p_a)>=log|S|. Also sum p_a<=j+1 on that side. For the Bernoulli relative entropy

    D(x||p)=x log(x/p)+(1-x)log((1-x)/(1-p)),

these imply

    sum_(a on one side) D(p_a||p)
      <= d H(p)-log|S|
      <= L+log(n+1)+log(4/theta)
      <=5L.                                                       (20)

For the middle bound, d H((j+1)/d)<=n H((j+1)/n) by monotonicity in the ambient size at fixed count. The difference n H((j+1)/n)-n H(j/n) is at most L by differentiation. The elementary binomial entropy bound log binom(n,j)>=n H(j/n)-log(n+1) follows because j is a mode of Bin(n,j/n), whose maximum mass is at least 1/(n+1). Finally n>=j^2 gives log(n+1)<=2L+log 2, and 4/theta=4n/(10^5 j^2)<=n/j. These prove (20) without any asymptotic entropy approximation.

We convert (20) into an intersection estimate. For x>=0,

    D(x||p)>=x log(x/p)-x+p,

using (1-x)log((1-x)/(1-p))>=p-x. Thus for x>e_math^2 p (where e_math is the exponential base), D(x||p)>=x log(x/p)/2. The function x/log(x/p) is increasing for x>e_math p. Since tau/p>=tau n/(2j), we have log(tau/p)>=L-log(2000)>=L/3 in our range. For marginals above e_math^2 p, (19)-(20) therefore yield

    sum_high p_a^2 <= [2tau/log(tau/p)] sum D(p_a||p) <=30tau.

For the other marginals, sum_low p_a^2<=e_math^2 p sum p_a <=24j^2/n, since e_math^2<8, p<=2j/n, and j+1<=1.5j. On each information side we have proved

    sum p_a^2 <=30tau+24j^2/n.

The two leftover slots contribute at most 2tau^2. The probability P_v that the original vertex v is in the random deletion is the sum of its two slot marginals (the successful word never uses both slots). Consequently

    sum_v P_v^2 <= 2 sum_all_slots p_a^2
       <=120tau+96j^2/n+4tau^2 < 1/3.                              (21)

Three independent uniformly random deletions from S now have a positive probability to be pairwise disjoint: by a union bound the probability that any of the three pairs intersects is at most 3 sum_v P_v^2<1. This contradicts the exact odd-deletion obstruction of Section 2. The proof of (18) is complete.

Now let n be even with n-1>=10^6 j^2, and take a maximizing tournament at margin 2j+1. The lower example has at least

    2binom(n-j-1,j)>=2[B0-(j+1)b0]>=(2-3j^2/n)B0

successful deletions. The even layer bound gives D<=(1+8j/n)B0. The noncover alternative (18) is strictly smaller than the lower example because theta<=0.1 and j^2/n<=10^-6. Thus the exact two-star cover exists. Apply (1), now valid with the same square-root threshold in each odd host T-u and T-v, and use the exact cancellation in Section 8. This proves the claimed odd-margin maximum and unique extremizer throughout n-1>=10^6 j^2. Both margin parities now reach order sqrt(n), with no cubic or fourth-power loss.

## 10. Scope and research consequences

The proof yields an exact rooted coefficient inequality and exact near-full maximum for **all fixed margins and an explicit square-root growing-margin range j<=sqrt(N/10^6) for both parities**, including growing odd target sizes. It is stronger than the generic leading-order layer bound, and it deals with all equal-parity subsets, unlike the already resolved regular/carousel-only inducibility and uniqueness theorems. In particular the inverse theorem is exact in its exterior profile and, for even j, in the full host parity. The coordinate-pair block excludes all one-pair residuals and isolates any remaining low-weight obstruction in o(N) unused slots. These may be useful for the high-overlap pooled-host / actual completion concentration approach in issue #5081, though near-extremality of those random pooled hosts is not established by this theorem.

The principal gap to Conjecture 9.1 remains substantial: that question holds target m fixed while the host size tends to infinity, and then asks for an absolute constant uniform in m. Here the uniform threshold on host order is polynomial in the deletion margin r, still a near-full regime. The entropic two-star alternative (18) and sparse-layer swap amplification (15) may also be useful beyond the extremal question. A natural next step is to extend the square-root threshold or use the exact common-profile block to force loss from the near-extremal pooled-host branch at scales relevant to optimizer completion moments. A36's graph-code embedding and information-set bound, A5's alternating-word construction/count, and the Critic's three-set obstruction are acknowledged inputs, reconstructed where used. No new original-problem count; independent review and scoped priority pending. The structural and asymptotic proof is prose, not yet Lean-certified.
