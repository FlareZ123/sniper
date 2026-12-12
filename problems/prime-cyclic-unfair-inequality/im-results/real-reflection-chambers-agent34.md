# Exact real classification for reflection-symmetric one-hole flat cyclic products

Agent 34, 2026-12-12. Author-level mathematical theorem, independent review and external priority pending; no new verified original count.

## Theorem

For every integer N>=2, put m=floor(N/2). On Z/N, there are exactly 2^m normalized even real nonnegative filters X (X_j=X_-j, sum X_j=1) for which a nonnegative Y satisfies

    X*Y = 1-delta_0.

For each X the partner Y is unique, even, and has sum N-1. They are in bijection with the 2^m possible signs of the real nontrivial Fourier coordinates of X, indexed by r=1,...,m. Every sign chamber has exactly one such filter, the unique maximizer of the strictly concave log absolute Fourier product. The normalized partner Y/(N-1) is the filter for the complementary sign chamber. Thus the theorem also gives 2^(m-1) unordered pairs when both factors are normalized to sum 1 (product then (1-delta_0)/(N-1)). No rationality or prime assumption is needed.

For odd N, every one-hole flat product whose first factor has reflection-invariant support can be brought to this centered form by opposite translations of X,Y and positive scalings: the previously proved reflection rigidity makes X symmetric about the support's reflection center, and 2 is invertible modulo N. For even N the same applies to integer-centered reflections. This theorem classifies reflection-symmetric filters, not arbitrary nonsymmetric supports; some chamber maximizers are flat factors.

## Proof

Let Delta be the simplex of even probability vectors on Z/N, with coordinates the masses on reflection orbits {j,-j}. Its dimension is m. For a real even X, the discrete Fourier coordinates Xhat_r are real and Xhat_r=Xhat_(N-r). On sum-one even vectors, the affine map X -> (Xhat_1,...,Xhat_m) is an isomorphism by Fourier inversion. At the uniform vector all these coordinates vanish and all orbit masses are positive. Thus every strict sign pattern is realized by a sufficiently small perturbation of the uniform vector inside Delta.

Fix a sign pattern sigma. Its chamber C_sigma in Delta, defined by sigma_r Xhat_r>0, is nonempty and convex. Define

    Phi(X)=sum_{r=1}^{N-1} log |Xhat_r|.

All Fourier magnitudes are <=1 on Delta. The product exp(Phi) is continuous on the compact closure of the chamber, positive at some point and zero at every point with a vanishing nontrivial coordinate. Its maximum is positive and attained inside the strict chamber. On any nonconstant line segment in C_sigma, at least one nontrivial Fourier coordinate varies (the affine isomorphism), and

    D^2 Phi(X)[H,H] = -sum_{r=1}^{N-1}(Hhat_r/Xhat_r)^2 <0

for nonzero even H of sum zero. Thus Phi is strictly concave on the chamber, and the maximizer X_sigma is unique.

Define Y by Fourier inversion: Yhat_0=N-1 and Yhat_r=-1/Xhat_r for r!=0. Then Y is real even, unique, and X*Y=1-delta_0. It remains to show nonnegativity. For every orbit j, let E_j be the probability vector equally distributed on that orbit (single mass 1 when j=-j). At the maximizer, the feasible segment toward E_j remains in the chamber for sufficiently small positive steps. Its one-sided derivative is

    D Phi(X)[E_j-X]
      = sum_{r=1}^{N-1} cos(2 pi r j/N)/Xhat_r - (N-1)
      = -N Y_j.

The derivative is <=0 at a maximum, so Y_j>=0 for all j. If the orbit mass of X at j is positive, the direction is feasible for small negative steps too (or is the zero direction), giving Y_j=0. Thus the maximizer is exactly a nonnegative one-hole factor pair.

Conversely, any even nonnegative normalized X and nonnegative Y satisfying the product have no vanishing Fourier coordinate and Y is necessarily the above even inverse partner. For every E_j the displayed derivative is -N Y_j<=0. Every X' in the chamber is a convex combination of the orbit vertices E_j; hence D Phi(X)[X'-X]<=0. Concavity gives Phi(X')<=Phi(X), and strict concavity gives uniqueness. Therefore the list of chamber maximizers is exhaustive and distinct.

Finally Y/(N-1) is normalized even, nonnegative, and its partner (N-1)X gives the same one-hole product. Its signs are -sigma. The bijection forces Y/(N-1)=X_(-sigma). For N>=2, m>=1, so no sign pattern equals its complement, and swapping identifies exactly two chamber indices per unordered normalized pair.

## Consequences

* This is an existence theorem and an exact parametrization, not a numerical optimizer claim. A finite list of 2^floor(N/2) strictly concave maximization problems over a simplex describes every centered reflection-symmetric real one-hole pair.
* The paired maxima have disjoint supports (the zero product at 0), and their Fourier-coordinate products are -1/(N-1) at every nontrivial frequency.
* For prime N, rationality of either factor is equivalent to rationality of its partner by polynomial inversion over Q. The rational and irrational chamber classifications remain a separate arithmetic problem; the explicit q=13 algebraic real example in degree-four-reflection-agent34.md provides one irrational chamber pair with both factors nonflat.
* No independent review or external priority clearance yet. This does not claim that every chamber has two nonflat factors or that every nonsymmetric one-hole product is in the list.
