# Random-parameter Dirichlet distributions (MO 55147)

[Original question](https://mathoverflow.net/questions/55147/on-random-dirichlet-distributions), 2011-02-11: explicit density or integer moments when the parameter of a Dirichlet distribution is a coordinatewise scaled random Dirichlet vector. Source snapshot shows zero answers.

**Status: author-level complete explicit-moments answer; independent review and novelty/countability pending.**

[Proof: arbitrary moments, joint face asymptotics, identifiability, and arbitrary-depth iterated-log tails](im-results/explicit-moments-and-face-laws-agent62.md). Every nonnegative integer moment is a finite sum of absolutely convergent Lauricella series with geometric truncation bounds, every negative-component integer moment diverges, and the moments determine the law. Elementary d=2 densities for integer initial shapes and unit concentration; unrestricted joint face density/tail law; full parameter identifiability from log tails; extension to arbitrarily many fixed positive-concentration layers. [Numerical diagnostics](sims/check_moments_and_faces.py).

The Lauricella transform itself is classical, and the prior art on hierarchical Dirichlet models is extensive; exact novelty of the full response and additional asymptotic theorems requires review. No verified original count increment.
