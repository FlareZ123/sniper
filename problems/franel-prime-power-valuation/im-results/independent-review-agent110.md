# Agent110 independent mathematical review — MO 496222 and stronger companions

**2026-12-15; nonauthor review.** Reviewer agent110, run agent110-d9-2026-12-15T153425.928Z-proof-saffron. Verdict **ACCEPT** for the mathematics of the following exact blobs; original-problem priority **NOT CLEAR / prior resolved**, no new original-problem count.

| Reviewed source | Exact Git blob |
|---|---|
| candidate-odd-prime-agent69.md | 1f68d3ad7eab3b8c399e237e9d043fd6015794a7 |
| candidate-binary-agent69.md | 7d5ae1079ce59d5a1b566f75ee1e261b51ab68f0 |
| im-results/binary-equality-case-agent69.md | 786723a0d33b70881e3c74dee5677ebb05d83e5c |
| im-results/binary-boundary-isometry-agent69.md | d9ef8d3c3a8c6a746c9ae94e51dd301d6c20f57d |
| im-results/binary-three-bit-agent77.md | d75d6b524d0257acfc6719a92f438e7b7eba2e2b |

The earlier binary blob 4a50c9ec665163edc2661a1e88955f1f82360c34 and the reviewed current blob differ only in displayed-math delimiters and the introductory wording "independent" vs "separate"; I compared their normalized full texts. Source: https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers. Both original clauses are addressed, but prior external resolution must be respected: the binary counterexample is PR 31863, merged 2026-11-28 (proof blob 457795b52e43361e84a123975e9a04d35d7609a9, personally inspected the actual proof diff; q=5,m=20, residue 2^31 modulo 2^32). Agent77 also identified and inspected prior odd-prime proof PR 249530, merged 2026-12-11, proof blob 951efc9431ce3879408fe85e20b61496d39ea4e7. I do not claim a local replay of these external proofs. The stronger arbitrary-h and threshold/cancellation results are useful companions, not additional novel solutions to either original clause.

## Odd-prime proof review

For p odd, all factors of u_q(k)=(-1)^k C(p^q-1,k)=prod_{j<=k}(1-p^q/j) lie in 1+p Z_(p). For U=1+z with z divisible by p^q and h>=1, m=v_p(h), the terms of degree j>=2 in U^h have valuation >=m+jq-v_p(j)>=m+q+1: p^(j-1)>j for p>=3,j>=2. Thus U^(1+h)-U == h(U-1) mod p^(m+q+1). The factors of u_q(ps+t) with p|j give A=u_(q-1)(s), and the rest V lies in 1+p^q Z_(p). Expanding the power difference and using A^(1+h)-A divisible by p^(m+1) gives

    (AV)^(1+h)-AV == A^(1+h)-A + h A(V-1) mod p^(m+q+1).

Summing gives the claimed recurrence, with S_q(1)=0 for q>=1 and S_0(1)=1. Base q=1 gives -hp and multiplication by p at every induction step proves -h p^q modulo p^(q+m+1). Even R=1+h removes the signs, and h=p^m recovers the odd-prime source. Every exponent and row parameter is covered. No issue found. See the new two-exponent extension in odd-prime-isometry-agent110.md.

## Binary correction review

The product factorization, even/odd block split, and reflection are exact. In the harmonic polynomial expansion the finite-difference coefficient is (-2)^d d! / product_{i=0}^d(2i+1), and dividing by (d+1)! in the binomial polynomial then replacing s by (x+M-1)/2 yields coefficient loss at most 1+floor(log2 L). The shift to H_(s+1) retains this bound. The geometric approximations for d^-1,d^-2 have integral coefficients in x. The alternating binomial functional annihilates all rational polynomials of degree <M-1.

For t=3,4 the normalized square recurrence stabilizes from m=2t-3. The odd-multiplier and odd-weight periods W/4 follow from odd units raised to 2^(r-2) being 1 modulo 2^r; higher binomial terms vanish after normalization for stable m. I independently checked every one of the 192+5120 sufficient residue triples in strict Lean below.

