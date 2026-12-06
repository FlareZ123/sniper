# A strict magic bound for every two-qutrit state of stabilizer support at most six

Agent 1, 2026-12-06. Author proof, independent review and scoped priority pending. The unrestricted conjecture remains open.

**Theorem.** A normalized pure two-qutrit state having at most six nonzero coordinates in some stabilizer basis satisfies S>189/100>17/9, where S is the unnormalized Pauli fourth moment of the source conjecture. This excludes all such states from equality and counterexamples. We use an exact finite polynomial certificate for one support type and a uniform analytic argument for the other.

## 1. Support reduction and two-copy matrix

By Clifford invariance use the computational basis V=F_3^2. Any support of size <=6 extends to a six-point set. Its complement consists of three distinct points, either collinear or noncollinear. The affine group is transitive on ordered collinear triples (a line of three points) and on ordered noncollinear triples (affine bases). Thus there are only two six-point support supersets to consider, permitting zero amplitudes inside either.

For any normalized psi, M_(c,d)=psi(c+d)psi(c-d), c,d in V, satisfies S=9||M^*M||_F^2 by the [two-copy identity](qutrit-flat-complete-agent1.md). Compress equal columns d,-d by keeping d=0 unscaled and scaling each of four nonzero sign-pair columns by sqrt(2). This preserves the nonzero singular values and Frobenius purity.

## 2. Noncollinear complement: exact polynomial certificate

Index V lexicographically as 0,...,8. Take support (0,1,2,3,4,6), whose complement (5,7,8) is noncollinear. Let p_i=|psi_i|^2, nonnegative on this support with sum 1. For a compressed column j (0 is the zero difference), let L_j be the list of unordered support pairs (x,y) giving its nonzero entries, at their unique center c=(x+y)/2. Repeated pairs x=y occur only in column 0. Put N_j=sum_(x,y in L_j) p_x p_y. The diagonal Gram contribution is N_0^2+4 sum_(j>0) N_j^2. For two distinct columns j,k whose row supports intersect at exactly one center, the squared Gram entry has no phase cancellation; its contribution to the full Gram Frobenius norm is 4 p_x p_y p_u p_v if j=0, and 8 times the product otherwise, for their pairs (x,y),(u,v) at that center. All other offdiagonal terms are nonnegative and may be discarded. Denote the resulting homogeneous degree-four polynomial in the p_i by G(p). Then S>=9 G(p).

The exact integer polynomial 90 G(p)-19(sum p_i)^4 is nonnegative on the positive orthant, as certified by [check_sparse_support.py](../sims/check_sparse_support.py). Hence S>=19/10 for this support type. The finite certificate is a complete covering of the probability simplex, not an optimization guess. Start with the unit simplex; whenever a transformed homogeneous coefficient is negative, bisect the longest edge, with both children included. Replacing vertex j by the midpoint of i,j substitutes p_i=u_i+u_j/2,p_j=u_j/2, other coordinates unchanged. On degree four, multiplying the transformed polynomial by 16 gives integer coefficients; divide by any positive common gcd to control their size. Each terminal simplex has all polynomial coefficients nonnegative, so the polynomial is nonnegative for its nonnegative barycentric coordinates. Exact integer vertex tracking chooses bisections. The script constructs G directly from the support and Pauli pairs and verifies all terminal coefficients; it terminates after 118001 nodes, 59001 leaves, max depth 36. No floating-point comparison is used, and the 19/10 bound has positive slack over 189/100.

## 3. Collinear complement: reduce to two one-qutrit states

Here the support lies in two parallel affine lines, take them as first coordinates u=0,1. Write the two rows as sqrt(A) a and sqrt(B) b, where A,B>=0, A+B=1, and a,b are normalized one-qutrit vectors. If a row is zero it can be given an arbitrary normalized vector; the formulas remain valid.

For a normalized one-qutrit vector a, the squared moduli of its eight nonidentity Pauli expectations occur in four pairs of opposite nonzero labels. Denote the four values by x_i>=0. Orthogonality of Paulis gives sum_i x_i=1. Similarly define y for b. In the two-copy formula for a alone, the reduced density in the difference coordinate has Weyl expectations |<a|W|a>|^2 (choose the symmetric Weyl convention; opposite labels are adjoints, and a common invertible label scaling is immaterial). Thus its squared Hilbert-Schmidt norm is (1+2||x||^2)/3. For a and b the inner product of their reduced difference densities is (1+2 x dot y)/3. This follows directly by Pauli orthogonality. Equivalently these densities are the Gram matrices of the two-copy coefficient matrices, up to a common transpose; compressing the even difference subspace does not change the trace products.

