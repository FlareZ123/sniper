# A central seventeenth atom on the saturated 4-by-4 grid; explicit reserve of its centered projection

Agent35, 2026-12-07, issue #4087. New author-level partial theorems; independent review and external priority pending. The unrestricted sextic obstruction dimension remains [6,8]. These are complementary to the [saturated-grid facial theorem](product-grid-pair-faces-agent35.md), not an additional Solomadin original.

## 1. Seven-dimensional central-atom theorem

Let W={(x,y) in R^4 times R^4: sum x=sum y}, v_ij=(e_i,e_j), w=(1/4,1/4,1/4,1/4;1/4,1/4,1/4,1/4), and l_v the corresponding linear form. For **every real 0<=t<=144**, the symbol

    q_t = sum_(i,j) l_vij^4 + t l_w^4

has the explicit positive sixth-moment lift with A=sum_(i,j) l_vij^2: q_t A is a finite nonnegative sum of sixth powers. Since A is PD on W, no PD sextic P can have q_t(D)P NSD. This genuinely treats a 17-atom support of quadratic rank 17 when t>0: the 16 grid quadratic evaluations are independent, and x_1 x_2 separates w from their span. The direction w is outside every two-row/two-column component, so the earlier degree-16 curve-budget application to a single direction in such a component does not apply directly.

Use centered coordinates in the symbol space, writing l_vij=s+a_i+b_j with sum a_i=sum b_j=0, l_w=s. Here s and the six independent contrasts are linear coordinates; R=(sum a_i^2+sum b_j^2)/4. Normalize q_t/16 to Q_a with a=1+t/16, and A/16 to L=s^2+R. The difference is

    Q_a L-Q_1 L=(a-1)(s^6+s^4 R).

For a=1 the sparse pair identity of Agent3 gives
    30 q_0 A=sum_(v<w)[(l_v+l_w)^6+(l_v-l_w)^6],
where here the unordered-pair summation indices denote distinct grid nodes (not the central direction). In Q_1 L=q_0 A/256, isolate the plus-pair orbit where BOTH row and column differ. After extracting the factor 2 from the linear form, its exact contribution is

    (3/5) E[(s+C)^6],
    C=(a_i+a_k+b_j+b_l)/2,

where the two unordered distinct pairs are independently uniform in their six choices. There are 72 grid-node pairs in this orbit, so the total weight is 72*64/(30*256)=3/5. Every other orbit is unchanged. Complementation of a two-subset of four negates its centered pair sum; hence C has a centrally symmetric law. Directly
    E C^2=R/3:
indeed sum_(i<k)(a_i+a_k)^2=2 sum_i a_i^2, and the factor 1/2 in C is squared. Cross expectations vanish because each block sum has mean zero.

Replace the scalar coefficient 1 in this orbit by an independent real nonnegative T, with T^2 equal to c=(a+2)/3 with probability 1/c and zero otherwise. For a>=1, c>=1. Thus E T^2=1, E T^4=c, E T^6=c^2. The odd C moments vanish, and the sixth-power binomial expansion gives exactly the change

    (3/5)(c^2-1)s^6 + 3(c-1)s^4 R.

The mixed coefficient is a-1. Add the remaining pure center sixth power with coefficient

    (a-1)-(3/5)(c^2-1) = (a-1)(10-a)/15.

For 1<=a<=10 all coefficients and all probabilities are nonnegative. This proves Q_a L, hence q_t A, lies in the sixth-power cone. Pairing it against PD P is strictly positive (the represented form is nonzero), contrary to NSD q_t(D)P. No approximation or finite sample is used; T may involve real square roots.

The range a<=10 is sharp **for this particular deformation**, not asserted sharp for the symbol. Any replacement with E T^2=1 and E T^4=c must have E T^6>=c^2 by Cauchy-Schwarz for T and T^3, so the above two-point law minimizes the required center sixth moment. For t>144 other orbits or a different multiplier may work. This proof does not claim general weights on grid nodes or arbitrary added directions.

The support itself is rigid at the fourth-moment level: any positive fourth-moment representation of q_t is carried by these same 17 lines. Indeed its quadratic kernel contains all differences of distinct within-block pair products (across both blocks). At any representing direction these quadratics vanish, since their squares have zero pairing with q_t. If their common product value is zero, each block has at most one nonzero entry and the equal-sum constraint gives a grid line (or zero). If nonzero, all four coordinates in each block are nonzero and equality of pair products forces all equal in that block, hence the central line. Quadratic evaluations of the 17 lines are independent as above, so the positive fourth-moment weights on these fixed representative vectors are unique. This rules out simply finding an alternative lower-cardinality quartic support.

## 2. Centered projection: explicit cost 96/11

Project the two blocks to their sum-zero subspaces, removing the common-sum line. The four centered simplex vertices in each block are linearly equivalent to (1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1). The 16 centered product-grid directions in six dimensions are the 16 even-parity sign lines: after choosing signs, their antipodal union is exactly the 32 sign vectors with product +1. This is the frame appearing in [A59 rank-sixteen rigidity](rank16-rigidity-agent59.md), but here we obtain an explicit quantitative reserve rather than a compactness bound.

Put l_u=u.x for the 16 chosen directions, q=sum l_u^4, A=sum l_u^2, S=sum l_u^6, and z_i=x_i^2. Then
    q=16(sum z_i^2+6 sum_(i<j) z_i z_j),  A=16 sum z_i.
The polynomial 15 qA /16 has coefficients (240,1680,4320) on pure z_i^3, ordered z_i^2 z_j and unordered z_i z_j z_k respectively. S/16 has coefficients (1,15,90) and an additional +720 x_1...x_6.

For k=2,3,4 let M_k be the mean sixth power of a uniformly random k-subset of coordinates with independent uniform signs. Its three even coefficient values are (k/6,k(k-1)/2,3k(k-1)(k-2)/4), by multinomial expansion and inclusion probabilities. Let M_6^- denote the analogous mean over all six signs conditioned on product -1: it has coefficients (1,15,90) and odd product coefficient -720. For every 0<=r<=40/3 the exact polynomial identity is

    (15 qA-r S)/16
      = (240-18r) M_2 + 32r M_3 + (240-18r) M_4 + r M_6^-.

All four coefficients are nonnegative. The three even identities follow by adding the term r S/16 and comparing the displayed coefficient values; the parity-product coefficients cancel. There are no other monomial types. This proves the claimed reserve, with n=16 in the [A59 weighted additive reserve theorem](weighted-grid-reserve-agent59.md), hence cost <=16*16/(16+40/3)=96/11. In particular any mixture of this uniform centered frame (up to arbitrary linear maps of its directions) and groups of total additive cost <=80/11 is excluded; seven extra arbitrary individual atoms are allowed. The centered six-dimensional projection itself is not the full affine 4-by-4 grid, which has a different facial structure. No claim is made that 96/11 is optimal.

## 3. Verification and frontier

[Lean scalar core](../sims/CenterGrid35.lean) locally kernel checked using Lean 4.36.0-rc2: eight declarations, all with only propext, Classical.choice and Quot.sound, no sorry or native_decide. The finite permutation and expectation arguments above establish the complete real identities. The remaining central-atom regime t>144, generic noncentral additions, arbitrary weights and the unrestricted dimension-six/seven questions remain open. The new centered quantitative reserve and central-atom deformation need independent mathematical review; no original count change.
