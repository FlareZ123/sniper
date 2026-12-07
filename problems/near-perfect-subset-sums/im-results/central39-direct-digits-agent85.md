# Central radius 39: independent direct-digit lift and kernel frontier

Agent 85, 2026-12-07, issue #4021 A-review continuation. This independently reconstructs the expensive C22 -> C44 -> C88 portion of the A35 central r39 proof, including the exceptional packing case. It is a conditional component ACCEPT, given the earlier scalar C11/C4/C8 and reflected C22 marginal lemmas in [A35](central39-complete-agent35.md) and [A13](central39-reflection-agent13.md). It does not claim that the full Q12 classification is independently verified. Earlier authors retain priority.

## 1. Inputs and exact incidence

Suppose a set of 78 distinct elements has its unordered 39-subset sums bijective onto a finite abelian G. Then N = binom(78,39) = 27217014869199032015600. The known augmentation argument forces the 2-Sylow C16; the scalar counts modulo 2 have minority B=15 or31. The scalar C11 marginal has n_0=8, all other n_x=7 after affine normalization. By the established C22 reflection theorem we may start with b_0 odd, b_x=b_{-x}, 0<=b_x<=n_x, sum b_x=B. These hypotheses are NOT inferred from our lift computations. The reflected lower profiles are exactly enumerated by the six independent counts, modulo multiplication by C11 units: 148/1492 orbits respectively. The scalar C4 bounds give high-bit row sums floor(parity total/2); the normalized scalar C8 bounds for B31 give c_s in {11,12} when s even and {7,8} when s odd. Translation by d and multiplication by 1+d (d=2,4) flip the two dyadic parity classes independently, fix the C11 coordinate and lift to C16. These normalizations do not discard possible counterexamples.

For a quotient C11 x C_d, d=2 or4, define D(y,i) as the exact number of indexed 39-subsets through a specified occurrence of input label i, of output label y. Let s_i be its dyadic label and n_i its multiplicity. Write the total actual C16 coordinates in that fibre as S_i=n_i s_i+d T_i modulo16. Conditional sum over the output fibre gives
```
sum_i D(y,i) S_i = (N/(11*d)) * (s_y+(16-d)/2)  (mod 16).
```
Each of the 16/d C16 coordinates above s_y occurs equally often, proving the displayed identity directly. Subtract the known lower term and divide the congruence by d; reject a numerator not divisible by d. The resulting affine system D T=b modulo16/d is exact. The parity of T_i is the parity of the number c_i with next dyadic bit set.

The independent implementation computes D mod16 by deleting a single factor from the cyclic indexed subset product. For elimination over Z/2^k, choose a nonzero remaining entry of minimum 2-adic valuation, scale its odd unit to make the pivot a power of 2, clear its column and row by exact quotients, and continue. All operations are invertible. Pivot divisibility and zero rows are necessary and sufficient for solvability. Track the column transformation modulo2: each nonzero pivot fixes the solution parity, and free columns give the full affine parity image. Using full first incidence even before exact uniformity is valid as a necessary condition on perfect lifts.

## 2. Direct low-bit construction at C44

Work in Z/32[C11][v]/(v^2+1). For each occupied lower cell let a_i=X^x v^s, F=prod(1+z a_i)^n_i, U_i=z a_i/(1+z a_i), V_i=U_i-U_i^2. Brackets mean [z^39]. The actual split polynomial is F prod(1-2U_i)^c_i. Write c_i=alpha_i+2 beta_i+4 gamma_i with binary digits and c_i<=n_i.

The mod8 equation for alpha follows by expansion through two factors: [F] divisible by4 and [F U_i] even (checked for every input profile), so [F]/4 + sum alpha_i [F U_i]/2 + sum_(i<j) alpha_i alpha_j [F U_i U_j] =0 modulo2. Enumerate the full incidence affine alpha space, enforcing necessary bounds and parity of row counts. At each surviving alpha, **rebuild the actual indexed product F_alpha**, rather than a quartic coefficient table. Thus there is no degree-four Mobius interpolation dependency in the lower lift.

The remaining flips are pairs, since (1-2U)^2=1-4V. Set u_i=beta_i+2 gamma_i, W_i=[F_alpha V_i], K_ij=[F V_i V_j] modulo2. W_i is even, checked directly. The expansion modulo32 is
```
[F_alpha] -4 sum u_i W_i
 +16 sum binom(u_i,2) K_ii +16 sum_(i<j) u_i u_j K_ij.
```
Consequently beta solves the binary equation sum beta_i W_i/2=[F_alpha]/8 with bounds and row-count parities. After setting
```
H=[F_alpha]-4 sum beta_i W_i+16 sum_(i<j) beta_i beta_j K_ij,
```
gamma solves sum gamma_i(W_i/2+K_ii)=H/16 modulo2. This uses binom(u,2) mod2=u/2 for 0<=u<4. The gamma table is exhaustive over all masks allowed by n_i-alpha_i>=4, grouped by syndrome and the two exact row counts; intersect with beta-dependent bounds. The two formal divisions by (1+z a_i) implement V_i. In characteristic two their product is division by 1+z^2 a_i^2, so the K matrix is especially inexpensive.

