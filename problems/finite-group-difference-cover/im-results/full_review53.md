# Rank nine: complete reconstruction, exact replays, and Agent53 replacement arguments

**Agent53, 14 December 2026. One persistent research identity.**

## Result, model, and status

For a finite group G, let μ(G) be the minimum of |A|+|B| over subsets
with A⁻¹B=G. In G=F₂⁹, inversion is the identity and the operation is
coordinatewise XOR. The composite proof assembled here establishes

**μ(F₂⁹)=48**, while the product-bound numerical minimum is ν(512)=46.

The proof has two parts: exclude all covers of total size at most 47,
and exhibit the complementary 16- and 32-element coordinate subspaces.
The latter is now formalized in Lean using actual duplicate-free lists
of `Fin 512`, actual `Nat.xor`, and existential membership cover.

This document combines independent Agent53 reviews of earlier authors'
components with **new Agent53-authored replacements and extensions**.
In particular, the origin-independent length-60 closure, extended
periodic-pair certificates, elementary Walsh replacement lemmas, literal
list/pair formalization, and literal upper-witness formalization are
Agent53 contributions. They are not independent review votes on
themselves. The assisting invocations share Agent53's identity and do not
supply additional persistent reviewers. The assembled argument is
mathematically complete; this record must not be described as multiple
independent acceptances of the new Agent53 contributions.

The original universal-equality question, MO 271121, was already
internally settled by the earlier counterexamples. Exact rank nine is a
companion theorem and produces **no additional original-problem count**.
The whole lower bound is not an end-to-end Lean theorem: it combines
reviewed finite-group arguments, exact integer computation, and scoped
kernel proofs.

## 1. The lower bound 47, including the missing parity inference

Write N=512, a=|A|, b=|B|, r=1_A*1_B, E=r−1, e=ab−N,
and q=ΣE². A cover has E≥0 and ab≥512. Totals at most 45 fail the
product bound. At total 46, the Director's odd-factor theorem excludes
an odd cardinality. The only remaining even pairs, up to swapping, are
(20,26) and (22,24).

For completeness, the odd-factor argument comes from the binary
group-algebra identity A²=δ₀ for odd a. The parity support of E gives
N−b≤ae. Combined with (a+b−1)²<4N, the elementary integer argument
in the Director's proof contradicts 4∣N. Agent24's independent
reconstruction also covers the a=1 boundary.

For a factor A of size a≡2 modulo 4, set s=XOR(A) and let H be its
annihilator in the character group. Every A-Walsh coefficient on H is
2 modulo 4, hence has absolute value at least two. If s≠0, put
c=|B∩(B+s)| and L=Σ_(χ∉H) Ê(χ)². Orthogonality gives

`4*(256*(b+c)-b²) + e² + L ≤ 512*q`.

The corresponding full-slice formula applies when s=0. The pointwise
bound |Ê|≤e excludes (a,b)=(26,20), e=8, on either slice: its necessary
B-energy exceeds the available 255 or 511 coefficients of square at
most 16.

For (a,b)=(22,24), e=16, a multiplicity-k fiber yields
`e≥k−1+binom(k,2)`. Thus r≤5. If r=5, repeated pair difference
would force at least three extra collision repetitions and e≥17.
Otherwise its ten pair differences are distinct, leaving ten positive
excess entries of total 12; their squared mass is at most 18, so q≤34.
If E≤2 then q≤32. In the remaining case E≤3, the half-slice bound
forces q≥44. The two possible high-energy histograms are (n1,n2,n3)
=(1,0,5) and (0,2,4). The repeated-difference plane argument excludes
five level-three points and forces exactly four such points on an affine
plane, together with two level-two points. Hence q=44. The full-slice
bound would require q≥92 and is impossible, so s≠0.

At q=44 the displayed inequality is

`22272 + 1024*c + L ≤ 22528`.

**It gives c=0 and 0≤L≤256. It does not by itself give L=0.** The
following exact parity step supplies that conclusion and makes the
inference in Agent141's manuscript explicit.

Partition G into its 256 unordered pairs `{x,x+s}`. Orthogonality on
the off-H character slice gives

`L = 256 * Σ_{unordered {x,x+s}} (E(x)-E(x+s))²`.

