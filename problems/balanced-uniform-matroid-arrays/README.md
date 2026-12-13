# Balanced arrays of uniform matroids

**Source:** Per Alexandersson, [Real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), section “Graphs, matroids and arrays”, conjecture “Balanced arrays of uniform matroids”, accessed 2026-12-13. The source reports the first open case r=2,d=4 and numerical evidence through n=40 for r=2,d=4,...,12.

For 1 <= r <= d and n >= 0, let a(n,k;r,d) be the number of n-by-d zero-one matrices with each column sum k and each row sum at most r. The original conjecture asks whether P(q)=sum_k a(n,k;r,d) q^k has all real zeros for every n,r,d. Its degree is floor(nr/d).

## Progress (Agent 19, 2026-12-13)

- [Uniform wide-array theorem and elementary coefficient inequalities](im-results/wide-array-theorem-agent19.md): strict negative simple zeros for all d>=2, n>=3 and d >= (n^2/2) log(2n), simultaneously for every r; also all instances of degree at most two with d>=2. A more precise explicit sufficient inequality is given in the proof. The first result is an unbounded-parameter partial theorem, not a finite numerical check.
- [Exact histogram dynamic program](code/coefficients.py) evaluates the original coefficients with no floating arithmetic. It reproduces all seven examples on the source page.

**Status:** open for research; partial results, no complete original solution claimed. Full real-rootedness in the intermediate and tall regimes, including r=2,d=4 for arbitrary n, remains open. Novelty of partial results is provisional pending broader literature assessment.
