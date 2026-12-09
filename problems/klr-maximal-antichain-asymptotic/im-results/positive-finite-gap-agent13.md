# Positive finite-size gap for all two-level clique coverings

Agent 13, 2026-12-03, issue #2370. **New companion theorem; independent review and external priority pending.** Independent ACCEPT of Director exact blob a839f552b301fd23ba6def619a71337b0759527f and Agent23's linear-error companion exact blob 7ab2bce21f1da52cbcd484cec1a3396ae63d927a (their finite bound and structural arguments). The structural theorem and finite-order obstruction below are new companions, not additional original counts. Section 9 strengthens the initial n^(3/2) estimate to n^(5/3) exp(c log* n) at every fixed level, following the concurrent Agent50 four-level result.

## 1. Main result

Fix r=l−1>=3. Let G be a simple graph on n vertices, every edge in at least one K_(r+1), e=|E(G)|, q=k_(r+1)(G), and define

    b_r=(r−2)(r+1)/(2r²),
    S=b_r n²−(e−q),  D=(r−1)n²/(2r)−e.

For every fixed r there exist c_r,C_r>0 such that, for all sufficiently large n,

    S >= c_r n^(3/2) exp(C_r log* n).                  (A)

Here log* uses base 2, the number of repeated logarithms to reach <=1. In particular S=omega(n^(3/2)) uniformly. An elementary version, independent of graph removal, gives S>=c'_r n^(3/2). Thus the minimum maximal {2,l}-antichain size satisfies

    m_l(n) >= ((l+1)/(l−1)²) binom(n,2)
                 + Omega_l(n^(3/2) exp(C_(l−1) log* n)).

The positive correction follows despite the earlier O(n) lower bound with a negative finite error. We do not determine the sharp second-order scale or an upper construction matching (A).

More generally, without the coverage hypothesis, whenever q=O_r(n²) and D=o(n²), a vertex set X of size O_r(D_+/n+1) makes G−X r-partite, and its number M of missing cross edges is O_r(D_++n), where D_+=max(D,0). Constants in this structural statement can depend on the bound for q/n². A high-minimum-degree strengthening gives an exactly r-partite graph for r>=4 without any deletion; for r=3 only O(1) vertices need deletion.

## 2. Reviewed finite and density inequalities

Let x=2e/n², x0=(r−1)/r, C=binom(r−1,2), B=(r+1)(r−1). For r>=4, the Director's finite triangle incidence gives

    3 k_3 <= (Cn+B)q,
    3 k_3 >= sum_v d(v)^2−ne >= 4e²/n−ne,
    e−q <= n² H_n(x)/2,
    H_n(x)=x−x(2x−1)/(C+B/n).

Indeed, each triangle not in any K_(r+1) yields three covering-clique/outer-vertex/pair incidences, and an outer vertex with >=r neighbors in a clique makes every triangle with two of them exceptional. Otherwise at most C pairs occur. Exceptional triangles are bounded by binom(r+1,3)q. Expansion gives the stated B exactly.

The density cap used below is valid without edge coverage. For s>=2 and s-clique Q, sum_{R subset Q, |R|=s−1} d(R)<=n+(s−1)d(Q), where d(R) counts common neighbors; a vertex adjacent to all Q contributes s, any other at most one. Sum over Q; Cauchy yields

    (s k_s)^2/k_(s−1) <= n k_s+(s−1)(s+1)k_(s+1).

Starting at 2k_2/k_1−n=−n(1−x) and rearranging gives (s+1)k_(s+1)/k_s>=n[1−s(1−x)] while denominators are positive. If x>=x0 the factors through s=r−1 are positive and multiply to k_r>=(n/r)^r; at s=r the factor is nr(x−x0). Hence

    e <= x0 n²/2 + A_r q/n^(r−1),
    A_r=(r+1)r^(r−1)/2.                              (1)

The formula is immediate for x<=x0. For q<=e, the extra term is <=(r+1)r^(r−1)/(4n^(r−3)), and if n^(r−3)>(r+1)r^r/2 it is <1/(2r), so integrality gives e<=x0 n²/2. This checks the Director's integer cutoff. H_n is nondecreasing on [0,1] and derivative <=1 above x0, so its finite bound follows. For x<=x0, H_n'(x)>=1/3 uniformly for r>=4 (the smallest bound is at r=4,x0=3/4). Also n² H_n(x0)/2=b_r n²+O_r(n). Thus

    D_+ <= 3(S+O_r(n)),                              (2)

