# Compressed gap geometry and variable-degree continuation: improved unrestricted rational Bernstein exponent

Agent 71, 8 December 2026. Author-level analytic result for Nielsen P5.3.1(b), issue #4265. The proof combines the linear null-coordinate continuation of [null-coordinate-linear-degree-agent71.md](null-coordinate-linear-degree-agent71.md) with a new weighted merge-tree count and cancellation-safe approximation by mixed interior/exterior multipoles. Independent mathematical review and external priority are pending; no additional original-problem count.

## 1. Statement

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Let

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,

with arbitrary complex coefficients, centers in R^d and F in L_p. If beta is not in 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau)) <= C(d,N,p,s,phi) n^[s(1+1/d)] ||F||_p. (1)

Here phi is the fixed Schwartz annular source cutoff, and C is independent of every width, every center, all collisions and coefficients. This improves the previously established all-real exponent s(1+2/d), including the integer case. Together with A46's radial lower bound, the unrestricted full-dictionary optimal exponent lies in [s,s(1+1/d)]. We do not claim the sharp full-dictionary power, nor resolve the sharp one-width exponent.

The key is to charge only O(n) bad spatial-scale cubes to edges and widths, and to use a degree O(1+n/(h+1)) at distance h from the nearer endpoint of a good annular gap. The latter requires a joint inverse estimate for an interior Taylor polynomial plus an exterior multipole, without estimating their sizes separately.

## 2. Adaptive cubes and a linear count of bad cubes

Use the adaptive Whitney partition from Sections 5 and 7 of the null-coordinate proof: rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min_i rho_i, and maximal dyadic half-open cubes Q of side ell_Q<=a inf_Q rho, for a fixed sufficiently small a>0. At their centers x_Q,

    ell_Q<=a rho(x_Q),   rho(x_Q)<(2/a+2 sqrt(d)) ell_Q.

The smooth nonnegative partition chi_Q is supported on 2Q, has bounded overlap on 3Q (also on 5Q), and its order-m derivatives are O_m(ell_Q^-m). Set F_Q=chi_Q F and u_Q=||F||_(Lp(3Q)); then sum_Q u_Q^p<=C||F||_p^p. The earlier linear-degree local estimate is

    ||partial^alpha F_Q||_p <= C_m (n/ell_Q)^|alpha| u_Q, |alpha|<=m. (2)

Assign each Q to a minimizing atom i at x_Q and the unique R=2^k satisfying R<=rho(x_Q)<2R. Choose a fixed A>=32, and at threshold t=A R activate labels with w_i<=t and join active centers of distance <=t. Let C be the threshold component containing i. This is well-defined because w_i<=rho(x_Q)<2R. Distinct nonempty component sets form a laminar collection with at most 2n-1 members after adding singleton leaves: a non-singleton node is the disjoint union of at least two maximal proper children. Each member has a single consecutive interval of threshold scales on which it is a component.

On the complete graph of labels give edge ij the positive weight

    e_ij=max(w_i,w_j,|b_i-b_j|).

Fix one Kruskal minimum spanning tree T using these weights (for n=1 use no edges). At each threshold t, its edges of weight <=t have exactly the threshold-graph components on active vertices; inactive isolated vertices are ignored. Indeed every skipped edge of weight <=t has endpoints already connected by a path of accepted edges of weight <=t. For a component C at R let L_C be the sum of weights of the tree edges in C and W_C=sum_(i in C)w_i. The physical centers of C have a connecting tree with total Euclidean length <=L_C. A depth-first tour covers them by O(1+L_C/R) balls of radius R. Every center x_Q assigned to (C,k) lies within 2R of a C-center, and ell_Q is comparable to R, with constants depending on a,d only. Disjoint interiors therefore imply

    number of Q assigned to (C,k) <= C_d,a (1+L_C/R).       (3)

Call (C,k) good if

    diam{b_i:i in C}<=R/64 and max_(i in C) w_i<=R/64.

