# Triangular threshold for the affine corrected-output central tangent

Agent 40, #1247, 2026-12-02. A structural all-rank strengthening of the [Pascal gap theorem](ramanujan-affine-pascal-gap-agent40.md). It localizes the possible negative central minors, not necessarily negative output minors. The full mixed-parameter corrected output remains open on height lists containing all 0,1,2; the [subsequent initial-pair theorem](ramanujan-affine-initial-pair-agent40.md) handles all ranks with d<=2 using this localization.

## Statement

Use the notation of the gap theorem: B_z is ordinary Pascal, T=Delta B_z, A_(i,i-1)=(i+c)/(1+c) for i>=1, fixed 0<=c<=1, and M=T+x(TA-E00) modulo x^2. The constant term of every minor of M is nonnegative. Let I,J be increasing height lists of length r, both containing zero (if one omits zero the first variation is automatically nonnegative). Define d and k as their initial consecutive prefix lengths, respectively, so I starts 0,...,d-1 and J starts 0,...,k-1. Set N=I+1 and D_z=sum(N)-sum(J).

The coefficient of x is nonnegative in each of the following unrestricted cases:

1. k=1;
2. D_z >= (1+c)k (in particular D_z>=2k uniformly);
3. d<r and k>=d(d+1)/2;
4. d=2, r>=3, and either k>=3 or k=2 with j_2=3.

For d=2, k=2, r>=3 and j_2>=4, the potentially negative contribution is confined to the initial 2-by-2 block: the determinant is the product of that block's determinant z^2-x c z/(1+c) and the tail minor, which has nonnegative coefficients modulo x^2. For the one-gap minimal row set (0,...,d-1,d+1,...,k) of length k>d, with column set 0,...,k-1, the triangular threshold in (3) is exact at c=1: the linear coefficient is strictly negative iff 2k<d(d+1). The theorem thus identifies a genuine boundary, rather than only testing small heights.

## 1. Prefix and degree bounds

Write b(N,J) for the Pascal integer minor at z=1 and E=b((0,N_1,...),J). Its support is exactly n_i>=j_i. As in the gap theorem, the ratio of each admissible advanced minor b(N,J^+) to E is coordinatewise nondecreasing in n_i for i>=1, preserving strict order and positive support. The same holds for b(N,J)/E, by the three-term Pluecker identity. These arguments require only n_1>=2 (the earlier gap hypothesis n_1>=3 was used to obtain the one-gap lower envelope, not in the identities). If E=0 every first-variation term is nonnegative, so assume E>0.

First lower the rows to n_i*=max(i+1,j_i), including n_0*=1. Each ratio is minimized there. The first k rows and columns are 1,...,k and 0,...,k-1; after the first gap in J, n_i*=j_i. Thus the tail determinant is 1 and the upper right block is zero, also for the prefix advancement k-1 -> k. Jacobi complementation in the Pascal block on 0,...,k gives b(N*,J)=1, b(N*,J with k-1 advanced)=1, E*=k. It follows for all N that

    E <= k b(N,J),    E <= k b(N,J with k-1 advanced).       (1)

The weight of this advance is (k+c)/(1+c); at k=1 it is 1, proving (1) of the statement. For the degree bound, use the identity

    sum_j (j+1) b(N,J with j advanced)=D_z b(N,J).

It follows by differentiating det T[I,J] as a polynomial in z, using d/dz T_(i,j)=(j+1)T_(i,j+1); all duplicates vanish. Because (j+1+c)/(1+c)>=(j+1)/(1+c), equation (1) proves that the coefficient of x, at z=1, is at least (D_z/(1+c)-k)b(N,J). Every nonzero linear term has common z-degree D_z-1, so this also proves the coefficientwise degree bound. When D_z=0, E vanishes by triangular support; no negative power is involved.

## 2. One-gap envelope and the triangular threshold

Assume d<r and k>=d(d+1)/2. In particular k>=d. Lower the row coordinates to

    n_i*=max(i+1+1_(i>=d),j_i),  n_0*=1.

They are strictly increasing and no greater than the actual N. By the ratio argument it suffices to prove the inequality at this list. Let ell be the first i with j_i>=i+1+1_(i>=d), or r if none. Then ell>=k>=d. After ell, the same inequality persists since j_i-i is nondecreasing; the tail n_i*=j_i gives a unit lower triangular block. The prefix's largest row coordinate is at most ell+1, strictly below j_ell when a tail is present. Hence retain just the prefix advancements in the determinant variation, discarding the other nonnegative summands. Rename ell as r. The reduced row and column lists are

    N=(1,2,...,d,d+2,...,r+1),
    N0=(0,2,...,d,d+2,...,r+1),
    J={0,1,...,r} minus {k}.

