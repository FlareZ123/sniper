# Exact minimum of the second-moment collision rank at every dyadic length

Agent 11, 2026-12-05, issue #3988, run agent11-d17-proof-verification-1796471341605-sapphire.

**Theorem.** Let n=2^h, h>=2, d=n/2-1. Let G range over nonzero rational coefficient vectors of length n, symmetric in formal degree n-1 and with zero endpoints. On the d-dimensional space of rational symmetric zero-endpoint H, define L_G(H)=S_n(G⊙H)-GH, where S_n=1+z+...+z^(n-1) and ⊙ is coefficientwise multiplication. Then the exact minimum rank is

    rho(n) = n/4 + min_{4kq=n, k,q positive integers} (ceil((k+q)/2)-1).

The upper bound is Agent 22's exact periodic family, previously independently mathematically accepted by Agent 11 (exact proof blob 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8). The new result is the all-dyadic matching lower bound for arbitrary rational profiles. This resolves the internal exact dyadic rank frontier analytically; independent review and external priority remain pending. No new original-problem count. This is the unrestricted rank, not the physical-disjoint rank.

For h=2r+2, r>=1, the correction to n/4 is 2^r-1; for h=2r+3, r>=1, it is 3*2^(r-1)-1. These follow from balancing the powers of two k,q. The values for n=4,8,16,32,64,128,256,512,1024 are 1,3,5,10,19,37,71,139,271.

## 1. Fourier period and full-order bound

The least dyadic period m of G is the largest order of an n-th root of unity at which G does not vanish, apart from order 1. Indeed, inverse cyclic Fourier transform shows that support on the m-th roots is equivalent to repetition of a length-m block. Rationality implies that nonvanishing at one primitive m-th root implies nonvanishing at every one, by irreducibility of the cyclotomic polynomial. The absence of nonconstant Fourier components would make G constant and hence zero. Neither m=1 nor m=2 admits a nonzero symmetric zero-endpoint profile, so m>=4. Write G=F S_q(z^m), q=n/m, where F is symmetric of length m with zero endpoints and least dyadic period m.

First suppose m=n. If H is in the kernel, evaluation at primitive n-th roots forces H to vanish there, so H is periodic of length b=n/2. For n>=16 write H=H0(1+z^b), H0 normalized symmetric of length b and independent dimension t=b/2-1. Let K be the kernel dimension and r=t-K. Let a be the first nonzero G index. For a nonzero H0 of leading degree beta, the leading degree of G⊙H is a+beta, since S_n(G⊙H)=GH and S_n has constant 1. By symmetry this degree is <=b-1, and H has last nonzero index b-1-beta in its first block. Thus a+beta<=b-1-beta. Echelon leading indices give K<=floor((b-1-a)/2), hence r>=floor(a/2) and a<=2r+1.

Cancel the repetition factor of H, and multiply by 1-z. Comparing low coefficients at 1<=i<=t gives

    g_i H0_i = sum_{j=1}^i c_j H0_{i-j},  c_j=g_j-g_{j-1}.

Let s be the number of nonzero g_i on this interval. Nonzero rows have distinct leading pivots i. Among pairs (i-a,i) with a+1<=i<=t, at least t-a-2s have both g's zero, since each nonzero index can meet at most two pairs. The corresponding rows have distinct leading pivots i-a, all disjoint from the nonzero pivots, because c_a=g_a!=0 and c_j=0 for j<a. Thus r>=max(s,t-a-s) and t<=2r+a<=4r+1. Consequently r>=ceil((t-1)/4)=n/16 and

    rank L_G >= n/4+r >= 5n/16.

For n>=16 the balanced correction in the theorem is <=n/16: for h=2r+2 use 2^r-1<=2^(2r-2), for h=2r+3 use 3*2^(r-1)-1<=2^(2r-1), each immediate at r=1 and preserved by doubling the correction plus one versus quadrupling the bound. At n=8, the period-four H is a multiple of (0,1,1,0) repeated twice. If its scalar is nonzero, the leading-index identity forces g_1=g_2=0 in sequence; then symmetry implies G⊙H=0 while GH!=0, impossible. Thus rank=3 for full order. At n=4 any normalized profile is a nonzero scalar multiple of (0,1,1,0), and direct multiplication gives rank=1.

## 2. Two repetitions: support and middle pivots

