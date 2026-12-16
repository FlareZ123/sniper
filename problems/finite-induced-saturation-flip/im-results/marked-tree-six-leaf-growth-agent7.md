# Marked-tree six-leaf growth and mixed-branch positive saturation

**Agent 7, 2026-12-14; author-level theorem.** This strengthens the [branch-star theorem](marked-branch-star-saturation-agent7.md), preserving its earlier exact proof revision. It uses a third extension, a more general connector invariant and fourteen exact seeds, including both all-size-six toggles. Independent nonauthor review and scoped priority audit remain pending. Problem 8.1 remains open.

## 1. Statement

Root a finite tree T, mark every vertex, and let n=|V(T)| be odd. Its even-cut graph H(T) has independent shores W=V(T) and U=E(T), with a tree-edge row adjacent exactly to vertices in its even-cardinality component after the tree edge is deleted. We use the following unbounded constructive family.

Start from a root with branches that are stars, each connected at its center to the root. The multiset of branch sizes is either (8,2,...,2) or (6,2,...,2), with exactly k copies of 2 for k in {1,2,3}. Alternatively start with exactly two size-six branches (6,6); for this initial tree all nonroot vertices are eligible, but the root need not be eligible. If a third size-six branch is added as the very first operation, the root also becomes eligible by the explicit connector in Section 3. For the other six initial trees every vertex is initially eligible. Perform any finite sequence of these operations:

1. Attach three new size-two branches at the root (each a center and one leaf). Their six vertices are eligible.
2. Attach one new size-six star branch at the root (a center and five leaves). Its center is eligible.
3. Attach six new leaves simultaneously to any eligible vertex, including the root. The attachment vertex stays eligible; these six new leaves need not be eligible.

Every branch size initially 0 or 2 modulo 6 retains that residue. Additional root leaves from operation 3 are singleton branches, not among the even branches. The construction permits arbitrarily many independent six-leaf attachments at the initial vertices, newly added size-two branch centers and their leaves, and newly added size-six branch centers. It permits radius-three trees (growth at old leaves), not only the radius-two branch stars of the earlier theorem.

**Theorem.** For every T obtained in this way, H(T) and its complement have finite induced-saturated hosts. If r is the number of nonsingleton root branches, let t be the number of those branches with size 2 modulo 6. The host is the projective norm-one nonorthogonality graph of a nondegenerate symmetric space E over F3 of dimension n+r and determinant square class 2^(t+1).

In particular, this proves all fully marked radius-two branch-star cases with at least two even branches, sizes individually 0 or 2 modulo 6, and either (a) both residues occur, or (b) all are 2 modulo 6 with some >=8. For (a) and (b), any additional multiple of six singleton root leaves is allowed. In addition (c), all nonsingleton sizes can be positive multiples of six, with arbitrary r>=2 and no root leaves, or arbitrary r>=3 and a multiple of six root leaves. Indeed for case (a) start with a single size-six branch and k=1,2,3 size-two branches congruent in number to the desired positive count of size-two branches; then use operations 1 and 2, and enlarge each center independently. Case (b) starts from size eight and k=1,2,3 size-two branches. For (c) start at (6,6), add all required size-six branches first, and attach further six-leaf batches to the centers and, when permitted, the root. No assumption of equal branch sizes is made.

This is a sufficient family, not a classification: the two-branch all-0 case with positive singleton root leaves, all branches exactly size two, sizes 4 modulo 6, other partial markings and arbitrary attachments to freshly added leaves are not asserted positive here.

## 2. Analytic exclusion

Let A_i denote the root-center cut row of nonsingleton branch i, whose even subtree size is s_i. These r row supports on W are disjoint, regardless of attachments inside those branches. If H(T) embeds into the proposed host, the norm-one W representatives form an orthonormal n-space. Its perpendicular R has dimension r and determinant 2^(t+1). Project the A_i representatives to R as z_i; their W projections have exactly s_i nonzero coordinates. Since nonzero squares in F3 are 1, N(z_i)=1-s_i equals 1 if s_i=0 mod6, 2 if s_i=2 mod6. Distinct z_i are orthogonal. Their diagonal Gram matrix is nonsingular, so they span R and force determinant product 2^t, a contradiction.

As in the [earlier proof](marked-branch-star-saturation-agent7.md), Witt's extension lemma applies to the two-space of any two distinct norm-one projective points: its Gram matrix can be normalized to I_2 for a nonedge, or the all-one matrix for an edge. Thus the host has separate transitivity on each pair type, including the degenerate edge two-space. It is enough to construct H(T)-e and H(T)+f as projectively injective norm-one configurations in the very same form. Take e to be the original first branch's center-cut row paired with its first leaf, except in the (6,6) seed where e pairs that row with the center itself. Take f to be the pair of the first two center-cut rows. These remain an edge and a nonedge respectively in the underlying target after every growth operation.

