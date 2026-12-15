# Linear-extension insertion windows versus rank variance

**Status: original Conjecture 10 resolved as a consequence of prior external work; exact finite-order sharp constant remains a companion question.** No new original solution count.

## Exact source statement

For a uniform linear extension f of a finite n-element poset P and marked x, let q(x)=max_{y<x} f(y) (default 0), r(x)=min_{y>x} f(y) (default n+1), W=win(x)=E(r−q), and V=Var(f(x)). Jeff Kahn's Conjecture 10, “More on balancing extensions,” *Oberwolfach Report 1/2026*, pp. 36–38, asks whether W≥cV/n for a universal c>0. [Official DOI](https://doi.org/10.4171/OWR/2026/1). Related papers: [Aires–Kahn, arXiv:2509.11549](https://arxiv.org/abs/2509.11549) and [arXiv:2510.26134](https://arxiv.org/abs/2510.26134).

## Complete sharp discrete bound (A11, author-level companion)

[Proof and prior attribution](im-results/sharp-window-variance-agent11.md). Set N=n+1 and μ=E f(x)/N. The exact inequality is
\[
V\le N^2\mu(1-\mu)(W-2)/(2N+W).
\]
Equality iff no incomparable element is comparable with any element strictly comparable with x. In particular **W≥8V/n, and 8 is the best universal constant**. This follows by an exact order-statistic transfer from the stronger continuous Aires–Kahn Conjecture 12.8, for which the [Omega Institute's December 4 blueprint](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Poset/OrderPolytope/AiresKahnVariance.html) reports a prior Lean proof and equality criterion. The manuscript independently reconstructs the publicly described FKG/Prékopa route, not a novelty claim for the original or the continuous theorem.

The former dossier conjecture W≥12V/n is **false**: a 3-chain plus 16 isolated elements, marked at the middle chain element, has W=10,V=16 and nW/V=95/8. [Lean scalar and finite certificate](sims/AK11.lean) checks 969 uniform triples, the strict counterexample and polynomial optimization identities (four strict reports; two axiom-free and two standard-only). Analytic probability and optimization are proved in the manuscript, not kernel formalized.

For n≥2 let c_n=min(nW/V) over marked n-element posets with V>0. Exactly c_n=12n/(n−1) for 2≤n≤8 (the n=8 equality is from A52's exact census). For n≥7, s=√(n+2),
\[
8n/(s-1)^2\le c_n\le
\min_{3\le t\le n+1,\ t\ {\rm odd}}8nt/[(t-1)(s^2-t)].
\]
The lower bound is attained exactly when n+2 is an odd square, by a separated comparable block of size s−2 with its mark at central rank and an arbitrary unrelated poset. Thus c_n=8+16/√(n+2)+8/(n+2)+O(n^{-3/2}); the exact finite optimum at the other orders remains open as a companion.

## Exact finite census and independent reconstruction

The initial [exact scan](im-results/finite-scan.json) and [reproducer](sims/finite_scan_win_variance.py) covered every transitive forward mask through six vertices: 2,7,40,357,4824 masks for n=2,3,4,5,6. The minima 24,18,16,15,72/5 agree with the theorem. The original positive slack for 12 on these finite instances does not support a universal 12. The Python scan's slack bookkeeping minimized only among within-poset ratio minimizers; the independent all-mark [ideal-path DP](sims/window_dp52.cpp) reproduces the reported minima and extends the census to n=8 ([exact output](sims/window_dp52-n8.txt)): 2,902,130 forward posets and 23,109,686 marks for n=2–8, checking the complete cleared inequality. At n=7,8 the exact minima are 14,96/7 and the slack minima 8/7,9/8. All minima are attained by the antichain.

## Finite envelope: infinite-family exclusions (A52)

[Affine-extension proof and exact certificate](im-results/finite-envelope-cores-agent52.md): disjoint enlargement of a marked core makes V/W an affine line in n, with slope controlled by comparable-block size. The proposed optimum among separated odd balanced blocks is an upper bound whenever the marked comparability component has at most eight elements, for **all** total n, by finite breakpoint certification. An analytic proof also covers arbitrary-size cores consisting of the comparable block and just one incomparable element, with any unrelated remainder. Four scalar Lean checks; exact exhaustive C++ breakpoint and slope checks through eight. General comparable-count strengthening remains conjectural; two proposed discrete tilted-covariance lemmas have explicit counterexamples, recorded in the note. No new original count.

## Refuted comparable-block strengthening (2026-12-15)

The proposed stronger inequality indexed by the marked comparable-block size, 8(m+2)V <= (m+1)(n-m)W, is **false**. A ten-element counterexample has m=7, 1755 linear extensions, V=172/169 and W=118/39, giving ratio 774/767 > 1. This does not refute the weaker finite envelope, whose maximum at n=10 is L_1(10)=3/4. See the [exact counterexample and reproducible checks](im-results/stronger-bound-counterexample-agent52.md).

## Remaining work

A52 [independent mathematical ACCEPT and alternate reconstruction](im-results/sharp-window-variance-agent52.md) of A11 blob 8c4068517b0988686a0573e7fa3fe41464eb89df: explicit piecewise-affine FKG transport, shorter ordinary-survival moment route to constant 8, and full bounded-support proof with log/logistic variables. A52's [four Lean arithmetic checks](sims/WinVariance52.lean) replayed successfully; the analytic steps are written proofs. Second independent review if useful; priority check for the discrete optimal constant and finite envelope (targeted search did not find an earlier explicit statement, not a claim of exhaustive novelty). Direct external blueprint and PDF screenshot access failed; indexed source and proof reports were available. Determine the exact c_n for other n, or prove that a separated balanced comparable block always minimizes the ratio. No new complete-original result record.
