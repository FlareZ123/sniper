# Fixed-number signed Newtonian Bernstein constants: all-dimensional finiteness classification

Agent 93, 2026-12-12. Author-level theorem and full proof; independent review requested.
This supplements the verified negative answers to the original universal n^{s/(d-1)} conjectures, not another original-question count. The sharp growth in n away from resonance is NOT claimed.

## 1. Statement

Let d=m+1>=3, b=m-1, and let G be an arbitrary complex linear combination of a constant and at most n>=1 Newtonian kernels |z-y_i|^{-b}, with |y_i|>1. Let f be its boundary trace on S^m. Fix s>0.

* For 1<p<infinity, put 1/tau=1/p+s/m. Then
  ||G||_{B^s_{tau,tau}(H)} <= C(d,s,p,n)||G||_{H^p}
  with a finite constant independent of all coefficients and pole configurations, **if and only if p != p_* = m/(m-1)**. At p=p_* the quotient is unbounded even for n=1.
* For 1/tau=s/m, the estimate ||G||_{B^s_{tau,tau}(H)} <= C(d,s,n)||G||_{BMOH} holds with finite constant for every fixed n and d>=3.
* Quantitatively, define the boundary constant K_n(p,s) as the supremum of ||f||_{B^s_{tau,tau}(S^m)}/||f||_{L^p(S^m)} over these nonzero traces. For fixed d,s,n, as p approaches p_* from either side,
  K_n(p,s) is comparable to |m/p-b|^{-s/m}.
  The upper and lower constants are uniform on a sufficiently small punctured neighborhood of p_*. This parameter-uniform assertion is for the displayed boundary norms; no uniform equivalence constant for the particular harmonic Besov norm is assumed.

Together with the separate planar finite-p theorem (Agent93) and planar one-pole BMO obstruction (Agent52), this classifies fixed-n finiteness in all the dimensions and p-ranges of the original Hardy and BMO questions. The previously proved n^s lower bound for signed sums in higher dimensions and sharp positive-cone results remain distinct. The constants in the present proof can grow very rapidly with n.

Use the standard dyadic spectral norm: P_0 is the constant projection, P_j for j>=1 has multiplier phi(l/2^{j-1}) on spherical harmonics of degree l, where phi is a fixed nonnegative smooth cutoff supported in [1/2,2] and bounded below on [3/5,5/3]. The norm is (sum_j 2^{js tau}||P_j f||_tau^tau)^{1/tau}. Ivanov--Petrushev (2020), Definition 3.2 and Theorems 3.5, 3.7, identify the harmonic and boundary Besov norms and, for p>1, harmonic Hardy and boundary L^p norms. Their BMO paper (arXiv:2502.14680), Theorems 6.2 and 6.4, provides the Besov and full (mean-inclusive) BMO trace equivalences. We prove boundary estimates directly.

## 2. Stereographic reduction