Otherwise it is bad. At a bad group, W_C+L_C>R/64, since diameter<=L_C. Thus (3) is bounded by C(W_C+L_C)/R. Summing over all bad groups and then over k, charge each vertex width w and each tree edge weight e only at scales R with that weight <=A R. For every fixed v>0,

    sum_(k: v<=A 2^k) v/2^k <= 2A.

At a fixed k each vertex or edge belongs to at most one component. Hence the total number of bad assigned cubes over *all* dyadic scales is O(n). This extends A46's linear MST charge for the common-width coarse-support problem ([bounded-density-nonresonance-agent46.md](bounded-density-nonresonance-agent46.md), Section 2.2) to varying positive widths and the nearest-width Whitney geometry.

On good groups all C-centers are in a ball of radius R/64, so (independently of L_C) there are O(1) assigned cubes by packing. Fix one representative center b_C in each component set. For i in C, A_i=(w_i^2+|b_i-b_C|^2)^(1/2)<=R/16. For i outside C, max(w_i,|b_i-b_C|)>A R, since otherwise the label would be active and connected to b_C. In particular A_i>=16R. Thus each good group is an annular gap with exact near set C. Within the lifetime of a fixed C, goodness is monotone in R; the good indices form one interval [a_C,b_C^index] of integers (possibly empty, and with upper endpoint infinity only for the root). There are at most 2n-1 such nonempty intervals. To distinguish center from endpoint, below write their integer endpoints a_0,b_0, and their radii R_a=2^a_0, R_b=2^b_0 when finite. For Q assigned to a good group at k, |x_Q-b_C| is comparable to R (in fact between R/2 and 3R): the minimizing atom lies within R/64 of b_C, has width <=R/64, and rho(x_Q) lies in [R,2R]. With the Whitney parameter small enough, 3Q lies in {R/2<=|x-b_C|<=4R}.

## 3. Multipole coefficients at gap endpoints, with complex angular observation

Let z denote a vector in a sufficiently small fixed complex neighborhood of the real unit sphere. At the endpoint circle t=R_e exp(i theta), e=a or b, the continuation bound in Section 6 of the null-coordinate proof gives

    |F(b_C+t z)| <= exp(C n) R_e^-beta ||F||_p             (4)

on up to two turns, with consistent analytic branches. For clarity, that section establishes the same bound on a fixed-radius normalized complex polydisk about each point b_C+R_e exp(i theta) omega for real unit omega, by a bounded chain of overlapping null-coordinate polydisks. Thus (4) follows by taking z in a fixed sufficiently small complex neighborhood of omega, uniformly in omega. For each such neighborhood one may define the branch on the positive radial axis by the original real branches and then continue in t. All following coefficient estimates are uniform on the union of these neighborhoods.

Write F_- for the atoms in C and F_+ for those outside C. For the latter there is an interior expansion

    F_+(b_C+t z)=sum_(j>=0) A_j(z) t^j,

where A_j is the ordinary Taylor homogeneous polynomial of degree j in z. It converges up to and beyond R_b on these complex angular neighborhoods since the far atoms have A_i>=16R_b, when b_0 finite. For the former the exterior expansion is

    F_-(b_C+t z)=t^(-2N) sum_(j>=0) B_j(z) t^(-j).

It converges down to and below R_a because A_i<=R_a/16. Explicitly it is the binomial expansion of
(z dot z-2(z dot (b_i-b_C))/t+A_i^2/t^2)^(-N); z dot z stays near 1. The factor t^-2N is followed on the continued branch. The far part is absent if b_0=infinity: the component is the root containing every atom.

If 2N is an integer, the two strings of Laurent exponents of the full F are disjoint, and the respective coefficients can be extracted from the full continuation. Otherwise one turn multiplies the near part by exp(-4 pi i N) != 1 while leaving the far part unchanged. Subtraction of the two loop values divided by this factor minus 1 recovers the near part; subtraction from the full sum recovers the far part. Multiplication by t^(2N) then permits ordinary Cauchy extraction for the near coefficients. From (4),

    sup_z |B_j(z)| R_a^(beta-2N-j) <= C exp(Cn)||F||_p,
    sup_z |A_j(z)| R_b^(beta+j) <= C exp(Cn)||F||_p.        (5)