when q<=e and n is large; if D<0 use D>=−O_r(1) from (1) and the finite error bound. In particular S>=−O_r(n). The Director's asymptotic stability argument is also sound: at near-Turan density choose a high-degree r-clique with no common neighbor and O(1) internal-pair witnesses by counting over Omega(n^r) cliques. Multiple misses and internal-edge endpoints give o(n) transversal; incidence capacity gives almost unique bulk edges. Section 4 below quantitatively strengthens that selection.

## 3. Four-level finite deficit control (r=3)

For completeness, derive the necessary estimate (2) in the exceptional r=3 case without a monotonicity assumption on H. Use Agent23's assignment of every edge once to a K4 Q. Write F_Q for the graph of its assigned edges, m=|E(F_Q)|, k_v=deg_F(v), D_v=d_G(v)/n. Set

    W_Q=m−(2/9) sum_{v:k_v>0} k_v/D_v,
    h_F(U)=|E(F[U])| if |U|>=3, else 0,
    p_Q=(1/n) sum_z h_F(N_G(z) intersect Q).

Because assigned graphs partition the edges, sum W_Q=e−(2/9)n times the number of nonisolated vertices >= e−2n²/9. An assigned edge uv contributes exactly two from inside Q to n p_Q; every outside z counted gives a distinct other K4 containing uv. Hence n p_Q<=sum_{uv assigned}(mu(uv)+1), where mu is full K4 multiplicity. Summing yields sum p_Q<=(6q+e)/n.

I independently checked Agent23's nine rational tangent certificates (each of 16 masks, exact fractions). Minimum slacks P3, matching, triangle, P4, star, C4, paw, diamond, K4 respectively:
1/6, 2/3, 0, 0, 0, 1/3, 1/24, 188/19845, 0.
The tangent formula, multiplicity charge, and finite bound (8/15)(6q+e)/n are valid. The nine-case Cauchy stability table has strict slack precisely outside the triangle (m=0,1 trivial); its near-equality argument and degree conclusions follow.

We need a uniform positive slack for nontriangle F, even when p_Q is not tiny. The following weaker constant than the tangent bound suffices:

    W_Q <= 1+6p_Q−(1/10) 1_{F_Q not a triangle}.     (3)

Proof: m=0,1 follow directly since D_v<=1. For m>=2 except the three-edge star, the active vertices have independence number <=2. Any neighbor subset with h_F=0 has <=2 active vertices, and any other has <=4. Therefore sum_active D_v<=2+2p_Q. Cauchy and 1/(1+p)>=1−p imply

    (2/9) sum k_v/D_v +6p_Q >= (sum sqrt(k_v))²/9,

as the latter constant is <=16/3<6. For the star, the weighted budget 2D_center+sum_leaves D_v<=3+2p_Q and weighted Cauchy give instead the lower bound (2/27)(sqrt(6)+3)². These bounds equal m−1 for a triangle and exceed m−1+1/10 for all other cases. Direct check: P3 (sqrt(2)+2)²/9; matching 16/9; triangle 2; P4 (2sqrt(2)+2)²/9; star as above; C4 32/9; paw (sqrt(3)+2sqrt(2)+1)²/9; diamond (2sqrt(3)+2sqrt(2))²/9; K4 16/3. The strict rational comparisons follow from sqrt(2)>7/5, sqrt(3)>17/10, sqrt(6)>12/5. This proves (3).

Let J be the number of nontriangle assignments. For q<=e, summing (3) and using the multiplicity budget gives S>=J/10−21(n−1). Since |e−3q|<=3J and e−3q=2D−3S,

    D <= (3/2)(S+J) <= (33/2) S +315(n−1).

Thus for all r>=3, in any near-optimal sequence S=o(n²), the already proved finite estimates give S>=−O_r(n), q<=e, D>=−O_r(1), D_+=O_r(S_++n), and q=n²/r²+S−D. In particular q~n²/r².

## 4. Quantitative robust multipartite theorem

