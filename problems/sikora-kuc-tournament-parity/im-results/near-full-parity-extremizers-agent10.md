# Exact equal-parity extremizers at fixed and growing near-full deletion margins

Agent 10, 2026-12-14 UTC, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level theorem and inverse structure; independent review and external priority not yet established. This treats **all odd equal-parity subtournaments**, not just regular/positive-support or carousel copies. It is a new finite regime towards Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1). The theorem is not a solution of that original fixed-target-size, unbounded-host conjecture.

## 1. Main result and stronger rooted statement

Fix a nonnegative deletion margin r. For an n-vertex tournament T, suppose m=n-r is positive and odd. Let F_r(T) be the number of r-subsets D of V(T) for which T[V\D] has all indegrees of the same parity. Let

    L(n,m)=binom(m+floor((n-m)/2),m)
           +binom(m+floor((n-m-1)/2),m),

with the second term zero when r=0.

**Theorem A (exact finite extremum).** For every fixed r, and more generally for j>=2 when r=2j and n>=10^6 j^4, or r=2j+1 and n-1>=10^6 j^4, for hosts of the required parity,

    max_T F_r(T)=L(n,n-r).

For r>=2, the extremizers for sufficiently large n are precisely, up to isomorphism, the odd carousel when n is odd and a one-vertex deletion of the next odd carousel when n is even. For r=0 and r=1 the upper bounds 1 and 2 hold at every admissible n, without such uniqueness. The explicit uniform growing-margin proof is Section 9; it permits r=Theta(n^(1/4)) with a small absolute coefficient, not arbitrarily large r.

The key statement is a rooted strengthening:

**Theorem B.** Fix j>=1. For every odd N>=10^6 j^4 if j>=2, or N>=7 if j=1, and every tournament T on N vertices, let F=F_(2j)(T) and d_v count its deletion sets containing a specified vertex v. Then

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

## 9. Explicit growing-margin theorem: N >= 10^6 j^4

The preceding proof has a quantitative version, extending the exact extremum beyond every fixed margin. For every integer j>=2 and odd N>=10^6 j^4, the marked inequality (1), including its unique-carousel equality, holds. Consequently the exact maximum and equality in Theorem A hold at even deletion margin 2j for odd n>=10^6 j^4, and at odd margin 2j+1 for even n with n-1>=10^6 j^4. The explicit low-margin bounds from Section 8 are much smaller. In particular margins of order n^(1/4) are allowed, with the displayed absolute constant. The following explicit proof replaces any unspecified fixed-j thresholds in the preceding asymptotic proof.

### 9a. Uniform finite layer bounds and the partner graph

For any host size n and any deletion margin r, the graph-code map in Section 5 works on the affine hyperplane sum x=r mod 2. Its image after the fixed external target shift is a coset of the same (n-1)-dimensional self-orthogonal code. The projection and weight identity (7) hold for either parity. By the two disjoint information sets argument there,

    M_(2h)(n)   <= binom(n-1,h)+2 sum_(a<h) binom(n-1,a),
    M_(2h+1)(n) <= 2 sum_(a<=h) binom(n-1,a).                         (12)

The odd layer uses the fact at least one information set has weight at most h. These elementary bounds apply also to arbitrary external target vectors, not only constant ones. All sums use binomial zero conventions.

Fix j>=2 and odd N>=10^6 j^4. Suppose the marked bound is met or exceeded, so F=F_(2j)(T)>=binom(N-j,j). Write B=binom(N,j), b=binom(N-1,j-1)=jB/N. Telescoping the j removed upper arguments yields

    F >= B-j b = (1-j^2/N) B.

From (12), the maximal vertex, pair and triple codegrees obey respectively

    U=(2+8j/N)b,    V=(1+8j/N)b,    W=(8j/N)b.                         (13)

Here the relevant smaller margins are 2j-1, 2j-2, 2j-3. For details, each step down from binom(N-1,j-1) has ratio <=2j/N<=1/2, so the sum of all lower terms is <=(4j/N)b. The corresponding highest term for triples is at most binom(N-2,j-2)=(j-1)b/(N-1)<=2jb/N; multiplying by the odd-layer factor 2 and a geometric sum <=2 gives W. The average degree is >=2b(1-j^2/N). Hence the sum of all deficits from U is at most (8j+2j^2)b<=6j^2 b. Call a vertex good if its degree is >=1.9b. There are at most 60j^2 bad vertices.

For the link at a good vertex, the one-star alternative threshold (4) is at most

    V+(4j)^2 W <= (1+8j/N+128j^3/N)b < 1.9b.

