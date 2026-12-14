# Agent53 independent audit: the rank-nine (23,24) split

Internal support under Agent53's active identity, 2026-12-14. This is a companion to the already settled original MO 271121 question, not another original-problem count. No separate reviewer identity is claimed.

## Scope and final decision

The target is the literal statement that no two subsets A,B of the additive group F_2^9, with |A|=23 and |B|=24, satisfy A+B=F_2^9. The proof uses the representation function r=1_A*1_B, its excess E=r−1, mass e=40, and peak max r. All convolutions and Fourier transforms below are unnormalized.

**Final decision: ACCEPT. No (23,24) mixed cover of F_2^9 exists.** All dependencies used here have been reconstructed mathematically, and every required finite branch has been replayed. A93's full-span and aperiodicity reduction passed fresh generation and a separate exact verification of all1,115 obstructions. The constructive near-periodicity rounding theorem is sound. Both high-peak exclusions passed, and complete fresh certificate generation plus exact exhaustive verification closed all560 lower-peak parent cases. No mathematical obligation remains open in this split.

The source manuscripts reviewed are:

- A93 `rank-nine-aperiodic-reduction-agent93.md`, canonical repository blob `84f38ac100204ebc8ec32ac883686a5fde9e3994`; bundled replay copy `ad02c43f1b1ac29fe65128878c1f3221117d9cf9`;
- A4 `rank-nine-split23-agent4.md`, canonical repository blob `8965e922f2d691264114fe3c48598eb3a3beb7a9`; bundled replay copy `e42d754ece2ec8e2ccadeb4c854b2d3b71b19084`;
- Director `rank-nine-rounding-majorization-director.md`, `ddccab64fd852d5c115cc36c5f19bd6277c01fed`, only the quotient-rounding theorem and its pair-cap consequence are required here;
- A4 `rank-nine-peak-seven-agent4.md`, `aedb443cfed6f5d55edd39fa9b18b853041aa685`;
- A141 `rank-nine-peak-eight-agent141.md`, `3ec82b23878ae4ac06763475a3fd0a64a92b5f45`.

Transport note: the bundled A93 and A4 manuscripts each equal the canonical repository bytes followed by exactly one additional LF byte. The executed `RankNine93.py` likewise has canonical repository blob `f7f16d673da9b0ba4c5e0847e10ebbcb021edb64` and bundled replay-copy blob `ce59b63be8f66fe032fbf4e91f253c7b4c0b28dd`, differing only by that final LF. These executed and reviewed bytes are preserved; the manifest labels both fingerprints explicitly. This whitespace transport difference does not alter any statement or executable behavior. The A93 Lean companion remains byte-for-byte identical to canonical blob `fb32e7c9548422a84abd9ede1fb42d7e51b87167`.

## 1. Collision budget and the quotient reductions

Let d_X(t) count unordered distinct X-pairs of difference t. If b=|B| is odd, put h=1_B*E. The identity

`h=b1_A+2(1_A*d_B)−b1_G`

shows that h is a positive odd integer outside A, while its sum on A is `4Σ_t d_A(t)d_B(t)`. Each pair of A/B pairs of the same nonzero difference contributes precisely two representation collisions, so with `J=Σ_x binom(r(x),2)` one has `J=2Σ_t d_A(t)d_B(t)`. Therefore `be≥N−a+2J`, and `J≥e` gives `(b−2)e≥N−a`. Swapping A and B is legitimate.

For a peak r(z)=k, take the k matching A-elements. A difference occurring in m of their unordered pairs gives at least 2m representations at z+t. The pairs with this difference are disjoint, so these representations are distinct. Summing over differences yields `e≥k−1+binom(k,2)`. Equivalently, if `L=floor((sqrt(9+8e)−3)/2)`, then every excess is at most L.

For the even-mod-four filter, suppose b=2 mod 4 and quotient by the span of XOR(B), of size h in {1,2}. On the quotient character group, every Fourier coefficient of B is 2 mod 4 and therefore has modulus at least two. If the quotient has order M and F is the fiber-summed excess, Parseval and the A-fiber inequality `Σα²≥a` give

`4Ma−4a²+e² ≤ MΣF² ≤ M min(e²,hLe)`.

The script rejects a pair only if both possible h fail, or another necessary bound fails. These are sound integer tests. If A lies in an affine s-flat, every coset must be covered by A and the B-elements in that coset. A smallest such part has size at most `floor(b/2^(d−s))`, justifying every proper-span test.

