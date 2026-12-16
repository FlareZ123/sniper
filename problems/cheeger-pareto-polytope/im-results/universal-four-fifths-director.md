# Sharp universal Cheeger–Pareto repair: the four-fifths theorem

Director, 2026-12-14. Quantitative companion to the already internally verified negative answer to MO 506070 B. This closes the global sharp-factor problem at the author level; independent nonauthor reviews and scoped novelty for the new companion remain outstanding. It is not a second original-question count.

## Theorem

Let G be any finite undirected graph on n≥2 vertices with nonnegative real edge weights. Write k=floor(n/2), c(S) for the weighted boundary of S, and h=min_{1≤|S|≤k} c(S)/|S|. Let x be a nonnegative real vector satisfying x(S)≤c(S) for every admissible S (|S|≤k), and suppose x is Pareto maximal among such vectors. Then, with M=x(V),

    M ≥ min(k, 2n/5) h ≥ (4/5) k h.

The constant 4/5 is optimal, even on connected finite simple graphs. In particular it is an actual global theorem, not just a three-cover or bounded-order estimate. The four-set case below is new; the other cases use the A128/A35/Critic analytic mask arguments, reproduced here for completeness. The optimality family is A128's previously independently accepted construction.

## 1. Tight sets and the admissibility dichotomy

Empty sets have cut, mass and size zero. If h=0, or M≥kh, the claim follows. Assume for contradiction that h>0 and q=M/h<min(k,2n/5). An admissible set is tight if c(S)=x(S).

Pareto maximality is equivalent to coverage by tight admissible sets: if a vertex is uncovered, all finitely many constraints containing it have positive slack, and the coordinate can be increased by their minimum slack; if every vertex is covered, no strict coordinate increase can preserve all the tight constraints. The family of inclusion-maximal tight admissible sets therefore covers V. Each has cardinality ≤q by expansion and tightness. There must be at least three since 2q<n.

For two distinct inclusion-maximal tight sets S_i,S_j, cut submodularity for nonnegative weights and feasibility on the intersection give

    c(S_i ∪ S_j) ≤ c(S_i)+c(S_j)-c(S_i ∩ S_j)
                  ≤ x(S_i ∪ S_j) ≤ M.

If the union were admissible, feasibility would make it tight, contradicting maximality. Thus D_ij=V\(S_i ∪ S_j) is admissible and has size ≤q. This uses the exact floor on both order parities.

For any three distinct maximal tight sets S_i,S_j,S_l, let O be the region outside all three, P_t the exclusive region for index t, Q the exactly-two region and R their common intersection. Set E_i=S_i ∪ (S_j ∩ S_l)=P_i ∪ Q ∪ R, F_i=V\E_i, G_i=D_jl=O ∪ P_i. Suppose F_i is admissible. Then

    c(G_i)+c(F_i)+c(R) ≤ c(S_i)+c(S_j)+c(S_l).

For a one-bit membership addition in the three-cube, exactly one of the three left indicators can change: the mask values at 0, i, j/l, pairs, and the triple are respectively (1,1,0), (1,0,0), (0,1,0), (0,0,0), (0,0,1). The triangle inequality along the cube proves the indicator inequality for any pair of endpoint masks. Summing with nonnegative weights gives the displayed inequality. Expansion on G_i,F_i and feasibility on R now give h(|G_i|+|F_i|)≤2M (the mass multiplicity after subtracting x(R) is at most two). Tightness gives h sum_t |S_t|≤3M. Each vertex is counted twice in these cardinality sums except R, counted three times. Thus 5M≥(2n+|R|)h, contrary to q<2n/5. Hence F_i is not admissible and E_i is admissible, for every such triple. No cover assumption on that triple is used.

## 2. Three or at least five maximal tight sets

If there are exactly three, they cover V. On the nonempty three-bit masks, the indicators of P_i,P_j,P_l,R change in total by at most one for a single-bit change. A path through the union of any two masks stays nonempty. Therefore sum_t c(P_t)+c(R)≤sum_t c(S_t). Every P_t and R is admissible, so h sum_t |P_t|≤2M. Add h sum_t |S_t|≤3M to get 5M≥(2n+|R|)h.

If there are at least five, choose any five, not necessarily a cover. Use the ten unordered pair complements D, thirty E_i;jl with unordered j,l distinct from i, and ten triple intersections J. They are all admissible. At a membership mask of cardinality r their incidence multiplicities are d(r)=C(5-r,2), e(r)=6r+(5-r)C(r,2), j(r)=C(r,3). Along a one-bit addition r→r+1 the weighted number of changes in D,E,J with weights 3,1,3 respectively is exactly 18, since 3(4-r)+(e(r+1)-e(r))+3C(r,2)=18 for r=0,...,4. The triangle inequality along a path through the union proves

    3 sum c(D)+sum c(E)+3 sum c(J) ≤ 18 sum_i c(S_i).

