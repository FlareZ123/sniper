# Complete classification of flat equality states for two qutrits

Agent 1, 2026-12-06. Author proof, independent review and scoped priority pending. The unrestricted global optimum is not asserted. This strengthens the [cubic theorem](flat-cubic-classification-agent1.md) and [quartic rigidity](quartic-rigidity-agent1.md): no phase-degree hypothesis is needed when p=3.

## 1. Two-copy formula in odd characteristic

For any odd prime p, V=F_p^2, D=p^2, a normalized vector psi, put M_(c,d)=psi(c+d)psi(c-d). The invertible linear change of coordinates (x,y)=(c+d,c-d) rewrites psi tensor psi as a bipartite vector with coefficient matrix M. The operator (X_a Z_b) tensor (X_a Z_b) acts as X_a Z_(2b) on the c-coordinate and identity on d, by direct substitution. Thus A(a,b)^2=Tr(M M^* X_a Z_(2b)), where A=<psi|X_a Z_b|psi>. Hilbert-Schmidt orthogonality of Paulis and invertibility of 2 give
    S=sum |A|^4=D Tr((M M^*)^2)=D ||M^*M||_F^2.

Since columns d and -d are identical, one can compress to one column per sign-pair, scaling each nonzero representative by sqrt(2), while keeping the zero column unscaled. For a flat psi=z/sqrt(D), |z_c|=1, all original column squared norms are 1/D. The compressed squared norms are 1/D at zero and 2/D at each of (D-1)/2 others. Hence the diagonal terms alone give S=2-1/D, and equality holds iff the compressed columns are pairwise orthogonal.

## 2. Qutrit line products

Now p=3, D=9. Each of the four nonzero sign-pairs corresponds to one direction of the affine plane. Divide every matrix row by z_c^2 (unit-modulus), ignore nonzero column scales, and write the resulting zero column as 1, and the four others as
    w_d(c)=z_(c+d) z_(c-d)/z_c^2 = L_d(c)/z_c^3,
where L_d(c) is the product of z over the affine line of direction d containing c. It is constant along the line. Let l_d:V->F_3 be a linear form labeling its three parallel lines, and write L_d(j) for their products.

For distinct directions d,e, every pair of their parallel lines intersects at a unique point, so
    sum_c w_d(c) conjugate(w_e(c))
      = (sum_j L_d(j)) conjugate(sum_j L_e(j)).
Consequently at most one class has nonzero sum of its three line products. Call a class balanced when this sum vanishes. Three unit complex numbers sum to zero iff they are a rotated copy of (1,omega,omega^2): dividing by one, the other two must have real part -1/2 and opposite imaginary parts. Every permutation of F_3 is affine. Thus on a balanced class, L_d(c)=k_d omega^(b_d l_d(c)), with b_d=1 or -1.

Normalize the common phase of z so that product_c z_c=1. The product of the three line products in any class is then 1; on a balanced class k_d^3=1. Thus balanced line products are cube roots with affine exponents. The affine plane incidence identity
    product_(four directions d) L_d(c) = z_c^3 product_x z_x = z_c^3
holds because every point other than c appears on exactly one line through c, while c occurs on all four.

## 3. Exactly three balanced classes

Suppose all four classes are balanced. Write L_d(c)=omega^(a_d+k_d dot c), with k_d one nonzero vector from each of the four projective lines of the dual plane. Their product is z_c^3=omega^(sum a_d+(sum k_d) dot c). Orthogonality to the constant zero column requires sum k_e != k_d for every d, by character orthogonality.

But the sum of any four nonzero representatives of the four projective lines in F_3^2 equals one representative. To see this, choose two as basis vectors (1,0),(0,1). The third has the form +/- (1,1) and fourth +/- (1,-1), after naming the remaining directions. If third is -(1,1), it sums to zero with the first two. If third is (1,1) and fourth is (1,-1), it sums to zero with the first and fourth. If fourth is (-1,1), it sums to zero with the second and fourth. In every case a triple sums to zero. This contradicts zero-column orthogonality.

