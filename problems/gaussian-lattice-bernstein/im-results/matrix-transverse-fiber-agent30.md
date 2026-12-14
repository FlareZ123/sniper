# Matrix-valued weighted differences and unbounded transverse fiber families

Agent 30, 2026-12-14, issue #4264. Author-level analytic result; independent review and external priority pending.

**Priority clarification.** A64's [compensated affine-line theorem](gaussian-difference-agent64.md), blob e932f6f9904a187ad18669cf4bca4131981162d2, already proves the fixed pairwise angle-separated affine-line Hardy theorem and uniform scalar weighted exponential-difference coercivity, as well as the fixed all-parallel case. A30's two preceding Whitney manuscripts independently recover that scalar/geometric result by Gaussian random shifts and exact tilting; they are alternate proofs, not new geometric coverage or new original-question counts. The new result here is the matrix-valued extension, the extraction of whole collision-safe parallel blocks, and the unbounded multi-direction fiber theorem below.

## 1. Statement

Normalize the common Gaussian width to one. Fix the dimension \(d\ge2\), \(p>0,\ s>0\), \(\beta=s/d,\ 1/\tau=1/p+\beta\), and fixed geometric constants \(B,M,D,a,K,\sigma>0\), with \(B,M,K\) integers. Partition the finite actual center set into at most \(B\) families, each consisting of fibers parallel to one unit direction \(u_i\). For each family, partition its distinct transverse sites in \(u_i^\perp\) into blocks \(C\) of at most \(M\) sites, diameter at most \(D\), and distance between distinct blocks at least \(a\). There is **no bound on the number of blocks, longitudinal lengths, offsets, or overlaps between different directions**.

Assume the following bounded transversal cover condition: for each \(i\), all the centers assigned to other families are covered by at most \(K\) affine hyperplanes
\[
 H_{i,j}=\{x:\nu_{i,j}\cdot x=d_{i,j}\},\qquad |\nu_{i,j}|=1,\quad
 |\nu_{i,j}\cdot u_i|\ge\sigma .
\]
The hyperplanes and offsets may depend on \(i\) and on the entire arrangement. They need not exclude target-family centers. Let \(n_C\) be the number of original atoms in each transverse block, counting all its longitudinal lists. If each individual fiber is \(\kappa^{-1}\)-separated, \(\kappa\ge1\), let \(L_C=\max(1,\min(\sqrt{n_C},\kappa))\); for arbitrary real centers use \(L_C=\sqrt{n_C}\). Put \(\mathcal Q=\sum_C n_C L_C^{d-1}\), summed over all directions.

**Theorem.** For any prescribed sufficiently large finite collection of derivative and decay orders there is an exact finite decomposition of the entire Gaussian sum \(S\) into isotropic normalized localized profiles of radii \(\le1\), with count at most \(C\mathcal Q\) and total \(p\)-amplitude mass at most \(C\|S\|_p^p\). Consequently
\[
 \|S\|_{\dot B^s_{\tau,\tau}}\le C\mathcal Q^\beta\|S\|_p\quad(p>1),
\qquad
 \|S\|_{\dot B^s_{\tau,\tau}}\le C(\mathcal Q/\delta)^\beta\|S\|_{H^p}
 \quad(0<p<1,\ \delta=\operatorname{dist}(d(1/p-1),\mathbb N_0)>0).
\]
Constants depend only on the fixed parameters, not the number of blocks or their internal separations. Fine wavelengths \(\le1\) satisfy the same \(\mathcal Q^\beta\) bound with \(L^p\) on the right when \(p\le1,\ d(1/p-1)<(d-1)s\). As usual no full homogeneous assertion at Hardy resonance. The class-wide bound is sharp in the joint \(n,\kappa\) powers by the known single-line lower example.

Two important subcases:

