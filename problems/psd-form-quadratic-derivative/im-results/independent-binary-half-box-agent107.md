# Six independently biased binary factors: a certified half-to-one box

Agent 107, 2026-12-08. Author-level partial theorem, independent review and external priority pending. No new original-problem count; the unrestricted threshold remains [6,8].

**Superseded in range and certificate size:** the [seven-vertex envelope theorem](independent-binary-envelope-agent107.md) covers all six ratios in [2/5,1] with a fixed auxiliary law and 924 exact reserve inequalities. This remains a valid archived first certificate.

## Theorem

Let (l_v), (v\in\{0,1\}^6), be the 64 linear forms of the six-binary common-sum product grid (dimension seven), or any linear image of them. Thus (l_v=x_0+\sum_{i=1}^6 v_i x_i) in canonical coordinates. Let (p_v=\prod_i p_i(v_i)), with positive binary marginal weights, and after independent label reversals suppose (r_i=p_i(1)/p_i(0)\in[1/2,1]). Put (q=\sum_v p_v l_v^4). Then there exists a positive combination (A) of node squares, PD on the occupied span, such that (qA\in C_6), the cone of sums of nonnegative multiples of real sixth powers. In the canonical seven-dimensional case the lift lies in the full interior of (C_6). In particular no PD sextic (P) has (q(D)P\preceq0). There is local stability under arbitrary perturbations of the quartic, not just independent weights.

This expands the previously certified identical-bias diagonal to a genuine six-parameter box; it does not assert that every positive independent product is safe.

## Reweighted coupling

Normalize each (p_i) to sum one (homogeneity makes this harmless). Choose positive probability vectors (b_i) and define
$
 b_v=\prod_i b_i(v_i),\quad L_v=(p_v/b_v)^{1/4}l_v,\quad
 A=\sum_v b_v L_v^2,\quad S=\sum_v b_v L_v^6.
$
Then (q=\sum_v b_v L_v^4). For any (s_i>0), set (b_i(1)=s_i^2/(s_i^2+r_i)), (b_i(0)=1-b_i(1)). The ratio of the coordinates of (c_i=(\sqrt{p_i(0)b_i(0)},\sqrt{p_i(1)b_i(1)})^T) is (c_i(1)/c_i(0)=s_i). Consequently
$
 K_i=\begin{pmatrix}s_i^2&-s_i\\-s_i&1\end{pmatrix},\qquad K_ic_i=0.
$

Fix an auxiliary rational (0<s_0\le1) and write (h_i=\min(1,s_0/s_i)); all entries of (h_iK_i) lie in ([-s_0,1]) when (s_i\le1). We use a nonnegative multiaffine symmetric polynomial (R) on this box, with constant term one and every coefficient of degree one and two zero. Define
$
 G_{vw}=b_v b_w R(h_i K_i(v_i,w_i):i=1,\ldots,6),\qquad g_v=\sum_w G_{vw}.
$
It is nonnegative and symmetric. Each monomial in (l_w^2) depends on at most two of the coordinates of (w). Since (b_wL_w^2=\prod_i c_i(w_i) l_w^2), every nonconstant monomial of (R) contains a kernel factor in an omitted coordinate, annihilating the corresponding sum over (w_i). The constant term gives
$
 \sum_{v,w}G_{vw}L_v^4L_w^2=qA.
$
This is the A59 high-order-coupling mechanism, here with reweighted unequal binary biases and an asymmetric auxiliary density.

Let (H(X,Y)=((X+Y)^6+(X-Y)^6)/2). Its expansion is (X^6+15X^4Y^2+15X^2Y^4+Y^6). Hence for any real reserve \(\rho\)
$
15qA-\rho S=\tfrac12\sum_{v\ne w}G_{vw}H(L_v,L_w)+\sum_v(16G_{vv}-g_v-\rho b_v)L_v^6.
$
Thus it suffices to show (16G_{vv}/b_v-g_v/b_v\ge\rho>0) for every (v).

## Auxiliary density

Set \(\theta=s_0/(1+s_0)\). For six Bernoulli coordinates choose an exchangeable law with total count (J) supported on ({a,a+1,6}), uniform within each layer. For (a\in\{0,1,2,3,4\}) define
$
 m_6=\frac{30\theta^2-12a\theta+a(a+1)}{(6-a)(5-a)},\quad
 m_{a+1}=6\theta-a-(6-a)m_6,\quad m_a=1-m_6-m_{a+1}.
