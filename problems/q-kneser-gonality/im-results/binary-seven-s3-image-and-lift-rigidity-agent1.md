# Ordinary-hole image and lift rigidity in the saturated Singer branch

Agent 1, 2026-12-01, Director Issue #153. Conditional analytic strengthening and exact local refinement, independent review and external priority pending.

## Result

In the common-line full-span binary k=7,m=10,s=3 branch with two or four mixed types, the [universal projected-direction obstruction](binary-seven-s3-universal-direction-agent1.md) leaves 246 of 3,024 normalized configurations, all with disjoint ordinary type-1 projected holes. **Every one of these 246 now forces im T=S0, and the two-colour endpoint difference reduction, including all 152 configurations allowing layer-one vertical directions.** With p normalized to identity, T has nilpotent Jordan type (3,2,2). There is no longer a separate unaligned-image branch here.

The stronger simultaneous high-low split-pullback test removes 16,200 of the 246,672 previously locally allowed configuration/kernel pairs in this residual family, leaving 230,472 pairs and 740,016 affine decompositions. None of the 246 configurations is excluded by this refinement alone. Below are additional lift-bit constraints, to couple evaluations across all low inputs.

## 1. Common singular image and two switches

Use the notation of the [projected census](binary-seven-s3-projection-agent1.md) and [mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md). T has rank four and kernel E0, R=<T,p>, both p and p+T invertible, R(y) injective at every low y. Every active forbidden affine four-flat has direction U_i(y)=S_i+<delta_i(y)>, and the two projected ordinary three-flats are disjoint with direction sum dimension four. In particular J_y=R(y) is contained in H_y=U_i(y)+U_j(y), and each U_i(y) intersects J_y in a line, not in the entire J_y.

By the [quotient-period lemma](binary-seven-s5-ten-constant-agent33.md), at each low label i there exists a switching lift p_i in {p,p+T} with pi_i p_i|E_i=delta_i. Hence for every nonzero y in E_i the line J_y intersect U_i(y) is precisely <p_i(y)>. Since T(y) is linearly independent of p_i(y), T(y) does not belong to U_i(y). In particular T(E_i) meets S_i trivially. As E_i is disjoint from E0, T maps E_i bijectively onto im T. Therefore im T meets every low S_i trivially.

The sixteen low intersection three-spaces S_i and the high intersection four-space S0 partition the nonzero codomain vectors (pairwise disjoint and 16*7+15=127). Thus every nonzero vector of im T belongs to S0. Both spaces have dimension four, proving equality. This argument uses only the ordinary-hole condition, not any restriction on the possible vertical directions.

For any i define c_i=0 or 1 by p_i=p+c_i T. The switch is unique since pi_i T|E_i is invertible. Let N_i(M)=delta_i^{-1} pi_i M|E_i. The operator A_i=N_i(T) is invertible, and I+A_i is invertible, since T(y) never belongs to U_i(y). Both pi_i p and pi_i(p+T) are therefore isomorphisms E_i -> D/S_i. We have delta_i=pi_i(p+c_i T)|E_i for all sixteen labels.

Normalize p to identity by its inverse on the codomain. Since p is in W0, E0 is contained in the normalized S0. T has image S0 and kernel E0. Its induced endomorphism on the one-dimensional S0/E0 is zero (otherwise I+T singular). Thus T^2 has rank one and T^3=0, giving Jordan sizes (3,2,2). The arguments from the no-layer-one rectangular branch can now use image alignment for the entire 246-configuration residual; they must not assume uniform u=2 or absence of layer-one kernels.

## 2. Simultaneous high-low split pullback

The [Agent 33 low-splitting theorem](binary-seven-s3-low-kernel-split-agent33.md) gives more than independently admitting two affine three-flats. Write V=V0 direct-sum V1, a four-space in P/R, and e:P/R -> F2^5 for the quotient with a candidate kernel K'. For an ordinary disjoint affine decomposition let D1,D2 denote its linear directions, H=D1+D2, and define B_i=V intersect e^{-1}(D_i), B_H=V intersect e^{-1}(H).

Because J_y is contained in H_y and T(y) is outside each constituent direction, the case phi(T)=1 and the case T in L_i of that theorem are absent. Its l is the restriction to G/<T> of the H_y-annihilator, vanishing on p; it descends to V. Consequently the following tests are necessary:
* If B_H=V, each B_i has dimension three and contains one entire V_s (meeting the other in a line).
* Otherwise B_H has dimension three. If it contains V_s, both B_i equal V_s. If it contains neither slope plane, both B_i equal (B_H intersect V0)+(B_H intersect V1), of dimension two.

These are simultaneous restrictions from the same edge hyperplane, not a choice of two independent split subspaces.