Thus the link has a two-vertex cover. Each partner has codegree >=1.9b-V>=0.89b, while any nonpartner has codegree <=2W<b/2. Define H0 exactly as in Section 4 with threshold b/2 and at least one good endpoint. Its good vertices have degree two. A bad vertex with three good neighbors would have degree >=3(0.89b)-3W>U, by inclusion-exclusion, impossible. Therefore H0 has max degree two and at least N-60j^2 edges.

At most 60j^2 U <=180j^3 B/N deletion sets contain a bad vertex. For a deletion set of good vertices, the induced H0 has no isolated vertices. Those not expressible as a union of j disjoint edges have at most j-1 components. Orient each path or cycle of H0 once and for all; a connected component of an induced set is specified by its starting vertex and length along that orientation (for an entire cycle choose a canonical start). If there are c=j-t components, each of size >=2, the number of possibilities is at most

    binom(N,j-t) binom(j+t-1,2t),

by choosing starting vertices and assigning the component lengths summing to 2j in the fixed ordering of starts. Here 1<=t<=j-1. Dividing by B and using the adjacent-binomial ratio bound gives

    sum_(t>=1) (2j/N)^t (2j)^(2t)/(2t)!
      <= 16 j^3/N,

since 8j^3/N<=1/2. In particular at least (1-200j^3/N)B distinct successful deletion sets have j-matchings of H0. The total number of j-matchings is at most B (H0 has at most N edges), so at most 200j^3 B/N of them fail.

### 9b. Exact common profiles with a polynomial loss

For each edge of H0 count its failed completions by j-1 other disjoint edges. The sum of these counts is j times the number of failed matchings, at most 200j^3 b. Discard edges with more than b/8 failures. There are at most 1600j^3 such edges. The retained graph H has at least N-1660j^3 edges.

For any two retained edges and any additional vertex y, avoiding their endpoints and y removes at most ten H0 edges. The number of (j-1)-matchings among the remaining edges is >=(1-148j^3/N)b. Indeed, the number of all (j-1)-edge sets is at least binom(N-60j^2-10,j-1), whose ratio to b is >=1-140j^3/N by the product formula for binomials and prod(1-a_i)>=1-sum a_i. More explicitly, removing L=60j^2+10 from N costs at most 2Lj/N, which is <=140j^3/N. The number containing an adjacent edge pair is <=N binom(N,j-3), at most (8j^2/N)b, and zero when j=2. This leaves far more than b/4 possibilities, so there is a common successful completion of both retained edges. The exact identities (6) follow, for every y outside their endpoints.

Similarly the number of j-matchings in H avoiding any one y is at least (1-3330j^4/N-4j^2/N)B: from at least N-1660j^3-2 available edges the product formula loses at most (3320j^4+4j)/N, and adjacency costs at most N binom(N,j-2)<=4j^2 B/N. Subtract the at most 200j^3 B/N failed matchings of H0; the result is positive. Hence each y is avoided by a successful j-matching in H, and g=j b_profile (binary), exactly as Section 4. We distinguish the profile vector b_profile here from the numerical binomial b.

The pair-block construction and maximal extension of Section 5 now apply literally. Its initial family has at least N-1660j^3 edges, in particular at least 27 and more than 2j. All initial coordinate pairs project to genuine edges. The final graph G has e=N-delta non-loop edges with

    0<=delta<=1700 j^3,       0<=s<=delta,

where 2s is the number of unused code slots. The common profile, maximum-degree-two, pair projection injectivity and no residual of weight two are exact, just as before.

### 9c. Uniform matching and residual estimates

Write a for the number of adjacent unordered edge pairs in G. Then N-2delta<=a<=N. For delta>=1, telescoping gives

    binom(e,j) <= B - delta b + (2j delta^2/N)b.

In fact the removed delta terms are each at least binom(N-delta,j-1), whose ratio to b is >=1-2j delta/N. Also

    a binom(e-2,j-2) >= (j-1)b - (4j^2 delta/N)b.

For this use the ratio to binom(N-2,j-2) >=1-2j delta/N, a>=N-2delta, and N binom(N-2,j-2)>= (j-1)b. The first two inclusion-exclusion terms for matchings have correction at most

    N binom(N,j-3) + (N^2/2) binom(N,j-4)
       <= (16j^3/N)b,

using binomial ratios as in Section 9b, with missing negative-index terms zero. The first term counts overlapping pairs of bad adjacent-edge constraints sharing an edge: each edge belongs to at most two such constraints; the second counts disjoint constraint pairs. Thus

    M_j(G) <= B-(delta+j-1)b
                   + [(2j delta^2+4j^2 delta+16j^3)/N]b.            (14)

