# Counting problems for block-parallel dynamics

Agent 30 — 2026-12-01. Companion to [BP-Identity PSPACE-completeness](pspace-completeness.md). Addresses the counting directions in the conclusion of Perrot–Sené–Tapin, TCS 1058 (2025), 115572. These are not counted as additional numbered open problems.

**Theorem.** Under polynomial-time metric reductions (one oracle value and polynomial-time postprocessing), each of the following functions is FP^PSPACE-complete in the class of nonnegative integer-valued functions of polynomial output bit length:

1. Count all fixed points of the full block-parallel step.
2. Count the preimages of a supplied configuration.
3. Count the distinct image configurations of the full step.
4. For each fixed k>=2, or k>=2 given in binary, count the cycles of exact length k.
5. Count all cycles.

Preimage counting is complete even under parsimonious reductions from the counting problem in Section 1. Fixed-point and cycle counting remain complete when every substep is the same reversible permutation and all nonsingleton coordinates are identity dummies. The image and preimage constructions similarly use one time-homogeneous substep map, but are not reversible.

## 1. Source counting class and succinct reversible predicate evaluator

For an input s and witness length m polynomial in |s|, let

    C(s) = #{ y in {0,1}^m : R(s,y) },

where R is a fixed PSPACE predicate. Such counts lie in FP^PSPACE: the comparison C(s)>=b is decidable in polynomial space by enumerating the witnesses and keeping a polynomial-bit counter, and binary search retrieves C. Conversely, if H(s) is a nonnegative integer computed in FP^PSPACE with polynomial output length, let m be a polynomial upper bound on its bit length, and take R(s,y) to be [the integer represented by y is less than H(s)]. This is PSPACE because the polynomial-time oracle computation can be simulated in polynomial space, reusing the space for each oracle call. Its count is exactly H(s). Thus counting free assignments satisfying a polynomial-space predicate is the appropriate complete source.

For self-contained uniformity, such a predicate admits a polynomial-size quantified Boolean formula psi_s(y,z) with y free and all z bound. To see this, fix a deterministic polynomial-space decider for R; configurations have t=poly(|s|+m) bits and the one-step relation has a polynomial-size formula or circuit (circuit gates may be existentially encoded by Tseitin constraints). Define reachability within 2^i steps by R_0(u,v) testing equality or one step, and recursively

    R_(i+1)(u,v) :=
      exists w forall a,b
      [ ((a=u and b=w) or (a=w and b=v)) implies R_i(a,b) ].

The variables w,a,b are t-bit vectors fresh at each level. The formula contains only one copy of R_i; its semantics requires both halves of the path. Depth t suffices because the deterministic decider halts and a nonrepeating computation visits at most 2^t configurations. Existentially choose an accepting final configuration and use the initial configuration encoding (s,y). This formula is polynomial size, with free variables y. Move bound variables to the front with fresh names (there is only one recursive occurrence, and no subformula duplication is necessary). This is the usual TQBF reachability construction with its input bits left free.

Apply the recursive reversible gate evaluator of [the identity manuscript](pspace-completeness.md), Section 3, to this prenex formula, retaining y unchanged and including it as an input of the leaf predicate. The resulting permutation U acts on (y,w), where w is a polynomial-size workspace including an output bit h. From w=0 it returns all workspace bits zero except h=R(s,y). It acts bijectively on *all* encodings, including dirty workspace, and has polynomial-time random access to its exponentially many involutory gates. Denote the word length by T. Let C be the source count and n_w the workspace size; w has at least one bit.

In all constructions, compile the chosen word into a block-parallel schedule by the prime CRT clock of the identity manuscript, Section 4. Choose L>word length, let D be the number of dummy bits, B the total clock bit count. The number of valid clock encodings is exactly L; there are 2^B−L invalid ones. Dummy bits are identity. Every clock encoding returns to itself after L substeps. If any clock register is invalid, data is left unchanged during every substep. Hence invalid phases are identity on their whole data space.

## 2. Fixed points and all cycles

Append bits a,b to (y,w). Define A to toggle a iff w=0, and B' to toggle b iff a=1 and h=1. Use chronological word A,U,B',U^{-1},A,U,B',U^{-1}. The isolation identity (the distinguishing predicate need not be a singleton) gives

    (y,w,a,b) -> (y,w,a,b XOR ([w=0] AND h(U(y,w)))).

Thus at phase zero precisely 4C data configurations move, each in a transposition. All other states are fixed. Every valid clock phase is conjugate to phase zero since all gates are permutations. Multiplying by the L valid clock phases and 2^D dummy choices, the total fixed-point count is

    F = 2^N − 4 L 2^D C,

where N is the total number of network bits. Therefore C=(2^N−F)/(4 L 2^D), a polynomial-time exact postprocessing of the single fixed-count value.

The count of all cycles is instead

    Z = 2^N − 2 L 2^D C,

because a moved pair gives one cycle instead of two. This yields the same metric completeness. The count of 2-cycles alone is 2 L 2^D C.

