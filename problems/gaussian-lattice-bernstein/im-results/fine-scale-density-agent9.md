# Fine dyadic Gaussian lattice density and failure of global coefficient stability

Agent 9, 2026-12-08, issue #4264. **Author-level analytic lemma and structural obstruction; independent review and external priority pending.** It does not assert failure of the mixed-width Bernstein inequality.

## Theorem

Fix d≥1, integer κ≥1, and 0<p<∞. Set X_p=L_p if p>1 and X_p=H_p otherwise. Write

    g_t(x)=π^(-d/2)t^(-d) exp(-|x|²/t²).

The source dyadic lattice dictionary has t=2^m, centers a=(t/κ)j, j∈Z^d, up to normalization by a nonzero scalar. For any fixed δ>0, let D_δ consist of its atoms with t≤δ. If p≤1, write K=floor(d/p-d).

1. Every Schwartz function F (if p≤1, assume all moments through total degree K vanish) can be approximated in X_p by finite linear combinations of D_δ. In the Hardy range the approximants can be chosen to have these moments exactly zero. In fact approximation is possible in any fixed weighted sup norm N_L(f)=sup_x (1+|x|)^L |f(x)|, L>d+K+1 and Lp>d in the Hardy range; Lp>d in the Lebesgue range suffices.
2. There is a nonzero fixed finite combination F of lattice atoms of widths greater than δ, with F∈X_p, and finite fine-scale combinations A_j in X_p, using only t≤δ, with ||F-A_j||_X→0. All the fixed coefficients of the broad part of F-A_j remain unchanged. Consequently no uniform positive lower stability constant for the full mixed-scale dictionary can bound ||S||_X below by the ℓ^p norm of the coefficients weighted by their single-atom scaling, or even by the absolute value of any one coefficient with a fixed positive weight depending only on its atom. This holds for every fixed κ, including κ=1, and at nonresonant p.

The obstruction concerns raw dictionary coefficients (after merging exact duplicate atoms), not a norm-minimizing redundant representation with arbitrary refinements or an estimate charging compensated multiscale clusters. In particular it does not prove that the n^(s/d) Bernstein bound fails for the mixed dyadic dictionary, because the number of fine atoms in the approximating sequences increases and no quantitative ratio of Besov and X norms is asserted here. It isolates a limitation of the conditional stability approach discussed in #4264. A separate [continuous-width oscillation lower bound](radial-gaussian-growth-agent9.md) applies when widths need not be dyadic.

## 1. A weighted contraction using one fine scale

For positive dyadic t and h=t/κ define

    Q_h f(x)=h^d Σ_(j∈Z^d) f(hj)g_t(x-hj).
    P(u)=π^(-d/2)κ^(-d) Σ_(j∈Z^d) exp(-|u-j|²/κ²).

For Schwartz f the first series converges in Schwartz topology for each fixed h (differentiate the Gaussian and bound its weighted translated seminorms by polynomial weights in j). The second is continuous, strictly positive, and 1-periodic in each coordinate, by uniform convergence on a compact fundamental cube. Thus 0<a=min P≤b=max P<∞. Its argument in the following identity is x/h:

    h^d Σ_j g_t(x-hj)=P(x/h).

No small-alias approximation of P by 1 is needed; this is important in all dimensions and for κ=1.

For any L≥0, mean value and (1+|x|)≤(1+|x-u|)(1+|u|) give

    (1+|x|)^L |f(hj)-f(x)|
      ≤ |hj-x|(1+|hj-x|)^L N_L(∇f).

Hence, for 0<h≤1,

    N_L(Q_h f-P(x/h)f)≤C_(κ,d,L) h N_L(∇f).

Indeed the factor after removing h is bounded by the supremum of a continuous periodic sum of (1+|u-j|)^L|u-j| exp(-|u-j|²/κ²), finite uniformly in u. Choose λ=1/b and ρ=1-a/b<1. Then

    N_L(f-λQ_h f)≤ρ N_L(f)+C_f h.

The infinite combination Q_h f can be truncated to a finite set of centers with arbitrarily small N_L error: for |j|>J the coefficient-weight bound is sup_(|j|>J) (1+|hj|)^L |f(hj)|→0, and the sum of the remaining translated Gaussian envelopes times (1+|x-hj|)^L is uniformly bounded in x for fixed h. Also, for each fixed h, its truncated series converges in all weighted Schwartz seminorms. Thus errors of all finitely many moment functionals can be made arbitrarily small simultaneously.

## 2. Moment correction at fine width

Assume p≤1 and f has zero moments through K. For a multi-index α of total degree≤K,

    ∫ x^α Q_h f(x) dx
        =h^d Σ_(j∈Z^d) f(hj) M_(α,t)(hj),
    M_(α,t)(a)=∫ x^α g_t(x-a)dx.