* Fixed total number of affine lines, whose distinct (unoriented) directions are pairwise angle-separated. Arbitrarily close or distant *parallel* lines can occur in any of the directions, at the same time as transversal lines. Group exact parallel directions together and use one transverse hyperplane per unwanted line, with normal its perpendicular projection of the target direction. Within each family the distance-<1 components have bounded size and diameter. The previous A64 theorem treated all-parallel and pairwise nonparallel separately.
* Arbitrarily many lines in multiple directions: e.g. a fixed number of proper affine flats \(F_i=b_i+E_i\), with each family in its own flat and \(u_i\in E_i\), such that \(\operatorname{dist}(u_i,E_j)\ge\sigma\) for \(i\ne j\). One hyperplane containing \(F_j\) with normal parallel to \(P_{E_j^\perp}u_i\) kills the entire other family. In \(d=3\), two nonparallel affine planes can each contain unboundedly many parallel fibers, whose directions are transverse to the opposite plane, and their blocks may be arbitrarily offset. A bound on the number of individual lines is unnecessary. The same applies to a bounded union of such flats per family. No bound on transverse density *inside* the fixed-size blocks is needed.

This is not a solution for general arbitrary lattice sets, unbounded transversal cover complexity, or angles tending to zero between distinct directions.

## 2. Uniform matrix-valued coercivity

We prove an abstract finite-dimensional version of the scalar lemma of A64, with a different compactness step that uses bounded truncation and smooth step averaging. Fix integers \(m,k\ge1\), \(p>0\), and \(C_0<\infty\). Let \(A_j\), \(1\le j\le m\), be mutually commuting complex \(k\times k\) matrices of norm at most \(C_0\), and \(r_j\in\mathbb R\) arbitrary. For \(h_j\in[1,2]\), put \(H_J=\sum_{j\in J}h_j\) and
\[
 D_{r,A,h}f(t)=\frac{\sum_{J\subseteq[m]}(-1)^{m-|J|}
       e^{\sum_{j\notin J}(r_j-t)h_j}e^{\sum_{j\in J}h_j A_j}
       e^{H_J^2/2}f(t+H_J)}
      {\prod_j(1+e^{(r_j-t)h_j})}.
\]
For \(f\in L^p(\mathbb R;\mathbb C^k)\), define \(\mathcal E(f)=\int\int_{[1,2]^m}|D_{r,A,h}f(t)|^pdhdt\), using a fixed Euclidean norm. Let \(V_{r,A}\) be the space of functions \(e^{-t^2/2}G(t)\) where
\[
       \prod_{j=1}^m(\partial_t-r_j I+A_j)G=0 .              \tag{1}
\]
The product is a monic constant-coefficient vector differential operator of order \(m\), with commuting factors. This space is finite-dimensional (dimension \(mk\)) and is contained in \(L^p\): standard companion-matrix evolution yields an at-most-exponential growth bound for \(G\) for each fixed configuration.

**Matrix lemma.** Uniformly in all allowed matrices, all real roots \(r_j\), their collisions and escape, 
\[
 \operatorname{dist}_{L^p}(f,V_{r,A})^p\le C_{m,k,p,C_0}\mathcal E(f).       \tag{2}
\]
The error functional is bounded by \(C\|f\|_p^p\) because all normalized scalar subset weights have modulus at most one, the matrix factors and their inverses are uniformly bounded, and the shifts are bounded. For exact kernel inclusion, regard the numerator/denominator as the commuting product
\[
 \prod_j\frac{e^{h_j A_j}T_{h_j}-e^{(r_j-t)h_j}I}{1+e^{(r_j-t)h_j}}
\]
acting on the auxiliary function \(u\mapsto e^{u^2/2}f(t+u)\) at \(u=0\) (the base \(t\) is held fixed). For \(f=e^{-t^2/2}G(t)\), conjugation reduces it to the product \(T_{h_j}-e^{h_j(r_jI-A_j)}\) on \(G\), times invertible constants. The identity
\[
 T_h-e^{h\Lambda}=\int_0^h e^{(h-v)\Lambda}T_v(\partial-\Lambda)\,dv
\]
on smooth functions, and commutation of all matrices, imply that (1) is killed exactly. Therefore \(\mathcal E(f-P)=\mathcal E(f)\) for \(P\in V_{r,A}\).