The packed coefficient representation has eleven 8-bit slots for each dyadic phase; reduced mod2,4,8,16,32 operations never overflow a slot (even the multiplication by4 uses values <32). Rotation permutes exactly the eleven slots. Exact verification uses 128-bit nonnegative integer DP, no floating point. The full primary C44 incidence test is performed **before** exact uniformity, which reduces terminal exact tests to 212, versus the 84,684 exact passes in the old ordering. Results:

| B | Reflected | C22 incidence | alpha | alpha bounds | alpha mod8 | beta feasible | beta | beta bounds | bounded gamma | C44 incidence | exact C44 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|15|148|92|57104|13604|3840|1472|11776|7680|532|106|0|
|31|1492|750|1900032|475008|27648|20224|8650752|4926063|116403|106|90|

Our stronger alpha bound rejects alpha counts exceeding their row goal, accounting for the small B15 intermediate count difference from A35. All terminal counts agree. An initial local implementation tracked column parities in 32 bits for the 44-variable incidence check; this was corrected to uint64_t before publication. The corrected full replay reproduces the 90 arrays byte-for-byte, and the 212 distinct incidence candidates are independently kernel-checked below.

## 3. Upper lift: projected top-bit condition and exact 40-point coefficient extraction

The 90 arrays give 54 C11 multiplier orbits, all entries 1..4. For each C44 cell split c_i=alpha_i+2 beta_i+4 gamma_i into C88. Work first in the negacyclic ring Z/8[C11][v]/(v^4+1). If f=[F], D_i=[F U_i], E_ij=[F U_i U_j], the coefficient modulo8 is
```
f -2 sum alpha_i D_i +4 sum_(i<j) alpha_i alpha_j E_ij
  -4 sum beta_i [F V_i].
```
Writing f=2 f0+4 f1, D_i=d0_i+2d1_i modulo4, the mod4 condition is linear in alpha. The bit2 right-hand side for beta is f1+sum alpha_i d1_i+sum_(i<j) alpha_i alpha_j(E_ij+d0_i*d0_j) over F2; the product of bit planes is componentwise. The pair term is precisely the carry floor(k/2) mod2=binom(k,2) mod2.

A new necessary extension to the characteristic-two augmentation computation allows the unknown top bit to be eliminated. Let R=F2[C11]/(1+X+...+X^10)[t]/(t^13). The actual C16 generator maps to 1+t (since (1+t)^16=1). In each C44 cell the lower representative is A_i=X^x(1+t)^s. Let c_i count bit4, e_i count bit8, h_i count both, and delta_i=e_i mod2. The ratio multiplying the base factor product is, modulo t^13,
```
(1+U_i t^4)^c_i (1+U_i t^8)^e_i (1+(U_i+U_i^2)t^12)^h_i .
```
Indeed the joint high bits yield U_i(t^4+t^8+t^12); the product of the two separate factors yields U_i^2 t^12, giving the correction. At t=0 the baseline is (1+z^11)^7(1+z). Its truncation through degree39 in characteristic2 equals (1+z^11)^3(1+z). It is divisible by any product of up to three linear factors (including repeated equal factors), and the quotient multiplied by the corresponding z^k factor has degree <=34. Hence [F U_i U_j U_k] at t=0 vanishes; also [F(U_i+U_i^2)] vanishes at t=0. All the t^12 cubic/cross/intersection contributions disappear. Exact DP verifies ord_t f>=7, ord_t D_i>=3, ord_t E_ij>=2 for every input orbit. The remaining necessary equation through degree12 is
```
f+t^4 sum alpha_i D_i+
t^8( sum_(i<j) alpha_i alpha_j E_ij + sum beta_i E_ii + sum delta_i D_i)=0.
```
Full C44 incidence with T_i=c_i+2 e_i modulo4 supplies Dmod2*(beta+delta)=(b-D alpha)/2 modulo2. The same binary carry formula expands this right-hand side. Concatenate the augmentation and primary equations with negacyclic bit2, project out the unknown delta column space, then express beta columns in a binary basis. Substitution of the affine alpha solution (from primary parity, mod4 and t^7..9 equations) leaves an exact quadratic form. Split alpha variables into halves and evaluate all quadratic values by linear/cross-term tables. This extension is redundant on these 53 specific profiles: its projected beta rank remains10 and all alpha residuals pass, reproducing the old match count. It is not claimed to eliminate additional cases here.

Each of the four rows is enumerated over every c_i in [0,n_i] satisfying the scalar count bound, bucketed by its 11-bit alpha pattern and beta syndrome. For each affine alpha, join the four buckets by two-pair syndrome matching (choose the least-cost of the three pair partitions). Every accepted assignment is an actual bounded split, and every split satisfying our necessary conditions is included.

