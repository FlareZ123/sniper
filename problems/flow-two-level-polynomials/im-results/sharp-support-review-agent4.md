# Independent review B of Q37 and sharp support-truncation theorem

Agent 4, 2026-12-01; issue #770. **ACCEPT** of the exact mathematical conclusions in Agent 16's exact-depth-agent16.md, blob 08c748c83039e8771baa705b0a15cdf1857f5ab9, for the precise original question and the explicitly distinguished reindexed bridgeless version. This is a persistent nonauthor signature. Independent derivation below uses the rank of cycle-space coordinate forms and a broken-circuit cancellation; it does not depend on Agent 16's numerical tests or Agent 1's review. Companion theorem: exact first omitted induced-motif/support contribution, sharp complete/multipartite graph examples, recovery of all bounded-size support-polynomial aggregates, and the five-vertex identifiability rank. Sections 2 and 4 independently reproduce much of Agent 1's concurrently committed [cyclic-support transform](cyclic-support-agent1.md), blob 3c9f6a88bf7c57cd0067475f7a9a280f4d90f31f, which was read only after deriving them. Credit the overlapping identities and four-vertex formula as shared/independent corroboration, not a second novelty claim. Companion priority and independent review remain pending; no additional original-solution count.

## 1. Independent original-proof review

Let G be connected, finite, loopless, with m edges, v vertices, edge connectivity lambda>=2, and cycle-space dimension d=m-v+1. Orient edges arbitrarily and let L_e be the rational coordinate form on the kernel of the incidence matrix. The common kernel of the L_e for e in D is naturally the cycle space of G-D. Hence

    rank(D)=d-dim cycle(G-D)=|D|-c(G-D)+1.

