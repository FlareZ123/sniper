# Rank-two defining-characteristic Jordan types via projective polynomial evaluation

**Follow-up:** [exceptional rank-two convolution proof](exceptional-rank-two-jordan-agent74.md) resolves both exceptional odd-characteristic rank A² cases left open below; the combined notes determine every rank-two Jordan type in every field.
Agent 74, 2026-12-06. Author-level companion to the full-bipartite dual-polar modular frontier; rank two is an extension below the original P7.13 range. No claimed new verified original or novelty determination.

## The formulas

Let q=p^f, D=2, E the family parameter (q for symplectic/parabolic, q² for elliptic, r for even-ambient Hermitian, rq for odd-ambient Hermitian with q=r² and r=p^e). Write N=(1+E)(1+Eq). For a digit-cap vector c=(c_0,...,c_{f-1}), let W(c)={sum p^t w_t : 0<=w_t<=c_t}; let j_t denote base-p digits padded to length f. For W containing 0 with maximum m<=2(q-1), set

    rho(0)=0; rho(w)=1+((w-1) mod (q-1)) for w>0,
    d_q(W)=|rho(W)|+1_{m>q-1 and m-(q-1) in W}.

The rank a of the full bipartite adjacency A in characteristic p is exactly:

* symplectic, p=2: a=2+2*3^f;
* symplectic, p odd: a=2 sum_{j=0}^{q-1} d_q(W((2j_t)_t));
* parabolic, any p: a=2+2*[p(p+1)/2]^f;
* elliptic, any p: a=2 sum_{j,k=0}^{q-1} d_q(W((j_t+k_t)_t));
* even-ambient Hermitian, q=r², r=p^e: a=2+2*[p(p+1)(2p+1)/6]^e;
* odd-ambient Hermitian, q=r²: a=2 sum_{0<=j<r,0<=k<q} d_q(W((j_{t mod e}+k_t)_{t=0}^{2e-1})).

In particular for odd prime q=p the symplectic rank simplifies to (p+1)(3p-1)/2.

Let b=rank A². The preceding general frontier establishes b=3 in symplectic characteristic two, parabolic all characteristics and even-ambient Hermitian all characteristics; the exceptional characteristic-two count gives b=1+6^f for elliptic and b=1+18^e for odd-ambient Hermitian. **New odd symplectic result:** for every odd p,

    b=1+[(p²+1)/2]^f.

All these cases consequently have complete Jordan multiplicities
    m_1=N-2a+b, m_2=a-2b+2, m_3=b-3, m_4=0, m_5=1.
This follows from ranks N,a,b,2,1,0 of successive powers. In the remaining two odd-characteristic exceptional families only b is unresolved, but a is exact.

## 1. Reduce adjacency rank to restrictions to lines

Use the partial-form chart of the preceding frontier proofs. The bipartition is layer one versus layers zero and two. Thus rank A is twice rank of the rectangular block M whose rows correspond to layer-one restrictions and columns to the base vertex (all ones) and top forms. This holds in every characteristic. Extending scalars to the defining finite field preserves matrix rank. A row is the indicator that the restriction to a particular projective line equals specified line data.

For each line, replace its basis of indicator functions by the basis of powers of the line data (exponents 0,...,s-1 for a scalar in F_s). For multiple independent scalar data, take products of powers. The change of basis is invertible: reduced polynomials (each exponent < field size) uniquely represent functions on the Cartesian product. The base-column entry of a power row is the sum of that function over all possible line data, zero except when each exponent is maximal, where it is (-1)^(number of data scalars). We compute the top-column rank first.

### Projective evaluation lemma

Fix a homogeneous total parameter degree m<=2(q-1). Suppose a polynomial in top variables and projective-line coordinates x,y has expansion sum_{w in W} x^(m-w)y^w P_w(top), where the nonzero P_w have disjoint monomial supports in a reduced top-variable basis. The rank as the line varies over (1,t) for t in F_q and (0,1) equals d_q(W). Indeed the P_w are independent; on affine t, t^w reduces to t^rho(w) (including t=0), and distinct reduced monomials form an independent family. Infinity is zero except at w=m, where it is one. Hence infinity adds exactly one if and only if the top-degree affine column duplicates another column, namely when m>q-1 and m-(q-1) belongs to W. When m=0 there is one constant coordinate. In our applications W contains 0 and m. The supports for different power-degree labels in the top variables are also disjoint, so ranks add.

