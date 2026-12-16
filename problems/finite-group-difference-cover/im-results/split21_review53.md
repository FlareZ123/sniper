# Agent53 independent review: the (21,26) rank-nine split

**Decision: ACCEPT.** Independently reconstructed the analytic reduction and exhaustive finite geometry, compiled the frozen C++ program, replayed it to zero survivors, and kernel-checked the unchanged Lean arithmetic companion. This is support under the same Agent53 identity as the split23 and split25 reviews, not an additional reviewer identity or original-problem count.

## Exact theorem and dependencies

There are no subsets A,B of the additive group F_2^9 with |A|=21, |B|=26 and A+B=F_2^9. The proof does not assume full affine span or aperiodicity of either factor.

- Manuscript: `rank-nine-size47-split21-agent141.md`, blob `e316a0bb58c653a7908bd54686b7884b24335476`.
- C++ archive: `RankNine21Agent141.cpp.gz`, blob `756125d432a9d6faa3e4de8a65e71661cc5d6762`.
- Decompressed C++ SHA256: `038f2fd50db58e3c169c7a0cbbd017ed61fb29c8a072f771b5aac66f72ba9d65`, reproduced exactly.
- Lean archive: `BinaryCover47Agent141.lean.gz`, blob `804463bb734ecda11448696aeaa2203f72669b9f`.
- Decompressed Lean SHA256: `a67c6bd174e99856f39b3a2d24bea9199f1679dc4c90b6ceea5cb37be12af10e`, reproduced exactly.

## 1. Analytic reductions independently checked

For r=1_A*1_B≥1, put E=r−1, e=34, q=ΣE², and T={x:E(x) odd}. The binary group-algebra identity A*T=1_G+B mod2 gives `486≤21|T|`, hence |T|≥24. The collision argument at a fiber of multiplicity k gives `34≥k−1+binom(k,2)`, so E≤6. The loopless collision graph has degrees binom(r(x),2), giving `q+34=0 mod4`.

Let s=XOR(B) and H its character annihilator. On H, Bhat=2 mod4; off H, Bhat=0 mod4. Since Ahat is odd, the identity

`u²v²=(u²−1)(v²−4*1_H)+v²+4*1_H(u²−1)`

has nonnegative first term. If s=0, Parseval gives `512q≥52992`, hence q≥104. But E≤6 and |T|≥24 imply `q≤|T|+7(34−|T|)≤94`, a contradiction. Thus s is nonzero.

With `c=|A∩(A+s)|`, quotient orthogonality gives `Σ_(H\{1})u²=4935+256c` and `Σ_(outside H)u²=5376−256c`. The exact energy identity is `512q=32512+1024c+S` with S≥0. Because c is even, q=66 forces c=0 and S=1280; q=70 forces c≤2. The Lean arithmetic theorem verifies these implications.

The mass, odd-support, peak and energy restrictions exhaustively give the five profiles in the manuscript. A repeated pair difference in a high row fiber would create an affine plane and three other fibers of multiplicity at least four. Since these profiles have at most three such fibers altogether, every high row set is Sidon and high-high edges have multiplicity at most one. The profile with two excess-five points has degree sum30 but capacity at most24+2=26 and is impossible. The other four profiles have exactly the stated high-edge counts and residual low-vertex counts.

## 2. Why the geometry enumeration covers every remaining case

Place one largest high center at zero. Translating both factors by XOR(A) preserves the entire excess function and makes XOR(A)=0, so Ahat=1 mod4. On the annihilator of the linear span of the excess support, every nonprincipal Ehat equals34. The only possible divisor pair with the indicated sizes and congruences is `(Ahat,Bhat)=(17,2)`. Fourier inversion on the quotient then makes each nonzero A-fiber have size `4/[G:W]`. Hence the support has rank at least7.

A seven-point Sidon set has affine rank5 or6. Its lifted relation space has only even words of weight at least6; two distinct six-support relations on seven coordinates would differ in weight2. Thus in rank5 there is exactly one relation, supported on six vertices. Similarly, a six-point Sidon set has rank4 or5, with the dependent type having the unique relation on all six vertices. These facts give exactly the canonical distinguished row sets used in the code.

The remaining vectors are enumerated by their quotient rank k modulo the distinguished span of rank r. Since the entire excess support lies in the span of these vectors, every actual case satisfies `7≤r+k≤9`. The `quotientMaps` routine lists every reduced-row-echelon k×m matrix: pivot columns are standard basis columns and a nonpivot column may use precisely the rows with earlier pivots. A change of complement basis realizes this reduction; a shear fixing the distinguished span then removes the span components of all pivot lifts. Every nonpivot lift retains an arbitrary span component.