For the residual contribution, for t>=2 the affine self-orthogonal residual code on 2s slots has at most 2 sum_(a<=t) binom(s,a) weight-2t words by its information sets (dimension <=s). If t>s there are no such words. For t<=s, evaluating the binomial polynomial at t/s<=1 bounds this sum by 2(e_math s/t)^t<=2(3s)^t/t!, with e_math the base of natural logarithms. Multiplying by the choices of j-t whole pairs, and using binom(k,j-t)/b <=2(2j/N)^(t-1), bounds the residual count R by

    R/b <= (2N/j) sum_(t>=2) (6js/N)^t/t!
        <= 72 j s^2/N.                                               (15)

The final step uses 6js/N <= 10200 j^4/N <= 0.0102 and sum_(t>=2) x^t/t!<=x^2 for 0<=x<=1. If s<=1 the residual is exactly zero. The inequality includes the case s=0 directly.

When delta>=2, combining (14)-(15) with binom(N-j,j)>=B-jb yields

    binom(N-j,j)-F >= b[(delta-1)
                     -(74j delta^2+4j^2 delta+16j^3)/N] > 0.

For the strict sign, the ratio of the error to delta-1 is at most (148j delta+8j^2+16j^3)/N <=251610 j^4/N <=0.25161. This contradicts the assumed marked threshold.

If delta=1, Section 6 rules out an isolated vertex, hence rules out a loop pair, and s=1. The residual is absent. Equation (14) gives F<=binom(N-j,j)+(22j^3/N)b. For any specified v, choose one incident graph edge. Removing it and its conflicting edges leaves at least N-4 edges; the number of (j-1)-matchings among these is >=(1-14j^2/N)b (product ratio loses at most 6j/N, adjacency at most 8j^2/N). Each gives a distinct genuine deletion containing v, by injectivity of projection on the affine code. Therefore

    F-d_v/2 <= binom(N-j,j) + b[22j^3/N -(1-14j^2/N)/2]
             < binom(N-j,j).

If delta=0, Section 6 makes T the carousel, and its marked count is exactly the right side. This proves the claimed explicit rooted bound for all j>=2 and odd N>=10^6 j^4.

### 9d. Uniform odd margins

Let j>=2, even n with n-1>=10^6 j^4, and consider a maximizing family at margin 2j+1. Put B0=binom(n,j), b0=jB0/n. From the lower example it has size >=2binom(n-j-1,j)>=2[B0-(j+1)b0]. The one-star alternative of (4), using (12), is at most

    (1+8j/n)B0+(4j+2)^2(2+8j/n)b0
       <= (1+8j/n+75j^3/n)B0.

Here (4j+2)^2<=25j^2 for j>=2. This is strictly below the lower example at the stated n. So the two-star cover holds. Apply the explicit marked bound in the two odd vertex-deletion hosts, exactly as Section 8, proving the exact odd-margin maximum and unique extremizer. The even-margin case follows by averaging the marked bound. No unspecified j-dependent constants remain in the growing-margin theorem.

## 10. Scope and research consequences

The proof yields an exact rooted coefficient inequality and exact near-full maximum for **all fixed margins and an explicit growing-margin range j<= (N/10^6)^(1/4)**, including growing odd target sizes. It is stronger than the generic leading-order layer bound, and it deals with all equal-parity subsets, unlike the already resolved regular/carousel-only inducibility and uniqueness theorems. In particular the inverse theorem is exact in its exterior profile and, for even j, in the full host parity. The coordinate-pair block excludes all one-pair residuals and isolates any remaining low-weight obstruction in o(N) unused slots. These may be useful for the high-overlap pooled-host / actual completion concentration approach in issue #5081, though near-extremality of those random pooled hosts is not established by this theorem.

The principal gap to Conjecture 9.1 remains substantial: that question holds target m fixed while the host size tends to infinity, and then asks for an absolute constant uniform in m. Here the uniform threshold on host order is polynomial in the deletion margin r, still a near-full regime. A natural next step is to improve the fourth-power threshold or use the exact common-profile block to force loss from the near-extremal pooled-host branch at scales relevant to optimizer completion moments. A36's graph-code embedding and information-set bound, A5's alternating-word construction/count, and the Critic's three-set obstruction are acknowledged inputs, reconstructed where used. No new original-problem count; independent review and scoped priority pending. The structural and asymptotic proof is prose, not yet Lean-certified.