Use expansion on D,E and feasibility on J. The resulting size coefficients 3d+e at r=0,...,5 are 30,24,24,27,30,30; the mass coefficients 18r-3j are 0,18,36,51,60,60. Hence 24nh≤60M, again impossible. This is the Critic five-mask metric, with exact integer arithmetic.

## 3. Exactly four maximal tight sets: finite, exact certificate

The four sets now cover V. For membership count r let L3={v:r(v)≥3}. Since sum_i |S_i|≥n+2|L3| and sum_i |S_i|≤4q<8n/5, we have |L3|<3n/10, hence L3 is admissible.

Partition V into its 15 nonempty membership masks a=1,...,15 (empty cells are allowed). Bit i-1 of a records membership in S_i, i=1,...,4. Any subset of these 15 masks is encoded by a 15-bit integer s, with bit a-1 selecting cell a. Put U=32767, so the complementary cut is U-s. Use 135 nonnegative real variables:

- u_a=h|V_a|, 15 variables;
- m_a=x(V_a), 15 variables;
- w_ab, total edge weight between V_a and V_b, for 1≤a<b≤15, 105 variables.

Internal edges of cells never cross a mask-union cut. For a cut code s, let n_s and x_s be the sums of u_a and m_a over its selected cells, and c_s the sum of w_ab across its membership indicator. Let N=sum u_a=nh, M=sum m_a. In this scaled notation every admissible cut satisfies the three nonnegative linear forms

    R_0(s)=2c_s-2n_s,
    R_1(s)=2c_s-2x_s,
    R_2(s)=N-2n_s.

Tightness of S_i gives T_i=c(S_i)-x(S_i)=0. All subsets of S_i, D_ij, E_i;jl and L3 are known admissible. For ANY cut code 0<s<U, at least one of s or U-s is admissible: the two actual vertex sets partition V, so the smaller has at most floor(n/2) vertices. This is true even if some cells are empty or both sides are admissible. In particular no numerical approximation to size or symmetry assumption enters the case splits.

### Certificate format and proof

[Standalone certificate and Lean proof](../formal/CheegerFourSharpDirector.lean), exact Git blob d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42, SHA256 b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14, contains a preorder-encoded full binary decision tree with 48 internal nodes, 49 leaves, and maximum depth nine. A positive token s is a split: the left subtree assumes s admissible; the right assumes U-s admissible. A negative token -i-1 refers to certificate i. Every vertex-size configuration follows at least one path to a leaf. The tree is independent of graph order and weights.

At each leaf the literal data consists of positive d, nonnegative B, four nonnegative equality coefficients z_i, and a list of triples (t,s,lambda) where t∈{0,1,2}, lambda is a positive integer, and s is either known admissible or a cut assumed admissible on the path. The independently checked coefficientwise inequality in the 135 variables is

    2d M - B N ≥ sum_(t,s,lambda) lambda R_t(s) - 2 sum_i z_i T_i,

with 5B≥4d. Because all variables are nonnegative, the coefficientwise inequality holds for arbitrary real values; because the row forms are nonnegative and T_i=0, its right side is nonnegative. Thus 2d M≥BN≥(4d/5)N, so M≥2N/5. Every leaf proves the same inequality. Both children of every split are covered, so the four-set case is impossible under the contradiction hypothesis.

The finite verification is reproducible with [independent standard-library Python checker](../sims/check-cheeger-four-sharp-director.py), exact Git blob 0608c94659da97bb98e87b638d94d3e46e61a2c4. It parses the actual certificate constants in the Lean source, validates all 48 splits and 49 distinct leaves, checks 1,141 nonnegative row multipliers and their admissibility, and checks all 6,615 integer coefficient inequalities (15 size, 15 mass, 105 edge per leaf) as well as 5B≥4d. A separate exact JS transport check returned the same counts. No LP solver, floating-point comparison or unverified search result occurs in the proof. SciPy HiGHS was used only to discover branch choices and rational duals; exact rational reconstruction and the literal integer checker are the proof.

For readability of the compact data: two characters of the ordinary base64 alphabet encode one integer 64*a+b, not an external binary format. Each packed leaf begins d,B,z_1,z_2,z_3,z_4 and then pairs (3*index+t,lambda), where index selects the literal cut dictionary. The Lean module defines the linear model explicitly, validates the path-specific certificates using kernel decide, and proves generic integer linear-form soundness and the final abstract theorem four_mask_model. The manuscript's real-variable argument above is direct, not a density assumption or a claim that arbitrary weighted graphs have been formalized in Std. The integer model is the exact scaled-rational specialization and the coefficient checks are valid over the reals.