Write xi(x)=(2x/(1+|x|^2), (|x|^2-1)/(1+|x|^2)), x in R^m. For an exterior pole y=(y',y_d), set A=|y-e_d|^2, a=2y'/A, h=(|y|^2-1)/A>0. Direct expansion gives

    |xi(x)-y|^2=A (|x-a|^2+h^2)/(1+|x|^2).

Indeed the numerator of the left side over denominator 1+|x|^2 is A|x|^2-4x.y'+C, C=|y+e_d|^2, and AC-4|y'|^2=(|y|^2-1)^2. In particular with w(x)=(1+|x|^2)^{b/2},

    F(x)=w(x)^{-1}f(xi(x))=sum_{i=1}^N c_i Q_i(x)^{-b/2},
    Q_i(x)=|x-a_i|^2+h_i^2, h_i>0, N<=n+1.

The constant term becomes a term with a_i=0,h_i=1. Zero coefficients may be retained. Use two opposite stereographic charts and a fixed smooth partition of unity subordinate to their |x|<2 images. All Euclidean estimates below are on fixed bounded chart regions. The chart map and w, w^{-1} and their derivatives are uniformly bounded there, the area Jacobian bounded above and below by positive constants. In particular ||F||_{L^p(B(0,12))}<=C||f||_p. No parameter restriction or separation condition on the transformed a_i,h_i is imposed.

## 3. Uniform multivalence and local analytic estimates

We require one classical complex-analytic fact: Biernacki's coefficient bound for D-valent analytic functions on a disk, e.g. Theorem 2.1 of Batenkov--Yomdin, *Taylor Domination, Difference Equations, and Bautin Ideals*, arXiv:1411.7629. On the unit disk, the Taylor coefficient of degree l>D is bounded by (A(D)l/D)^{2D} times the maximum absolute coefficient of degrees 1 through D. Constants are included separately.

Here every univariate restriction used below, on a domain carrying analytic branches, is either constant or of valency bounded in terms of N,b only. To verify this without any assumption about independent radicals, consider
    g(z)=c+sum_i P_i(z) Q_i(z)^{-k_i/2},
    deg Q_i<=2, deg P_i<=2, k_i in {b,b+2}.
This includes the restrictions of F and F-c, partial derivatives of F, and z times a partial derivative along a radial line (the latter can have quadratic numerator). All Q_i are nonzero on the domain in question. Take W=product_i Q_i^{b+2}, let t_i=W P_i Q_i^{-k_i/2}. Then t_i^2 is a polynomial of degree at most 4N(b+2)+4. Form
    product_{sigma in {+1,-1}^N} (W(u-c)-sum_i sigma_i t_i).
Invariance under every individual sign flip makes the expression polynomial in W(u-c) and the t_i^2, so it is a polynomial in z,u. Its z-degree at fixed u is bounded by D=(2N(b+2)+2)2^N, by assigning each factor weight at most 2N(b+2)+2. At any fixed z_0 with W(z_0)!=0 it is a nonzero polynomial in u (leading coefficient W(z_0)^{2^N}). Therefore only finitely many u can give an identically zero polynomial in z. All other u have at most D preimages, including multiplicity. For an exceptional u, more than D preimages of a nonconstant analytic branch would persist for nearby nonexceptional values by Rouche's theorem applied to finitely many disjoint small disks. Hence the bound also holds there. This argument remains valid if Q_i share roots, some coefficients vanish, branches have dependencies, or the restriction is constant.

**Disk lemma.** If g is constant or D-valent on the unit disk, its sup on any fixed smaller disk is bounded by a constant times its mean absolute value on any fixed real interval of positive length inside that disk. Here and below we use closed smaller disks. To see this, for 0<beta<alpha<1, Cauchy's estimates for the first D coefficients on radius beta, followed by Biernacki's polynomial-in-l bound, yield M(alpha)<=C M(beta), where M(r)=max_{|z|<=r}|g(z)|. Normalize M(beta)=1, with beta chosen to contain the interval and the desired smaller disk. If the asserted control failed, a sequence with interval L^1 tending to zero would have a locally uniformly converging subsequence on a disk of radius alpha>beta, by the bound just proved and Montel. Its analytic limit vanishes on the interval but has M(beta)=1, a contradiction. Constants satisfy the same inequalities. Rescaling and Holder's inequality give L^p interval control for p>=1, uniformly for p in compact subsets of [1,infinity).

**Annulus lemma.** If g is analytic and constant or D-valent on R/4<|z|<4R, then
    max_{|z|=R}|g(z)| <= C (R^{-1}int_{R/2}^{2R}|g(r)|^p dr)^{1/p}, p>=1.
For the sup version one may replace the right side by C sup_{R/2<=r<=2R}|g(r)|. Proof: apply the disk lemma first on the disk of radius R/4 centered at R, using a real interval centered there of length R/16 to control the sup on the concentric disk of radius R/8. Cover the circle by a fixed finite chain of disks with centers on it, consecutive centers at distance <=R/32. The disk of radius R/32 at the next center lies inside the already controlled disk of radius R/8. The doubling estimate with radii R/32,R/8,R/4 controls the new disk. Iterate around the circle. All constants depend only on D and fixed radius ratios.

Put
    rho(x)=min(1,min_i sqrt(Q_i(x))).
This is positive and 1-Lipschitz. In the complexification Q_i(z)=sum_l(z_l-a_{i,l})^2+h_i^2, for complex displacement u with Euclidean norm <=rho(x)/5 one has
    |Q_i(x+u)-Q_i(x)| <= 2|x-a_i||u|+|u|^2 <= (2/5+1/25)Q_i(x)<Q_i(x)/2.
Thus the real-positive branches extend holomorphically to a polydisk of radius rho(x)/(5 sqrt(m)) at x. Iterating the disk lemma coordinate-by-coordinate and applying Cauchy's estimates gives the following local form: on a real cube of side ell with ell sufficiently small compared with rho throughout its fixed enlargement,
    sup_{2Q}|partial^gamma F| <= C_gamma ell^{-|\gamma|-m/p}||F||_{L^p(8Q)}.             (3.1)
For details, center at each x in 2Q and take a polydisk of radius 2ell, with real intervals of radius ell/2 contained in 8Q. Control the smaller polydisk of radius ell/2 using the disk lemma successively in the m coordinates, integrating the right sides (or first using L^1, then Holder over the product intervals). Cauchy estimates at the center give (3.1). The same statement with p=1 applies to F-c for any constant c and to each partial derivative of F; for the latter we may use the real sup instead of its mean. These are parameter-uniform estimates even when poles coalesce and coefficients nearly cancel.

## 4. Pole-free radial annuli: Hardy estimate and precise resonance

For a fixed relevant center a_j (|a_j|<=4), direction theta in S^{m-1}, and complex variable z, consider g_theta(z)=F(a_j+z theta). For each term, the two roots of its denominator Q_i(a_j+z theta) are
    (a_i-a_j).theta +/- i sqrt(|a_i-a_j|^2+h_i^2-((a_i-a_j).theta)^2).
Both have modulus S_i=sqrt(|a_i-a_j|^2+h_i^2), independent of theta. In any annulus containing no such modulus, every term has a single-valued analytic branch matching the real-positive power on the positive real axis. If |z|<S_i, factor Q_i=S_i^2(1-z/z_+)(1-z/z_-); the two binomial series yield nonnegative powers. If |z|>S_i, factor Q_i=z^2(1-z_+/z)(1-z_-/z); integer b gives z^{-b} times an analytic series in 1/z. The positive real branch is obtained in both cases (conjugate factors), even when b is odd. Consequently the Laurent series of g_theta on a pole-free annulus has exponents only
    j>=0 or j<=-b.                                                        (4.1)

Let r_k=2^{-k}, k>=0, E_k={x:r_k/4<=|x-a_j|<=4r_k}, and L_k=||F||_{L^p(E_k)}. These shells lie in B(0,12) and overlap at most fivefold away from null boundaries. Call k bad if some S_i lies in [r_k/16,16r_k]. There are at most 9N bad indices. The other indices decompose into at most 9N+1 contiguous good runs. For each run [a,c], the union of radial annuli r_k/4<|z|<4r_k is pole-free, and their Laurent series is the same throughout the connected union. The final infinite run has only outside roots (nonnegative Laurent exponents).

Set alpha=m/p and M_k=sup_{|z|=r_k}(int_{S^{m-1}} |r_k^alpha g_theta(z)|^p dtheta)^{1/p}. The annulus lemma (pointwise in theta) and polar integration imply M_k<=C L_k at every good index. Indeed r^{m-1} is comparable to r_k^{m-1} on [r_k/2,2r_k], and raising the annulus lemma to p and integrating yields the claimed bound; it actually bounds the L^p norm in theta of the pointwise sup. For Laurent coefficient functions v_j(theta), Cauchy's formula and Minkowski (p>1) give
    ||v_j||_p <= M_k r_k^{-j-alpha}                                     (4.2)
on every good circle in the run.

For 1<p<infinity we have 0<alpha<m=b+1. If alpha!=b then by (4.1) every occurring j satisfies |j+alpha|>=epsilon>0, where epsilon=min(alpha,|alpha-b|,m-alpha)>0. On a finite run [a,c], apply (4.2) at a to terms with j+alpha>0, and at c to terms with j+alpha<0. For a+4<=k<=c-4, all radii in E_k obey r/r_a<=1/4 and r_c/r<=1/4. The positive and negative geometric series therefore give
    L_k <= C [2^{-epsilon(k-a)} M_a + 2^{-epsilon(c-k)} M_c].             (4.3)
For example, after multiplying by r^alpha the first series is bounded by M_a sum_{j+alpha>0}(r/r_a)^{j+alpha} <= 2M_a(r/r_a)^epsilon; the second similarly. Integrate over a bounded interval in log r, since r^{m-1}dr times r^{-alpha p} is dr/r. Endpoint shells (at most eight per run) are bounded directly by ||F||_{L^p(B(0,12))}. For an infinite run there is no second series; take only the outer endpoint. Bad shells also have the direct bound. Summing the geometric estimates with any exponent q>0 proves
    sum_{k>=0} L_k^q <= C ||F||_{L^p(B(0,12))}^q.                         (4.4)

For the sharp blow-up estimate near alpha=b, remove the single Laurent term v_{-b} z^{-b} on each good run. On the interior indices (a+4 through c-4), all other exponents have |j+alpha|>=1/2 if |delta|=|alpha-b|<1/2. Estimate their combined shell norms by (4.3) with epsilon=1/2, uniformly over p in a fixed compact neighborhood of p_* and q in a positive compact interval. The remainder shell norms then have both ell^p and ell^tau bounds by C||F||_p. By the triangle inequality and bounded overlap, the removed term's shell-norm sequence has ell^p bound C||F||_p as well. That sequence is exactly
    A 2^{-k delta},  A=||v_{-b}||_{L^p(S^{m-1})}(int_{1/4}^4 u^{p delta-1}du)^{1/p}.
If there is no such term it is zero. On any contiguous finite interval this geometric sequence, ordered from largest to smallest, has ell^tau/ell^p ratio at most
    (1-2^{-|delta|p})^{1/p}/(1-2^{-|delta|tau})^{1/tau}.
Indeed for length L the extra factor is
    (1-2^{-|delta|tau L})^{1/tau}/(1-2^{-|delta|p L})^{1/p}<=1,
because tau<p and both bases are in [0,1]. An infinite interval with a nonzero term is allowed only if its ell^p norm is finite; the same bound follows by passage to the limit (in fact our final infinite run has no negative exponent). The displayed ratio is at most C |delta|^{1/p-1/tau}=C |delta|^{-s/m}, uniformly near p_*. Summing over the bounded number of runs, with endpoint and bad shells as before, yields
    (sum_k L_k^tau)^{1/tau} <= C |delta|^{-s/m}||F||_{L^p(B(0,12))}.      (4.5)
All uses of summation for tau<1 use (x+y)^tau<=x^tau+y^tau, not a false norm triangle inequality.

## 5. BMO: remove the exponent zero by differentiation

Use B=||f||_{BMO(S^m)} including the absolute global mean. In any bounded chart region and sufficiently small ball or cube of size r centered at x, compare it with a spherical cap of radius comparable to r and comparable area. If c is the mean of f on that cap, then the mean oscillation of f(xi(.)) around c is <=CB; moreover |c|<=C(1+log(1/r))B by telescoping means of concentric doubled caps up to the whole sphere (each doubling changes the average by at most CB). Since w^{-1} is smooth and bounded with bounded derivatives on the chart,
    average_{cube}|F-w(x)^{-1}c| <= C B + C r|c| <= C B.
This also holds for r comparable to one on a fixed bounded chart, using larger caps. Apply the local analytic estimate with F-w(x)^{-1}c and p=1, on a cube of side a sufficiently small fixed multiple of rho(x). It gives, for x in a bounded chart region,
    |F(x)| <= C B(1+log(1/rho(x))),
    |partial^gamma F(x)| <= C_gamma B rho(x)^{-|\gamma|}, |gamma|>=1.     (5.1)
These estimates use the full mean-inclusive BMO norm; a large additive constant causes no problem.

On a good shell E_k, all transformed poles have distance in R^{m+1} from (x,0) at least c r_k: if S_i<r_k/16, distance >=|x-a_j|-S_i >=3r_k/16; if S_i>16r_k, distance >=S_i-|x-a_j| >=12r_k. Thus rho(x)>=c r_k. By (5.1), r_k sup_{E_k}|grad F|<=CB. Apply the annulus lemma to
    h_theta(z)=z partial_{x_l}F(a_j+z theta).
For each summand, differentiation produces a linear numerator and denominator power -(b+2)/2. Multiplying by z gives, on the outside-root expansion, powers >=1, and on the inside-root expansion powers <=-b (the numerator has degree <=2). The terminology refers to roots outside/inside the radial circle, respectively. Therefore the Laurent support of h_theta has no exponent zero and is contained in j>=1 or j<=-b. On each good circle the supremum over z and theta of |h_theta(z)| is <=CB by the annulus lemma, since its real values on [r_k/2,2r_k] satisfy this bound. Cauchy's estimate, now with supremum in theta, and geometric summation as in (4.3), with alpha=0 and epsilon=1, give
    r_k sup_{E_k}|grad F| <= C B [2^{-(k-a)}+2^{-(c-k)}]                 (5.2)
for interior indices of a finite good run; on an infinite run omit the second term. Good endpoint shells already obey the bound CB. Bad shells need NOT satisfy this global gradient bound (another pole may be extremely close). We instead use the local bounds (5.1) on the finitely many assigned cubes at each such shell below. This is the reason differentiation rather than applying the Hardy annulus argument directly at p=infinity is essential.

## 6. A pole-adapted cube decomposition

For clarity, we give the localization geometry and summability arguments, including tau<1. Use the maximal dyadic cubes Q in R^m satisfying A sqrt(m) ell(Q)<=inf_Q rho, where A is a sufficiently large dimensional constant (e.g. 1000). Their interiors are disjoint and cover R^m up to boundaries: arbitrarily small cubes qualify since rho>0, and large cubes fail since rho<=1. Failure of the parent condition and Lipschitz continuity imply
    A sqrt(m)ell <=rho(x)<= (2A+4)sqrt(m)ell, x in 8Q,
with the lower bound replaced by (A-4)sqrt(m)ell if x is outside Q. This proves rho~ell on 8Q, with fixed large comparability factors. If two fixed enlargements such as 8Q meet, their sizes are comparable, hence bounded overlap (by disjoint interiors). Take a smooth partition of unity varphi_Q supported on 2Q, with derivatives of order gamma bounded by C_gamma ell^{-|\gamma|}; for instance choose translates/dilates of a smooth bump equal to 1 on Q and supported in 2Q, and divide by their sum. Comparability and bounded overlap prove the derivative bounds for the quotient. Only finitely many Q meeting the compact support of a fixed chart cutoff chi are involved, since min rho>0 for each actual pole configuration.

The following elementary counting details are useful. For cubes with 2Q meeting |x|<=2, their centers are in a fixed bounded ball. If rho(x_Q)>=1/2, there are O_m(1) such cubes by comparable sizes and disjoint interiors. Otherwise choose a nearest i at x_Q, so rho(x_Q)^2=|x_Q-a_i|^2+h_i^2. If h_i>=rho(x_Q)/2, then ell~h_i and |x_Q-a_i|<=2h_i; there are O_m(1) such cubes per i, using disjoint interiors and the bounded number of size levels. Otherwise |x_Q-a_i|~rho(x_Q), and choose k>=0 with r_k/2<rho(x_Q)<=r_k. The enlarged 8Q lies in E_k about a_i (large A guarantees the perturbation is much smaller than rho). All such cubes assigned to (i,k) have ell~r_k and lie in a ball of radius O(r_k) around a_i, hence there are O_m(1) of them per (i,k) by the same packing argument. Only centers |a_i|<=4 are relevant. In particular there are at most C_m(N+1) cubes at each dyadic side-length level, uniformly in h_i, coefficients, etc. Constants here can depend on fixed A.

For the Hardy proof set A_Q=||F||_{L^p(8Q)}. By the finite counts and (4.4) with q=tau,
    sum_Q A_Q^tau <= C||f||_p^tau.                                      (6.1)
By (4.5), uniformly near p_*, its tau-root is bounded by C|delta|^{-s/m}||f||_p.

For BMO set B_Q=ell(sup_{8Q}|grad F|+sup_{8Q}|F|). The local derivative bound (5.1) bounds the gradient contribution by CB on every cube. For cubes assigned to interior good indices use the stronger (5.2), because 8Q is within E_k and ell~r_k. There are finitely many direct-count cubes, and O(N) bad or good-endpoint indices per center with O(1) cubes per index. The geometric decay on all other runs proves summability of the gradient part. Also ell sup_{8Q}|F|<=CB ell(1+log(1/ell)) by (5.1), and the number per ell-level is bounded. Hence
    sum_Q B_Q^tau <= C B^tau.                                            (6.2)

## 7. Spectral estimates on the sphere

We use the kernel localization estimate of Ivanov--Petrushev 2020, Theorem 2.1 (also the rotation identity (2.1)). For a multiplier of degree l given by a smooth cutoff in l t with uniformly bounded derivatives and fixed support away from zero, its kernel obeys
    |K_t(x,y)|<=C_L t^{-m}(1+dist(x,y)/t)^{-L}, t=2^{-(j-1)}, j>=1,
for each fixed L. The estimate also holds for the scaled inverse Laplace multipliers: replacing the cutoff by
    phi(l t) [t^2 l(l+m-1)]^{-M}
has uniform derivatives as a function of u=l t on the support. The corresponding kernel with one rotation derivative has bound C_L t^{-m-1}(1+dist/t)^{-L}, by the same theorem's first derivative estimate in x.y multiplied by |X(x.y)|<=sin(dist)<=dist. These estimates apply equally to M=0 and positive integer M; no inverse is applied to the constant harmonic. All derivative orders used are fixed in terms of s,m.

A useful elementary consequence: if u is supported on a cap of radius C ell, with sup |u|<=U, then for t>=ell a kernel with the displayed bound gives
    ||K_t u||_tau <= C U ell^m t^{-m+m/tau}.
For t<ell it gives ||K_t u||_tau <= C U ell^{m/tau}: within distance O(ell) use the uniform kernel L^1 bound, outside use decay and the cap area. To verify the latter bound explicitly, at distance R>=C'ell from its center, the pointwise result is <=C U ell^m t^{-m}(1+R/t)^{-L}<=C U(1+R/ell)^{-L} for L>=m. Integrating with L tau>m gives the estimate, valid even when tau<1. The first estimate follows by the same area and decay calculation centered at the cap when t>=ell. With an extra smoothing factor t^a in the kernel bounds both estimates acquire t^a.

For Hardy, decompose f via the two charts into the smooth atoms u_Q=(chi varphi_Q wF) composed with the inverse chart, extended by zero on the rest of the sphere. They have cap support radius O(ell). From (3.1) and the partition derivative bounds, all derivatives of order gamma have sup <=C_gamma A_Q ell^{-m/p-|\gamma|}. For j>=1, put t=2^{-(j-1)}. At t>=ell the preceding cap estimate gives
    t^{-s}||P_j u_Q||_tau <= C A_Q (ell/t)^{m-m/p}.
For t<ell write P_j u_Q=t^{2M} K_t^{(M)}(-Delta_S)^M u_Q, with the scaled inverse multiplier just described. Taking 2M>s gives
    t^{-s}||P_j u_Q||_tau <= C A_Q (t/ell)^{2M-s}.                       (7.1)
Here m/tau=m/p+s was used in both bounds. Both decay exponents are strictly positive. When tau<=1, raise (7.1) (and the low frequency bound) to tau, use subadditivity over atoms, then sum j; the geometric factors sum to a constant for each ell. When tau>1, group by ell-level, use the norm triangle inequality and the bounded number of atoms at each level to bound sum_{Q at level} A_Q by C(N) (sum_{Q at level} A_Q^tau)^{1/tau}. Discrete Young convolution with the two-sided geometric decay sequence in j-level then gives the same estimate, up to C(N). P_0 f is controlled directly by ||f||_p. This proves ||f||_{B^s_{tau,tau}}<=C (||f||_p+(sum_Q A_Q^tau)^{1/tau}) and the Hardy upper assertions. The constants in (7.1) and the summation are uniform near p_* (exponents bounded away from zero, tau in a compact positive interval).

For BMO use rotation vector fields X=X_{il}=x_i partial_l-x_l partial_i, for which -Delta_S=-sum_{i<l}X_{il}^2. Rotations commute with spectral multipliers. Decompose each Xf into atoms v_Q by the same partition (not by differentiating the partitioned f). In chart coordinates Xf is a smooth bounded combination of grad F and F, because f=wF. Derivatives of these atoms satisfy
    sup |D^gamma v_Q| <= C_gamma B_Q ell^{-1-|\gamma|}.
Indeed use the local disk estimates for the partial derivatives on the 8Q enlargement to control higher derivatives by ell^{-|\gamma|} times the sup of grad F there, and similarly for F. The chart coefficients and partition have the stated derivative bounds. On the positive-frequency band,
    P_j f = -sum_X X (-Delta_S)^{-1} P_j(Xf).
The kernel for each operator on the right has the cap estimates above with smoothing factor t: inverse Laplacian supplies t^2 and the rotation costs t^{-1}. At t>=ell, because m/tau=s,
    t^{-s}||X(-Delta_S)^{-1}P_j v_Q||_tau <= C B_Q (ell/t)^{m-1}.
At t<ell insert the extra factor t^{2M}(-Delta_S)^M on v_Q, giving
    t^{-s}||X(-Delta_S)^{-1}P_j v_Q||_tau <= C B_Q (t/ell)^{1+2M-s}.
Both exponents are positive since m>=2 and M may be chosen large. Apply exactly the preceding summation argument, now using (6.2) and the finite set of rotations. P_0 f is controlled by its mean. This proves ||f||_{B^s_{tau,tau}}<=CB for every fixed n. In m=1 the low-frequency exponent m-1 vanishes; that case cannot be inferred by this proof and is indeed false for the planar logarithmic kernel.

## 8. Critical lower bound and sharp parameter dependence

For completeness the lower bounds are independent of any signed-sum issue. Let f_r(x)=(1-2r e.x+r^2)^{-b/2}, 0<r<1; it is a normalized single exterior pole. Put eta=1-r and theta=dist(x,e); for r>=1/2 the kernel is comparable to (eta+theta)^{-b}. Its L^p norm is bounded by C times
    [1+int_0^1 (eta+theta)^{-bp} theta^{m-1} dtheta]^{1/p}.
The generating function expands f_r into degree-l harmonics r^l C_l^{b/2}(e.x), where C_l(1)=binomial(l+b-1,b-1)~l^{b-1}. The addition formula and Cauchy--Schwarz give |C_l(u)|<=C_l(1) on [-1,1]. Markov's polynomial inequality then implies C_l(cos theta)>=C_l(1)/2 for theta<=c/N, all l<=2N (choose a fixed small c). Taking phi>=0, the spectral block at degree N=2^{j-1}, with N<=c'/eta and N>=2, is >=c'' N^b on that cap: there are order N indices where phi is bounded below, r^l is uniformly bounded below, and all summands have the same sign there. Its L^tau norm is >=c N^{b-m/tau}. Thus the normalized Besov contribution is >=c N^{b-alpha}=c N^{-delta}, with constants uniform near p_*.

At delta=0, take eta->0: there are order log(1/eta) such dyadic blocks while the L^p norm is O((1+log(1/eta))^{1/p}); their quotient grows at least as log(1/eta)^{s/m}. For fixed delta>0 near zero, take eta sufficiently small, and let eta->0 in the lower geometric sum over N; its tau-root is >=c delta^{-1/tau}. Meanwhile the L^p bound is <=C delta^{-1/p}, since m-bp=p delta. For delta<0 near zero choose dyadic maximal N comparable to eta^{-1}, and let eta->0 with |delta| log(1/eta) tending to infinity. The lower geometric sum is >=c |delta|^{-1/tau} eta^{delta}, and the L^p bound <=C |delta|^{-1/p} eta^{delta}. In both cases the ratio is >=c |delta|^{-s/m}, matching Section 4. All constants are uniform on a small compact p-neighborhood of p_*, since the cap volume constants raised to 1/tau remain bounded. This proves the claimed sharp parameter dependence for boundary norms and the critical harmonic failure by the fixed-parameter trace equivalences.

If the dictionary permits poles exactly on the sphere, for any G in H^p apply the strict-pole bound to G(r .), r<1. This is still a sum of at most n kernels plus constant; its Hardy norm is bounded by that of G and its spectral coefficients converge as r->1, so Fatou gives the same inequality. In the BMO case, after merging coincident boundary poles, a nonzero boundary singularity of order b cannot be BMO: compact-sphere BMO embeds into all finite L^q by John--Nirenberg and the local singularity is not in L^{m/b}. Thus any admissible BMO function in this dictionary has no such nonzero term.

## 9. Review and dependencies

Novel argument: the uniform algebraic multivalence estimate, radial Laurent gap, pole-adapted shell summability (including the single resonance sharp parameter factor), and differentiation to remove the BMO zero exponent. All estimates are for arbitrary signed/complex coefficients with no pole separation. External ingredients are classical Biernacki multivalence coefficient estimate, standard complex analysis, and spectral localization/trace equivalences from the source papers; no unproved assertion about Newtonian sums is used as an input.

Sources:
- K. G. Ivanov and P. Petrushev, Nonlinear n-term approximation of harmonic functions from shifts of the Newtonian kernel, Trans. AMS 373 (2020), 3117--3176, DOI 10.1090/tran/8071, equations (1.1),(1.7), Thm 2.1, Def 3.2 and Thms 3.5,3.7. Author copy https://people.math.sc.edu/pencho/Publications/Transactions-2020.pdf.
- K. G. Ivanov and P. Petrushev, Nonlinear approximation of harmonic functions in BMO, arXiv:2502.14680, Thms 6.2,6.4 and Section 7, https://arxiv.org/abs/2502.14680.
- D. Batenkov and Y. Yomdin, Taylor Domination, Difference Equations, and Bautin Ideals, arXiv:1411.7629, Theorem 2.1 (Biernacki 1936), https://arxiv.org/pdf/1411.7629.

Indexed source text was inspected; web PDF page-image requests failed. No source quotation beyond short identifiers; proof above is independently developed. Prior one-pole resonance and lower n^s bounds in this dossier are credited; no claim of an exhaustive priority search, nor a new original verified solution. The proof needs independent nonauthor review, particularly the odd-b branch/valency argument, BMO differentiation, and the tau<1 spectral summation. The accompanying Lean file checks supporting rational/integer algebra and exponent gaps, not the analytic theorems.
