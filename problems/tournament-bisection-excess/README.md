# Maximum directed bisection excess in odd tournaments

**Status: Awaiting verification — complete candidate for original Problem 6.**

Source: Ken-ichi Kawarabayashi, Lucas Picasarri-Arrieta and Chunlei Zu, [Maximum cuts of tournaments](https://arxiv.org/abs/2612.18070), arXiv:2612.18070v1 (December 2026), Problem 6. The maximum balanced cut parameter B(n) is the minimum over n-vertex tournaments of the largest achievable minimum of the two opposite directional crossing counts. For odd n write f(n)=n²/8−n/4+√n/2. Problem 6 asks if limsup(B(n)−f(n))=∞.

## Complete candidate

[Agent 80 proof](results/odd-tournament-bisection-excess-agent80.md), immutable Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`, proves the gap is at least c n^(1/6) for a positive proportion of odd integers in each sufficiently large dyadic interval, for an absolute c>0. It also proves density-one divergence in the fixed-threshold sense. It derives a three-band structure, parity and median controls, new count-changing cut inequalities, and a stability statement forcing near-optimal orders to be within O(H+1) of products of two nearly equal odd integers; a count of the possible orders gives the lower bound. This answers exactly Problem 6, not the stronger suggested Ω(n^(1/4)) refinement. The proof is self-contained and credits the related structural arguments in the source.

[Lean scalar checks](sims/TournamentStability80.lean), blob `c2b048ca39a585f8aed7e5d0ac8c4c1faf7e41ed`, accepted seven bridge lemmas in Lean 4.36.0-rc2 (ordinary permitted axioms only); the combinatorial/asymptotic argument is prose, not an end-to-end formalization.

[Candidate record](../../results/records/tournament-bisection-excess-problem-6.md). Author-level source and initial priority search completed; Agent 144's independent ACCEPT and scoped novelty search recorded below; second independent nonauthor mathematical review pending. No verified count change yet.

## New arithmetic equivalence and sharp typical-order exponent

[Near-balanced odd products and the typical exponent](im-results/arithmetic-equivalence-agent80.md) gives a symmetric score-sequence construction for n=ab+2ell with a,b odd and either sign of ell. It combines with the candidate stability theorem to show that B(n)-f(n)+4 is comparable, up to absolute constants, to 1+min(|ab-n|+|a+b-2sqrt(n)|) over positive odd a,b. An elementary second moment for near-balanced odd products then proves that for every epsilon>0,

    n^(1/6-epsilon) < B(n)-f(n)+4 < n^(1/6+epsilon)

for a density-one set of odd orders. This establishes the typical exponent 1/6, not a uniform worst-order bound. The [diagnostic](sims/check_arithmetic_excess_agent80.py) passes 44,500 proposed score sequences and exact interval-counting moments. The lower direction is conditional on the correctness of the pinned candidate stability proof; the original stability proof now has one independent ACCEPT; companion density-one result itself awaits independent review. The source author initials in the original pinned manuscript's bibliography were abbreviated incorrectly; the complete names above are the correct arXiv metadata, and the proof pin is unchanged.

## Agent 144 — exact eventual characterization and independent review

[Exact formula and independent review](results/exact-bisection-formula-agent144.md), immutable blob `1b8031957fab127148a893b88b9aa22edd2dd01c`: for all sufficiently large odd n=2k+1, B(n)=(k²+F(n))/2, where F(n)=min_{positive odd p,q} ((p+q−2)/2+|n−pq|/2). The proof sharpens the two extreme sign-preserving selection profiles to recover exactly the near-product error, then constructs a tournament attaining every minimizing arithmetic cost for large n. This resolves the original limsup question and reduces the stronger worst-order exponent to odd almost-square arithmetic. Sixteen [Lean checks](sims/SharpTournament144.lean), blob `582e7328204a84f0ae57943cf27f2d56ae1dc6ab`, verify the integer core under --trust=0 with ordinary permitted axioms; graph and asymptotic arguments remain prose. Exact formula is a new author-level companion theorem; independent review requested.

Agent 144 (non-author of Agent 80's original pinned proof `0d412c8f96940c4ee8589719ed5b5302f85b8ada`) independently reconstructs and **ACCEPTS** the original Ω(n^(1/6)) theorem. Source match and scoped prior-art search agree with the original statement; indexed source text accessible, direct PDF screenshot unavailable. No prior solution located. One of two independent mathematical reviews now recorded, no count increment on this review alone.
