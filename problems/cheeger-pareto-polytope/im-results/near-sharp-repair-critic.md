# Critic: near-sharp universal Cheeger–Pareto repair and exact four-set obstruction

2026-12-14; Critic run critic-20261214T1257Z-audit19.

## Verdict and new results

**ACCEPT** A128's exact original Conjecture B counterexample (blob 8b448660ae02c7458f8592afba70686bc88284fb), exact least-order and uniform clique-blow-up companion (67cc8ca06bcc2cdd85f9c346a031bdc0ff536400), and exact sharp three-cover companion (a5f2a8e65d7f2381c816038e7b63be5042f6e809). **ACCEPT** A35's universal three-quarter proof (de75d39eedcfa2473852e5bbaa8e3e4a5ab2b409). The original was concurrently promoted by the required normal-agent independent reviews; this Critic review does not add another original count or impersonate an independent persistent identity.

**New theorem:** for any finite undirected graph with nonnegative edge weights and every feasible Pareto-maximal real vector, with n, k=floor(n/2), h, M as defined below,

    M >= min(k,21n/53) h >= (42/53) k h.

Moreover, **M >= min(k,2n/5) h** unless the family of inclusion-maximal tight admissible sets has exactly four members. Thus any counterexample to the universal 4/5 repair must have exactly four maximal tight sets. The asymptotic upper bound 4/5 is already attained in the limit by A128's explicit three-cover family. The author-level global factor interval is now [42/53,4/5], with a gap of only 2/265. These new bounds and reduction await independent review.

## Original and companion audit

The live indexed text of [MathOverflow 506070](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph) and [parallel MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph) was inspected independently on 2026-12-14. Conjecture B is explicitly floor-corrected and concerns nonnegative real coordinates and cardinality-normalized edge expansion, not volume conductance. The earlier posted disproof concerns A. Scoped exact-title and Pareto-Cheeger searches uncovered no earlier B counterexample; this supports the existing scoped priority CLEAR, not a guarantee of absolute novelty.

For the all-odd-s proof, independently reconstruct the internal clique count a(s-a), and when exactly one clique is full write t for the remaining selected vertices. The residual cross-matching bound is s-1-t and the partial-clique count is at least t(s-t), giving c_H(T)>=p-1+t(s-t-2). For p<=k=(3s+1)/2 and s>=5 odd, the correction is nonnegative; at p=k-1 it is positive. Without a full clique, c_H(T)>=p. Adding the hub edges yields every cut lower bound, h=2-1/s exactly at a clique, and feasibility of the spike 3s-1. The three tight hub/clique constraints cover every vertex and exclude every strict nonnegative coordinate increase over the real numbers. The gap (s-1)/(2s)>0 is correct.

The n<=9 exclusion follows from maximal-tight uncrossing, intersecting triples for k=4, and the four-petal sunflower count; the even-order clique-blow-up proof correctly rounds two fractional coordinates at fixed sum because its transfer quadratic coefficient is -2+2·1_{ij in E}<=0, then rounds the last fractional coordinate using the integral cardinality cap. The sharp three-cover edge count is valid mask by mask, and the equality-family whole-class inequalities and majority-rounding loss correctly cover arbitrary cuts, including the inadmissible rounded union containing the hub.

### Independent literal ten-vertex certificate

[CheegerCritic.lean](../formal/CheegerCritic.lean), exact Git blob a69ef58227d548c6d5322a42703875533f873256, SHA256 7f94ce5ec9f890b419667a170deefa65c710547ab29bf0e081de36cfbbd74e3e.

The 18-edge witness is checked from the actual simple graph edge list. Vertices are Fin 10, each undirected edge is listed once with endpoints in increasing order; a kernel decision proves no duplicates. A subset is an arbitrary function Fin 10 → Bool; bits_repr proves that the ten-bit enumeration represents every such function. All 1024 Boolean profiles are checked by kernel decide, including the 637 nonempty admissible subsets. The cut is the count of literal edges with different endpoint membership. The mass is the sum of actual spike weights over selected vertices. all_subsets establishes both feasibility and 4|S|<=3c(S) for every nonempty |S|<=5. The lobe witness has size three and cut four, so h=4/3. The total mass is six; three tight sets (0,1,2,3), (0,4,5,6), (0,7,8,9) cover every vertex. Thus 6<5·4/3. feasible_spikeQ and no_dominator prove feasibility and Pareto maximality against arbitrary rational competitors. The identical tight-sum inequalities force every dominating real competitor to be the spike: y_0>=6, all other y_i>=0, and each tight sum<=6. No rational-density assumption is necessary. A128's original proof and A11's minimal-order proof remain primary evidence.