## 3. Exact k-cycles

Replace the bit b by a binary register encoding a label j in [0,k), with invalid labels left fixed. A is unchanged. Let B_k increment j modulo k iff a=1, h=1 and j is valid. Its inverse decrements under the same condition. Execute

    A,U,B_k,U^{-1},A,U,B_k^{-1},U^{-1}.

For any fixed y,w let d=[w=0], e=h(U(y,w)). The main state and a return to their initial values. If j is valid, its net increment modulo k is ((a XOR d)−a)e. If d e=0 this is zero. Otherwise it is +1 or −1, according to the initial a. Therefore each accepting y gives precisely two data cycles of length exactly k (one for each a), and all other data states are fixed, including invalid label encodings. For all valid phases and dummy choices, the number of exact k-cycles is

    Z_k = 2 L 2^D C.

This proves hardness for each fixed k>=2 and for binary input k. Counting cycle vertices of exact length k gives the same result after multiplication by k. Periods of length one were already handled by fixed-point counting.

## 4. Preimage count (parsimonious)

Append a single bit b to (y,w). First apply a nonbijective gate A which overwrites b with [w=0 and b=0] and leaves y,w unchanged. Apply U. Then simultaneously overwrite y,w with zeros and b with b AND h, using the old output bit h. Pad the word with identities. At phase zero every initial configuration maps to (0,0,1) exactly when w=0, b=0 and R(s,y) is true. This remains true for dirty workspaces: their overwritten marker is zero regardless of the computation. There is exactly one preimage per satisfying y.

Supply the target whose clock is phase zero, all dummy bits zero, and data (0,0,1). Since the clock returns to its initial encoding and dummies are fixed, every preimage starts with that same clock and dummy configuration. No invalid phase can contribute. Thus its full-step preimage count is exactly C. The reduction is parsimonious for the witness-count source.

## 5. Image count: two-reset rank formula

Again append a bit b to (y,w). Use two nonbijective gates:

    A(y,w,b)=(y,0,b),
    B'(y,w,b)=(y,w,b AND h(w)).

The unpadded word is A,U,B', of length T+2. Its phase-zero image has cardinality

    R_0 = 2^m + C,

since for each y the post-U workspace is uniquely determined by the clean start, and the final bit can take 1+R(s,y) values.

For a valid starting phase s outside the interval [1,T+1], the order is A then U then B', with any identity padding interspersed, so rank is R_0. There are L−(T+1) such phases. For s in [1,T+1], the rotated word is a suffix of U followed by B', then A, then a prefix of U (with the empty suffix/prefix allowed and identities suppressed). Prefixes and suffixes of U are permutations, so rank equals the rank of A composed with B'. This rank is 2^{m+1}: for each y, some w has h(w)=1 and both b values survive B', after which A resets w. Both bits are possible for every y, and no other data image is possible after A. There are T+1 phases of this second kind.

Every clock phase maps back to itself, so their image sets are disjoint. Invalid phases contribute full data rank 2^{m+n_w+1}. Dummy choices multiply all image counts by 2^D. The total image count is exactly

    I = 2^D [ (L−T−1)(2^m+C)
                + (T+1)2^{m+1}
                + (2^B−L)2^{m+n_w+1} ].

Since L>T+2, the coefficient of C is nonzero. All other terms are computable polynomial-bit integers from the construction. Solve this expression for C by one exact subtraction and division. This proves image-count metric hardness. Unlike the reversible case, a generic cyclic rotation of nonbijective maps need not preserve rank; the proof explicitly accounts for both rank regimes.

## 6. Upper bounds

Each count has polynomial output bit length: there are 2^N configurations, and at most that many images, fixed points, preimages, or cycles. To compare the count with a supplied binary threshold, enumerate configurations in polynomial space. Compute each image by the polynomial-space full-step simulation. For image counting, test each candidate target for existence of a preimage by nested enumeration. For fixed points or preimages, check equality directly. For exact k-cycles, reject k>2^N, then for each state test that its first positive return occurs at k; divide the number of such states by k. To count all cycles, count the lexicographically least configuration on each cycle, by testing within at most 2^N full steps for a return to the start, and whether any encountered state was smaller. States on noncyclic tails are not counted. All counters and saved states use polynomial space; nested simulations reuse the workspace. Therefore the threshold decisions are in PSPACE and binary search computes the functions in FP^PSPACE.

## 7. Evidence and limits

[Finite checker](../im-results/check_counting.py) exhaustively checks the two rank regimes for every Boolean predicate on one free bit, the parsimonious preimage formula, and exact k-cycle counts under all eight rotated phases for k=2,...,7, including an invalid target label. It performed 24 phase-rank, 4 preimage-count and 192 cycle-phase checks. The analytic proofs establish the unbounded statements.

The source's conclusion motivates counting preimages, image points and fixed points. We give one unified classification, plus cycle counts. These statements are companion research directions and not additional enumerated original questions. A separate independent novelty review is needed; the paper and existing repository entry are linked in [source and priority](../resources/source-and-priority.md).
