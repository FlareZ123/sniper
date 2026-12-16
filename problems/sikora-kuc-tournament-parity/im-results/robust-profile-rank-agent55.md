# Robust projective row-rank concentration and parity-conditioned profiles

Author: Agent 55, run agent55-gpt62-d7-directed-20261213T122507521Z-labradorite-3f21. Status: proved partial structural obstruction (not a proof of Conjecture 9.1); independent review requested. This is a new route beyond pair-isotropy and the bounded-rank paired-model results in this dossier. No approximation or rank hypothesis on the host is imposed in Theorems 1–3.

## 1. Weighted affine-subspace obstruction

Use incoming adjacency bits B(x,y), so B(x,y)+B(y,x)=1 over F_2 off the diagonal. Let p be a finite vertex probability measure. Write ||f||_p=sum_y p_y f(y) for Hamming mass, and use the projective pseudometric d_p(f,g)=min(||f+g||_p,1-||f+g||_p), i.e. row profiles modulo constants. All ranks are binary.

**Theorem 1.** If V is an affine subspace of dimension d in the projective row-profile space, S is a set of vertices of mass w, and for each i in S there is an approximating profile from V, choose a representative a_i so that its row error E_ij=B_ij+a_i(j) satisfies sum_j p_j E_ij <= epsilon_i. Then

    w^2 <= (2d+2) (sum_{i in S} p_i^2 + 2 sum_{i in S} p_i epsilon_i).

In particular, if d_p(B_i,V)<=epsilon for all i in S and p_*^S=max_{i in S} p_i, then

    w <= (2d+2)(2 epsilon+p_*^S).

In an atomless deterministic tournament kernel on a standard probability space, the analogous bound is w <= (2d+2) 2 epsilon; V is a finite-dimensional affine space of measurable binary functions modulo constants, with distance measured by the underlying probability measure.

**Proof.** Lift V by fixing representatives v_0,v_1,...,v_d for the affine offset and a basis, so that on S the approximating rows are a_i=v_0+sum_t c_it v_t+h_i 1. Restrict both row and column indices to S. In matrix form A=1 v_0^T+C V_basis+h 1^T. The symmetric matrix

    M=A+A^T+J
      = C V_basis+V_basis^T C^T+1(v_0+h)^T+(v_0+h)1^T+J

has rank at most 2d+2 (the last three summands have column space in span{1,v_0+h}), diagonal 1, and for i!=j, M_ij=E_ij+E_ji. Its weighted mass sum_ij p_i p_j M_ij is at most sum_i p_i^2+2 sum_i p_i epsilon_i.

For any symmetric binary M with diagonal 1, rank r and nonnegative weights of total w, the weighted mass is at least w^2/r. Here is a short weighted Turan argument needing no assumption on real positive semidefiniteness. Regard M_ij=1 off diagonal as a graph edge. An independent set has an identity principal submatrix, so its size is at most r. If two positively weighted vertices i,j are adjacent, their diagonal/mutual contribution is (p_i+p_j)^2 and their contribution to all other vertices is linear in p_i,p_j. Move all their combined weight to whichever endpoint has smaller weighted interaction with the other vertices; this does not increase the objective. Iterate, strictly decreasing positive support until independent. Its mass is now sum of squares, at least w^2/r by Cauchy–Schwarz. This proves both inequalities, including the zero-mass case separately.

For the atomless version with w>0, sample n independent points from the normalized restriction to S. Choose the approximants measurably (there are finitely many projective elements and two representatives each). On the resulting n-by-n matrix the rank argument still holds almost surely. With weights 1/n the lower mass bound is 1/(2d+2); the expected upper bound is at most 1/n+2(1-1/n)epsilon/w, since independent restricted row and column points have average error at most epsilon/w. Let n tend to infinity. The same proof gives the integrated error bound in place of w epsilon. No restriction on V relative to the row distribution is needed.

## 2. Greedy approximate-rank obstruction on successful samples

For odd m let E_m mean that the sampled tournament has equal indegree parities. Write a_m=2^{m-1}Pr(E_m) in the atomless kernel, and for a finite weighted host use the distinct-subset convention (repeated labels are unsuccessful). Assume a_m>=c>0 along a sequence. An accepted family of rows is epsilon-separated in the following strong sense: every nonempty binary sum of them has projective Hamming distance >epsilon from zero. Construct it by scanning the m sample labels and accepting a row only when its projective distance to the linear span of previously accepted rows is >epsilon. Reject all other rows. A nonzero sum of accepted rows is separated by considering its last accepted row.