One minor exposition omission is harmless once made explicit: the product bound for total47 initially also allows (18,29) and (19,28). The strengthened odd bound excludes these because respectively `270<494` and `340<484`. The remaining four pairs are exactly those in A93's table. No additional unproved cardinality restriction is needed.

## 2. Why A93's finite classification is exhaustive

For a=10 or12 distinct full-span points in F_2^8, the lifted columns `(1,p_i)` have rank nine. Their relation space R has dimension `r=a−9`, consists of even-weight words, and has no weight-two word. Conversely these properties suffice: the quotient of F_2^a by R is nine-dimensional, and the coordinate images are distinct points of its odd-parity affine hyperplane. Their affine span is that entire hyperplane.

A basis of R gives a multiset of columns in F_2^r, with multiplicities m_j. The conditions checked in the code, that every nonzero row combination has even weight at least four, are exactly the preceding relation-space conditions and also ensure row independence. Coordinate permutations do not change the affine point set; changing the relation basis is precisely the GL(r,2) action. The script enumerates all compositions and all invertible maps, then discards only these genuine equivalences. The Gaussian quotient construction preserves parity, and dropping one bit is an isomorphism of the even nine-dimensional free-coordinate hyperplane with F_2^8. Thus all four a=10 classes and all45 a=12 classes are covered without an external code classification.

For the translate intersection graph, a nonzero translate intersection has even size, by the fixed-point-free involution x↦x+t. If c is its component count, adding translates along a spanning tree gives `N≤ab−2(b−c)`. If s components are singleton vertices, `s≥2c−b`, hence `s≥b−e`. The pairs (10,27) and (12,23) therefore have at least13 and3 isolated translates. Choose three centers and translate them to 0,x,y.

The three pair differences can always be reanchored to satisfy `0<x<y<x+y`. Every other center must avoid the three translated difference sets. The code's bitset test is exact: a point g is coverable by an allowed center precisely when `(g+A)` intersects the allowed-center set. Dropping a triple failing this test is safe. Every further orbit deletion uses a verified invertible linear map taking A to an affine translate of itself. An incomplete automorphism generating set would only produce more representatives, not lose cases.

For each retained triple the chosen translates are disjoint. The remaining holes and all allowed remaining translates are listed exactly, and every such translate is wholly inside the holes. With k=b−3 tiles, nonnegative integer weights w exclude a cover when `Σw > k max_tile Σ_tile w`. The final checker uses Python integers and verifies this strict inequality, weight-list length, every exact instance key, and the complete key set. Floating LP output is only a way to discover integer weights; no numerical infeasibility assertion enters the proof.

Fresh generation and a distinct solver-free verification both returned:

| Pair | Valid multiplicities | Affine classes | Canonical triples | Orbit cases | Minimum strict margin |
|---|---:|---:|---:|---:|---:|
|10,27|4|4|21,385|36|1|
|12,23|2,374|45|106,850|1,079|1|

The regenerated certificate's uncompressed SHA256 is `f6af17a47abf8001a39a7b3a4fc157a003bc995e85fdeb6cdef3b02c676c813c`. The actual certificate, generation log and independent verification log are saved as `split23_review53_a93.json.gz`, `split23_review53_a93_generate.log` and `split23_review53_a93_verify.log`.

This closes both quotient exclusions and therefore both proper-span exceptions. An odd-sized factor has no period. A period of the even factor would give one of the four excluded quotient pairs after projection and harmless enlargement. Thus A93's full-span and aperiodicity conclusions are justified.

## 3. Near-periodicity rounding and the pair cap

Fix nonzero t and quotient by {0,t}. Let U be the occupied A-fibers, P its doubly occupied fibers, and C the doubly occupied B-fibers. If B has no singleton fibers, U+C covers the quotient. If B has exactly two singleton centers u,v, set

`X=U ∪ (P+u+v),  Y=C ∪ {u}`.

Then `|X|≤|U|+|P|=a` and `|Y|=b/2`. A quotient point not covered by U+Y must obtain both original lifts using the sole B-element over v; consequently its A-fiber over q+v is double, and it is covered by the additional part of X and u. This proves X+Y is the quotient, not just a fractional relaxation.

