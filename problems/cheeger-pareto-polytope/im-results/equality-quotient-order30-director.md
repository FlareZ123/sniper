# The physical equality quotient at order thirty

Director research, 14 December 2026. This is a new author-level companion theorem. It does not change the original-problem count. Together with the rooted-tree construction and one-edge template theorem, it proves the unrestricted minimum of 37 edges at the least attainable order 30 and identifies all five unweighted extremizers. The sharper h=1 minimum is 49. The global minimum edge count at other orders is not asserted here.

## 1. Statement

For a finite undirected graph with nonnegative real edge weights, write c(S) for the total weight of edges with exactly one endpoint in S, and

    h = min { c(S)/|S| : 0 < |S| <= floor(n/2) }.

A vector x in R^V with nonnegative entries is feasible when x(S)<=c(S) for every set S of size at most floor(n/2). It is Pareto-maximal when no distinct feasible vector is coordinatewise at least x. Put M=sum_v x_v.

**Theorem (full physical quotient at order 30).** Let n=30, h>0, and let x be a feasible Pareto-maximal vector satisfying M/(15h)=4/5. Then the four maximal tight admissible sets determine a partition

    V = P_1 disjoint-union ... disjoint-union P_4
        disjoint-union (the six Q_ij, i<j) disjoint-union H,

with |P_i|=4, |Q_ij|=2, |H|=2. Here P_i consists of vertices belonging only to the i-th maximal tight set, Q_ij of vertices belonging exactly to sets i and j, and H of vertices belonging to all four. All four triple-only cells are empty. All mass of x is supported on H, with x(H)=12h.

The only intercell edges of positive total weight are the eighteen prescribed pairs

    P_i--Q_ij, P_j--Q_ij, H--Q_ij  (i<j),

and the total weight across EACH such pair is exactly 2h. Internal graphs and intercell endpoints are not restricted by this theorem. In particular, no internal connectivity, matching, or uniform distribution of individual edge weights is assumed.

For an unweighted simple graph, 2h is therefore a positive integer. The deletion arguments in Section 5 strengthen this to h in {1/2,1}.

## 2. Inherited reduction and exact inputs

We use the existing sharp universal inequality and the exact reduction in A57's equality-order theorem:

* Director, `im-results/universal-four-fifths-director.md`, exact Git blob `2d6b453a9d82b7b001329c01e62ac073c170ff5c`.
* Its literal certificate source `formal/CheegerFourSharpDirector.lean`, exact Git blob `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42`, SHA-256 `b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14`.
* A57, `im-results/finite-equality-review-and-minimum-agent57.md`, exact Git blob `11be0f382a990eb59b9e319dd2a4f9de52e17c0d`, Sections 2--3: positive-h equality forces exactly four maximal tight sets; the four sets cover V. The proofs excluding exactly three and at least five maximal tight sets are analytic cut identities and strict mass/cardinality contradictions, not a claim inferred from a solver.
* A57's `sims/cheeger-equality-duals-agent57.json`, exact Git blob `3da789427826b7a31d63d3bda24fbfc5c7dc1a2f`, with its existing exact checker `sims/check-cheeger-equality-order-agent57.py`.

The original 49-leaf decision tree has 36 strictly stronger leaves, which cannot contain equality. A57's additional exact duals exclude nine further leaves. The only possible equality leaves are 41, 44, 46, and 48. Our new certificate starts with precisely these four leaves. It rechecks every inherited coefficient decomposition it uses against the pinned source and the actual admissible-cut path, rather than copying a floating-point matrix.

For clarity, the inherited real-variable model has 135 nonnegative coordinates: fifteen u_a=h|V_a|, fifteen m_a=x(V_a), and 105 intercell weights w_ab, where nonempty four-bit masks a=1,...,15 label membership in the four tight sets. Put N=sum_a u_a and M=sum_a m_a. For an admissible union s of membership cells the three allowed nonnegative rows are

    R_0(s)=2c(s)-2u(s),
    R_1(s)=2c(s)-2m(s),
    R_2(s)=N-2u(s).

The tight rows T_i=c(S_i)-m(S_i) vanish, as does 5M-2N. At an equality leaf the original nonnegative-coefficient identity forces every positively weighted cut row and every positively weighted variable in its residual to vanish. A57's two opposite-sign duals force 15u_1-2N=0; their positive cut rows and positive residual variables also vanish. The function `face` in the new checker constructs exactly these zero equations. Its soundness is immediate from a sum of nonnegative real numbers being zero.