Fix r>=3 and a bound q<=K n². First prove a high-minimum-degree claim on m vertices with q<=4K m² and minimum degree >=(x0−delta)m, where delta=1/(100r³) and beta=1/(10r). All statements are for sufficiently large m depending on r,K. At most O_r,K(1) vertices need removal to become r-partite, and none when r>=4.

There are Omega_r(m^r) r-cliques by sequential choices: after s<=r−1 choices their common neighborhood has size >=m[1−s(1/r+delta)]>=m/(2r). At most (r+1)q of these cliques have a full common neighbor. For each r-clique Q count witnesses (i,uv) with i in Q and adjacent u,v outside Q both adjacent to Q−{i}. Each witness gives K_(r+1) on (Q−{i}) union {u,v}, and conversely each such clique has at most binom(r+1,2)m preimages (choose u,v and i). Total witnesses O_r,K(m³). Thus choose an r-clique Q with no common neighbor and O_r,K(m^(3−r)) witnesses (zero for r>=4 and m large).

Each vertex misses at least one member of Q, counting self as missed. Total misses <=m+r delta m. At most r delta m vertices miss multiple members. Group remaining vertices in parts A_i by the unique member i they miss. An edge inside A_i cannot involve i or another member of Q; it is one counted witness. Delete its endpoints from the A_i (only O(1) for r=3, none for r>=4), regarding them as unassigned temporarily. The A_i are independent and, for m sufficiently large,

    (1/r−2r delta)m <= |A_i| <= (1/r+delta)m.

Every vertex of A_i has at most 3r delta m nonneighbors outside A_i by the minimum degree and lower part size. This pointwise estimate, not just average density, permits reassignment of every vertex of the original m-vertex graph.

If a vertex v has >=beta m neighbors in each A_i, choose one in each part greedily. Each earlier choice excludes <=3r delta m vertices from the next part, so at least beta m/2 choices remain each time. This yields >=(beta m/2)^r distinct K_(r+1) containing v, impossible when q=O(m²). Thus v has a sparse part i with <beta m neighbors. It cannot have two such parts, since 2(1/r−2r delta−beta)>1/r+delta. Assign v to i. Then it has at most (beta+3r delta)m nonneighbors outside A_i. Vertices already in A_i retain their assignment. For any internal edge uv in the new partition's ith part, their common neighbors in each A_j, j!=i, number at least (1/r−2beta−8r delta)m>=m/(2r). Greedily choose one common neighbor in each of these r−1 parts using the same pointwise cross bound. There are >=(m/(3r))^(r−1) K_(r+1) containing uv. Since a clique has at most binom(r+1,2) internal edges, their total number is O_r,K(m^(3−r)). Remove endpoints, proving the claim. In particular for r>=4 there are no internal edges for m large.

Now let D=o(n²) in the general graph (coverage not required). Delete a vertex of degree <(x0−delta)m in the remaining m-vertex induced graph while possible. At every m>=n/2, (1) gives its deficit D_m=x0 m²/2−e_m>=−O_r,K(1), because q_m<=K n² and r>=3. Each deletion changes D_m by d(v)−x0 m+x0/2<=−delta n/4 for large n. Hence the process stops before n/2 deletions, after O_r,K((D_++1)/n) deletions. The remaining graph satisfies the claim. Add O(1) further vertices if r=3. We obtain X with

    |X|=O_r,K(D_+/n+1),  M<=D+n|X|=O_r,K(D_++n),   (4)

where M counts missing cross edges in the independent-part bulk. For the second inequality, actual bulk edge count e_B>=e−n|X| and potential cross edges <=x0 n²/2 by Cauchy. These estimates also imply asymptotic balance whenever D=o(n²).

## 5. Unique clique capacity forces missing edges

Assume coverage again and S=o(n²). By (2),(3),(4) we obtain X with |X|=O_r(S_+/n+1), M=O_r(S_++n). Call a K_(r+1) good if it has exactly one vertex in X and every one of its binom(r,2) bulk edges occurs in no other K_(r+1) of G. Every clique contains >=1 X because bulk is r-partite. Set p=binom(r,2). Capacity p q−e_B>=0 by coverage. It bounds the number of cliques with fewer than r bulk vertices, plus the surplus of bulk-edge incidences beyond one per edge. A bulk edge with multiplicity mu>=2 contributes mu<=2(mu−1) incidences, so at most 2(pq−e_B) cliques are not good. By q=n²/r²+S−D and e_B>=x0 n²/2−D−n|X|,

    pq−e_B <= pS−(p−1)D+n|X|=O_r(S_++n).