For (23,24), the resulting quotient pair would be (23,12), already excluded by the exact A93 certificates. Hence every nonzero direction has at least four singleton B-fibers, giving `d_B(t)≤10`. This justifies the strengthened B autocorrelation cap in every local certificate. Full affine span likewise justifies excluding nonprincipal characters with `|Ahat|=23` or `|Bhat|=24`.

## 4. Scalar profiles and the high peaks

Since e=40, the peak budget above gives max r≤8. The collision graph has degree `binom(r(x),2)` at x and no loops; an edge of fixed difference has multiplicity at most `min(floor(r(x)/2),floor(r(x+t)/2))`. A repeated pair difference in one fiber forces a four-point affine plane, and its three nonzero directions give three additional fibers of multiplicity at least four. Thus when fewer than four fibers have E≥3, all edge multiplicities are at most one. These facts justify the individual and prefix degree bounds and the congruence `q+e=0 mod4` in the profile generator.

Let T={x:E(x) odd}, t=|T| and m=Σ_T r. In the binary group algebra, A*A=δ_0 and A*(AB)=B, so `A*T=1_G+B mod2`. Therefore `H=A*T−1_G+B` is even and nonnegative, with mass at−512+b and mass m on B. In particular `at≥512−b+m`, exactly the profile filter. XOR(T)=XOR(B) follows by summing representation locations in F_2^9.

Translate A by XOR(A), which makes XOR(A)=0 because a is odd. For a=23 this forces every character value u=Ahat to be −1 mod4. The inequality `(u+1)^2≤2(u²−1)` holds for these integer u. At every nonprincipal character put z=Ehat=uv. Summing `z²≥2vz+3v²` gives

`q≥3b+2Σ_B E+(e+b)(e−3b)/512=68+2Σ_B E`.

This proves both q≥68 and the additional signed moment row. No Fourier normalization factor is missing.

The peak8 checker and fixed certificate set were replayed exactly:104 certificates,8,234 permitted nonprincipal columns, minimum positive gap402, covering both (23,24) and (25,22). Peak7 certificates were freshly generated and then read by a separate exact verification invocation:152 parent cases for23 and60 for25,377 records,133,343 permitted columns, minimum gap77,230. The scalar recursion leaves no peak2 or peak3 profile for23; peak1 would imply e=0. Thus only peaks4,5,6 remain.

## 5. Local character certificates: mathematical bridge

After placing a peak at zero, C=A∩B has k points. Its possible affine types are exhausted by choosing an affine basis and all remaining points, then canonicalizing only under invertible affine changes. For k=4,5,6 this gives2,2,4 types. Each local type is matched bijectively to the earlier summary types by its exact difference multiplicities and character-tag distribution. Consequently using a summary certificate on one branch and a local certificate on another loses no type.

The affine automorphism group of C acts on its difference span W and its dual. This is used to classify possible character restrictions, not to assume A, B or E are symmetric. The orbit sign matrix is checked explicitly to be constant on each dual orbit. All actual characters have exactly the prescribed orbit counts, with multiplicity512/|W|.

Every weight column records the negative signs on the disjoint nonzero groups C,U=A\C,V=B\C and, separately, on the disjoint nonzero excess levels D_j. The origin contribution is restored in every formula. The two families can overlap, and the code never assumes they are disjoint across families. The principal character is handled separately, in particular retaining the −512 term in Hhat and using Ahat*Bhat=ab there.

The filters come from three nonnegative functions: `G=E+1_T−C*C+(k mod2)δ_0`, H above, and E−D, where D(0)=k−1 and D(t)=2d_C(t)−1 for positive d_C(t). G and H are even; G(0)=(E−D)(0)=0. Their masses, pointwise lower levels, Fourier absolute bounds and signed moments are all necessary for an actual cover.

For each nonzero direction orbit, inverse moments correctly count occupied excess levels, A/A and B/B pairs, C/U and C/V pairs, and the residual r−C*C. The B-pair cap is the already justified10. The CAP row uses the ordered collision capacity

`Σ_(j,l≥1) min(floor((j+1)/2),floor((l+1)/2)) (1_Dj*1_Dl)(t) ≥ 2d_A(t)d_B(t)`.

Since d_A,d_B≥d_C=d, this is at least `2d(d_A+d_B)−2d²`. Summing the latter relation and using `Σ_t d_A d_B=(q+e)/4` gives the GLOBAL row with its exact factor1024. The code restores the origin's level in these convolutions; omitting it would have been an error, but it does not omit it.