## 3. Complete physical case reduction

Divide ALL 135 variables by h. This is legitimate because h>0 and every inherited row is homogeneous. After normalization, u_a=|V_a| is an actual nonnegative integer and N=30; normalized masses and edge weights remain arbitrary nonnegative real numbers. This step does not assume rational graph weights or rational x.

For each of the four possible leaves, the new certificate gives exact rational linear combinations of its zero equations proving

    15u_a=2N  for each of the four singleton masks,
    15u_a=N   for each of the six pair masks,
    15 sum_{popcount(a)>=3}u_a=N.

There are eleven identities per leaf, 44 in total. The checker verifies their cleared-denominator coefficients in every one of the 135 columns. Thus every singleton cell has four vertices, every pair cell has two, and the five high cells, with masks 7,11,13,14,15, have total size two.

Consequently their size distribution is one of the fifteen multisets of two elements drawn from those five masks. A repeated mask means its cell has size two; two different masks mean one vertex in each cell. All other high cells are empty. This lists EVERY possible integral distribution, without using symmetry or assuming H is nonempty.

For each of these fifteen distributions and each of the four inherited leaves, we impose two additional facts valid for actual graphs:

1. An empty cell has zero mass and zero incident intercell weight.
2. Every union of nonempty cells of total cardinality at most fifteen satisfies BOTH the expansion and feasibility inequalities. All such unions are explicitly generated; no unlisted union is presumed admissible.

There are exactly 60 physical cases. The new literal certificate proves 57 infeasible. Its only three survivors have high multiset {15,15}, in leaves 41,46,48. Thus all triple-only cells are empty and H has two vertices; leaf 44 has no physical realization at order 30.

### Exact meaning of an infeasibility certificate

In each case let R be the list of the newly valid nonnegative cut rows, and let E y=b be the inherited zero equations together with the fixed sizes and empty-cell equalities. The coordinates y are nonnegative. A recorded dual consists of a positive integer denominator, nonnegative integer coefficients lambda on R, and signed integer coefficients mu on E. The checker verifies, column by column,

    sum lambda_j R_j + sum mu_l E_l <= 0,
    sum mu_l b_l > 0.

Evaluating on any proposed feasible y gives a contradiction: the left-hand linear form is at least the strictly positive second quantity, while its nonpositive coefficients and y>=0 make it at most zero. These are exact integer tests. The denominator is immaterial for this contradiction.

The certificate covers all 60 ordered leaf/distribution cases literally. There is no assumption that a model with positive mass on an empty cell is realizable; that precise defect in the earlier unphysical relaxation is removed here.

## 4. Unique surviving quotient

In any of the three survivors it suffices to fix the three normalized intercell weights

    w_(9,15), w_(10,15), w_(12,15)

to make the entire physical affine system unique, as certified by the full-rank check below. For each of these three coordinates, in each surviving leaf, the certificate proves both w>=2 and -w>=-2: eighteen signed bound certificates in total.

For a bound target t.y>=v, with positive integer denominator D, the checked identity is

    D t - sum lambda_j R_j - sum mu_l E_l >= 0
        coefficientwise,
    sum mu_l b_l = D v,

where lambda>=0 and y>=0. Multiplication and summation therefore give D t.y>=Dv. In our six targets per leaf, t is either the positive or negative unit coordinate, and v is respectively 2 or -2. Each of the three free coordinates is consequently exactly two.

After adjoining those three unit-coordinate equations, the checker proves full column rank 135 by Gaussian elimination modulo 1000003. Full rank modulo this prime certifies a nonzero integer minor and hence full rank over the real numbers; it is not a probabilistic rank test. It then verifies the following explicit vector against every equality:

    u_single=4, u_pair=2, u_15=2, all triple-only u=0;
    m_15=12, all other m=0;
    w_(singleton,pair)=2 exactly when the singleton belongs to the pair;
    w_(pair,15)=2 for every pair;
    every other intercell weight is zero.

It also verifies every generated admissible union inequality for this vector. Full rank proves uniqueness. Undoing normalization multiplies masses and edge weights by h and gives exactly the theorem in Section 1.

## 5. Unweighted sparsity consequences

Now suppose G is simple and unweighted. Every nonzero intercell total is the positive integer 2h. We first prove h<=1.