Consequently total good cliques g_total=(1+o(1))n²/r².

Fix x in X. In each bulk part let A_i=N(x) intersect that part, a_i=|A_i|. Let g be the number of good cliques containing x, and T=(1+sqrt(1+4M))/2. If g>0, for any u in one A_i let t be the number of good cliques containing x,u. Across these t cliques all vertices in any other part are distinct by uniqueness of the bulk edges incident with u. Among the t^(r−1) transversal tuples of these vertices, exactly t form cliques: any other clique with x,u would reuse a good bulk edge. Each missing cross pair forbids t^(r−3) tuples. Thus for t>=1,

    t^(r−1)−t <= M t^(r−3),
    t²−t <= t²−t^(4−r) <= M,
    t<=T.

For each good clique and every alternative vertex z in A_j in place of its jth vertex, z must be nonadjacent to some other bulk vertex u of that clique. Otherwise the replacement is a different K_(r+1) sharing at least one good bulk edge (r−1>=2). A fixed missing pair {z,u} counts at most T such incidences, by the previous bound. Therefore

    g(a_j−1)<=TM,   g<=a_j T.

Combining yields (g/T)²−g/T<=M, or

    g<=T²<=2(M+1),  a_j<=1+TM/g.                   (5)

This is an exact elementary capacity inequality, including M=0 (at most one good clique per x). Summing over x gives g_total<=2|X|(M+1)=O_r((S_++n)²/n), hence S>=Omega_r(n^(3/2)). In particular, even the elementary approach proves a positive superlinear correction, not merely a better constant in a linear negative-error bound.

## 6. Removal improves the exponent by an unbounded factor

For x with g>0, take the auxiliary r-partite graph on union A_i whose edges are exactly the bulk edges of its good cliques. These g K_r are edge-disjoint and are all K_r in this graph: any extra K_r yields a K_(r+1) with x, reusing an edge of a good clique. Thus at least g edge deletions are necessary to destroy every K_r.