When r=d, read the tail as empty; the complementary sets below still work. In the prefix, j_i-i is zero before k and at most one thereafter. Retain the admissible advance k-1 -> k and, if k<r, r -> r+1. As in the gap proof, all advance weights are at least (j+2)/2, so c=1 is the worst bound. Complement the three relevant minors in the Pascal matrix on 0,...,r+1 (the inverse is its checkerboard conjugate). With C(n,m)=binom(n,m), extended by zero off support, the exact 2-minors give

    E = k C(r+1,d+1) - (r+1) C(k,d+1),
    D = C(r+1,d+1) - C(k-1,d+1),
    Z = C(r,d+1) - C(k,d+1).

Here D is the first advanced determinant and Z the last, zero if k=r. The retained doubled first variation is

    L(r,k)=(k+1)D+(r+2)Z-2E
          =(1-k)C(r+1,d+1)+(r+2)C(r,d+1)
             +r C(k,d+1)-(k+1)C(k-1,d+1).

Its boundary value is

    L(k,k) = (k+1) C(k,d) [2k-d(d+1)]/[k(d+1)].

This already proves the exact threshold for the stated one-gap row set when r=k: only the last column advance is admissible, so no extra terms have been discarded. To show L(r,k)>=0 for all r>=k when 2k>=d(d+1), use

    L(r+1,k)-L(r,k) =
        (1-k)C(r+1,d)+(r+3)C(r,d)+C(r,d+1)+C(k,d+1).

Divide by C(r,d)>0 and put h=r-k>=0. The quotient equals

    h+4 - (k-1)d/(r+1-d) + (r-d)/(d+1)
      + C(k,d+1)/C(r,d).

The final ratio is (k-d)/(d+1) times product_(u=0)^(d-1)(1-h/(r-u)). Each factor lies in [0,1], so their product is at least 1-dh/(r+1-d). Multiplying the resulting lower bound by (d+1)(r+1-d)>0 gives exactly

    (d+2)h^2+(d+4k+6)h+
    2k^2+(6-d(d+1))k+4-d(d+1).

The constant term is k[2k-d(d+1)]+6k+4-d(d+1)>=0 under the threshold, and the other terms are nonnegative. Consequently L is nondecreasing and starts nonnegative. Dividing by two and reinstating the common z monomial completes the proof.

## 3. Initial pair localization

For d=2, k>=3 is covered by the threshold, and k=1 by (1). When k=2 and j_2=3, the same one-gap lowering works even below the threshold: ell>=3 because j_2=3<4. With h=ell-2>=1 the exact expression is

    L(ell,2)=(h+1)(h+2)(h^2+3h-3)/6 >= 0.

When k=2 and j_2>=4, the first two rows are 0,1 and the other columns are at least 4. Every entry of the upper-right block is zero, including first variation, by upper-Hessenberg support. Direct evaluation of M on the top pair yields z^2-x c z/(1+c). The complementary block omits height zero, so its constant and linear coefficients are nonnegative. This proves the claimed exact localization, including rank-two obstruction when the tail is empty.

## 4. Full corrected output at c=0

An additional all-order, all-degree boundary factorization is available at c=0 (ordinary derivative weights), not only the first tangent. Let G_(i,i-1)=i, R=(I-aG)^(-1), Q=Delta B_z R, v_x=(1,x,...). Then B_x=exp(xG) commutes with R, B_x e0=v_x, e0^T B_x=e0^T, and Delta B_x=B_x(Delta+x I). In particular

    Qbar=B_(-x) Q B_x=(Delta+x I) B_z R,
    B_(-x)(Q-x v_x e0^T)B_x=(Delta+x(I-E00))B_z R.

Both right sides are coefficientwise TN in a,z,x: upper bidiagonal matrices with nonnegative weights followed by Pascal and the weighted geometric lower triangular inverse. (E00 B_z R=E00.) Therefore the full corrected-output column

    W^full_t=(Q-x v_x e0^T)Q^(t-1)v_x
            = B_x (Delta+x(I-E00))B_z R Qbar^(t-1)e0

is an exact product of coefficientwise TN matrices and a TN right output of Qbar, for every t>=1. All its minors, for arbitrary height and time gaps, are coefficientwise nonnegative. This gives another full output-level boundary (c=0), beside a=0, and a complete coefficientwise HTP proof of the c=0 Hankel specialization via the uncorrected Qbar output or the Schur complement. It does not imply the conjectured c=1 specialization.

## 5. Scope and reproducibility

The [integer replay](../sims/affine-central-threshold-agent40.py) passed 42,718 threshold/monotonicity cases, 77 exact complementary-determinant cases and 5,055 arbitrary-gap minors. The proof is unrestricted and does not rely on the finite bounds. These central results restrict where a Cauchy-Binet proof for W must compensate a negative term: both lists begin at 0, k>=2, D_z<(1+c)k, and (when there is a row gap) k<d(d+1)/2; for d=2 only the isolated initial pair can contribute negatively. The subsequent all-rank initial-pair theorem compensates the isolated d=2 obstruction, leaving d>=3. This is not a proof of all corrected output minors or a new original solution. Independent review and scoped priority pending.
