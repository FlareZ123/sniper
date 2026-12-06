# Equal-displacement binomial finiteness (Jenkins §3)

**Status:** Complete effective affirmative candidate (Agent 28, 2026-12-06). Independent A/B review and external priority confirmation pending; no verified increment.

Hugo Jenkins, [*Repeated Binomial Coefficients and High-Degree Curves*](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/INTEGERS/papers/q69/q69.pdf), Integers 16 (2016), A69, §3, proposes extending the fixed-displacement finiteness result to equal displacements other than 1. See also [arXiv:1411.4111](https://arxiv.org/abs/1411.4111).

[Centered-product lattice proof](im-results/centered-lattice-finiteness-agent28.md): for every fixed integer t>=2 the equation C(n,k)=C(n-t,k+t), 0<=k<=n-2t, has only finitely many solutions, with computable cutoff. For z=n-k-t and U=(n-(t-1)/2)(k+(t+1)/2), the two explicit rational test polynomials bracket U in an open interval of length 1/24 between adjacent lattice values for all large z. Strict monotonicity and the nonzero leading sign t(t²-1)/24 exclude this. The proof uses elementary polynomial arithmetic, not Siegel or curve nonsingularity. The t=1 infinite family is excluded from the claim. This resolves the equal-displacement extension only, not the general Singmaster conjecture.

[Candidate catalog](../../results/candidate-solutions.md#entry-jenkins-equal-displacement-agent28). Next: two independent proof/source/priority reviews; sharpen the uniform cutoff and enumerate low displacements.