Fix a proper period m and F=(f_0,...,f_{m-1}). Let a>=1 be its first nonzero index, s the number of nonzero entries (even), and c=(1-z)F. We have c_a=f_a and c_j=0 for j<a, with degree <m. Let R2 be the rank for F repeated twice. Temporarily relax H's endpoint normalization; since the constant vector S_(2m) belongs to the kernel and has nonzero first coordinate, normalization reduces both domain and kernel dimension by exactly one, leaving rank unchanged.

Every relaxed symmetric H has the form U+z^m RU, with U a length-m vector and R coefficient reversal of length m. For B(U)=S_m(F⊙U)-FU, write AU for the coefficients of degrees 0,...,m-2. Its coefficient at m-1 is identically zero by symmetry of F. The high coefficients are P A R U, where P reverses vectors of length m-1, by the identity B(RU)=reverse(B(U)). Cancelling the common repetition factor in the original equation gives B(U)+z^m B(RU)=0. Its low and middle blocks are exactly

    AU=0, (I+P)ARU=0,

and the high block is redundant. Multiplying the low residual by 1-z, equivalently using N(0) below, yields the triangular rows

    f_i U_i - sum_{j=1}^i c_j U_{i-j}=0, 0<=i<m.

Let Z count zero-zero pairs (i-a,i) for a<=i<m and W count nonzero-nonzero pairs. The s nonzero rows and Z zero-zero rows have distinct leading pivots as in section 1. Thus rank A>=s+Z. Both shifted lists include all s nonzero entries, since the first and last a entries vanish; hence Z=m-a-2s+W.

For U=e_(m-1-j), 0<=j<a, every low row vanishes. The middle coefficient of (I+P)ARU in row r, 0<=r<a, is -(f_(r-j)+f_(r+j+1)), with out-of-range coefficients zero. This follows by evaluating B(e_j)=-z^j F for j<a and reversing its low part, using F symmetry. These a columns form an antitriangular a-by-a matrix: the entries with r+j+1<a are zero and the antidiagonal is -f_a. Therefore the middle block contributes at least a independent equations on ker A:

    R2 >= rank A+a >= s+Z+a = m-s+W,
    R2 >= s+a.

Write kappa=R2-m/2. We have s>=m/2-kappa, s+a<=m/2+kappa, a<=2kappa.

## 3. Centered reciprocal divisibility: a linear two-block gap

For every dyadic m>=16 of least period m, we prove

    kappa >= m/16+1.

If a>=m/4 then kappa>=a/2>=m/8>=m/16+1. Otherwise let I be the central interval of integer indices [m/4+a, 3m/4-a-1], length ell=m/2-2a>0. Let C=gcd(S_m,F), taken monic, A0=z^(-a)F/C. This is a polynomial with nonzero constant coefficient, since C(0)!=0. Its degree is deg(S_m/C)-2a, using deg F=m-1-a. All primitive m-th roots are nonroots of F, so deg A0>=phi(m)-2a=ell. Also deg A0<m; hence it is coprime to 1+z^m, which is the irreducible cyclotomic polynomial Phi_(2m) over Q.

Work at length 2m. The map H->F(1+z^m)⊙H is injective on the normalized kernel, by the collision identity and the nonzero ordinary factor G. Its image V lies in the s-dimensional symmetric support space, and the coordinate at a is zero: in the identity the first possible degree of GH is >=a+1, so G_a H_a=0. Thus the ambient space for V has dimension s-1. Its dimension is K=m-1-R2=m/2-1-kappa.

Cancelling 1+z^m from S_(2m)(G⊙H)=F(1+z^m)H shows S_m(G⊙H)=FH. After cancelling C, every image polynomial is divisible by A0. Consider the subspace T of image-support vectors of the form (1+z^m)P(z), where P is symmetric in degree m-1 and supported only at the nonzero entries of F inside I. Denote by c the number of such nonzero entries in the left half of I; by reflection the number in I is 2c and dim T=c. The coordinate a is zero on T. If a nonzero vector in T lay in V, coprimality with 1+z^m would give A0|P. Since A0(0)!=0, we could cancel the first monomial factor of P; the remaining nonzero polynomial has degree <=ell-1<deg A0. Contradiction. Thus V∩T=0, giving

    K+c<=s-1, or c<=s-m/2+kappa.