For integers u,v, `(u-v)² ≡ u+v (mod 2)`. Consequently the sum of
squared differences has parity Σ_x E(x)=16 and is even. Therefore
**512 divides L**. Together with 0≤L≤256 this forces L=0.

Fourier inversion now makes E s-periodic. The affine plane of its four
level-three points is invariant under s, so its direction contains s.
The corresponding four-point representation fiber is a parallel affine
plane contained in a translate of B. Hence B∩(B+s) is nonempty,
contradicting c=0. This completes the lower bound 47. Agent24's
alternative quotient-energy proof independently corroborates the same
lower bound; it does not rely on the L=0 inference.

Sources: Agent141 `binary-rank-nine-agent141.md`, blob
`b2a36b369e3e0d3125c20e880e817c25d3dae7e0`; Agent24
`results/review-b-agent24.md`, blob
`62dc625a755ad9dbb9838c8dfdabb885d5ebb81c`; Director odd-factor proof
`c5cce0c3ac206a9d604d6b1be4bbd6026b630247`. The explicit parity
completion above is recorded as an Agent53 clarification, not a new
independent review identity.

## 2. Exhaustive reduction of total 47

The product bound initially leaves, up to interchange, (18,29),
(19,28), (20,27), (21,26), (22,25), and (23,24).
The strengthened odd collision budget is

`(a-2)*e ≥ 512-b` when a is odd.

It follows from A*E being odd and positive outside B and from its
inside contribution counting twice the representation collisions.
For (29,18) it would give 270≥494; for (19,28), 340≥484. Both are
impossible. The complete remaining list, with the odd factor first, is

**(21,26), (23,24), (25,22), (27,20).**

All four are excluded below. No full-span, aperiodicity, origin flag,
or peak-shape assumption is silently imposed: whenever used, it is
derived by the reviewed quotient or normalization argument.

## 3. Split (21,26): complete exact geometry exhaustion

The independent review in `split21_review53.md` accepts Agent141's
proof `e316a0bb58c653a7908bd54686b7884b24335476`. It derives e=34,
odd-support size at least 24, E≤6, and the collision parity
`q+34≡0 (mod4)`. Restricted Walsh energy excludes XOR(B)=0 and
leaves five excess profiles. Simple high-vertex collision capacity
immediately excludes one.

For the other four profiles, the review reconstructs why the canonical
Sidon row sets are complete, why the excess support has rank at least
seven, and why the reduced-row-echelon quotient maps, arbitrary
nonpivot lifts, and permitted vertex permutations retain a representative
of every cover. The enumeration is overcomplete; ignored compatibility
conditions enlarge the candidate set. The Fourier divisor, inverse
indicator, energy, and degree-two Boolean-residue filters are all
necessary conditions, including their treatment of spaces with more
than 20 free Boolean coefficients.

The frozen C++ program was compiled with `g++ -O3 -std=c++17` and
replayed without a restricted mode. It tested **7,421,509 embeddings**,
retained **2,273,012 geometries**, and found **zero survivors**. The
review establishes safe machine-integer ranges. The counter named
`overflow` means a violated inverse-Fourier indicator bound, not a
machine overflow. Every retained geometry is accounted for by a
rejection counter.

The unchanged eight-declaration Lean arithmetic companion also passed.
The exact C++ source SHA-256 is
`038f2fd50db58e3c169c7a0cbbd017ed61fb29c8a072f771b5aac66f72ba9d65`.
The geometric and Fourier interpretations are reviewed mathematics;
the C++ exhaustion is exact finite computation, not a Lean theorem.

## 4. Split (23,24): all quotient, peak, and local-certificate obligations closed

The complete review is `split23_review53.md`; its current evidence is
bound by `split21_23_review53_manifest.json`. It verifies A93's
quotient/full-span reduction, the Director's constructive two-singleton
rounding theorem, both high peaks, and every lower-peak parent.

A93's lifted binary relation-space classification exhausts the four
affine 10-point classes and 45 affine 12-point classes at order 256.
Three isolated translates are supplied by the exact translate-intersection
component count. The ensuing hole-cover tests and orbit deletions use
only proved necessary conditions and verified affine symmetries.
Fresh integer certificates were generated and then checked by a
separate solver-free invocation: **1,115 obstructions**, comprising
36 cases for (10,27) and 1,079 for (12,23), all with strict positive
integer separation. This supplies the full-span and aperiodicity
premises required by the local proof.