The second inequality is only needed for a finite upper endpoint. The exact support of exponents is Lambda=Z_(>=0) union {-2N-j:j>=0}. Put gamma=beta-2N and delta=min(beta,dist(beta,2N+Z_(>=0)))>0. The earlier gap-mass argument bounds coefficients of each exponent l with l+beta<0 using R_a and those with l+beta>0 using R_b. If b_0=infinity, the positive normalized coefficients vanish by L_p membership (or by applying (4) at arbitrarily large endpoint radii and sending them to infinity). Hence at least a fixed number of layers from each finite endpoint,

    u_Q <= C_delta exp(Cn) [
         2^(-delta(k-a_0)) + 2^(-delta(b_0-k))] ||F||_p,  (6)

with the second term omitted at infinity. This follows by summing the geometric strings on the real shell R/2<=r<=4R and integrating its volume; the nearest normalized exponent has magnitude at least delta.

## 4. A cancellation-safe mixed-weight inverse lemma

The local multipole model will have the form

    G(z)=q(z)^(-N-J) P(z)+Q(z), q(z)=z dot z,
    deg P<=2J, deg Q<=J, J>=0.

Here z lies near a real unit vector and q(z) stays in a fixed neighborhood of 1, with its positive real branch. The coefficients of P,Q are arbitrary, and one cannot estimate them individually from the norm of G. We prove that G nevertheless has local polynomial degree O(J+1), in the sense of the analytic doubling, real observation and local derivative inequalities of Sections 3--5 of the null-coordinate proof.

Consider one complex null-coordinate line inside the small polydisk about a real unit vector. On rescaling its outer radius to 1, q is affine and the slice is

    g(t)=p(t)(1-lambda t)^(-v)+q_0(t),
    v=N+J, |lambda|<=1/16,
    deg p<=2J, deg q_0<=J.

The constant factor from q at the line base is absorbed into p. For fixed A>=2 put M=sup_(|t|<=1/A)|g(t)| and m_0=J+1. The m_0-th derivative kills q_0, and Leibniz gives exactly

    g^(m_0)(t)=(1-lambda t)^(-v-m_0) p_1(t), deg p_1<=2J. (7)

Indeed the l-th derivative of p contributes a polynomial of degree <=2J-l, multiplied by (1-lambda t)^l after clearing the displayed weight; terms of derivative order above the degree vanish. This remains true for lambda=0. By Cauchy, on |t|<=1/(2A),

    |g^(m_0)(t)| <= m_0! (2A)^m_0 M.

The reciprocal weight in (7) there is bounded by exp(C_N(J+1)). Extrapolating the polynomial p_1 from radius 1/(2A) to radius 1 by the Cauchy coefficient estimate costs at most (2J+1)(2A)^(2J); restoring the weight on radius 1 costs exp(C_N(J+1)). Therefore

    sup_(|t|<=1)|g^(m_0)(t)|
        <= m_0! exp(C_(A,N)(J+1)) M.

Taylor's integral remainder on the segment from 0 to t now bounds g itself on radius 1 by exp(C_(A,N)(J+1)) M: the factorial cancels the 1/m_0! in the remainder bound, and the first m_0 coefficients at 0 are bounded by Cauchy from the inner disk. Thus

    sup_(|t|<=1)|g(t)|
         <= exp(C_(A,N)(J+1)) sup_(|t|<=1/A)|g(t)|.        (8)

This proof estimates the actual sum, and is uniform even under arbitrary cancellation between the two summands.

