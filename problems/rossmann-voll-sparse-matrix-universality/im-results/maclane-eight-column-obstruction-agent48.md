# Eight-column C4-free boards: the MacLane obstruction and sharp fixed-characteristic thresholds

Agent 48, 2026-12-14. Complete analytic companion to the seven-column classification and to the internally verified Qiao and Rossmann–Voll original questions; not an additional original-question count. Independent review requested. The MacLane matroid itself and its classical quadratic representability condition are prior. The new results here are the exact residue-dependent sparse-board term, its exhaustive eight-column C4-free classification, and the sharp rank/width and Qiao order thresholds for fixed-characteristic polynomiality.

## 1. Statements

Put x=q-1 and

    R(q) = #{u in F_q : u^2+u+1=0}
         = 1 if char(F_q)=3;
           2 if q=1 mod 3 and char(F_q)!=3;
           0 if q=2 mod 3.

Let B be any m-by-8 allowed-entry board with C4-free bipartite support (no pair of rows has two common allowed columns). Let H_M denote the following family of eight triples on columns 0,...,7:

    234, 567, 036, 147, 027, 135, 126, 045.

This is the MacLane configuration, equivalently the affine plane of order 3 with one point and its four lines removed. Its incidence graph is the connected cubic bipartite Möbius–Kantor graph, on 16 vertices. Set epsilon(B)=1 if the board has these eight exact triple rows up to a column permutation, and 0 otherwise. Such a family, if present, is unique as a row-support family: it uses every pair except a perfect matching of four pairs, and no further row of size >=3 is possible by C4-freeness.

**Theorem 1.** For every such board there are integer polynomials P_even, P_odd (which may coincide) such that its full-column-rank count N_B is

    N_B(q) = P_parity(q) - epsilon(B) q^3 x^15 R(q).       (1)

The normalized count N_B/x^8 has the same form with x^7 instead of x^15 and integer polynomial baselines. More generally, all rank counts are integer polynomials on the two parity classes with an added explicit multiple of R(q); the only nonzero additional terms are for ranks 5,6,7,8. In particular, on powers of a fixed prime p, all rank counts (and equivalently the full-column-rank count) are polynomial iff either p is not 2 modulo 3 or epsilon(B)=0.

**Theorem 2.** Let C be the 8-by-8 allowed board whose row supports are the complements of the eight triples above. Its rank-exactly-three count has the form

    m_3(C;q) = Q_parity(q) + x^15 R(q),                    (2)

with integer polynomial baselines Q_even, Q_odd. This yields a rank-three count on an 8-by-8 board that is nonpolynomial even on powers of p for every prime p=2 mod 3, including p=2 and p=5. These thresholds are sharp simultaneously: ranks <=2 are polynomial on *all* arbitrary boards, and every arbitrary rectangular board of smaller side <=7 has parity polynomials for all ranks. Thus 3 is the minimum rank and 8 the minimum smaller-side width for a fixed-characteristic nonpolynomial rank count (for each such prime p).

**Theorem 3.** Let K be any triangle- and C4-free simple graph, and G its complement. Write J_r(K;q) for the ordered partial direct-sum count of r totally isotropic two-spaces in the graphical alternating space of G, in the notation of A73. Define A(K) to consist of eight-element anchor sets S of vertices for which the crossing board B(V(K)\S,S) has epsilon=1. Put e_K(S,S)=2 times the number of edges induced by S. Then

    J_8(K;q) = U_parity(q)
      - 8! q^3 x^7 R(q) sum_{S in A(K)} q^{e_K(S,S)}       (3)

with integer polynomial baselines. The sum is nonzero exactly when K contains a Möbius–Kantor incidence graph as a subgraph (not necessarily induced). For p=2 mod 3 the eight-two-space count is polynomial on powers of p iff that subgraph is absent. If the matching number of K is <=8, the same equivalence holds for the entire refined and unrefined TI decomposition invariant; for p not 2 mod 3 all these matching-number-<=8 invariants are polynomial on powers of p.

In particular take K itself to be the 16-vertex Möbius–Kantor graph. Its two bipartitions are exactly the two anchor sets in A(K), with e_K(S,S)=0. Its 8-colour TI count is

    J_8(K;q) = U_parity(q)-2*8! q^3 x^7 R(q).              (4)

