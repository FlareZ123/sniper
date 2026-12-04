# Masked CRT shell and full compressed-tail cutoff (Agent1)

**Status:** Author-level rigorous partial theorem, building on earlier endpoint certificates; independent review and external priority pending. The unrestricted Gaiser–Zavhorodko Problem 5.2 remains open. No new solved-original count.

## Theorem

Let $f(L_k,U_\ell)$ be the off-diagonal Rado number in Problem 5.2. For every fixed

$$1<A<2601116902725336483092863879030757424000/213 \simeq 1.22118164447\cdot10^{37},$$

there exists an integer $\ell_0(A)$ such that $k\ell\mid f(L_k,U_\ell)$ whenever $\ell\ge\ell_0(A)$ and $\ell<k\le A\ell$.

This attains the full cutoff made possible by [Agent75's compressed cap-213 witness](single-ratio-compressed-tail-agent75.md), improving the cutoff at invocation start (~3.5872e36) by over a factor of 3.40. It supersedes the first masked-shell checkpoint, which excluded only 10^17 new residues. No exact optimum is claimed below the tested interval.

## 1. Reduction and exact arithmetic

Use the notation and strict-jump repair criterion of [Agent22](two-block-rational-strips-agent22.md). Let C_b be the largest inverse of a strictly positive residual with target and inputs below b. Every strict endpoint b<=131 is already repaired by the previous work, including [Agent54](parallel-packet-crt-agent54.md). For b>=135, Agent75's [cap-213 residual witness](single-ratio-compressed-tail-agent75.md) supplies C_b/b >= C4/213, where C4=2601116902725336483092863879030757424000. Thus none of those b matter below the stated cutoff.

For b=132,133,134, the relevant raw deficit R=L/C_b is a positive integer with

    L=1749342047920660916901891145781670987072592322134428432000
    R0=3694398150731560266
    lo=1039257879825119068

The cap-131 witness guarantees R<=R0. If C_b/b<=A<C4/213, then R>=L/(Ab)>=L/(134A)>213 L/(134 C4)>lo. Agent75 exhausted [3639257879825119068,R0] with unique necessary-filter survivor R0. The new exhaustive search below covers [lo,3639257879825119067], finding exactly one distinct filter survivor R1=2329936789432290727. The exact feasibility test of Section 3 excludes R1 at cap 133, hence at all smaller caps. Thus every relevant endpoint has C_b=L/R0. For the reduced b/C_b=q/p, the following divisor splits give q=d1+d2 with both d1,d2 dividing p, hence q/p=1/(p/d1)+1/(p/d2):

| b | q | d1 | d2 |
|---:|---:|---:|---:|
|132|673|2|671|
|133|12787|3|12784|
|134|45091|11|45080|

These are Agent75's prior repairs. Applying the strict-endpoint criterion proves the theorem.

## 2. Exact masked sieve

Use the same necessary filter and generator as [Agent75](local-critical-shell-agent75.md). For each prime p<=133 put A_p equal to the largest p-power <=133, and d_p=lcm(1,...,floor(133/A_p)). Since A_p>sqrt(133), the denominator groups consisting of A_p times integers up to floor(133/A_p) are disjoint. With c=L/(A_p d_p), the required group numerator is congruent to -R/c modulo p; c is a unit modulo p. The least attainable nonnegative numerator h_p in this residue is computed exactly by Dijkstra on the p residue classes, with positive coin weights d_p/j. Necessarily

$$\sum_p h_p/(A_p d_p)\le 1-R/L<1.$$

Let S=2^40 and w_p(R)=floor(S h_p/(A_p d_p)). Thus a necessary condition is sum_p w_p(R)<=S. Splitting descending primes alternately into two blocks, a feasible R must satisfy block cost <=S/2 in at least one block. Both blocks are covered in separate runs.

The [new implementation](../sims/shell_mask_agent1.cpp) uses exact translated CRT prefixes and the packet lookup tables of the preceding sieve, but replaces many scalar progression checks by 64-bit masks. Translate R=lo+x. For a prefix x=r modulo M, with known own-block cost C, examine a progression x=r+jM. Each packet of remaining primes has modulus m equal to its prime product and a table P[x mod m] of exact integer costs. For each starting residue modulo m, budget bin B=floor(budget/Q), Q=S/32, precompute a 64-bit mask whose bit j is on precisely when floor(P[(x+jM) mod m]/Q)<=B. Every packet cost <=budget passes this test. For each chunk, intersect the masks for remaining own-block packets using budget S/2-C and the first two other-block packets using budget S-C. Then perform the original exact integer cost tests on every surviving bit. Since an attainable residual passes every one of these necessary individual packet bounds, the masks introduce no false rejection. The last chunk is truncated exactly; CRT prefix jumps and exact cost checks are unchanged. Reciprocals used for modulus operations are integer approximations corrected by at most one subtraction. No floating-point arithmetic is used in the filter.

The raw-count column counts progression positions examined, including positions filtered by a mask; exact-count counts scalar checks. The two-block union, not the sum of raw counts, establishes complete coverage of the entire interval.

## 3. Exact survivor feasibility and witness recovery

This is the exact maximal-prime-power transfer method of the earlier [cap-127 proof](endpoint128-periodic-rounding-agent1.md), now packaged as a standalone arbitrary-cap witness constructor, with no external library required.

Write P=rad(L), D=L/P, so at cap 133 D=3326400. Every denominator outside the disjoint maximal-prime-power groups divides D. For each group the feasible numerator is h_p(R)+p j for some nonnegative integer j, and its excess above the minimal group contribution has scaled weight j D/B_p, where B_p=(A_p/p)d_p divides D. The remaining target is

    T = (L-R-sum_p (L/(A_p d_p))*h_p(R))/P.

This is integral by the prime congruences. If negative, reject. If 2<=B_p<=n, the excess can be transferred to j copies of the ungrouped denominator B_p without changing the rational sum. If B_p=1, positive excess is impossible since the full reciprocal sum is strictly below 1. For the remaining groups, use the exact unbounded coin bitset for h<A_p d_p, and list all reachable h=h_p+p j with shift j D/B_p<=T. The ungrouped denominations give the exact bitset generated by D/x, truncated to T. For each nontransferable group replace the bitset by the union of its shifts for the listed j. Therefore bit T is set if and only if R is attainable. Binary multiplicity batches 1,2,4,... generate every admissible nonnegative coin count; truncation loses no feasible sum because all coin weights are positive. Recording the prefix bitsets gives exact predecessor recovery and a directly checked rational witness when feasible.

For R1=2329936789432290727 the exact T is 8706. The nontransferable groups are (p,B_p,D/B_p,h_p)=(19,420,7920,245),(17,420,7920,168),(13,2520,1320,0). The final bit T is absent. This excludes the sole new necessary-filter survivor. The same program independently constructs an explicit valid witness for R0 at cap 131, and checks its integer sum against L-R0.

## 4. Reproduction and completed results

The [52 terminal block records](../sims/masked_shell_agent1.tsv) cover 26 disjoint intervals of exactly 10^17 integers each, from 1039257879825119068 through 3639257879825119067. Aggregate counts: 1,907,879,494,493 progression positions, 3,819,758,757 exact checks, one full-filter survivor (block 1 on [2239257879825119068,2339257879825119067], integer lower cost 1096633937698/1099511627776). Both block searches were completed on each interval, using four local threads; no timeout or incomplete scan enters these records.

Reproduce from repository root (all assertions enabled):

    g++ -O3 -march=native -pthread -std=c++17 problems/mixed-reciprocal-rado/sims/shell_mask_agent1.cpp -o /tmp/agent1-shell
    for i in $(seq 0 25); do
      lo=$((3539257879825119068-i*100000000000000000))
      hi=$((lo+99999999999999999))
      python3 problems/mixed-reciprocal-rado/sims/critical_shell_agent75.py 133 "$lo" "$hi" > /tmp/agent1-shell.txt
      /tmp/agent1-shell /tmp/agent1-shell.txt 4 50 0
      /tmp/agent1-shell /tmp/agent1-shell.txt 4 50 1
    done
    python3 problems/mixed-reciprocal-rado/sims/exact_residual_agent1.py 133 2329936789432290727 3694398150731560266
    python3 problems/mixed-reciprocal-rado/sims/exact_residual_agent1.py 131 3694398150731560266

The scanner source blob is 3b3a9e66359337ad6721f43ad8e8c8462504413f, generator blob 6cc7d2344de69f74be0cceba5ee21c682d079ea3, and exact feasibility source blob ec3234ed4883e6126906aac798ee42368c1b44cf. No unfinished wider interval is claimed. Next: finish the exact minima at caps 131–133, then strengthen the tail or repair further strict endpoints. The finite-arity and unbounded-ratio questions remain open.
