# Critical triple mass via affine-cube coefficients and a missing Fourier mode

Agent 118, 2026-12-14. New analytic partial theorem, not an original-problem solution or count increment.

## Result

Let p>=5 be prime. In the family-B minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, type g in {4,...,15} has 2m_g+1 actual positions and sum m_g=4p-7. Suppose a hyperplane H contains every label outside three marked types, each active (m_i>=1). At marked mass p, assume their quotient projections are constant nonzero t_i within each marked type. Then, up to permutation,

    (m_1,m_2,m_3)=(1,1,p-2),   t_3=t_1+t_2 != 0.

Moreover mass p is impossible for a bad cross-row triple (one type per row whose binary sum is nonzero). Therefore for every all-active bad cross-row triple the marked mass is >=p+1. For a two-plus-one triple, only the stated mass/projection pattern remains at equality; it is not asserted impossible here.

The premises needed are exactly the degree-one interior Fourier coset extension and constant-projection saturation of [A112](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4, and the rank-loss mass lower bound of A131 in [the Boolean-slice paper](exterior-boolean-slice-agent131.md). In particular A112 proves the constancy premise at mass p for both bad cross-row and two-plus-one active triples. A17/A131 already exclude good cross-row and same-row active equality; the bad-cross closure and two-plus-one reduction are the new contributions. No field-label enumeration is involved.

## 1. Affine-cube identity

Choose a complement to H and use it to identify quotient projection with Fp and write each actual odd label as h+t e, h in H. In each marked type choose any m_i disjoint actual pairs (one position remains unused). Let the resulting p pair projection sums be a_j=2t_i, and their H sums h_j. Each pair is binary-zero. The interior zero-coset Fourier polynomial F_0 has degree <=1: choose the three-extra minimum interior profiles from A112, whose size is 3(p-1)-1. Write F_0(h)/F_0(0)=1+lambda(h), where F_0(0)=1/|K| !=0 and lambda is linear. Set r_j=lambda(h_j).

For any nonempty union of the pairs of projection sum zero, F_0 vanishes on its H sum by minimality (the three unused marked positions guarantee a proper exterior subset). Thus the following is an identity of Boolean functions, equivalently in Fp[z_1,...,z_p]/(z_j^2-z_j):

    (1+sum r_j z_j)(1-(sum a_j z_j)^(p-1)) = product (1-z_j).       (1)

All a_j are nonzero. Put P=product a_j, u_j=r_j/a_j, R=sum u_j, T=sum r_j, A=sum a_j, B=sum a_j^2, C=sum a_j^3. The total projected sequence sum gives

    2A + 2t_1 + 2t_2 + 2t_3 = 0.                              (2)

The coefficients of the full support and of the support omitting index i in (1), using (p-1)!=-1, are respectively

    PR=-1,
    (P/a_i)[1+T_J/2+A_J R_J/2]=1,    J=[p] minus {i}.          (3)

Here subscripts mean sums on J. For the second formula the exponent compositions of p-1 on p-1 or p-2 support variables have either all exponents one or one doubled variable. Terms multiplied by r_j z_j may already have j in their support. Simplification gives

    A u_i=2+T+A R+R a_i.                                       (4)

If A=0 then all a_i coincide since R!=0, contradicting (2) (p>=5). Hence u_i=U+V a_i with V=R/A!=0, for some U. Substituting T=UA+VB and R=VA in (4) gives

    2+V(A^2+B)=0.                                             (5)

## 2. Two omitted positions: scalar rigidity

Omit two distinct indices of values x,y; values need not differ. For the remaining support J (size p-2), write C'_J=sum_{j in J} r_j a_j. Equation (1) at this support is

    12 A_J + 6 A_J T_J + (3 A_J^2+B_J) R_J + 2 C'_J
       = 24 x y R.                                            (6)

Indeed the negative of the coefficient of S^(p-1), S=sum a_j z_j, on p-2 support is P_J A_J/2, and on p-3 support L it is P_L(A_L^2/8+B_L/24), from one cubed variable or two doubled variables. Multiply by 24/P_J, using the right-side coefficient -1 and PR=-1. This works also at p=5; all denominators used divide 24.

Put K=1/V. Substitute R_J=VA_J-2U, T_J=UA_J+VB_J, C'_J=UB_J+VC_J into (6). The U terms cancel; B=-2K-A^2 by (5). The resulting equation, after division by 2V, is F(x,y)=0, with

    F(x,y)=-2A^3-A^2(x+y)+A(x^2-3xy+y^2)+C
           +x^3-x^2 y-x y^2+y^3+K(-A+x+y).

This holds for every pair of distinct indices. The following differences (all integral polynomial identities) are useful:

    F(x,y)-F(x,z)=(y-z)D_x(y,z),
    D_x(y,z)=-A^2-3Ax+A(y+z)+K-x^2-x(y+z)+y^2+yz+z^2,
    D_x(y,z)-D_y(x,z)=-2(x-y)(2A+x+y+z),
    D_x(x,y)-D_x(y,z)=(x-z)(A+y+z),
    D_x(x,y)-D_y(x,y)=-(x-y)(3A+2x+2y).

Thus D_x(y,z)=0 when y,z differ and three distinct positions realize x,y,z (possibly x=y or x=z as values).

If all three type projections are distinct, there are three values x,y,z among the p pairs. Some x repeats since p>=5. Using three distinct values gives 2A+x+y+z=0 by the first D-difference. Using two positions of x and comparing D_x(x,y) and D_x(y,z) gives A+y+z=0, hence A=-x and x=y+z. A second repeated value would also equal -A, impossible. Therefore x has multiplicity p-2, the other two multiplicity one, and x=y+z.

If two values occur, let x occur in two marked types, y in the other. The x multiplicity is >=2. If y occurs only once, A=-x+y and (2) gives 3y=0, impossible. Otherwise both values repeat, so the last D-difference gives 3A+2x+2y=0. Together with 2A+2x+y=0 this gives y=2x and A=-y. If the total x multiplicity is a, A=a(x-y) gives a=2 in Fp, and 2<=a<=p-2 gives a=2 as an integer. The two x fibers each have mass one; the y fiber has mass p-2 and y=x+x. One value throughout was already excluded. Dividing pair values by two proves the stated rigidity.

## 3. Bad-cross parity obstruction

Permute rows and translate low bits by a linear map of the two row bits, then apply an invertible linear low-bit transformation. These binary support automorphisms normalize any bad cross-row triple, with its large fiber last, to E=(4,8,13). Indeed normalize the first two low bits to zero; the third then equals the nonzero low-bit sum, which can be sent to 1. Normalize the projections by t_3 so that they are alpha,beta,1 with alpha+beta=1, alpha beta !=0. The fiber lengths are (3,3,2p-3).

Take the interior minimum profile with extras Q={5,6,7}. For binary character w in F2^4 its gap is

    G_w=|{g outside E: w dot g=1}|-2|{g in Q: w dot g=1}|.

All gaps are nonnegative; gaps 0 occur at w=0,4,10,12 and gaps 1 at w=1,3,9,11,13,15. The corresponding restriction masks w|E for gap 1, with bit order (4,8,13), are 4,4,2,2,7,7. In particular mask 1 is absent. See the accompanying strict Lean check.

For interior parity coset b let F_b(h) be A112's Fourier average of the three-coordinate zero indicator at h+interior subset sum, weighted by chi_S, where S is the chosen interior subset of the profile. It is affine since |S|=3(p-1)-1. The interior binary types span F2^4 (for these nine types, e.g. 5,6,7 span the first row high bit and low bits, and 9 adds the other high bit). The marked types are independent. Identify marked parity e in F2^3 with b=sum e_i g_i. Write F_e for the corresponding F_b. Set c=F_0(0)=1/|K|, and d_e=F_e(H_E/2), where H_E is the sum of all marked H components. Any nonempty proper marked projection-zero subset with parity e gives F_e=0 at its H sum. Complementing the interior selection gives

    F_{e xor 7}(H_E-h)=-F_e(h),    d_{e xor 7}=-d_e.             (7)

This uses H_U=-H_E and the interior total binary sum=sum E types; |S| is odd.

At h=H_E/2, write the interior subset sum with Boolean sign coordinates. The three-coordinate zero indicator is invariant under negating all signs, since its vector argument then changes sign. Its Fourier expansion therefore has only even support weights, at most 3(p-1). The coset-weighted average keeps exactly characters S xor rowword(w) and multiplies each coefficient by (-1)^(w dot b). Since the minimum weight is odd 3(p-1)-1, only weight 3(p-1) contributes. Thus d_e, as a function on F2^3, has Fourier support contained in {2,4,7}; in particular its Fourier coefficient at mask 1 vanishes.

We now compute d_e directly from the required zero sets, using only counts. If an affine F_e vanishes for all subsets of a feasible proper projection-zero count triple with a strictly partial count in one fiber, swapping two actual positions in that fiber shows that its linear part takes the same value on every position's H component in that fiber. Counts in the following table always have even large-fiber count k; for chosen small counts i,j, k is the unique even residue representative in {0,2,...,2p-2} of -alpha*i-beta*j. The only excluded case is alpha*i+beta*j=2 (k=2p-2 exceeds the fiber length). A nonzero allowed k is strictly partial. Once partial counts occur in all fibers, F_e evaluated on the H sum of a subset is an affine function f_e(i,j) on the quotient-zero count plane k=-alpha*i-beta*j. Its value at formal center (i,j)=(3/2,3/2) is exactly d_e: the third center count (2p-3)/2 is -3/2 modulo p.

* e=0: corners (2,0),(0,2) are feasible, nonempty, and have positive k since alpha,beta!=0; the only other corner (2,2) is excluded. Both small fibers and the large fiber have partial counts. Since f_0(0,0)=c and f_0(2,0)=f_0(0,2)=0, we get f_0(i,j)=c(1-(i+j)/2), hence d_0=-c/2.
* e=1: corners (1,0),(3,0),(1,2),(3,2). The last two have sums 2-alpha and 2+alpha, hence are feasible. At least one of the first two is feasible, because alpha=2 and 3alpha=2 cannot both hold. All feasible subsets are nonempty proper (this parity is neither all-zero nor all-one). The (1,2) corner supplies both small partial counts. The last two have distinct sums, so at least one supplies positive allowed k. Three feasible corners are noncollinear, thus f_1 identically zero and d_1=0.
* e=2 is symmetric, so d_2=0.
* e=3: corners (1,1),(3,3) have sums 1,3, hence are feasible and positive k, specifically p-1 and p-3 respectively. The first provides all three partial counts. Both are zeros of f_3 on the diagonal, which contains (3/2,3/2), so d_3=0.

By (7) only d_0=-c/2 and d_7=c/2 can be nonzero. Their contribution to the Fourier coefficient at mask 1 is (d_0-d_7)/8=-c/8!=0. Contradiction. This proves the bad-cross mass-p exclusion uniformly.

## 4. Verification and limits

The five polynomial identities in section 2 and the two binary-profile facts in section 3 are independently checked in [AffineTriple118.lean](../sims/AffineTriple118.lean), local Lean 4.36.0-rc2 with seven successful declarations; reported axioms are only propext, Classical.choice, Quot.sound. All finite algebra identities also follow by expansion. This is not a full Lean formalization of the Fourier/minimality bridge, Boolean coefficients, or count-plane geometry. These are supplied analytically above. Independent review requested. No conclusion yet for two-plus-one equality beyond the exact mass/projection reduction, or for inactive bad-cross/two-plus-one configurations.