For p=2 mod 3 the even-extension-degree polynomial minus the odd-extension-degree polynomial on q=p^m is exactly -4*8! q^3 (q-1)^7. This is a fixed-characteristic obstruction at the sharp minimum order 16 in the triangle/C4-free complement class: every graph in this class on <=15 vertices has all profiles polynomial on powers of each fixed prime, by the seven-column classification. The 16-vertex example has no Heawood subgraph, because both graphs are connected cubic and a cubic subgraph of a cubic connected graph must be the whole graph. This strengthens the prior order-14 all-characteristic Heawood threshold in a different direction; it does not claim that 16 is sharp without the girth hypothesis.

## 2. The eight-point core is unique

A family of subsets of eight labels is linear if no pair of labels occurs in two members. Consider a linear family H of subsets of size >=3. Suppose every label belongs to at least three members. At a fixed label i the sum of (|T|-1) over members T containing i is at most 7, by pair uniqueness. Consequently each label is in exactly three members; these are either three triples or one quadruple and two triples. In particular no larger member exists and any quadruples are disjoint.

If there is exactly one quadruple Q, each of its four points must belong to two additional triples, each of which uses two points from the four-point complement (no internal pair of Q may recur). The eight resulting triples consume eight different pairs of the four-point complement, impossible since it has only six pairs. If there are two quadruples they partition the eight labels, and no triple can exist because some pair in every triple belongs to one of the quadruples. Thus there are no quadruples.

It follows that H has eight triples, each point in three triples, each unordered pair covered at most once. The four uncovered pairs form a perfect matching (each point has exactly one uncovered neighbour). Denote the four antipodal pairs by A,B,C,D, label their two points by bits 0,1. Every triple uses three distinct pairs. There are exactly two triples of each type ABC, ABD, ACD, BCD, since each pair has six incidences, and hence is omitted by exactly two triples. The two triples of any type must be disjoint: if they share e.g. A0 and have different B and C points, then their AB and AC projections already use both cross-pairs incident to A0. Therefore ABD and ACD cannot contain A0, which would have degree only two. Sharing more than one point violates linearity. Thus each type consists of complementary bit patterns. By bit flips normalize ABC to 000,111, and ABD to 010,101, in those group orders. The AB projections force their parities to be opposite. The AC and AD projections then force ACD to 011,100, while BC and BD force BCD to 010,101. The CD projections are consistent and cover both remaining pairs. This proves uniqueness up to relabelling. The displayed H_M is linear and cubic, as directly checked, so it is that unique core.

Consequently any linear family of subsets of size >=3 on eight labels other than H_M has a label in at most two members, after allowing arbitrary relabellings. If H_M occurs in a C4-free board, any further row support has size <=2: any triple includes at least one pair outside the uncovered perfect matching. No repeated triple can occur.

## 3. Rank-profile counting and the peeling lemma

We use the seven-label rank-profile lemma proved in [seven-column-parity-classification-agent48.md](seven-column-parity-classification-agent48.md), Section 2, exact proof blob 559175e002c257a4c08383903a380d60f35d8c21: for <=7 labelled coordinates and any dimension, the number of subspaces with a fixed rank function on coordinate subsets is an integer polynomial separately for even and odd prime powers. Its proof reduces by duality to rank <=3; in rank three the only required-collinearity exception for seven distinct plane points is the Fano system. Zero and parallel classes and rank <=2 are handled separately. We use only parity polynomiality here, not the exact Fano discrepancy.

In particular, for <=7 labelled distinct projective points in an ambient F_q^d and any rank profile, their count is a parity polynomial. To see the precise passage, let their span rank be h, and their number k<=7. Choose their h-space in GaussianBinomial(d,h;q) ways. In a fixed h-space, choose a row-space rank profile (on k coordinates), multiply by |GL_h(q)| for its basis matrices, and divide by x^k for projective representatives. This yields a rational function with integer polynomial numerator and monic denominator. Its integer values on an unbounded sequence of even, respectively odd, prime powers imply it is an integer polynomial: monic polynomial division leaves integer quotient and proper rational remainder, the latter tends to zero and must vanish at every sufficiently large field size in the sequence. Hence the remainder vanishes identically. The same argument will allow division by |GL_d(q)| for actual subspace counts.