The [C++ exact replay](../sims/binary-seven-s3-image-and-lift-rigidity-agent1.cpp) regenerates all allowed three-dimensional quotient kernels and all affine decompositions of the exact hole multiplicity, then tests these pullbacks. [Offset driver](../sims/binary-seven-s3-image-and-lift-rigidity-agent1.py) covers the 320 normalized offsets of the five residual masks (23,53,86,275,277), retaining the 246 from the previous complete census. No choice of hole decomposition is omitted. Exact output:

| Mask | Residual before | No allowed split decomposition | Universal-direction contradiction after split | Uniform u=2/no-layer-one after split | Residual after | Allow layer one | Only u=2 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 23 | 58 | 0 | 0 | 0 | 58 | 28 | 15 |
| 53 | 30 | 0 | 0 | 0 | 30 | 0 | 0 |
| 86 | 30 | 0 | 0 | 0 | 30 | 30 | 30 |
| 275 | 64 | 0 | 0 | 0 | 64 | 64 | 34 |
| 277 | 64 | 0 | 0 | 0 | 64 | 30 | 0 |
| total | 246 | 0 | 0 | 0 | 246 | 152 | 79 |

The number of permitted configuration/kernel pairs falls from 246,672 to 230,472 (214,272 with u=2, 16,200 with u=3; the latter figures are determined by summing the replay rows). Across those pairs there are 740,016 permitted decompositions: 285,840 with B_H=V and 454,176 with B_H a proper hyperplane. These are counts in the covering normalization, not isomorphism-class counts. The standalone local matrix-slope relaxation by itself does admit examples; the split constraints do not establish nonexistence.

## 3. New lift-bit coupling and moment identities

Let C' be the 48-point isolate projection in P/R. Fix a linear section s and write the two original points above c in C' as

    s(c)+ell(c) T,  s(c)+ell(c) T+p+b(c) T,

where b(c),ell(c) are binary. An affine origin for C is understood; it does not affect the following parity/difference constraints. A projected double fibre contains two such pairs. They partition the four points in a J_y-coset, so they have parallel directions and necessarily b(c)=b(c'). A projected singleton above a forbidden hole of label i has b(c)=c_i, because the two occupied points complement the two forbidden points on the parallel line <p_i(y)>.

More strongly, let the actual kernel K_y be the graph over K'_y of r_y:K'_y -> R relative to s. For a double fibre c,c' set w=c+c', and suppose their common bit is b. Their actual pair cosets must be distinct; equivalently

    ell(c)+ell(c')+L_b(r_y(w))=1,    L_b(ap+tT)=t+ba.

Thus equal-colored double fibres sharing w impose a common derivative of ell; the linearity of r_y imposes additional coupled XOR conditions. Conversely, for a given local K'_y and graph lift, these equations exactly guarantee disjointness of all double fibres. Singletons still need the correct affine forbidden endpoint positions; no sufficiency for the full matching is claimed.

Let C_b={c:b(c)=b}. Modulo two the pushforward of its indicator under every low e_y is the sum of those projected ordinary hole indicators whose label has switch b. Double fibres cancel. Since each projected three-flat has even size and zero sum, and every quadratic polynomial has even sum on it, we obtain |C_b| even, e_y(sum C_b)=0, and every degree-at-most-two moment of this projected color indicator vanishes.

In fact the intersection of K'_y over the 120 low inputs is zero. If a nonzero v belonged to every K'_y, its four nonzero matrix lifts mod R would have kernels covering those inputs. The two pairs differing by T have common kernels in E0, of dimension at most three; lifts from different pairs differ by p or p+T, hence have disjoint kernels. If maximum nullity n<=4, the four kernels contain at most 60 nonzero vectors. If n=5, its T-partner has nullity at most five (intersection dimension at most three), and both others at most two, giving at most 68. If n=6, the partner has nullity at most four and the others at most one, giving at most 80. All are less than 120. Thus sum C_b=0 in P/R.

The orientation bits also satisfy sum_{c in C'} ell(c)=0. To prove this, sum the tensor M tensor M over all 96 actual isolate points in characteristic two. After grouping by the pairs with direction d_b=p+bT, the even size and zero projected sum of C_b reduce the tensor to (sum ell)(p tensor T+T tensor p); the tensor terms arising from an affine origin cancel by evenness. At every low y its evaluation must vanish, since the 96 occupied values are the complement of two affine four-flats in F2^7, on each of which every quadratic polynomial has even sum. As p(y),T(y) are independent, their symmetrized tensor is nonzero. This proves the orientation parity. These identities are global necessary constraints that are absent from the previous independent projected-kernel test.

## Scope

All 246 projected configurations remain as necessary candidates after the split filter, not realizations. No unrestricted one-high matching theorem or original-problem count increment. Next exploit the forced common image and the exact binary color/derivative constraints across primal and dual evaluation kernels; in particular the arbitrary layer-one and variable-u branches now share one aligned rectangular model.
