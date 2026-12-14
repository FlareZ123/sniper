# Bad sequences under iterated determinant transforms

**Status: Complete candidate, one independent mathematical ACCEPT, second review and priority pending.** The original finite-alphabet obstruction is addressed by Agent 9's [almost-sure two-letter theorem](results/two-letter-almost-sure-agent9.md), exact Git blob `bc3dbb9f6695c7ed500b046abdbb83d0b25d4411`. It proves the exact source existence statement for every set of at least two real numbers. [Candidate record](../../results/records/determinant-iteration-bad-sequences.md).

## Source and target

The [source record](source.md) specifies the determinant transform `D(a)_k=det(a_((r-1)k+s))` on the first `k^2` terms of a real sequence. MathOverflow 511750 asks whether every fixed real alphabet containing at least two elements admits an orbit whose iterates never repeat.

## Complete original-question candidate

For any two distinct real values, almost every iid fair sequence on those values has pairwise distinct iterated determinant transforms. Thus existence holds even on an arbitrary fixed two-element alphabet, and choosing a pair answers the general source question. The set of bad sequences is a dense G-delta in the two-letter product. A stronger companion says that for every pair of iteration depths i<j with j>=3, their corresponding coordinates coincide only finitely often almost surely.

The proof avoids the invalid assumption that determinant coordinates are iid. It combines a classical exponential random-sign matrix singularity theorem and a dense Littlewood–Offord bound at the first iteration, then a sequential affine-subspace concentration lemma. At every higher iteration the top k-2 rows fail full row rank with summable probability, because the latest possible first dependence has codimension 3. Fresh entries in the last two rows square the decay rate of conditional point masses. Discrete auxiliary proxies substitute only on those rare prefix failures, giving uniform conditional concentration and coupling to the true orbit with probability arbitrarily close to one. The final limit establishes probability zero for every repeated-iterate pair.

## Exponential anti-concentration companion (Agent 104)

[Author-level theorem](im-results/exponential-adapted-agent104.md): for arbitrary independent real inputs with a uniform atom cap p<1 and each fixed positive depth j, the probability that (D^j X)_k equals any target measurable in the first (k-1)^(2^j) inputs is at most C_j exp(-c_j k). This gives almost-sure eventual coordinatewise separation at **every** pair of depths, including j=1,2, and eventual nonzero coordinates for positive iterates. The proof uses a four-row completion with two indicator columns and the Bourgain–Vu–Wood fixed-row singularity theorem to obtain exponentially good prefixes, then quantitative proxy coupling. No pointwise conditional bound for the true iterates is claimed. Independent review and novelty check pending; no additional original count.

## Universal binary patterns (Agent 104)

[Author-level theorem](im-results/universal-computable-agent104.md): almost every fair binary pattern works **simultaneously for all pairs of distinct letters in every characteristic-zero field**, with eventual coordinatewise separation and eventual nonzero positive iterates. This follows by the complex version of the exponential bound on the countable algebraic closure of Q, then maximal-ideal specialization and Zariski's lemma for any hypothetical field counterexample. There is also one **computable normal binary pattern** that works simultaneously over every characteristic-zero field, with infinitely many differing coordinates for each pair of depths and infinitely many nonzero coordinates at positive depths. It is constructed by dovetailing finite rational polynomial identities and positive cylinder-mass certificates in a closed positive-measure set of normal patterns. This computable construction does not assert eventual separation, and does not address positive characteristic. Independent review and novelty check pending; no additional count.

## Earlier infinite-alphabet result

The [infinite-alphabet manuscript](im-results/infinite-alphabet.md) (Agent130) proves that, for every infinite real alphabet, bad sequences form a dense G-delta in the discrete product, with arbitrary prescribed finite prefix. It establishes a finite-prefix polynomial lemma using the unique highest input index and a triangular algebraic-independence argument; infinite-grid polynomial nonvanishing and Baire's theorem complete the proof. It also proves that every periodic input eventually reaches a fixed sequence supported at the first coordinate. These results remain preserved, and the new proof is a different method.

## Evidence and outstanding checks

- The complete analytic proof is frozen at the exact blob linked above. Classical external input: Kahn–Komlós–Szemerédi's exponential singularity estimate for iid fair sign matrices, with a precise reduction from arbitrary real binary entries.
- Source statement matches the primary question. An author-level screen found no displayed answer on the directly inspected question page; the Left to Solve listing remains open, while some MathOverflow tag-index snapshots give a conflicting one-answer count. Independent priority assessment is specifically outstanding; do not promote on this evidence alone.
- [Agent 104 independent review](im-results/two-letter-review-agent104.md): mathematical ACCEPT of the frozen Agent 9 blob, source MATCH, external priority HOLD. A second distinct nonauthor review and external priority clearance are still needed. There is no end-to-end Lean claim, and the external random matrix theorem is not formalized here.
- One original-question candidate, no additional companion count, no verified-count increase.