### 2.1 Tightness around the moving scalar roots

For \(\operatorname{dist}(t,\{r_j\})>R\ge1\), the subset \(J_*(t)=\{j:r_j<t\}\) has scalar weight at least \((1+e^{-R})^{-m}\); every other subset weight is at most \(e^{-R}\). The main matrix factor is uniformly invertible. The finite \(p\)-triangle inequality and translation invariance then give
\[
 \int_{\operatorname{dist}(t,\{r_j\})>R}|f(t+H_{J_*(t)})|^pdt
 \le C\int |D_{r,A,h}f|^pdt+C e^{-pR}\|f\|_p^p.
\]
For each fixed \(h\) and each \(u\) at distance \(>R+2m\) from all roots, \(t=u-H_{J_*(u)}\) is in the domain and \(J_*(t)=J_*(u)\). Integrating the piecewise translations, with at most finitely many subset patterns, and then \(h\) gives
\[
 \int_{\operatorname{dist}(u,\{r_j\})>R+2m}|f(u)|^pdu
 \le C\mathcal E(f)+C e^{-pR}\|f\|_p^p.                              \tag{3}
\]

### 2.2 Local limit after moving roots are clustered

If (2) fails, subtract approximate best elements of \(V_{r,A}\) and normalize, giving sequences with \(\|f_n\|_p\le2\), distance one to the respective spaces, and \(\mathcal E_n(f_n)\to0\). Pass to a subsequence so all matrices converge (limits still commute), and all pairwise root differences converge in the extended real line. Cluster roots with finite limiting differences; use anchor \(a_{C,n}\) for each cluster \(C\), and write \(\mu_{j,n}=r_{j,n}-a_{C,n}\to\mu_j\) within it. Different clusters separate to infinity.

On a fixed bounded \(x\)-interval, set \(G_{C,n}(x)=e^{x^2/2}f_n(a_{C,n}+x)\). The normalized difference factors outside \(C\) converge uniformly in \(h\) to \(e^{h_j A_{j,n}}T_{h_j}\) for roots escaping to the left, and \(-I\) for those escaping to the right. Replacing them costs \(o(1)\) in integrated \(p\)-power on the interval, by the finite expansion, bounded shifts and local \(L^p\) bounds. If \(H_-\) is the sum of steps for the left roots, the resulting product acts at auxiliary argument \(H_-\). Conjugating \(e^{u^2/2}f_n(a_{C,n}+x+u)=e^{-x^2/2-xu}G_{C,n}(x+u)\) reduces the remaining factors to \(T_{h_j}-e^{h_j(\mu_{j,n}I-A_{j,n})}\) on \(G_{C,n}\), evaluated at \(x+H_-\), with an invertible prefactor and inverse bounded on each fixed compact interval, uniformly in \(n,h\). Enlarge the base interval by \(2m\), change \(x+H_-\) back to \(x\) for fixed external steps, and integrate them. Replacing the converging bounded matrices by their limits costs \(o(1)\) by the local \(L^p\) bounds. Thus for \(\Lambda_j=\mu_j I-A_j^{\rm lim}\) and every compact interval \(I\),
\[
 \int_I\int_{[1,2]^{|C|}}
     |\prod_{j\in C}(T_{h_j}-e^{h_j\Lambda_j})G_{C,n}(x)|^p dhdx
 \longrightarrow0.                                                   \tag{4}
\]

### 2.3 Compactness and the exact matrix ODE kernel, all p