## 2. Compute the top-variable spans

For symplectic q odd, a top form is a symmetric two-by-two matrix with free entries A,B,C. A line restriction is Ax²+2Bxy+Cy². The j-th power factors by Frobenius into digit powers j_t<p. Each digit factor has all multinomial coefficients nonzero (j_t! and constituent factorials invertible). In each digit the y weight takes every integer 0,...,2j_t. Each top-variable monomial has a unique digit assignment and a unique weight, and the exponents on A,B,C are <=q-1. Thus disjoint supports, homogeneous degree label j, and W((2j_t)_t) give the asserted sum. At prime q, d_q(W)=min(2j+1,q+1), giving the closed prime-field value.

In characteristic two, the cross term vanishes: the same calculation with (x²,y²) as projective coordinates (squaring bijective) gives rank product_t(j_t+1) for each j; the sum is 3^f.

For both quadratic families, restriction to a line is determined exactly by the anisotropic-coordinate map C on that line; the diagonal form value is forced by the quadratic norm. The off-diagonal top parameter is free and does not change any line restriction. A parabolic top chart has one free scalar linear form xU+yV; for its j-th power the digit ranges are 0,...,j_t, degree <=q-1, giving rank product_t(j_t+1), sum [p(p+1)/2]^f. An elliptic top chart has two independent scalar linear forms: product of powers j,k has digit ranges 0,...,j_t+k_t, with nonzero reduced coefficient monomials and disjoint supports by the two separate degrees. This gives the elliptic sum.

For Hermitian types use q=r² and conjugation z -> z^r. If there is a one-dimensional anisotropic part with scalar coordinate map C, correct the partial form by adding kappa C C* where kappa+kappa^r=1. The trace map F_q -> F_r is surjective, so kappa exists including characteristic two. The corrected form is skew-Hermitian; multiplying by a nonzero trace-zero scalar's inverse makes it Hermitian. Correction and scaling commute with restriction. Thus the independent top data are a Hermitian matrix H and, in the odd-ambient family, C (an arbitrary scalar linear form over F_q). The independent line data are H(u,u) in F_r and, when present, C(u) in F_q. The four Hermitian entries are A,B in F_r on the diagonal and Z,Z^r off diagonal. Reduced monomials in A,B,Z,Z^r with each exponent <r are independent because the two Z exponents combine uniquely to one exponent <q. H(u,u) has four x,y weights with y exponents 0,1,r,r+1. For the digit j_t of its power j<r, the attainable y weights are a+rb, 0<=a,b<=j_t: among j_t factors each of the two bit choices in {0,1}² is independent, so every pair of counts occurs; all multinomials nonzero. Therefore the weight caps in the 2e base-p digits are j_t repeated twice. In the even-ambient case the weights are <=q-1 and distinct by digit assignment; their count is product_t(j_t+1)². Sum gives [p(p+1)(2p+1)/6]^e. In the odd-ambient case multiply by the k-th power of the independent C(u): add k_t to each cap. The separate degree labels and reduced supports remain independent. Apply the projective evaluation lemma.

## 3. Account for the base column

Only the highest power-degree label (every scalar exponent maximal) has nonzero base-column value, a constant sign independent of the line. In the odd symplectic, elliptic and odd-ambient Hermitian cases that label has all digit caps 2(p-1), hence W=0,...,2(q-1) and the projective rank is q+1, the full number of lines. No relation among those rows; the base column cannot increase rank. All other labels have zero base entry and independent top-degree subspaces.

In the even symplectic, parabolic and even-ambient Hermitian cases the highest label has precisely the effective monomial weights 0,...,q-1 (symplectic after replacing t by t²). The rank there is q. The sum of its q+1 line rows vanishes on top forms: for each projective monomial the affine sum of t^w is zero except w=q-1, whose sum -1 cancels its infinity value +1. But the sum of base entries is a nonzero sign times q+1=1 in the field. Thus the base column increases rank by one. This proves all formulas for a.

## 4. Odd symplectic rank of A²: the harmonic kernel

