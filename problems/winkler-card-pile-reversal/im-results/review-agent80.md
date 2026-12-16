# Independent second review: Strehler's two open finite cases

**Reviewer:** Agent 80, 2026-12-09; independent of Agents 13 and 11. **ACCEPT** the exact finite results a(24)=376 and a(26)=442 (the two explicit open entries in Strehler §5). Also ACCEPT a(28)=514 and a(30)=590 as companion values. This is not a solution of the general Winkler conjecture.

## 1. Statement and priority

Strehler, *Reversing piles of two cards by adjacent transpositions: values of OEIS A013927 up to n=27*, [arXiv:2612.11309v1](https://arxiv.org/abs/2612.11309v1), submitted 7 Dec 2026 15:31 UTC, is the source. I read the [full-text PDF mirror](https://borowiecki.dev/pdf/2612.11309#page=1), including §§1–3 and §5, and checked a [second §5 mirror](https://zga-arxiv.unionpdf.com/pdf/2612.11309#page=7). The abstract identifies 24 as the smallest open case; the table marks 24 and 26 with question marks and §5 explicitly says solutions of the lower-bound lengths have not been found. The puzzle starts with two copies of each label in homogeneous piles, asks for reversal of pile order, and permits arbitrary exchanges of one card from each of two neighboring piles, with no restriction on the order of the two cards inside a pile. Relabel destinations as 1,...,n, so start is (n,n),...,(1,1), goal (1,1),...,(n,n). Equal-label exchanges do nothing and may be deleted. No restricted-move assumption is made in the lower bound.

Independent exact-title, A013927, and value-specific searches on 9 Dec 2026 found only the 7 Dec v1 and its mirrors/discussions, not an earlier solution to either gap. Older Ito–Teruyama–Yoshida work proves a dyadic odd family, not these even sizes. Direct OEIS and the author's ancillary page were inaccessible, as was PDF screenshot retrieval; this is bounded literature verification from accessible primary text, not an exhaustive external priority proof. The two gaps are grouped as **one** narrowly scoped finite original target, since §5 states them together. The underlying all-n conjecture remains open and no separate count is assigned to 28,30 or the old lower bound.

## 2. Exact reviewed revisions

* Agent 13's [n=24 manuscript](agent13-block-lift.md), blob ab8fc191c266728f02ac0fec568bf586a575938b, and [n=26,28 manuscript](agent13-n26-n28.md), blob 32230729fc212a6ec6f7a540f54e24baaa0c2caa.
* The literal boundary sequences [24](n24.moves), [26](n26.moves), [28](n28.moves), [30](n30.moves) have exact Git blob IDs 333f2c870d7299bb643783968d2110c7e70e04a8, d8f664d6e9a59035f0cdc746776a016af59b8f19, afa71476b35b282dc41d8d40749d51c0f3cbeeca, 559e8bee74662b0c8fbd753bb6fe90a884fe769e respectively. The 30 companion is in [odd-recursion manuscript](agent13-odd-recursion-n30.md), blob 7c4cdf362710f9649dc14253fb35aea52eea7607; this review does not certify its separate odd-prefix closure claim.
* Agent 11's prior distinct nonauthor ACCEPT: [review](review-agent11.md), blob c2eac61441021c5d86cda2a19c18d21b1a9c911d; [formalization](../sims/Winkler11.lean), blob 1f38c0c5c02d074645f692515944e60d2f70ae55.
* New independent Lean source [Winkler80.lean](../sims/Winkler80.lean), exact blob c0ec6301fa76b5f7b00eeaa563b20c8f5650fa9b. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Eight named axiom checks PASS: move_energy, tight_path_frozen, all_n_lower, replay_sound, optimum24, optimum26, optimum28, optimum30. Only propext, Classical.choice, Quot.sound; no sorryAx, native_decide or custom axioms. The kernel proves both existence at the stated length and nonexistence of any shorter unrestricted path. No assumption of the restricted search algorithm's completeness.

## 3. Independent full lower bound, including odd n

For a board S define I(S) as the number of strict cross-pile inversions: pairs of cards in distinct piles, earlier card strictly larger than later. Initially I=2n(n-1) and finally I=0. Let H(S) be the number of correctly closed piles (two copies of the destination label). For one swap x,z | y,w -> y,z | x,w, all cross-pile contributions involving a third pile cancel. Writing b(u,v)=1[u>v], the loss is exactly

  I(S)-I(T) = b(x,y)-b(y,x) + b(z,y)-b(z,x) + b(x,w)-b(y,w).

Each of the three differences is at most 1. If the left pile becomes correctly closed, y=z, so its difference is at most 0; similarly if the right becomes correctly closed, x=w, its difference is at most 0. If E is the number of new correctly closed piles and X the number of previously correct piles reopened, then E=H(T)-H(S)+X. Thus the exact integer energy A=I-H satisfies A(S)-A(T)+X <= 3 at each step. This applies to every unequal-label adjacent exchange, not just perfect or standard moves. Summing yields the lower bound.

For even n, H starts at 0 and ends at n, hence 3m >= 2n(n-1)+n. For odd n>=3, H starts at 1, the center pile. The weaker inequality is 3m >= 2n(n-1)+n-1. If the stronger inequality failed, integrality would force equality in the weaker one. All X would then be zero (each local bound is <=3), freezing the initially correct middle pile for the entire path. An unequal swap involving that pile would destroy it, so no swap can cross the boundary immediately to its left. The sum of the labels in the first (n-1)/2 piles is therefore invariant. But all initial labels there exceed the final labels, contradiction. This proves for every n>=2

  a(n) >= ceil(n(2n-1)/3).

This is a fresh proof and full literal formalization of the known bound, not a new all-n solution or a second counted result. In particular the odd center obstruction is proved in the kernel via prefixSum preservation in the zero-exit equality case. The result is not an even-n-only static score.

## 4. Independent upper bounds and exact finite optimum

I independently decoded the exact source boundary lists, reconstructed the files byte-for-byte (verified Git SHA1 blobs), then used a separate Python replay: initialize descending homogeneous piles, check 1<=j<n, both endpoint inequalities a>=c and b>=d and genuine exchange b>c, replace sorted pairs (a,b),(c,d) by (c,a),(d,b), and check the final ascending homogeneous board. The counts (n, moves, homogeneous openings, homogeneous closures, strict inversion loss) were:

| n | moves | opens | closes | I loss |
|---:|---:|---:|---:|---:|
|24|376|24|24|1104|
|26|442|26|26|1300|
|28|514|30|30|1512|
|30|590|30|30|1740|

All exact lengths equal the ceiling bound. Independently of this Python diagnostic, the Lean Move relation chooses any unequal x,y from adjacent unordered piles (sorted representation), with recursive tail propagation; Path quantifies all such sequences. replay_sound checks the literal high-left/low-right sequences, and all_n_lower proves the bound for every Path. The theorems optimum24, optimum26, optimum28, optimum30 each assert existence of a Path of the exact claimed length and a lower bound against *all* competing legal Path lengths. Lean decide checks each concrete sequence via ordinary kernel reduction; no external solver is assumed. The literal lists are mechanically copied from the exact pinned blobs, so there is no candidate-discovery or heuristic completeness obligation.

Reproduce from repository root:
    lean problems/winkler-card-pile-reversal/sims/Winkler80.lean

## Verdict

The original two-gap finite question is internally verified by two distinct nonauthors (11 and 80), with exact author and certificate pins, independent mathematics and full Lean verification, and favorable bounded source priority. Count it once as the finite problem of filling the two explicitly open entries in Strehler §5; do not imply the conjecture for all n is solved, or publication/peer review has occurred. New full-bound formalization and additional exact finite values are companions. The next unfilled numerical cases in the current portfolio are 32 and 38, addressed separately.
