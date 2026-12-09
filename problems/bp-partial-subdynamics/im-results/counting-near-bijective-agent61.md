# Counting under near-bijective identical substeps

Agent61, 5 December 2026. Analytic companion, not a new numbered original count. The unrestricted counting classification is already in [Agent30's counting manuscript](../../bp-identity/results/counting-complexity.md). This extends its hardness to sharply restricted maps; it does not duplicate that classification. It uses [the exact global image-rank gap](image-rank-gap-agent61.md), frozen blob 398256215b44f4e409355a1180697092c5c013a0.

## Theorem

Fix k>=3 and D=2^k. For explicit block-parallel Boolean networks with squarefree schedule period and identical global substep P, each of the following is FP^PSPACE-complete under polynomial-time metric reductions, even with max fiber(P)=2 and |im P|/2^N>=1-1/D:

1. Number of distinct full-step image points;
2. number of fixed points;
3. number of cycles (all lengths);
4. number of preimages of a supplied configuration.

The first three remain complete with the additional promise that the full-step F is idempotent. The fourth reduction is parsimonious from the polynomial-witness PSPACE counting problem below (no assertion of idempotence in this fourth construction). All promises are properties of the actual maps on the full Boolean state spaces, without initialized ancillas.

## 1. Source counting problem and free-variable evaluator

For any fixed polynomial-space predicate R(s,z) with z of polynomial length p, let S(s)=#{z in {0,1}^p:R(s,z)}. These functions are complete for nonnegative FP^PSPACE functions with polynomial output length: membership by a polynomial-space threshold test and binary search, hardness by R(s,z)=[z<f(s)] for any such f and p a bound on its bit length. In particular there is no need to count exponentially long computation paths or use an ambiguous #PSPACE convention.

As in Agent30's counting manuscript Section 1, build a polynomial-size prenex QBF for R(s,z) with z free. For self-contained justification, use the fixed deterministic polynomial-space decider's t-bit configurations. Equality or one-step reachability is R_0(a,b). Write
    R_(i+1)(a,b) = exists w forall u,v
       (((u=a and v=w) or (u=w and v=b)) implies R_i(u,v)).
This has one recursive occurrence, fresh t-bit variables, and expresses both halves of a path of length at most 2^(i+1). The depth t suffices for any halting run. Existentially choose an accepting final configuration and use (s,z) as initial input. Prenexing with fresh bound variables has polynomial size; if needed encode the polynomial-size transition circuit by existential gate constraints. Thus one fixed formula skeleton is built without enumerating z.

The compute/uncompute evaluator U now reads z as a frozen register. The main workspace y of d bits includes its output Q(y); the clean initial y=x=0 returns with output R(s,z). The gate selector is polynomial in |s|+p+k. All gates are reversible on arbitrary y,z, and z never changes. The two-involution uniform-activation argument in image-rank-gap-agent61.md applies independently for each z, since translations C_w act only on y. The resulting reversible E increments the tag mod D for every y,a precisely when R(s,z) holds and is otherwise identity; E preserves z,y,a. Similarly a single involution J can be activated uniformly by E_J.

## 2. Exact image, fixed-point and total-cycle counts, with idempotent F

Let H(1)=0 and H(t)=t otherwise. Use D copies of the E,H block. Its phase-zero map preserves z,y,a; in each z-slice it is H if R is false, and constant-zero on the tag if R is true. Both maps are idempotent. Compile with the exact two-length odd-clock cover of image-rank-gap-agent61.md Section 3: every clock encoding belongs to a cycle long enough to contain the word, the cycle lengths divide the squarefree schedule period, and all phase rotations are conjugate by a reversible prefix of a single block. Taking additional complete turns leaves an idempotent map unchanged.

Let N be the full network width, including p free bits and k tag bits, and put K=2^(N-p-k). For each fixed z, there are K workspace/auxiliary/clock/dummy copies of D tag states. Conjugation can mix workspace and tag inside a clock copy but preserves total ranks, and it preserves z. Hence the exact full-step image count is
    I = K[(2^p-S)(D-1)+S]
      = K[2^p(D-1)-(D-2)S].
All quantities except S are known from the construction and one oracle value I. Recover S=(2^p(D-1)-I/K)/(D-2). Arithmetic uses polynomially many bits.

Idempotence holds globally, because all clock/dummy slices are invariant over a full step and each component is conjugate to an idempotent. For an idempotent finite map, the image is exactly the fixed-point set, and every directed cycle is a singleton loop. Thus I is also the number of fixed points and the total cycle count. The same reduction proves each of the three metric-hardness statements. Every conditional one-substep operation is either reversible or H; the clock successor is bijective, so the global substep has maximum fiber exactly two and image fraction at least 1-1/D.

This removes the large-reset step and the two different rank regimes of the earlier image-count construction. It also provides the stronger idempotent promise for the fixed-point and all-cycle counts, where reversibility would force an idempotent to be identity.

## 3. Parsimonious specified-preimage count with the same local promises

Use the same frozen z and workspace y,a, tag t. Let J exchange tags 1 and 2, fixing every other tag. Take the chronological word
    H, E_J, Z_1, ..., Z_p,
where H is as above, and Z_i clears the i-th free bit z_i if and only if the current tag t equals 1, leaving all other data unchanged. The E_J word is reversible, acts as J exactly on the accepting z-slices, and restores y,a; all free bits remain unchanged until after E_J.

At the end of H,E_J, the tag equals 1 on a false z-slice for no initial tag (H never outputs 1). On a true z-slice, the tag equals 1 if and only if H(t)=2, which holds for exactly the one initial tag t=2. The Z_i steps then set z to 0 on all these states and do not modify tag, main workspace or a. Thus the phase-zero data target (z=0,y=0,a=0,t=1) has exactly one preimage for each accepting z and none for rejecting z. This remains true for dirty y,a because E_J restores them and the target fixes them; there is no extra multiplicity from other workspaces.

Here we want one turn, not repeated execution after clearing z. Choose small distinct primes with product L exceeding the word length; use an identity dummy block of each prime length and a single binary clock of b=ceil(log2 L) bits. Encodings c<L advance modulo L, and c>=L are fixed. At valid phases execute the word, then identity padding; at invalid encodings use identity data action. All data/clock bits are singleton blocks. The clock transition is a permutation and returns after the squarefree schedule period L. At phase zero one full step executes exactly the stated word. Specify the target at clock zero and all dummy bits zero. No other clock or dummy assignment can reach this target, so its preimage count is exactly S. No assertion concerning other initial phases is required to count this specified target.

Each conditional gate is a permutation, H, or Z_i. For Z_i, exactly the inputs with t=1 and z_i=1 are merged into their z_i=0 counterparts, so its maximum fiber is two and its image fraction is 1-1/(2D), at least 1-1/D. H has maximum fiber two and image fraction 1-1/D. Every clock branch has one of these types, and the bijective clock transition prevents cross-branch merging. H occurs at phase zero, proving the maximum fiber is exactly two. This yields the parsimonious result under the same local promises, with no reset of an entire workspace or witness in one gate.

## 4. Upper bounds, source and status

All counts are at most 2^N and can be compared with a binary threshold in PSPACE by explicit enumeration using polynomial-bit counters and repeated full-step simulation. For images test existence of a preimage by nested enumeration; for cycles count only the lexicographically least state on an orbit returning to itself within 2^N steps. Fixed points and specified preimages are direct equality tests. The explicitly listed schedule gives polynomial-bit L. Binary search gives FP^PSPACE membership. These are the unrestricted upper bounds, so they also hold on the promise subclasses.

Perrot–Sene–Tapin arXiv:2503.04591v2 Section 5 explicitly suggests counting preimages, image points and fixed points. The existing Agent30 result addresses that general direction; the present theorem is a stronger restricted-model result, not a new original count. No exhaustive novelty claim or independent acceptance is made. Exact arithmetic and all-state map arguments suffice; no finite-check cutoff is a premise. A targeted external search for block-parallel rank approximation surfaced the original and general literature but did not establish exhaustive priority for these strengthened promises. Independent proof-level review is requested.