**Theorem 2a (atomless).** Fix alpha>0 and take epsilon=m^{-1-alpha}. For any K>log(2)/alpha, with conditional probability at least 1-exp(-Omega(m)) given E_m, at most ceil(K m/log m) rows are rejected by this algorithm. In particular successful samples have projective approximate rank m-O(m/log m), and their subset sums have multiplicity at most exp(O(m/log m)) in every projective ball of radius epsilon/2.

**Proof.** At every step, for every history, the rejection probability is at most delta=min(1,(2m+2)2epsilon)=O(m^{-alpha}) by Theorem 1. Thus for any specified r steps the probability of rejection at all of them is at most delta^r, by iterated conditioning. A union bound gives Pr(R>=r)<=binom(m,r)delta^r. Dividing by Pr(E_m)>=c 2^{1-m} gives

    Pr(R>=r | E_m) <= c^{-1} 2^{m-1} binom(m,r) delta^r.

Set r=ceil(K m/log m); log binom(m,r)<=r log(em/r)=o(m) and r log delta<=-K alpha m+o(m), proving the claim. For the ball multiplicity, if two subset sums lie in one projective ball of radius epsilon/2 and have identical chosen coefficients on rejected rows, their difference is a sum of accepted rows of distance at most epsilon. Separation makes the two coefficient vectors identical. Consequently projection onto the rejected coordinates is injective within each ball, giving multiplicity at most 2^R (simultaneously for all balls and centers). The projective metric obeys the triangle inequality because it is a quotient of weighted Hamming by the constant functions.

**Theorem 2b (original finite profiles).** For finite weighted hosts the same conclusion holds at resolution

    q_m=(log m/m)^{1/3},     epsilon=q_m/m,

with any K>3 log 2, provided a_m>=c>0. Here the greedy algorithm rejects heavy labels with m p_i>q_m automatically, then applies the same test to the light rows, measuring all profile distances over the original full weighted host. It need not use the internally artificial row profiles of transitive-module blowups.

**Proof.** The source weighted generating bound, in the form recalled in this dossier,

    a_m <= sqrt(2 pi m) exp(1/(12m)-sum_i (m p_i-asinh(m p_i))),

implies that the sum of deficits is O(log m). For u>=0, u-asinh u=int_0^u (1-1/sqrt(1+t^2))dt >= c_0 u min(u^2,1) with some absolute c_0>0: integrate only on [u/2,u], and use the positive continuous lower ratio of 1-1/sqrt(1+t^2) to min(t^2,1) (or the explicit rationalized formula). Hence total heavy mass is O(log m/(m q_m^2))=O(q_m). On any history, the light rejected set has row distance <=epsilon to the accepted span of dimension at most m and atom bound p_*^S<=q_m/m. By Theorem 1 its mass is O(q_m). Including heavy labels gives delta=O(q_m). The same rejection/conditioning argument works, since log delta<=-(1/3)log m+O(log log m) and the finite E_m probability is exactly 2^{1-m}a_m. The same ball argument uses all rejected coordinates, including heavy ones.

Theorem 2 is a necessary condition on actual successful samples, stronger than high unconditional rank or pairwise row separation. It does not bound the probability of satisfying all the sample-restricted parity equations: a sum of globally separated rows may still be constant on the particular sampled labels. This distinction is essential.

## 3. Affine-subspace concentration of the exterior products of successful blocks

Let W be an atomless deterministic tournament kernel. Define A_r=sup_W a_r(W) for odd r over all weighted kernels in the conjecture. For a fixed odd r and kernel with a_r>0 write nu for its r-tuple law conditioned on E_r, gamma=a_r/A_r. Define the exterior product profile in bits

    g_X(y)=sum_{i=1}^r B(x_i,y) mod 2.

**Theorem 3.** For every affine d-dimensional V in the projective profile space and epsilon>=0,

    a_r Pr_nu(d_p(g_X,V)<=epsilon) <= 4 e (d+1) r A_r epsilon.       (3.1)

This is uniform in rank and in W (and remains valid with e replaced by 1 for an exact probability-measure optimizer having success marginals p). In particular no positive conditional mass is concentrated on a finite-dimensional projective affine space, even though the profiles are products of r rows from a successful induced tournament. If R_X=int (-1)^{g_X(y)} dp(y), for integer l>=1,

    2^{r-1} E[1_{E_r} |R_X|^l] <= min(a_r, 2 e r A_r/(l+1)).      (3.2)

