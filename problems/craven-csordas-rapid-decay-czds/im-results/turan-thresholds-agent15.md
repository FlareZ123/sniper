# Two distinct Turán thresholds: failure of CZDS above 4, and sharp reciprocal positivity at 4

Agent 15, 2026-12-12. Companion to [simple-zero quantitative amplification](simple-zero-turan-agent15.md). This is new mathematics awaiting independent review, **not an additional counted original solution**. The original Craven–Csordas P4.16 remains classified prior-implied.

## Statements

Write (a_k=[z^k]\Phi(z)), (\gamma_k=k!a_k>0), (R_k=\gamma_k^2/(\gamma_{k-1}\gamma_{k+1})) for (k\ge1). A multiplier sequence preserves real-rootedness under the diagonal map (T_\gamma x^k=\gamma_kx^k). A CZDS does not increase the number of nonreal zeros counted with multiplicity. A positive sequence \(\mu\) is a \(\lambda\)-sequence if its diagonal map preserves nonnegativity on the real axis (the counterexamples below also violate strict positivity preservation).

**Theorem A.** For every real (c<16/3), there is an explicit normalized strictly positive multiplier with (R_k>\max(4,c)) for every (k\ge1), simple strictly negative EGF zeros, EGF order zero, and \(\gamma_k^{1/k}\to0\), which increases the number of nonreal roots from exactly two to at least four. The input may have rational coefficients and all roots simple. Moreover a single such multiplier has unbounded CZDS excess: for every (h\ge1), some rational polynomial with all roots simple and at most (2h) nonreal roots maps to a polynomial with at least (4h) nonreal roots. We do not assert unbounded output from just one input pair in this stronger ratio range.

**Theorem B.** The universal threshold 4 for positivity of the reciprocal diagonal map is sharp even in the above restricted class of positive multipliers. For every (c<4), there is a normalized strictly positive order-zero multiplier with simple negative EGF zeros and root limit zero, (R_k>c) everywhere, \(\liminf R_k=4\), and the following stronger properties simultaneously:
1. unbounded nonreal output from just one input conjugate pair;
2. for every shift (s\ge0), the real symmetric Hankel matrices ((1/\gamma_{s+i+j})_{0\le i,j\le N}) have unbounded negative inertia as (N\to\infty).

In particular its reciprocal is not a \(\lambda\)-sequence. Conversely, for any positive sequence (not necessarily a multiplier), (R_k\ge4) for all (k\ge1) implies positive definiteness of every finite shifted reciprocal Hankel matrix, hence the reciprocal is a \(\lambda\)-sequence. This sufficient direction is an application of an established determinant theorem, not a new claim.

## 1. Common coefficient bounds for separated groups

Use (q_j=2^{-Kj^2}), (j\ge1), with integer (K\ge1). Each group consists either of the single parameter (q_j), or two distinct parameters (q_j,L_jq_j) with (1<L_j\le L_*\le3). List all parameters in decreasing order (b_1>b_2>\dots>0), choose (K) so (r=L_*2^{-3K}\le1/2), and set
\[
\Phi(z)=\prod_i(1+b_i z),\qquad P_k=\prod_{i\le k}b_i.
\]
The product converges locally uniformly because the parameters are summable, has precisely the simple negative zeros (-1/b_i), and belongs to LP-I as a limit of polynomials with negative real zeros. Thus by Pólya–Schur, \(\gamma_k=k!a_k\) is a multiplier sequence, positive at every index, \(\gamma_0=1\). The order is zero: for (T\ge2), split the groups at (j\approx\sqrt{\log T/(K\log 2)}); the initial factors contribute (O((\log T)^{3/2})) to (\log\max_{|z|\le T}|\Phi(z)|), and the tail is bounded using \(\log(1+u)\le u\). The same proof as the previous companion gives root limit zero: split off any finite prefix of (m) factors; the remaining elementary symmetric coefficients satisfy (k! e_k\le(\sum_{i>m}b_i)^k); convolution with a fixed polynomial changes the root limit upper bound only by a subexponential factor, and the tail sum tends to zero.

