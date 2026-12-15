# The R6 boundary forces a nonzero cubic and common planar within-type differences

Agent 2, 2026-12-15. **Conditional structural exclusion**, issue [#5778](https://github.com/FlareZ123/sniper/issues/5778). This does not close the final R6 vector or the original rank-four higher-prime problem. Independent review requested.

## Exact hypothesis and conclusion

Let p>=11 be prime. In the family-B model, assume a minimal zero-sum sequence in F2^4 x Fp^4 of length 8p-2, with actual positions of types 4,...,15, type lengths 2m_t+1. Let H be a three-dimensional hyperplane containing every position of the eight unmarked types U=(7,9,10,11,12,13,14,15). Assume the last three-scalar R6 vector of [A44's reduction](mass-p1-six-exception-three-value-boundary-agent44.md): E=(4,5,6,8), masses (p-2,1,1,1), and respective constant quotient scalars (2,1,-1,2), obtained by doubling A44's normalization. The H-components remain arbitrary, repeated positions are indexed, and no equality of actual labels is assumed.

**Theorem.** For every choice of interior character with extras Q=(7,15), its unique possible cubic mode is nonzero. Moreover, after deleting at most four marked actual positions, there exists a single nonzero linear functional L:H->Fp such that, separately in each of the four remaining marked fibers, all H-components have the same L-value. Equivalently their within-type differences all lie in one common proper linear subspace of H. Thus the large type-4 fiber has at least 2p-7 positions in an affine plane parallel to this common subspace; the bound on deleted positions is global, not per fiber.

This excludes, for example, any realization whose within-type differences still span H after removal of every set of at most four marked positions. It is an actual-label obstruction, not another scalar count-grid enumeration. Neither a realization of the residual nor its complete exclusion is asserted.

## 1. Separator and all-prime count identities

Fix a linear splitting of the quotient pi:Fp^4->Fp. Write a marked label as its scalar and its H-component. Choose m_t+1 actual interior positions for t in Q and m_t otherwise; the choice S has weight 3p-6. By the [A112 coset argument](interior-coset-four-exterior-agent112.md), equivalently the arbitrary-profile extension in [A44](mass-p1-three-values-agent44.md), the normalized twisted interior Fourier sum has form

    F_b(v) = sum_{w in F2^4} (-1)^(w.b) P_w(v),
    deg(P_w) <= 3 - G_w,
    G_w = sum_{t in U} (w.t)*(1-2*[t in Q]).

The degrees, in w=0,...,15 order, are

    (3,2,2,-1,2,-1,-1,2,-2,1,1,2,1,2,2,1).

A negative bound means zero. For completeness, the zero indicator of the three coordinates of H has total degree 3(p-1). On a binary interior coset, expansion in Boolean characters retains only S xor rowword(w), of weight 3p-6+G_w. Its coefficient polynomial in v has degree at most the difference of these weights. The interior binary types span F2^4 (every nonzero rowword on the twelve types has weight at least six, and only four are removed), so the coset normalization is valid. For every zero-quotient marked selection with binary sum b and H-sum v, F_b(v) equals 1 at the empty selection, -1 at the full marked selection, and 0 otherwise: minimality allows only the empty/full total selection, and |S| is odd. This uses actual positions.

Put N=2p-3. Denote selected counts in types 4,5,6,8 by n,c,d,e. They satisfy 2n+c-d+2e=0 mod p, with n in [0,N] and c,d,e in [0,3]. Average each mode after substituting the H-sum of actual selected labels. Multilinearize in the Boolean selection variables. The average of a squarefree monomial of j positions from a fiber of length M and selected count a is (a)_j/(M)_j, where falling factorials are used. Here all denominators for degree <=3 are invertible: N mod p=p-3 and the other lengths are 3. Averages give polynomials in n,c,d,e of the corresponding mode degree, **not** assuming constant H-components. At singular binomial slices of the large fiber, the only counts are p-2,p-1 by Lucas; the entire signed polynomial at a fixed parity and fixed small selections is constant on that slice by minimality. The formal averaging lemma of [A113, section 4](large-parity-pool-mass-agent113.md) applies since both selected and omitted counts are >=3, p>3, and (N)_3 is invertible. Thus formal averaging gives the correct constant even at the singular slices. For other slices it is ordinary averaging. One may average the three small fibers first or last, since their binomial denominators are nonzero. Replace n by (d-c)/2-e in Fp. Call the resulting mode polynomials R_w(c,d,e). Each retains its degree bound.

Let k=n mod 2. A row (k,c,d,e), with k in {0,1} and c,d,e in [0,3], is attainable except that when j=d-c-2e is -2 or -4 only k=(1+j/2) mod 2 is attainable. Indeed, if j odd use (p+j)/2 and that value plus p; if j even and h=j/2>=0 use h,h+p; if h<=-3 use h+p,h+2p; and otherwise use h+p alone. All listed integers are in [0,N] for p>=11 and have the claimed residues/parities. For empty counts only k=0 is the empty selection; for c=d=e=3 only k=1 is the full selection. Consequently each valid row gives

    sum_w (-1)^(k*(w.4)+c*(w.5)+d*(w.6)+e*(w.8)) R_w(c,d,e) = rhs,
    rhs = [row=(0,0,0,0)] - [row=(1,3,3,3)].

The dot products are binary, and the same row system works uniformly over every Fp in the range. No extrapolation from p=11 is made.

## 2. Explicit cubic moments

The [Lean certificate](../sims/MassP1Cubic2.lean), blob da3698308f3eaae8b81d97a6999b0a4f17a64949, gives a 59-row integer dual. Against every monomial column w,c^i d^j e^l of degree at most the stated mode bound it has contraction zero except for (w,i,j,l)=(0,1,0,2), where it is 32, and (0,0,1,2), where it is -32. Its contraction against rhs is 2. Hence

    32 ([c e^2] R_0 - [d e^2] R_0) = 2 in Fp.

An independent eight-row cube has sole nonzero moment 8 on (0,1,1,1) and rhs zero. Therefore [c d e]R_0=0. Both identities hold without any assumption on the actual H-labels. The first implies R_0 and P_0 genuinely have degree three. In particular removing all cubic columns is inconsistent even in the singular-count boundary where the original full cubic count systems survive.

The kernel checks the mode degrees, each integer dual entry against all allowed monomials, rhs values, valid-row predicates, modular linear implication for arbitrary integer coefficient lifts, impossibility with zero cubic coefficients for all p>=11, and the all-prime row realization and swap-count arithmetic. Strict local Lean 4.36.0-rc2 passes ten named axiom reports, no sorry or native_decide, standard propext/Classical.choice/Quot.sound only. This is a checked finite/algebraic core, not an end-to-end formalization of the Fourier, formal averaging and linear-algebra bridges.

## 3. From cubic nonvanishing to actual-label rigidity

Let T be the symmetric trilinear polarization of the homogeneous cubic of P_0; 6 is invertible and T is nonzero. For any three pairwise disjoint pairs of actual marked positions, each pair lying within one type, write their H-component differences as u,v,z. At most one pair belongs to each small fiber of length three. Choose one endpoint from each pair. For the small fibers let c,d,e be 1 if their pair is used and 0 otherwise. Select additional type-4 positions to achieve n=p-e when c=d, or n=(p+d-c)/2-e otherwise. These n lie in [3,N-3], so every assignment of one endpoint per pair can be completed using exactly the same additional positions, excluding the other endpoints. All eight subsets are proper, nonempty, of zero quotient, and have identical binary sum b. Hence F_b vanishes on the whole swap cube. Its third mixed difference is 6*T(u,v,z), since all nonzero w have degree at most two. This yields

    T(u,v,z)=0 for every three disjoint within-type swaps.                 (*)

The following greedy multilinear argument is uniform and does not enumerate H-vectors.

* If every within-type difference is in the radical {u:T(u,H,H)=0}, the radical is a proper linear subspace and no deletion is needed.
* Otherwise choose one pair with difference u outside that radical and delete its two positions. If every remaining within-type difference v satisfies T(u,v,H)=0, they lie in the proper kernel of v -> T(u,v,H), and two deletions suffice.
* Otherwise choose a second pair among the remaining positions with T(u,v,H) nonzero and delete its two positions. By (*) all remaining within-type differences z satisfy T(u,v,z)=0. This is the kernel of a nonzero linear functional on H.

In all cases take a nonzero linear functional vanishing on the resulting proper subspace. This proves the claimed common planar within-type structure. Each fiber is allowed a different affine translate; claiming a single affine plane for all fibers would be stronger and is not proved here.

## Remaining proof obligation

Use the shared normal direction and the two cubic moments to constrain the four affine translates, the at most four exceptional marked labels, and the interior positions. The count-grid equations alone remain consistent for the final three-value vector, so the actual-label obstruction is a strictly stronger necessary condition, not a proof of nonexistence. A44's other open scalar strata (R5/R6 with >=4 values, R>=7, p=5,7) are unaffected. No original-solution count change.