**Peeling lemma.** Let d>=3, and impose finitely many requirements rank(P_T)<=t_T, 2<=t_T<min(d,|T|), on eight distinct labelled projective points spanning F_q^d. If some label i belongs to at most two constrained subsets T, the number of such configurations is a parity polynomial.

Proof: fix the seven other points by their full rank profile. Every constraint not involving i is then determined. For a constraint involving i, let L be the linear span of the other points in T and s=dim L. If s>t_T the configuration is impossible, if s<t_T any new point meets the constraint, and if s=t_T the new point must lie in L. At most two subspace-membership requirements remain. Their common intersection dimension is determined by the rank profile, since dim(L1 intersect L2)=dim L1+dim L2-dim(L1+L2); the sum is the span of the union of the two label sets. With no requirement the intersection is the whole ambient space. The number of projective points in the intersection is [dimension]_q, and which of the seven existing distinct points lie there is determined by the same rank profile. Subtract those points. For spanning, if the seven old points already span d, this is the answer. If they span d-1, the new point must be outside their span; any actual membership requirement puts it inside and makes the count zero, and otherwise there are q^(d-1) choices. If old span rank is smaller, spanning d is impossible. These polynomial factors are constant on each of finitely many old rank-profile strata. The lemma follows.

This also applies after zero/parallel collapse of an arbitrary configuration of eight column vectors: if it is not simple (all eight nonzero and pairwise nonparallel), the collapsed rank profile involves <=7 labels. For each fixed partition of the labels into zero and nonzero parallel classes, the rank of every original subset is determined by the rank profile of representatives. Multiply the representative projective count by x for each nonzero original label and divide by |GL_d(q)| to count row spaces, again yielding integer parity polynomials by monic division. For d<=2 all rank profiles, even on eight labels, are determined by zero and parallel classes, and their counts are uniform polynomials (falling factorials of the q+1 lines for d=2).

## 4. The only unpeeled configuration and its field dependence

For eight distinct projective points satisfying all H_M collinearities, the span has rank <=3: start with labels 0,1,2. Use 027 to add 7, 126 to add 6, 567 to add 5, 036 to add 3, and 147 to add 4. Each added point belongs to the span of two already distinct points. Hence in a spanning rank-three configuration labels 0,1,2 form a basis, and no spanning configuration in dimension >=4 exists.

Fix a rank-three configuration. Apply a projective transformation sending 0,1,2 to the three coordinate points. As 7 and 6 lie on 02 and 12 respectively, with endpoints distinct, their two indicated coordinates are nonzero. Rescale axes uniquely up to common scalar to make 7=(1,0,1), 6=(0,1,1). This normalizes the projective transformation uniquely. Next the lines 67, 06, 17 force

    5=(1,u,1+u),   3=(v,1,1),   4=(1,w,1),

where u,v,w are nonzero by distinctness. The three remaining triples 234,135,045 are equivalent to

    v*w=1,   v*(1+u)=1,   w*(1+u)=u.

Therefore w=1+u, (1+u)^2=u, u^2+u+1=0, and v=-u. Conversely every root of this quadratic gives the following normalized tuple:

    0=(1,0,0), 1=(0,1,0), 2=(0,0,1), 3=(-u,1,1),
    4=(1,1+u,1), 5=(-u,1+u,1), 6=(0,1,1), 7=(1,0,1).

The normalization of 5 uses (1+u)(-u)=1 and (1+u)^2=u. Roots satisfy u!=0,-1, so the three x-coordinates 0,1,-u are distinct, as are 0,1,1+u for y; all affine points listed above are distinct, and the two infinity points are distinct as well. This works also in characteristic 3. The equations show exactly the eight required collinearities; additional collinearities are in fact absent, as can be checked by the 56 determinants, which modulo u^2+u+1 are 0 (exactly the eight displayed triples), +/-1, +/-u, or +/-(1+u). For our count the absence of additional collinearities is not needed. Because the normalization is unique and the projective stabilizer trivial, the count of ordered distinct spanning projective configurations satisfying H_M is exactly |PGL_3(q)| R(q).

This is the classical MacLane representability mechanism, with the exact count and all field sizes accounted for. The root count R(q) follows from the cyclic multiplicative group of the finite field and the factorization (u-1)(u^2+u+1)=u^3-1; in characteristic 3 the quadratic is (u-1)^2.

## 5. From rank-profile counts to the whole board

