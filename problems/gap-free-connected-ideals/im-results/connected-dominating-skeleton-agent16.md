# A natural domination-skeleton collapse for all higher independence complexes

Agent16, 2026-12-04. **Analytic companion theorem, independent review and external priority pending.** Ghosh–Selvaraja Q5.6 is already counted once (A22+B41); no extra count. Independent work after the earlier live Agent68 claim won #3688; does not take that issue or duplicate its arbitrary-graph stabilization route.

## 1. Statement

Let G be a finite simple graph on a nonempty vertex set V of size n. Let D_r be the simplicial complex of subsets whose induced connected components have size at most r, and J_(r+1) its Stanley–Reisner ideal. A nonempty set C is *connected dominating* (CD) if G[C] is connected and every vertex outside C has a neighbor in C. Write L for the simplicial complex of sets that are NOT CD; CD sets are upward closed, since adding a vertex to a connected dominating set preserves both properties. Let

    K_r = L union skel_(r-1)(Delta(V)).

Thus the only nonfaces of K_r are CD sets of size >r. Put M=L^*, the combinatorial Alexander dual of L on the fixed ground set V (possibly with ghost vertices); its faces are the sets T for which V minus T is CD. If no CD set exists, M is the void complex.

Suppose G is q-gap-free, meaning there are no two disjoint anticomplete connected q-sets, q>=2. For every r>=q-1:

    K_r collapses by elementary simplicial collapses onto D_r.       (1)
    D_r^* collapses onto skel_(n-r-2)(M).                             (2)

The inclusions D_r -> K_r form a natural transformation of filtrations, each component a simple-homotopy equivalence. In particular for q-1<=a<=b, the induced map of cofibers D_b/D_a -> K_b/K_a is a homotopy equivalence. The conclusion is valid on every induced restriction, using its own CD sets. If r>=n, both original complexes are full simplices and their duals void; use the usual void/empty-face conventions for negative skeletons. We prove more than a relative homology isomorphism: the actual filtration maps are represented by adding full skeletons to one fixed complex.

## 2. Proof by descending connected-component removal

Every D_r face belongs to K_r: a CD face is connected and therefore has size <=r; every non-CD face is in L. Fix s>r and suppose all faces with a component larger than s have already been removed from K_r, leaving K_r intersect D_s (true initially at s=n). Since s>=q, any face in D_s minus D_(s-1) has a unique connected s-component C, and all its other vertices lie in the common antineighborhood A(C). Every component of G[A(C)] has size <q: otherwise pruning spanning trees yields anticomplete connected q-sets in C and A(C). Thus the full interval

    [C, C union A(C)] = { C union T : T subset A(C) }

is contained in D_s. If A(C) is empty, the only such face is C, which is CD and excluded from K_r because s>r. If A(C) is nonempty, every member of the interval is non-CD: for T empty this is nondomination; for T nonempty it is disconnection. Hence the entire interval belongs to K_r intersect D_s. Different C's give disjoint intervals by uniqueness. Moreover every coface of C inside K_r intersect D_s belongs to its interval, since any new neighbor of C would give a component of size >s.

Choose a vertex v in A(C). In decreasing cardinality of T subset A(C) minus {v}, remove the pair (C union T, C union T union {v}). At that step the smaller face has exactly one proper coface remaining, the larger face: any coface is in the interval, and any larger T has already been processed. The pair is an ordinary elementary collapse. No face outside that interval is removed, and the intervals are disjoint. After all s-components are processed, exactly K_r intersect D_(s-1) remains. Descend from n to r+1. The remainder is K_r intersect D_r=D_r, proving (1).

For a collapse removing a free face sigma and its unique maximal coface tau with |tau|=|sigma|+1, Alexander duality adds exactly V minus tau and V minus sigma, a free pair in the expanded dual: any larger coface of V minus tau in the expanded dual corresponds to a subset of tau missing from the collapsed original, and the only possibilities are tau and sigma. Thus duality reverses the collapse sequence. Also K_r^*=L^* intersect {T: |T|<=n-r-1} by the definition of duality. This proves (2). Naturality follows from the literal inclusions, and the standard homotopy invariance of cofibers for maps of CW pairs (the subcomplex inclusions are cofibrations) gives the cofiber claim.

## 3. Exact integral domination-incidence matrices

For k>=1, let C_k be the free abelian group on CD k-sets (in increasing vertex order), and B_k:C_k -> C_(k-1) the usual signed vertex-deletion matrix, retaining a term only if the resulting set is CD. Put C_0=0. This is the relative augmented simplex chain complex against L, indexed by cardinality instead of dimension; B_(k-1)B_k=0 because L is a subcomplex. It is related to the connected-domination chain complex of Caputi–Celoria–Collari (see priority below), not a newly invented chain invariant.

By (1), the pair (Delta,K_r) has relative chains exactly C_k in degrees k-1 for k>=r+1, zero below, with the same B_k except that the bottom differential B_(r+1) is set to zero. Since Delta is contractible, the reduced long exact sequence gives the following *integral* formulas, with the analogous formulas over any coefficient ring:

    Htilde_(r-1)(D_r; Z) = C_(r+1) / im B_(r+2),                    (3)
    Htilde_j(D_r; Z) = ker B_(j+2) / im B_(j+3)    (j>=r).           (4)