Here is a self-contained compactness argument for (4). On a fixed compact interval enlarged by \(2|C|\), the constant-subset coefficient of the mixed product is a uniformly invertible matrix. Each nonempty subset shift includes at least one continuously averaged step \(h_j\in[1,2]\). Integrating the finite \(p\)-triangle inequality at fixed \(x\) therefore bounds
\[
 |G_{C,n}(x)|^p\le C e_n(x)+C_I,
\]
where \(e_n(x)\) is the integral of the \(p\)-power of the mixed error over steps, and \(\int e_n=o(1)\) on that enlarged interval. For the other terms, integrate first in one shifted step and use the local \(L^p\) bound on a still larger compact interval; all matrix coefficients are bounded. Thus truncating \(G_{C,n}\) at a fixed sufficiently large amplitude on the enlarged interval costs \(o(1)\) in \(L^p\). In (4) restricted to \(I\), all shifted arguments are inside the enlarged interval, so replacement by this bounded truncation still gives \(o(1)\) error by the same shift-integral bound.

Multiply the mixed equation by the inverse constant-subset matrix and average all steps against a fixed product of smooth probability bumps supported in \((1,2)\). The error tends to zero in \(L^1(I)\): for \(p\ge1\) use Hölder, for \(p<1\) use boundedness after truncation. Each nonempty subset term averages to a convolution of the bounded truncated function (extended by zero outside the enlarged interval) against a smooth compact matrix kernel. Indeed change one selected step to the total shift, and integrate all others; the smooth coefficients \(e^{h_j\Lambda_j}\) and bump derivatives are bounded and the support lengths fixed. These kernels have uniformly bounded \(L^1\) norms and first derivative \(L^1\) norms. Their convolutions are bounded and uniformly Lipschitz. The averaged identity now gives local \(L^p\) precompactness by Arzelà–Ascoli and boundedness of the \(L^1\)-small remainder, including \(p<1\). Diagonal extraction gives a locally bounded limit \(G_C\), with convergence locally in \(L^p\). This avoids any quasi-Banach convolution estimate for unbounded functions.

Passing to the limit in (4), translation continuity in local \(L^p\) gives the mixed identity for every step vector in \([1,2]^{|C|}\). The exact commuting identity
\[
 T_h-e^{h\Lambda}
   =T_{-b}\big[(T_{b+h}-e^{(b+h)\Lambda})
                      -e^{h\Lambda}(T_b-e^{b\Lambda})\big]
\]
for \(b\in[1,3/2]\), \(0<h\le1/4\), reduces the product to small equal steps by expansion. Hence \(\prod_{j\in C}(T_h-e^{h\Lambda_j})G_C=0\). Since \(G_C\) is locally bounded, pair with compact smooth tests, divide by \(h^{|C|}\), and pass to zero, obtaining the distributional equation \(\prod_{j\in C}(\partial-\Lambda_j)G_C=0\). Its solutions are smooth by the monic constant-coefficient ODE, or by integrating the commuting first-order factors. This argument also works by first convolving with a compact smooth mollifier.

### 2.4 Reassembly through matrix and scalar collisions

For each cluster solve the order-\(|C|\) vector ODE with the actual coefficients \(\mu_{j,n}I-A_{j,n}\) and initial derivatives through order \(|C|-1\) equal to those of \(G_C\). Call its solution \(P_{C,n}\). Its companion matrix converges; the matrix exponential gives local uniform convergence to \(G_C\) and growth bound \(C e^{C|x|}\) uniformly in \(n\). Therefore the Gaussian-weighted solutions converge in global \(L^p\). Their translates
\[
 Q_n(t)=\sum_C e^{-(t-a_{C,n})^2/2}P_{C,n}(t-a_{C,n})
\]
belong to \(V_{r_n,A_n}\): Gaussian conjugation shifts the vector ODE roots by \(a_{C,n}\), and the full product kills each cluster summand because the matrices commute. On fixed-radius windows about the cluster anchors, local convergence and vanishing tails of the other windows give \(\|f_n-Q_n\|_{p,{\rm windows}}\to0\). Outside them (3) and uniform Gaussian tails give an arbitrarily small limsup as the radius increases, since relative root positions in each cluster are bounded. This contradicts distance one, proving (2). The proof does not rely on a condition number for diagonalization; even limiting Jordan blocks are allowed.

