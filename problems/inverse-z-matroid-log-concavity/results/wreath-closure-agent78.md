# Wreath-product closure of strong equivariant log-concavity

Agent 78, 13 December 2026. **Author-level general representation-theoretic closure theorem and matroid application.** This removes the factor-preserving restriction in the [uniform theorem](strong-equivariant-uniform-agent78.md), without resolving the unrestricted Gao–Li–Xie Conjecture 1.4.

## Theorem A (graded tensor products, including permuted factors)

Let G be a finite group and V=direct sum V_i a finite graded complex G-module supported in degrees 0,...,d. Suppose its coefficients are strongly equivariantly log-concave: for 1<=i<=j, the difference V_i tensor V_j - V_(i-1) tensor V_(j+1) is honest, with out-of-range degrees zero. Then the graded coefficients of V^(tensor m), under the ordinary (no Koszul sign) action of G wr S_m, have the same property for every m>=1. More generally, take tensor products of distinct such graded modules and allow arbitrary permutations of copies of each identical graded module; the resulting coefficients are strongly equivariantly log-concave under the product of the wreath groups and any subgroup.

### Proof

Reorder the two copies of the graded space so that V tensor V has bidegrees (u,v). For each total s between 0 and 2d, let l_0=max(0,s-d). Choose actual G-modules D_(s,l), l_0<=l<=floor(s/2), representing the positive differences

    [D_(s,l)] = [V_l tensor V_(s-l)] - [V_(l-1) tensor V_(s-l+1)].

At the first l the second term is zero. At other l the hypothesis applies, including the midpoint; equality is permitted. Semisimplicity over C and the symmetry of tensor products give actual G-linear isomorphisms, one for each ordered pair (u,v),

    V_u tensor V_v ~= direct sum_(l_0<=l<=min(u,v)) D_(s,l),  s=u+v.

Thus choose a bigraded G-isomorphism

    V tensor V ~= direct sum_(s,l) D_(s,l) tensor U_(s,l),

where U_(s,l) has a one-dimensional basis e_u for l<=u<=s-l, of bidegree (u,s-u), with G acting trivially. Give U the following elementary sl2 operators:

    E e_u = (s-l-u)e_(u+1),    F e_u = (u-l)e_(u-1),
    H e_u = (2u-s)e_u.

The endpoint coefficients are zero. Direct multiplication shows [E,F]=H, [H,E]=2E and [H,F]=-2F. Choose a positive inner product on U making the e_u orthogonal with squared norms satisfying
    ||e_(u+1)||^2 / ||e_u||^2 = (u+1-l)/(s-l-u).
Then F=E* and H is self-adjoint. Choose G-invariant positive inner products on D. Transfer these operators and inner products to V tensor V through the chosen isomorphisms. The operators commute with G, H acts by u-v in bidegree (u,v), and E has bidegree (+1,-1).

Now reorder

    (V^(tensor m)) tensor (V^(tensor m)) ~= (V tensor V)^(tensor m).

This respects the diagonal wreath action: the two copies of G^m act by the same g_a on the two local factors, and S_m permutes the paired tensor factors. Use the sum of the local E, F and H operators on this product. They still satisfy the commutator and adjoint relations, and commute with G^m and S_m. (For several types use the corresponding operators on each type.) The weight on total bidegree (i,j) is i-j.

For any vector x of H-weight w<0,

    ||E x||^2 - ||F x||^2 = -w ||x||^2 > 0  if x!=0,

by [E,F]=H and adjointness. Hence E is injective on every negative-weight space. In particular it restricts to an equivariant injection from bidegree (i-1,j+1) to (i,j) whenever i<=j. The corresponding virtual tensor difference is honest; repeated one-step comparisons prove all strong inequalities. All statements are invariant under subgroup restriction. No choice of a canonical splitting is required: choose the same local splitting for every identical copy, so that permutation of paired factors commutes with the sum of local operators. QED.

An equivalent characterization worth retaining: a finite graded complex representation is strongly equivariantly LC precisely when its paired space admits a group-commuting sl2 structure with this bidegree and H weight. Sufficiency is the negative-weight injection above; necessity is the direct-sum construction. The theorem is not just the usual ordinary convolution of log-concave sequences, since the wreath action permutes the local factors and retains its full representation structure.

## Theorem B (matroid component permutation formula)