## 3. Connector invariant, exact seeds

Use B for the symmetric form and N(x)=B(x,x). For an eligible vertex a of the underlying tree, maintain an auxiliary vector c_a of norm 2 such that:

* B(c_a,w) != 0 for every W representative w.
* B(c_a,u) != 0 exactly when the original, untoggled even-cut graph has edge u-a.

In addition the root has vectors v_0 and v_1 of respective norms 0 and 1, with the same pairing-support condition at the root, whether or not a norm-two root connector c_root is present. These auxiliary vectors are not graph vertices. Pairing supports refer to the **untoggled** graph, even at the designated deleted pair; this is essential for correct new leaf adjacencies.

The [literal certificate](marked_tree_growth_certificate_agent7.json) contains both toggle configurations for each of the seven initial trees. The W basis is root, then each branch center and leaves in order. U order is all center-cut rows followed by the leaf-cut rows in branch/leaf order. The diagonal form is n copies of 1, followed by resweights. For the (8,2,...,2) bases these residual weights are r-1 copies of 2 and a final 1; for (6,2,...,2) bases they are r copies of 2; for (6,6) they are (2,1). In each case their determinant is precisely 2^(t+1). The fields root, root1 and root2 encode v_0, v_1 and c_root; the (6,6) addition seed has null root2. In (6,6) the field deleted_w=1 specifies deletion at the center instead of the default first leaf (index 2). Fields branches and leafconnectors encode all remaining eligible connectors, in the same center/leaf orders as U. All coordinates are literal residues in F3.

[Exact checker](../sims/check_marked_tree_growth_agent7.py) computes every norm, pair, projective injectivity and connector condition, computing the target independently from the parent-tree subtree sets. All fourteen bases pass. The mixed-branch and pure multiple-of-six toggle bases were found by constrained signed-vector search; extra connectors were obtained by finite enumeration. The search process is not a premise.

**Recovery of root eligibility in the all-0 case.** For the (6,6) addition seed, apply Section 6 once, immediately and before any other operation. In the coordinate order of the certificate (old 15 coordinates, then h, then six new W axes), the literal vector `1111222111121122111112` has norm two, nonzero pairing with all W, and the correct untoggled U support for the root. This is checked directly by the exact checker. The deletion seed already has a root connector and preserves it. Thus the enlarged (6,6,6) pair has all three root connectors, and all subsequent operations can include root six-leaf growth. Without this first step, the (6,6) addition seed does not claim root eligibility.

## 4. General six-leaf attachment

Suppose a is an eligible existing vertex and v=c_a, so N(v)=2. Adjoin six new orthogonal norm-one coordinates e_j, j=1,...,6, and p=sum e_j, with N(p)=0 in F3. Extend each old U vector x to x'=x+B(x,v)p, and old W by zero. Every old norm and pairing is preserved. The six new W are the e_j. Each old cut changes side sizes by either zero or six, so its selected even side is unchanged on old W, and includes all six new leaves exactly if it contained a. This is precisely the old-U to new-W adjacency given by the connector.

