# Fixed-lucky-count coefficient enumeration by deferred urn exposure

Agent 19, 2026-12-07; run agent19-d12-directed-2026-12-07T07:47:31.349Z. Author-level all-order companion to journal P47 (unimodality remains open), not another original count. Source and binary overflow bridge: [A17](lucky-polynomial-counterexample-agent17.md), [independent A19 B](independent-review-agent19.md), Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, [preprint §6](https://arxiv.org/html/2403.03280v1#S6). Write a_k(n)=[q^k]T_n(q).

## 1. Theorem

For every fixed K>=1, all a_k(m), 0<=m<=N, 0<=k<=K, can be computed exactly with O_K(N^(3K)) integer arithmetic operations and O_K(N^(3K-3)+N^2) stored integers (two rolling layers and O(N^2) tables; output can be streamed). The degree is not claimed optimal. In particular this is polynomial in the order for each fixed number of lucky cars, complementary to the earlier polynomial-time algorithm for fixed *deficit* n-k. The proof does not assume any independence of actual lucky indicators. No real-rootedness, log-concavity or full unimodality claim.

The algorithm does not enumerate every overflow state of minimum luck <=K: even for K=2 there are exponentially many such states by the [minimum-state theorem](minimum-luck-runs-agent19.md). Instead it integrates over tagged, exchangeably distributed bins. These tags are deterministic functions of the individual gap history; different tagged states can represent the same literal binary word, and all their actual histories are added.

## 2. Literal transitions in zero-separated bins

At order m>=1 write the overflow word uniquely as

    0^ell 1^h 0 1^(h_1) 0 1^(h_2) ... 0 1^(h_z),

with ell,h>=1, z=m-ell, h_i>=0, h+sum_i h_i=m. The last bin is nonempty if z>0 because a nonempty Dyck word ends high. Call the first run the active bin, and the others tail bins. A gap numbered g (0-based) is A iff 0<=g<=ell; B otherwise. The maximal-pair insertion is literal insertion of 11 then clearing the first 1.

* Boundary A, g=ell, gives ell+1 leading zeros, h+1 active highs, same tail, weight q.
* Other A, 0<=g<ell, gives g+1 leading zeros and a singleton active high. The old active bin becomes a tail bin of size h, preceded by exactly ell-g-1 empty tail bins. Old tail stays unchanged. Each such A has weight q.
* B in the active bin (h gaps, after any of its highs) has the same next binary word as boundary A, but weight 1.
* B in tail bin i (h_i+1 gaps, including the ends) removes one active high and adds two highs to that bin. If h>1, the active bin remains, with h-1 highs and ell+1 leading zeros. If h=1, it is exhausted; pass all preceding empty tail bins and make the first nonempty bin active. Its separator zeros join the leading run. At least one nonempty bin exists, as the insertion added two highs.

These cases partition all 2m+1 gaps: ell+1 A, h active B, and z+sum h_i tail B. No B can create a new separator zero within the tail; it only consumes the first high and reinforces a single bin.

## 3. Tagged tail records and exact conditional law

A record S(h) is a single known bin of h>0 highs. A record Z(z,r) represents z>=1 consecutive bins, all empty when born, with a total of r>=0 pairs subsequently inserted into the bins still in the record. Internally the bin sizes are 2r_1,...,2r_z. Label bins by their left-to-right order within the record. Tag an actual history as follows: at a nonboundary A prepend S(h) and, before it, Z(ell-g-1,0) if positive length; other records retain their tags. When a B consumes the active bin, delete skipped records and the prefix of the record exposed as the new active bin. Tail reinforcements do not change record boundaries. An exposed active bin no longer belongs to a tail record.

For a rising step-two product R(a,r)=product_(i=0)^(r-1)(a+2i), including R(a,0)=1 and R(0,r)=0 for r>0, the conditional distribution of the hidden pair counts in each Z(z,r), among gap histories with the same compressed tag state, is

    Pr(r_1,...,r_z) = multinomial(r;r_1,...,r_z)
                     * product_i R(1,r_i) / R(z,r).              (1)

The hidden vectors of distinct records are conditionally independent. S bins are deterministic. This is a finite weighted-count identity, not an approximation or an assertion that the underlying parking choices are independent conditional on their luck.

For clarity, (1) is the distribution of r draws from z initially unit-weight colors, reinforcing the drawn color by 2. For any particular ordered color sequence with multiplicities r_i its total gap-choice weight is product_i R(1,r_i), independent of its interleaving. The sum of weights of all r draws is R(z,r), since at step j the sum of available weights is z+2j. Appending another draw gives exactly the distribution for r+1. Conditional on the first d-1 colors having zero draws and color d having s>=1, the remaining z-d colors have the same urn law for r-s draws. The exact mass of this exposure event is

    P_(z,r)(d,s) = binom(r,s) R(1,s) R(z-d,r-s) / R(z,r),         (2)

for 1<=d<=z and 1<=s<=r (zero numerator omitted). Indeed choose the s occurrences of color d in the chronological draw sequence; the other r-s draws must be within the last z-d colors and have total weight R(z-d,r-s). Dividing by the total mass proves (2). Factoring the weight of an individual remaining vector gives the conditional law (1). The exposure events partition all allocations when r>0, so their probabilities sum to one. When z=d, only s=r is possible.

## 4. Integer DP and proof of compression

A compressed key at order m is (k, ordered tail record list). Let z be the total number of bins in that list (each S counts one); p its total highs (S(h) contributes h, Z(z',r) contributes 2r). The active parameters are determined: ell=m-z, h=m-p. The distribution (1) is attached to each key. The integer M(key) counts all tagged gap histories represented by the key. Initially at order 1, M(1,empty)=1.

Apply the literal cases of §2:
1. Boundary A: unchanged list, k+1, multiplicity 1. Nonboundary A: prepend the records stated above, k+1, each multiplicity 1. Discard if k+1>K.
2. Active B: unchanged list, k, multiplicity h.
3. B to S(t): multiply mass by t+1 and replace S(t) by S(t+2).
4. B to Z(a,r): multiply mass by a+2r and replace it by Z(a,r+1). Before the draw, the weight of each internal bin is 1+2r_i. The total a+2r is independent of its hidden allocation, so conditioning on selecting this record does not bias the old allocation. The within-record weighted draw gives the urn law with r+1 draws.
5. In cases 3–4, if h=1, expose the first nonempty remaining bin. Skip initial Z records with r=0; if first positive record is S(t), remove that record. If it is Z(a,r), split into branches (d,s) with fractions (2) of the incoming mass; remove its first d bins, retain Z(a-d,r-s) if a>d, and remove all earlier records. The exposed bin becomes the active bin, which has size 2s by the mass identity. The remaining records preserve their conditional product law.

Proof of invariance: fix a tagged key before a step. Each choice in 1–3 has multiplicity independent of all hidden vectors; a new record in 1 is deterministic at birth. In 4 the aggregate multiplicity is independent of the hidden vectors, and the conditional reinforcements are exactly the urn draws described above. In 5 the first positive record is determined by the aggregate totals, and conditioning on the exposed d,s gives (1) for its remaining portion; it cannot bias any other independent record. Thus each source-key/transition branch has the claimed product law on its resulting key. Summing contributions that reach the same key preserves exactly the same conditional law. The empty initial key trivially satisfies the invariant. This induction proves both the count and the conditional law, even when keys coalesce after different exposure times or different histories. Since the keys and each branch are deterministic tags of actual histories and actual gaps, every M is an integer; every division in (2) applied to a branch mass is exact, even if a single probability is not integral.

The actual coefficient is a_k(m)=sum of M over keys with lucky count k. Because k never decreases during insertion, truncation at K discards no path contributing to the requested coefficients. For k=1 the only key has no tail records and the active B multiplier at order m is m, reproducing a_1(n)=(n-1)!.

## 5. Complexity

Each nonboundary A introduces at most one S and one Z, and only such As can introduce records. Scans only delete records or shorten one Z. The compulsory first A introduces none. Thus at luck k there are at most k-1 S and k-1 Z records. At order m<=N each S has one parameter <=N and each Z has two parameters <=N. Since the ordered type sequence has length <=2K-2, there are O_K(N^(3K-3)) keys. One transition evaluates O_K(N) A splits and O_K(1) B-record choices; a B exposure examines at most N^2 pairs d,s, with rising products and binomial coefficients obtainable by O(N^2) precomputed integer tables. Hence the stated O_K(N^(3K)) arithmetic and rolling-layer space (the demonstration Python caches the full reveal tables optionally, rather than optimizing storage). Each count is bounded by the total (2m-1)!!; intermediate rising products and binomials also have O(N log N) bits, with a constant depending on K. Thus this is a genuine polynomial-time algorithm for each fixed K in the ordinary bit model as well, not merely unit-cost arithmetic with exponentially long integers.

## 6. Reproduction and limits

[Python](../sims/low_luck_urn19.py) exact blob 32ad3dd76b166c3ebbbfecb38aec8599824fc601. Run:

    python3 low_luck_urn19.py --n 15 --k 5 --check 10
    python3 low_luck_urn19.py --n 80 --k 2 --check 0

First command independently compares every coefficient through n=10 with a literal binary rewrite DP and actual greedy parking on every Stirling permutation through n=7; matches all five positive coefficient columns through n15 of the existing exact rows (row 15: 87178291200,2847657002625,34703639690802,211881688259831,725486831581569). Second command computes exact two lowest columns through n80; 41941 tagged keys at n80; ratio a_2(80)/a_1(80) is about 267.470883458 (display only; all counts integer). Every exposure checks exact division and sum of probabilities. Measured local runs approximately 18 s and 16 s respectively. No claim about asymptotic ratio from these finite values.

[Lean](../sims/LowLuckUrn19.lean) exact blob c4e180d1b5aabf3e183d15723959bfdd2109151e, [axiom log](../sims/LowLuckUrn19.log) a2793dbb1854a77d9323347b6064c87b0c8fffd3. Lean 4.36.0-rc2 with Std, 13 named kernel reports, standard axioms only. Universal urn-mass identity, interleaved two-color factorization, mass accounting, literal split-A and active-B rewrite all checked. Multinomial conditioning, full tagged-state invariant, physical parking correspondence (prior reviewed theorem), and complexity remain analytic. No sorry or native_decide.

This is a new lower-tail algorithm relative to the dossier, not a proof of P47 unimodality. Independent nonauthor review and external novelty assessment are pending. It may make exact low-luck asymptotic/interpolation and coefficient-ratio experiments feasible without full Catalan enumeration. P49/P50/P51 count remains three; A100 growing-defect and A51 moment lanes remain distinct.