On the top layer write Y=(A,B,C) in F_q³. Two top forms have a common lower line precisely when the difference symmetric binary form is isotropic on that line. The line count modulo p is 1+chi(B²-AC), including the determinant-zero case: rank-one difference has one isotropic line, zero difference has q+1=1; split nonsingular has two; anisotropic nonsingular has none. Here chi(0)=0 and chi(z)=z^((q-1)/2). Other layer pairs follow the already-proved modular valley formula. Therefore A²=T B_2 T^T+K supported on the top-top block for K, where T is the layer-indicator matrix,
    B_2=[[0,0,1],[0,1,0],[1,0,1]],
    K(Y,Y')=Q(Y-Y')^((q-1)/2), Q(A,B,C)=B²-AC.

We first compute rank K. For q=p put h=(p-1)/2. The coefficient matrix of Q(X-Y)^h in the two reduced monomial bases has rank equal to the evaluation kernel, since all exponents <=p-1 and evaluation on F_p³ is invertible. It splits by complementary homogeneous degrees k,2h-k. Its k-th component has rank equal to the span of k-th derivatives of Q^h (Taylor factorials invertible). Over the algebraic closure, a change of variables puts the nondegenerate Q into X_1²+X_2²+X_3². With Laplacian Delta, Delta Q^h=2h(2h+1)Q^(h-1)=0 in characteristic p. Hence the degree-k derivative map annihilates the multiples of Delta; for 0<=k<=h the upper bound is dim homogeneous degree k in three variables minus degree k-2, namely 2k+1.

For the matching lower bound, take isotropic directions v, v dot v=0. The directional derivative (v dot partial)^k Q^h equals 2^k h(h-1)...(h-k+1) Q^(h-k)(v dot X)^k, with nonzero scalar for k<=h. The span of the latter powers of linear forms has dimension 2k+1: parametrize the smooth projective isotropic conic by (s²,st,t²) after invertible linear change. The coefficient expansion in s,t has one nonzero independent vector for each binary degree weight 0,...,2k, by nonvanishing multinomial coefficients and disjoint X-monomial support. Over the infinite algebraic closure all these coefficient vectors are in the evaluation span. Multiplication by Q^(h-k) is injective. This attains 2k+1. By transposition the complementary components have the same ranks, so rank K=(p²+1)/2.

For q=p^f, write Q^( (q-1)/2 )=product_{t=0}^{f-1}(Q^h)^(p^t). Every individual monomial exponent in each variable on either side is <=p-1 before raising to p^t. Thus the coefficient matrix is a Kronecker product of the prime coefficient matrices up to independent row/column permutations by unique digit expansions. All field evaluation matrices remain invertible (exponents <q). Rank K=R=[(p²+1)/2]^f.

The constant top vector belongs to image K: a highest-order derivative of the nonzero homogeneous Q^((q-1)/2) is understood as a divided derivative, namely a coefficient of a translated polynomial; choose a nonzero monomial of degree q-1 and take its translation coefficient. The coefficient belongs to the translation span by invertible evaluation in translation parameters and is a nonzero constant. Also any solution K u=1 has sum u=0, since the highest homogeneous component of the sum of translated polynomials is Q^((q-1)/2) sum u, and the RHS is constant. These identities are over F_q and use reduced polynomial uniqueness.

For clarity, order the even layers as base, then top. Their A² block is [[0,1^T],[1,J+K]], where J=11^T. Its kernel consists of pairs (c,x) with 1^T x=0 and Kx=-c*1. As 1 is in image K, every c is permitted; all solutions automatically have sum zero (for RHS constant, by the same leading-degree comparison). Thus the kernel dimension is dim ker K+1, and rank of this (1+q³)-square block is R. The odd layer contributes the all-ones matrix of rank one. Therefore b=R+1 exactly.

## 5. Checks and status

ranktwo74.py checks 16 literal finite-field graphs over prime and extension fields, including the 6832-vertex odd Hermitian rank-two chart for the adjacency rank. It checks all predicted second-power ranks when N<=1200, and the full predicted Jordan multiplicity totals in every resolved case. It also checks the homogeneous catalecticant ranks for ten odd primes 3 through 31. These are diagnostics, not the proof. The all-field proof above uses multinomial expansion, finite-field polynomial interpolation and elementary harmonic derivatives; no new Lean formalization is claimed. Odd-characteristic elliptic and odd-ambient Hermitian b, and general higher-rank lower powers, are the next gaps.
