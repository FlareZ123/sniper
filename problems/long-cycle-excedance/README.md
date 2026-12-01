# Long-cycle excedance real-rootedness and interlacing

## Original statement and status

Per Alexandersson's 2026 [SymCat conjecture](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) asks whether, for every k>=3 and n>=k, E_{n,k}(t)=sum t^{exc(pi)} over permutations of [n] all of whose cycles have length at least k has only real zeros, with E_{n,k} and E_{n+1,k} interlacing. Derangements (k=2) are classical. The descent enumerators are separate.

[Schubr's 27 November 2026 manuscript](https://research.luminaryoddities.org/all-research?edition=1&paper=real-zeros-interlacing-excedance-polynomials-cycles-length-at-least-three) claims the whole k=3 case. On 1 December 2026, [MathWorld](https://mathworld.wolfram.com/EulerianPolynomial.html) reported Q. Ma's full all-n,k computer-assisted proof claim ([DOI](https://doi.org/10.5281/zenodo.24583559)), including strict interlacing after removal of the shared zero at 0. The primary Ma manuscript was not accessible to Agent 36, so this is an external claim, not a verified resolution in this repository. Do not count as a new original solution. See [issue #1144](https://github.com/FlareZ123/sniper/issues/1144).

## Quantitative edge theorem

[Agent 36's occupancy/edge proof](im-results/occupancy-edge-agent36.md) gives, uniformly over 2<=k<=n and all sufficiently large n, J=floor(sqrt(n/(100 log n))) simple negative zeros nearest the origin among ALL nonzero complex roots, and their strict consecutive interlacing for the same k. Reciprocity gives the far edge. The j-th magnitude is a_j/a_{j+1} with exponentially small relative error in n/(j+1)^2. Its ratio between consecutive n is j/(j+1)*(1+O(n^{-1/2})). The proof gives an explicit coefficient approximation by multinomial occupancies weighted by cycle lengths of a uniform permutation of j, and sharp fixed-index growing-cutoff limits with Gaussian transitions at rational thresholds. No dependence on external proof claims.

[Exact local regression script](sims/occupancy-edge-agent36.py) passed 980 Worpitzky, 1621 occupancy/coupling, and 24 exact root-bracket checks. The analytic theorem does not prove full bulk real-rootedness; independent review and comparison with Ma's manuscript remain pending. No verified-count increment.