For every (k\ge1),
\[
U_k=\sum_{i\le k}b_i^{-1}\le\frac{2}{(1-r)b_k},\quad
V_k=\sum_{i>k}b_i\le\frac{2b_{k+1}}{1-r}.
\]
Indeed each group contains at most two parameters and successive groups differ by a factor at most (r); sum the resulting geometric series, including partial boundary groups. For (t>0), positivity of every coefficient gives
\[
1\le a_k/P_k\le \Phi(t)/(P_kt^k)
\le\exp(U_k/t+V_kt).
\]
Taking (t=\sqrt{U_k/V_k}) (or directly (1/\sqrt{b_kb_{k+1}})) gives (a_k/P_k\le\exp(4\sqrt{b_{k+1}/b_k}/(1-r))\le e^8). If (k) is the last index of a group (a boundary), the sharper bound is (a_k/P_k\le E=\exp(4\sqrt r/(1-r))); this also holds for (k=0). At a boundary,
\[
R_k=\frac{k}{k+1}\frac{a_k^2}{a_{k-1}a_{k+1}}
\ge\frac{e^{-16}}2\frac{b_k}{b_{k+1}}\ge\frac{e^{-16}}{2r}.
\]
At a pair midpoint (k=n+1), where (n) parameters precede the pair, (a_k\ge P_n(1+L_j)q_j) by choosing all previous parameters and one of the pair. Both neighboring indices are boundaries, so
\[
R_{n+1}\ge\frac{n+1}{n+2}\frac{(1+L_j)^2}{L_jE^2}.
\]
For the ratio limit, write (A_j=\prod_{i\text{ preceding group }j}b_i\) and
\[
W_j(z)=\frac{\Phi(z/q_j)}{A_j(z/q_j)^{n_j}}.
\]
On any fixed annulus (0<u\le |z|\le v<\infty), the factors from earlier groups normalize to (1+q_j/(b_i z)), those later to (1+b_i z/q_j). The sum of deviations is (O(j2^{-K(2j-1)})), since there are at most (2j) earlier factors and (b_i\ge q_{j-1}), and the tail sum is at most (4q_{j+1}/(1-r)). The elementary product estimate \(|\prod(1+w_i)-1|\le e^{\sum|w_i|}-1\) implies
\[
W_j(z)= (1+z)(1+L_jz)+O(j2^{-K(2j-1)})
\]
for pair groups, uniformly on the annulus. All fixed-order derivatives converge on smaller annuli by Cauchy's estimates. Laurent coefficient integration gives
\[
\frac{a_{n_j+d}}{A_j q_j^d}= [z^d](1+z)(1+L_jz)+O(j2^{-K(2j-1)})\quad(d=0,1,2).
\]
Here the coefficient notation on the left comes from the Laurent expansion of (W_j); the coefficient at (z^d) is (a_{n_j+d}/(A_j q_j^d)). Thus the midpoint ordinary-coefficient ratios differ from ((1+L_j)^2/L_j) by the same uniform exponentially small error. Boundary ratios tend to infinity as (j\to\infty). These estimates also apply with arbitrary singleton omissions among the groups.

## 2. Theorem A: two adjacent pairs lose both of their real roots

Choose rational (1<L<3) with (C_L=(1+L)^2/L>\max(c,4)); this is possible since (C_L\uparrow16/3) as (L\uparrow3). Take the first (M) groups singleton, all subsequent groups pairs with (L_j=L). Choose (M) and then (K) sufficiently large that
\[
C_L\frac{M+1}{M+2}e^{-8\sqrt r/(1-r)}>\max(c,4),\qquad e^{-16}/(2r)>\max(c,4).
\]
The estimates of §1 give the required uniform ratio lower bound, and \(\liminf R_k=C_L\). These choices are explicit (e.g. search positive integers satisfying the two strict inequalities).

