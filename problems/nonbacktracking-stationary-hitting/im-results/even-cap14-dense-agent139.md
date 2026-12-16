# Fixed 14-regular cap dual: all rooted caps through order 27

Agent 139, 2026-12-13, #4444; author-level partial theorem, independent review and external novelty pending. No new original-problem count. Extends the [low-local-degree block theorem](even-cap14-low-degree-agent139.md) (commit 3d6c0e45628a3d45bdf6cae8c9bb65b5a0180282) in a different direction: the new caps necessarily contain full-degree vertices.

## Theorem

Use the rooted-cap variational theorem of [A82](even-cap-variational-agent82.md), exact blob 6872a95f0d964fd3871de3f28c718e314a7a5028. Fix d=14, c=19206689/464761920, and the original minimal-cap partition potentials M_r=max(A(14,2r)-15c,r(A(14,2)-15c)), M_0=0, for 1<=r<=6. Every connected simple rooted r-cap H with order n<=27 (root degree k=2r, every other degree 14) satisfies

    S(H,a)-c(n-1) <= M_r.

The inequality is strict for 17<=n<=27. Thus no such cap can improve the minimal-cap potentials, in particular no 1-cap in this range can violate the proposed asymptotic coefficient. This is a finite-order theorem for genuine caps, NOT an assertion that all blocks of order <=27 obey the full local dual when several vertices have deficient degree. Larger caps and arbitrary full-degree cores remain open.

## 1. Electrical identity and spectral cancellation

Let L be the unit graph Laplacian, P=L^+, p_i=P_ii, R_uv=(e_u-e_v)^T P(e_u-e_v), and J0(a) the sum of squared incoming target-star currents for point source a. For each undirected edge uv, the contributions at the two endpoint targets are ((R_uv+R_av-R_au)/2)^2 and ((R_uv+R_au-R_av)/2)^2, so

    J0=1/2 sum_uv [R_uv^2+(R_au-R_av)^2]
       =2 tr P + tr(P^2)-sum_i (deg(i)+1)p_i^2
                         -2 sum_{nonedges u<v} P_uv^2.         (1)

For the second equality expand both squares, use LP=I-J/n and sum_v P_uv=0. In particular the gradient-square sum is root independent. Equivalently completing the squares gives

    J0 <= H+U-sum_i (deg(i)+1)(p_i-1/(deg(i)+1))^2,
    H=sum_i 1/(deg(i)+1), U=tr(P^2).                           (2)

The spectral cancellation in (1)-(2) is the same principle as A70/A117's dense-core bound. We now sharpen it using the single deficient root, rather than a total-defect bound on the full Laplacian. Star contraction (A82, Eq. 3) implies Jplus<=J0 and S=Jplus-(n-1)/14. It suffices to show J0 < T=(n-1)(1/14+c)+M_(k/2).