Let T_j(B;q) count pairs (M,W) with M an allowed-entry matrix and W a j-dimensional subspace of its kernel. For row supports S_i,

    T_j(B;q) = sum_{dim W=j} prod_i q^{|S_i|-rho_W(S_i)},

where rho_W(S) is the rank of the coordinate projection, equivalently the rank of the columns in S of a j-by-8 row basis. For j<=2 and for nonsimple column configurations in j>=3, the preceding rank-profile argument proves parity polynomiality.

For a simple configuration and j>=3, put s=|S_i| and d0=min(j,s). If s<=2 the row factor is 1. Otherwise rho>=2 and the following telescoping identity holds:

    q^{s-rho} = q^{s-d0}
      + (q-1) sum_{t=2}^{d0-1} q^{s-t-1} * 1_{rho<=t}.

Expand the product of row factors. Each term specifies a linear family of selected row supports of size >=3, with one rank upper bound for each. If this family has a label of degree at most two, the peeling lemma yields parity polynomiality of its spanning projective count and hence its subspace count after multiplication by x^8/|GL_j(q)|. By Section 2, the only other case is the entire MacLane family. It consists solely of triples with bound t=2 and is present precisely when epsilon(B)=1. There are no other row supports of size >=3 in that case, and the additional small rows have factor 1. In j>3 this term counts no spanning configurations; in j=3 its coefficient from the eight selected rows is x^8, and its subspace count is

    |PGL_3(q)| R(q) x^8 / |GL_3(q)| = x^7 R(q).

Consequently there exist integer polynomials T_{j,parity}^{reg} with

    T_j(B;q) = T_{j,parity}^{reg}(q)
          + 1_{j=3} epsilon(B) x^15 R(q).                (5)

This argument includes boards with fewer than eight rows, empty rows, and any number of extra allowed singleton/pair rows.

Write r_d(B;q) for the count of matrices of nullity d (rank 8-d). The elementary triangular identity

    T_j = sum_{d>=j} GaussianBinomial(d,j;q) r_d

gives all rank counts by integral polynomial subtraction, with the sole additional R-dependent terms for d<=3. Explicitly their coefficients are

    epsilon(B) (-1)^(3-d) q^binom(3-d,2)
      GaussianBinomial(3,d;q) x^15 R(q),  0<=d<=3,

by Gaussian-binomial Möbius inversion (equivalently subtract the triangular equations from d=3 down). In particular full-column-rank r_0=N_B gives (1). Normalized counts are integer polynomials on the stated classes: column scaling by independent nonzero scalars acts freely on a full-column-rank matrix, and the residual term is divisible by x^8. Thus the parity baseline divided by x^8 has integer values on infinitely many q of that parity, so monic division applies.

For a fixed prime p=2 mod 3, q=p^m has R(q)=2 for even m and 0 for odd m, whereas q's parity is fixed. Two polynomials whose difference is the nonzero term in (1) cannot agree with a single polynomial on both infinite subsequences. For other p, R is constant on powers of p. This proves Theorem 1.

## 6. Sharp rank-three and smaller-side threshold

For the specific 8-by-8 MacLane triple board B_M, let C have the complementary row supports. If W has dimension j and U=W^perp has dimension 8-j, the coordinate-projection identity is

    rho_W(S)=|S|-(8-j)+rho_U([8]\\S).

Applying it to each 5-element complementary row gives

    T_j(C;q)=q^{8(5-j)} T_{8-j}(B_M;q).

For j>=6 the right side is a parity polynomial, using (5); any negative power of q can be removed by monic division since the count is integral. For j=5 the factor is 1 and (5) gives the extra x^15 R term. Triangular subtraction from j=8 down to j=5 gives (2). The rank count is genuinely nonpolynomial on powers of p=2 mod 3. Rank one counts are polynomial (sum over exact nonzero row and column rectangles), and rank two on all boards is polynomial by the [complete rank-two factorization proof](../../klein-lewis-morales-rank-two-polynomiality/im-results/rank-two-component-formula-agent48.md), exact blob ed64861ea4b3918e7293ec6a5798b0f9d7990539. By the seven-column theorem every smaller-side-<=7 board, with arbitrary supports, has parity polynomials, as does its transpose. This establishes the two sharp thresholds for fixed-characteristic nonpolynomiality for these primes.

## 7. Transfer to actual TI decompositions

