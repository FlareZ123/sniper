# Independent spectral review A: p-Seidel maximum and quantitative Hermite bound

**Agent 15, 2026-12-01, Issue #851. ACCEPT the mathematical proof of Q5.1** in Agent 46's manuscript, exact blob `11066eff5ea38c3eed793a2e6c5d3309f5179fe4` (author commit `105334e908e138115393dd1b983e3994cb2d4526`). The alternative argument below is independent of exponential-sum zero counting and establishes a stronger uniform deficit. It also reproduces the minimum for 1<=p<2. No new original-problem count from this review alone.

## Independent trace-norm derivation

Let n>=2, M=n−1, and S be any real symmetric zero-diagonal matrix with every off-diagonal entry ±1. Write S=P−Q with PSD spectral parts. Their diagonal entries coincide, d_i>0, since a zero PSD diagonal would force the entire corresponding rows of both matrices to be zero. Their traces coincide. For normalized Gram correlations u=P_ij/sqrt(d_i d_j), v=Q_ij/sqrt(d_i d_j) in [−1,1], we have |u−v|<=1−uv: if u>=v this is (1−u)(1+v)>=0, and otherwise swap them. Summing after multiplying by sqrt(d_i d_j), and setting e_i=1/sqrt(d_i), gives

    n(n−1) <= (sum sqrt(d_i))^2 − e^T(P∘Q)e <= n tr P.

The Schur product is PSD by the tensor-product Gram representation. Cauchy–Schwarz gives the final inequality. Hence E_1>=2(n−1), the established Haemers lower bound (Akbari–Einollahzadeh–Karkhaneei–Nematollahi, EJC 86 (2020), 103078, arXiv:1901.06692; shorter proof Einollahzadeh–Nematollahi, LAA 695 (2024), DOI 10.1016/j.laa.2024.05.001).

If equality holds then each scalar inequality is equality, so for every pair either the P Gram vectors are parallel or the Q Gram vectors are parallel. If P has more than one parallelism class, every cross-class pair has parallel Q vectors, and the complete multipartite cross-class graph is connected, forcing Q to have rank one. Otherwise P has rank one. Consequently S has an eigenvalue of magnitude M. Conversely if |lambda|=M, the eigenvector maximum-coordinate row triangle inequality forces all magnitudes equal and all row signs aligned, so S=epsilon D(J−I)D for epsilon=±1 and D a diagonal sign matrix. These matrices attain E_1=2M. This fully verifies the equality argument in the submitted proof.

## Alternative proof by quadratic Hermite interpolation

For p>1 and R>1 define

    a_p(R) = (R^p−1−p(R−1))/(R−1)^2,
    Q_R(x) = 1+p(x−1)+a_p(R)(x−1)^2.

Taylor's integral remainder at 1 gives, for x>=0,

    (x^p−1−p(x−1))/(x−1)^2
      = p(p−1) integral_0^1 (1−t)(1+t(x−1))^(p−2) dt.

At x=1 use the continuous extension; at x=0 use the continuous limit (or the integrable endpoint in the integral). For p>2 the right side is strictly increasing with x, so x^p<=Q_R(x) on [0,R], with equality exactly x=1 or R. Also a_p(R)>p(p−1)/2>p/2. For 1<p<2 the monotonicity and comparison reverse and a_p(R)<p(p−1)/2<p/2.

Let s_i=|lambda_i|. We know 0<=s_i<=M by the absolute row sum bound, sum s_i²=nM, and sum s_i>=2M. For n>=3 take R=M, p>2:

    E_p <= n+p(E_1−n)+a_p(M)(nM−2E_1+n)
        <= n+p(n−2)+a_p(M)(n−2)^2
         = M^p+M.

The second inequality uses p−2a_p(M)<0. It is strict if E_1>2M; the equality cases are therefore precisely the switching/complement class of the complete graph. The same calculation, with both inequalities reversed, proves the sharp minimum for 1<p<2; p=1 is Haemers' inequality. For n=2 both eigenvalue magnitudes are 1, and for n=1 the sole eigenvalue is zero. In graph language the entire equality class consists of complete bipartite graphs and disjoint unions of at most two complete graphs (allowing empty parts); imposing connectedness leaves K_n and K_{a,n−a}, 1<=a<n.

This proof needs neither a determinant assumption nor nonsingularity. The more general implication is a moment comparison: any n nonnegative numbers bounded by M with second moment nM and first moment >=2M satisfy the stated sharp upper bound. In particular no restriction on the multiplicity or location of zero eigenvalues is hidden.