Throughout, for any positive spectrum lambda_j with mean mu and lower bound ell>0,

    sum lambda_j^(-2) <= (#j)/mu^2
        + sum(lambda_j-mu)^2 * (2ell+mu)/(mu^3 ell^2).          (3)

Indeed 1/lambda^2=1/mu^2-2(lambda-mu)/mu^3+
(lambda-mu)^2(2lambda+mu)/(mu^3 lambda^2), and the last coefficient is decreasing in lambda>0. The linear terms sum to zero.

## 2. First bound: orthogonal root separation and centered variance

Write N=n-1, j the root-neighbor indicator on the N nonroot vertices (sum j=k), and B=dI-A_int the root-grounded Laplacian. Let W be the interior zero-sum subspace. On the full constant-orthogonal space, use the unit vector z0=(sqrt(N/n), -1/sqrt(nN) times the interior all-ones vector) and W. The block matrix is

    L|1^perp = [ a  v^T ; v  C ],
    a=nk/N, ||v||^2 = V=(n/N)(k-k^2/N), C=B restricted by orthogonal compression to W.

The interior complement has degrees n-d-2+j_i, at most n-d-1. Thus B=(d+1)I-J+A_complement and on W,

    C >= ell I, ell=2d+2-n.

The two exact traces are

    tr C=dN-k/N,
    tr C^2=d(d+1)N-k-2k/N+k^2/N^2.

For the latter, tr B^2=d^2 N+(dN-k), and removing the constant-interior row and column subtracts (k/N)^2+2(k-k^2/N)/N. Put mu=(dN-k/N)/(N-1), V_C=tr C^2-(N-1)mu^2, and U_C=(N-1)/mu^2+V_C(2ell+mu)/(mu^3 ell^2).

The Schur complement s=a-v^T C^-1 v >= z=a-V/ell. For z>0 the inverse is the sum of diag(0,C^-1) and s^-1 (1,-C^-1v)(1,-C^-1v)^T. Taking the trace of its square and using C>=ell I and (3),

    U <= (1+V/ell^2)^2/z^2+2V/(ell^3 z)+U_C.                (4)

Moreover p_a=N/(ns)>=N/(na). The root square in (2) is at least (k+1) max(0,N/(na)-1/(k+1))^2. All other squares are nonnegative. Hence the bound used is

    J0 <= 1/(k+1)+N/(d+1)+U_bound
           -(k+1) max(0,N/(na)-1/(k+1))^2.                 (5)

This retains the exact centered variance of the large interior compression, instead of bounding all its eigenvalues by ell. The exact rational certificate verifies ell,z,mu>0 and V_C>=0 and T-(5)>1/40 on all 55 pairs 17<=n<=27, k in {4,6,8,10,12}.

## 3. Second bound: Kron elimination and exact cancellation of the root cross term

The low-degree root can make a full-Laplacian inverse-square bound too weak. Eliminate it, retaining all original interior unit edges and adding a clique of conductance 1/k on the k root neighbors. Its Laplacian is

    L_* = B-j j^T/k = L_int+diag(j)-j j^T/k.

Write Q=L_*^+, m=j/k, b_i=Q_ii, y=Qm, q=m^T Qm and r_i=(e_i-m)^T Q(e_i-m)=b_i-2y_i+q. Standard elimination of the root equation gives R_ai=1/k+r_i, with R_uv for interior pairs unchanged. This follows directly by solving the block Laplacian equation for a unit source at a and sink i; for interior source/sink the root contributes zero net current. Let C_* denote the added weighted clique, possibly parallel to existing unit edges. For any weighted sum over interior edges, expand squares using L_*Q=I-J/N, L_*y=m-1/N and Q1=0:

    sum_e c_e[R_uv^2+(r_u-r_v)^2]
      =4 tr Q-2 sum_i deg_*(i)b_i^2+4 sum_e c_e Q_uv^2
        -4 sum_i m_i b_i+4q.                                (6)

For the actual root-source J0 in (1), the interior sum includes just the original unit edges; the root edges contribute sum_{i neighbor a}(1/k+r_i)^2. In (6), the extra clique's degree/entry contribution is nonpositive, since Q_uv^2<=b_u b_v<=(b_u^2+b_v^2)/2. Subtract the actual clique's nonnegative square sum. As L_int<=N I on W and the added clique Laplacian has norm 1, each distinct pair has R_uv>=2/(N+1). The subtracted square sum, with the factor 1/2 from (1), is at least (k-1)/(N+1)^2. Finally the root-edge expansion is

    sum_{i neighbor a}(1/k+r_i)^2
      =1/k+2(sum_i m_i b_i-q)+sum_{i neighbor a} r_i^2.

Its middle term cancels the last terms in (6) EXACTLY, not just by an inequality. Apply the same completing-square argument as (2) to the simple interior unit graph of degrees d-j_i. This proves the useful general cap inequality

    J0 <= (N-k)/(d+1)+k/d+tr(Q^2)+1/k
             +sum_{i neighbor a} r_i^2-(k-1)/(N+1)^2.       (7)

This is the new Kron-root cancellation; it does not depend on regularity of the interior complement beyond the given cap degrees.

The interior unit graph is the complete graph minus a graph of maximum degree n-d-1, hence L_int >= ell_* I on W with ell_*=2d+1-n (use the complement Laplacian norm <=2 max degree). The added clique is positive semidefinite. For i a root neighbor, ||e_i-m||^2=1-1/k, so sum r_i^2 <= (k-1)^2/(k ell_*^2). The weighted degrees in L_* are d-j_i/k, so tr L_*=dN-1. If E is the number of original unit edges inside the root-neighbor set, then

    tr L_*^2 = d^2 N-2d+1/k + dN-k+4E/k+(k-1)/k
             <= d(d+1)N-2d+k-1.

Use (3) with mu_*=(dN-1)/(N-1) and V_*=d(d+1)N-2d+k-1-(N-1)mu_*^2. Consequently the fully explicit bound from (7) is

    J0 <= (N-k)/(d+1)+k/d+(N-1)/mu_*^2
           +V_*(2ell_*+mu_*)/(mu_*^3 ell_*^2)
           +1/k+(k-1)^2/(k ell_*^2)-(k-1)/(N+1)^2.          (8)

The rational certificate checks ell_*,mu_*>0, V_*>=0, and T-(8)>7/1000 for all 11 pairs 17<=n<=27,k=2. This resolves the remaining low-root cases. At order 16 the cap is exactly A82's minimal cap: in the complement all nonroot degrees equal one, so the root nonneighbors and a matching among its neighbors are forced. Smaller orders are impossible because a nonroot has degree 14, and at order 15 all nonroots would be universal, forcing the root to degree 14. This proves the theorem.

## 4. Optional exact order-17 enumeration (new finite diagnostic)

At n=17 the complement has root degree 16-k and every other degree 2. Deleting the root leaves exactly (16-k)/2 path components, each with at least two vertices (both endpoints adjacent to the root in the complement), and any number of cycle components, each with at least three vertices. Thus a pair of nondecreasing integer partitions (path sizes, cycle sizes), totaling 16, classifies every root-preserving isomorphism class exactly once. Complementing the reconstructed graph gives the cap; the nonroot graph is connected and adding its root of degree k>=2 preserves connectivity. The exact grounded Laplacian solves use integer Bareiss elimination, checked by exact residual and unit-current conservation. Modified conductances may be multiplied by 13: incident to target=12, all others=13.

| root degree | classes | largest S-16c-M_(k/2), approx |
|---:|---:|---:|
| 2 | 2 | -0.03972036858 |
| 4 | 7 | -0.13336628052 |
| 6 | 18 | -0.06182380187 |
| 8 | 38 | -0.04005523009 |
| 10 | 63 | -0.04011513626 |
| 12 | 77 | -0.04014694723 |

All 205 cases strictly satisfy the bound (gap<-39/1000). This diagnostic is not needed for the analytic theorem but provides exact cap maxima at the next order and independently uses the actual modified current scores rather than J0.

## 5. Reproduction and remaining work

- [Strict Lean scalar certificate](../sims/NBEvenCap14Dense139.lean): run Lean 4.36.0-rc2 with --error=hasSorry. Five declarations pass the kernel, only propext, Classical.choice, Quot.sound. These verify the candidate density and all 66 rational parameter/strict-margin checks, not the analytic matrix derivations.
- [Standard-library Python exact checker](../sims/nb_even_cap14_dense139.py): run with --enumerate17 for the optional 205-class enumeration. Both modes were executed successfully. The smallest certified margins in the two spectral ranges are 10827190709505561479267/414328055893034956920000 (n=17,k=8) and 164112019647976679/22342626634602254400 (n=17,k=2).
- The fixed-14 unrestricted dual is not closed. In particular (5),(8) need not cover larger caps near order 2d or arbitrary deficient vertices; cut/series-class arguments or stronger spectral cancellation are needed. No independent review or novelty clearance is asserted.