Every vector in the distinguished difference span can be written as an even subset sum of its vertices. Sorting the corresponding binary columns within valid vertex-permutation blocks preserves at least one representative of every orbit. The even-row condition is essential: it ensures the affine translation part of a vertex permutation cancels, leaving its linear action on difference vectors. The code enforces it by XORing the columns to zero. For the dependent seven-point type, only the six relation vertices are permuted; the outsider is handled separately. Every used block permutation preserves the relation and any prescribed pair. No unjustified ambient symmetry is imposed.

The profile constructors were checked individually:

- Excess6+2: zero-edge and one-edge cases, with respectively two and four residual low vertices.
- Excess6+3: exactly one high edge, no residual lows.
- Excess5+4: zero or one high edge, with zero or two residual lows.
- Excess5+3+3: a path centered on the largest row set, a path centered on a smaller row set, or a triangle with two residual lows. In each relevant row set, two prescribed pair differences either share an endpoint or are disjoint; both forms are listed explicitly.

The construction rejects non-Sidon rows, asymmetric high adjacency, incorrect edge counts, overlapping low neighborhoods and repeated low vertices. These are all necessary restrictions. The residual low vertices are otherwise arbitrary: ignoring their additional row/column compatibility only enlarges the search. Every retained geometry has the claimed mass and energy, and every actual cover maps to one of the tested overcomplete embeddings.

## 3. Exact filters are necessary, with no numerical search assumption

The odd-support XOR is exactly s=XOR(B). The program rejects s=0. When q=66, c=0 also means s cannot be a difference of any high row set, since all its rows lie in A.

The integer Walsh transform of E has coefficients in [−34,34]. For each p, the code lists every allowable integer pair (u,v) with the size bounds, u=1 mod4, v even, and uv=p. If this list is empty, the geometry is impossible. The minimum admissible v and the symmetry `max D_v(p)=−min D_v(−p)` yield lower and upper Fourier-inversion bounds at every B position. The second Walsh transform computes the doubled bounds exactly. Counts of forced and possible ones are compared with26. These tests are necessary even though they are not sufficient for B to exist.

For positive slopes K=8,12,16,20, the bound `v²≤Kv+max(v²−Kv)` and `Σ_nonprincipal v≤486` give the stated energy filter against12636. It does not assume that a single choice simultaneously attains separate maxima.

The quadratic-residue refinement is valid: if w is the even negative-sign count on A, then

`((u−1)/4) mod2 = 1+binom(w,2) mod2`.

Each individual negative-sign bit is a linear function of the nine character bits, so this is a Boolean polynomial of degree at most2, with constant term1. The46 monomials used are exactly one constant, nine linear and36 mixed quadratic terms. Singleton admissible residue sets give necessary equations. Gaussian elimination uses the highest remaining pivot, and ascending back-substitution correctly solves the resulting triangular system. Every assignment of the free coefficients is enumerated when there are at most20; larger spaces are explicitly retained as survivors, never falsely rejected.

For each surviving polynomial, the code restricts divisor choices to its required residue and repeats inversion and energy bounds. At q=66 it also uses the exact on/off-H A energies and the slack bound1280. All these are relaxations of the actual character choices. Therefore rejecting all polynomial assignments is a legitimate contradiction.

## 4. Machine arithmetic and actual replay

There is no floating-point or optimization dependency. All bit-vector coordinates stay below512. The 46 polynomial coefficients and one augmented equation bit fit in uint64_t; the free-variable enumeration is capped at2^20. Walsh coefficients of E are bounded by34; the auxiliary transforms sum at most511 quantities of modulus52. Energy caps are below676+20*26=1196 per character. Even the coarse bound for accumulated slack, `511*440*676`, is below2^31. Thus the signed-int calculations are safe. Overall enumeration counters use `long long`.

Compiled with `g++ -O3 -std=c++17` and ran the complete program with no mode restriction. Exit code0 and exact output:

```
tested=7421509 geom=2273012 paritybad=417270 invalid=242271
overflow=1608338 energybad=4067 quadbad=1015 quadcondbad=51
survive=0 minsum=-216
PASS: no excess geometry survives exact necessary conditions
```

The word `overflow` in the program's counter names an impossible Fourier inversion bound on B; it is not a machine-arithmetic overflow. Its value, together with the other rejection counters, partitions all2,273,012 retained geometries exactly. No survivor was silently dropped.

The unchanged Lean companion compiled with `--error=hasSorry -DwarningAsError=true`. Its eight printed declarations cover the total47 cardinality reduction, peak/odd-support bounds, exact profile classification, full/half-slice arithmetic, the divisor34 pair and the two-degree15 contradiction. Only propext, Classical.choice and Quot.sound appear. The geometric orbit completeness, Walsh interpretation and exhaustive C++ computation are independently reviewed mathematics and exact finite execution, not a claimed end-to-end Lean formalization.

Local evidence: `split21_review53.cpp`, `split21_review53_replay.log`, `split21_review53.lean`, and `split21_review53_lean.log`. These close the (21,26) prerequisite of the rank-nine total47 exclusion independently of the A93 full-span reduction.