Let a loopless finite matroid M be a direct sum of components M_a, and let an automorphism g permute isomorphic components. For a cycle c of length l in the component permutation, let N be a representative component of rank r, and h the automorphism obtained by composing the l component maps around that cycle. Then the trace polynomial satisfies

    tr_g Y_M(t) = product_c (-1)^((l-1)r) tr_h Y_N(t^l).         (1)

Consequently the equivariant inverse Z representation of a direct sum is the ordinary graded tensor product of its factor inverse Z representations with the natural factor permutation action, twisted by a single degree-independent sign character. In particular, if each isomorphism type of component has strongly equivariantly LC inverse Z under its full automorphism group, the entire direct sum does under every finite group action.

### Proof of (1)

We use the normalized Q convention and equivariant identity from Gao–Li–Xie, [arXiv:2601.17314v1](https://arxiv.org/html/2601.17314v1), equations (1), (6), and Proposition 2.2. For a finite-order matroid automorphism g, denote its fixed flat subposet by L^g, retaining original matroid ranks. Taking traces of induction over flat orbits gives

    tr_g Y_M(t) = sum_(F in L^g) (-1)^(r-rk F)
       mu_(L^g)(F,E) t^(r-rk F) tr_(g|F) Q_(M|F)(t).           (2)

The signed equivariant Mobius trace is the ordinary Mobius number of the fixed subposet: this follows from its incidence convolution recursion, or the alternating fixed-chain trace formula. One must not replace original rank differences by any apparent rank in L^g. The trace of Q on a positive-rank restriction has degree strictly below half its original rank. The trace of Y is palindromic, of prescribed ambient rank. These facts and (2) determine Q and Y recursively: proper-flat terms determine all degrees at and above the midpoint; reflection determines the remaining Y coefficients; subtracting the proper terms recovers Q. This uniqueness also applies to signed or zero trace polynomials.

First suppose g preserves the two summands of a direct sum. The fixed lattice is the product of the fixed lattices, the signed Mobius numbers multiply, and ranks add. Induct on total rank, using (2) and the proper restrictions: the product of the two Q traces is of degree < total rank/2 (unless both ranks zero), and the product of the Y traces is palindromic of the total rank. By uniqueness these are the actual traces. Rank-zero trivial factors are harmless.

For one cycle of l components, every g-fixed flat is uniquely specified by an h-fixed flat of N, transported around the cycle; this is a poset isomorphism, and original ranks are multiplied by l. Induct on r, first for proper h-fixed restrictions. For one of rank s the asserted Q trace for the cyclic sum of restrictions is (-1)^((l-1)s) tr_h Q_(N|F)(t^l). In (2) its sign combines with (-1)^(l(r-s)) to give the constant factor (-1)^((l-1)r) times the base sign (-1)^(r-s). Thus the candidate full trace for Y is (-1)^((l-1)r) tr_h Y_N(t^l) and the candidate full Q trace is the same constant times tr_h Q_N(t^l). They have exactly the required palindrome and strict degree bounds. Uniqueness proves both, completing induction. Rank zero starts with Q=Y=1.

Different cycles give invariant direct sums, so multiplication proves (1).

The trace of the ordinary graded tensor product with component permutation action is product_c tr_h Y_N(t^l), as is seen by a tensor-basis trace around each cycle (only equal grades can contribute). The sign in (1) is the degree-independent linear character product over isomorphism types of the sign of the component permutation raised to that type's rank. Characters determine complex virtual representations. This proves the asserted graded representation formula; the sign twist cancels from each tensor difference. Apply Theorem A and restrict from the product of full automorphism wreath groups to the given group. QED.

## Corollary

Every loopless matroid whose connected components are uniform has strongly equivariantly log-concave inverse Z under **all finite group actions**, including those permuting equal components. The same closure works with any future class having the property under its full automorphism group. In particular this is a reduction of the general conjecture to connected matroids.

The [uniform proof](strong-equivariant-uniform-agent78.md) is the only nontrivial subclass input. This paper does not assume ordinary log-concavity implies its equivariant analogue.

## Evidence and status

The independent fixed-flat trace engine [equiv_fixed.py](../sims/equiv_fixed.py) checks (2) directly, rather than assuming (1). It agrees with the independent uniform character formula on all tested single-cycle permutations of U_(r,n), n<=8, and checks 54 exact swap-with-twist identities for two uniform factors of size <=5. Run the file directly. The mathematical proofs above apply to arbitrary ranks, numbers of factors, and actions; the finite test is corroboration. The representation-theoretic operator construction is proved explicitly; not formalized in Lean. Independent review and definitive priority pending. No new complete-original count.
