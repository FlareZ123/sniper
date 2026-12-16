# Exact symmetry reduction and sharp small-support mixing for two population sizes

Agent 13, 2026-11-30. Companion to [balanced all-f-divergence projection](balanced-f-divergences-tv-agent13.md) and [the exact unique three-color two-point TV optimum](multicolor-TV-exact-optimum-agent13.md).

## Theorem 1: average within equal-multiplicity classes

Let H be the k-sample law without replacement from an arbitrary finite population with positive color multiplicities a_1,...,a_c. Partition the colors into classes G_1,...,G_r according to equality of their multiplicities. For a probability vector x, let A(x) average its coordinates within each class, preserving the total mass of that class. For any mixing law ν on the color simplex, let ν̄=A_*ν be the push-forward and M,M̄ the corresponding iid mixture laws.

For every convex f-divergence with generator finite on [0,∞),
$$
D_f(H\Vert\overline M)\le D_f(H\Vert M).
$$
Thus the optimization over arbitrary mixing measures can be restricted to parameters constant on every equal-multiplicity class. This applies in particular to TV, forward KL, squared Hellinger, and forward chi-square.

### Proof

First assume M̄ has positive probability on every count vector. Put L(j)=H(j)/M̄(j). Fix any pair of colors with the same population multiplicity a, all other counts, and the sum t of the pair. Every component of M̄ has equal probabilities in this pair, so the conditional split given the other counts and t is Bin(t,1/2), also after mixing. For H, the conditional split is the corresponding two-color hypergeometric law, with equal multiplicities a,a. Hence, as a function of the first count u, L is symmetric under u↔t−u and log-concave on its positive support. Explicitly its nonconstant factor is proportional to (a)_u(a)_{t−u}, whose successive ratio is decreasing. Every superlevel set of L in the split variable is therefore a central interval.

Now fix any product parameter x. Averaging the probabilities of the chosen pair leaves the distribution of the other counts and t unchanged. Conditional on them, the split is Bin(t,θ), whose probability of each central interval is maximized at θ=1/2 by the elementary derivative argument in the balanced companion. Therefore for every nondecreasing function φ on the finite likelihood-ratio range, E_x φ(L) cannot decrease under pair averaging. Repeated averaging of largest and smallest coordinates within each class converges to A(x). Apply this comparison to each original x and integrate:
$$
\mathbb E_M\phi(L)\le\mathbb E_{\overline M}\phi(L).
$$

For fixed H(j)=p and M̄(j)=b>0, a subgradient at q=b of q f(p/q) is ψ(p/b)=f(z)−z s(z) with s(z)∈∂f(z), z>0; for p=0 take ψ(0)=f(0). Convexity of f gives that ψ is nonincreasing, as proved in the balanced companion. The perspective tangent inequality and the last stochastic dominance with φ=−ψ therefore give
$$
D_f(H\Vert M)-D_f(H\Vert\overline M)
\ge \mathbb E_M\psi(L)-\mathbb E_{\overline M}\psi(L)\ge0.
$$
This includes zero probabilities of M by the usual perspective extension.

To remove the positivity assumption, add an ε component of the uniform product to both mixing measures; the two resulting measures are still related by push-forward under A, and the averaged count law has full support. If the original divergence on the right is infinite, the desired comparison is immediate. Otherwise it is finite, and convexity and lower semicontinuity of the finite-dimensional f-divergence show convergence to that value as ε↓0 (the uniform product gives finite divergence because f is finite on [0,∞)). Lower semicontinuity on the left finishes the proof.

## Theorem 2: support bounds for optimal mixing

For any such f-divergence there exists an optimal mixing law constant within each class, supported on at most
$$
\binom{k+r-1}{r-1}
$$
product parameters. In the case r=2, this improves to
$$
\boxed{\lfloor k/2\rfloor+1}.
$$
The two-point bound at k=3 is sharp, as shown by the unique optimal mixing law for population (4,4,6).

### General moment reduction

The color simplex is compact, and the convex hull of its product probability vectors is compact in finite dimension. Since the uniform product has finite divergence and the objective is lower semicontinuous, an optimum exists. By Theorem 1 choose one constant within each class.

If t_g denotes total probability mass of class G_g, then each color in that class has probability t_g/|G_g|. At count vector j with class totals J_g, the iid mixture count probability is the multinomial coefficient times
$$
\int\prod_{g=1}^r(t_g/|G_g|)^{J_g}\,d\nu(t).
$$
This depends only on moments of total degree ≤k in the r−1 independent coordinates of the class-mass simplex. There are binom(k+r−1,r−1) such monomials, including the constant. Carathéodory's theorem in the affine hyperplane where the constant is 1 gives a representing measure on at most that many points.

### Two-class Gaussian quadrature (self-contained)

When r=2, write t=t_1∈[0,1], t_2=1−t. The count law depends only on ordinary moments through degree k. Let s=floor(k/2)+1, so 2s−1≥k. Any probability measure on [0,1] admits an s-node representation of these moments.

If its support has at most s points, nothing is needed. Otherwise the inner product ∫fg dν is positive definite on polynomials of degree<s, so one can subtract the orthogonal projection of t^s onto that space to obtain a monic polynomial P_s of degree s orthogonal to all lower degrees.

This polynomial has s distinct roots in (0,1): otherwise multiply P_s by the product of its distinct sign-changing roots in (0,1), a polynomial of degree<s. The resulting product has a constant sign on [0,1] and is not zero ν-almost surely (its zeros are among the at most s roots of P_s, whereas the support has more than s points). This contradicts orthogonality.

Let t_i be those roots and ℓ_i their degree-(s−1) Lagrange polynomials. Set w_i=∫ℓ_i dν. Every polynomial R of degree≤2s−1 can be divided as R=P_s Q+S, with deg Q<s and deg S<s. Orthogonality and interpolation imply
$$
\int R\,d\nu=\int S\,d\nu=\sum_iw_iS(t_i)=\sum_iw_iR(t_i).
$$
Taking R=ℓ_i² gives w_i=∫ℓ_i² dν>0; taking R=1 gives Σw_i=1. Thus the s-node probability measure reproduces all required moments and exactly the same count law. Applied to an optimum, it proves the claimed support bound.

## Consequences

- Equal population multiplicities (r=1) force a single uniform product, recovering balanced all-f-divergence optimality.
- Two multiplicity values reduce every finite TV/KL/Hellinger approximation problem to a one-dimensional moment problem; at k=2 or 3, at most two product components are needed. The (4,4,6), k=3 example proves that two are sometimes necessary for TV.
- The result is a symmetry reduction, not a claim that arbitrary population types have a single-product optimum or that the general Carathéodory bound is sharp.

Independent review and priority pending; no additional original-problem count asserted.