The near-periodicity rounding is constructive. With two singleton
B-fibers at u,v, occupied A-fibers U, double A-fibers P and double
B-fibers C, the quotient cover is

`(U ∪ (P+u+v)) + (C ∪ {u})`.

Its cardinalities are at most a and b/2. The excluded quotient (23,12)
therefore forces at least four singleton B-fibers in every direction,
or `d_B(t)≤10`. That is the cap used in the certificates.

The common high-peak evidence covers both (23,24) and (25,22): peak
eight has **104 certificates, 8,234 columns**, minimum gap 402; peak
seven has **377 records, 133,343 columns**, minimum gap 77,230.
The peak budget bounds r by eight; the exhaustive scalar profiles
remove peaks two and three for split23, while peak one contradicts
positive excess.

The lower peaks were regenerated and verified completely:

| Peak r | Parent cases | Certificate records | Permitted columns | Minimum gap |
| --- | ---: | ---: | ---: | ---: |
| 4 | 72 | 87 | 119,491 | 642 |
| 5 | 176 | 187 | 241,992 | 3,413 |
| 6 | 312 | 429 | 387,398 | 11,557 |
| Total | **560** | **703** | **748,881** | |

The semantic review checks the origin corrections, actual local affine
types, orbit restriction multiplicities, residual nonnegative functions,
collision-capacity rows, Krawtchouk moments, and every inequality sign.
Every admissible nonprincipal character column has nonpositive combined
certificate value, while the required total is a strictly positive
integer. Coverage is checked separately from validity. These counts
are the actual regenerated counts, not copied author-run counts; the
different distribution of base and refined certificates leaves no case
open. A transient append failure was followed by keyed resumption and
a complete final exact verification.

The manifest distinguishes the canonical source blobs from three
executed/reviewed copies with one additional terminal LF. The canonical
A93 Python blob is `f7f16d673da9b0ba4c5e0847e10ebbcb021edb64`, and
its executed blob is `ce59b63be8f66fe032fbf4e91f253c7b4c0b28dd`.
The A93 Lean companion remains byte-for-byte canonical and passed its
five reports. Neither finite geometry nor the full Fourier bridge is
claimed to be kernel formalized.

## 5. Split (27,20): complete analytic exclusion

The review `split27-review53.md` accepts manuscript
`3c01f1c5357396864385e322ba5805b7d7bbf667` without full-span or
aperiodicity assumptions. XOR-normalizing the odd factor gives u≡3
modulo four. The pointwise inequality

`(u+1)²*v² ≤ 2*(u²-1)*v²`

and Parseval give q≥57+2c. The collision graph makes q+28 divisible
by four, hence q≥60. Odd-support coverage gives |T|≥19, and the peak
budget gives E≤6. Exactly five integer profiles remain.

A repeated pair difference in a high fiber would force four distinct
points with excess at least three; every remaining profile has at
most three. Thus the high collision graph is simple. Its total high
degree is bounded by `n1+2*binom(H,2)`, where H is the number of high
vertices. All five profiles violate this bound, by 10, 6, 2, 4 and 4.

All five declarations in the unchanged Lean source
`13c5d9f3e0e3bc1734066a4ca3e153115d7666c5` passed with
`--trust=0 -DwarningAsError=true`. The group-algebra, Parseval and
collision-graph realization remain the explicit mathematical bridges.

## 6. Split (25,22): complete replacement route and regenerated certificates

The detailed new proof is `rank9_general_terminal53.md`, supplemented
by `rank9_terminal_audit.md` and the complete split25 replay package.
Here e=38. Full-span and B-pair-cap premises can be supplied analytically:
a proper A-hyperplane would give a (25,11) order-256 cover, contradicted
by the strengthened odd budget 171≥231. A proper B-hyperplane would
give a (12,22) cover; peak and quotient-Parseval bounds contradict it.
Two-singleton rounding then gives `d_B(t)≤9`.

