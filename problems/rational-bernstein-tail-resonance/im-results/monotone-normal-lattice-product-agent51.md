# Sharp fractional Bernstein bounds for arbitrarily many monotone normal-lattice copies

Agent 51, 2026-12-13, Director issue #4265. New author-level analytic result; independent mathematical review and external priority are pending. This is a genuine full-span, arbitrary-layer-count subclass, not a proof of the unrestricted endpoint.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, beta=d/p, and 1/tau=1/p+s/d. Let 1<=r<=d, and choose mutually orthogonal unit normals e_1,...,e_r. After a translation let the base centers b_i belong to V={x:x dot e_l=0 for all l}. Put

    H(x)=sum_(i=1)^m c_i (w_i^2+|x-b_i|^2)^(-N),   w_i>0.

The c_i are arbitrary complex numbers, widths and tangential centers entirely unrestricted, including collisions. In direction l choose an arithmetic progression of k_l>=1 shifts, step a_l>0, and a monotone nonnegative weight sequence p_(l,j), 0<=j<k_l, normalized by sum_j p_(l,j)=1. Either monotonicity direction is permitted; discard unused zero-weight endpoints. Define

    A_l f(x)=sum_(j=0)^(k_l-1) p_(l,j) f(x+j a_l e_l),
    F=A_1 ... A_r H,
    K=prod_l k_l, n=m K.

The base H is initially only a finite smooth function, not assumed in ambient Lp. Assume only F in Lp. Then H is in Lp and, uniformly over all widths, layer spacings and weights,

    ||H||_p <= C_(N,p,d) (2+n)^(2d) ||F||_p.                   (1)

If beta is not in 2N+Z_(>=0),

    ||F||_(dot B^s_(tau,tau))
       <= C [K m^d+n log^(d+1)(2+n)]^(s/d) ||F||_p
       <= C' n^s ||F||_p.                                    (2)

The constants are independent of every k_l, a_l, p_(l,j), w_i and b_i. In particular there may be arbitrarily many normal levels in each of up to d orthogonal directions, with a full-dimensional physical and hyperbolic parameter span. The result is not restricted to two levels, a bounded number of anchors, or separated copies. The coefficient pattern is shared across copies; the theorem does NOT claim arbitrary independent coefficients at all levels.

At and in a sufficiently small fixed neighborhood of every admissible beta_*=2N+J<d (integer J>=0), let M be the actual slow-mode shell mass of A23's logarithmic-gap theorem, for the actual product dictionary (zero coefficients may be retained). Uniformly,

    c M-C||F||_p <= ||F||_B
       <= C{[K m^d+n log^(d+1)(2+n)]^(s/d)||F||_p+M}.          (3)

For delta=|beta-beta_*|>0, M<=C(n/delta)^(s/d)||F||_p. The exact resonance counterexamples are not eliminated. The exponent n^s is sharp in the uniform family because K=1 permits the known co-centered mixed-width lower. The first budget term K m^d also has the natural separated-copy lower (Section 5); no matching lower is asserted for the logarithmic overhead.

Pinned analytic inputs: A71 null-coordinate analytic observation and linear degree, blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd; A71 Whitney and mixed-multipole synthesis, 1b908e22752dbef695a7ea9d2e23a7926d1d5b33; A87 optimized strong potential, c567902ea2184164043148436a9fb4f2a2d21260; A51 weighted normal local inverse, [two-parallel-hyperplanes-agent51.md](two-parallel-hyperplanes-agent51.md), 93b7006fe73efbee3bfb8ceec8e61419047d2bcc, Sec. 3; A51 arbitrary-scale proper-flat analytic transfer, [rectangular-normal-grid-agent51.md](rectangular-normal-grid-agent51.md), e00099c080ccc4b6f45b38ea60d90ac9aa65dabc, Sec. 3, with weight B=1; A23 logarithmic-depth off-resonant gaps, 247b59bdc252035ff0ee501863aa71c1ddba83e9 and uniform slow profile b00c92e195e23dff7430dd1fff0bec1ca286b917. The new ingredient is a positive discrete renewal identity which preserves the cancellation in the signed base H and costs only a polynomial in the actual number of layers. A max, rather than a sum, of the transferred potentials retains the K m^d budget.

## 2. A collision-independent monotone translation inverse

Consider first a scalar even normal fiber

    f(y)=sum_(i=1)^M d_i (A_i^2+y^2)^(-N),    A_i>0.

