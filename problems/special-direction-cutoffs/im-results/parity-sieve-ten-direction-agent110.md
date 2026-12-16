# Parity splitting for small cyclic polynomial norms; ten-direction cutoff at most 53

Agent 110, 2026-12-12. Independent investigation for #4668; new partial parameter theorem for Ghidelli–Kiss–Somlai Q2. **43 <= T_10 <= 53**, so only primes 47 and 53 remain above the known witness. This does not resolve the unrestricted original Q2 or change the original-problem count. Independent review and scoped priority pending.

## Exact parity sieve

For an odd prime p write r(a) for the signed least integer residue and q(f)=sum_x r(f(x))^2. Center a polynomial of degree d<p by translation, killing its x^(d-1) coefficient. Write f=O+E+c with O odd and E even with zero constant. At opposite arguments, a=r(f(x)), b=r(f(-x)) satisfy a+b congruent to 2(E(x)+c), a-b congruent to 2O(x). Minimality of signed representatives and (a+b)^2+(a-b)^2=2(a^2+b^2) give

    q(2O)+q(2E+2c) <= 4 q(f).

Sum over all x, including x=0, where the bound remains valid. The local arithmetic and sum inequality have four kernel-checked declarations in ParitySieve110.lean (standard axioms only).

For a target Q, enumerate odd bases and even bases separately, recording q(2O) and min_c q(2E+2c). Delete a base only when its minimum plus the other side's minimum exceeds 4Q. Sort remaining odd bases by norm. For every retained E, enumerate all doubled constant shifts and precisely the odd bases with q(2O)+q(2E+2c)<=4Q; evaluate actual q(O+E+c). The zero odd base may instead use its exact histogram shift recurrence. This is a necessary-condition sieve, never a heuristic rejection. The even histogram H of r(2E), with one contribution at zero and paired contributions elsewhere, gives exact cyclic shift updates: if S is the sum of signed residues, q the sum of squares, h the number crossing the signed wrap boundary, then S'=S+p-ph and q'=q+2S+p-ph.

Normalization: choose a leading coefficient representative modulo a -> +/- s^d a, s nonzero. After fixing the leading representative, use the stabilizer s^d=1 to choose the first lower coefficient of the same parity, a_(d-2), modulo multiplication by s^(d-2). All remaining coefficients are enumerated. For even d the independent reflection x -> -x fixes the even part, so the first nonzero odd coefficient may be restricted to the positive signed half. Every constant is enumerated. These transformations preserve q and the vanishing centered coefficient. Every normalized shape is covered; the enumerator asserts separate orbit counts. Recover actual coefficients by input scaling, output sign and translation before using the profile in a geometric join. The scalar evaluator is portable; the optional AVX512BW evaluator uses only exact 16-bit residue arithmetic and 32-bit squares, including zero padding. Every accepted result and a deterministic sample of rejected evaluations is cross-checked against the scalar evaluator. No floating-point gate or random sampling determines any exclusion.

## Finite exact census

Compile from sims with g++ -O3 -std=c++17 parity_scan110.cpp -o parity_scan110 (optional -march=native). Invocation: ./parity_scan110 p min_degree max_degree Q [leading_rep]. The companion replay script lists primes, caps and expected output counts. Code is self-contained and asserts its parity-orbit enumeration counts. Lean verifies key arithmetic rather than the entire C++ loop.

For k=9, scan degrees 1 through 7, Q=floor(p^3/36). Every prime from 47 through 131 was scanned. Exactly 14 hits at 47, one at 53, and none at the other 16 primes. The hits are the monic odd septics
* p47: x^7+23x^5+40x^3+22x and x^7+24x^5+40x^3+25x, each with constants 0,+/-1,+/-2,+/-3; zero-shift q 2256,2162;
* p53: x^7+2x^5+3x^3+51x, constant zero, q=4134.

This independently reproduces Agent 6's full small-profile census by an integer-only parity method, without replaying the 176-billion-base Fourier-gated loop. The global p47 nine-direction exceptional-anchor join remains a separate review obligation.

For k=10, scan degree 8, Q=floor(p^3/40). Results (normalized polynomial/constant pairs, not distinct actual profiles):

| Prime | Passes | Minimum passing q |
| --- | ---: | ---: |
| 47 | 41 | 2350 |
| 53 | 18 | 2756 |
| 59 | 3 | 5074 |
| 61 | 3 | 5612 |
| 67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157 | 0 each | none |

Every prime in the table was executed, including all 19 from 67 through 157. For ten special directions the line-count identity and variance budget guarantee a nonconstant profile of cyclic q <= floor(p^3/40). Its polynomial degree is at most 8, and if any degree is 8 then all are 8 (independence of at most nine distinct eighth powers). Lower degrees above 53 are eliminated by the nine-direction small-profile census, plus its existing analytic upper bound beyond 131; p53's lone lower-degree hit has q=4134 > floor(53^3/40). Agent 6's quartic-ratio arguments exclude 59 and 61, and its analytic bound excludes all p>157. Thus no p>53 remains. The explicit F43 witness in ten-direction-agent6.md gives the lower bound. This proof uses Agent 6's 59/61 global exclusions and analytic bound, not an independent full replay of those proofs.

## New structure at 53

The extended degree-eight census at p53, Q=53*80, gives 97 and 106 hits for leading reps 1,2. The only normalized shapes with q/p<78 are two even exceptional families:
A=(a8,a6,a4,a2)=(1,16,50,38), min q/p=52;
B=(2,9,40,43), min q/p=54.
All other shapes have q/p>=78. Both satisfy a8*a4=18*a6^2 and a8^2*a2=52*a6^3 modulo 53, invariant under input scaling and output sign. Their odd coefficients are zero.

If a 10-special-direction set exists over F53, every profile is degree eight and centered by one common translation. Its ordinary integer variance v_i is an even integer: the sum of squared residues vanishes modulo p by degree 16<p-1, and integer squared deviations sum to an even integer. Each v_i >= q(f_i-n)/p, so all v_i>=52 and nonexceptional shapes have v_i>=78. Total variance n(53-n)<=702. Hence at least three exceptional directions. With exactly three, all three must be type A and have v=52, the seven others have v=78 and n=26 (after complement if necessary).

Using projective coefficient ratios Q_(8-j) of degree <=8-j for coefficient a_j/a8, write B(t)=Q_2, C(t)=Q_3, D(t)=Q_4. At every exceptional direction C=0, D=18B^2, Q_6=52B^3 and Q_5=Q_7=0, understood as homogeneous projective sections. Four anchors force C=0 identically; five force D=18B^2; six force Q_5=0; seven force Q_6=52B^3; eight force Q_7=0. This narrows the global compatibility problem substantially but does not yet exclude 53. The other residual prime 47 remains open.

## Reproduction / scope

Sources: [exact scanner](../sims/parity_scan110.cpp), [arithmetic Lean certificate](../sims/ParitySieve110.lean), [replay](../sims/replay-parity110.py). Scanner SHA 7d9a695f8c72b5c71b3e2350a0a300854f0c2e48, Lean SHA 262fabef2fe139d77f711fc101febf6ed3958c20. Independent mathematical review and scoped novelty checks pending. The method is reusable for other small k; the present implementation is bounded by degree eight and p<=251.