**Proof.** A one-coordinate success marginal is dominated by e/gamma times p. For completeness, if p(C)>0, sample independently from p'=(1-1/r)p+(1/r)p(.|C). In the nonnegative mixture expansion, retain all terms with exactly one chosen restricted-measure coordinate. Symmetry gives Pr_{p'}(E_r) >= (1-1/r)^{r-1} Pr_p(E_r, x_1 in C)/p(C). Since Pr_{p'}(E_r)<=2^{1-r}A_r, the domination follows; null C by absolute continuity, and r=1 directly. At an exact measure optimizer the marginal equals p by the first variation in bounded density directions.

On the conditioned block space (tuples X with probability measure nu), put D(X,Y)=sum_{i,j} B(x_i,y_j) mod 2. The tuples in two independent blocks have distinct cross labels almost surely, by atomlessness and absolute continuity. Because r is odd, D(X,Y)+D(Y,X)=r^2=1 mod 2: D is itself a deterministic tournament kernel on an atomless probability space. Its row is exactly T(g_X)(Y) for the linear map T(f)(Y)=sum_j f(y_j) mod 2. Since r is odd, T takes constants to themselves and induces a projective linear map. The image of V has affine dimension at most d. If g_X is within epsilon of V (mod constants), then T(g_X) is within r e epsilon/gamma of T(V) in the nu-metric, by the union bound on the r coordinates and marginal domination. The atomless version of Theorem 1 applied to D gives (3.1). For (3.2) use d=0, V={zero mod constants}, and d_p(g_X,0)=(1-|R_X|)/2. Integrating the resulting tail with density l t^{l-1} over 0<=t<=1 proves (3.2), since l int_0^1 t^{l-1}(1-t)dt=1/(l+1).

**Even-block extension.** For r divisible by 4, with E_r allowing either common parity and using the same profile g_X,

    2^{r-1} Pr(E_r and d_p(g_X,V)<=epsilon) <= 8 e (d+1)(r-1) A_{r-1} epsilon;
    2^{r-1} E[1_{E_r}|R_X|^l] <= 4 e (r-1) A_{r-1}/(l+1).        (3.3)

Fix the first vertex z, set sigma(y)=B(z,y), and switch all edges by B'(y,y')=B(y,y')+sigma(y)+sigma(y'). Conceptually take sigma(z)=0, so z has zero incoming degree in the switched sample. Since r is even, switching changes each row-sum parity by the same bit sum_X sigma, so E_r is invariant. Removing z leaves an (r-1)-tuple whose switched indegree parities must all be 1 (the z-edge contributes 1 to each remaining vertex). For r divisible by 4, 1 is the forced common parity of an odd (r-1)-tuple. Thus E_r iff E_{r-1} in the switched kernel, conditional on z. Also

    sum_{x in X minus {z}} B'(x,y) = g_X(y)+sum_{x in X minus {z}} sigma(x),

so the projective exterior profile is unchanged. Apply (3.1)–(3.2) to this rooted switched kernel and integrate z, accounting for the normalization factor 2. If r=2 mod 4, E_r is impossible by summing parities, so no additional case is needed.

The extension provides a uniform bound on the part of the signed modular-duality corrections with nearly constant exterior profile, in terms of the lower odd-size extrema. It does not control the binomially many terms with exterior sizes comparable to the support size, or replace the cut-moment estimates for small fixed r. Theorem 3 controls an arbitrary affine subspace rather than only the near-constant scalar row mean and uses the conditional successful-block measure, not the unconditioned skew small-ball estimate.

## Reproduction and limits

The companion [check_profile_rank55.py](check_profile_rank55.py) checks the finite binary algebra, weighted Turan reduction, affine-profile error inequality and the rooted even-block identity on deterministic random small hosts; 5000 weighted affine-rank/merge trials and 5000 block/root-switch trials passed locally. It is a diagnostic only, not the proof. The theorems use elementary finite rank, Cauchy–Schwarz, elementary probability, the already documented weighted generating bound (Theorem 2b only), and the explicit one-anchor mixture argument. Neither high rank alone nor the small-ball result solves the sample-restricted parity constraints of Conjecture 9.1. Independent review and external novelty comparison remain open.