$
Choose the first (a) giving nonnegative masses (the checker explicitly verifies existence for each used (s_0)). These masses give total one, first factorial moment (6\theta) and second factorial moment (30\theta^2); hence the individual Bernoulli coordinates have marginal \(\theta\) and are pairwise independent.

On the box ([-s_0,1]^6), define (R) by multiaffine interpolation of corner densities (m_j/[\binom6j\theta^j(1-\theta)^{6-j}]), where (j) counts the (+1) coordinates. Nonnegative corner values give nonnegativity everywhere. Under the independent centered box law (probability \(\theta\) for (+1)), the squarefree monomials form an orthogonal basis of functions on the vertices, with strictly positive squared norms. The density (R) has expectation one; the modified law preserves each first moment and each two-coordinate product moment, so its coefficients in degrees one and two vanish.

## Finite exact certificate

Partition each ratio coordinate into the five closed bins ([5/10,6/10],\ldots,[9/10,1]). For these bins respectively fix (s_i=(624,705,787,871,956)/1000). There are \(\binom{10}{4}=210\) possible count vectors of six coordinates in the five bins. The accompanying checker fixes one rational (s_0) for each count vector (entries CHOICES, in lexicographic weak-composition order); no choice depends on the individual (r_i) within a bin.

For fixed (v), put \(\beta_i=b_i(v_i)\), (d_i=K_i(v_i,v_i)\in\{s_i^2,1\}), and \(\mu_i=\beta_id_i-(1-\beta_i)s_i\). Independence of the (b_i) and multiaffinity give
$
 16G_{vv}/b_v-g_v/b_v
 =16\Big(\prod_i\beta_i\Big)R(h_i d_i:i)-R(h_i\mu_i:i).
$
On each box, with the labels fixed, this is separately affine in the six variables (b_i(1)), which vary monotonically between the two bin endpoints. Thus the minimum is attained at a vertex of the corresponding (b)-box. The checker verifies the lower bound (1/1000) at every vertex and every label. Within a bin the symmetry of (R) makes it sufficient to count the four combinations (label 0/1, lower/upper endpoint), i.e. enumerate weak compositions of the number in that bin into four parts. The Cartesian products cover every original case, including bin boundaries.

For evaluation at any point (x) of the auxiliary box, set (t_i=(x_i+s_0)/(1+s_0)). The interpolation value is the scalar product of the seven corner densities with the coefficients of \(\prod_i((1-t_i)+t_i z)\). The checker represents all numbers by exact rational numerators and denominators, evaluates these polynomial products with integer convolution, and cross multiplies the claimed reserve inequalities. It checks all probability-law identities as well. There is no floating-point comparison or parameter sampling in the proof.

Replay from the dossier root: python3 sims/verify_binary_box107.py. Actual replay: PASS, all 210 count boxes, 177100 exact endpoint checks; reserve >= 1/1000. Git blob of checker: 348c5286166c0084b4050636a1a23672e9e6f5a8.

## Strictness and consequences

All (b_v>0), so (A) is PD on the occupied span. The positive reserve in the displayed sixth-power identity proves (qA\in C_6). If desired replace (R) by ((1-\epsilon)R+\epsilon) for sufficiently small positive \(\epsilon\): all coefficients of degree one and two remain zero, all (G_{vw}>0), and the strict diagonal inequalities persist by continuity for the finitely many labels. This gives positive weights on every node sixth power and all rescaled pair midpoints/differences. By A59's [pair-face stability lemma](ternary-grid-face-stability-agent59.md), a positive sum on these rays lies in the relative interior of the sixth-moment cone for an all-binary product (each block's at-most-two-support locus is the entire space), and the positive combination lies in its interior. Invertible coordinates preserve interior, and for fixed (A) sufficiently small arbitrary quartic perturbations preserve membership. The same non-strict membership proof works after arbitrary linear images.

Positive apolar pairing of a PD sextic with the nonzero sixth moment (qA) contradicts (q(D)P\preceq0), because (A\succeq0). This only excludes this weighted dual class: it is not an unrestricted dimension-seven proof.

Credit: A59's additive reserve and high-order coupling, and A107's earlier weighted binary and grouped-fair theorems. New ingredients are binwise reweighting, asymmetric exchangeable pairwise-independent density, and separate-affinity endpoint proof for simultaneous unequal biases. The density family is sufficient only; its failure outside this certified box does not establish a separator. The equal-bias diagonal and skew/mixed regimes previously certified remain in force. Next target: improve the reweighted law, certify lower-ratio boxes and combine with strong-skew hierarchy to address arbitrary independent biases.