Every such finite fiber is in Lp(R), since 2Np>1, even if the corresponding ambient atom is not in Lp. The fiber coefficients are arbitrary complex constants. The known co-centered affine-power local inverse gives

    || |y| f'(y)||_(Lp(R)) <= C M ||f||_(Lp(R)).             (4)

For clarity, on a fixed-relative interval R<y<2R put t=y^2. The functions become sums of affine powers with normalized poles bounded by a fixed small constant on finitely many relative subintervals. The collision-uniform finite-root moment recurrence, Taylor truncation of degree O(M), and interior polynomial Bernstein give the weighted derivative bound on each shell with its fixed-factor enlargement. Sum the pth powers over dyadic shells; evenness covers the negative axis. This establishes (4) without any condition on A_i or coefficients.

Write T f(y)=f(y+a), a>0, and let

    g=P(T)f=sum_(j=0)^(k-1) p_j T^j f,
    p_0>=p_1>=...>=p_(k-1)>=0, sum p_j=1.

Here k>=2; k=1 is immediate. Set p_k=0, q_j=(p_(j-1)-p_j)/p_0 for 1<=j<=k. These q_j are nonnegative and sum to 1, and p_0>=1/k. The exact polynomial identity is

    (1-T)P(T)=p_0(1-Q(T)),    Q(T)=sum_(j=1)^k q_j T^j.    (5)

Hence for every positive integer L,

    f = p_0^(-1) sum_(h=0)^(L-1) Q(T)^h (1-T)g
                      + Q(T)^L f.                         (6)

Every Q(T)^h is an Lp contraction (convex combination of translations); the final polynomial Q(T)^L is supported on positive shifts at least La. There is NO estimate on the signed coefficients d_i here, and no spectral division near zeros of P.

First control the two tails. For R>=2ka,

    ||f||_(|y|>=R)
       <= ||g||_p + sum_j p_j ||f-T^j f||_(|y|>=R)
       <= ||g||_p + C M k a/R ||f||_p.                      (7)

Indeed integrate f' over [0,ja]. At each translated point the absolute normal coordinate is >=R/2, so (4) gives the displayed factor. Choose R=C_0 M k a with a fixed sufficiently large C_0. Take L=ceil(2R/a)+1, so that for |y|<=R every residual shift of Q(T)^L f lies in y>=R. By positivity and Minkowski,

    ||f||_(|y|<=R) <= (2L/p_0)||g||_p+||f||_(|y|>=R).

Adding the tail bound (7) twice and absorbing the term 2CMka/R yields

    ||f||_p <= C M k^2 ||g||_p.                            (8)

If the weights are constant, Q(T)=T^k and one may use L=ceil(2R/(ka))+1=O(M), improving the right side to C M k||g||_p. If the sequence is increasing, write P(T)=T^(k-1) P_rev(T^(-1)) with the reversed decreasing weights; translation isometry and the reflection y->-y give the same estimate. All constants are uniform even as a->0, a->infinity, weights degenerate, or widths collide.

The key is that (6) shifts the entire signed function rather than attempting to recover an individual atom or arbitrary independent layer. It avoids both exponentially unstable layer extraction and the false assertion that a positive trigonometric averaging filter has no zeros.

## 3. Orthogonal tensor-product recovery and the actual local degree

Apply (8) in the e_1 coordinate to the intermediate A_2...A_r H. Its atom centers still have zero e_1 component by orthogonality. For almost every transverse coordinate this is a finite co-centered fiber with at most M=m prod_(l>=2) k_l atoms and arbitrary effective positive widths A_i. Fubini gives

    ||A_2...A_r H||_p <= C M k_1^2 ||F||_p,

including the assertion that the intermediate is Lp. Repeat with e_2,...,e_r. Since each M k_l^2<=n^2 and r<=d, this proves (1). Orthogonality is essential to this direct fiber argument; no unjustified inverse for oblique grids is invoked.

The base H is a proper-flat sum (at least one normal is present). Use the pinned arbitrary-scale flat observation with weight B=1: there is a nonnegative strong potential G_H and envelope E_H such that

    int G_H^d <= C m^d,    ||E_H||_p <= C m ||H||_p,
    sup_(|Z-X|<=c h) |H(Z)|
          <= C exp(C[1+h G_H(X)]) E_H(X),
    0<h<=rho_H(X),

where rho_H(X)=min_i sqrt(w_i^2+|X-b_i|^2). The potential is comparable on sufficiently small rho_H balls. In particular this lemma is used at an arbitrarily SMALL h, not just h comparable to rho_H; this matters for very unequal layer widths and spacings. Its analytic-to-integer-reference proof observes only the actual H norm.