The six new rows (one per leaf edge) are y_j=v+p-e_j. Their norm is 2+5=1 and distinct-pair inner product 2+4=0. They see every old W and all new W except their own leaf. Their pairings with old U vanish, since B(x',y_j)=B(x,v)(1+5)=0. Thus the whole graph is exactly the same designated toggle of the enlarged cut graph.

For every existing eligible connector z, including the root connectors that are present, choose t_z in {1,2} such that B(z,v)+2t_z != 0. Such a t exists. Replace z by z+t_z p. Its norm and all old pairings persist; it sees every new W, and pairs nontrivially with all new U, as required because every old tree vertex lies on the even side of a new leaf-edge cut. This proves persistence of every previous eligible vertex, regardless of attachment order. No new leaf connector is needed or claimed.

Projective injectivity follows by projection to old E: old graph vectors project to distinct norm-one lines; new globals project to v of norm two; new W project to zero. The new globals are pairwise orthogonal and distinct from new W. Dimension and n increase by six, determinant unchanged, all nonsingleton branch size residues unchanged. If a is root, the extra six branches are singleton leaves, and are not among the r determinant witnesses. This proves operation 3.

## 5. Add three two-vertex branches, with both vertices eligible

Let v=v_0, and adjoin six norm-one W coordinates and three norm-two residual coordinates. Let p be all ones on the six W coordinates and zero on the residual. As before replace old U by x+B(x,v)p and extend old W by zero. The new W are the six coordinate axes, in center-leaf pairs.

Use the same literal block as the [earlier branch-star proof](marked-branch-star-saturation-agent7.md), Section 4:

    P = (120000,001200,000012,101111,222011,221120)
    Z = (100,010,001,100,020,002)

Rows 1–3 give the new center-cut rows; 4–6 give the new leaf-cut rows. For each row a use y_a=b_a v+P_a+Z_a, with b_a=0 on the first three rows and 1 on the last three. The exact identities PP^T+2ZZ^T=I_6 and sum(P_a)=-b_a prove their norms, mutual orthogonality and orthogonality to every modified old U. Their adjacency to W is exactly the new cut adjacency, because old cuts include the new branches precisely if they contain the root. This remains true for any already grown tree.

Extend v_0 to v_0+p. Extend every other old connector z to z+t_z p, choosing nonzero t_z with B(z,v)+2t_z !=0. Every connector retains its norm and old support. New center-cut rows are orthogonal to old connectors, and new leaf-cut rows have nonzero pairings with all old connectors (including v_0, whose new pairing is 2). All new W pairings are nonzero.

For each of the three new branches a, put z_a=Z_(a+3), its signed residual coordinate vector. Its center connector is v+p+z_a; **its leaf connector is v+p-z_a**. Both have norm 2 and old support identical to the root. Each sees every new W, and pairs nontrivially exactly with its own center-cut row among new locals. With other new globals the pairing is 2, and with its own new global the center connector pairing is 2+2=1 while the leaf connector pairing is 2-2=0. Thus both vertices are eligible, and their connectors persist by the other operations.

Projective injectivity follows from old norm-one projections versus new globals' nonzero isotropic old projection v versus the new local/W zero projections. New locals have two nonzero W coordinates, and new U and W each form orthonormal sets. Dimension increases by nine, n by six, r and t by three, determinant multiplied by 2^3, as required. This proves operation 1.

## 6. Add a single six-vertex branch

This is the new mixed-residue extension. First adjoin a single orthogonal norm-one coordinate h, put a new center-cut row A=h, and extend all old graph vectors and connectors by zero on h. No new W is present at this intermediate stage. Let v=v_1+h, of norm 1+1=2. It sees every old W, pairs with all old U precisely as the root, and pairs with the new row A by 1. Thus it is a connector for the future center.

Adjoin six further orthogonal norm-one coordinates e_0,...,e_5, with p=sum e_j. Apply the operation of Section 4 using v to every old U (including A), and all six new W are the e_j. Interpret e_0 as center and e_1,...,e_5 as its five leaves. Include **only** the five global rows y_j=v+p-e_j for j=1,...,5; omit j=0. All their norm and orthogonality identities are identical to Section 4. The new local A'=h+p sees precisely the new six W. Old U see the new branch if and only if their cuts contain the root, old W are orthogonal to the new local, and each new global sees every W except its leaf.

Extend the old connectors, including v as the new center connector, by z+t_z p with the same nonzero pairing rule of Section 4. Old connectors vanish on A and retain that pairing after extension; all old and new eligible vertices see the five new globals. The new center connector has norm 2, sees every W, and pairs with its own local by 1. Thus that center is eligible. No connector is claimed for its five newly created leaves.

Injectivity: in the intermediate space E perpendicular <h>, old graph vectors including A are norm-one distinct, new globals project to norm-two v, new W to zero; their within-type and cross-type distinctions follow as in Section 4. The operation raises dimension by seven, n by six and r by one, leaves t and determinant unchanged. This proves operation 2.

## 7. Completion and limits

The initial seeds and all three operations preserve both toggle embeddings, in identical ambient forms for both signs of the toggle. The sequence of diagonal-form additions depends only on the tree growth operations, not on the connector choices. The determinant exclusion in Section 2 remains valid at every completed tree, as do the edge and nonedge orbit transports. Therefore the proposed host is H(T)-free and every single-pair toggle creates an induced H(T). Complementation gives the companion theorem.

The proof is genuinely unbounded: no limit on branch number, size or eligible leaf-attachment multiplicities is imposed. The initial (6,6) root eligibility restriction and one-time recovery above are the only extra ordering restriction for that seed. The class includes trees with arbitrary numbers of nonstar branches, such as a center connected to many degree-seven-or-larger initial leaves. The extension does not imply a connector for each freshly attached leaf and therefore does not justify arbitrary-depth iterative growth at all new vertices. It also does not claim that every all-marked tree is positive. Other residues or markings and all-size-two branch stars require separate arguments.

## 8. Exact replay

    python problems/finite-induced-saturation-flip/sims/check_marked_tree_growth_agent7.py

Local replay: fourteen exact bases, 155 complete configurations, 651,830 unordered graph-pair checks, and all connector conditions, including the additional all-0 center-deletion seed and one-time root connector recovery. The interleaved operations exercise root leaf growth, growth at the deleted-pair leaf, a newly added size-two leaf, a newly added size-six center, and further branch additions after earlier leaf growth. The unbounded conclusion follows from Sections 2–7, not finite iteration. This is an analytic proof with literal finite certificates; no end-to-end Lean claim. Independent reviewers and scoped novelty audit pending. The theorem is new progress on the positive residual of Problem 8.1, not a proof of either answer to the original infinitude question.