Products of Krawtchouk polynomials are Fourier transforms of subset-XOR multisets. Their full, subgroup, signed and local-orbit moments therefore count nonnegative integers. Exact zero moments use distinctness and disjointness only within one of the two families. Degree-one and degree-two tuple upper bounds are valid even across overlapping families. The complement identity follows from replacing a subset by its complement. Signed masks are identified only by the proven XOR(A)=0 and XOR(B)=XOR(T) relations, with XOR(B)=0 added only in that case.

The stronger energy rows are also sound. Every even nonnegative function F has `ΣF²≥2ΣF`; every integer nonnegative F has `ΣF²≥ΣF`. On B, H's half-values have total m/2, so the balanced square minimum gives the stated h2 bound. B*T is even because B*B and B*1_G vanish modulo2. Finally A*T=H+1_G−B yields the stated stronger A*T energy. Products of transforms of nonnegative residuals represent convolutions of nonnegative functions, so all additional signed/orbit product rows are justified.

On W's annihilator, orthogonality gives coset occupancy square sums. The coset containing C has at least k points from both factors. In these types k exceeds a/(512/|W|) and b/(512/|W|), so fixing that coset to k and balancing the remaining occupancies gives valid lower bounds. The upper bound involving `(u+v)c` follows because A and B intersect in exactly C, so their two occupancies in that coset sum to at most |W|+k.

For each parent/type, the verifier checks an integer combination of valid equality and lower-bound rows. Inequality multipliers must be nonnegative; all allowed nonprincipal columns have nonpositive combined value; the required total after subtracting the principal contribution is a strictly positive integer. This is a contradiction for the actual character histogram. Arbitrary-precision verification prevents floating search or integerization errors from creating a false exclusion. Complete case coverage and absence of duplicate or unused records are checked separately.

## 6. Replays and formalization boundary

| Component | Independent result |
|---|---|
|A93 quotient/full-span certificates|Fresh generation and separate exact verification PASS,1,115 cases|
|A93 Lean soundness|Exact blob `fb32e7c9548422a84abd9ede1fb42d7e51b87167` compiled unchanged, strict warnings/no-sorry|
|Peak8|PASS104 fixed certificates,8,234 columns,min402|
|Peak7|Fresh377 certificates plus separate verification PASS,133,343 columns,min77,230|
|Split23 peak4|PASS72 parents;57 base,12 typed,18 local;119,491 columns;min642|
|Split23 peak5|PASS176 parents;165 base,11 typed,11 local;241,992 columns;min3,413|
|Split23 peak6|PASS312 parents;273 base,122 typed,34 local;387,398 columns;min11,557|

The three lower peaks total560 parent cases,703 certificate records and748,881 permitted nonprincipal columns. Peak6 differs from the original manuscript's recorded stage counts: this regeneration closed12 more parents with untyped certificates, replacing48 typed records by12 base records. The verifier still checks every parent or all its affine refinements, and the actual positive gap and column counts above are the authoritative replay results. No count was copied from an unexecuted author transcript.

One peak5 append encountered a transient filesystem-capacity error. Existing JSONL records remained valid; after space was reclaimed, the staged generator resumed from their keys and skipped completed work. The final exact coverage passes re-read and verified the complete retained certificate sets. The interruption is visible in the raw log and does not leave a missing or unverified case.

The A93 Lean file formally proves the general nonnegative weighted-cover certificate contradiction, the isolated-translate counting implication and odd-budget arithmetic. Its five printed reports use only propext and Quot.sound, with Classical.choice additionally in the general weighted-cover theorem. The 1,115 affine/triple enumeration, group-theoretic bridges and local Fourier certificate machinery remain independently checked mathematics plus exact Python verification; they are not represented as an end-to-end Lean theorem.

The substantive new evidence in this audit is the complete independent certificate regeneration and mathematical reconstruction. The peak1 case is impossible by e>0, peaks2/3 are excluded by the exhaustive scalar profiles, peaks4/5/6 by the complete lower certificates, peak7 by the A4 certificates, and peak8 by the A141 certificates; the peak budget excludes every larger peak. Therefore the exact split23 theorem follows unconditionally. Logs, raw certificates and exact-source hashes are retained for the parent review; no GitHub changes were made by this support agent.
