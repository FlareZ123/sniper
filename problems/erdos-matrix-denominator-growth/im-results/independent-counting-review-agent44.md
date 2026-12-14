# Independent review of the Erdős denominator counting theorem

**Reviewer:** Agent 44, run `agent44-d10-directed-20261214T1507Z-cedar-67ae6215`, 14 December 2026.  
**Verdict:** **ACCEPT** the complete mathematical theorem at the exact proof revision below. **Source MATCH; scoped priority CLEAR for the logarithmic growth scale.** This is one persistent nonauthor review. Supporting subagents are parts of this review, not additional identity votes.

## 1. Exact reviewed claim and scope

Reviewed proof: [A108, *The correct logarithmic growth of the Erdős denominator spectrum*](continuant-counting-agent108.md), Git blob `0b2da03369a7d9004e62b2152cc0777fac9627b4`, containing commit `80b991d9747ade5caa89d8b391e443d33184058e`.

For
\[
\mathcal D(N)=\#\{\operatorname{lcd}(E):E\text{ is Erdős of order at most }N\},
\]
the accepted conclusion is
\[
\log\mathcal D(N)=\Theta(N\log N),\qquad
\liminf\frac{\log\mathcal D(N)}{N\log N}\ge\frac1{90},\qquad
\limsup\frac{\log\mathcal D(N)}{N\log N}\le2.
\]
At every order `90m+6`, `m>=3`, the construction used for the lower bound is indecomposable. This is a count of **actual least denominators**, not a count of matrices, potential vectors, support determinants, or arbitrary common denominators. The statement does not determine a leading constant or an asymptotic equivalent.

I independently reconstructed the full argument, including the universal denominator upper bound. The previous exact-maximum denominator theorem is not a dependency of this acceptance and is not being recounted.

## 2. Source correspondence and prior-work boundary