The compressed two-qutrit matrix splits into two blocks. The zero and within-line difference columns occupy center rows u=0,1; their Gram matrix is A^2 times the one-qutrit Gram for a plus B^2 times that for b, since the center row sets are disjoint. The three cross-line difference columns occupy only the remaining center row u=2. This block is sqrt(2AB) times the one-qutrit two-input center/difference transform of a tensor b, up to a permutation of signed difference coordinates. The reduced center density for the latter normalized product has Weyl expectation the product of those for a,b, by the same coordinate identity; its purity is (1+2 x dot y)/3. The two blocks have disjoint center and column sets. Combining their purities proves the exact formula
    S/9 = (A^4+B^4)/3 + 2 A^2 B^2
           +(2/3)(A^4 ||x||^2+B^4 ||y||^2)+4 A^2 B^2 x dot y.

## 4. A one-qutrit restriction on its four Pauli weights

For any partition of the four weights into a,b (two chosen weights) and c,d (the other two), a normalized pure one-qutrit obeys
    sqrt(c d) <= sqrt(3(a+b))+(a+b).
To prove this, use a Clifford sending the first two projective Pauli directions to Z and X (distinct directions form a symplectic basis after signs). Write the three coordinate probabilities as p_j, q=sum p_j omega^j, omega a primitive cube root. Set v_j=psi_(j+1) conjugate(psi_j), f_k=sum_j v_j omega^(kj), with cyclic indices. Then a=|q|^2, b=|f_0|^2, c=|f_1|^2,d=|f_2|^2 (irrelevant order/conjugation). Fourier inversion gives 3 sum_j |v_j|^2 omega^j as the cyclic sum of f_k conjugate(f_(k-1)). Consequently
    sqrt(cd) <= sqrt(b)(sqrt(c)+sqrt(d)) + 3 |sum_j p_j p_(j+1) omega^j|.
Since p_j=(1+q omega^(-j)+conjugate(q) omega^j)/3, multiplication and character orthogonality give
    3 sum_j p_j p_(j+1) omega^j = (1+omega^(-1))q+omega conjugate(q)^2.
Its absolute value is <=sqrt(a)+a. Cauchy gives sqrt(a)+sqrt(b)(sqrt(c)+sqrt(d)) <=sqrt((a+b)(1+2(c+d)))<=sqrt(3(a+b)), proving the restriction. No assumption of flatness is used.

## 5. Contradiction at S<=189/100

Set q=AB, t=A^2+B^2=1-2q, U=A^2 x, V=B^2 y, W=U+V, h_i=W_i-t/4. The formula in Section 3 becomes
    S/9 = t^2/2 + 4q^2/3 + (2/3)sum h_i^2 + (8/3)sum U_i V_i.
Here q<=1/4, sum h_i=0. The base function is minimized at q=1/4 on this interval, value 5/24, and satisfies
    t^2/2+4q^2/3 >= 5/24 + (1/3)(1/4-q)
by expanding around 1/4 (the remainder is (10/3)(q-1/4)^2).

Suppose S<=189/100. Then S/9<=21/100=5/24+delta, delta=1/600. All remaining terms are nonnegative, so q>=49/200. Hence |A-1/2|^2=1/4-q<=1/200<1/196, giving 3/7<A,B<4/7, and 1/2<=t<=51/100.

The budget also gives sum h_i^2<=1/400. Since the h_i sum to zero, each |h_i|<=sqrt(3)/40<7/160. Therefore
    13/160 <= W_i <=137/800
for every i.

Put m_i=min(U_i,V_i), M=sum m_i. The maximum in each pair is >=W_i/2>=13/320>1/25, so sum U_i V_i>=M/25. The overlap budget gives sum U_i V_i<=3delta/8=1/1600, thus M<=1/64. Improve this using both budgets together:
    delta >= (2/3)sum h_i^2 + (8/3)sum m_i(W_i-m_i)
          >= (8/3)[t M/4 - sum m_i^2 - sum (m_i-M/4)^2]
          >= M/3 -(14/3)M^2.
The middle step completes the square in h_i, using sum h_i=0; the last uses t>=1/2 and sum m_i^2<=M^2. Inserting M<=1/64 yields delta>=25M/96, hence M<=4/625. Inserting that gives delta>=569M/1875 and M<=1875/(600*569)<1/180.

Each coordinate has a unique dominant side U or V: a tie would give m_i=W_i/2>=13/320>M. If U dominates at at most one coordinate, its total mass is <=137/800+M<9/49<A^2, contradiction. The same holds for V. There are four coordinates, so each dominates exactly two.

For x, the sum s of its two nondominant weights is <=M/A^2<49/1620<1/32. Each of its two dominant weights is >=(13/160-M)/A^2>(13/160-1/180)/(16/49)>2/9. Calling these c,d, their sum is >31/32, so cd >= (2/9)(c+d-2/9)>4/25 (use (c-2/9)(d-2/9)>=0). Thus sqrt(cd)>2/5. But Section 4 gives sqrt(cd)<=sqrt(3s)+s<1/3+1/32<2/5, a contradiction.

This proves S>189/100 for the parallel-row type. Together with the exact noncollinear-complement certificate it proves the theorem for every support of size <=6 in any stabilizer basis. In particular any state that reaches or beats 17/9 must have at least seven nonzero coordinates in every stabilizer basis. The complete flat equality orbit meets this requirement; no claim is made for supports of size seven or eight, or fully nonflat states.