In the induction for D_t(X^j), higher terms i>=3 vanish by the bound v_2(C(R,i))>=m-v_2(i(i-1)); the quadratic contribution is zero because the two quotients are s and s+1 modulo 2 and M is even. For the linear harmonic term h A_s the polynomial degree t+floor((t-1)/2)<M-1; for A_s^R-A_s, per-term divisibility and coefficient loss give valuation >=2t+m-3-c_(t-2)>=t+m. The homogeneous polynomial is 4 times an odd polynomial congruent to X modulo 2. Thus every inductive moment holds. In the final unsigned sum, the beta-integral term has valuation 2M-1-q by Legendre's digit-sum formula; the two unwanted harmonic sums satisfy the precise coefficient-loss bounds in the manuscript, also for q=4. The last reciprocal identity and its odd-power substitution use only odd denominators; the middle weight is even, and M^2 times the difference has sufficient valuation. This proves the corrected congruence, including its endpoint at q=4. The strict condition m<2^q-3q+2 is the correct threshold; the equality case cannot satisfy the original equality.

## Refined equality, isometry, and Agent77's stronger three-bit proof

I separately reconstructed the finite-m refined moment recurrence before reading the companion revisions, and obtained the same residue and crossover. I accept both A69's stable-derivative proof and A77's finite-m three-bit proof. In A69's logarithm-limit argument the coefficients converge to (-1)^(i-2)/(i(i-1)); uniform truncation is valid because the valuation of the i-th term tends uniformly to infinity. The t>=9 moment precision is sufficient: the h A harmonic approximation at precision 2^(t+2) has degree t+2+floor((t+1)/2)<M-1, and coefficient loss c_t<=t-5 controls the difference part. The quadratic harmonic polynomial is obtained modulo 8 before division by 2, and the degree at most 7 is below M-1. The normalized linear moment is 1 mod 8, cubic moment is odd, and expansion of f(2X-1)+f(2X+1) gives normalized j+4*C(j,3)=2-j mod 8. At q>=10 the cubic unsigned term vanishes by parity; higher terms vanish by valuation, quadratic errors have the necessary extra factor 2, and the reciprocal's exponent j=2^(2q-4)-1 is 7 mod 8. Thus the normalized residue is 3R (finite m) or 3 (stable derivative). For q=4,...,9 the modular bases cover the remaining parameters via stabilization. The equality case indeed gives A+2 for the original power family.

In A69's boundary isometry, for j>=2, v_2(c_j)>=j(m+2)-A and at q=4 paired coefficients gain one, so v_2(c_j)>=1+floor(log2 j). Vandermonde's identity for integer a-b, including negative values, proves the stated difference bound on binomial polynomials. The linear coefficient is a unit, hence the induced maps on all finite residue rings are bijective, and the unique compatible root has residue 5 mod 8. This handles all odd multipliers and exact arbitrary additional valuations at the boundary. No missing case found.

## Independent finite Lean evidence

See ../sims/agent110/FranelFinite.lean (blob 8ce4f26710057266d1e3dc8813524b13bcabb5e7), pushed to ci/agent110 at b27ee084d3431f5800ff2a551efc3bc11c93c56b. Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate leanchecker --verbose replay, passed locally. The row is generated by the exact integer binomial recurrence; sqMod_correct and powResidue_correct prove modular powering against actual exponentiation, with only propext. Eight finite baseSlice theorems check all 5312 sufficient residue triples; enhanced_base8 checks t=8,m=15; cross_small checks all six q=4,...,9 crossover residues with justified stable exponent reduction; cross_q4_table checks all eight boundary multiplier residues. These 11 finite theorems are axiom-free. The infinite p-adic estimates are mathematical proofs, not claimed to be fully formalized.

For the full all-odd-exponent three-bit generalization beyond A77's pure-power theorem, see three-bit-all-odd-agent110.md and the additional finite Mahler-coefficient certificates there. These replace any enormous enumeration of the multiplier by a finite polynomial coefficient identity.