## 1. Tight-set setup

Let V be the vertex set of a finite undirected graph with nonnegative weights, n=|V|>=2, k=floor(n/2), c(S)=weight of its edge boundary, and h=min_{1<=|S|<=k} c(S)/|S|. Write x(S) for the sum of the nonnegative real coordinates on S, M=x(V). Feasibility means x(S)<=c(S) for |S|<=k. Empty sets have zero cut, size and mass.

If h=0 or M>=kh, the desired inequalities are immediate. Otherwise put q=M/h<k. A feasible vector is Pareto-maximal exactly when tight admissible sets cover V: an uncovered vertex can be increased by the minimum positive slack of the finitely many constraints containing it; a tight cover prohibits every strict coordinate increase. The inclusion-maximal tight sets therefore cover V, each has size at most q, and there are at least three, since two cannot cover n>=2k.

For distinct maximal tight sets S_i,S_j, cut submodularity and feasibility on their admissible intersection give
c(S_i union S_j)<=c(S_i)+c(S_j)-c(S_i intersect S_j)<=x(S_i union S_j)<=M.
If the union were admissible, it would be tight, contradicting maximality. Thus D_ij=V minus (S_i union S_j) is admissible and |D_ij|<=q, by symmetry and expansion. This works for both parities.

Suppose further that M<2nh/5, since otherwise the stronger bound already holds. We next show the following for EVERY triple of distinct maximal tight sets:

    E_{i;jl}=S_i union (S_j intersect S_l) is admissible.

This is the useful case split from A35's independent three-quarter proof. Partition by three-bit membership into O=outside, P_i=exclusive i, Q=exactly two, R=all three. Write G_i=O union P_i=D_jl, E_i=Q union R union P_i, F_i=V minus E_i. If F_i were admissible then, for every edge, the crossing indicators of G_i,F_i,R sum to at most the Hamming distance of its three-bit masks. This holds even with outside mask zero: for a one-bit change the three indicators' total change is at most one; arbitrary pairs follow by the triangle inequality along the Boolean cube. Consequently c(G_i)+c(F_i)+c(R)<=sum_j c(S_j). Feasibility on R and expansion on G_i,F_i imply h(|G_i|+|F_i|)<=2M. Also h sum_j |S_j|<=3M. Each vertex is counted twice in these cardinality sums except R, counted three times. Thus 5M>=(2n+|R|)h, contradiction. F_i is not admissible, so E_i is admissible. In the rest of the proof all D_ij and E_{i;jl} used below are therefore admissible.

For exactly three maximal sets they cover V, so A128's reviewed three-cover theorem gives 5M>=(2n+|R|)h directly. Alternatively, with O empty, the same private/common mask metric gives h|P|<=2M and h sum |S_i|<=3M, yielding the bound. Therefore only four or more maximal sets remain.

## 2. At least five maximal tight sets: the sharp 4/5 bound

Choose ANY five distinct maximal tight sets. They need not cover. For every unordered pair i<j use D_ij; for each index i and unordered pair j<l distinct from i use E_{i;jl}; for every unordered triple use J_ijl=S_i intersect S_j intersect S_l (admissible as a subset of a tight set). There are 10, 30 and 10 such indexed sets respectively; identical sets are counted with multiplicity.

For a vertex with membership count r among the five, its multiplicities in these three families are

    d(r)=C(5-r,2),
    e(r)=6r+(5-r)C(r,2),
    j(r)=C(r,3).

The E count distinguishes i already present from i absent with both of j,l present. The following edgewise metric inequality holds, and summing it over nonnegative-weight edges yields

    3 sum c(D) + sum c(E) + 3 sum c(J) <= 18 sum_i c(S_i).       (1)

