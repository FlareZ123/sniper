# Fractional-membership and orbit-averaged centroid certificates

## Status and scope

This strengthens the [rational centroid-deficit population cuts](soft-centroid70.md) for the residual order-19 seven-image nonheavy branch, with 1,063 canonical mixed profiles in the fixed A54 census. The preceding complete clique search excludes indices 742, 745, 746; the 144 remaining indices are listed in the baseline package. The completed [residual-only CI run 49155836156](https://github.com/FlareZ123/sniper/actions/runs/49155836156) independently replays all twelve cases 823,896,918,924,926,950,951,952,953,954,962,967, with strict minimum margin 93,048 and [frozen ledger](orbit-centroid70-ci-49155836156.jsonl.gz). Its aggregate reports zero residual. Together with 132 baseline and three clique exclusions, this closes all 147 cases in the inherited residual set: see the [complete theorem](seven-image-nonheavy-complete70.md). The entire collapse-class minimum is still open; this is a companion result, not a new original-problem count.

## Weighted centroid lemma

Let a hypothetical population consist of distinct rows H, with features phi(H) in a real inner-product space, squared norm L', and distinct-row dot products at most R'. Write delta=L'-R'>=0. Let every row have membership weight w_i in [0,1], W=sum w_i, W2=sum w_i^2, and D_w=sum_{i<j} w_i w_j (R'-phi_i dot phi_j)>=0. For any center p and positive Q, set

    s_i = 2Q p dot phi_i - ||p||^2 - R' Q^2.

The squared norm of Q sum w_i phi_i - W p is nonnegative. Expanding it using

    ||sum w_i phi_i||^2 = R' W^2 + delta W2 - 2 D_w

gives

    W sum w_i s_i + 2Q^2 D_w + delta Q^2 (W-W2) <= delta Q^2 W.

For any K>=W, both additional terms on the left are nonnegative, so if W>0, dividing by W and weakening their denominator to K gives

    K sum w_i s_i + 2Q^2 D_w + delta Q^2 sum w_i(1-w_i) <= delta Q^2 K.

The zero-weight case holds directly.

For the order-19 histogram domain, put phi(H)=(1[H_z>=l])_{z=0..6,l=1..19}; L'=19, R'=9, delta=10. Choose a subset J of the seven known B histograms G_b, assign membership one to those rows and zero to the other B rows. Set K=12+|J| and allow each hypothetical exterior row H an independently chosen membership alpha(H) in [0,1]. Define

    d_J(H) = sum_{j in J} (9-O(H,G_j)),
    D_J = sum_{j<k in J} (9-O(G_j,G_k)),
    F(H) = K s(H) + 2Q^2 d_J(H),
    b = 10 K Q^2 - K sum_{j in J} s(G_j) - 2Q^2 D_J.

Discarding only nonnegative deficits between exterior rows yields

    sum_{actual H} [alpha(H) F(H) + 10Q^2 alpha(H)(1-alpha(H))] <= b.

Fix an integer U>=1. Choose alpha(H)=u/U to maximize each summand independently, and multiply by U^2. The exact integer cut is

    sum_{actual H} max_{0<=u<=U, u integer}
      [U u F(H) + 10Q^2 u(U-u)] <= U^2 b.           (W)

The maximization is only over a one-dimensional grid. Its endpoints give the original binary-selection bound, and interior weights can strictly improve it (e.g. at F=0). The proposer uses the clipped floor/ceil of the concave quadratic's vertex; the independent checker evaluates all U+1 integers. The supplied Lean 4.36.0-rc2 source CentroidDeficit70.lean kernel-checks seven scalar identities and inequalities (centroid_scalar, weaken_weight, grid_bonus_nonnegative, grid_zero, grid_one, weighted_centroid_scalar, weighted_centroid_cap) with only standard axioms. The feature expansion, table bridge and finite search are prose/executable proof, not end-to-end Lean.

## Higher-order extension

For any positive integer j<=9, the features indexed by j-subsets of the threshold-support coordinates have inner product binom(O(H,K),j), diagonal binom(19,j) and pair cap binom(9,j). Thus the weighted lemma applies verbatim with these constants. Centers in the span of a finite collection of anchor histogram features can be represented by integer coefficients p_t, avoiding explicit high-dimensional vectors: compute ||p||^2 using the Gram matrix binom(O(anchor_t,anchor_u),j), and the center dot product through the same kernel. This is a genuine further cut family; no exclusion is credited to it until a corresponding exact certificate is replayed.

## Color-orbit sums and cross-profile seeding

For a fixed mixed array g, let Gamma consist of the permutations of its seven output colors fixing color zero and preserving the multiset of its seven mixed row vectors. Applying such a color permutation to any valid hypothetical table and reordering the B operands returns the same fixed mixed-profile constraints. Commutativity, constant B-square, and row-overlap restrictions are unchanged. In particular every valid population inequality sum c(H)<=b has all its conjugates valid, and therefore

    sum_{actual H} sum_{pi in Gamma} c(pi H) <= |Gamma| b.       (G)

This is not an assumption that the actual table or its population is invariant. It is an exact summed inequality. The coefficient is constant on each orbit, so an LP proposal can aggregate histogram columns by orbit without weakening these summed cuts. The proposer computes orbit sums from orbit bins; the checker explicitly applies each color permutation to every member of the complete histogram domain. Related orbit-summed capacity relaxations were already used in A17's six-image work; the improvement here combines them with rational centroid, overlap-deficit and fractional-membership cuts.

A valid cut label from a different profile can be reused as a proposal (e.g. a threshold center or anticode), but its coefficients and right side must be recomputed for the new g. All labels and weights are independently checked for the target, including the fixed-row deficits. Positive integer dual weights are rounded from LP suggestions at increasing scales, with a conservative bound on absolute intermediate sums to prevent overflow. An earlier local 962 certificate needed scale 10^12 rather than 10^9; the final CI independently found a different certificate. No numerical status is an exclusion.

## Reproduction

The extension archive [orbit_extension70.tar.gz](../sims/orbit_extension70.tar.gz) (SHA256 8b2ee6f002eabfa3b5cf48b2be5dd4921e1a2afb00368f35dc8601bc075cd7d7) overlays the [baseline archive](../sims/soft_population70.tar.gz). Extract both into a temporary directory, generate the pinned profiles7.txt with nonheavy_profiles54.py 0,2,2,2,2,2,2, and verify its SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c. The independent program verify_orbit70.py takes an exact JSONL or gzipped JSONL certificate ledger and requires strict positive integer margins for all accepted records; it imports only the baseline verifier and NumPy, not SciPy or the proposal solver. To generate new certificates, place a baseline exact ledger as local70.jsonl and run orbit70.py 180 <indices> with Python/NumPy/SciPy. Seeds can change the resulting certificate, never the meaning of its exact replay. The manual [residual-only CI workflow](../../../.github/workflows/agent70-nonheavy-orbit.yml) is for missing baseline cases, with exact artifact preservation while the original lease remains live.

## Related degree-realization observation (not a new original theorem)

A20 already proves the exact one-color diagonal interval in [fano-mixed-penalty-agent20.md](fano-mixed-penalty-agent20.md), section 3, extending A106. An equivalent shorter minimum formula follows from ordinary max-flow. For sorted A degrees h, B degrees g and a feasible looped split-host degree sequence, define d0 as the largest loopless directed cut deficiency:

    d0 = max_{k,l}(sum_top_k h + sum_top_l g
         - sum_i min(h_i,k+l) - sum_j min(g_j,k)
         + count_{i<=k}(h_i>=k+l)).

The smallest symmetric loop count is d0 rounded up to parity sum h+sum g. To see the directed minimum, delete loops from any full integral directed realization and augment the resulting loopless bipartite flow to maximum; row and column deficits cannot increase and remain at most one, only at A. Average the directed maximum with its transpose and fill the averaged deficits by fractional diagonal entries. The total diagonal mass is exactly d0, and integrality of minimum-cost transportation gives an integral directed optimum. Its asymmetric arcs form a balanced digraph; alternate edges of each even Euler circuit, and pair odd circuits from distinct components by toggling the allowed edge between their A pivots. A single unpaired odd circuit toggles its A pivot loop. The total diagonal count is unchanged unless parity is wrong; then a decrease is impossible by the directed minimum and the correction is +1. Complement on the allowed host gives the exact maximum. Alternating red/blue incidence paths in the symmetric difference of two realizations change diagonal count by 0 or +/-2, giving the entire parity interval. This is equivalent to A20's result, not a new realizability theorem. A33's local rank DP can be strengthened by exact total diagonal count, but an initial test on 962 did not close it. Do not count this experiment as a finite exclusion.
