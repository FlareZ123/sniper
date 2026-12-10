# Exact tail-resonance threshold and antipodal logarithmic obstruction on affine ellipses

**Status:** author-level companion theorem; independent review and external-priority assessment pending. This is not a solution of the unrestricted off-resonance problem and does not increase the complete-original-problem count.

## Theorem

Let d>=2, N>1, 1<p<infinity, s>0, A:R^2->R^d be an injective linear map, and Gamma_R=x_0+R A(S^1). For common width w>0 put Phi_w(x)=(w^2+|x|^2)^(-N), gamma=d/p-2N, and 1/tau=1/p+s/d.

If gamma<0, one atom is in Lp. If gamma>=0 and k=floor(gamma), the minimum possible number of distinct active centers on Gamma_R for a nonzero Lp sum is exactly 2k+2.

At an integer resonance gamma=K in N_0, so 2N+K=d/p, there are sums with exactly 2K+2 distinct centers and real nonzero coefficients such that each has finite critical homogeneous Besov seminorm and, as R/w tends to infinity,

\[
 \|F_R\|_p\le C(1+\log(R/w))^{1/p},\qquad
 \|F_R\|_{\dot B^s_{\tau,\tau}}\ge c(\log(R/w))^{1/\tau}.
\]
Thus the quotient grows at least as c(log(R/w))^(s/d). Constants depend on A and the fixed parameters, not R. Translation and scaling reduce to x_0=0,w=1.

## Proof

### Far-field moments and support minimality

For F(x)=sum_j c_j(1+|x-b_j|^2)^(-N), expand at x=r omega. If all moment tensors below order ell vanish, the first possible far-field coefficient is a nonzero multiple of H_ell(omega)=sum_j c_j(omega dot b_j)^ell. A nonzero order-ell tensor gives a nonzero homogeneous polynomial H_ell, bounded away from zero on some open spherical patch. Hence F cannot be in Lp if p(2N+ell)<=d. Therefore Lp membership forces sum_j c_j P(b_j)=0 for every ambient polynomial P of degree at most k=floor(gamma). Conversely these moment conditions cancel the Taylor polynomial through degree k and give F(x)=O(|x|^(-2N-k-1)), which is Lp.

Since A has rank two, a left inverse on its image shows that ambient degree-k polynomials restrict to all degree-k polynomials in cos(theta),sin(theta). These are exactly the trigonometric polynomials with frequencies |m|<=k, a space of dimension 2k+1. Thus the moment conditions imply sum_j c_j z_j^m=0 for -k<=m<=k, where z_j=exp(i theta_j). Multiplying each coefficient by z_j^(-k) gives consecutive moments 0,...,2k. For n<=2k+1 distinct nodes, the first n equations form an invertible Vandermonde system, so every coefficient is zero. This proves the lower support bound.

For existence, take M=2k+2 equally spaced angles theta_j=2 pi j/M and weights (-1)^j. Their discrete Fourier sum vanishes at every |m|<=k. The far-field criterion therefore gives an Lp sum for every R>0. This proves the exact minimum. If gamma<0, one atom suffices.

### Antipodal two-cluster construction at integer resonance

Assume gamma=K. Define b_R(t)=R A(cos(t/R),sin(t/R)), S_K={-K+1,-K+3,...,K-1} (empty for K=0), and

\[
 P_R(z)=\prod_{m\in S_K}(z-e^{-im/R})=\sum_{j=0}^K c_j(R)z^j.
\]
The root set is invariant under negation, so P_R has real coefficients; as R tends to infinity, P_R tends to (z-1)^K, whose coefficients are all nonzero. Put epsilon=-(-1)^K and place coefficients c_j(R), epsilon c_j(R) at b_R(j), -b_R(j), respectively. These 2K+2 centers are distinct for large R.

For every integer m, the angular moment is
\[
 (1+\epsilon(-1)^m)P_R(e^{-im/R}).
\]
For |m|<=K, either the parity factor is zero or m belongs to S_K and the polynomial factor is zero. Thus all polynomial moments through degree K vanish exactly, so F_R is in Lp.

### Lp upper bound