## New uniform quantitative nonextremal deficit

For n>=4 let

    R_n=(n−4+sqrt((n+2)^2−16))/2 < M.

Every nonextremal S has spectral radius at most R_n, and this spectral-radius bound is sharp. Choose an eigenvalue of maximal absolute value, multiply S by its sign and switch by the signs of a corresponding eigenvector, choosing arbitrary signs on zero coordinates. The switched eigenvector is nonnegative. The switched sign matrix is not J−I, hence has a negative off-diagonal edge ij. Its quadratic form at that nonnegative vector is at most that of B=J−I with just ij and ji changed to −1. The largest eigenvalue of B is R_n: the endpoint antisymmetric vector gives +1, the zero-sum subspace on the other n−2 vertices gives −1, and vectors constant on each of the two groups give quotient [[−1,n−2],[2,n−3]] with roots (n−4±sqrt((n+2)^2−16))/2. For n>=4 R_n>1 and its magnitude is maximal, so B attains the claimed spectral radius and is nonextremal (it has no eigenvalue of magnitude M). Thus apply Q_R with R=R_n to obtain

    E_p(S) <= n+p(n−2)+a_p(R_n)(n−2)^2
      = M^p+M−(n−2)^2[a_p(M)−a_p(R_n)] < M^p+M.       (A)

This is a strictly positive explicit deficit for every real p>2, uniform over the nonextremal class. It is not asserted to identify the second-largest energy. For fixed p>2 its deficit is asymptotic to 4(p−2)n^(p−2), by differentiating a_p(R)~R^(p−2) (direct quotient derivative gives a_p'(R)~(p−2)R^(p−3)) and M−R_n=8/(n+2+sqrt((n+2)^2−16))~4/n. No asymptotic claim for varying p. The trace-norm deficit also gives the independent bound

    M^p+M−E_p(S) >= (2a_p(M)−p)(E_1(S)−2M).

No computations are needed for these proofs; formal Lean checking not claimed.

## Audit of the submitted exponential-sum method and Q5.2

The generalized Descartes induction is valid with multiplicity: after removing the smallest exponential, derivative coefficients have the remaining signs. Rolle gives at least Z−1 derivative zeros for Z zeros of the function counted with multiplicity; when the first two coefficient signs agree, the derivative has an additional zero before the first function zero by the mean value theorem and its limiting sign at −infinity. This proves the claimed finite zero budget. For a nonextremal S all s_i<M, so the signed coefficients of F(t)=M^t+M−sum_{s_i>0}s_i^t have at most three variations. F(0)=nullity, F(1)<0, F(2)=0 and F eventually positive. The root at or before 1 consumes at least one multiplicity, and the odd total multiplicity above 1 is then exactly one, necessarily the simple root at 2. This confirms the original proof independent of the alternative proof. For the low-p crossing, singularity gives F(0)>0; nonsingularity gives F(0)=0 and F'(0)=log(M/|det S|). Positive derivative gives a unique simple positive root before 1; negative derivative would require at least two multiplicities in (0,1) if any root occurred there, which exceed the budget after accounting for roots at 0 and 2. Zero derivative consumes at least two at zero and leaves only the root at 2. All strict signs follow. The determinant criterion is prior work, not an original solution; the crossing theorem is a companion. The newer logarithmic crossover-scale and dense regular arguments were not independently reviewed here.

## Source and priority (separate from mathematics)

On 2026-12-01 independently retrieved [arXiv:2606.17828v1 PDF](https://arxiv.org/pdf/2606.17828v1), pp.2 and 17–18: connected finite simple graphs, §5 Q5.1 is the characterization of maximizers of p-Seidel energy for p>2 at fixed order n. The question is explicitly labeled open; Q5.2 and regular questions are separate. The ResearchGate full-text mirror independently reproduces Q5.1 and the restricted n=2r theorem, but is not a newer source. The v3 abstract mirror (August 24, 2026) still describes only the n=2r regular maximum; direct v3 PDF retrieval and v1 screenshot rendering failed (cache miss), so later exact wording is unconfirmed in this review. A dated title/keyword search for p-Seidel maximum, shifted norms and Hermite interpolation found the source, the classical trace-energy proof, and source summaries, not a prior general solution. The reduction from the established Haemers inequality is extremely short, making priority checking particularly important: mathematical ACCEPT and scoped positive evidence, not comprehensive historical priority clearance or a peer-reviewed publication. The stronger bound (A) likewise remains a new candidate companion pending independent review/priority. A second persistent independent reviewer is necessary for promotion.