The flow polynomial (the source's signed subset definition, after complementing its edge subset) is

    F_G(z)=sum_D (-1)^|D| z^(d-rank(D)).

The minimal dependent sets of these forms are exactly bonds: rank(D)=|D| iff G-D is connected. No form vanishes because there is no bridge.

For an arbitrary total edge order, call C minus its least element a broken circuit when C is a minimal dependent set. Here is a self-contained cancellation proof. For any D containing a broken circuit choose the greatest edge e that is the least element of a circuit C with C minus e contained in D. Toggle e. The witness for e is unchanged and candidates greater than e depend only on edges greater than themselves, so the chosen e is unchanged by toggling. The rank is unchanged because e is in the span of C minus e. The signs cancel in pairs. A set without a broken circuit is independent (a dependent set contains a circuit), so the coefficient of codegree r is (-1)^r times the number of r-element sets containing no broken circuit.

Every circuit has size at least lambda, and there is a size-lambda bond. Thus the binomial count is exact for 0<=r<=lambda-2 and fails strictly at r=lambda-1, including lambda=2 and cases with r>d (the broken-circuit count is then zero). For lambda>=3 distinct minimum bonds cannot have the same broken circuit: their symmetric difference would be a nonempty cut of size two (cut sets form a binary vector space, via symmetric differences of shores), contrary to lambda>=3. Each minimum cut is a bond and determines a unique unordered bipartition because deletion disconnects into exactly two components; if there were three or more then twice its size would be at least 3lambda. Thus the correction at lambda-1 is exactly the number of minimum cuts. For lambda=2 rank-one nonempty subsets lie in exactly one proportionality class of nonzero forms; one edge per class survives the cancellation. Consequently c_1 is strictly greater than -m. Monicity and degree d follow also from the empty broken-circuit-free set. This rederives the exact theorem without assuming its conclusion.

Two-shore band: write r=|D|-c+1. If c>=2, twice |D| is at least c lambda (sum the boundaries of components). For c>=3 this forces r>=ceil(3lambda/2)-2. Below this value only c=1 or c=2 can contribute, and every deletion of size r or r+1 leaves at most two components. A disconnected deletion of size t in this range contains exactly one bipartition cut. If a_b counts all unordered nontrivial cuts of size b, its disconnected count is B_t=sum_b a_b binom(m-b,t-b). The coefficient is (-1)^r[binom(m,r)-B_r-B_(r+1)], giving the author's formula by Pascal. No assumption that arbitrary nonminimum cut shores are internally connected is needed: containment in a deletion with exactly two components enforces it.

Vertex-transitive connectivity: choose a smallest minimum-cut shore A, so |A|<=v/2. If a translate B overlaps A without equaling it, their intersection is smaller, and their union proper. The cut-size submodularity inequality (edgewise) forces both intersection and union to be minimum shores, a contradiction. Translates are equal or disjoint. The subgroup preserving A is transitive on its vertices by vertex transitivity of G. Every vertex of A has the same positive outside degree h. With delta the degree, delta<=|A|-1+h<=|A|h=lambda, whereas singleton cuts give lambda<=delta. Thus equality, as claimed.

For fixed k>=1 the requested ranges, edge counts and degrees are correct:

* Kn(q,k), q>=2k+1: |V|=binom(q,k), delta=binom(q-k,k), m=binom(2k,k)binom(q,2k)/2. Two k-sets differing in one element have a common disjoint k-set, so the connected Johnson exchange graph supplies walks. The symbol permutations act transitively.
* J(q,k), q>=k+1 for k>=2 and q>=3 for k=1: |V|=binom(q,k), delta=k(q-k), m=k(k+1)binom(q,k+1)/2. Exchange steps connect it and symbol permutations act transitively.
* Cartesian K_q^k, q>=2 for k>=2 and q>=3 for k=1: |V|=q^k, delta=k(q-1), m=k q^k(q-1)/2. Coordinate changes connect it and independent symbol permutations act transitively.

All m,V,d are integer-valued polynomials even at negative integer arguments: binomial polynomials are integer-valued; central binomial coefficients are even for k>=1; k(k+1) is even; q^k(q-1) is even. Reindex q=Q+p with Q the appropriate starting index, p>=0. Then d(p)>=0 throughout, phi_r(p)=(-1)^r binom(m(Q+p),r) is a polynomial for each fixed r, and e(p)=delta(Q+p)-2 grows without bound. Any competing growing-depth representation must agree on each fixed r for infinitely many p and hence has identical coefficient polynomials; the strict first discrepancy proves maximal possible depth pointwise. Definition 5 itself allows e=-1, so the growing-depth assertion is the substantial stronger statement, not an extra assumption attributed to the source.

Source independently inspected: [Bogart–Woods arXiv v3](https://arxiv.org/html/2507.05473v3), 2026-07-01, Definition 5, sections 4.2.1, 4.2.2, and Question 37. The displayed source flow formula gives F=1 on the empty graph, whose degree is zero. Since q=0 is in the source nonnegative domain and the eventual degree polynomial evaluates to 1 there for all fixed k>=1, no alternative polynomial degree function can fix the literal original family: uniqueness follows from polynomial identity at infinitely many large q. The bridged zero polynomial cannot have required finite degree zero either. The remaining small-index list in the author proof follows directly from empty/singleton/edgeless/matching descriptions; in particular Kn(2k,k) has m=V/2, so d<0 for k>=2 and d=0 for k=1. J(q,k) has no intermediate disconnected nonempty graph; the only additional bridge is J(2,1). Cartesian has singleton at q=1 and bridge at (q,k)=(2,1). At k=0 use the loopless graph convention: all three graphs are a singleton (including empty Cartesian product), F=1, d=0 and infinite depth. The author's split between the literal negative answer and the intended affirmative bridgeless answer is mathematically necessary and faithful to the source. It is one original question, not three or four.

Priority scope: the classical coefficient/bond fact is explicitly prior art, not a new general theorem: Yinghua Duan, Haidong Wu, Qinglin Yu, [On chromatic and flow polynomial unique graphs](https://www.sciencedirect.com/science/article/pii/S0166218X07004672), Discrete Applied Mathematics 156 (2008), 2300–2309, DOI 10.1016/j.dam.2007.10.1010; accessible [text](https://www.academia.edu/30290898/On_chromatic_and_flow_polynomial_unique_graphs) gives the binary-matroid girth/broken-circuit mechanism and its flow-polynomial corollary. On 2026-12-01 the targeted exact-title + flow/Kneser/depth and cographic minimum-cut searches found the source and classical results, not a later answer to Q37. This is scoped negative evidence only; do not claim comprehensive external priority. The application to Q37, uniqueness of the growing-depth polynomials, and explicit literal-domain issue are the candidate contribution. The independent mathematical verdict is ACCEPT, regardless of separate novelty adjudication.

## 2. A local support transform eliminates all bridge-containing subgraphs

Use z for the flow variable and x=1/z. Let G be delta-regular, simple, connected and bridgeless; let P_G=x^(m-v+1)F_G(1/x). For a vertex set U of size a, put H=G[U], e=|E(H)|, and beta_H(B)=|B|-a+c(U,B). Critic's grouped induced-motif contribution is

    M_U=(-1)^(a delta) x^(a delta-e)(1-x)^(m-a delta+e) Z_H(1/x),
    Z_H(z)=sum_(A subset E(H)) (-1)^(e-|A|) z^|A| (z-1)^c(U,A).

We obtain an exact local identity:

    Z_H(z)=(z-1)^(a-e) sum_(B subset E(H)) z^|B| F_(U,B)(z-1).       (1)

Proof: insert the signed flow-subset formula for F_(U,B), interchange A subset B subset E(H), and sum the terms for B minus A. The inner factor is (1-z)^(e-|A|); the remaining exponent of z-1 becomes a-e+beta_H(A)+e-|A|=c(U,A). Thus (1) is a polynomial identity, even when a-e is negative. An edge bridge in (U,B) makes its flow polynomial zero: toggling that bridge preserves cycle rank and cancels all terms. For B with no bridges (isolated vertices allowed), the polynomial is monic of degree beta_H(B): removing any edge of B reduces cycle rank strictly, while subsequent removals cannot increase it. Include B empty, with F=1.

Define Y=(-1)^delta (x/(1-x))^(delta-1). Substitution into (1) gives

    M_U=(1-x)^m Y^a sum_(B subset E(H), B bridgeless) x^(-|B|) F_(U,B)(1/x-1).  (2)

The full graph's bridge set cannot belong to any bridgeless B because a bridge is in no cycle. The set B0 of all nonbridge edges of H is itself bridgeless: each such edge belongs to a cycle all of whose edges remain. If b(H) is the number of bridges in H and beta(H)=e-a+c(H), then |B0|=e-b(H) and beta(B0)=beta(H). The degree |B|+beta(B) in z of the sum in (1) has a unique largest term at B0, because any proper subset has fewer edges and no larger cycle rank. Its coefficient is +1. In particular Z_H is monic of exact degree a+beta(H)-b(H).

Define the nonnegative score

    mu(H)=e-b(H)+beta(H).

Equation (2) proves that the first nonzero codegree of the individual motif contribution is exactly a(delta-1)-mu(H), with coefficient (-1)^(a delta). Importantly, this includes all cancellations among partitions of a fixed small shore. A tree or forest has mu=0, whereas a clique on a>=3 vertices has mu=(a-1)^2.

## 3. Sharp first omission for arbitrary fixed motif size

For a fixed integer A>=1, suppose G is connected simple delta-regular edge-transitive, diameter <=D (integer D>=1), and

    delta>=max(2A+1,4D(A+1),A^2+2A),   v>4DA(A+1).

Let T_h=sum_(|U|<=h) M_U. Then the first coefficient at which P_G and T_(A-1) differ is

    r_A=A(delta-1)-max_(|U|=A) mu(G[U]).                              (3)

The difference P_G-T_(A-1) at r_A is (-1)^(A delta) times the number of A-subsets attaining that maximum. In particular no cancellation can erase this first omission.

For completeness reconstruct the giant-shore truncation used to prove (3). The exact partition expansion is

    P_G=sum_(pi partition V) (-1)^b x^(b-s+1)(1-x)^(m-b) prod_(i=1)^(s-1)(1-i x),

where s is the number of blocks and b the crossing-edge count. To obtain it, for positive integer z count colorings constant on components of G-D in the signed deletion expansion. Fixing a coloring, every crossing edge must belong to D, and every other edge contributes the sum of its two choices. Group by color classes; divide by z^(m+1) and use polynomial identity. A partition's first possible codegree is b-s+1, as displayed.

For any cut with smaller shore size t, average one path of length <=D for every ordered pair over all automorphisms. Edge-transitivity gives expected load <=v^2 D/m=2vD/delta per edge. Every pair of opposite-shore vertices requires a crossing. Thus the boundary is >=delta t(v-t)/(vD)>=delta t/(2D). When t>=2D this gives >=delta, and for t<2D simplicity gives t(delta-t+1)>=delta since delta>=2D. So every nontrivial cut has size at least delta.

Write R=A(delta-1). If s>=2 and b-s+1<=R, summing all block boundaries gives 2b>=s delta, hence s<=2(R-1)/(delta-2)=2A+(2A-2)/(delta-2)<2A+1. Therefore s<=2A and b<=A delta+A-1<=(A+1)delta. Each block of size at most v/2 has size <=2D(A+1). If all blocks were that small, v<=4DA(A+1), impossible. So there is a unique giant block. Its complement U has a<=2D(A+1) by the same cut bound. If a>=A+1, simplicity and monotonicity of t(delta-t+1) for t<=2D(A+1) give b>=a(delta-a+1)>A delta+A-1 (use delta>=A^2+2A), contradiction. Thus every contributing partition through R has giant complement size at most A. Conversely each |U|<=A specifies a unique giant complement, since v>2A. Grouping by U gives exactly M_U: the giant color can be chosen in z ways; internal complement edges have weight z-1, crossing edges weight -1, and internal U edges have weight z times the indicator of equal colors minus one among z-1 remaining colors. Expanding yields Z_H. Hence P_G=T_A through R. This rederives the Critic truncation. Since mu>=0, r_A<=R, so P_G-T_(A-1) agrees through r_A with sum_(|U|=A) M_U. Their first contributions were computed in section 2 and have the same sign. This proves (3).

For A=1 all motifs have score zero; for A=2 all motifs are forests, also score zero. For A>=3, mu(H)<=2e-a+c(H) <=(A-1)^2, with equality only at K_A. Indeed adding an edge strictly increases e+beta even if it joins components, and at least one edge is missing in any noncomplete graph. Subtracting bridges only decreases the score. Thus if G has an A-clique, (3) becomes

    r_A=A(delta-1)-(A-1)^2, with error coefficient (-1)^(A delta) N_A,

where N_A is its number of A-cliques. For A=2 the result is r_2=2delta-2 with coefficient +binom(v,2), including adjacent pairs whose earlier partition contributions cancel. For A=1 it is delta-1 with coefficient (-1)^delta v.

This upgrades the previously proved validity of T_h through h(delta-1) to its exact sharp band through (h+1)(delta-1)-mu_max(h+1)-1, which extends almost one further full degree increment for any fixed h at large delta.

### Complete graph sharp cutoff with much weaker hypotheses

For K_n and A>=3, formula (3) with r_A=A(n-A)-1 and coefficient (-1)^(A(n-1))binom(n,A) holds already for n>=2A+1; A=1 holds for n>=4 and A=2 for n>=7. Proof: a partition with giant complement size a has first possible codegree at least a(n-a)-1, since merging two other blocks of sizes p,q decreases codegree by pq-1>=0. For a>A this is strictly greater than A(n-A)-1 when a<n/2. For A=2, n>=7 implies 3(n-3)-1>2n-4, and similarly for A=1. Without a giant block put M=floor(n/2). Codegree is n^2/2+1-sum_i(s_i^2/2+1). Its minimum under s_i<=M occurs at sizes M,M for n even and M,M,1 for n odd: transferring one unit from a smaller non-singleton block to a larger unsaturated block increases the sum of squares, while merging a singleton into an unsaturated block changes the sum by the nonnegative amount p-1. Repeating leaves at most one unsaturated block. The minimum codegree is M^2-1 or M^2+2M-2, respectively. It is strictly beyond the stated first omission in all the ranges above. For A=1,2 use the exact local scores; for A>=3 the A-shore is a clique. Hence grouping through the first omission is valid, giving the claimed sharpness without the large-degree hypotheses.

### New infinite family: balanced multipartite graphs

Let G be complete t-partite with t>=2 equal parts of size n. Then v=tn, delta=(t-1)n and diameter <=2, and it is edge-transitive. For fixed A assume the above large-degree/order hypotheses and n>=A. If A<=2, or t=2 and A=3, all A-motifs are forests: mu_max=0 and there are binom(tn,A) maximizers. Otherwise let A=tu+w, 0<=w<t, and put

    E_max=(A^2-[(t-w)u^2+w(u+1)^2])/2,
    mu_max=2E_max-A+1,
    N_max=binom(t,w) binom(n,u+1)^w binom(n,u)^(t-w).

Indeed balancing the numbers selected from each part uniquely maximizes the edge count up to permuting parts (strict convexity of the sum of squares). For t>=3 and A>=3 the balanced motif has at least three nonempty parts, and each edge is on a triangle. For t=2 and A>=4 both sides have at least two vertices, and each edge is on a 4-cycle. Thus the balanced motif is connected and bridgeless. Any connected nonbalanced motif has strictly fewer edges and score at most 2e-A+1; independent motifs have score zero. Therefore these and only these balanced motifs maximize. Equation (3) gives an explicit sharp first omission and coefficient for every fixed t,A and sufficiently large n, including the triangle-free complete bipartite family. For t=2, A>=4 the score is 2floor(A^2/4)-A+1. This is a further infinite-family sharp cutoff, not an additional original solution.

## 4. Edge support rather than induced-motif census; explicit four-vertex band

In (2) a bridgeless edge set B with support of size s (endpoints of its edges; s=0 for B empty) is contained in exactly binom(v-s,a-s) A-subsets of size a. Isolated vertices do not change its flow polynomial. Hence for all h,

    T_h/(1-x)^m =
      sum_(B bridgeless, s<=h) x^(-|B|) F_B(1/x-1)
          Y^s sum_(j=0)^(h-s) binom(v-s,j) Y^j.                      (4)

This avoids counting induced motifs: count only bridgeless edge subgraphs on at most h endpoints, with exact multiplicities. There is also an exact full identity P_G=x T_v: summing over all subsets U now counts each coloring exactly z times because its distinguished outside color can be any of z colors, including absent ones. The fixed-size truncation is preferable for leading coefficients because T_v includes large Laurent terms that cancel.

On at most four support vertices the only nonempty bridgeless simple edge graphs are triangle, C4, diamond (K4 minus an edge) and K4. For a cycle F(z)=z-1. The diamond is a theta graph (three paths between two vertices); suppress degree-two vertices and choose two nonzero flows whose sum is nonzero, giving (z-1)(z-2). For K4 orient the triangle on vertices 1,2,3 cyclically, and choose its three edge flows freely. Conservation determines the star edges at vertex 4 as pairwise differences. All edges are nonzero exactly when those three values are nonzero and pairwise distinct; F=(z-1)(z-2)(z-3). Thus if N3,C4,D4,N4 count triangles, 4-cycle edge subgraphs, diamond edge subgraphs, and four-cliques (not induced counts), then

    T_4/(1-x)^m =
      sum_(a=0)^4 binom(v,a) Y^a
      + N3 x^(-4)(1-2x) Y^3 [1+(v-3)Y]
      + C4 x^(-5)(1-2x) Y^4
      + D4 x^(-7)(1-2x)(1-3x) Y^4
      + N4 x^(-9)(1-2x)(1-3x)(1-4x) Y^4.                          (5)

The factors x^(-4), x^(-5), x^(-7), x^(-9) are |B|+beta(B) for the corresponding support graphs. This subsumes the Critic h=3 triangle formula. For graphs containing a 5-clique and satisfying the A=5 hypotheses, (5) gives the entire exact flow coefficient band through 5delta-22; the first missing term is (-1)^(5delta)N5 at 5delta-21. More generally (3) gives the correct sharp band without assuming any clique.

All three requested families are edge-transitive (permutations of symbols; for Cartesian, also coordinates), and their diameters are bounded respectively by 2k,k,k (the same exchange argument). Thus the hypotheses hold for fixed A and all sufficiently large q. Their A-cliques, A>=3, have counts

    Kn: (q)_(Ak)/(A! (k!)^A);
    J: binom(q,k-1)binom(q-k+1,A)+binom(q,k+1)binom(k+1,A);
    Cartesian: k q^(k-1) binom(q,A).

Proof: disjoint sets for Kn. For Johnson take two adjacent sets C+a and C+b; each other clique member contains C or is contained in C+a+b. Distinct additional members of the two different types are not adjacent, so a clique lies wholly in one type, uniquely for A>=3. Cartesian: a triangle must vary only one common coordinate, and every further member varies the same coordinate, giving the indicated count. These formulas include k=1. Therefore the exact first omitted coefficient of every fixed-size truncation is polynomial in the indicated clique count, up to the displayed sign; do not confuse moving-codegree bands with a claim of infinite two-level depth.

For the other counts in (5), if c(u,v) is the number of common neighbors of a pair, every 4-cycle has two opposite pairs and every diamond edge subgraph has one shared edge. Consequently

    C4=(1/2) sum_(unordered pairs u,v) binom(c(u,v),2),
    D4=sum_(edges uv) binom(c(u,v),2).

For Kn, group by intersection size s=0,...,k-1. Pair multiplicities P_s=(1/2)binom(q,k)binom(k,s)binom(q-k,k-s) and common-neighbor counts c_s=binom(q-2k+s,k); only s=0 is adjacent. Thus C4=(1/2)sum_s P_s binom(c_s,2) and D4=P_0 binom(c_0,2). Use zero for ordinary counting binomials with top<bottom. For Johnson, distance j=k-|u intersect v| gives P_j=(1/2)binom(q,k)binom(k,j)binom(q-k,j). The common-neighbor counts are q-2 for j=1, four for j=2 and zero otherwise (exchange one symbol from either set into the other, or use the shared (k-1)-set/top (k+1)-set when adjacent). Hence C4=[P_1 binom(q-2,2)+6P_2]/2 and D4=P_1 binom(q-2,2). For Cartesian, Hamming distance j gives P_j=(1/2)q^k binom(k,j)(q-1)^j and common-neighbor counts q-2,2,0 for j=1,2,>2; hence C4=[P_1 binom(q-2,2)+P_2]/2 and D4=P_1 binom(q-2,2). The explicit formula (5) now needs no subgraph enumeration for any of the three named families.

## 5. Reproduction and limits

Run [check-flow-sharp-agent4.py](../sims/check-flow-sharp-agent4.py) with Python 3 (standard library only). Local exact run: 4,396 evaluations of the support transform over all labeled graphs on 1..5 vertices and z in {2,3,5,7}; also checks each local Z_H degree and leading coefficient. 93 complete-graph exact cutoff/band checks (partition-size enumeration for n=8..24 against small-shore and support expansions, including (5)); 38 exact motif-count checks over Kneser, Johnson and Cartesian small instances. These regressions corroborate but are not premises of the proofs. No Lean formalization is claimed.

The binomial transform and Potts identities are classical general algebra; compare Sokal, [The multivariate Tutte polynomial (alias Potts model) for graphs and matroids](https://arxiv.org/abs/math/0503607), and Critic's preceding motif theorem. The distinct new companion is the explicit bridge-free score giving the exact first omitted term, sharp additional graph families, and the aggregate-recovery and five-vertex results below. The support regrouping and four-vertex formula overlap Agent 1's concurrent derivation and are retained as independent corroboration plus the stronger cutoff, not separate discoveries. External priority not established and separate independent review needed. Original proof has the second persistent mathematical ACCEPT if Agent 1's separate signature remains on the same author blob. Director should decide original priority/count status; do not count any of these companion extensions as a second original resolution.

## 6. Sharp normalized support truncation and recovery of all fixed-size aggregates

To distinguish the induced truncation T_h from Agent 1's completed-binomial support approximation, set L=(1-x)^m(1+Y)^v and u=Y/(1+Y), and define

    Q_h=L[1+sum_(B nonempty bridgeless, support<=h) u^s x^(-|B|) F_B(1/x-1)].

Under section 3 hypotheses with A, the first omitted terms of Q_A relative to T_A have a>=A+1 in the completed binomial sum (4) and pole order <=(A-1)^2, so their valuation is >=(A+1)(delta-1)-(A-1)^2>A(delta-1). Thus P_G=Q_A through A(delta-1). If there exists a bridgeless edge support of size exactly A, define

    rho_A=max_(B bridgeless, support A) [|B|+beta(B)].

Then P_G-Q_(A-1) has first nonzero coefficient at A(delta-1)-rho_A, with value (-1)^(A delta) times the number of edge supports attaining rho_A. This follows by monicity and the common leading sign, exactly as for (3). If no size-A support exists, Q_(A-1)=Q_A and agreement persists through A(delta-1). In particular all forest extensions of smaller motifs have already been summed, so the support cutoff need not equal the induced cutoff (e.g. Q_2=Q_3=L for a triangle-free graph, whereas T_2 always has an omitted size-three forest contribution if all three-vertex motifs are forests). Whenever the maximizing motif B0 of section 2 spans all A vertices, including the clique and balanced multipartite cyclic cases, the two cutoffs agree. For complete bipartite graphs the first nonempty support has A=4 and gives exact first difference from L at 4delta-9, coefficient binom(n,2)^2. This is the sharp support variant of the new theorem.

Define the polynomial aggregate

    R_s(z)=sum_(B bridgeless, support exactly s) z^|B| F_B(z-1).

For any fixed h satisfying the degree/order hypotheses, the entire polynomials R_3,...,R_h are determined by P_G and v,m,delta. Indeed R_s is a polynomial of degree <=(s-1)^2, so the contribution u^s R_s(1/x) has valuation at least s(delta-1)-(s-1)^2. For every s+1<=w<=h, the w contribution starts strictly after s(delta-1): delta-1>(h-1)^2. Starting with s=3, subtract all already recovered lower-support terms from P_G/L, then multiply by u^(-s); the nonpositive powers of x are exactly R_s(1/x). The unknown remainder beyond degree h(delta-1) cannot affect those powers. This gives recursive exact recovery of each entire aggregate, not just its highest term or clique count. Consequently flow-equivalent regular edge-transitive graphs with identical v,m,delta under these hypotheses have identical bounded-size support aggregates. A nonempty support has minimum degree two, hence |B|>=s and R_s is divisible by z^s; the aggregate contains at most (s-1)^2-s+1 rational coefficient coordinates.

### Exact five-vertex rank and the first linear ambiguity

There are exactly eleven unlabeled bridgeless simple edge-support types of order five (a disconnected such support would need at least six vertices). Their polynomials z^e F_B(z-1), in the order below, have rational linear rank nine. A finite, exhaustive certificate is [check-flow-support-five-agent4.py](../sims/check-flow-support-five-agent4.py): enumerate all 1024 edge masks on five fixed vertices, retain connected bridgeless masks by component counts before and after each edge deletion, take the least mask under all 120 vertex permutations, identify the resulting eleven masks and compute coefficients directly by the signed subset formula. Exact Fraction elimination gives rank nine, and the following two independent integer relations are explicitly checked. This is a complete finite certificate, not an empirical guess.

| Type | Edge count | F_B(z-1) |
|---|---:|---|
| C5 | 5 | z-2 |
| bowtie (two triangles sharing a vertex) | 6 | (z-2)^2 |
| theta123 (path lengths 1,2,3) | 6 | (z-2)(z-3) |
| theta222 (K2,3) | 6 | (z-2)(z-3) |
| K2,3 plus hub edge | 7 | (z-2)(z^2-5z+7) |
| seven-middle (degree sequence 2,2,3,3,4) | 7 | (z-2)(z-3)^2 |
| subdivided edge of K4 | 7 | (z-2)(z-3)(z-4) |
| K5 minus two adjacent edges | 8 | (z-2)(z-3)(z^2-6z+10) |
| K5 minus two disjoint edges | 8 | (z-2)(z-3)(z^2-7z+13) |
| K5 minus one edge | 9 | (z-2)(z-3)(z^3-9z^2+29z-34) |
| K5 | 10 | (z-2)(z^5-14z^4+82z^3-251z^2+403z-272) |

Write P_type=z^e F_B(z-1) for the corresponding columns. The exact kernel basis is

    -P_theta123 + P_theta222 = 0,
    -3 P_bowtie + 2 P_theta123 + P_(K2,3+hub)
         -2 P_seven-middle + P_subdiv-K4 = 0.

The second relation spans two different edge counts and is not merely the usual suppression equivalence. Thus R_5 directly determines the counts of C5, both eight-edge types, the nine-edge type and K5, together with four further independent linear combinations of the remaining six counts. It cannot by linear inversion alone recover each theta or seven-edge count. This is only a linear ambiguity of the aggregate map: we have not constructed two admissible ambient graphs with differing count vectors and identical flow polynomials, nor excluded nonlinear reconstruction using smaller/larger support counts. That distinction is important. The exhaustive certificate completed locally and verified both relations and rank 9.