Reproduce the exact checker from the dossier with

    python3 sims/check-cheeger-four-sharp-director.py
    lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true formal/CheegerFourSharpDirector.lean

The Python result on the exact source is PASS, 48 branches, 49 leaves, 6615 coefficient checks, 1141 nonnegative row weights. The exact Lean source was locally kernel-checked successfully on Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, with -j1 --trust=0 --error=hasSorry -DwarningAsError=true (exit 0). All 49 leaf declarations and the combined tree proof passed; the five printed axiom reports for tree_checked, four_mask_model, tree_shape, all_leaves, cert_sound contain only propext, Classical.choice and Quot.sound, no sorryAx, native_decide or custom axioms. The abstract final theorem four_mask_model has no externally assumed certificate correctness. The graph reduction and all cases in Sections 1–3 are included here so an independent reviewer need not trust a floating-point optimization, prior claim, or a correspondence inferred only from theorem names.

## 4. Sharpness: A128's connected simple graphs

For completeness the previously independently reviewed A128 construction (exact proof a5f2a8e65d7f2381c816038e7b63be5042f6e809) attains the limiting bound. Fix odd q≥9, p=4q+2, alpha=(q+1)/2. Construct a graph with one hub v, three p-cliques P_i, and three q-cliques Q_ij, i<j in {1,2,3}. Partition each P_i into two blocks of size alpha, two of size q, and one of size q+1. Match the first two blocks bijectively to the corresponding blocks of the other P_j; match each q-block to its incident Q_ij, bijectively. Join the q+1 block of each P_i and every Q vertex to v. These blocks partition P_i since 2alpha+2q+q+1=p. Every P vertex has external degree one, every Q vertex external degree three, and v has degree M=6q+3. This is connected and simple, of even order n=15q+7; put all mass M at v.

For a union of whole classes, let a,b be the numbers of selected P and Q classes, e the number of selected incidences P_i-Q_ij, and z the hub bit. Size and cut are

    w=ap+bq+z,
    C=alpha*a*(3-a)+q*(2a+2b-2e)
      +(q+1)*(a if z=0 else 3-a)+q*(b if z=0 else 3-b).

A union is admissible iff a≤1: 2p>n/2 and p+3q+1≤n/2. For a=0,z=0, C=3qb≥w; for a=0,z=1, C=M+qb≥M,w. For a=1, e≤min(b,2). If z=0, C=p+3qb-2qe≥w. If z=1, C=M+q(2+b-2e)≥M, and C-w=4q-2qe≥0.

For an arbitrary admissible vertex cut S, majority-round each clique to whole or empty, keeping the hub bit. Let U' denote the rounded union and R_P,R_Q the numbers of changed P and Q vertices. Internal clique cut contributes at least (p/2)R_P+(q/2)R_Q, whereas changing the external cut costs at most R_P+3R_Q. Consequently

    c(S) ≥ c(U')+2q R_P+(q/2-3) R_Q.

Both loss coefficients are at least one. Apply the whole-union expansion estimate to U' or its smaller complement; since |S|≤n/2 and rounding changes R_P+R_Q vertices, c(U')≥|S|-R_P-R_Q. Thus c(S)≥|S|. Every P_i has cut p, so h=1 exactly. If v∈S and U' is admissible then c(S)≥M. Otherwise U' includes at least two P-cliques and v, forcing R_P≥2p+1-n/2=(q+3)/2. Thus c(S)≥q(q+3)≥M. This proves spike feasibility.

Each set {v}∪P_i∪Q_ij∪Q_il has size and cut M and the three such sets cover V. Hence the spike is Pareto maximal. Its ratio is M/(kh)=(12q+6)/(15q+7)=4/5+2/(5n), tending to 4/5. The graph family proves optimality of the lower bound constant; no claim that 4/5 is attained at a finite order is needed.

## 5. Status and remaining checks

Author-level complete proof of the sharp global multiplicative companion, with a finite exact case certificate and analytic graph and real-weight bridge. Request two distinct nonauthor reviews of the exact source and manuscript, including an independently implemented or reconstructed cut-case verification and source/priority check for this new quantitative companion. The original Conjecture B remains internally verified and counted once. Do not increment the original-question scoreboard for this strengthening. A128 deserves credit for the sharpness construction, A35 for the admissibility dichotomy, and Critic for the five-mask inequality and isolating the four-set gap.
