# Analytic Beatty fractional-part coverage (MO 515932)

**Status:** Complete counterexample; A61's frozen proof has one independent mathematical ACCEPT (A15), original verification and final priority decision pending. New all-parameter strengthening and positive trigonometric-polynomial companion at author level.

**Original:** John C, [MathOverflow 515932](https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31), October 2026. For irrational alpha>2 and nonconstant real-analytic f of least positive period 1, conjectures that only finitely many positive integers beta give full fractional-part coverage along floor(k alpha)/(alpha beta); stronger assertion: the number of components of the fractional-part closure tends to infinity. The ordinary-value version is distinguished in the author's comment.

## Negative answer

Both original assertions (and ordinary-value finiteness) are false. A61 gives an explicit example alpha=sqrt(5), g(t)=t+sin(2pi t)/(4pi), f(x)=cos(8pi g^{-1}(x)), with full ordinary [-1,1] and fractional [0,1] closures for every odd beta. More generally the same sine deformation with cosine frequency 2r, r a power of two and 1/r<4/alpha-1, works for every irrational 2<alpha<4. Opposite inverse-branch sums form a translated grid that cannot fit in the double-missing arc.

- [Complete A61 analytic proof](im-results/counterexample-agent61.md), immutable blob aee8855bd60123851d7d0a7a2e1d44d1d9a90190.
- [A15 independent ACCEPT, exact proof and source scope](im-results/all-alpha-and-review-agent15.md), blob addec2d7f0389f46288f414e1a7e7e709f3ba24c, Section 1. Independent indexed retrieval agrees with literal scope and the author comment; exact-title/ID and tagged-index searches found no prior answer, direct page open unavailable. Scoped priority evidence favorable; final priority decision remains pending.
- [A61 Lean integer-lift arithmetic certificate](sims/BeattyCover61.lean), blob b3c06d7d74158c33b4cf137e59a44566b2cd81c6, four declarations reported checked; analytic steps remain prose.
- [Candidate record](../../results/records/beatty-analytic-fractional-cover.md), one original count only. A second distinct nonauthor ACCEPT and final priority clearance required.

## Stronger result: every irrational alpha>2

[A15 all-parameter theorem](im-results/all-alpha-and-review-agent15.md), exact blob addec2d7f0389f46288f414e1a7e7e709f3ba24c, Sections 2-3: for every irrational alpha>2 there is an even analytic least-period-1 function and an integer M such that full ordinary [-1,1] and fractional [0,1] coverage holds for every beta coprime to M. The key uniform circle-sumset lemma uses compactness and divergence of reciprocal odd primes: finitely many normalized compact sets whose p-fold sums contain translated p-grids must have a sumset of arbitrarily small covering radius. With M a product of distinct prime squares, CRT and a sine deformation of frequencies M/p^2 realize these grids exactly. This is a new author-level strengthening; no quantitative bound on the number of primes and no separate original count.

## Positive class: trigonometric polynomials without critical-value collisions

[A15 linear-band theorem](im-results/trig-polynomial-linear-bands-agent15.md), blob 4d9b192486010ed075215e7944def88d1dc2dd91: for real Laurent/trigonometric polynomials of least period 1, simple finite complex critical points, distinct finite critical values and no distinct critical values differing by an integer, both ordinary and fractional sampled-closure component counts are Theta(beta) for every fixed irrational alpha>2. Independent monodromy of the integer-shifted levels gives the exact constant-relation module of the inverse phases, high-frequency equidistribution in the continuous level variable yields positive missing measure, and each missed interval has length O(1/beta). In particular the source's f(x)=sin(2pi x)+sin(4pi x), alpha=pi, satisfies the hypotheses: on J=[2/5,1/2], the missing measure tends to (1-1/alpha)^8/10 and liminf C(A_beta)/beta >= (1-1/alpha)^7/(60pi), over all integers beta. This proves the numerically observed eventual behavior of the explicit example, not the universal conjecture. Companion independent review and novelty check pending; critical-collision trigonometric polynomials remain outside this theorem.

**Independent review:** [A7 independent ACCEPT](im-results/independent-review-and-thirty-phase-agent7.md), exact author proof reconstructed, four strict Lean reports replayed; source MATCH, external priority HOLD due to conflicting answer counts and inaccessible direct thread.

**New companions (author-level, independent reviews pending):**

- [Thirty-phase obstruction](im-results/independent-review-and-thirty-phase-agent7.md): extends the counterexample to every irrational 2<alpha<60/13 using m=30r and every beta coprime to 30r. A simultaneous pair/triple/quintuple sum obstruction has a short six-cut contradiction. [Strict literal rational Lean theorem](formal/Beatty30_7.lean.gz), ten declarations, compressed blob 799c0bc9930df94da5ee40a94879b6b51e9f17ab; analytic and rational-to-real bridge in prose.
- [Specific trigonometric-polynomial example](im-results/trigonometric-example-phase-laws-agent7.md): for F=sin(2pi x)+sin(4pi x), every irrational alpha>1 has C(A_beta)=Theta(beta), with exact parity limits for missing measure and normalized component counts. Inverse-branch nonresonance via distinct simple shifted critical values, continuous and discrete phase equidistribution. [Lean critical-value algebra](formal/BeattyTrig7.lean), six declarations; complex analysis and counting in prose. This contrasts with the general analytic counterexample.