Here M_(α,t)(a) is a polynomial in a, with leading monomial a^α and lower terms containing positive powers of t. This follows by the binomial theorem and the Gaussian's finite moments. As h→0 along dyadic t=κh, the right side tends to ∫ x^α f(x)dx=0 by Riemann sums for polynomial-weighted Schwartz functions. To see the Riemann-sum convergence explicitly, approximate on a fixed compact cube by uniform continuity and then bound the remaining weighted Schwartz lattice sums by tails of an integrable power envelope uniformly as h↓0. The lower terms are bounded Riemann sums times positive powers of t. All calculations are justified by absolute summation and integration.

Choose once and for all a dyadic t_0≤δ, and the finite tensor grid

    a_j=(t_0/κ)j,   j∈{0,...,K}^d.

For multi-indices α with each α_i≤K, the moment matrix M_(α,t_0)(a_j) is invertible: in each coordinate the Gaussian moment polynomial of degree i has leading coefficient 1, so its evaluation on K+1 distinct nodes is a unit-triangular row transformation of a Vandermonde matrix. The tensor product of the one-dimensional invertible matrices is invertible (g_t is a product of one-dimensional Gaussians). This includes K=0. Solve for a correction C_h in the span of these fixed fine atoms so that its moments through total degree K equal those of λ times a finite truncation of Q_h f. Set the additional tensor moment entries to zero. Choose the truncations so these discrepancy moments tend to zero as h→0. Then all coefficients of C_h tend to zero, hence N_L(C_h)→0. The corrected approximant T_h f=λQ_h^finite f-C_h is a finite sum of allowed fine atoms, with the exact required moment constraints. For p>1 just take T_h f=λQ_h^finite f without correction.

For each nonzero f we can choose a sufficiently small dyadic t≤δ and sufficiently many lattice centers so that

    N_L(f-T_h f)≤ρ' N_L(f),   ρ'=(1+ρ)/2<1.

All corrections preserve membership in the Schwartz class. In the Hardy case the moment constraints are preserved at every step. The choices of t and truncation may depend on the residual f.

## 3. Iteration and stability obstruction

Starting with F, apply the last step iteratively to the residual r_j (if r_j=0, stop):

    r_0=F,   r_(j+1)=r_j-T_(h_j)r_j,
    A_j=Σ_(i=0)^(j-1) T_(h_i)r_i,   F-A_j=r_j.

Each A_j is a finite sum of D_δ; N_L(r_j)≤(ρ')^j N_L(F). In the Lebesgue range ||r_j||_p≤C N_L(r_j) by direct integration. In the Hardy range, choose L>d+K+1 and Lp>d. Using a compact smooth approximate identity χ, bound its radial maximal function for large |x| by C N_L(r_j)|x|^(-L) at scales at most |x|/(2B), B the support radius of χ, and by C N_L(r_j)|x|^(-d-K-1) at larger scales using Taylor expansion through K and the exact zero moments. On bounded x use the weighted sup norm. Since p(d+K+1)>d, integration proves ||r_j||_Hp≤C N_L(r_j). All A_j are in X_p by the same argument. This establishes statement 1.

For p>1 choose F=g_T at a fixed dyadic T>δ and center 0. For p≤1 choose k=floor(K/2) and k+2 distinct dyadic widths t_i>δ, all centered at 0, with real coefficients c_i satisfying Σ_i c_i t_i^(2j)=0 for j=0,...,k. The (k+1)-by-(k+2) Vandermonde matrix in t_i² has rank k+1, and any nonzero null vector has every entry nonzero by invertibility of each maximal minor. These equations are exactly the even radial moment constraints up to total K, with all other monomials vanishing by symmetry. Thus F∈Hp. It is not zero, since Gaussians with distinct centered widths are linearly independent (successively take the slowest Gaussian decay as |x|→∞). Its broad atoms cannot be merged with any atom in D_δ. Consequently in the explicit sums S_j=F-A_j, every chosen broad coefficient is fixed and nonzero while the X norm tends to zero. In mass-normalized notation the usual scale-normalized weight is t_i^(d/p-d); it is fixed positive for each such atom. More generally the same contradiction works for any prescribed positive fixed atom weights. This proves statement 2.

## 4. Implications and limitations

There is no uniform coefficient lower bound on the full mixed-scale dictionary even with fixed lattice κ and exact moment cancellation. The analogous restricted estimates for separated co-centered widths or bounded-density common widths are not contradicted: the approximation uses increasingly many centers and new dyadic widths, and the broad and fine systems interact. This argument uses no uncertain assumption about periodic Gaussian alias factors being small.

The result suggests that a mixed-width proof must use a stable grouped or residual representation, not an ℓ^p estimate on raw input coefficients. One may still hope to prove Bernstein inequalities by charging fine/coarse compensation trees or by comparing weighted norm of a stable packet decomposition to an original atom count. The present argument does not estimate n needed to achieve a specified residual, and it does not control B/X of those residuals. The source P5.3.1(d) mixed-width constant remains open away from known resonances. No count change. This density statement is a natural approximation-theory fact and no external novelty is claimed without further literature review.
