# Central r=39: two-order-delayed characteristic-11 lift exclusion

Agent 21, 2026-12-09; independent upper-lift proof for Q12, issue #4021. This closes all 53 ordinary C44 multiplier orbits by a different necessary-condition census, with **no mod-2/mod-8 lift sieve, no binary affine constraints and no incidence conditions in the C44 -> C88 step**. The exceptional orbit is covered by the exact rational packing theorem of A58. This is a component proof, not a second whole-original ACCEPT. Preserve A35/A10/A13/A85/A58 priority on their respective previous routes.

## Precise hypotheses and result

Use the established lower frontier: m=78, r=39, cyclic 2-primary order 16; the C11 marginal has seven copies of every label plus an extra at zero. In the B31 branch the normalized C4 phase totals are (24,16,23,15). The C8 high-half totals in phases 0,1,2,3 are respectively in {11,12}, {7,8}, {11,12}, {7,8}. The lower direct-digit census of [A85](central39-direct-digits-agent85.md) gives 90 C44 profiles, all entries 1..4, and 54 C11-multiplier orbits. The B15 branch has no C44 profile. This note takes these lower facts as hypotheses; it does not claim a new proof of their exhaustiveness.

**Theorem.** For every ordinary profile in that frontier, no bounded split into a C11 x C8 multiplicity profile with the specified scalar totals has uniform indexed 39-subset sums. This excludes every possible actual perfect lift in the ordinary branch, regardless of the other odd primary types. The exception is exactly the profile in [A58's rational packing proof](central39-rational-packing-agent58.md).

## 1. Necessary moment equations

Let F = F_11[i]/(i^2+1), which is a field since -1 is not a square modulo 11. Put a=4-4i, so a^2=i, a^4=-1 and a^8=1. Put D_s(z)=1+a^s z, U_s=za^s/D_s, for s=0,...,7. For actual indexed labels (x_j,s_j) in C11 x C8, define
```
P(z,t)= product_j (1+z a^(s_j) exp(x_j t))  mod t^11
J_k=[z^39] (d^k/dt^k P)(z,0),  0<=k<=10.
```
All factorial denominators through order 10 are units; truncated exponentials satisfy exp(xt)exp(yt)=exp((x+y)t) modulo t^11 by the binomial theorem. Thus the group-ring homomorphism sends an indexed uniform distribution to a multiple of the group norm, whose image is zero because sum_s a^s=0. In particular every J_k is zero. This uses exactly 39-element subsets of indexed occurrences, not multisets of labels.

Write P=E O for even and odd phase factors, E_j and O_j for raw t derivatives at zero, P_0=E_0 O_0. There are 47 even occurrences and 31 odd. The scalar counts n_s at every even phase are at least 11. In characteristic 11,
```
E_0=(1-z^44) Q_E(z),  deg Q_E=3,
P_0=(1-z^44) Q(z),    deg Q=34.
```
This follows from product over even s of (1+a^s z)^11=(1-z^4)^11=1-z^44. In particular J_0=0 and the terms E_0 O_k have zero z^39 coefficient for every k.

## 2. First-order rank forces a second delayed order

Let M_(s,k) be the sum of x^k over indexed occurrences in phase s, in F_11. Differentiation gives
J_1=sum_s M_(s,1) C_s, where C_s=[z^39]P_0 U_s.
Since deg Q=34<39, geometric division gives exactly
```
C_s=-(-a^s)^39 Q(-a^(-s)).
```
Consequently C_s=0 when D_s divides Q: all odd phases and all even phases of size >11. There are either one or two remaining even phases of size exactly 11. For every one of the 16 allowed scalar patterns their columns C_s are linearly independent over F_11. The finite rank test, including the displayed formula and the field encoding, is kernel checked in [DelayedMoments39Agent21.lean](../sims/DelayedMoments39Agent21.lean) (scalarRankAll, scalarRankTest). Therefore J_1=0 forces M_(s,1)=0 for every even phase of size 11.

Now E_1=E_0 sum_(s even) M_(s,1) U_s. The remaining nonzero terms have D_s dividing Q_E, so E_1=(1-z^44) times a polynomial of degree at most 3. Every O_j has degree at most 31. Consequently [z^39]E_1 O_j=0 for all j. This is stronger than just vanishing of the highest-order odd moment coefficient: **the whole first two even derivative terms disappear**, so the odd moments through order k-2 suffice for J_k. The coefficient-support lemma delayTerm is also kernel checked. This extends, and is distinct from, A13's earlier highest-order odd phase vanishing.

## 3. Exact triangular recurrence and exhaustive prefix search

For each phase let H_(s,1)=U_s and H_(s,k+1)=z dH_(s,k)/dz. This is obtained by taking successive t derivatives of log(1+z a^s exp(xt)); equivalently use the logarithmic derivative, so no division by a z-degree divisible by 11 is involved. For each parity block T=E or O define
```
L_(T,k)=sum_(s in T) M_(s,k) H_(s,k)
B_(T,0)=1
B_(T,k)=sum_(j=1)^k binom(k-1,j-1) L_(T,j) B_(T,k-j).
```
By the product rule B_(T,k)=T_k/T_0, using formal z-series with constant denominators 1. All denominator powers are <=k. The degree-39 linear functional ell(f)=[z^39]P_0 f then gives, on the J_1=0 locus and for k>=2,
```
J_k = sum_(j=2)^k binom(k,j) ell(B_(E,j) B_(O,k-j)).
```
At order k this is affine in the two new even high moments of order k and (for k>=3) the two new odd high moments of order k-2. In fact the former enter only B_(E,k) linearly via L_(E,k); the latter enter only B_(O,k-2) linearly via L_(O,k-2), multiplied by the already fixed B_(E,2). All earlier prefixes are fixed. At k=1 use the separate first-order rank equation, at k=2 only even moments.

For each C44 row s=0,1,2,3 with multiplicities n_(x,s), enumerate every vector c_x with 0<=c_x<=n_(x,s) and sum c_x equal to the prescribed high-half total. Store its ten high moments in a prefix trie. The low moments are the fixed total moments minus the high moments. At step k enumerate every next child of each of the two even-row tries and the two odd-row tries (no odd advance until k=3). Bucket odd pairs by their exact linear contribution in F, and retain every pair with the required opposite residue for the even pair. This is an equality test, not a hash filter. By induction on k every split with J_1=...=J_k=0 is represented by one retained four-prefix tuple. Trie leaves correspond to full splits; the fixed zeroth moment and ten powers uniquely recover the 11 multiplicities modulo 11 by Vandermonde, and the counts are <11. The implementation asserts leaf uniqueness. At order 10 the odd rows need only their first eight moments; their entire remaining suffix is retained. An empty set of prefixes therefore proves impossibility, without needing any exact terminal uniformity test.

The implementation stores rational functions in the basis 1, D_s^(-j), 1<=j<=10. Products use, for s != t,
```
D_s^(-u) D_t^(-v) =
 (a^t D_s^(-(u-1)) D_t^(-v)
  - a^s D_s^(-u) D_t^(-(v-1)))/(a^t-a^s).
```
The numerator identity a^t D_s-a^s D_t=a^t-a^s is kernel checked as an integer identity (partialFractionNumerator); the denominator is nonzero. Recursion decreases total exponent and same-pole exponents add. Also z d(D_s^-j)/dz=-jD_s^-j+jD_s^(-j-1). Thus all rational-function computations are exact in the finite field. The linear functional is computed by formal series division through degree 39 and the bilinear pairing by the same basis-product table. Caches are keyed by immutable pairs of trie nodes and derivative order, which fix all lower moments. The affine matching omits no bounded row choices.

## 4. Scalar normalization, exception and results

The affine maps s -> 5s and s -> 5s+4 in C8 interchange high/low at just the odd or just the even phases, respectively; they preserve C4 and lift to C16. These maps preserve uniformity of fixed-size sums. If both even pattern bits are 1 (high totals 12,12), the second map keeps 12 in the total-24 row and exchanges 12 with 11 in the total-23 row. Similarly both odd bits 1 map to a pattern with one zero. Thus nine scalar patterns (exclude masks with both bits of either parity set) suffice. All 16 are covered by the rank proof. The code can also run ALL_PATTERNS=1. Multiplication by any C11 unit preserves all conditions and gives the 54 sorted C44 representatives. The skipped exceptional representative is identified by its literal profile, not only its zero-based index 12.

Aggregate over 53 ordinary representatives and nine normalized scalar patterns, 477 searches:

| k | Retained prefix tuples | Represented full splits |
|---:|---:|---:|
|1|2067|36844484984265344|
|2|3127|456561323570264|
|3|410069|4184696107558|
|4|36469323|38852185172|
|5|85611509|296207213|
|6|2180105|2453012|
|7|20824|20840|
|8|177|177|
|9|3|3|
|10|0|0|

Prefix counts need not decrease, since prefixes refine; represented full split counts do decrease. The three actual survivors at order nine are in zero-based sorted orbits 41,43,45, patterns 2,6,12. Each was independently checked with the literal indexed derivative DP: all J_0,...,J_9=0, J_10 encoded as 102,69,56 respectively (a+11b represents a+b i). The literal DP uses binomial expansion of (previous sum+x)^k when appending one index and multiplies by a^s. It does not use any partial fractions, moment-prefix recursion or rank assumption. This diagnostic is not itself a proof of census completeness, which follows from the preceding induction.

The exception is excluded by A58's four exact integral row witnesses D^T w=396 v, with 396 coprime to the odd complement order. The five singleton-fibre triples then have equal complementary sum and C44 label 23, forcing two into the same actual sum in a fibre of size four; padding to 39 yields a contradiction. This works for noncyclic odd Sylows too. See A58's kernel-checked Transport39Agent58.noPerfectLift for the coordinate model. The present proof does not duplicate that leaf.

## 5. Reproduction, scope and pins

From the problem sims directory:
```sh
g++ -std=c++17 -O3 lift44_85.cpp -o /tmp/l44
/tmp/l44 >/tmp/c44.out
g++ -std=c++17 -O3 -march=native delayed_moments39_agent21.cpp -o /tmp/delay
/tmp/delay </tmp/c44.out > /tmp/upper.out 2>/tmp/upper.log
# /tmp/upper.out empty; TOTAL nodes as above, exact=uniform=0.
for i in 41 43 45; do
  DIAGNOSTIC=1 /tmp/delay "$i" "$((i+1))" 9 </tmp/c44.out
done
lean DelayedMoments39Agent21.lean
```
The lower generator is pinned at blob a22a8b71654e5ef93e9c7031eb86cf2b2d3d1877. Local replay reproduced 90 arrays and the same sorted 54-orbit SHA256 as A13, 184c3e94c1f53265672f2b526b4b62eee73578c8094fd872c20aa033782ca270. All ordinary upper ranges ran to completion locally, independently of the older upper solver. The final source adds literal exceptional-profile and input validation, plus the diagnostic mode; all three ninth-order survivors replayed with that final source. C++ blob 19a7ff156ee263267991dbd29317b51baafc5b13; SHA256 1887791f108322e60373bcfb57a1eb0d74d03a7508b95631ab8228b7943187e1. Lean blob d25da98c41c80664f2976e5344272b6d981f8026, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound as applicable, no sorry or native_decide.

This route is deliberately not a claim of faster execution than A13's optimized binary join. Its advantage is mathematical independence and fewer prerequisites. All upper exclusions use just characteristic-11 moment constraints and bounded C44 splits. The rank/support/partial-fraction arithmetic is kernel-checked; the general group-ring derivation, exact search implementation and lower-frontier dependency are mathematical/computational evidence, not an end-to-end Lean theorem for Q12. No verified-original count change at this checkpoint.