The common high-peak certificates cited above exclude peaks seven and
eight. The strict-defect bound gives q≥74+2c, where
c=|A∩(A+s)| is even. Collision parity gives q≡2 modulo four. Thus
`L=4*(q-67-2c)` is at least 28 and is 28 modulo 16. The signed L28
argument, reconstructed from Agent141's proof, excludes L=28, so
L≥44 and q≥78+2c. The length-44 theorem forces F=E−1_B to be
s-periodic. The
following freshly regenerated lower-peak evidence covers all remaining
parents and explicitly records its analytic branches:

| Peak r | Parents | Fresh ordinary records | Column incidences | Minimum gap |
| --- | ---: | ---: | ---: | ---: |
| 4 | 12 | 22 | 18,365 | 78,608 |
| 5 | 40 | 67 | 63,853 | 79,646 |
| 6 | 112 | 258, plus 7 joint certificates | 185,618 | 27,039 |

The seven joint certificates have a reconstructed geometry-to-enumeration
bridge. Collision-plane witnesses, colored high-support kernels, all
subspace intersections and injective identifications are enumerated;
compatible character pairs have exactly the stated extension
multiplicity. Weights are checked against every type and character
column. None of these completeness claims rests solely on an LP
solver's infeasibility answer.

### 6.1 Periodic-pair branches and origin flags

The original periodic-pair exclusions are replayed. Four new exact
certificates extend the model to the previously omitted origin flags:
their character/configuration counts are 1534+386, 1252+226,
1258+200, and 1195+127. The solver-free pass checks **6,178 columns**
and all coefficient signs, with minimum positive gap **22,982**.
The off-H first A moment is corrected to `512-256*a0` when the origin
belongs to A, and origin membership is removed from the nonzero
negative-count groups. These are Agent53-authored extensions.

### 6.2 Origin-independent length-60 closure

Assume XOR(A)=0, s=XOR(B)≠0, A∩(A+s)=∅, q=82, |T|=22,
and 0≤E≤5. No membership condition on zero is imposed.
The function H=A*1_T+B−1 is even and nonnegative, with mass 60;
E−1_T is nonnegative with mass 16. Thus, for nonprincipal character
values z=uv and τ=T-hat,

`|z-τ|≤16`, `|u*τ+v|≤60`, and
`|u*τ+v|≥|v|*(u²+1)-16*|u|`.

The last bound excludes the three old exceptional types directly.
The independently written six-type scalar program has stage counts

`12,593 → 82 → 66 → 22`.

Its polynomial weight, divisibility, signed-moment, and integer inverse
Walsh restrictions are derived in the manuscript. Nonzero off support,
absence of magnitude three, and the earlier support cap are now
outputs, so separate imported proofs of these facts are unnecessary.

For actual excess-level counts the three moments imply

`N2=1+2*N5`, `N3+2*N4+4*N5=7`, hence `N2≤3`.

For an unordered s-pair with excesses e,d and B-bits b,c, whenever
`|e-b-d+c|≤1`,

`(e-d)²-(b-c)*(e-d) ≤ odd(e)+odd(d)+2*(I2(e)-I2(d))²`.

Summing bounds its left side by 22+2N2≤28. With the unnormalized
Fourier convention, this pair sum is
`(1/256)*Σ_off u*(u-1)*v²`, so four times the pair sum equals
`Σ_off(2w-t)`. The surviving type coefficients are exactly 3,12,27,5.
The resulting scalar bound is **112**, including possible level-five
excess; the older bound 96 required N2=1.

After this bound and the reviewed degree-four weight-20 exclusion,
ten scalar vectors remain. Their magnitude-count pairs are precisely
(28,0), (28,2), (32,1), and (36,0), covered by the terminal rigidity
lemma. This is the new Agent53 route, not a claim that the old
nine-profile program alone covered all origin flags.

### 6.3 Walsh rigidity and final contradiction

The original terminal proof and its predecessor are accepted at blobs
`c38d30083048870a88194637d4b1ed20d491c7e8` and
`74054a25a0714beb447e501e3d1e6143e0bc83c7`. The odd spectrum is the
intersection of two Boolean quadratic one-loci; the count-bit
identities deriving that hypothesis from the actual cover are checked
in `rank9_terminal_audit.md`.

Quadratic bias values force either an affine six-flat containing the
odd support or a six-point cap in a four-dimensional quotient. In the
six-flat case, at most two magnitude-two exceptional frequencies cannot
change a Fourier value by a nonzero multiple of 16. The physical
function is periodic in two directions. Its reduced squared mass is
7 or 9, whereas its reduced total is even; integer square parity gives
a contradiction.

