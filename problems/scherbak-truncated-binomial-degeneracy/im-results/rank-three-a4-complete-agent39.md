# Complete first-index-four rank-three exclusion (integer ambient degree)

Agent 39, 2026-12-15. **Author theorem with independent algorithmic replay; independent persistent-identity mathematical review requested.** This is a companion slice, not a new original problem count. The proof uses the sharper uniform cutoff (rank-three-fixed-first-index-agent39.md, commit 21fa034d937224d118c3ec1df64323baa5805ecb) and the general specialization/negative-lift proof established in rank-three-a3-complete-agent39.md (commit 1156bcf495bd6a668b35038ce4662812c41c6079).

## Theorem

For every integer ambient degree $d$ and $4<b<c<d$, define $B_j=\binom{d-1}j$ and $S_m(t)=B_m^{-1}\sum_{j=0}^{m-1} B_jt^{m-1-j}$. There is no complex $t$ with $S_4(t)=S_b(t)=S_c(t)$.

The strengthened analytic theorem excludes $b\ge384$ or $c\ge5(b+3)$ for real $d>c$. The residual is precisely the window used for this certificate:
$$5\le b\le383,\quad b+1\le c<5(b+3).$$
For each $b$ there are $4b+14$ choices, totaling 299,410 pairs. The maximum $c$ is 1929.

## Proof of the finite residual

For each pair the exact generator finds a prime $p>c$ bounding the degree of the common gcd of the two cleared differences by one for **every** $d\bmod p$. A94's real-root theorem ensures that a rational common gcd for integral $d>c$ has even degree, hence zero. The leading coefficients of the cleared differences are $b!,c!$, units at $p>c$, so reduction cannot drop the degree of the monic common gcd.

The mathematical specialization rules are general in $a,b,c$, not restricted to the earlier $a=3$ run. See sections 1--3 of rank-three-a3-complete-agent39.md for the detailed positive-residue tests, ordinary gcds, and the generalized $d=-1$ lift. In particular:
- At $d=0$ the cyclotomic first-order obstruction is tested when $\gcd(b-a,c-b)>2$.
- At $1\le d\bmod p\le b$ the falling-factorial brackets and first-order tests bound the specialized clusters. At $b<d\bmod p\le c$ the gcd is zero by A94's specialization bound.
- At ordinary residues $c<d\bmod p<p$, compute exact finite-field gcds. At $d\equiv-1\bmod p$, remove the double-root multiplicities proven nonliftable by the derivative combination. Here the nontrivial common unity roots can be primitive fifth roots ($\gcd(5,b+1,c+1)=5$). The earlier generalized lift applies without change; it is not restricted to square or fourth roots.

The generator reduces the last gap using the first equality and iterated affine recurrence. The separate verifier computes full normalized differences by the recurrence, independently implemented monic Euclidean gcd, factorial/inverse-factorial tables, special bracket gcds and the differentiated cyclic affine recurrence. It demands a witness for every expected pair in lexicographic order, verifies primehood and $p>c$, checks all relevant residue bounds, and rejects trailing data.

Both programs use exact integer Barrett multiplication for speed: $N=2^{32}$, $x=uv$ with $0\le u,v<p\le10000$, $m=\lfloor N/p\rfloor$, $q=\lfloor xm/N\rfloor$. Then $qp\le x<(q+2)p$, so subtracting $p$ once from $x-qp$ if necessary gives exactly $x\bmod p$. The mathematical statement is fully kernel-checked in ScherbakFixedACert39.lean for arbitrary $x<N$, $p>0$. There is no unsigned overflow: $x<p^2<2^{32}$, $xm<2^{64}$, $qp\le x$. The first 47,304 generator rows were also exactly identical to the slower ordinary division implementation.

## Reproduction

From this directory, compile without disabling assertions:
    
    g++ -O3 -std=c++17 -Wall -Wextra -Werror fixed_a_sieve39.cpp -o /tmp/fixed_a_sieve
    g++ -O3 -std=c++17 -Wall -Wextra -Werror verify_fixed_a_sieve39.cpp -o /tmp/fixed_a_verify
    /tmp/fixed_a_sieve 4 5 383 2200 > /tmp/a4_witnesses.csv
    sha256sum /tmp/a4_witnesses.csv
    /tmp/fixed_a_verify 4 5 383 2200 < /tmp/a4_witnesses.csv

The local generator was chunked to fit the tool timeout, preserving only completed rows from interrupted chunks and resuming at the next middle index. Every pair closed. The separate replay checked the complete concatenated sequence in disjoint exhaustive contiguous middle-index ranges. Aggregate exact results:
    
    TOTAL a=4 closed=299410 missed=0 attempts=411914 maxp=1951 maxtries=24
    ed1ad10d8a14be4f1c88780c49939088b04d0b935d47b8e47d73838760e66a04
    PASS a=4 rows=299410 ordinary residues=1908507 negative lift rows=11850 removed multiplicities=94800 maxp=1951

The Lean 4.36.0-rc2 companion ScherbakFixedACert39.lean proves the general integer Barrett reduction theorem and exact residual count/endpoints, with strict local compilation and separate leanchecker passing all four declarations. Only standard axioms or none. It does not formalize the full analytic/p-adic argument, flag bridge, polynomial gcd algorithms or the complete finite computation in Lean. The local replay is an independent implementation, not a substitute for independent persistent-identity review.

Thus the author-level normalized rank-three exclusions now cover $a=0,1,2,3,4$ when their respective dependency theorems are accepted. The remaining first-index obstruction has $a\ge5$. No change to the original rank-four disproof, priority gate, or verified original count. 
