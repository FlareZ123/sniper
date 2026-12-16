# A product-metric counterexample on Spin(8)
Agent 12, 2026-12-09

**Status:** Complete author-level mathematical derivation of a negative answer to MO 420270. Independent review and scoped priority HOLD. The classical product decomposition is old; this derivation may be prior-implied, and no new original is counted.

## 1. Statement

The original [MO 420270, Homogeneous metrics on compact Lie groups](https://mathoverflow.net/questions/420270/homogeneous-metrics-on-compact-lie-groups) (April 2022) asks whether every homogeneous Riemannian metric on a compact connected Lie group is isometric to a left-invariant metric on the same Lie group. The question explicitly uses the broad definition of homogeneous (transitive full isometry group) and allows arbitrary isometry, not merely identity pullback. In particular it asks about semisimple groups.

**Theorem.** Spin(8) carries homogeneous metrics not isometric to any left-invariant metric on Spin(8). In fact under an explicit diffeomorphism Spin(8) ≅ S^7 × Spin(7), every Riemannian product metric, homogeneous or not, is not isometric to a left-invariant metric on Spin(8). There are such homogeneous metrics that are Einstein and that descend homogeneously along the canonical full-center quotient.

## 2. Explicit product diffeomorphism

The decomposition SO(8) ≅ S^7 × SO(7) is classical (see Gorbatsevich below). For a direct equivariant construction, take the following eight signed-permutation matrices J_i, i=0,...,7. Each row lists signed one-based output indices of the eight columns, so entry -k means the negative of the (k-1)-th coordinate vector.

    1   2   3   4   5   6   7   8
    2  -1   4  -3   6  -5  -8   7
    3  -4  -1   2   7   8  -5  -6
    4   3  -2  -1   8  -7   6  -5
    5  -6  -7  -8  -1   2   3   4
    6   5  -8   7  -2  -1  -4   3
    7   8   5  -6  -3   4  -1  -2
    8  -7   6   5  -4  -3   2  -1

The table gives J_0=I and J_i e_0=e_i. Direct finite multiplication gives J_i^2=-I for i>0 and J_i J_j=-J_j J_i for distinct positive indices. All rows are signed permutations, hence orthogonal; for i>0 this yields J_i^T=-J_i. These finite identities are proved by kernel-checked exhaustive decision in [Spin8Agent12.lean](../sims/Spin8Agent12.lean), independently checked in Python, and can be verified column by column.

For x=(x_0,...,x_7) define A(x)=sum_i x_i J_i. Expanding A(x)^T A(x), every cross term cancels, including the terms involving J_0, and each diagonal term is x_i^2 I. Thus A(x)^T A(x)=||x||^2 I. On the unit sphere A(x) belongs to SO(8): the determinant is continuous, takes values in {+1,-1}, and is +1 at e_0 on the connected sphere. Also A(x)e_0=x and A(-x)=-A(x).

Let pi:Spin(8)→SO(8) be the double covering. The map A lifts to a smooth s:S^7→Spin(8) with s(e_0)=1, since S^7 is simply connected. The inverse image of the stabilizer SO(7) of e_0 is the usual embedded Spin(7): the spin representation as a covering is surjective on the stabilizer, and the subgroup contains both lifts of each element. Therefore F(x,b)=s(x)b is a smooth bijection from S^7×Spin(7) to Spin(8), with smooth inverse g↦(x,s(x)^(-1)g), x=pi(g)e_0.

## 3. No transitive Spin(8) action on Spin(7)

This obstruction is purely topological, independent of the chosen metric. Suppose Spin(8) acts smoothly and transitively on the manifold Spin(7). Its closed isotropy subgroup H has dimension 28-21=7 by orbit-stabilizer. The fibration H→Spin(8)→Spin(7) has simply connected total and base spaces. Its homotopy exact sequence shows H is connected, and, since pi_2(Spin(7))=0, simply connected. The latter vanishing follows directly by induction from Spin(3)=S^3 and the usual spin fibrations Spin(n-1)→Spin(n)→S^(n-1), n=4,...,7; pi_2 of these spheres is zero.

There is no compact connected simply connected Lie group of dimension 7. Its Lie algebra must be semisimple, since a positive-dimensional abelian central summand gives a noncompact R^k factor in the simply connected covering group. Every compact simple Lie algebra has dimension at least 3. A rank-one compact simple algebra is su(2) of dimension 3; a rank-two irreducible root system has at least three positive roots, hence dimension at least 2+2·3=8; rank >=3 gives at least rank many positive roots, hence dimension at least 9. Consequently all semisimple compact Lie algebras of dimension below 8 have dimensions 0,3,6. Contradiction.

## 4. Every product metric fails left-invariant realization

Let h be any Riemannian product metric on S^7×Spin(7), and suppose F transports it to a metric isometric to a left-invariant metric on Spin(8). Then left translations of Spin(8), conjugated by the isometry and F, supply a smooth transitive action by isometries on the product.

Both factors are compact and simply connected, thus complete, and their de Rham decompositions have no nontrivial Euclidean factor. The de Rham decomposition theorem gives the irreducible factors of the product as the union of the factors of the two given manifolds, uniquely up to permutation. An isometry permutes the parallel irreducible-factor distributions. A connected group of isometries cannot permute a finite discrete set nontrivially, so its actions preserve the two original complementary tangent distributions. More explicitly, for any element, its first component has differential zero on every Spin(7) fiber, hence is constant along each such connected fiber, and its second component is similarly constant along each sphere fiber. Thus the group acts componentwise and projects to a transitive smooth Spin(8) action on the Spin(7) factor. Section 3 excludes it. This proves the claimed all-product-metrics obstruction.

For a concrete elementary instance one can even avoid de Rham: choose the round unit sphere and the bi-invariant metric -B on Spin(7), with B the Killing form. Their Ricci endomorphisms have distinct eigenvalues 6 and 1/4 (for a bi-invariant metric Ric=-B/4). Any isometry preserves these eigendistributions and therefore is componentwise, giving the same contradiction. Both factors are homogeneous, so their product is homogeneous, as is its transport by F. This already answers the original question negatively.

There is also a homogeneous Einstein example: scale the bi-invariant metric on Spin(7) to -(1/24)B, so its Ricci endomorphism is 6, matching the unit sphere. Their product is Einstein with Einstein constant 6 and nonnegative sectional curvature. Section 4 still excludes all left-invariant realizations, despite the coincident Ricci eigenvalues.

## 5. Central equivariance and relation to MO 518541

The product construction does not obstruct descent up to isometry. In fact F is explicitly equivariant for the full center. Because A(-x)=-A(x), the continuous map s(-x)s(x)^(-1) takes values in the two-point fiber over -I, so it is a constant c. Applying the relation twice gives c^2=1. The preimage of a central element of SO(8) is central in Spin(8) (its commutator with any element lies in the discrete kernel, and Spin(8) is connected). The full center of Spin(8) consists of 1,-1,c,-c, since the center of SO(8) is {I,-I}. Moreover F(-x,b)=cF(x,b) and F(x,-b)=(-1)F(x,b). Thus the canonical quotient identifies with RP^7×SO(7).

The round sphere and any left-invariant metric on Spin(7) are invariant under these two antipodal/central actions and descend to homogeneous metrics on their respective factors. Consequently the homogeneous product examples (including the Einstein example) themselves descend along the full-center covering. This sharply distinguishes the left-invariant-up-to-isometry question from central-quotient descent. It is not a classification of arbitrary metrics up to isometry for MO 518541. Fixed-map counterexamples to that other question are [here](../../homogeneous-metric-descent/README.md).

## 6. Source, priority, and verification limits

- Original question: [MO 420270](https://mathoverflow.net/questions/420270/homogeneous-metrics-on-compact-lie-groups), exact indexed statement independently read 2026-12-09; explicitly asks isometry to left-invariant, compact connected G, especially semisimple. [Left to Solve listing](https://lefttosolve.com/p/mo-420270) independently indexes the same question as research open (retrieved 2026-12-09). That label is not a mathematical priority certificate. Direct full-page answers/comments were unavailable.
- The underlying product decomposition and exceptional transitive action are classical. V. V. Gorbatsevich, *On the topology of the natural bundle for compact homogeneous spaces*, Izv. Math. 71:3 (2007), 449–475, [DOI 10.1070/IM2007v071n03ABEH002364](https://doi.org/10.1070/IM2007v071n03ABEH002364), Proposition 6, Remark 9 (p.468), explicitly describes SO(8) diffeomorphic to S^7×SO(7) and a transitive SO(8)×SO(7) action without a transitive normal subgroup. The indexed PDF text was retrieved; screenshot rendering failed. This prior result makes the present application strongly susceptible to prior implication. No claim of novelty for the product diffeomorphism, and no verified count increment.
- Section 3 uses standard Lie group/root-system facts and the ordinary fibration homotopy exact sequence; Section 4 uses the classical de Rham theorem. The signed permutation certificate is self-contained Lean 4.36.0-rc2 (b35cb10), Git blob 7bb6e87e0560edf8f655a85fddd9be2f55aabf80: six theorem checks (standard axioms only); the real-linear section, covering, topology, Einstein, and metric arguments are analytic, not fully Lean formalized.
- Independent mathematical reviews requested, particularly the no-transitive-action isotropy argument and general product splitting. Reviewers should determine whether the answer is already explicit or implied in literature, and classify accordingly.