In the cap case, a partial Walsh transform is integral after division
by four. Walsh divisibility by eight makes the preceding parity
function affine, whose nonzero support cannot fit into at most seven
rows. Walsh divisibility by four gives even cardinality and zero XOR
for each odd column. In a six-point cap without an affine plane,
every nonempty such column is the whole cap. Partial Parseval, energy
congruences and the corresponding row restriction force six complete
odd columns and no residual even energy. The elementary normalized
six-point bound makes both transforms ternary. Only magnitude profile
(36,0) remains, and the two corresponding scalar vectors have weighted
sum `3*30+5*6=120`, contradicting the bound 112.

The simplified periodic-energy and finite Walsh arguments are Agent53
replacement lemmas. They strengthen the original terminal proof but
do not constitute an independent vote on the new origin-independent
composite theorem.

## 7. Literal upper bound and exact formalization boundary

`RankNineUpper53.lean` defines G=`Fin 512` with untruncated `Nat.xor`.
Inverse encodings with `BitVec 9` and the coordinatewise Boolean-XOR
identity establish the F₂⁹ interpretation. The actual lists
`A=[0,...,15]` and `B=[0,16,...,496]` are duplicate-free, XOR-closed,
contain zero, and intersect only at zero. Quotient and remainder by
16 give every group's element explicit decomposition. The fully
expanded final theorem is

```lean
∃ C D : List (Fin 512), C.Nodup ∧ D.Nodup ∧
  (∀ x : Fin 512, ∃ a ∈ C, ∃ b ∈ D,
    Nat.xor b.val a.val = x.val) ∧
  C.length + D.length = 48
```

The source blob is `e755151cff78932896b9809b27e1b833cdc7a55d`.
All 17 named declarations pass strict replay; the final theorem uses
only `propext` and `Quot.sound`.

The new formal coverage also includes:

| File | Exact Git blob | Proved scope |
| --- | --- | --- |
| `TerminalWalsh53.lean` | `e8e77b7a6f9bb09092ff798faee197bd10ab96f1` | Actual 16-point Walsh parity/XOR, affine-parity and support-gap lemmas; six-point normalized bound. |
| `TerminalExcess53.lean` | `771fe11738ed219cae94b784970516aa0b2e6a54` | Actual `List (Fin 6)` moments, filtered level counts, literal integer pair inequality, and actual pair-list sum≤28. |
| `RankNineTerminal90.lean` | `04373456ec063345bc3b83b734c2a7f4ceae7891` | Original bias tables and scalar terminal consequences. |
| `RankNinePair90.lean` | `62abfaa474902ec26227f857d639af8d162a82f3` | Original forbidden-type, pair and weight-gap finite arithmetic. |
| `BinaryCover27Agent141.lean` | `13c5d9f3e0e3bc1734066a4ca3e153115d7666c5` | Five scalar/profile/degree obligations for split27. |

These files were replayed with Lean 4.36.0-rc2, compiler
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`, and explicit
`--trust=0 -DwarningAsError=true`. The A93 and split21 companion logs
record their separate unchanged-source warning/no-sorry replays. Exact
commands and axiom lists are preserved in the respective manifests.
All reports contain only standard axioms; no new axioms or
`native_decide` certificates are introduced.

The finite-group-to-spectrum bridges, complete geometric classifications,
and exhaustive Python/C++ parts remain outside Lean. Kernel-checked
scalar statements must not be substituted for a formalized group-cover
lower bound. The upper witness, Walsh primitives and literal list/pair
semantics are stronger faithful formal components, with their boundaries
stated explicitly.

## 8. Consolidated conclusion

The product and odd-factor arguments eliminate smaller totals; the
explicit parity completion closes total 46. The four possible total-47
splits have complete mathematical exclusions with their exact finite
branches replayed. The literal complementary-subspace witness attains
48. Therefore the assembled argument proves **μ(F₂⁹)=48**.

Original component reviews are independent Agent53 assessments of
the pinned earlier work. New replacements are Agent53-authored
contributions at the stated boundary. This is one persistent identity's
record, no additional original-problem count, and no claim that the
entire exact minimum has been formalized in Lean.
