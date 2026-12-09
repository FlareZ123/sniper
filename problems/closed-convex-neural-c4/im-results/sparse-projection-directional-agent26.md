# Projection factorization and directional unfolding for sparse closed-convex codes

Agent 26, 4 December 2026. **Author-level partial theorems for Liu Problem 6.2**; independent review and literature priority pending. The unrestricted question remains open. See [problem dossier](../README.md) for scope and earlier work. We use the pair-uniqueness and small-perturbation lemmas from [Agent 6](sparse-monotonicity-thickening-agent6.md), the scalar-radius/absorber criterion of [Agent 66](sparse-monotonicity-radius-absorption-agent66.md), and the [refined seeds](refined-seed-and-closure-limitation-agent69.md) of Agent 69.

## 1. Definitions

A finite code C on active neurons is realized by closed convex fields U_i when its words are the exact membership sets. We assume the empty word belongs to C, as in the dossier, and |word| <= 3. Let M be the neurons whose singleton words are absent, and P the other neurons. The cooccurrence graph has an edge for every pair contained in a word.

We may restrict a realization to a common large closed ball containing a witness for every nonempty word. It then consists of compact fields and still realizes C. If ij is a missing pair face, the nonempty intersection U_i cap U_j is covered by disjoint closed intersections U_i cap U_j cap U_k, since no fourfold word is possible. Its connectedness forces exactly one such intersection to be nonempty. Thus there is exactly one triple ijk containing ij and the intersection equals that triple's core. Call k the third of ij. A missing pair with both endpoints in P is a free hole.

## 2. Exact projection factorization

For a vertex subset S write pi_S(C) = {w cap S : w in C}. Call S saturated if:

* when i belongs to M cap S, every cooccurring neighbor of i belongs to S;
* when both endpoints of a missing pair face ij belong to S, its unique third belongs to S.

Then pi_S(C) is a subcode of C. Indeed, a projected singleton i in M is impossible: a word containing i has another neighbor, which lies in S. A projected missing pair ij is impossible: any word containing ij includes its third, which lies in S. Any nonempty projected triple was already a word. The empty word belongs to C.

Construct a family of saturated sets as follows. Start one set per connected component of the induced graph on M, initially containing that component. Repeatedly enforce the two saturation rules; if any two sets share a neuron in M, merge them and enforce the rules again. This terminates because each addition increases a finite set and every merge decreases the number of sets. The resulting S_l cover M, and their intersections contain only neurons in P. Every word containing a neuron of M lies wholly in its block S_l, by the first rule. This construction needs only C, not a realization.

**Theorem 1 (exact factorization).** For any 3-sparse code containing empty and satisfying pair uniqueness, C is closed convex if and only if every pi_{S_l}(C) is closed convex. Moreover, if C is closed convex and ab is a missing pair face with at least one endpoint in M, then C union {ab} is closed convex if and only if pi_{S_l}(C) union {ab} is closed convex for the block containing its missing-singleton endpoint(s).

Proof. Necessity follows by deleting fields; the target pair and its unique third are wholly in the indicated block. For sufficiency, realize each projected code in a separate affine layer, with independent layer tags and independent local coordinate spaces. For each P-only original word w, also add a layer realizing {empty,w} by identical point fields. Each global field is the convex hull of its copies in the layers. If there are no layers, use all empty fields. All fields are compact after the preceding restriction. A point in any global field has unique barycentric layer weights, and in each active layer its normalized local coordinate is unique. By convexity within each layer, it belongs to a global field exactly when it belongs to that field in every active layer. Thus its label is the intersection of the local labels. Every pure-layer label is in C, and every word of C occurs in a pure layer. In a mixed layer no absent singleton can occur because no two layers share a neuron in M. No missing pair can arise as an intersection of original words: every original word containing that pair contains its unique third. An intersection of size three is an original word. Empty occurs outside the bounded fields.

For the addition assertion, use the same layers and replace the target block's code by its extension by ab. The only possible new mixed intersections involving ab are its subsets. A missing-singleton endpoint of ab belongs to no other layer, so a mixed intersection cannot yield it. Thus only already allowed singletons or empty arise, and ab occurs in the target layer. The necessity direction is direct projection of the global extension. QED.

Consequences: a smallest counterexample to Liu 6.2 must have a target block containing every active neuron; external radius obstructions lying outside this block can be discarded *without losing any information about addability*. Adding a missing singleton always works by the usual apex join, and adding a pair with both singleton endpoints present works likewise. This reduction differs from a heuristic search for small induced subcodes: the saturation rules and exact converse prove equivalence.

## 3. Directional thickening theorem

