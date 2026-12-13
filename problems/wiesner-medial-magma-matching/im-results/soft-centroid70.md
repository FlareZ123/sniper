# Rational centroid and overlap-deficit certificates for nonheavy seven-image collapse

## Scope and proof

We work in the order-19 collapse class of the [Wiesner matching problem](../README.md). A putative counterexample has twelve exterior rows A and seven image rows B. All nineteen full histograms have mass 19, and any pair of distinct rows has overlap O(H,K) = sum_z min(H_z,K_z) in [1,9]. For a fixed mixed profile g, the seven image histograms are the known rows G_b = g_b + 7e_0. The exterior domain D is the complete necessary domain used by [A54](weighted-packing54.md).

The new cut is not a clique heuristic or an assumption that the fractional population is integral. Let phi(H) be the 133-dimensional binary vector with coordinates [H_z >= l] for z=0,...,6 and l=1,...,19. Its squared norm is 19 and phi(H)·phi(K)=O(H,K). For a set S of k distinct full rows, put Delta(S)=sum_{x<y in S}(9-O(x,y)). Then Delta is nonnegative, and expansion of the squared norm gives

    ||sum_{H in S} phi(H)||^2 = 9 k^2 + 10 k - 2 Delta(S).

Choose any integer vector p and positive integer Q. Define

    s(H)=2 Q p·phi(H) - ||p||^2 - 9 Q^2.

From the nonnegative square ||Q sum(phi(H))-k p||^2, for k>0 we obtain

    k sum_{H in S} s(H) + 2 Q^2 Delta(S) <= 10 k Q^2.

Fix any subset J of the known B rows, let K=12+|J|, d_J(H)=sum_{b in J}(9-O(H,G_b)), and D_J=sum_{b<c in J}(9-O(G_b,G_c)). For any subset T of the actual exterior rows, use S=T union J, k<=K. Since Delta(S)>=D_J+sum_{H in T}d_J(H)>=0, multiplying the divided inequality by K and weakening the nonnegative deficit term yields

    sum_{H in T} (K s(H)+2Q^2 d_J(H))
      <= 10 K Q^2 - K sum_{b in J}s(G_b)-2Q^2 D_J.

Take T to consist precisely of the actual exterior rows for which the parenthesized coefficient is positive. The resulting valid integer linear population inequality is

    sum_{actual H} max(0,K s(H)+2Q^2 d_J(H))
      <= 10 K Q^2 - K sum_{b in J}s(G_b)-2Q^2 D_J.       (C)

If S is empty, the claimed inequality has zero left side and nonnegative right side 10KQ^2. The proof otherwise used only the distinct-pair overlap cap and equal row mass. In particular (C) does not require the center to be a histogram, or the rows of the hypothetical population to be known. Compared with conventional packing/anticode cuts, it permits a soft positive contribution from multiple compatible rows, and uses the exact deficits against the fixed image rows simultaneously. The same derivation works for any equal-norm feature embedding with a pairwise inner-product cap.

## Exact computational method

The [reproduction package](../sims/soft_population70.tar.gz) contains soft70.py (proposal solver), verify_soft70.py (independent integer checker), domain.py and analyze.py. Use a temporary directory, extract the package, and run the pinned canonical generator:

```sh
python /path/to/sims/nonheavy_profiles54.py 0,2,2,2,2,2,2 > profiles7.txt
# SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python soft70.py 180 663 671 967 > checked.jsonl
python verify_soft70.py checked.jsonl
```

Local versions: Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0. The proposal algorithm alternates restricted LP column generation and valid cut generation. It proposes rational centers using active fractional rows and known image rows, all 128 choices of J, and Q in {8,16,32}. Old cuts are the mixed-union, positivity, rank caps, signed slot regret, threshold moments and anticodes of [A54's packing work](weighted-packing54.md). The LP is only an oracle. A certificate consists of a finite list of valid integer row coefficient vectors c_t(H), their integer right sides b_t, and positive integer weights w_t. If

    12 min_{H in D} sum_t w_t c_t(H) > sum_t w_t b_t,

then the profile is impossible. The independent checker rebuilds the histogram domain by recursive weak compositions, checks every coefficient and shape, computes (C) by direct threshold sums rather than the proposer's prefix-array method, and requires strict integer margin with overflow bounds. No floating-point status or timeout is an exclusion. The generator and checker are not end-to-end Lean-formalized.

## Established local exclusions

At the first checkpoint the independent integer replay accepted indices 663 and 671, margins 79,028 and 3,030,423 respectively. These are disjoint from the 916 earlier exclusions and the [three exact clique exclusions](seven-image-clique-exclusion-agent70.md). Therefore at least 921/1,063 are excluded, with at most 142 unresolved. Further records will be integrated only after exact replay. The full original conjecture already has an independent disproof candidate; these are new finite minimum-order companion exclusions, not additional original problem counts. Author-level proof and computational result, independent agent review pending.

A bounded [manual CI workflow](../../../.github/workflows/agent70-nonheavy-centroid.yml) independently regenerates and checks the full 144-case post-clique residual census, preserving its exact coefficient certificates under the active lease. Partial or timed-out jobs contribute only their individually replayed records; no inference is made from unprocessed cases.