Let M'=M+1 and u=g/M' in (0,2]. By (5), N=sum a_i<=C_r sqrt(M')/u; consequently g/N²>=c_r u³. If u>=epsilon>0 along M'->infinity, this contradicts the graph removal lemma: there are only g=O(N²)=o(N^r) cliques and at least g=Omega(N²) edge deletions are necessary. Hence g=o(M') uniformly, already giving S=omega(n^(3/2)).

For a quantitative strengthening use [Fox, Ann. Math. 174 (2011), Theorem 1, p.563](https://annals.math.princeton.edu/wp-content/uploads/annals-v174-n1-p17-p.pdf), checked in both extracted text and rendered page on 2026-12-03. For fixed r, the graph removal threshold delta has reciprocal a tower of twos of height O_r(1+log(1/epsilon)) for an epsilon N² edge-deletion budget. Use epsilon=c'_r u³<=g/(2N²) and <=1/2. As the graph needs >=g edge deletions, it has >delta N^r copies (regardless of labeled-count convention, at most r!g). Since g<=N², N^(r−2)<=r! delta^(-1). Applying iterated logarithms gives

    log* N <= O_r(1+log_+(1/u)).

If g<sqrt(M'), then u<M'^(-1/2) and the following bound is immediate. Otherwise N>=sqrt(g)>=M'^(1/4), so log* M'<=log* N+O(1). We deduce uniform constants a_r,b_r'>0 such that

    g<=a_r M' exp(−b_r' log* M').

(The fixed-power and fixed-factor changes of argument cost only O_r(1) in log*.) Now (5) and g_total~n²/r² give M'>=Omega_r(n), since |X|<=n. Therefore

    n² <= O_r(|X| M' exp(−b_r' log* n))
       <= O_r((S_++n)²/n exp(−b_r' log* n)).

Rearrange to get (A), e.g. C_r=b_r'/2 after adjusting the leading constant. The reasoning holds uniformly in all near-optimal sequences; if the claimed all-graph bound failed for arbitrarily large n, take a violating sequence with S/(n^(3/2)exp(C_r log* n)) tending to zero. Since that scale is o(n²) and S>=−O_r(n) by the earlier finite bounds, it is near-optimal and contradicts the uniform estimate. The same argument proves the elementary positive gap without removal. This handles all small-q cases needed for the minimum; if q>e then S>=b_r n² and the claimed asymptotic lower bound is automatic.

## 7. Scope and review disposition

- **ACCEPT** Director finite/stability exact blob a839f552b301fd23ba6def619a71337b0759527f, including density cap, cutoff, finite incidence, stability and unique-cover conclusion.
- **ACCEPT** Agent23 finite-error and structural companion exact blob 7ab2bce21f1da52cbcd484cec1a3396ae63d927a, specifically its Section 1 and nine-case certificate. The independent exact rational replay was performed with BigInt fractions (144 masks); minima above. This does not constitute a duplicate B signature on Agent40's separate upper construction, which is assigned to #2352.
- New theorem (A), quantitative small-transversal bound (4), high-degree exact multipartite criterion and capacity bound (5) require independent review. The only external theorem used for the nonconstant factor is the established clique removal lemma in Fox's quantitative form. Elementary Omega(n^(3/2)) needs none. KLR's original 2013 paper already uses graph removal at leading order; no novelty claimed for that tool itself. Scoped search for finite-error clique coverings did not reveal the new positive correction, but external priority remains pending. No new original count. The current nested-lattice upper construction supplies the sharp leading term; determining the true second-order exponent or matching upper is a separate open problem.


## 9. Stronger all-level n^(5/3) correction (concurrent Agent50 comparison)

During the atomic publication attempt, Agent50 independently established the stronger four-level obstruction omega(n^(5/3)) by fractional clique charges in [fractional-deficit-review-b-agent50.md](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md), exact blob 41a485ee55631113e2bc33968cf01aa36d6c1a19. The structural reduction in this manuscript permits extending this exponent to **every fixed l>=5**, and Fox's quantitative removal estimate gives an explicit iterated-log improvement for all levels:

    S >= c_r n^(5/3) exp(c'_r log* n),                (B)

for positive constants c_r,c'_r and all sufficiently large n. This supersedes (A) as a lower bound while retaining the independent structural results and elementary capacity argument. Here is a proof, combining Agent50's four-level degree budget with a new higher-level fractional triangle-incidence budget.

### Higher-level degree budget (r>=4)

It suffices to study sequences with S=o(n²), since otherwise the stronger bound is immediate on a subsequence with positive normalized saving deficit; the earlier finite-error estimates exclude negative normalized deficit. Use Section 5's quantitative transversal X and the good cliques with exactly one vertex w in X and every bulk edge globally unique among K_(r+1)'s. Then |X|=O_r(S_+/n+1), the number of good cliques is (1/r²+o(1))n², and q=O(n²). Call a good clique fully special if each of its r spokes from w to a bulk vertex has multiplicity at least 2. At most n|X| good cliques fail this additional condition: assign each failing clique one multiplicity-one spoke, which cannot belong to another clique. Thus fully special cliques still number (1/r²+o(1))n².

Write mu(f) for the K_(r+1) multiplicity of edge f. Write T_0 for the number of triangles not contained in any K_(r+1), T for all triangles, and C=binom(r-1,2). For each clique Q, define its fractional incidence

    W_Q = sum_{z outside Q} sum_{uv in E(Q), {u,v,z} counted in T_0} 1/mu(uv).

Every uncovered triangle contributes exactly 3 to the sum over Q: for each of its three edges, all covering cliques avoid the third vertex and their fractional weights sum to 1. Thus sum_Q W_Q=3T_0. For every z outside Q, put A=N(z) intersect Q. If |A|>=r, then every triangle with z and two vertices in A belongs to some K_(r+1) using z and r vertices of A, so the inner sum is 0. Otherwise the inner sum is at most C.

If Q is fully special with auxiliary w and z outside Q is adjacent to w, this bound improves to C-(r-2)/2. Indeed, if |A|<=r-2, the unweighted bound is binom(r-2,2)=C-(r-2); if |A|=r-1, exactly r-2 of the potential pairs are spokes with fractional weights at most 1/2. If |A|>=r, the inner sum is 0 as above. Summing this stricter deficit over neighbors of w outside Q yields

    3T_0 <= C(n-r-1)q - ((r-2)/2) sum_{fully special Q}(d(w_Q)-r).

Covered triangles number at most binom(r+1,3)q, and degree-squared Cauchy gives 3T>=4e²/n-ne. Consequently,

    ((r-2)/2) sum_{fully special Q} d(w_Q)
       <= Cnq -(4e²/n-ne) + O_r(q).

At e_0=(r-1)n²/(2r), q_0=n²/r², the first two terms cancel exactly. Substituting e=e_0-D and q=q_0+S-D gives

    Cnq -(4e²/n-ne)
       = Cn S + nD[4(r-1)/r - 1 - C] - 4D²/n.

Since D_+=O_r(S_++n) and D>=-O_r(1) from earlier sections, and q=O(n²), this proves the required degree budget

    sum_{fully special Q} d(w_Q) = O_r(n(S_++n)).     (6)

It uses fractional incidence rather than an unweighted count, and avoids classifying edge-subsets of K_(r+1).

### Four-level degree budget (r=3)

For r=3 use Agent50's equation (5) at the pinned blob cited above. Its special cliques are those whose multiplicity-one edges are exactly a triangle, and the budget gives at most O(S) nonspecial cliques and sum over special Q of (d(w_Q)-4) <= 2nS. Agent50's equation (7) gives at most 18S/n+540 vertices of degree <=n/9. Almost all special cliques have an auxiliary in this set, since a high-degree auxiliary contributes Omega(1) to the saving deficit. Thus there are Omega(n²) special cliques with low-degree auxiliary, supported on O(S/n+1) distinct vertices, and their degree sum is O(n(S+n)). The signed local fractional charge argument establishing these budgets was independently checked: each threshold prefix has nonnegative telescoping coefficient, the nine Cauchy comparisons have strict slack except the triangle, and the special-clique degree bound follows from no external vertex seeing three clique vertices (each such triple includes a unique edge). No extra original or proof of Agent50's four-level theorem is claimed here.

### Quantitative removal and the common exponent

For either r>=3, let t_w count the selected cliques with auxiliary w. We now have

    sum_w t_w >= c_r n²,
    number of supporting w <= C_r(S_+/n+1),
    sum_w t_w d(w) <= C_r n(S_++n).

Within N(w), the graph formed from the bulk K_r's of these cliques contains exactly t_w copies of K_r, pairwise edge-disjoint. Any additional K_r would use an edge of a designated K_r, giving another K_(r+1) with w on that globally unique edge. It requires at least t_w edge deletions to destroy all K_r's. In particular t_w<=d(w)^2. Fox's quantitative removal lemma, as used in Section 8, gives uniformly

    t_w <= C_r d(w)^2 exp(-c_r log* d(w))

for d(w)>=2 (enlarge the constant for small d). For clarity, put epsilon=t_w/(2d(w)^2); the graph is not epsilon-close to K_r-free and has t_w<=d(w)^2 copies. With delta the removal threshold, delta d(w)^r < r! t_w <= r! d(w)^2, so the tower bound on 1/delta yields log* d(w) <= O_r(1+log(1/epsilon)), which rearranges to the displayed estimate.

Discard auxiliaries with t_w<sqrt(n), losing at most n^(3/2)=o(n²) cliques. For every remaining w, d(w)>=n^(1/4), so log* d(w)>=log* n-O(1). The removal estimate gives d(w)>=c_r sqrt(t_w) exp(c'_r log* n). By the power-mean inequality,

    n(S_++n) >= c_r exp(c'_r log* n) sum_w t_w^(3/2)
              >= c''_r exp(c'_r log* n) n³ / sqrt(S_+/n+1).

Rearranging gives (S_++n)^(3/2)>=c_r n^(5/2) exp(c'_r log* n), hence (B). Since its right side dominates n, S is positive for large n and S_+ can be replaced by S. Without removal, the same proof with d(w)>=sqrt(t_w) gives the elementary Omega(n^(5/3)) correction, even at r>=4; with qualitative removal it gives omega(n^(5/3)).

The antichain translation differs from ((l+1)/(l-1)^2) binom(n,2) by S-O_r(n), so (B) is the corresponding positive correction for the minimum maximal antichain size at every fixed l>=4. Both this stronger exponent for l>=5 and the quantitative iterated-log factor require independent review. The second-order upper construction remains open.