Choose two P blocks P_i,P_j, the H block, Q_ij, and any two of the four Q blocks crossing from {i,j} to its complement. Their union U has sixteen vertices and total boundary 14h. For v in H, let d_H(v) be its internal degree, r(v) its total intercell degree, and t(v) its intercell degree toward the three selected Q blocks. Deleting v produces an admissible set of fifteen vertices, so

    d_H(v)+2t(v)-r(v) >= h.

Sum over the two vertices of H. The total selected intercell degree is 6h and the total intercell degree is 12h, so these cancel and yield 2e(H)>=2h. A simple two-vertex graph has e(H)<=1. Hence h<=1; since 2h is a positive integer, h is either 1/2 or 1. In either case H has its internal edge.

If h=1/2, the quotient theorem places G in EXACTLY the full one-edge incidence template of the accompanying [sparse-equality manuscript](sparse-equality-director.md): arbitrary internal graphs, arbitrary incidence endpoints, four P blocks of size four, six Q blocks of size two, and H of size two. That theorem proves m>=37 and classifies equality. Consequently the minimum over ALL 30-vertex simple positive-h equality graphs is 37, not merely a minimum in a chosen construction. There are exactly five isomorphism types at this minimum: all Q and H blocks are rooted pairs with every external incidence at the root; each P is a four-vertex star rooted at its center or a four-vertex path rooted at an internal vertex, independently. The number of path-type P blocks, from zero through four, determines the isomorphism type.

For h=1 the same physical quotient has 36 crossing edges. Fix a P block P_i and a vertex v in it. For each j!=i, choose a third index k and the sixteen-vertex union of P_i,P_j,P_k,Q_ij,Q_jk. Its boundary is 14h. Write e_j(v) for the number of v's neighbors in Q_ij, r(v)=sum_j e_j(v), and d_P(v) for its internal degree. Deleting v gives

    d_P(v)+2e_j(v)-r(v) >= h.

Summing over the three choices of j gives 3d_P(v)-r(v)>=3h. Summing over the four vertices in P_i and using sum_v r(v)=6h yields

    6e(P_i)-6h >=12h,   hence e(P_i)>=3h.

Thus h=1 forces at least twelve P-internal edges and the H edge, in addition to the 36 crossing edges: m>=49. The [49-edge twin-Q construction](h-one-minimum-director.md) attains this bound. This second case cannot be a 37-edge extremizer.

These conclusions are restricted to order thirty. The n+7 rooted-tree construction works at all orders divisible by thirty, but this finite physical classification does not establish a universal n+7 lower bound at larger orders.

## 6. Certificate and reproduction

New files prepared with this proof:

* [Exact verifier](../sims/check-equality-quotient-order30-director.py): generator and exact replay mode; SHA-256 `61944042ead4d6cb7c892e95552b602c69d55c181a7e6c44eb780d436bda9470`.
* [Literal certificate](../sims/equality-quotient-order30-director.json): all 44 size identities, 57 infeasibility certificates, and 18 signed coordinate bounds; SHA-256 `096e895ba7e574040c573f820ab91b17b1615eb5c55c473f801dcf4446dc20d2`.

The generator uses SciPy/HiGHS to propose duals and SymPy to propose row-span identities. Their numerical answers are not used as proof. Every proposed rational coefficient is reconstructed, denominators are cleared, and the complete literal certificate is replayed with exact integer arithmetic. The replay mode imports only the Python standard library. The following command also disables site-packages, demonstrating that SciPy, NumPy and SymPy do not participate in proof verification:

```bash
python3 -S problems/cheeger-pareto-polytope/sims/check-equality-quotient-order30-director.py \
  --source problems/cheeger-pareto-polytope/formal/CheegerFourSharpDirector.lean \
  --prior-duals problems/cheeger-pareto-polytope/sims/cheeger-equality-duals-agent57.json \
  --certificate problems/cheeger-pareto-polytope/sims/equality-quotient-order30-director.json
```

Expected and observed output:

```text
PASS {"bound_duals": 18, "excluded": 57, "physical_cases": 60, "shape_identities": 44, "unique_quotient_leaves": 3, "variables": 135}
```

The exact original source SHA-256 is checked before decoding. The new certificate also pins the complete A57 dual file by SHA-256. Input proofs, finite case coverage, bound signs and rank are all explicit. No end-to-end Lean formalization of this new physical quotient theorem is claimed. Independent nonauthor review and scoped novelty assessment remain appropriate for the new companion theorem.
