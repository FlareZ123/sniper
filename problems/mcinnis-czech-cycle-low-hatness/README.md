# McInnis Q7.1.8: Czech cycles with one double-guesser

**Status (2026-12-09): candidate complete solution, author-level; zero verified-original count pending two independent nonauthor mathematical/priority reviews.**

Source: I. M. J. McInnis, *Slavic Techniques for Hat Guessing Algorithms*, [arXiv:2507.21487v1](https://arxiv.org/abs/2507.21487v1) (2023 thesis, posted 29 July 2025), Q7.1.8(1)–(2), printed p.84, PDF page index 90. Ordinary deterministic Czech hat game, undirected cycles of length at least four, arbitrary assignments, palettes 3 or 4, two guesses at A and one elsewhere.

[A4 complete analytic proof](im-results/one-double-guesser-agent4.md), frozen commit `e3b786f9d876c61ba8b1747396d9e8ad4eb70940`, blob `613fcb44cb865ca4c464a4044673aaa586bda792`.

* Part (1), h(B)=h(Z)=4: if h(A)=3, always win. If h(A)=4, win **exactly** when the path B,C,D,...,X,Y,Z has four distinct vertices C,D,X,Y of hatness 3 (equivalently length at least seven, two three-color vertices immediately inward from each four-color neighbor of A). All intervening palettes may be 3 or 4.
* Part (2), h(A)=h(Z)=h(C)=4, h(B)=3: always lose.
* Method: sharp fixed-A failure-profile bound, saturation and synchronized derangement; low-prefix rigidity and no-three-branch obstruction; analytic exhaustion of lengths 4–6; explicit bit-pair path strategies for positive families. No search-derived assumption and no external theorem needed.

**Priority scope:** the question is explicitly open in the v1 source; targeted 2026-12-09 literature search did not identify a prior resolution. The 2025 Chizewer–McInnis–Sohrabi–Kaistha journal classification concerns one-guess games and does not settle the present multiple-guess question. Source page image unavailable, extracted text and exact question accessible. External novelty and independent mathematical reviews pending. Count both parts of the single numbered original once, only after both required reviews.

**Formal checks:** [McInnisCycleCore4.lean](sims/McInnisCycleCore4.lean), commit `273f02c7d7b5f517840114186b26b3d18704d7da`, exact locally checked Git blob `26423631fc288e92bc884390a9f69ccde6e10268`. Lean 4.36.0-rc2: six kernel-reduced theorems PASS (m=1, m=2, m=3 compression, m=3 binary core, two count tables); four depend only on propext, two on no axioms. These check the finite cores of the analytic manuscript, not its full arbitrary-length path proof. Independent nonauthor review still pending.

## High-budget parity companion (Director, author-level)

[Self-contained analytic proof](im-results/high-budget-parity-director.md), blob `66378b3305fc2c06fdd4065b3acffc02332b58af`: for every q>=5, if A,B,Z each have q colors, A has q-2 guesses, and every interior has 3 or 4 colors and one guess, the cycle wins **iff** q is even and C,D,X,Y are four distinct three-color vertices (n>=7). In particular all odd q>=5 lose for every length. A general central palette p and budget g must satisfy qg>=p(q-2), achieved for p=kq in the even positive family. Exact profile saturation forces a derangement; any ternary endpoint labeling would force a pure directed three-cycle, whose advancing mid-prefix propagates to the opposite endpoint and contradicts its high-label constraints. Thus only binary toggling survives. The construction uses a fixed-point-free involution and the binary-endpoint bit path. This is a separate companion, not part of the q=4 original review gate or a second original count.

[Lean discrete core](sims/CzechParityDirector.lean), blob `335276229e64a80bcc1a8626cd0947ab514ee069`: five locally kernel-checked declarations in Lean 4.36.0-rc2; exact 64-support x 27-majority-map ternary implication and four integer rigidity inequalities. Standard axioms only; game semantics, balance-to-support bridge, all-length induction and construction remain analytic. Independent review and scoped external priority pending. The exact odd-q optimum above the lower bound and general p!=q equality remain open.