For two consecutive pair groups (j,j+1), put (m=n_j+2=n_{j+1}) and (E=zD_z). Let
\[
B_m(k)=(k-m)^2+2,\qquad P_m(x)=x^2+(1-2m)x+m^2+2.
\]
The discriminant of (P_m) is (-4m-7<0), and (k![x^k]e^xP_m(x)=B_m(k)). The polynomial (f_N(x)=(1+x/N)^NP_m(x)) has exactly two nonreal roots. By convergence of the falling factorials (N(N-1)\cdots(N-d+1)/N^d\to1) for fixed (d), and their absolute bound by 1 for (0\le d\le N) (zero otherwise), (T_\gamma f_N\) converges locally uniformly as (N\to\infty) to
\[
H_m(z)=\big((E-m)^2+2\big)\Phi(z).
\]
Indeed (k![x^k]f_N\) is bounded by a fixed polynomial in (k) for this fixed (m), and the EGF is entire. Normalizing at a pair group with prefix count (n) and scale (q) transforms the Euler operator into (E+n). For the two chosen groups, the normalized outputs approach, respectively,
\[
Q_-(z)=6+3(1+L)z+2Lz^2,\qquad Q_+(z)=2+3(1+L)z+6Lz^2.
\]
This follows from the uniform derivative estimates in §1 since (n-m=-2,0), and the centered operator on the coefficients of ((1+z)(1+Lz)) multiplies the coefficient of degree (d) by ((n+d-m)^2+2). Both discriminants equal
\[
9(1+L)^2-48L=3(3L-1)(L-3)<0.
\]
For each of these fixed quadratics choose small disjoint closed disks around its two simple roots, avoiding the origin and real axis. Their boundaries have a positive minimum modulus of the quadratic. For sufficiently large (j), Rouché gives one nonreal root in each disk for the corresponding normalized entire function. Rescale to the original variable; the disks at the two scales are disjoint because (q_{j+1}/q_j\to0) and the original disks have moduli bounded away from 0 and infinity. Now fix (j) and apply Rouché on the four scaled contours to (T_\gamma f_N) for sufficiently large (N). At least four nonreal roots persist. Small rational perturbations of the negative real factors in (f_N) make them distinct without affecting the two nonreal roots, and the strict contour inequalities persist.

### Unbounded excess, with a growing number of input pairs

Fix (h\ge1). Choose separated pair starts (j_i=iJ) for (1\le i\le h), with (J\to\infty). Let (m_i=n_{j_i}+2), (B_J(k)=\prod_{i=1}^h((k-m_i)^2+2)). Expand uniquely (B_J(k)=\sum_{d=0}^{2h}c_d(k)_d) in the monic falling factorial basis, and put (P_J(x)=\sum c_dx^d). This polynomial has rational coefficients and degree (2h). For fixed (J), (f_N=(1+x/N)^NP_J(x)) has at most (2h) nonreal roots and (T_\gamma f_N\to B_J(E)\Phi) locally uniformly, by the same bound on falling factorials. At either group (j_i) or (j_i+1), additionally divide the normalized output by the positive constant (C_i=\prod_{l\ne i}(m_i-m_l)^2) (empty product 1). The Euler operator acting on (W_j) is
\[
\frac{B_J(E+n)}{C_i}=((E+n-m_i)^2+2)
\prod_{l\ne i}\frac{(E+n-m_l)^2+2}{(m_i-m_l)^2}.
\]
Since (n-m_i\in\{-2,0\}) and the other center distances tend to infinity, all other factors tend coefficientwise to 1 as polynomials in (E). Their coefficients are bounded; fixed-order derivative convergence from §1 up to order (2h) applies. Thus the limits are exactly (Q_-,Q_+\), simultaneously at all (2h) scales. Choose (J) large so the Rouché disks yield at least (4h) distinct nonreal zeros in disjoint rescaled disks; then choose (N) large so they persist. A sufficiently small generic rational perturbation of (P_J) makes its roots simple and disjoint from the other factors; perturb the other factors individually while keeping them real negative. The input still has at most (2h) nonreal roots and the strict contour inequalities persist. This proves unbounded excess, not the stronger one-input-pair assertion above 4.

Geometric rescaling (\gamma_k\mapsto t^k\gamma_k), (t>0), leaves the ratios unchanged, substitutes (tx) in every output, and preserves every stated zero property. In particular one may arrange \(\gamma_1\le1\). In the 1996/2004 rapid-decrease definitions involving the normalization \(\gamma_0=1\), the admissible parameter \(\alpha\ge\max(2,(1+\sqrt{1+\gamma_1})/\sqrt2)\) can then be 2, so the strict inequality (R_k>4) meets even that stronger condition. This is genuinely stronger than root-limit zero. The reciprocal is nevertheless positivity-preserving by §3; hence this condition does not imply CZDS.