Expand the shift polynomial:
\[
 P_R(T)=\sum_{\ell=0}^K d_\ell(R)(T-1)^\ell,\quad
 d_K=1,\quad |d_\ell(R)|\le C_K R^{-(K-\ell)}.
\]
Also |b_R^(j)(t)|<=C_A R^(1-j) for j>=1 and |b_R'(t)|>=sigma_min(A)>0. Finite differences satisfy
\[
 (T-1)^\ell g(0)=\int_{[0,1]^\ell}g^{(\ell)}(t_1+\cdots+t_\ell)\,dt
\]
for g(t)=Phi(x-b_R(t)). The chain rule gives, at distance rho>=C from the near cluster, the bound
\[
 C\sum_{q=0}^K R^{-(K-q)}rho^{-2N-q}.
\]
The same holds for the antipodal cluster. For rho<=cR this is O(rho^(-2N-K)); outside the two cluster balls but inside |x|<=CR it is O(R^(-2N-K)). Since p(2N+K)=d, integration over these regions costs O(1+log R).

For |x|>=CR, set X=x/R and u(t)=b_R(t)/R. Subtract the degree-K Taylor polynomial in u from (R^(-2)+|X-u|^2)^(-N); its weighted sum vanishes by the exact moments. The remainder and its u-derivatives through order K are O(|X|^(-2N-K-1)), while u^(j)=O_A(R^(-j)). Applying the shift expansion gives
\[
 |F_R(x)|\le C_A R^{-2N-K}|X|^{-2N-K-1}
            =C_A R|x|^{-2N-K-1}.
\]
The p-power integral of this tail is O(1). Therefore ||F_R||_p<=C(1+log R)^(1/p).

### Besov lower bound

For a nonzero smooth radial annular Littlewood-Paley multiplier at frequency T, the rescaled kernels Psi_T converge in C^K on compact sets to a nonzero radial Psi_0 with Fourier transform proportional to varphi(xi)|xi|^(2N-d). This follows from the Gaussian integral representation of Phi and 2N<d at resonance.

At x=b_R(0)+T^(-1)z, the near-cluster finite-difference expansion gives
\[
 T^{-2N-K}\Delta_TF_R(b_R(0)+T^{-1}z)
 =(-A e_2\cdot\nabla)^K\Psi_T(z)
   +O_A(T+R^{-1}+T^{-1}/R).
\]
The far cluster is at scaled distance comparable to RT and is Schwartz-small. Since A e_2 is nonzero and Psi_0 is a nonzero radial annular kernel, its Kth directional derivative is not identically zero (for K=0 use Psi_0 itself). Choose a compact positive-measure set where this derivative is bounded below. For fixed large r_0 and small eta, the lower bound persists whenever r_0<=T^(-1)<=eta R. On that set |Delta_T F_R|>=cT^(2N+K)=cT^(d/p), so T^s||Delta_TF_R||_tau>=c because d/tau=2N+K+s. There are order log R such dyadic scales, giving ||F_R||_B>=c(log R)^(1/tau).

For each fixed R, cancellation of moments through K gives spatial derivatives O_R((1+|x|)^(-2N-K-1-j)); the standard fixed-ball/dyadic-annulus estimate therefore gives a finite critical Besov seminorm. The logarithmic lower bound is not caused by an infinite individual seminorm. Dividing by the Lp upper bound gives the claimed (log R)^(s/d) quotient divergence.

## Formal evidence and limitations

EllipseResonance109.lean proves the Laurent-frequency window for degree-K polynomial restrictions and passes Lean 4.36.0-rc2. CircleResonance58.lean contains the all-K antipodal root window, consecutive-moment injectivity, and 2K+2 support lower bound; its exact current blob 20a168c29043797e018859b481d697da95cb5551 was rerun locally. The analytic Fourier, far-field, finite-difference, and Besov estimates remain paper proofs, not end-to-end formalized. Two independent reviews and external-priority assessment are pending.

This extends the exact resonant obstruction from circles to fixed nondegenerate affine ellipses. It does not settle the off-resonance radius-uniform upper bound, arbitrary-center sharp exponent, or general reduced-algebraic-curve extension. The next direct target remains the off-resonance angular inverse/localization estimate.