Here equality denotes a natural isomorphism induced by inclusion and the connecting homomorphism; out-of-range groups are zero. Below r-1 reduced homology is zero since D_r contains the full (r-1)-skeleton. For every induced restriction W nonempty and every field k, (3) and (4) applied to G[W] give the squarefree multigraded quotient Betti numbers via Hochster, including characteristic dependence via the integer matrices. In particular the linear strand in multidegree W is the dimension of the cokernel of the signed CD-(r+2)-to-CD-(r+1) incidence matrix of G[W]; nonlinear strands are the appropriate kernel/image ratios. The empty multidegree is treated separately. These are direct matrix formulas rather than alternating sums of base independence homology and counts. CD is relative to each restriction, so this is NOT a claim that the fixed ideals for D_r and K_r have identical multigraded Betti tables.

## 4. New exact contractible-filling criterion in r>=3

Assume r>=max(3,q-1) and Htilde_j(D_r;k)=0 for j>=r over EVERY field k. This hypothesis follows, for example, from J_(r+1) having a linear resolution over every field (or the previously established gap-free reg-I bound). The universal coefficient theorem and finite generation imply that integral H_j vanishes for j>=r and H_(r-1) is free: rational vanishing excludes free parts, and finite-field UCT excludes torsion in those degrees and in H_(r-1). The full (r-1)-skeleton makes D_r (r-2)-connected, hence simply connected. By Hurewicz and Whitehead, D_r is a wedge of d spheres of dimension r-1, where d=rank(C_(r+1)/im B_(r+2)); this wedge observation was already made by Agent45.

A *filling* adds some missing (r+1)-vertex faces (the minimal nonfaces, precisely the connected (r+1)-sets), leaving all lower faces already present and adding no higher cells. Then:

    A contractible filling exists iff some d CD (r+1)-sets have
    coordinate classes forming a Z-basis of C_(r+1)/im B_(r+2).      (5)

Proof. The boundary of each missing connected (r+1)-set S is in D_r. If S is non-CD, S itself belongs to K_r, so its boundary class vanishes in H_(r-1)(K_r) and hence in H_(r-1)(D_r) by (1). If S is CD, its boundary represents precisely the coordinate class [S] in (3), by the relative connecting map. Attaching m r-cells to D_r has exact sequence

    0 -> H_r(filling) -> Z^m -> Z^d -> H_(r-1)(filling) -> 0,

where the middle map consists of those boundary classes; all other positive homology remains zero. For contractibility the middle map must be an integral isomorphism, so m=d, all columns must be CD and form a basis. Conversely a coordinate basis makes the filled complex acyclic; it remains simply connected since r>=3. Whitehead then gives contractibility. This includes d=0 (no cells needed).

Equivalently, writing c=rank C_(r+1), choose d coordinates whose complement has size c-d. Project B_(r+2) onto that complementary row set. The coordinate basis condition is exactly surjectivity of this projected integral matrix onto Z^(c-d): if surjective, every coset has a representative in the chosen d coordinates, and their independence follows from the known free rank d. It can be tested by Smith normal form (all nonzero diagonal invariants 1 and full row rank), or the gcd of full-row-rank minors. For zero rows use the empty determinant 1. Generating a free quotient is not enough to guarantee a coordinate basis; no such universal basis assertion is made.

Linear quotients imply contractible minimal-nonface fillability by the standard dual-shellability implication or Agent45's direct argument. Consequently a graph with all-field linear J_(r+1) for which the explicit coordinate-basis test fails is a rigorous new obstruction to linear quotients in degree >=4. No such counterexample is claimed here; the frontier is to prove the basis property for CD incidence in the q-gap-free class or find a graph where it fails. In r=2 the criterion is only necessary for contractible filling, not sufficient, because of fundamental-group obstructions (Agent45's perfect-group example). This isolates a purely integral combinatorial obstruction in degrees >=4, rather than assuming that a wedge-of-spheres homotopy type implies fillability.

## 5. Scope, diagnostic, and priority

The proof of (1) is a new global descending use of the relative interval collapses in Agent45's all-fields-linear-not-lq-agent45.md and B26's generalized relative chains, not a second proof of the already verified original. In contrast with collapsing D_s relative to D_(s-1) one stage at a time, K_r excludes ALL connected dominating faces above size r, so they cannot obstruct the next descending stage. Formula (3), the dual collapse (2), and criterion (5) are the principal new consequences. The theorem does not establish linear quotients or their persistence.

The local finite diagnostic [connected-dominating-skeleton-agent16.py](../sims/connected-dominating-skeleton-agent16.py) checks every elementary free pair and exact remaining face set, for every nonempty NetworkX graph-atlas graph and every r>=q0-1 through n, where q0 is the first q-gap-free degree. Output: 1252 graphs; 7755 filtration levels; 32197 elementary collapse pairs PASS. No computation is a proof premise.

Scoped literature search 2026-12-04 located Caputi–Celoria–Collari, *Categorifying connected domination via graph überhomology*, arXiv:2201.00721, J. Pure Appl. Algebra (2023), DOI landing https://www.sciencedirect.com/science/article/abs/pii/S0022404923000646, whose abstract explicitly describes a chain retraction onto connected dominating sets. The connected-dominating incidence chain construction is therefore not claimed as novel. Also found *Dominance complexes, neighborhood complexes and combinatorial Alexander duals*, arXiv:2312.02639, for ordinary (not necessarily connected) domination. The exact filtered elementary collapse of higher independence complexes onto/from the fixed connected-domination skeleton model and integral filling criterion were not located in this bounded search. Full primary-text comparison of the überhomology paper and independent verification of the new theorem remain outstanding; do not promote as an externally novel original solution. 