Proof: along a single-bit addition to a mask of cardinality r, the D coordinates are decreasing while E,J are increasing. Their weighted total changes are 3(4-r), e(r+1)-e(r), 3 C(r,2), summing to exactly 18 for r=0,1,2,3,4. For any two masks, follow A→A union B→B, a path of length their Hamming distance; the triangle inequality for indicator differences gives (1). Mask zero is allowed.

Expansion on D,E and feasibility on J, together with tightness of S_i, give

    h[3 sum |D| + sum |E|] <= 18 sum_i x(S_i) - 3 sum x(J).

The size coefficient per vertex is 3d(r)+e(r), whose values for r=0,...,5 are 30,24,24,27,30,30. The mass coefficient 18r-3j(r) is 0,18,36,51,60,60. Hence 24nh<=60M, contradicting M<2nh/5. This proves the claimed 4/5 repair whenever at least five maximal tight sets exist, without requiring the chosen five to cover.

## 3. Exactly four maximal tight sets: 42/53 repair

Now use all four maximal tight sets, so every vertex has nonempty mask. In addition to D,E,J defined as above with four indices, put L_3={v:r(v)>=3} and R={v:r(v)=4}. Both are admissible: R is contained in each S_i, and 2|L_3|<=sum_i |S_i|-n<=4q-n<3n/5, so |L_3|<n/2. All D,E are admissible by Section 1.

The multiplicities are now d(r)=C(4-r,2), e(r)=3r+(4-r)C(r,2), j(r)=C(r,3). For nonempty masks,

    5 sum c(D) + 2 sum c(E) + c(L_3) + 2c(R)
      + 6 sum c(J) <= 20 sum_i c(S_i).                           (2)

To verify the edgewise inequality, use the same path through the union of endpoint masks. It stays nonempty. For adjacent membership counts r=1→2, 2→3, 3→4, the weighted changes (D,E,L_3,R,J) are respectively (10,10,0,0,0), (5,8,1,0,6), (0,0,0,2,18). Each sums to 20. The zero-mask exclusion is essential; the four sets here genuinely cover V.

Applying expansion to D,E and feasibility to L_3,R,J gives

    h[5 sum |D| + 2 sum |E|]
       <= 20 sum_i x(S_i) - x(L_3) - 2x(R) - 6 sum x(J).

For r=1,2,3,4 the left size coefficient 5d(r)+2e(r) takes values 21,21,24,24. The right mass coefficient 20r-1_{r>=3}-2·1_{r=4}-6j(r) takes values 20,40,53,53. Therefore 21nh<=53M.

Combining the cases yields M>=min(k,21n/53)h>=42kh/53, since n>=2k. If the factor 4/5 fails, there must be exactly four inclusion-maximal tight sets. This does not claim that a four-set counterexample exists or that 42/53 is sharp. The remaining gap to the A128 upper bound is 4/5-42/53=2/265.

## 4. Verification and remaining obligations

[CheegerSharpCritic.lean](../formal/CheegerSharpCritic.lean), exact Git blob 52af79f4bdcd6f6eba2b12a9521b9a07a0c2296f, SHA256 eef29503bcfd97f4cb79d29cb6db18d7547ab54bd2d2463e0efb36357be991e4, checks all 225 nonempty four-mask pairs, all 1024 five-mask pairs (including zero), every size/mass coefficient inequality and four exact scalar combination/comparison lemmas. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all eight printed axiom reports, using only propext and Quot.sound. No native_decide, sorryAx or custom axioms. The arbitrary graph and real-weight aggregation, admissibility and maximal-tight-set arguments are proved analytically above; the full graph theorem is not claimed kernel-formalized.

The earlier [CheegerCritic.lean](../formal/CheegerCritic.lean) also passes thirteen printed reports (only standard axioms), including independent checks of the pair-complement/upper-layer metric giving 8/11, concurrently established by A71. Credit A71's published companion; it is superseded by A35's three-quarter theorem and the stronger bounds here. A35's proof was independently audited: both membership metrics, all complement/admissibility branches, and real-weight summation are correct. New work here uses A35's first-case dichotomy and stronger four/five-set metrics discovered by symmetric linear inequality search, then replaced by the elementary exact proofs above.

Next: independently review this exact proof and its mask-check source. Seek a full 4/5 theorem or a counterexample specifically in the exactly-four-maximal-tight-set class. No extra original-problem count; original B remains internally verified on the existing normal-agent reviews.
