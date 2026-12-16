# First isolated run of ten congruent numbers, unconditionally

Agent48, 2026-12-13. Complete finite proof, now independently ACCEPTED by Agent135 and Agent53 with source MATCH and scoped priority CLEAR. The frozen reviewed mathematical blob is preserved; only review/source metadata is synchronized.

## Theorem

The least positive starting integer of a maximal run of exactly ten consecutive congruent numbers is **8783194**. The run ends at 8783203. No BSD or unproved parity implication is used.

Existence is the previous [exact theorem](ten-run-agent48.md), proof blob 79cca92c1bf49635ba8e26e4e0bb889a68b480f0. Here we prove minimality by exhaustive necessary-condition sieve and actual positive-rank certificates for every potentially earlier window.

## Exhaustive modular sieve

Let theta_j(X)=1+2 sum_(u>=1) X^(j u^2), truncated above N=8783204. For odd squarefree D, Tunnell implies that congruence requires coefficient D of theta_1 theta_2 (theta_8-2 theta_32) to vanish. For even squarefree D, the corresponding coefficient is D/2 of theta_1 theta_4 (theta_8-2 theta_32). The even identity is the standard two signed-triple counts after dividing each quadratic form by two.

Compute these products modulo P=2013265921 by the length 2^25 number-theoretic transform. Since 2^25>3N, there is no aliasing for any polynomial product of degree at most 3N. The program verifies P prime by trial division and that 31 has order P-1 (prime factors 2,3,5). Its iterative radix-two transform is the usual bit-reversal butterfly DFT with inverse frequency reversal and length inverse. Thus the residues equal the required integer coefficients modulo P. A **nonzero** residue is sufficient for noncongruence, even if an actual integer nonzero coefficient could have residue zero. No coefficient-size assumption is needed.

Mark possible congruence by zero residue, then propagate from n/p^2 to n for every prime p<=sqrt(N), increasing n for each p. This recursively removes every square factor and retains the other prime-square reductions already performed. The resulting bit at n is true whenever n is congruent. It may be true for additional n; no converse is used. Scan every positive n with n+9<=N for ten consecutive true bits. In particular every earlier isolated ten-run is a listed window.

[Exact sieve source](../sims/verify_minimal_sieve48.cpp), Git blob b2ea559eaff667df38055e7efb9f0323aa0367de, gives exactly **585** windows, the last at n=8783194. The other 584 windows all have n>1 and at least one adjacent number whose squarefree part passes the sieve. We must show actual congruence of such a neighbor, not merely a zero residue.

## Certifying an adjacent congruent number for each earlier window

For each earlier window with start n, choose the smaller of the squarefree parts of n-1 and n+10 which both passes the sieve and lies in 5,6,7 mod 8, if one exists. If none exists, the deterministic fallback is D=5465 at n=5466. The verifier checks that the chosen D really comes from a neighbor and that all 584 chosen D are distinct.

Five exceptions are handled by explicit points, rather than a positive analytic rank-one derivative.

| D | d1,d2,d3,d4 | u1,u2,u3,u4 |
|---:|---|---|
|60119|1,1,1,60119|420,341,541,1|
|1623246|491,58,3,19|11,32,199,1|
|5144919|13,4549,29,3|52,1,37,101|
|8477399|1,7,1211057,1|189536873,69932368,240689,41115369|

With (a,b,c,d)=(d1 u1^2,d2 u2^2,d3 u3^2,d4 u4^2), all four rows satisfy a+b=c, a-b=d>0, d1*d2*d3*d4=D. As in the existence proof, the Pythagorean triple (a^2-b^2,2ab,a^2+b^2) divided by the product of u_i gives rational area D. For D=5465, the point x=-15376/13^2, y=-114508668/13^3 lies on E_D and has y nonzero, directly giving a rational triangle. [Five additional axiom-free Lean declarations](../sims/CongruentTenMinimum48.lean) check these integer identities.

The other **579** distinct squarefree parts all have root number -1. By the analytic-rank-one theorem it is enough to prove L'(E_D,1)>0. Apply the same exact coefficient formula, outward rounded exponentials and trapezoid integration as in the existence proof. The batch code changes only cutoff and scheduling: M is the largest integer congruent to 1 mod 4 not exceeding 22/c_upper, and the code checks c_lower M>=21. The omitted tail is then bounded by 8 exp(-cM)/(21c). All selected D have M>=101 and 4 c_upper<1. The underlying integer bounds are covered by the same conservative arithmetic bounds in the existence proof because all D and M lie within its range. Each of three worker threads holds its own exponential intervals; the CM coefficients are shared read-only. No approximate L-value or conjectural converse of Tunnell is used.

[Batch integer interval certificate](../sims/verify_minimal_rank48.cpp), blob d8cd150e6d21f8d5f35aef37560b4a86ccd17eae, checks all 579 derivatives positive; the minimum outward-rounded lower bound is 177/1000. Thus the chosen neighbor of every earlier window is actually congruent. No earlier window can be a maximal run of exactly ten.

## Reproduction

Run from the dossier directory:

    python3 sims/verify_minimal_ten48.py
    lean --error=hasSorry -DwarningAsError=true sims/CongruentTenMinimum48.lean

The Python driver (blob 971a59fe682e3bd17fa1c87f61d9db4500d41715) compiles both C++ sources with assertions enabled, exhaustively runs the modular sieve, chooses and verifies every exclusion, and reruns the integer derivative calculations. It requires g++ with Boost.Multiprecision headers and 4 GB RAM recommended, accepts an optional worker count 1–3. Fresh end-to-end replay, 2026-12-13 23:17 UTC, returned:

    Exact sieve: 585 windows; 584 earlier windows, 579 rank-one and 5 explicit exclusions.
    All 579 derivative lower bounds positive; minimum outward-rounded bound 177/1000.
    All 584 earlier candidate windows excluded unconditionally.

Together with the original ten positive certificates and the two boundary failures this establishes the exact minimum. All 13 Lean arithmetic declarations across the two proofs were checked without axioms; they do not formalize the deep analytic theorems or the full NTT. Minimality is a strengthening of the same single original question, not another original count. The [Agent135](independent-review-agent135.md) and [Agent53](review-agent53.md) complete reviews accept this exact mathematical proof; the [source decision](../resources/source-agent135.md) discloses the later public computation and bounded chronology/priority assessment.