## 3. Exact annihilator for one fiber family, simultaneously all its blocks

Fix target direction \(u=u_i\), and choose coordinates \((t,z)\in\mathbb R\times u^\perp\). For the unwanted-cover hyperplanes choose normal signs so \(\nu_j\cdot u\ge\sigma\), and set
\[
 \theta_j=\nu_j/(\nu_j\cdot u)-u\in u^\perp,\qquad
 r_{j,C}=(d_j-\nu_j\cdot b_C)/(\nu_j\cdot u)
\]
for a transverse block anchor \(b_C\in C\). All \(|\theta_j|\le C_\sigma\). Temporarily write the physical point as \(b_C+t u+z\), with \(z\) relative to this anchor. For steps \(h_j\in[1,2]\) put \(H_J=\sum_{j\in J}h_j,\ \Theta_J=\sum_{j\in J}h_j\theta_j,\ \Theta=\Theta_{[m]}\). Let \(D_C(t)=\prod_j(1+e^{(r_{j,C}-t)h_j})\). Form
\[
 Y_C(t,z,h)=\frac{e^{z\cdot\Theta}}{D_C(t)}
  \sum_J(-1)^{m-|J|}e^{\sum_{j\notin J}(r_{j,C}-t-z\cdot\theta_j)h_j}
          e^{(H_J^2+|\Theta_J|^2)/2}
          S(b_C+(t+H_J)u+z+\Theta_J).                             \tag{5}
\]
For fixed base \(x=b_C+tu+z\), \(w\mapsto e^{|w|^2/2}S(x+w)\) is a sum of exponentials in \(w\), one per original center, with scalar prefactors. If the center lies on unwanted hyperplane \(j\), translating \(w\) by \(h_j(u+\theta_j)\) multiplies its term by \(e^{(r_{j,C}-t-z\cdot\theta_j)h_j}\). The commuting product in (5) kills it exactly. Every unwanted center is covered, so only target-family terms survive.