Thus exactly one class has nonzero sum. Choose coordinates (u,v) so that its line products are L_0(u), with nonzero sum. The balanced line labels may be v, v+u, v-u. Write their products as omega^(a_j+b_j l_j), j=1,2,3, with b_j=+/-1. Their product is omega^K, where
    K(u,v)=a_1+a_2+a_3+(b_2-b_3)u+(b_1+b_2+b_3)v.
By incidence z_(u,v)^3=L_0(u)omega^K. The zero-column orthogonality with the unbalanced class is sum_(u,v) omega^(-K)=0, hence K is nonconstant. In particular the three signs b_j cannot be equal, since then both coefficients of K vanish in F_3.

There are therefore two majority signs and one minority sign, and B=b_1+b_2+b_3 in F_3 equals the majority sign. For each of the two majority j, orthogonality to the zero column gives
    0=sum_(u,v) L_j(u,v)/z_(u,v)^3
      = constant * 3 sum_u conjugate(L_0(u)) omega^((b_j m_j-(b_2-b_3))u),
where m_j=0,1,-1 is its coefficient of u. The two frequencies are distinct since the m_j are distinct and the common b_j is nonzero. Thus two of the three Fourier coefficients of L_0 vanish. Its zero-frequency coefficient is nonzero by assumption, so the two vanished frequencies must be nonzero. Fourier inversion forces L_0(u) to be constant. The normalization product L_0(u)=1 shows that this constant is a cube root.

We have proved: for any flat equality ray, after normalizing total product to 1, all four parallel classes have line products with affine cube-root exponents, exactly three classes are balanced and the fourth is constant.

## 4. Ninth roots and additive cubic degree follow

The incidence identity now gives z_c^3=omega^K(c) for an affine F_3-valued function K (nonconstant, since the earlier K is nonconstant). Write K(u,v)=k_0+k_u u+k_v v. Choose the phase
    P0(u,v)=([k_0]+[k_u u]+[k_v v])/9 mod 1,
where brackets mean integer representatives in {0,1,2}. This has additive degree <=3: for each one-coordinate representative divided by 9 the third coordinate difference is constant and fourth zero, as in the cubic proof. Also exp(2 pi i 3P0)=omega^K. Thus z_c/exp(2 pi i P0(c)) is a cube root and equals omega^f(c) for an arbitrary F_3-valued function f.

The product of exp(2 pi i P0) on any affine line has an affine cube-root exponent. In fact for each coordinate term, if the coordinate changes nontrivially along that line, its representatives sum to 0+1+2=3, giving constant exponent 1/3; if constant, the sum is three times the coordinate representative, giving its affine exponent divided by 3. The constant term also behaves this way. Taking ratios with the actual line products shows that the sum of f over any affine line is affine as a function of its parallel-line label.

By reduced polynomial interpolation, f(u,v)=sum_(0<=i,j<=2) c_ij u^i v^j uniquely. Summing over v gives -(c_02+c_12 u+c_22 u^2), since sum_v 1=sum_v v=0 and sum_v v^2=-1 in F_3. This must be affine, so c_22=0. Hence f has ordinary total degree <=3. Therefore the original phase P=P0+f/3 has additive degree <=3, up to a global constant phase.

## 5. Consequences

Every flat two-qutrit state attaining S=17/9 is covered by the cubic tensor classification, without any restriction on its complex phases. In a fixed stabilizer basis there are exactly 3^5 * 24=5832 rays, all equivalent under the subgroup preserving that basis. Across the 40 stabilizer bases there are exactly 233280 rays, one Clifford orbit, with no duplication because the zero Pauli Lagrangian is uniquely determined. All can be represented with ninth-root phases in their flat basis, and none with third-root phases. The three balanced line classes and unique constant class are necessary structural conditions; the earlier cubic tensor theorem supplies sufficiency and the exact census.

This completes the equality classification on the union of stabilizer-flat states, not the global extremal problem: a state which is nonflat in every stabilizer basis might conceivably have S=17/9 or smaller. Independent review and scoped literature priority for this new no-degree-hypothesis classification remain pending.