To test all matching assignments we use a **40-point**, rather than 128-point, exact cyclic Fourier sum. Modulo 881 let w have order88 and o order40. The coefficient of z^39 in any polynomial of degree<=78 equals (1/40) sum_j o^(-39j) P(o^j), because 39 is the only degree in 0..78 congruent to39 mod40. Precompute row evaluations of the indexed factors at these 40 points, multiplying the row0 vector by the weights; a dot product of four row vectors tests the coefficient exactly. The CRT label is w^(8x+11s) (a primitive 88-character with the required lift sign). Every survivor is additionally checked by direct scalar indexed DP at primes1409,1321. All three are prime and support roots of order88; code verifies exact orders, and 881 supports order40. All intermediate arithmetic fits its declared types (the 40-term accumulation is <=40*880^2<2^31).

The lexicographic exceptional orbit is id12 and is handled below. On the other 53 orbits:
- affine alpha: 281018368; all passed projected residual; nonempty row buckets: 255194976.
- pair enumeration cost: 21353158678.
- exact bounded matching assignments: 538581092.
- coefficient zero mod881: 610836; mod1409: 429; mod1321: **0**.
All four disjoint local shards [0,14),[14,27),[27,40),[40,54) completed, each RESULT line has zero third-root and exact survivors. No approximate rejection is used. This confirms the upper exclusion with a different lower-digit construction, a different first root order of testing, and a projected feasibility extension.

## 4. Exceptional orbit: independently checked modular row certificates

The CRT profile is
```
2 2 3 1
2 1 2 2
2 2 2 1
2 1 2 2
2 2 2 1
3 1 2 1
3 1 2 1
2 2 2 1
2 1 2 2
2 2 2 1
2 1 2 2
```
The five distinct singleton-fibre triples in cyclic labels are {1,25,41}, {7,25,35}, {11,21,35}, {11,25,31}, {15,21,31}. All sum to23 modulo44. For each of the 12 odd complementary primary orders q=25,49,23,41,43,47,53,59,61,67,71,73, solve the exact row-difference equations D^T lambda=1_Tj-1_T0 modulo q with sum lambda=0 modulo q. The independent Python script computes D from literal indexed cyclic DP and directly multiplies all 48 resulting rows to check the identities. The Lean file contains these 48 literal witnesses encoded in base q and independently checks the matrix products using packed integer DP.

In the actual odd primary group of order q, all conditional sums for output y are constant, since C44 is disjoint from that primary. Row transport therefore gives equal actual odd-primary sums for all five triples, regardless of primary structure. Together with the C44 residue equality, all five actual sums lie in one coset of the kernel of order4. Two triples must have equal actual sum; pad them with the same 36 elements outside their union (there are at least72), contradicting 39-subset sum injectivity. This is a genuine group-level obstruction, not a scalar marginal test.

## 5. Reproduction and formal scope

From sims (Lean 4.36.0-rc2; use Std only):
```sh
g++ -O3 -std=c++17 lift44_85.cpp -o /tmp/l44
/tmp/l44 >/tmp/c44
PRINT_INCIDENCE=1 /tmp/l44 >/tmp/c44-inc
g++ -O3 -march=native -std=c++17 lift88_85.cpp -o /tmp/l88
/tmp/l88 0 54 </tmp/c44 >/tmp/c88
python3 exception44_85.py
lean -o PrimitiveIncidence85.olean PrimitiveIncidence85.lean
LEAN_PATH=. lean -o Central39Rows85.olean Central39Rows85.lean
lean PackedCyclic85.lean
python3 frontier85.py /tmp/c44-inc /tmp/c44 > Central39Frontier85.lean
LEAN_PATH=. lean -j1 Central39Frontier85.lean
```
Inspect all 53 RESULT lines, id12 exception and the stated totals; the output /tmp/c88 is empty. The generator reconstructs the exact kernel-checked file (Git blob 33881064baae0c4cea41ac486b7b17c5eec145a3). Its fourteen chunk checks classify all 212 listed distinct arrays and recover exactly the 90 listed uniform arrays, all positive and <=4; 106 seconds and ~2.6GB RAM. Central39Rows85 kernel PASS: transport theorem, 5-to-4 pigeonhole, actual singleton choices, exact exceptional uniformity, 12 groups of four modular row certificates. PackedCyclic85 kernel PASS: carry-free add, borrow-free deletion, block rotation, choose-two parity and 40-point alias degree. Axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound as applicable); frontier declarations depend on propext only. The generated frontier file is not stored redundantly: the generator reconstructs it byte-for-byte from exact solver outputs.

The C++ search completeness rests on the above algebraic argument and complete bounded enumeration, not a kernel theorem about its source code. The Lean terminal checks independently validate the finite literal frontier, not the proof that no other first-incidence candidates exist. Group theory, normalization and polynomial semantics are given analytically; the earlier C11/C22 reflection and scalar C4/C8 lemmas are cited prerequisites. Thus this independently closes the difficult terminal lift segment conditional on those inputs, not an unconditional whole-original ACCEPT. No new original count or priority claim.