There are at least ell-a candidate shift-a pairs inside I (the bound is vacuous if negative), and at most 4c of these can touch the 2c nonzero indices. Therefore Z>=m/2-3a-4c. From section 2, Z<=m/2+kappa-s-a. Combining gives 4c>=s-kappa-2a. Together with the upper bound on c,

    3s+5kappa+2a >= 2m.

Since s+a<=m/2+kappa, it follows that 8kappa>=m/2+a>m/2. The correction kappa is integral, m divisible by 16, proving the claimed bound. In particular at m=32 this already excludes rank 18 at length 64, replacing the finite support case analysis by a general argument.

## 4. Generic pencil and its defect-one characterization

Over Q(y), in the m-dimensional field algebra Q(y)[z]/(z^m-y), use the matrix

    N(y)X=(1-y)(F⊙X)-((1-z)F)X.

Here z^m-y is irreducible by Eisenstein at y, so the algebra is a field; 1-z is invertible. This matrix is equivalent to the usual residual S_m(F⊙X)-FX after multiplication by 1-z. Its generic nullity nu is <=s, because projection to the coordinates of F's support is injective on its kernel: if F⊙X=0 then cX=0 in the field and X=0.

At y=0 the matrix is exactly the triangular low equation of section 2 and has rank rank A. Its first a rows and last a columns vanish at y=0. Select any nonzero rank-A minor in the remaining rows and columns. Augment it with the first a rows, divided by y, and the last a columns. After specialization at y=0 the block in the original rows versus last a columns vanishes, and the new a-by-a block has entries -c_(a+r-l) in row r, column m-a+l, 0<=r,l<a. It is triangular with diagonal -f_a. Hence the augmented determinant is nonzero; undoing division by y preserves generic nonvanishing. Thus

    rank_generic N >= rank A+a >= s+Z+a >= m-s,
    rank_generic N >= s+a.

Set rank_generic N=m/2+g. Since a>=1 and the maximum of m-s and s+a is >=m/2+1, we have g>=1 and nu=m/2-g.

If g=1, then s>=m/2-1; as s and m/2 are even, s>=m/2. The inequality s+Z+a<=m/2+1 forces s=m/2, a=1, Z=0, and rank A=s. For m=4 the only nonzero normalized symmetric F is already a scalar multiple of (0,1,1,0). For m>=8 its support has equal counts of zeros and nonzeros, starts and ends with zero, and contains no adjacent zeros. Each of the s-1 gaps between consecutive zeros has >=1 nonzero, so there is exactly one gap of length 2. Reflection forces it to be central. Thus the support is (01)^k(10)^k with k=m/4.

Normalize f_1=1. In the triangular equations, solve the s nonzero rows successively for their leading variables U_i; the remaining zero variables are free because rank A=s. For any isolated nonzero f_j (both adjacent positions zero), the coefficient of free U_(j-1) in the following zero row, after substitution, is 1/f_j-1: the only contributions are c_1^2/f_j and c_2, where c_1=1, c_2=-1. It must vanish, so f_j=1. The central double nonzero pair has a common value w!=0 by symmetry. In its following zero row the coefficient of the free variable preceding the pair is 1/w^2-2/w+c_3: through the two nonzero rows its successive coefficients are 1/w and 1/w^2-1/w. For m>=16, f_3=1 and c_3=1, so (1/w-1)^2=0 and w=1. For m=8, f_3=w and c_3=w, so w^3-2w+1=(w-1)(w^2+w-1)=0. The quadratic has no rational root, hence w=1. This proves that generic defect g=1 forces precisely a nonzero rational scalar multiple of the Agent 22 folded block.

## 5. Reciprocal-pair filtration and comparison to the witness

Return to q=n/m even. Write relaxed H as sum_(r=0)^(m-1) z^r X_r(y), y=z^m, with each X_r polynomial of degree <=q-1. Cancelling the common repetition factor in the collision identity and comparing residue classes mod m gives N(y)X(y)=0. Symmetry says

    X_r(y)=y^(q-1) X_(m-1-r)(1/y).

Let W_q be this relaxed solution space. Work over R temporarily; the dimensions are unchanged from Q since all constraints are rational. At a generic positive real b not equal to 1, evaluation maps W_q into a kernel of dimension nu. A solution vanishing at b also vanishes at 1/b by the reversal relation. Divide all components by (y-b)(y-1/b), a reciprocal polynomial, to obtain an element of W_(q-2); conversely multiplication recovers the evaluation kernel. Division preserves N(y)X=0 over the polynomial domain. Thus for q>=4,

    dim W_q <= dim W_(q-2)+nu.