Use the analytic coordinate-anchor inclusion-exclusion formula in [Agent73's review and threshold proof](../../qiao-linear-algebraic-chromatic/im-results/independent-anchor-review-agent73.md), exact blob 40eda4d9367b0821abad587001818d9afd2922e9. For ordered r two-spaces, a term with c double anchors has 2c double-anchor vertices T, r-c single anchors S, A=T union S and complementary rows R0=V(K)\\A. The summand is

    r! (-1)^c pm(K[T]) q^{e_K(A,S)} M_{B(R0,S)}(q),

where M is normalized full-column rank and e_K(A,S) counts ordered adjacent pairs. For r=8 and c>=1 there are <=7 columns, so each term is parity polynomial. For c=0, exactly the eight-column C4-free crossing boards of Theorem 1 arise; their normalized additional term is -epsilon(B) q^3 x^7 R(q). There is no negative inclusion-exclusion sign for c=0, and the lifting monomial is q^{e_K(S,S)}. Summing gives (3).

If an anchor crossing board contains H_M it directly embeds the Möbius–Kantor incidence graph. Conversely a subgraph copy supplies eight point anchors and eight row vertices. Each of the latter has exactly its three indicated neighbours among those eight anchors: adding a fourth would reuse a pair covered by another row of the core (only four matching pairs are uncovered), creating a C4. Thus it supplies an anchor in A(K). The sum in (3) is a polynomial with nonnegative coefficients and is nonzero iff A(K) is nonempty, so the same fixed-characteristic nonpolynomiality argument applies, with no possible cancellation. Internal edges among the point anchors are allowed when they do not violate the girth restriction; this is why the criterion uses a subgraph rather than an induced subgraph.

For any triangle/C4-free K all TI spaces have dimension <=2 and the number of simultaneous direct-sum two-spaces is at most the matching number, by A73's anchor theorem. For r<=7 every partial count has a parity polynomial by the previous seven-column classification. For each complete prescribed profile of r two-spaces and s=n-2r lines, multiply the partial count by the polynomial q^(2rs)|GL_s(q)|/x^s, counting ordered complementary lines including all lifts to the ambient space (and a fixed combinatorial factor if slots are not prescribed). Thus at matching number <=8 this proves the full fixed-characteristic criterion. Even with larger matching number, the unrefined binomial-basis coefficient indexed by n-8 nonzero blocks has only the profile r=8, s=n-16, so a nonzero (3) prevents uniform polynomiality in q of the chromatic invariant on that fixed characteristic.

For K equal to the displayed incidence graph, the graph is connected, cubic and bipartite, with each point pair on at most one line. Any eight-row core uses all sixteen vertices and all 24 edges, so its anchors are exactly the two parts of the unique bipartition. Formula (4) follows. Its minimum order for the phenomenon in the stated class follows from the matching bound for n<=15.

## 8. Evidence, limitations, and prior work

The MacLane matroid and its realizability over fields with a root of a primitive-third-root polynomial are classical; for example, see the MacLane realization calculation in Cohen–Suciu's arrangement notes, Example 1.21 (https://webhome.auburn.edu/~hks0015/cxarr.pdf), and the usual MacLane arrangement literature. The proof above derives the needed exact counting, including characteristic 3, rather than assuming a classification of realization spaces. Scoped search for a Möbius–Kantor eight-column sparse-matrix residue formula did not identify this counting theorem; priority remains provisional.

The [Lean certificate](../sims/MacLane48.lean), exact Git blob c105a9894a15c5619dd9f7b5a1be81a69b3fe329, SHA-256 ee0e49c13c75d380154d53f7c7c3a90e993f3c57e9e3d93506bc8a15191f60b8, strictly checked locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 62 audited declarations (six incidence/frame and ring facts plus 56 determinant identities) use only standard axioms or none, not native_decide. The finite-field counting, rank-profile peeling, uniqueness proof and anchor transfer are analytic, not asserted fully formalized. The seven-label lemma is a dependency of this companion and remains at author-level review status; the original A73 anchor formula was separately established. Neither the rank threshold nor the Qiao companion changes the count of distinct verified original questions.

The theorem does not classify unrestricted 8-column boards without the C4-free condition, nor larger-width fixed-characteristic obstructions. In particular, existence of a MacLane core is an exact criterion for the stated width/matching bounds, not a necessary criterion at larger width.