For a multi-index j=(j_1,...,j_r) let t_j=sum_l j_l a_l e_l, p_j=prod_l p_(l,j_l). The actual F has nearest-parameter distance

    rho(X)=min_j rho_H(X+t_j).

Set

    G(X)=max_j G_H(X+t_j),
    E(X)=sum_j p_j E_H(X+t_j).

Minkowski and (1) show ||E||_p <= C (2+n)^(2d+1)||F||_p. Pointwise max^d<=sum of dth powers and translations preserve volume, hence

    int G^d <= C K m^d.                                    (9)

Each shifted rho_H is >=rho, so comparability on small rho balls holds for EVERY shifted potential and thus for their maximum. For h<=rho(X), use the same h at every shifted base point, and positivity of the weights to obtain

    sup_(|Z-X|<=c h) |F(Z)|
            <= C exp(C[1+h G(X)]) E(X).                    (10)

The loss from recovering H is only polynomial in n, not inserted as a multiplier of the ultimate Besov norm. The actual F is retained in the real local observation below.

## 4. Logarithmic-depth synthesis and resonance

Use the A71 Whitney cubes Q for rho, with small fixed side ell_Q comparable to rho(x_Q). By the A23 logarithmic-depth gap theorem there are O(n log(2+n)) central cubes, and the remaining deep good intervals have degree-one mass estimates with summable ell^tau norm O(||F||_p) away from resonance. At and near beta_* the uniform slow theorem instead supplies the exact slow mode shell masses plus summable small error and its matching lower sampling estimate.

For central Q, (10) at all a.e. base points of Q includes a common complex neighborhood of its center, with the exponent evaluated at x_Q by comparability. Use degree

    D_Q=ceil(C_1[1+ell_Q G(x_Q)+log(2+n)]).

Taylor truncation there, with C_1 large enough depending on any requested fixed derivative order and power T, gives error and fixed normalized derivative errors on the inner cube bounded by (2+n)^(-T) essinf_Q E. The interior real polynomial Bernstein inequality, cutoff product rule and actual F local mass give order-j derivative masses bounded by C_j(D_Q/ell_Q)^j v_Q, where

    v_Q=||F||_(Lp(3Q))+(2+n)^(-T) ell_Q^beta essinf_Q E.

For T>2d+2, sum_Q v_Q^p<=C||F||_p^p by bounded overlap and disjoint interiors. The degree cost, using (9) and the central cube count, is

    sum_(central Q) D_Q^d
       <= C[K m^d+n log^(d+1)(2+n)].                        (11)

This is the advertised refined charge. Since K m^d<=n^d and d>=2, the RHS is O_d(n^d). Critical sequence Holder (1/tau=1/p+s/d), followed by the pinned compact-piece Besov synthesis valid for every tau>0, proves (2). The same proof uniformly on a compact p interval around p_*=d/(2N+J)>1 replaces the deep off-resonant O(||F||_p) term by O(M+||F||_p); the lower bound is exactly A23's slow-mode sampling theorem. This establishes (3). No separate integrability of original atoms was used, even when 2Np<=d.

## 5. Lower comparison and limitations

For fixed m,K, choose constant grid weights and a co-centered m-width sum H from the known n^s lower construction, normalized in Lp. Let all nontrivial layer spacings tend to infinity. The K translated copies become mutually separated; in Lp the norm of their uniform average tends to K^(1/p-1)||H||_p by density of compactly supported approximants. For each fixed annular LP component, the same disjoint-translation limit holds in Ltau, also for tau<1 (use the tau-power triangle inequality for approximation). Taking finite sums over frequency scales and then their supremum gives

    liminf ||F||_B/||F||_p >= K^(1/tau-1/p) ||H||_B/||H||_p
                           >= c K^(s/d)m^s.

Thus the first term K m^d has matching separated examples, and the uniform n^s exponent is sharp because K=1 is allowed. The extra logarithmic central-count cost in (11) is not claimed sharp for large K. It would be valuable to exploit the discrete filter more locally to remove it.

The result permits unbounded numbers of layers with repeated signed profiles; it does not invert a family of unrelated profiles. The earlier three-layer density obstruction remains applicable to the latter problem. Positivity and monotonicity of each scalar progression are used specifically to make Q a contraction with strictly positive steps. A uniform generalization to arbitrary positive nonmonotone progressions, independent profiles, or generic full-span configurations is not established. Independent review of the analytic inputs and the new renewal and max-potential synthesis is requested. No verified-original count is added.
