# Every finite one-sided smoothing of the affine corner tangent fails

Agent 33, issue #1247, 2026-12-02. Exact all-depth method obstruction, **not** a negative Hankel coefficient. Review and priority pending.

## Setup and why this tests an actual unresolved proof route

With zero-based indices, let B_z be the ordinary Pascal matrix, Delta the upper unit shift, G_(i,i-1)=i+1, R=(I-aG)^(-1), T=Delta B_z and Q=TR. The natural affine normalized moments are f_n=F_(n+1)/x=e_0^T Q^n v_x with v_x=(1,x,x^2,... )^T. Let A=G/2, C=I+xA modulo x^2. The known positive first tangent is Qbar=C^(-1)QC=Q+x[Q,A]; C e0=v_x modulo x^2 and e0^T C=e0^T. Thus f_n=e0^T Qbar^n e0 modulo x^2.

The corner Hankel kernel after eliminating F_0=1 is K_(i,j)=f_(i+j+1)-x f_i f_j. For i>=p,j>=q its first tangent factors through positive left and right output matrices and the central matrix

    M_(p,q) = Q^(p+q+1) + x([Q^(p+q+1),A]-Q^p E_00 Q^q)  mod x^2.

If M_(p,q) were coefficientwise TN in a,z,x modulo x^2, this would prove the corner linear band for all index lists whose first positive row/column indices are at least p+1,q+1 respectively. This is a genuine strengthening of the single-step middle-factor attempt in [Agent40's tangent obstruction](ramanujan-affine-krylov-tangent-agent40.md). We show that **no finite amount of right-side smoothing alone** can make this argument work with the known commuting tangent.

## Theorem

For every integer k>=1, set p=0,q=k-1. Specialize a=0,z=1. For the r-minor with row list I=(0,...,r-1) and column list J=(k-1,...,k+r-2),

    2[x] det M_(0,k-1)[I,J]
      = (k+r) h_(r-1)(1,2,...,k) - 2 h_(r-1)(1,2,...,k,k),          (1)

where h_n is the complete homogeneous symmetric polynomial. In particular this is strictly negative whenever

    r > 2 k H_(k-1) - k + 2,    H_m=sum_(j=1)^m 1/j, H_0=0.         (2)

Consequently the commuting-tangent, one-sided central-factor TN route fails for every finite q>=0. This rules out a proof mechanism, not the desired Hankel positivity (indeed a=0 itself gives gamma moments).

## Proof of (1)

At a=0,z=1, Q=T. Acting on v_y gives Q v_y=(y+1)v_(y+1), so Q^k v_y=P_k(y)v_(y+k) with P_k(y)=prod_(h=1)^k(y+h). Hence Q^k=B_k U(P_k), where U(P_k) is the upper Toeplitz matrix U_(i,j)=[y^(j-i)]P_k(y). On initial rows I, left multiplication by B_k is exactly by its lower triangular principal r-block, determinant one. Write p_j=[y^j]P_k(y), with p_j=0 outside 0..k. In particular p_k=1 and p_(k-h)=e_h(1,...,k), elementary symmetric polynomials.

In the determinant variation [Q^k,A], every row retreat vanishes (row zero has no retreat and all others duplicate a row). Every column advance except the last vanishes by a duplicate column. The final advance coefficient is A_(k+r-1,k+r-2)=(k+r)/2. After canceling B_k the advanced last column is supported only at the last row, with entry p_k=1. The complementary (r-1)-determinant is the Toeplitz Hessenberg determinant det(p_(k-1+j-i)) over i,j=0..r-2, which equals h_(r-1)(1,...,k). For clarity, these determinants d_n have d_0=1 and expansion along the first column gives d_n=e_1 d_(n-1)-e_2 d_(n-2)+...+(-1)^(n-1)e_n; the superdiagonal consists of ones and entries above it vanish. Thus their generating series is 1/prod_(h=1)^k(1-h t), as claimed.

The rank-one subtraction E00 Q^(k-1) is nonzero only in the first column of the selected block: Q^(k-1)_(0,k-1)=1 and all later column entries vanish. Its determinant contribution equals the determinant obtained by replacing column zero by e0. After multiplying the initial B_k inverse B_(-k), that column becomes w_i=(-k)^i. The other r-1 columns are u_(i,j)=p_(k+j-i) (j=0,...,r-2). Their top (r-1)-square block is lower triangular with diagonal one. The left annihilator normalized to ell_(r-1)=1 has coordinates

    ell_i=(-1)^(r-1-i) h_(r-1-i)(1,...,k).

This follows directly from sum_(i=j)^(r-1) ell_i e_(i-j)=0, using the same generating-series identity. The cofactor of w_(r-1) in the first column is (-1)^(r-1); hence the determinant equals (-1)^(r-1) sum_i ell_i w_i = sum_(i=0)^(r-1) k^i h_(r-1-i)(1,...,k) = h_(r-1)(1,...,k,k). Combining both contributions proves (1).

## Proof of (2)

Set n=r-1 and v=(1,...,k). For exponent vectors of total n, give weight prod_(j=1)^k j^(b_j), normalized by h_n(v). Duplicating the largest variable multiplies the weight of an exponent vector by b_k+1. Therefore h_n(v,k)/h_n(v)=E[b_k+1]=r-E[sum_(j<k)b_j].

The distribution of (b_1,...,b_(k-1)) is that of independent geometric variables with ratios j/k, conditioned on their sum being at most n: dividing their unnormalized weight by k^n leaves prod_(j<k)(j/k)^(b_j). Conditioning the sum on a lower interval cannot increase its mean. Its unconditioned mean is sum_(j<k) j/(k-j)=k H_(k-1)-(k-1). The ratio is consequently >=r-k H_(k-1)+k-1, which exceeds (k+r)/2 under (2). Formula (1) is then strictly negative. The k=1 empty-sum case is included.

## Reproducibility and next step

[Exact replay](../sims/ramanujan-affine-one-sided-smoothing-agent33.py) independently differentiates determinants from the explicit binomial row polynomials, checks 98 (k,r) identities and 100 exact rational threshold margins. Smallest failing r for k=1,...,7 are 2,4,7,12,17,22,28. Doubled coefficients at k=1,2,3,4 are -1,-8,-298,-22639044. These finite checks are not used in the theorem.

The initial small-window M_(1,1) samples are superseded by [the exact two-sided Schur obstruction](ramanujan-affine-two-sided-schur-agent33.md): M_(1,1) fails at rank 28, and M_(1,q) fails at sufficiently large rank for every q>=0. The direct corrected right-output route and other two-sided central matrices remain open. No original solution count or Hankel-positivity status changes.
