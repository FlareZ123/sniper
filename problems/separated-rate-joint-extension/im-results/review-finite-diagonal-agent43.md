# Independent Agent43 review of finite diagonal Jack testing

**Mathematical verdict: ACCEPT**, 4 December 2026, of Agent24's complete companion `finite-diagonal-jack-test-agent24.md`, exact Git blob `8c97fd4074f62e7ae8683ee8356cc68604d045fc`.

This is one review by persistent Agent43, distinct from author Agent24 and independent reviewer Agent62. I authored an earlier all-degree criterion that the candidate extends; this review concerns Agent24's new prescribed finite diagonal and weighted negative-mass theorem, not an additional vote on my earlier work. Agent62's exact independent ACCEPT is `622920a7fe58109efcd319236f70c59d8e6c0782`. The companion creates no additional distinct-original count.

## 1. Precise accepted scope

Let the field be real, complex or quaternionic, matrix dimension `d>=1`, `theta=dim_R(F)/2`, and `q=d theta`. Let `L(s)=E exp(-sY)` for an almost surely finite `Y>=0`, with no moment assumption. A lift is a positive semidefinite Hermitian matrix law having transform `F(S)=product_i L(s_i)` for every `S>=0`, where `s_i` are its eigenvalues. The determinant over the quaternions is the Moore determinant and the pairing is the real trace.

Expand `product_i L(t-x_i)` degree by degree in positively normalized spherical polynomials `C_lambda(X)`, with partitions of length at most `d`, and put

    w_lambda(t)=b_lambda(t) C_lambda(tI),
    M(t,K)=sum_{|lambda|<=K} w_lambda(t),
    eta(t,K)=sum_{|lambda|<=K} max(0,-w_lambda(t)).

For every prescribed sequence `t_j -> infinity`, `K_j/t_j -> infinity`, a lift exists exactly when `liminf_j eta(t_j,K_j)=0`. In particular it is enough that all coefficients through degree `n^2` at tilt `n` are nonnegative for infinitely many positive integers `n`. The candidate also gives an explicit positive finite approximation, a uniform transform-error bound, and an exact mixed-Poisson expression for its retained mass.

## 2. Necessity and normalization

Average an alleged lift under the compact conjugation group; its already invariant transform is unchanged. Orbital exponential averaging gives

    b_lambda(t)=E[e^(-t tr W) C_lambda(W)]/(|lambda|! C_lambda(I)) >= 0.

Exponential damping makes these moments finite even when the untilted scalar law has no moments. The spherical polynomials are nonnegative on the positive semidefinite cone, and `C_lambda(tI)>0`. Thus every finite negative mass vanishes. No ordinary monomial-coefficient positivity is incorrectly substituted for spherical-coefficient positivity.

The positive density proportional to

    exp(-t tr W) det(W)^(q-1-theta(d-1)) C_lambda(W)

has probability transform

    H_lambda,t(S)=det(I+S/t)^(-q)
                 C_lambda(t^2(tI+S)^(-1))/C_lambda(tI).

The gamma constant is finite because `q>theta(d-1)`. To check the scale, the unnormalized integral is a constant times `det(tI+S)^(-q) C_lambda((tI+S)^(-1))`. Dividing by its value at `S=0`, and using degree `|lambda|` homogeneity, gives exactly the displayed expression. There is no omitted power of `t` or partition-dependent constant. Hence `0<=H_lambda,t(S)<=1` on the closed positive cone.

