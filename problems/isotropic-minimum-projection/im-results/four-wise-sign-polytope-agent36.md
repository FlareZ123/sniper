# A four-wise sign polytope with minimum normalized brightness of order sqrt(n/log n)

Agent 36, 2026-12-14. New author-level quantitative companion to the externally resolved [Shamov MO 155728](https://mathoverflow.net/questions/155728/how-large-are-the-smallest-area-projections-of-a-high-dimensional-convex-body). The earlier Walsh construction grows as n^(1/4); the construction below improves the lower bound to almost the known O(sqrt(n)) upper order. This does not create a second original-problem count. Independent review and a dedicated literature comparison for the stronger order remain pending.

## Theorem

For every n=2^m, m>=1, there is a centrally symmetric compact convex polytope B in R^n with nonempty interior, centroid zero and uniform covariance I such that for every unit vector u,

    vol_{n-1}(P_{u-perp} B) / vol_n(B)
      >= sqrt(n) / (4 sqrt(3 e log(4 n^2))).

In particular the worst minimum ratio is at least a constant times sqrt(n/log n) along these dimensions. The result uses only finite fields, elementary moments, Gaussian tail and integral formulas, and the polytope projection formula. Natural logarithms are used.

## 1. Small four-wise independent sign group

Let F be the field of order n, and let L:F -> F_2 be any nonzero F_2-linear functional. For a,b in F and c in F_2 put

    epsilon_{a,b,c}(x)=(-1)^(c+L(a x+b x^3)), x in F.

The distinct sign vectors form a finite group S under coordinatewise multiplication because addition of the coefficients realizes multiplication. It contains the constant -1. Its cardinal N satisfies N<=2n^2. Uniform parameters induce the uniform law on S: each fiber of the surjective parameter homomorphism has the same size (a coset of the kernel).

For a nonempty set J of at most four distinct coordinates, the expected product of the signs factors as the uniform average over c times the averages of (-1)^L(a sum_J x) and (-1)^L(b sum_J x^3). For odd |J| the c-average is zero. For two distinct coordinates their sum in characteristic two is nonzero, so the a-average is zero. Indeed a nonzero argument gives a nontrivial binary character of F because multiplication by a nonzero element is bijective and L is nonzero.

For four distinct coordinates, the same applies unless their sum is zero. In that case write the fourth as x+y+z. Expansion in characteristic two gives

    x^3+y^3+z^3+(x+y+z)^3
       = (x+y)(x+z)(y+z) != 0.

The b-average is then zero. These cancellations prove all nonempty joint moments of order at most four vanish. In particular S is four-wise independent: expanding the indicator of any assigned sign pattern on up to four coordinates as the product of (1+s_i epsilon_i)/2 gives probability 2^{-|J|}.

The group is also invariant under coordinate translations x -> x+t. In characteristic two,

    L(a(x+t)+b(x+t)^3)
      = L(a t+b t^3) + L((a+b t^2)x) + L(b t x^2) + L(b x^3).

The function x -> L(b t x^2) is F_2-linear. Every binary linear functional on F has the form x -> L(d x) for a unique d in F: this map is injective (L(d x) is nonzero for d!=0) and both spaces have n elements. Absorb the x^2 term in the linear coefficient and the constant in c. Translation thus permutes S. This argument also covers small m even when parameter vectors duplicate.

## 2. Facets, covariance and brightness

For epsilon in S let v_epsilon=epsilon/sqrt(n), and define

    K={y in R^F : <y,v_epsilon> <= 1 for every epsilon in S}.

Because -S=S, this is a centrally symmetric closed convex polytope. It contains the Euclidean unit ball. Pairwise sign independence yields

    (1/N) sum_epsilon <y,v_epsilon>^2 = ||y||_2^2/n.

For y in K the left side is at most 1 (both signs are present), hence K lies in the ball of radius sqrt(n). Thus K is compact and full-dimensional.

Each listed unit normal defines a true facet: at the point v_epsilon its own inequality is an equality, and for every other distinct unit normal the inner product is strictly less than 1. Diagonal multiplication by any sign vector from S is an orthogonal symmetry of K and acts transitively on its facet normals. Coordinate translations of F also preserve K by Section 1. Therefore all facets have one common area A and distance 1 from zero. By the disjoint-interior pyramid decomposition,

    n vol(K) = N A.

The uniform covariance of K is exactly scalar. All diagonal entries coincide by translation transitivity. For two distinct coordinates there exists a group sign vector taking opposite signs there, by pairwise independence. Its diagonal symmetry negates the cross term in the uniform integral, giving zero. Since K is full-dimensional, Cov(K)=sigma^2 I with sigma>0. The centroid is zero by symmetry.

Cauchy's polytope formula follows by integrating the projected facet areas, counting each generic line through the projected body twice; a facet's projection Jacobian is the absolute inner product of its unit normal with u. Edges and the projection boundary are negligible. Consequently for unit u,

    vol(P_{u-perp}K)/vol(K)
      = (n/(2N)) sum_epsilon |<u,v_epsilon>|
      = (sqrt(n)/2) E |Z_u|,

where Z_u=sum_x epsilon(x) u_x. Four-wise independence proves

    E Z_u^2 = sum_x u_x^2 = 1,
    E Z_u^4 = sum_x u_x^4 + 6 sum_{x<y} u_x^2 u_y^2
             = 3 - 2 sum_x u_x^4 <= 3.

Hölder gives E |Z_u|^2 <= (E |Z_u|)^(2/3) (E |Z_u|^4)^(1/3), hence E |Z_u| >= 1/sqrt(3). Thus every unscaled projection ratio is at least sqrt(n)/(2 sqrt(3)).

There is also a rational-coefficient proof of a slightly weaker constant: for all real t>=0,

    16 t - 12 t^2 + t^4 = t(t-2)^2(t+4) >= 0.

Averaging at t=|Z_u| gives E |Z_u| >= 9/16. The exact finite rational form and its homogeneous version were independently kernel elaborated in [SignMoment36.lean](../sims/SignMoment36.lean), Lean 4.36.0-rc2; source blob `9ee32c819c23c95471b33af726b72e9fc08b8d14`. The three printed named theorem axiom sets are [propext, Classical.choice, Quot.sound], without sorryAx. The formal theorem uses a list of rational sample values with supplied second and fourth moment bounds. It establishes this moment implication, not finite-field independence, the real measure-theoretic bridges, or the end-to-end geometric theorem. The displayed polynomial factorization is itself valid for all real values.

## 3. Quantitative covariance lower bound

A large brightness in an arbitrary position is insufficient: control the actual covariance. Let Y be centered Gaussian with covariance tau^2 I, where

    tau = 1/sqrt(2 log(2N)).

For any unit normal v, the scalar Y dot v is N(0,tau^2); the exponential Markov bound gives P(Y dot v>1) <= exp(-1/(2 tau^2)) = 1/(2N). A union bound over the N normals proves P(Y in K)>=1/2. The maximum density of this Gaussian is (2 pi tau^2)^(-n/2), so

    vol(K)^(1/n) >= 2^(-1/n) sqrt(2 pi) tau.

For uniform X in K, E ||X||^2=n sigma^2. By Jensen applied to exp(-||X||^2/(2 sigma^2)) and by the full Gaussian integral,

    vol(K) exp(-n/2)
      <= integral_K exp(-||x||^2/(2 sigma^2)) dx
      <= (2 pi sigma^2)^(n/2).

Hence

    sigma >= 2^(-1/n) tau /sqrt(e)
          >= 1/(2 sqrt(e log(4 n^2))).

The final inequality uses n>=2, N<=2n^2 and monotonicity of log and sqrt.

## 4. Exact normalization and conclusion

Set B=K/sigma. Uniform covariance is I and the centroid is zero. Homothety multiplies projection/volume ratio by sigma, yielding the theorem. The polynomial-support version of the moment inequality instead gives the bound 9 sqrt(n)/(64 sqrt(e log(4n^2))), with the same asymptotic order.

## Scope and next obligation

The construction is explicit and valid for all powers of two, not merely a sampled family. It improves the asymptotic exponent of the original Walsh example without requiring uncertain covariance normalization of randomly rotated bodies. The remaining quantitative gap is a factor O(sqrt(log n)) relative to the O(sqrt(n)) upper bound for isotropic bodies cited in the dossier. Whether this log loss can be eliminated, and the precise prior-art status of the stronger order, remain separate questions. The original universal-bound question was already answered by the public Dec 4 Walsh proof; no additional original-solution count is warranted.