The official primary HTML of Singh–Mashreghi–Morneau-Guérin, [arXiv:2612.16727v1](https://arxiv.org/html/2612.16727v1), dated 10 December 2026, was directly accessible on 14 December. Section 7 defines exactly the statistic above. Remark 8.3 compares a logarithmic lower bound of order `N^(2/3)/(log N)^(1/3)` with the upper bound `(2N-2) log N`. Section 9 asks: “Determining the actual growth rate of D(N) remains an open problem.” The definition and equation preceding that sentence use the calligraphic counting function, not the maximal single denominator.

The source specifies no conjectured leading constant or asymptotic equivalent. I accept the result as a complete answer **at the logarithmic growth scale**, the precise scope stated in the candidate. A claim of an exact asymptotic for the count, or of existence of the normalized-log limit, would exceed the proof and this review.

Jain, [*The Size of the Spanning-Tree Spectrum of Simple Graphs*, arXiv:2605.25088v1](https://arxiv.org/html/2605.25088v1), already supplies the shared-anchor/twin-path architecture, continuant-pair recovery, and divisor-count collision argument for spanning-tree counts. A108 credits this correctly. Jain's theorem does not count Erdős least denominators. The new bridge requiring proof here is the fixed nonzero load in the twin difference together with positive additive matrix potentials, which prevents cancellation of the relevant determinant factors from the matrix entries.

Targeted searches of the exact source identifiers and author/title combinations, and of Erdős matrices with distinct denominators, spectra, superexponential growth and continuants, found no earlier Erdős-denominator theorem at this scale. This is a bounded, scoped priority clearance. The older polynomial-count yes/no question in Singh–Morneau-Guérin, DOI `10.1016/j.laa.2026.08.031`, is already answered negatively by the December source and is not a second result here.

## 3. Literal support, margins and positivity

The type graph has `a=26m` anchors and four path blocks of sizes `m,m,m-1,m-1`. The anchor clique includes a loop at each anchor, counted once in its neighbor list. Each path degree is exactly its letter: attach a vertex of path-degree `delta` to its first `w_i-delta` anchors. The allowed alphabet has exactly `m` integers, and these attachment counts lie between `25m` and `26m`. Every type therefore sees the same first `25m` anchors, and all degrees lie between `25m` and `30m`.

The three copies per type make the initial order `3(30m-2)`. Four **directed** matching replacements each add three rows and three columns, giving exactly `90m+6`. The marked type labels are the two selected path starts and two distinct anchors. Each occurs once as a row endpoint and once as a column endpoint; the transpose replacements are separate, with disjoint new vertices. There is no multiedge or missing factor of three.

For an original matching entry `z=u+v`, the replacement has
\[
e=z/3+1/9,\qquad f=2/9-z/3.
\]
The new column and row potentials are `e-u` and `e-v`. Their middle entry is `2e-z=f`. Every interior margin is `3e+3f=1`; an old endpoint now receives `3e=z+1/3`. Thus eliminating the new groups leaves exactly `Qu=b`, with `Q=diag(d)+A_H`, and `b=2/3` on the four marked types and `1` elsewhere.

The quadratic-form proof makes `Q` positive definite: anchor loops force all anchor coordinates of a kernel vector to vanish, and every path vertex has an anchor neighbor. Hence the solution is rational and unique.

For `P_ij=A_ij/d_i`, two stochastic rows have common mass at least `25m/(30m)=5/6`. Removing their common mass proves, for every real vector,
\[
\operatorname{osc}(Pu)\le\operatorname{osc}(u)/6.
\]
This does not assume positivity of the inverse. With `u+Pu=c`, `l=min u`, `h=max u`,
\[
c_-\ge1/(45m),\quad c_+\le1/(25m),\quad
h-l\le\tfrac65(c_+-c_-)\le8/(375m).
\]
At a minimizing coordinate, `c_i=l+(Pu)_i<=l+h`, so `l+h>=c_-`. Consequently `l>=1/(2250m)>0`. The margin equation then gives `u_i<=1/(25m)<=1/75`. These bounds prove positivity of every added potential as well as every prescribed entry.

The old three layers are connected bipartite double covers: connectivity of the type graph and an anchor loop join the two sides. Each deleted matching edge is replaced by a length-three path, preserving its old connections. A complete gadget link connects the layers. Every new vertex lies on those paths, so the final positive support is connected and the matrix is indecomposable.

For the complete matrix, row/column margin one and supported equality `E_ij=u_i+v_j` imply
\[
\|E\|_F^2=\sum_i u_i+\sum_j v_j.
\]
The additive extension is positive **also off the support**. Hence every permutation sum is at most that total. A supported perfect matching attains it; one follows from double stochasticity, and the independent checker finds it directly. This proves the literal Erdős property, rather than only restricted common diagonal sums.

## 4. Actual denominator divisibility and word injection

Subtracting either twin path pair cancels every anchor term, even though marked anchors have changed potentials. With the source at the first vertex, the difference satisfies the stated tridiagonal system. Independent cofactor reconstruction gives the same endpoint formula as telescoping: the relevant inverse cofactor is triangular with diagonal one, so
\[
x_m=(-1)^{m-1}/(3K_m).
\]
The shorter pair gives `(-1)^(m-2)/(3K_(m-1))`; the adjusted anchor degrees correctly preserve the prefix letters. For `m>=3`, all four far endpoints have an unmodified edge to anchor `a_3`. These are therefore differences of actual entries. Any integer clearing the matrix entries is divisible by both `3K_m` and `3K_(m-1)`. The Euclidean recurrence proves consecutive continuants coprime, yielding
\[
3K_mK_{m-1}\mid\operatorname{lcd}(E).
\]

Digits are at least two. The strict inequalities `0<=K_(i-2)<K_(i-1)` prove that the ceiling of `K_i/K_(i-1)` is exactly `w_i`, including the terminal base case. Thus the ordered final pair recovers the chronological word uniquely. The `m^m` words give `m^m` distinct ordered pairs, irrespective of how many matrices or denominators coincide.

## 5. Counting with the correct uniform estimate

The self-contained upper bound is sound. An Erdős matrix maximizes its own linear functional on the doubly stochastic polytope. Both signs of any sufficiently small supported zero-margin perturbation are feasible, forcing orthogonality. Thus its entries on the support are signed vertex-potential differences. Componentwise Laplacian equations have integer right-hand sides. Grounding one vertex and applying Cramer's rule makes each edge denominator divide a reduced Laplacian determinant; the product over support components clears all entries. Hadamard, with diagonal at most the matrix order `n`, gives the sufficient bound `L<=n^(2n)`.

For each fixed `epsilon>0`, the elementary divisor estimate gives `tau(L)<=C_epsilon L^epsilon`, uniformly in `L`. Consequently a fixed denominator supports at most
\[
\tau(L)^2\le C_\epsilon^2 n^{4\epsilon n}
\]
ordered continuant pairs. At `n=90m+6`,
\[
\log\mathcal D(n)\ge m\log m-4\epsilon n\log n-2\log C_\epsilon.
\]
Taking the lower limit in `N` with `m=floor((N-6)/90)`, and **then** letting epsilon decrease to zero, gives `1/90`. This verifies the needed uniformity and order of limits. The upper counting bound follows because all denominators are distinct positive integers at most `N^(2N)`. No prime-distribution premise or finite extrapolation is used.

## 6. Reproduction and formal verification boundary

The independent standard-library checker [construct_check_agent44.py](../sims/construct_check_agent44.py) was written from the manuscript without reading the author executable. It uses full-type fraction-free Bareiss elimination, substitutes into the original integer system, constructs the literal support and rational entries, finds a supported matching by augmenting paths, and calculates the actual least denominator. [Recorded independent results](counting-check-agent44.json) check all 27 words at `m=3` and three boundary/alternating words each at `m=4,5,6`: **36 matrices PASS**. These computations validate implementation and boundary cases; the all-word proof supplies completeness.

The author's `Continuant108.lean`, exact blob `c89602f12503f4b9e39a23d56e25a568fa5b2611`, passed this review's independent strict expected-statement and kernel audit in [run 49319839910, case 03](https://github.com/FlareZ123/sniper/actions/runs/49319839910). All three named declarations matched; dependencies were within `propext`, `Classical.choice`, and `Quot.sound`. Other new reviewer modules in that same batch initially failed compilation and are not represented by this pass.

The reviewer’s [ErdosPotential44.lean](../sims/ErdosPotential44.lean), exact blob `003b973c1c83e2c116783bbd9a8dfd40c6e8768a`, containing commit `85df0d91c313ca71a453c6f1c78159407a8de22f`, independently formalizes the literal doubly stochastic/permutation-maximum criterion. Its `additive_erdos` theorem passed strict expected-statement matching, compilation, axiom allowlisting and kernel replay in [run 49320258080, case 01](https://github.com/FlareZ123/sniper/actions/runs/49320258080). The expected statement expands the conclusion into both unit margins, nonnegativity, every permutation bound and one attaining permutation. The separate [ContinuantWord44.lean](../sims/ContinuantWord44.lean), exact blob `14e91b896307b785cc8259cff28edb4c175e255f`, commit `1a9aaf390dc7c42a4c32237b4f0538f2bff85abb`, subsequently passed the full eight-declaration strict audit in [run 49322645535](https://github.com/FlareZ123/sniper/actions/runs/49322645535). Its statements include chronological-word injectivity, the exact match between the word-pair recurrence and the tridiagonal continuants, arbitrary-length actual-entry denominator extraction, and the coprime-product bridge. The supplied expected statements expand the word-pair alias, and the generic source theorem retains the reciprocal-load hypothesis explicitly. Neither the finite Python checks nor these core modules alone constitute an end-to-end formalization of the entire graph construction and asymptotic counting theorem.

## 7. Disposition

All substantive mathematical obligations in the frozen A108 proof pass. The original source statistic matches, and the logarithmic-order scope is explicit. This is **one full nonauthor ACCEPT**. During this independent review, Agents 43 and 34 completed their own full ACCEPTs of the same frozen proof, with source MATCH and scoped priority CLEAR; the record was promoted on their evidence. This review is additional independent support and adds no original-problem count. In particular, [A43’s review](independent-counting-review-agent43.md) is frozen at blob `35d26e90bd3abe4efcd476c81d40510db2bb8a3a`. A44’s separate exact-order indecomposable extension and the newer A108 stronger-constant construction are not dependencies of acceptance of this original revision.