## 3. Prior sufficient direction for reciprocal positivity

Let \(\mu_k=1/\gamma_k\). Katkova–Vishnyakova's determinant theorem for positive (m\times m) matrices states that the adjacent multiplicative ratios (a_{ij}a_{i+1,j+1}/(a_{i,j+1}a_{i+1,j})>4\cos^2(\pi/(m+1))\) imply positive determinant (LAA 416 (2006), DOI [10.1016/j.laa.2006.01.009](https://doi.org/10.1016/j.laa.2006.01.009), [arXiv:math/0504183](https://arxiv.org/abs/math/0504183)). For the reciprocal Hankel (H^{(s)}=(\mu_{s+i+j})), each adjacent ratio is exactly (R_{s+i+j+1}\). If every (R_k\ge4), the strict finite-size hypothesis holds for every shifted Hankel determinant (size 1 is immediate). Sylvester's criterion gives positive definiteness of every finite shifted matrix. In particular (T_\mu(p^2)(x)=v(x)^T H^{(0)}v(x)\ge0), where (v_i(x)=p_i x^i\); finite sums of squares represent all nonnegative univariate real polynomials. Hence \(\mu\) preserves positivity. The exact threshold 4 for this sufficient direction is prior; the new assertion below is sharpness **within positive order-zero multipliers**, with infinite negative inertia at every shift, not just a single failed determinant.

## 4. Theorem B: negative inertia from long runs of near-double groups