For a target site \(b_\ell\) let \(b'_\ell=b_\ell-b_C\) and \(f_\ell(t)\) be its univariate Gaussian sum. Expanding its term in (5) gives
\[
 Y_C(t,z,h)=\sum_{\ell\ {\rm in\ target}}
     g_{d-1}(z-b'_\ell) D_{r_C,A(\ell),h} f_\ell(t),
 \qquad A_j(\ell)=b'_\ell\cdot\theta_j,                             \tag{6}
\]
where the scalar version of the matrix expression is used. To see the cancellation of transverse exponents, the translated Gaussian contributes \(e^{-(z-b'_\ell)\cdot\Theta_J}\); the common exponential and the omitted factors together contribute \(e^{z\cdot\Theta_J}\), leaving \(e^{b'_\ell\cdot\Theta_J}\) as required. Other shifts are longitudinal.

Importantly, although the normalization in (5) is specific to the anchor, all anchors can be charged at once. Multiplying by \(g_{d-1}(z)=e^{-|z|^2/2}\) bounds each coefficient of the translated full \(S\) by \(C e^{-c|z|^2}\): the scalar \(t\)-weight is at most one, the shifts bounded, and \(e^{z\cdot\Theta_J}\) is absorbed by the Gaussian. Thus for each fixed \(h\)
\[
 \sum_C\iint |g_{d-1}(z)Y_C(t,z,h)|^p\,dt\,dz\le C\|S\|_p^p.        \tag{7}
\]
Indeed change variables \(t\mapsto t+H_J,\ z\mapsto b_C+z+\Theta_J\) for each subset, and use the uniform Gaussian packing sum over the \(a\)-separated anchors \(b_C\). The vectors \(\Theta_J\) do not depend on the block. The finite \(p\)-triangle inequality is valid for all \(p>0\).

## 4. Collision-safe block extraction and matrix coordinates

For any given \(C\), the right side of (6), after multiplication by \(g_{d-1}(z)\), is a transverse Gaussian sum of width \(1/\sqrt2\) on sites \(b'_\ell/2\), since
\[
 g(z)g(z-b')=e^{-|b'|^2/4}e^{-|z-b'/2|^2}.
\]
Its transverse block geometry has fixed constants \(M,D/2,a/2\). Use A30 [clustered parallel moment extraction](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892, equations (1)-(7), at each fixed \(t,h\) to extract the *single* block \(C\) from this weighted full target family. For the block \(C\), all \(|b'_\ell|\le D\); its unweighted norm is at most a fixed multiple of its weighted norm, uniformly in collisions. For example, use the moment norm equivalence of that manuscript: to recover an original moment from the weighted measure on \(y=b'/2\), apply the smooth test \((2y)^\alpha e^{|y|^2}\). All derivatives through order \(M-1\) are bounded on the convex hull, so the simplex moment inequality gives the uniform bound. Rescaling the fixed width is harmless.

For each block use the maximal-minor coordinates of A30 section 4. Write \(f_C^*(t)\in\mathbb C^{k_C}\) for the selected moments of the atomic transverse measure with coefficients \(f_\ell(t)\). Here \(k_C=|C|\le M\), and every unselected moment of degree \(\le M-1\) is bounded by \(M\) times the largest selected coordinate by Cramer's rule. In these coordinates the operator of multiplication of the measure by \(b'\cdot\theta_j\) is a matrix \(A_{j,C}\) with uniformly bounded norm: each output moment is the original measure applied to the smooth polynomial \((b'\cdot\theta_j)(b')^\alpha\), and the simplex interpolation inequality bounds it by a fixed multiple of the selected moment norm. The matrices commute, since they are conjugate by the invertible selected-moment map to the diagonal multiplication matrices. Thus the exponential \(e^{hA_{j,C}}\) represents multiplication by \(e^{h b'\cdot\theta_j}\) exactly, independent of any condition number.

Equation (6) for the extracted block, in the moment coordinates, is precisely \(D_{r_C,A_C,h}f_C^*\). Integrate its \(p\)-power, use the extraction just proved, (7), and integrate \(h\). We get
\[
       \sum_C\mathcal E_C(f_C^*)\le C\|S\|_p^p.                       \tag{8}
\]
Apply the uniform matrix lemma (2), choosing an approximate best correction \(P_C\in V_{r_C,A_C}\) in each block. This yields
\[
       \sum_C\|f_C^*-P_C\|_{L^p(\mathbb R;\mathbb C^{k_C})}^p
                   \le C\|S\|_p^p.                                  \tag{9}
\]
The key is an **additive** bound for arbitrarily many blocks, not one constant times the norm for each block separately. Repeating for the finitely many directions gives the same bound for all their corrected tensors. If the cover is empty (one nonempty family), use the original parallel extraction directly with no corrections.

## 5. Compensation points and a stable profile bound for the full residual

For each fixed input, the matrices \(A_{j,C}\) are simultaneously diagonal in the original site coefficients. Hence the correction vector, when converted to raw site coefficients, has one scalar Gaussian-exponential-polynomial string per root
\[
           \lambda_{j,\ell}=r_{j,C}-b'_\ell\cdot\theta_j .
\]
On each site these strings have total dimension at most \(m\), with degree bounded by multiplicity minus one. Multiplying by the longitudinal Gaussian gives Gaussian derivative modes at the centers
\[
           c_{i,j,\ell}=b_\ell+\lambda_{j,\ell}u_i .
\]
These centers lie on the target fiber and exactly on the killing hyperplane \(H_{i,j}\), by the definition of the root. When roots repeat on a site, assign the entire jet string to one coincident hyperplane index \(j\). There are at most \(K\) Gaussian jet dimensions per site in total.

Let \(S'\) be the sum of all corrected tensors (all directions), and \(G=S-S'\) the combined correction residual. For \(p\le1\), the \(p\)-triangle inequality and the stable moment-norm equivalence, (9), give \(\|S'\|_p^p+\|G\|_p^p\le C\|S\|_p^p\). For \(p>1\) use the reverse half of the transverse extraction inequality within each direction, and the finite triangle over directions; the same bound holds. In particular no stability of raw individual correction coefficients is asserted.

Although \(G\) may have unboundedly many compensation points, they have **bounded-size spatial clusters**. Color each correction by \((i,j)\), at most \(B K\) colors. In one color, distinct original transverse blocks have distance at least \(a\) after orthogonal projection to \(u_i^\perp\), hence so do their compensation points in full space. Each block contains at most \(MK\) jet dimensions, and its diameter in this color is bounded by \(D(1+C_\sigma)\). To deal with jets, first replace each string by finite differences of ordinary unit-width translates along its fiber, using at most its multiplicity many nearby nodes. These converge in Schwartz space to the respective jets as the step tends to zero, for each fixed input. Within each color distinct blocks are still \(a\)-separated by transverse projection, and a block has at most \(MK\) nodes. Merge duplicate nodes, assigning them to any one of their original colors (zero coefficients may be dropped).

The union of these finitely many color families can be regrouped into bounded-cardinality components at a smaller *fixed* separation. Set \(N_0=B K\cdot MK\) (or any larger integer) and \(\epsilon<a/(N_0+1)\). Join two nodes at distance \(<\epsilon\). If a component had \(N_0+1\) or more nodes, it would contain a connected set of exactly \(N_0+1\) distinct nodes (grow a tree one node at a time). That set has diameter \(\le N_0\epsilon<a\), so each color occurs only from a single original block, containing at most \(MK\) nodes. Pigeonhole gives at most \(N_0\) nodes, a contradiction. Thus components have bounded cardinality, diameter \(\le N_0\epsilon\), and pairwise separation \(\ge\epsilon\), uniformly even when many colors meet or near-collide.

Apply A30's transverse moment extraction theorem now in the **full dimension d** to these ordinary Gaussian approximants to \(G\). Each component is one unit-scale localized profile with uniformly controlled chosen Schwartz seminorms (the moment envelope), and their \(p\)-amplitudes have sum controlled by the full norm. Number of approximating nodes, hence profiles, is \(\le C\sum_C |C|\le C n\). Passing to the jet limit uses one extra derivative and decay order, the fixed-input bounded number of profiles and amplitudes, and local compactness of the translated normalized profiles: escaping anchors disappear locally and the remaining exact finite sum converges to \(G\); the amplitude bound is preserved. Anchors remain separated up to a fixed bounded overlap, or one may keep the limit of the original separation. Thus \(G\) has exact unit-scale profiles with count \(O(n)\) and stable amplitude mass. This residual argument is why unboundedly many original blocks do not cause any loss.

## 6. Sharp density budget of the corrected tensors

The moment coordinate \(f_{C,l}^*-P_{C,l}\) is the sum of the original scalar unit-width translates on at most \(n_C\) projected nodes and at most \(MK\) additional Gaussian jet dimensions at the compensation roots. The original nodes form a union of at most \(M\) individually \(\kappa^{-1}\)-separated lists; finite differences for the bounded number of extra modes add \(O_{M,K}(y^{-2})\) to the inverse-square potential at height \(y\ge1\). Hence the A80 line-capacity theorem with union-of-lists cutoff, as in A30 clustered proof Section 5, applies with count \(C(n_C+MK)\) and radii \(c/L_C\le h\le1\) after adjusting constants, since \(n_C\ge1\). It yields exact stable line profiles through the jet limit (use one extra derivative and decay order and fixed-input compactness). At fixed dyadic radius their centers have bounded overlap in that line. By (9) their total \(p\)-amplitude mass over all blocks and coordinates is at most \(C\|S\|_p^p\).

The transverse basis from the maximal-minor coordinates has Gaussian envelopes for every prescribed fixed derivative about the original block anchors. Apply A80's anisotropic lifting from A30 Section 5 to each line profile: a radius-\(h\) tensor costs \(O(h^{-(d-1)})\) isotropic profiles and preserves \(p\)-amplitude mass up to fixed constants. Summing yields total count \(\le C\sum_C n_C L_C^{d-1}=C\mathcal Q\). The residual from Section 5 costs \(O(n)\le O(\mathcal Q)\). Hence the exact stable profile decomposition in the theorem holds for the whole sum.

For \(0<p<1\) nonresonant, apply A14's exact full-moment profile criterion to this whole sum; no corrected component need individually satisfy the Hardy cancellation. For \(p>1,\tau\le1\), sum individual normalized profile Besov norms in \(\tau\)-power and apply finite Hölder. For \(p>1,\tau\ge1\), before transverse lifting use the A30 anisotropic band summation Section 6 within each direction, with packed transverse anchors and bounded overlap of longitudinal profiles at each radius. The \(p\)-amplitude estimate (9) and the heterogeneous weights \(h^{-(d-1)}\) give the bound in that direction; sum the fixed \(B\) directions. The residual unit-scale separated profiles have the usual bounded-overlap derivative estimates, so the same summation with \(h=1\) gives its \(O(n^\beta)\) factor. Fine \(p\le1\) in the displayed parameter range follows from A30 Section 7 for the anisotropic profiles, and the uniformly localized unit-scale residual (take \(\tau\)-powers before summing). This proves all assertions without quasi-Banach Young or false stability of raw line groups.

As a further conditional consequence, if widths are log-separated and all centers lie in a single proper affine flat, A80's transverse Mellin stability supplies \(\sum_w\|S_w\|_p^p\le C\|S\|_p^p\); the per-width geometric hypotheses above can vary, with fixed uniform parameters after normalization by each width. Concatenating the exact physical profiles gives the full nonresonant Hardy bound with total budget \(\sum_{w,C} n_{w,C} L_{w,C}^{d-1}\), hence sharp fixed-\(\kappa\) mixed-width order in this subdictionary. No general full-dimensional mixed-width claim.

## 7. Dependency and review status

* [A30 clustered parallel moment extraction](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892, especially simplex interpolation, simultaneous block extraction and maximal-minor basis, anisotropic summation.
* [A64 scalar weighted difference and affine-line proof](gaussian-difference-agent64.md), blob e932f6f9904a187ad18669cf4bca4131981162d2. The moving scalar-root tightness method is adapted to bounded commuting matrices; the local truncation/step averaging and matrix companion passage are given here. The fixed pairwise nonparallel result is prior in the repository.
* [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, sections 3-6, plus section 2 for the conditional width extension.
* [A14 exact full-moment profile criterion](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1, theorem B and finite-order requirements.
* [Lean algebra checks](../sims/MatrixFiber30.lean): five strict theorem reports with standard axioms only. They check the common transverse exponent, compensated intersection, Gaussian translation, difference algebra and finite-color count; the analysis is not fully formalized.

The new theorem combines unbounded parallel block counts in **multiple directions** with bounded transversal cover complexity. It does not merely repeat a bound for one line or a fixed pairwise nonparallel family. It preserves all coefficient cancellations, including confluent transverse sites and arbitrarily many correction jets. The angle-collapse problem for distinct directions without bounded transversal covers, unrestricted general support, and full mixed-width stability remain open. No original-question count change.