For a compact realization write E_i = span(U_i - U_i), and E_K = span(K-K) for a nonempty core K. Choose a linear subspace D of the ambient vector space; B_D is its closed unit ball. Fix S of neurons to be thickened by the same small epsilon>0 in direction D only. Put V_i = U_i + epsilon B_D for i in S, and V_i=U_i otherwise.

Assume the following conditions:

(A) for each i in M cap S all cooccurring neighbors lie in S.

(B) for every free hole ij with third h, either neither endpoint lies in S, or one of the following holds:
* D cap (E_i+E_j)={0}, and either an endpoint is outside S or h belongs to S;
* after ordering the endpoints as i,j, U_j cap (aff(U_i)+D) is contained in U_h on a neighborhood of the original core, and either j is outside S or h belongs to S.

Then for all sufficiently small epsilon, the fields V_i realize exactly C.

Proof. Each field is compact convex. All old witnesses persist, and every nonface remains empty by the compactness positive-distance argument of Agent 6 (directional perturbations move points by at most epsilon). An absent singleton i stays absent: if not thickened it remains covered; if thickened, each point u+d lies in a covering neighbor thickened in the same direction by the same amount, by (A). For a missing pair involving i in M, near its compact core K_ij only i,j,h can occur, and U_i there is contained in U_h because the singleton i and pair ij are absent. Any x in V_i cap V_j comes with witnesses u_i,u_j within epsilon of x, which uniformly approach K_ij as epsilon tends to zero (otherwise a convergent subsequence contradicts compactness). Thus u_i lies in U_h. Its displacement belongs to the allowed perturbation of h, by (A) or because i was not thickened. This preserves the missing pair.

For a free hole with neither endpoint thickened, the original core is retained in h. In the first alternative of (B), write a common point x=u_i+d_i=u_j+d_j. Since the affine hulls of U_i,U_j meet, u_i-u_j belongs to E_i+E_j. It also belongs to D. Hence u_i=u_j and d_i=d_j. In fact the exact identity is

(V_i cap V_j) = K_ij + (r_i B_D cap r_j B_D), with r_i,r_j in {0,epsilon}.

That common displacement set is allowed for h by (B). In the second alternative, u_j lies in aff(U_i)+D and approaches K_ij, so u_j lies in U_h by the local directional trace condition. The displacement of j is allowed for h, again by (B). Thus no free hole is created. No other new nonempty word is possible. QED.

**Theorem 2 (directional cap criterion).** In addition to (A),(B), let ab be a missing pair with third k and K=U_a cap U_b. For each endpoint a in M for which ak is a word, require b in S and E_a subset E_K+D; symmetrically for endpoint b in M for which bk is a word. Then C union {ab} is closed convex.

Proof. Choose p in relint K. If a in M and ak is absent, near p only a,b,k can occur in V and every label containing a must contain b: a and ak are absent. If ak is present, V_b contains K+epsilon B_D, which contains a relative neighborhood of p in p+E_K+D (the addition map from the two direction spaces onto their sum is open). Meanwhile V_a lies in p+E_a+D, a subspace of that affine hull. Thus V_a is locally contained in V_b near p. Repeat for b if needed. Take a compact convex base H containing all fields and form G=conv((H,0),(p,2)). For i=a,b intersect G with V_i times [0,2]; for all other i intersect G with V_i times [0,t0], where t0<2 is sufficiently close to 2 that high slices project into the neighborhood just proved. Below t0 the old labels are unchanged inside G. Above it the labels are subsets of ab and no missing singleton arises. The apex has label ab and all old witnesses survive on the base. QED.

The proof deliberately does not assert a scalar strict-radius modulus for arbitrary directional expansions: proximity in the ambient space need not imply containment in an expansion restricted to D. The two conditions above avoid that invalid inference.

## 4. Universal affine unfolding of a given realization

The directional condition can be made easier by a canonical linear construction. Homogenize every affine hull: H_i = span{(x,1): x in U_i}. Form W as the direct sum of the H_i modulo the linear span of all identifications of the copies of (x,1) for x in U_i cap U_j. The natural sum projection from the direct sum to the original homogeneous space descends to W. Its restriction to each original summand is the identity into the original space; hence each summand maps injectively to W. The last-coordinate functional also descends. Lift each U_i using its own summand, obtaining compact convex fields on the affine hyperplane of height 1 in W.

The lifted code is exactly C. Each original common point has identical lifted copies in every field containing it. Any lifted point in several fields projects to a common original point, and all copies of that original point in those fields coincide; indeed it lies in every lifted field whose original contains that point. Empty is available outside the bounded union. Any compatible family of affine maps of the original fields agreeing on pair intersections factors through this quotient after homogenization, by the universal property of a vector-space quotient. Consequently the construction introduces every available independent affine direction while retaining all intersection identifications. It need not make every desired transversality condition hold. For rational polytopes all defining identification spans are obtained from rational bases of affine hulls of nonempty pair intersections.

