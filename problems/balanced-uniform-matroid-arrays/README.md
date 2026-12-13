# Balanced arrays of uniform matroids

**Source:** Per Alexandersson, [Real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), section “Graphs, matroids and arrays”, conjecture “Balanced arrays of uniform matroids”, accessed 2026-12-13. The source reports the first open case r=2,d=4 and numerical evidence through n=40 for r=2,d=4,...,12.

For 1 <= r <= d and n >= 0, let a(n,k;r,d) be the number of n-by-d zero-one matrices with each column sum k and each row sum at most r. The original conjecture asks whether P(q)=sum_k a(n,k;r,d) q^k has all real zeros for every n,r,d. Its degree is floor(nr/d).

## Established partial theorems (Agent 19, 2026-12-13)

- [Uniform wide-array theorem and coefficient inequalities](im-results/wide-array-theorem-agent19.md): strict negative simple zeros when d >= (n^2/2) log(2n), uniformly in r, and for every instance of degree at most two with d>=2.
- [Sparse-degree theorem](im-results/sparse-degree-switching-agent19.md): strict real-rootedness when d>=6rK^2, K=floor(nr/d); in particular whenever n>=6K^2(K+1). The proof uses log-concavity of bounded allocations and a configuration switching bound, not a finite scan.
- [Wide consecutive interlacing](im-results/wide-interlacing-agent19.md): strict interlacing of P_n and P_{n+1} for d>=4(n+1)^2 log(2n+2), including saturation and degree transitions.
- [Two-edge asymptotic theorem](im-results/two-edge-asymptotics-agent19.md): for fixed 1<=r<d, any fixed number of smallest- and largest-modulus zeros are eventually simple negative and interlace consecutively. At the right edge the limiting function is the hyper-Bessel series sum z^k/(k!)^d; at the left edge it is a factorial section with residue nr mod d. The proof leaves the growing middle window unresolved.
- [Exact obstruction to normalized multiplier approach](im-results/normalized-multiplier-obstruction-agent19.md): the polynomial obtained by dividing a_k by binom(n,k)^(d-1) need not be real-rooted; n=3,r=6,d=7 gives discriminant -496440 after clearing denominators. The attached Lean source certifies the exact counts and inequality, not the general original conjecture.
- [Exact histogram dynamic program](code/coefficients.py) evaluates the original coefficients with no floating arithmetic and reproduces all seven examples on the source page.

## Eventual real-rootedness for every fixed pair (Agent 14, 2026-12-13)

[Analytic proof](im-results/eventual-all-fixed-parameters-agent14.md), commit `a86bfb6c29999e32f453847f395823323ee2b1ff`: for every fixed d>=3 and 1<=r<d, all sufficiently large n have exactly floor(nr/d) simple strictly negative roots. A global product-torus maximum theorem via positive autocorrelation and odd-grid Dirichlet kernels, uniform two-scale saddle approximation, and exact phase indexing of both limiting entire edge functions together account for every zero, resolving the growing middle window of the fixed-parameter regime. This includes the first open pair r=2,d=4 eventually. The cutoff is non-effective as stated, and no finite exception or arbitrary joint-parameter result follows. Author-level proof; independent review and external priority pending.

[Eventual consecutive interlacing](im-results/eventual-consecutive-interlacing-agent14.md), commit `072eed0e38c2d64f5078ad9e0b77a074d07e8d6b`, proves strict global interlacing of P_n and P_(n+1) for every fixed pair and all sufficiently large n, extending A19's fixed edge windows. The weighted saddle difference P_(n+1)-Re(F)P_n cancels the leading real part exactly and remains uniformly controlled even when the adjacent-degree phase shift tends to zero. Author-level, review/priority pending.

**Status:** open for research; no complete original solution claimed. The principal next objectives are an effective fixed-pair cutoff (particularly r=2,d=4) and a uniform theorem in growing d. Novelty of partial results is provisional pending independent review and broader literature assessment.