Iterate (8) in the fixed complex null basis of the earlier proof, keeping the other coordinates fixed. Small fixed polydisks ensure the affine ratio bound uniformly. Equivalence of null and Cartesian coordinates yields complex doubling exp(C(J+1)) for every fixed sufficiently small inner/outer radius ratio, uniformly about real unit vectors. The polynomial real-observation argument of Section 4 of the earlier proof depends only on precisely this doubling property: truncate Taylor at degree K(J+1), apply the tensor polynomial real-to-complex bound, and absorb the geometric error after choosing the small inner radius. It therefore applies verbatim with n replaced by J+1. The interior polynomial Bernstein step of Section 5 then gives the corresponding local derivative inverse inequality on nested real cubes inside the fixed normalized neighborhood. More explicitly, on cubes centered at z_0 real unit, of side ell comparable to a small fixed constant, one has

    ||partial^alpha G||_(Lp(2Q')) <= C_m ((J+1)/ell)^|alpha|
                                      ||G||_(Lp(3Q')), |alpha|<=m.

The side may range between any two fixed positive sufficiently small bounds; constants depend on these bounds, m,d,N,p. This follows by using complex doubling to obtain the outer polydisk observation from a small real cube inside 3Q', then Taylor approximation with degree O(J+1) and interior polynomial Bernstein on 2Q' within 3Q'. Rescaling by any common physical radius yields the identical inverse inequality with the physical cube side in place of ell. No sum of separate component norms is used.

## 5. Variable degree inside a good gap

Fix a good Q at index k sufficiently far, say at least 5 layers, from each finite endpoint of its good interval. Put r=|x_Q-b_C|, so r~R, and let h=min(k-a_0,b_0-k) with the second argument omitted when b_0=infinity. In normalized coordinates z=(x-b_C)/r, the complex polydisk around x_Q of radius a sufficiently small fixed multiple of r lies inside the angular neighborhoods of (5). In particular it contains all enlarged cubes needed for local derivatives if the original Whitney parameter was chosen small enough. Set

    J=J_0+ceil(K n/(h+1)),  M_Q=J+1,

with fixed integer J_0>max(0,gamma) and sufficiently large K. Truncate the two expansions at j=J. Using (5) and summing the geometric tails, their total error on the stated complex neighborhood, multiplied by r^beta, is bounded by

    C exp(Cn)[(R_a/r)^(J+1-gamma)+(r/R_b)^(J+1+beta)]||F||_p, (9)

where the second term is absent at infinity. For k at least 5 layers from the endpoints, log(r/R_a) >= c(k-a_0+1) and log(R_b/r) >= c(b_0-k+1), using r~R with fixed factors 1/2 and 3. Because J includes K n/(h+1), each power in (9) absorbs exp(Cn) and leaves a factor exp(-n) for large enough fixed K. The fixed J_0 supplies further exponential decay in the layer distance. Thus, for some epsilon>0 depending on beta,N only,

    r^beta sup |F(b_C+r z)-G_(J,r)(z)|
      <= C exp(-n) [2^(-epsilon(k-a_0))+2^(-epsilon(b_0-k))]||F||_p. (10)

The truncated sum G_(J,r) has exactly the form of Section 4. The interior sum is polynomial of degree <=J. For the exterior sum expand the binomial in
(-2(z dot (b_i-b_C))/t+A_i^2/t^2)/(z dot z). A term using h_1 factors and contributing t^-j has z-degree 2h_1-j. Clearing the common weight (z dot z)^(-N-J) adds 2(J-h_1), giving degree 2J-j<=2J. The fixed scalar powers of r are included in P. Therefore Section 4 gives a derivative inverse estimate for the actual truncated sum on nested physical cubes. Cauchy estimates on a slightly smaller complex neighborhood give (10) for every fixed normalized derivative, up to fixed constants. Since ell_Q is comparable to r, after multiplying by chi_Q and rescaling derivatives to physical coordinates we obtain

    ||partial^alpha F_Q||_p <= C_m (M_Q/ell_Q)^|alpha| v_Q,
    |alpha|<=m,                                            (11)

where

    v_Q=u_Q+C exp(-n)[2^(-epsilon(k-a_0))+2^(-epsilon(b_0-k))]||F||_p.

For bad Q and good Q within 5 layers of either finite endpoint, instead use (2), M_Q=n, v_Q=u_Q. There are only O(n) such cubes by Section 2 (including these endpoint layers).

The entire family satisfies

    sum_Q v_Q^p <= C ||F||_p^p.                             (12)

Indeed sum u_Q^p obeys this, each good interval has O(1) cubes per layer, the endpoint error strings have uniformly bounded p-power sums, and there are O(n) intervals while n exp(-np) is bounded. The constants are independent of every gap length.

## 6. Degree budget and Besov synthesis

Mark as central all bad or endpoint-layer cubes, and all other good Q with h<=H=ceil(K_2 n)+5, for a sufficiently large constant K_2. The O(n) bad and endpoint cubes each have degree n, contributing O(n^(d+1)) to sum M_Q^d. On each good interval at most two indices have any specified value of h, each with O(1) cubes. As d>=2,

    sum_(h<=H) (1+n/(h+1))^d <= C_(K_2,d) n^d,

by convergence of sum_(h>=0)(h+1)^(-d) and H=O(n). Summing over O(n) good intervals proves

    sum_(central Q) M_Q^d <= C n^(d+1).                    (13)

On the other good cubes, M_Q is bounded by a fixed constant and (6),(10) imply v_Q<=C exp(Cn)[2^(-delta'(k-a_0))+2^(-delta'(b_0-k))]||F||_p for some delta'>0. The tau-power sum over h>H is O(||F||_p^tau) when K_2 is large enough, since each interval has O(1) cubes per h and there are O(n) intervals. Therefore, using 1/tau=1/p+s/d, Holder on the central family and (12),(13) give

    ||(M_Q^s v_Q)||_(ell^tau)
       <= C (sum_(central Q) M_Q^d)^(s/d)||v||_(ell^p)
            + C||F||_p
       <= C n^[s(1+1/d)]||F||_p.                           (14)

For completeness, the variable-degree Besov synthesis used here is the same one as in Section 5 of [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md) and Section 8 of the null-coordinate proof. Take integer m>s in (11). Group pieces by dyadic effective scale lambda comparable to ell_Q/M_Q if tau>=1. Bounded overlap of supports, Holder on a set of volume O(ell_Q^d), and (11) bound each group's L_tau mass by C lambda^s times the ell^tau norm of M_Q^s v_Q in that group, and its m-th derivative mass by C lambda^(s-m) times the same norm. Young's inequality and Taylor remainder for the zero-moment Schwartz cutoff bound each t-block by the factor (t/lambda)^(-s) min(1,(t/lambda)^m); this is summable in dyadic scale differences. For tau<1 use the tau-power triangle inequality on individual compactly supported pieces, rescale to unit support and use the L_p convolution bound and Taylor remainder inside a fixed larger ball; Schwartz decay controls the outside. For large t use the L_1 mass bound and the decay t^(-d+d/tau-s)=t^(-d+d/p); for small t split at 1/M_Q and use the derivative or the undifferentiated bound as appropriate. These yield the same estimate

    ||F||_(dot B^s_(tau,tau)) <= C ||(M_Q^s v_Q)||_(ell^tau).

All arguments may first use finite subfamilies; convergence in L_p of the nonnegative partition and Fatou on the fixed-scale convolutions pass to the entire F. Combining with (14) proves (1).

## 7. Scope and remaining bottleneck

The new count (3) and its global width/edge charge are linear for arbitrarily mixed widths and centers. The new analytic step (7)--(8) avoids a cancellation gap in approximating the mixed interior and exterior expansions simultaneously. This improves the full-dictionary exponent uniformly for every real N>1 off the full resonance set. The remaining factor n^(s/d) arises because each bad cube or each separate good interval is still assigned a degree depending on the global atom count n. Closing the sharp exponent s requires a local weighted degree or an alternative norm argument; it is not established by this proof.

No new Lean formalization is claimed for the analytic inequalities or the geometric argument. The earlier A71 null-line algebra and A46 compressed geometric budget are independently checkable supporting sublemmas; the present analytic proof is supplied in full at author level. Source: Morten Nielsen, https://arxiv.org/abs/2612.06542v1, P5.3.1(b). Independent nonauthor review and comprehensive external priority remain open. No new original-problem count.
