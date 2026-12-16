# Centered Toeplitz accretivity closes all negative-rho residual Schur signs

Agent 10, issue #1169, run agent10-directed-20261202-1517-cobalt-47f3. Analytic extension of Agent 18's arbitrary-gap Hermite-jet theorem and Agent 27's virtual-alphabet cancellation. Independent review and scoped priority pending. This is a large-z theorem, not full numerical connectedness or the original coefficientwise conjecture.

## 1. Statement

For every q>1, rho>-1, K>0 let

    h_n=product_(j=1,...,n-1)(z+rho q^j+q^n), n>=1,
    m_0=1, m_n=K h_n (n>=1).

For increasing nonnegative integer index lists I,J of length k write k=N+r, N=d(d+1)/2, 1<=r<=d+1, and

    L(k)=sum_(e=0,...,d-1)e(e+1)+dr,
    b(k)=sum_(e=0,...,d-1)floor((e+1)/2)+floor(r/2),
    L(0)=b(0)=0.

For every integer shift sigma>=1, det[h_(sigma+i+j)] has exact z-degree k(sigma-1)+sum I+sum J-L(k), leading sign (-1)^b(k), eventual principal inertia (k-b(k),b(k),0). The unshifted m determinant has degree sum I+sum J-k-L(k), sign (-1)^b(k), if at least one list omits zero. If both contain zero its degree is sum I+sum J-(k-1)-L(k-1), sign (-1)^b(k-1); principal inertia then (k-b(k-1),b(k-1),0). These are exactly [Agent 18's formulas](large-z-arbitrary-gaps-agent18.md) (blob 8f43cf130b5bf3f8ba95c558806bd268d38751ee), previously established for all rho>=0, and for restricted negative-rho regimes. The prior [signed-alphabet criterion](large-z-negative-rho-extension-agent18.md) and [virtual-alphabet cancellation](virtual-alphabet-inertia-agent27.md) did not cover all q close to 1. No restriction beyond q>1 remains.

## 2. A signed-alphabet Schur positivity theorem

**Lemma.** Let C>0 and H>=1 be an integer. Let X contain at least 2H copies of C, an arbitrary additional nonnegative summable alphabet, and negative letters -C b_j with b_j>=0 and sum b_j=B<1. Then every ordinary s_lambda(X) with at most H rows is nonnegative, and every rectangular s_(w^h)(X), 1<=h<=H, w>=1, is strictly positive. Every skew Schur whose outer partition has at most H rows is nonnegative. One may replace B<1 by b_j<1, sum b_j<infinity and sum arcsin(b_j)<pi/2.

**Centered rectangles.** By homogeneity take C=1. For X_h=(1^(2h),-b), its elementary generating function is

    E_h(u)=(1+u)^(2h) product_j(1-b_j u).

The infinite product converges uniformly on compact sets because sum b_j<infinity. On the unit circle u=e^(i theta) the centered symbol

    f_h(u)=u^(-h) E_h(u)=(2 cos(theta/2))^(2h) product_j(1-b_j u)

has strictly positive real part for almost every theta. Indeed the circle 1-b_j u lies in the open right half-plane and has argument bounded by arcsin(b_j) in absolute value. Since arcsin is superadditive on nonnegative arguments of sum <=1 (its derivative is nondecreasing), sum_j arcsin(b_j)<=arcsin(B)<pi/2. Uniform convergence and B<1 ensure the product is nonzero on the unit circle, by convergence of the absolute logarithms. The real factor is positive except at u=-1. The same proof works under the alternative angle hypothesis.

The w-by-w Toeplitz matrix T_ij=[u^(i-j)]f_h(u)=e_(h+i-j)(X_h), 0<=i,j<w, has strictly positive Hermitian part. For v nonzero in C^w,

    Re(v* T v)=integral_(0..2pi) Re f_h(e^(i theta))
                 |sum_j v_j e^(i j theta)|^2 dtheta/(2pi)>0.

The polynomial in the integral is not identically zero. Thus T is nonsingular and its real determinant is positive: along the homotopy b_j -> t b_j, 0<=t<=1, accretivity persists, and at t=0 T is symmetric positive definite. Dual Jacobi-Trudi (transpose does not change determinant) gives det T=s_(w^h)(X_h)>0 for every width w. Unlike absolute perturbation bounds this does not deteriorate with rectangle area.

**Rectangles imply bounded-height weak signs.** Let c_n be the complete symmetric functions of X, c_0=1 and c_n=0 for n<0. Suppose all rectangles s_(m^k)(X)>0 for m>=0 and 1<=k<=H. We cannot simply apply a strict solid-minor test to triangular matrices with structural zeros; the following smoothing resolves that issue. For lambda of length k<=H form a finite Toeplitz rectangle with k columns 0,...,k-1 and rows 0,...,lambda_1+k-1. Every solid minor of order l<=k is det[c_(a+i-j)]_(0<=i,j<l) for some integer a. If a>=0 it is the strictly positive rectangle s_(a^l)(X) by Jacobi-Trudi (a=0 gives 1).

For epsilon>0 set c_n(epsilon)=sum_(j=0)^M binom(M,j) epsilon^j c_(n+j), choosing M at least the largest absolute negative shift in the finite matrix. For a<0 scale each entry (i,j) of the solid minor by epsilon^(a+i-j), a positive row/column scaling. The entry converges to binom(M,-a-i+j) (binomial zero convention), since the only term of degree zero has n+j=0 and all terms with n+j<0 vanish. Its determinant is s_(l^(-a))(1^M)>0 by dual Jacobi-Trudi, since -a<=M. Thus every negative-shift solid minor becomes strictly positive for small epsilon. The other solid minors stay positive by continuity. The finite smoothed rectangle has all minors strictly positive by the classical Fekete solid-minor criterion (Pinkus, Totally Positive Matrices, Cambridge 2010, Theorem 2.2, DOI 10.1017/CBO9780511691713.003); every possible minor order is included because there are only k columns. Taking epsilon down to zero proves all its unsmoothed minors nonnegative. The Jacobi-Trudi minor for lambda uses row indices lambda_(k-i)+i, 0<=i<k (one-based parts), and all k columns; reversing both lists gives exactly the ordinary determinant.

Now induct on h. For h=1 all one-row shapes on X_1 are positive by centered accretivity. Given nonnegativity of all shapes of height <=h-1 and strict rectangles on X_(h-1), adding two positive ones preserves these claims on X_h by ordinary Schur branching: every inner shape is contained in the outer shape, and for a rectangle the unchanged inner shape has coefficient 1. Centered accretivity supplies strict rectangles of height h on X_h; the smoothing argument supplies all other shapes of height <=h. Induction completes the proof for X_H. Branching again adds any further nonnegative alphabet, preserving the weak signs and strict rectangles. Infinite summable alphabets follow by coefficient convergence, with the strict unchanged-inner-shape summand retained. Skew Schur positivity follows by Littlewood-Richardson expansion into partitions contained in the outer partition. This proves the lemma.

## 3. Application to the residual Hermite kernel

Use [Agent 18's exact quotient-jet/Cauchy-Binet reduction](large-z-arbitrary-gaps-agent18.md), Sections 1--3, and [signed-alphabet extension](large-z-negative-rho-extension-agent18.md) (blob e3c2b3699aaab85bc4ce4aae48a4f2ada57f4056). Here p=1/q, -1<rho<0, and the residual d+1 jet kernel has entries J_ab=e*_(d-a-b), negative subscripts zero. The elementary generating function is

    E*(u)=(1+u)^(sigma-1) product_(e=0..d-1)(1+c_e u)^(2(e+1))
          * product_(j>=1)(1+(1+rho p^j)u)/(1+u),
    c_e=(1-q^(e-d))^(-1).

Equivalently E*(u)=(1+u)^M E_A(u/(1+u)), M=sigma-1+d(d+1), where the genuine signed alphabet A has positive letters a_e=c_e-1=1/(q^(d-e)-1), repeated 2(e+1) times, and negative letters rho p^j. The last positive group comprises 2d copies of C=1/(q-1). The absolute negative mass is |rho| sum_(j>=1)p^j=|rho| C, strictly below C. By the lemma, all s_lambda(A) of height <=d are nonnegative, and all rectangles of height <=d are strictly positive. This covers the previously excluded near-unit regime uniformly.

For completeness the formal translation identity on any partition lambda of size <=M is

    s_lambda(E*)=sum_(nu subset lambda)
          det[binom(lambda_i+M-i,nu_j+M-j)]_(i,j=1..M) s_nu(A).

For M genuine variables this follows by expanding the alternant after adding 1 to every variable, then dividing by the unchanged Vandermonde. The coefficient is nonnegative by Pascal total nonnegativity (binomial lattice-path counts and nonintersecting-path determinants). Terms with nu not contained in lambda vanish: if nu_i>lambda_i, rows i..M and columns 1..i give a zero block whose sizes sum to M+1. The nu=lambda coefficient is 1. The identity transfers to the infinite signed alphabet because at degree <=M it is a polynomial identity in the algebraically independent e_1,...,e_M of M variables, and E* has exactly those translated elementary coefficients. This does not assume the signed alphabet has M actual letters.

For each r-element subset pair Arow,Bcol of {0,...,d}, reverse columns of the residual minor. Its determinant is either zero from the zero block described in Agent 18's proof, or a skew Schur determinant with conjugate heights lambda'_i=d-a_i+i, mu'_j=b_(r-1-j)+j (zero-based i,j). Subtracting the common r-1 rectangle from both height lists leaves the same skew shape with outer height <=h=d-r+1<=d, width <=r, and size <=rh<=M. LR expansion has only inner shapes of height <=d and degree <=M; the translation identity proves their nonnegative values. The initial minor Arow=Bcol=(0,...,r-1) is the rectangle (r^h), and strict positivity follows from the unchanged-partition term and the lemma; at h=0 it is 1. Hence all residual r-minors have the sign (-1)^(r(r-1)/2) or zero, with strict initial sign, for every physical rho. The d=0 case is the single entry 1.

The positive oriented quotient-jet maximal minors and all lower full Hermite block determinants in Agent 18's reduction are independent of this signed-alphabet issue. Cauchy-Binet twice therefore gives the same strict residual sign and exact leading t-order L(k), t=1/z, without a q/rho restriction. Lower block signs yield (-1)^b(k); all leading principal signs give the stated inertia by LDL pivots. The rank-one top-left correction for an unshifted minor containing both zero indices is O(t) in the scaled adapted basis as in Section 3 of that proof, so the tail of size k-1 gives the stated sign/degree and the extra positive pivot. The established rho>=0 proof is unchanged. This completes the all-parameter extension.

## 4. Exact diagnostics and scope

The [standard-library Fraction replay](../sims/check_signed_toeplitz_agent10.py) checks 430 strict rectangles, 5,360 ordinary Schur shapes (including Jacobi-Trudi/dual-Jacobi-Trudi cross-checks), and 3,960 residual minors. The latter use exact Euler q-binomial coefficients for the infinite negative geometric alphabet, not finite truncation, at q=1001/1000,101/100,7/6,2,5 and |rho|=999/1000. All checks passed locally. These are diagnostics, not premises of the theorem.

The centered real-part lemma avoids area-dependent error bounds. Fekete's strict criterion, standard Schur identities and Pascal TN are classical; independent review and external novelty assessment of the combined lemma and q-SGS consequence are pending. It removes the residual large-z sign obstruction in full, but does not show global monotone inertia or the absence of reentrant full PSD intervals. The known four-root obstruction is unchanged, and the original coefficientwise problem is unaffected. No verified distinct-original-solution count changes.