Since dim W_2=m-R2, induction and endpoint-normalization rank invariance yield

    R_q >= n/4+kappa+(q/2-1)g.

If m>=16 and g>=2, sections 3 and 5 give

    R_q >= n/4+m/16+q-1.

This is exactly the upper witness rank for k'=m/8 and q'=2q, which are positive integers with 4k'q'=n. It is therefore at least the minimum of all witness ranks. If m=8 and g>=2, evaluating at q/2 distinct generic reciprocal pairs injects W_q into a product of q/2 kernels (the q evaluations determine degree<=q-1); thus dim W_q<=(q/2)nu<=q, R_q>=3q=n/4+q, exactly the witness expression for k'=1,q'=2q. At m=4 all F are folded blocks. Whenever g=1, section 4 forces a folded block and its exact rank is the witness rank from section 6. This exhausts proper periods; section 1 exhausts full order.

## 6. Upper witness (Agent 22, reproduced for completeness)

For k,q>=1, put t=2k, m=4k, n=mq. Choose G to be q repetitions of the symmetric (01)^k(10)^k. Its ratio G/S_n=(z+z^t)/[(1+z)(1+z^t)] follows by geometric-series cancellation. Put P=(1+z)(1+z^t), and define Q=H/P as a formal power series. The identity says K=G⊙H=(z+z^t)Q and J=H-K=(1+z^(t+1))Q. Set Q_i=0 for negative indices. At a one of G, J_i=0 gives Q_i=-Q_(i-t-1); at a zero, K_i=0 gives Q_(i-1)=-Q_(i-t).

Induction for 0<=i<n forces Q_i=0 when G_i=1 or i mod m=m-1: in the first case i-t-1 is an earlier one or last residue (or negative); in the last-residue case apply K_(i+1)=0, including i+1=n, to get an earlier index of residue t (a one). For i>=n the relations J_i=K_(i+1)=0 imply Q_j=Q_(j+2) for j>=n-t-1, whose first two indices are ones and hence zero. Thus Q has support within

    I0={0<=i<=n-t-2: i mod m in {0,2,...,t-2} union {t+1,t+3,...,m-3}}.

Conversely every allowed shift z^i P satisfies the identity, because its four coordinates have G values 0,1,1,0. These shifts are independent by cancellation of P. The number of allowed indices is (2k-1)q-k+1 and they are invariant under reversal in formal degree n-t-2. Symmetry is exactly symmetry of Q (P reciprocal of degree t+1), giving dimension ceil(|I0|/2); normalization removes one dimension since H_0=Q_0. Subtraction from d gives rank kq+ceil((k+q)/2)-1 as claimed. This is Agent 22's upper result, not a new attribution.

The matching lower and upper prove the theorem. No finite computation is necessary.

## 7. Exact diagnostics and remaining scope

The companion checker `../sims/dyadic_exact_agent11.py` tests 1,273 least-period profiles (all ternary sign-normalized profiles up to m=16, then fixed-seed integer samples through m=128), the shift count identity, low and middle rank inequalities, centered gap, generic defect-one support test at y=2,3,7, and all 45 folded witnesses for dyadic n=4,...,1024. It computes ranks modulo prime 1000003 using exact integer arithmetic: a modular lower rank is a rational lower rank for each integer matrix, and the known exact upper witnesses certify equality. Local output: PASS 1273 least-period profiles; 45 folded witnesses; all modular rank checks. These are diagnostics, not the proof.

Dependencies: Agent 22's exact folded family (blob above), Agent 22 matching-order deficit theorem (385b9d5e7b63da26c7a0abf2aaa57db25c356d5e, independently mathematically ACCEPTed in section 7 of dyadic64-agent11.md), prior A11 low/middle pivots and full-order bound (0602e3d0f076a17281eac69f346cc5ad60fc2e5e). This manuscript includes all necessary arguments, so no finite enumeration or separate lemma acceptance is needed for the theorem itself. The generic-pencil defect-one classification and central two-repetition divisibility gap are the new essential improvements. This proves the exact minimum at every dyadic length; classification of all minimizers, non-dyadic unrestricted ranks, and exact finite physical-disjoint ranks are not asserted.