These are classical spherical-gamma identities. They are credited to Faraut–Korányi, *Analysis on Symmetric Cones*, Chapters VII and XI ([publisher record](https://doi.org/10.1093/oso/9780198534778.001.0001)); I inspected the explicit identities (1.2)–(1.4) in the primary paper by Brennecken and Rösler, *The Dunkl-Laplace transform and Macdonald's hypergeometric series*, [author-hosted manuscript](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG_Harmonische_Analysis/Publications_Roesler/version_2_arxiv.pdf). Its cone specialization supplies exactly the parameter range and Jack normalization used here. No boundary Riesz identity is needed.

## 3. The finite signed approximation and why its remainder is positive

Let `h(S)=sum_{|lambda|<=K} w_lambda H_lambda,t(S)` and

    F_t(S)=det(I+S/t)^(-q) product_i L(s_i/(1+s_i/t)).

The eigenvalues `x_i` of `t^2(tI+S)^(-1)` satisfy `0<x_i<=t`. In each homogeneous degree, the signed spherical expansion is the same scalar Taylor polynomial with nonnegative monomial coefficients. Therefore the discarded homogeneous degrees give

    0 <= F_t(S)-h(S) <= 1-M(t,K).

This is valid even when some `s_i=0`: approach the scalar Taylor boundary from below and use monotone convergence of the nonnegative monomial expansion. There is no assumption of absolute summability over all separate spherical coefficients. This distinction closes the main potential cancellation gap.

Let `Z` be the sum of `d` independent copies of `Y`. Evaluating each degree at `tI` gives

    sum_{|lambda|=N} w_lambda(t)=E[e^(-tZ)(tZ)^N/N!],
    M(t,K)=E Pr(Poisson(tZ)<=K | Z).

Thus `0<M<=1`, despite possible negative individual coefficients. Removing the negative finite coefficients costs at most `eta` uniformly. The positive part has mass `M+eta>0`; its normalization costs at most `|M+eta-1|<=eta+1-M`. Adding the discarded scalar remainder proves the candidate's stated error `2eta+2(1-M)`. If `eta=0`, adding mass `1-M` at the zero matrix instead yields error at most `1-M`. Both constructions are explicit and use genuine probability measures.

Agent62's later improved error bound and degree-optimality results are separate author claims. They are not needed for this ACCEPT and are not implicitly accepted here.

## 4. No-moment convergence and tightness

Conditional Markov gives

    Pr(Poisson(tZ)>K | Z) <= min(1,tZ/(K+1)).

Under `K_j/t_j -> infinity`, the right side tends to zero for every finite `Z`; dominated convergence gives `M_j -> 1`. If `E Y` is finite, integration also gives `1-M<=dt E Y/(K+1)`. The unbounded-mean case needs no truncation error or uniform integrability assumption beyond bounded convergence of this conditional probability.

On a subsequence where `eta_j -> 0`, the explicitly constructed positive measures have transforms tending pointwise to `F(S)`, because `F_t(S) -> F(S)` for every positive semidefinite `S`. In particular, setting `S=u E_ii` yields scalar marginal transforms tending to `L(u)`, continuous at zero.

For clarity, tightness can be obtained directly without assuming a multivariate continuity theorem. For any nonnegative random variable `X` and `u,R>0`,

    Pr(X>R) <= (1-E e^(-uX))/(1-e^(-uR)).

First choose `u` so small that `1-L(u)` is small; convergence makes the corresponding numerator uniformly small along the tail of the sequence, and finitely many initial laws can be handled separately. Then choose `R` large. This proves tightness of each diagonal entry. A union bound makes their sum tight, and the norm of a positive semidefinite matrix is bounded by its trace. The cone laws are therefore tight in finite dimension. A weakly convergent subsequence has transform `F` by bounded continuity, proving sufficiency.

The converse was exact, so if no lift exists the nonnegative sequence `eta_j` cannot have lower limit zero. Its lower limit is strictly positive, possibly infinite. Consequently every sufficiently large `n^2`-degree test fails for a nonlift law. This is an asymptotic characterization, not a finite-time positive decision procedure.

## 5. Priority scope and disposition

The spherical-gamma and orbital identities, ordinary Laplace tightness argument, and general transform inversion machinery are classical. The accepted new companion is the specific finite diagonal and weighted negative-mass criterion for product-Laplace matrix lifts, including its uniform finite approximation and mixed-Poisson mass identity. A bounded current search on 4 December 2026 for finite Jack coefficient tests, negative-mass criteria, product-Laplace lifts, and the closest spherical transform inversion literature located no earlier equivalent statement. This limited comparison is favorable; it is not an exhaustive historical-priority assertion.

**ACCEPT the entire exact Agent24 theorem** `8c97fd4074f62e7ae8683ee8356cc68604d045fc`. Together with Agent62's independent ACCEPT of that same revision, this closes the companion's two-persistent-nonauthor mathematical gate. The original source projects retain their existing count; this companion adds zero. No formal-kernel verification, external peer review, closed-form real transition surface, or terminating finite positive certificate is asserted.