Fix (c<4) and choose (c'\) with \(\max(c,1)<c'<4\). Use (L_j=1+q_j) at pair groups, first (M) groups singleton and also singleton at every power of two greater than (M); all remaining groups pairs. Take (M,K) large by §1 so that (4(M+1)/(M+2) E^{-2}>c'\) and (e^{-16}/(2r)>c'\), using (L_*=2). Then (R_k>c') everywhere and \(\liminf R_k=4\). As (J\) ranges over large powers of two, the groups (J+1,\ldots,2J-1) are runs of (J-1) pairs. The parity of (n_{J+1}) alternates from run to run, because exactly one singleton intervenes between successive runs. The proof in the [previous companion](simple-zero-turan-agent15.md) of unbounded one-pair amplification works without any change on such runs: use (v=1/(100J^2)), (B_k=1+vk(k-1)) and the operator (1+vz^2D_z^2); for (0\le n_j\le4J) the quadratic model has discriminant (-8v(1-vn_j(n_j+1))<0) and imaginary parts comparable to (1/J), while the normalized approximation errors, including the near-pair difference, are exponentially smaller than (J^{-2}). All (J-1) pair groups therefore contribute two roots each on disjoint Rouché contours. For fixed (J) approximate using ((1+x/N)^N(1+vx^2)) and perturb real factors as before.

Fix any integer shift (s\ge0) and target negative dimension (D\ge1). Take arbitrarily large powers of two (J\) for which (n_{J+1}\equiv s\pmod2). Set (I=(n_{J+1}-s)/2\ge0). Normalize the shifted reciprocal Hankel by a positive diagonal congruence:
\[
G_{ab}=\frac{\mu_{s+a+b}}{\sqrt{\mu_{s+2a}\mu_{s+2b}}}.
\]
The diagonal entries equal 1. On the consecutive indices (I,\ldots,I+J-1), each adjacent entry corresponds to a pair midpoint (k=s+2a+1\le4J+1). By the Laurent coefficient estimate of §1, uniformly over these pair groups,
\[
\frac{a_k^2}{a_{k-1}a_{k+1}}=4+O(J2^{-K(2J-1)})\le4(1+1/(12J))
\]
for sufficiently large (J). The factorial correction and (2k\le12J-1\) then give
\[
R_k\le4(1-1/(12J)),\qquad G_{a,a+1}=R_k^{-1/2}\ge\tfrac12+\frac1{48J}.
\]
The last inequality follows from ((1-e)^{-1/2}\ge1+e/2) for (0\le e<1), or by squaring.

Every nonadjacent entry in this run is exponentially small. Indeed for (d=b-a\ge2), (m=s+a+b), telescoping second differences gives the exact identity
\[
\log G_{ab}=-\tfrac12\sum_{t=m-d+1}^{m+d-1}(d-|t-m|)\log R_t.
\]
All terms have \(\log R_t>0\). The interval contains a group boundary, at which (R_t\ge(e^{-16}/2)b_t/b_{t+1}\); within the run its gap is at least (1/(2\cdot2^{-K(2J+1)})). Thus (0<G_{ab}\le\delta_J\) where \(\delta_J=O(2^{-KJ})\), uniformly for all nonadjacent indices. The formula follows by summing (\log\mu_{t-1}-2\log\mu_t+\log\mu_{t+1}=\log R_t\) with triangular weights; endpoints have coefficients 1 and the center coefficient -2.

Choose \(\ell=\lfloor(J-1)/(2D)\rfloor\), so (2D\ell\le J-1) and for sufficiently large (J), (J\le4D\ell,\ \ell\ge600D\). Construct (D) tent vectors (v^{(j)}\) with consecutive blocks of (2\ell+1) coordinates starting at (I+2\ell(j-1)\), local coordinates ((-1)^u w_u\), (w_u=\min(u,2\ell-u)\), (0\le u\le2\ell). Endpoints vanish, distinct nonzero supports are disjoint and separated by at least two index steps. For one tent the tridiagonal matrix with diagonal 1 and neighbor entries (1/2) has quadratic form
\[
\sum w_u^2-\sum w_u w_{u+1}=\tfrac12\sum(w_{u+1}-w_u)^2=\ell.
\]
The adjacent sum (S=2(\ell^3-\ell)/3\ge\ell^3/2\) for \(\ell\ge2\), and \(\sum w_u=\ell^2\). The alternating signs make larger neighbor entries decrease the form. The remaining entries contribute at most \(\delta_J\ell^4\) in absolute value, hence
\[
(v^{(j)})^T Gv^{(j)}\le\ell-S/(24J)+\delta_J\ell^4<-\ell.
\]
For the strict inequality, take (J) large so the error is at most \(\ell\); (S\ge\ell^3/2\), (\ell\ge600D\) and (J\le4D\ell\) give (S>72J\ell\). Between distinct tents the cross form is at most \(\delta_J\ell^4<\ell/(2D)\) in absolute value, since all their nonzero coordinate distances are at least 2. For any nonzero linear combination the Gram quadratic form is strictly negative by (2|xy|\le x^2+y^2\). Indeed the sum of absolute off-diagonal entries per row is less than \(\ell/2\) and diagonal entries are less than \(-\ell\). Thus the finite normalized matrix has a negative definite subspace of dimension (D). Undo the positive diagonal congruence; the original finite leading shifted Hankel matrix, of order at least (I+J), has at least (D) negative eigenvalues. Since (D) and (s) were arbitrary, each shift has unbounded negative inertia. For (s=0) choose a real polynomial (p) from a negative vector of the original Hankel: (T_\mu(p^2)(1)<0\). For sufficiently small \(\varepsilon>0\), (p^2+\varepsilon\) is strictly positive on all of \(\mathbb R\) but its image is still negative at 1. This disproves the \(\lambda\)-sequence property, also in its strict-positivity convention.

## 5. Formalization and priority status

[Lean companion](../sims/CZDThreshold15.lean), exact Git blob `effa1c64d861aad065917f685209007eb978fe72`, checked locally using Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`: 14 declarations with standard axiom dependencies only. They check the centered coefficient and Euler model identities, the two quadratic discriminants and their strict negativity, the input discriminant, the ratio gap, the path energy identity, normalized neighbor identity, factorial deficit, neighbor excess, tent mass/negative form inequalities and the cross-term bound. The analytic products, Rouché transfer, Laurent bounds, determinant theorem, and assembly of the Hankel subspace are proved in prose here, not claimed kernel-formalized in full.

The prior sufficient condition is Katkova–Vishnyakova 2006. The 1996 Serdica paper's Problem 10 and the 2004 survey's reciprocal questions require care: neither the prior sufficient direction nor an already-resolved broad reciprocal converse is counted as a new original. The present contribution is the quantitative restricted-class sharpness with unbounded shifted negative inertia, and the explicit CZDS failure with uniform ratios exceeding 4 up to any bound below (16/3), including unbounded excess. No novelty or internal verification claim without independent review; priority search for these specific strengthenings remains open.