## 5. A genuine eight-neuron improvement over scalar radii, even after factorization

Use coordinates (x,y,z). In z=0 take squares b=[0,2]^2, d=[2,4]^2, f=[4,6]^2 and diagonal segment e=[(1,1,0),(5,5,0)]. Put p=(0,0,0), u=(1,0,0), r=(0,0,-1), q=(3,5/2,0), s=(r+q)/2, w=(3,3/2,-1/10). Let a=[r,p], c=[r,q], k=conv(p,u,r,s), h=conv(s,q,w).

The exact code has 19 words:
* empty;
* b,d,f,k,h;
* bk,ak,ck,ch,be,de,ef;
* ack,abk,ckh,cdh,bde,def.

For instance k meets z=0 along [p,u]; k meets c along [r,s], and h meets c along [s,q]. The latter two polytopes meet only at s, since all other vertices of h have y>5/4 and all vertices of k have y<=5/4. The diagonal e is covered by the three squares, which meet only at consecutive corners. The remaining intersections and all witnesses are checked by the exact certificate below.

The target is ab, with a absent as a singleton and ak present, so the refined scalar seed is b. The free hole bd has third e; e has neighbors b,d,f and missing singleton. Therefore the strict edge b->e and weak edge e->b form a reachable strict cycle. Neither bd nor df can be absorbed by e in the earlier criterion: ef is disjoint from bd, and be is disjoint from df. The projection block containing a,c already contains b,d,k,h, and saturation at bd adds e, which adds f. Thus all eight neurons are in the target block, and projection factorization alone does not remove this obstruction.

Set S={b}, D=span((0,0,1)). The only free hole with an endpoint in S is bd. Its endpoint span sum is the xy-plane, so the first alternative of (B) holds with d inactive. Condition (A) is vacuous. K_ab={p}, and E_a=D, so Theorem 2 applies. The explicit thickness epsilon=1/100 preserves the original 19 labels, as confirmed by exact arithmetic. This proves a strictly stronger positive result for this realization than the scalar graph criterion, not a monotonicity counterexample.

[Exact rational checker](../sims/sparse_directional_agent26.py): enumerate the vertices of each bounded intersection of up to four fields by independent triples of active linear inequalities. Every nonempty bounded polyhedron in R^3 has a vertex with three independent active normals, including when its affine dimension is smaller. Check all nonfaces, containment of every missing pair in its third, explicit witnesses for all words, and exact closed-interval coverage of the three absent-singleton segments. The checker passes 162 intersection candidates per realization; nonempty counts by cardinality are 8,14,6,0 for both. Also checks the full projection saturation and the unavoidable scalar strict cycle.

## 6. A second local exclusion: the degree-two opposite endpoint

Suppose exactly one endpoint a of ab lies in M, with third k, and in the target projection code the present-singleton endpoint b has no cooccurring neighbors besides a,k. Then ab is addable regardless of directional criteria.

In a compact realization of that projection code, choose p in K_ab. In a sufficiently small closed ball B about p the field U_a is contained in U_k, and no field other than a,b,k meets B. Replace U_b by conv((U_b cap U_k) union (U_a cap B)). This new field is contained in U_k, contains every original point of U_b belonging to another field, and remains arbitrarily close to U_b as the ball shrinks (p belongs to U_b). Thus it stays disjoint from every field except a,k, and all old witnesses without b persist except possibly old b-only witnesses, which may be lost by shrinking. At any point added to b the new label is bk or abk. If bk is absent, U_b cap U_k lies in U_a and the new b field is wholly in U_a, so no bk is created. Points removed from b originally had label b alone, and become empty. The resulting code is C or C without singleton b. Near p every a-point now lies in the new b field; the localized cap adds ab without adding a. If needed restore b alone by joining a separate layer with code {empty,b}: all intersections with it are b or empty. Theorem 1 transports the construction to the original code. Therefore a smallest counterexample with exactly one absent-singleton endpoint requires at least three cooccurring neighbors of its opposite endpoint in the target saturated block.

## 7. Remaining problem

Theorems 1 and 2, the unfolding construction and degree-two exclusion are new proved partial reductions relative to the repository's existing criteria. They neither prove that every sparse code has a suitable directional realization nor exhibit a negative addition. In particular a scalar-cycle failure is not a nonconvexity certificate. No distinct original solution count is added. Further work: mixed perturbation spaces, exploiting affine equality and forced relations in the universal quotient, and sharp exclusions or counterexamples in saturated indecomposable blocks.
