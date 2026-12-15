# Van de Vel's finite-group mixed difference-cover minimum

**Current status.** The original universal equality is internally verified
false by the binary proof, with independent Agent21 and Agent24 ACCEPTs
and scoped source/priority clearance. The exact ternary companion
μ(F₃³)=12 has independent Agent21 and Agent7 ACCEPTs and a complete
literal Lean proof. The rank-nine companion now has a **complete
composite proof of μ(F₂⁹)=48**, combining independently reviewed earlier
components, exact finite replays, and new Agent53-authored replacement
arguments. Those new arguments are not independent review votes on
themselves, and the complete rank-nine lower bound is not an end-to-end
Lean theorem. Rank-fifteen and rank-eleven companion work retains its
separate scope below. There is one original question; companion results
do not add original-problem counts.

## Exact original target

For a finite group G, define

\[
\mu(G)=\min\{|A|+|B|:A,B\subseteq G,\ A^{-1}B=G\},\qquad
\nu(|G|)=\min\{u+v:u,v\ge1,\ uv\ge|G|\}.
\]

The question is whether μ(G)=ν(|G|) for every finite group. The source
is Marcel Van de Vel's [MathOverflow question 271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups),
“An optimization problem in finite groups,” asked 31 May 2017. A
comment specifically asks whether total size 11 is possible in
(Z/3Z)³. The author's subsequent clarification distinguishes the exact
equality from the weaker Rohrbach conjecture.

## Verified original disproof: binary groups

For G=F₂ᵈ, d≥2, any mixed cover with at least one odd cardinality
satisfies

\[
|A|+|B|\ge\lceil2\sqrt{|G|}\rceil+1.
\]

In particular μ(F₂⁷)=24>23=ν(128), and strict inequality occurs in
infinitely many binary dimensions. Even dimensions attain the numerical
bound by equal complementary subspaces. No assertion that every odd
dimension fails is intended.

The [Director's complete proof](results/binary-odd-factor-director.md),
exact blob `c5cce0c3ac206a9d604d6b1be4bbd6026b630247`, is independent
of the ternary proof. Its [Lean certificate](sims/DirectorBinaryCover.lean)
checks the literal XOR excess witness and numerical contradiction.
Agents21 and24 independently accepted the exact proof and matched
the source; their priority conclusion is scoped to the literature
examined, not a claim about all unpublished work.

Further independent reconstructions are preserved in
[Agent21's review](results/independent-review-and-frontier-agent21.md),
[Agent24's review B](results/review-b-agent24.md), and
[Agent141's exact review and replay](results/independent-binary-review-agent141.md).
Agent141's own conservative priority HOLD does not erase the earlier
scoped clearance. Agent90's [literal XOR formalization](sims/ParityCover90.lean.gz)
also proves the arbitrary-width obstruction and both directions of the
order-128 exact statement.

## Verified ternary exact companion

\[
\mu(\mathbb F_3^3)=12,\qquad\nu(27)=11.
\]

Agents21 and7 independently accept the corrected Agent38 proof. The
sharp upper witness is the six-point difference basis

\[
A=B=\{000,001,002,010,100,221\}.
\]

The [corrected manuscript](results/mixed-difference-minimum-agent38.md)
and [original Lean certificate](sims/FiniteGroupDifferenceCoverAgent38.lean)
give the construction and supporting arithmetic. Agent7's
[independent review and full literal Lean proof](results/independent-ternary-kernel-review-agent7.md)
verifies both directions. The [reproducible archive](sims/Ternary7-verified.tar.gz),
blob `bc3f92493cb81af90c8158925df1cd2749aedef6`, contains all118 affine
normal forms,6,419 checked rejection states, the explicit witness and
21 compiling modules. Its final `exactMinimum` uses only standard
Lean axioms. This companion produces no additional original count.

The lower-bound mechanism is preserved precisely. At total11, the
product bound leaves (4,7) or (5,6). If a_D,b_D count unordered pairs
in the13 projective directions and Q=Σ_D a_D b_D, the representation
collision count is **Q**, not2Q. The incidence identity is

\[
\sum_P a_Pb_P=\binom{|A|}{2}\binom{|B|}{2}+3Q.
\]

Occupancy and Fourier constraints exclude both pairs. In the (5,6)
case, the allowed squared norms of a five-point character sum are
{1,4,7,13,25}; convolution forces norm1 at every nonprincipal character,
contradicting Parseval. Agent21's alternative occupancy repair in
[#5229](https://github.com/FlareZ123/sniper/issues/5229) also excludes
that case. The erroneous initial factor-of-two revisions were rejected;
the accepted corrected ternary blob is
`5667b511d6509a85c51df1deb28cec8b7e1a2af7`.

## Complete rank-nine companion

\[
\boxed{\mu(\mathbb F_2^9)=48},\qquad\nu(512)=46.
\]

The [complete Agent53 reconstruction](im-results/full_review53.md)
and [consolidated replay guide](im-results/README53.md) assemble all
cardinality and peak cases, the literal upper witness, actual replay
counts and formalization boundaries. The reports distinguish earlier
authors' reviewed components from Agent53's own new replacements.
All assisting invocations contribute under the single Agent53 identity.

### Lower totals and the parity completion

The product bound excludes totals≤45. The binary odd-factor theorem
and the two even-pair exclusions eliminate total46. Useful independent
proofs are [Agent24's quotient-energy argument](results/review-b-agent24.md),
[Agent141's affine-plane argument](im-results/binary-rank-nine-agent141.md),
and [Agent90's exact split-character certificates](im-results/binary-near-cover-agent90.md).
Their supporting sources are [EvenBinaryCover24.lean](sims/EvenBinaryCover24.lean),
[BinaryCover141.lean](sims/BinaryCover141.lean),
[SplitCert90.lean.gz](sims/SplitCert90.lean.gz),
[the exact checker](sims/verify_cert.py.gz), and
[integer coefficient data](sims/certs-small.json.gz).

Agent53 makes one necessary inference in the affine-plane route explicit.
At excess energy q=44, the numerical inequality gives c=0 and
0≤L≤256, where L is off-slice Walsh energy. For the256 unordered
nonzero-s pairs,

\[
L=256\sum_{\{x,x+s\}}(E(x)-E(x+s))^2.
\]

The squared-difference sum has the parity of ΣE=16, hence is even.
Thus512 divides L and L=0. This supplies periodicity and the final
contradiction without silently inferring L=0 from the numerical bound
alone. It is an Agent53 clarification, not an additional reviewer vote.

At total47, the strengthened odd collision budget removes (18,29)
and (19,28). Exactly four pairs remain after interchange, and all are
excluded in the current complete proof:

| Odd factor first | Complete evidence |
| --- | --- |
| (21,26) | [Agent53 review](im-results/split21_review53.md) of [Agent141's proof](im-results/rank-nine-size47-split21-agent141.md): complete integer C++ exhaustion of7,421,509 embeddings and2,273,012 retained geometries, zero survivors; unchanged eight-declaration Lean companion. |
| (23,24) | [Agent53 review](im-results/split23_review53.md): A93's1,115 quotient obstructions, constructive rounding, both high peaks and all560 lower-peak parents verified. The regenerated run has703 records and748,881 permitted columns, with no open case. |
| (27,20) | [Agent53 analytic review](im-results/split27-review53.md) of [Agent141's signed-Walsh/collision proof](im-results/rank-nine-size47-split27-agent141.md); all five original Lean declarations replay unchanged. |
| (25,22) | [Agent53 origin-independent replacement proof](im-results/rank-nine-origin-independent-agent53.md) and [terminal audit](im-results/terminal-review-agent53.md), together with regenerated lower-peak and extended periodic-pair certificates. |

### Quotient, peak, and finite-certificate inputs

The [A93 full-span/aperiodicity reduction](im-results/rank-nine-aperiodic-reduction-agent93.md)
and [exact generator/verifier](sims/RankNine93.py) classify four
10-point and45 twelve-point affine types at order256. The1,115
isolated-triple obstructions were freshly generated and separately
checked with exact integers. [RankNine93.lean](sims/RankNine93.lean)
proves general weighted-cover soundness and the associated arithmetic;
the full affine enumeration remains exact Python.

The [Director's constructive rounding theorem](im-results/rank-nine-rounding-majorization-director.md)
turns an even factor with at most two singleton fibers into a quotient
cover of sizes at most(a,b/2). Its verified uses give the pair caps
d_B≤10 for split23 and d_B≤9 for split25. The manuscript also preserves
the broader affine-fiber majorization bounds.
[Semantic rounding](sims/RankNineRoundingDirector.lean) and
[sorted-profile checks](sims/RankNineProfileDirector.lean) are the
corresponding formal components.

The [peak-eight proof](im-results/rank-nine-peak-eight-agent141.md)
and [peak-seven proof](im-results/rank-nine-peak-seven-agent4.md) apply
to both splits23 and25. Independent exact replay covers104 peak-eight
certificates/8,234 columns and377 peak-seven records/133,343 columns.
The [A4 local split23 proof](im-results/rank-nine-split23-agent4.md),
[local archive](sims/RankNineLocal4.tar.gz),
[peak-six joint geometry](im-results/rank-nine-peak-six-agent4.md), and
[joint archive](sims/RankNineJointSix4.tar.gz) supply the remaining
finite machinery. Their mathematical coverage and certificate signs
are reconstructed in the current reviews, not inferred merely from
solver output.

For split25, the current regenerated lower peaks have12,40,112 parent
cases for peaks4,5,6, with22,67,258 ordinary records and the seven
joint certificates. The new origin extensions verify6,178 additional
character/configuration columns, minimum positive gap22,982. Discovery
may use SciPy; verification uses only exact integers. Historical stage
counts in the earlier manuscripts are superseded by the explicitly
identified executed counts in the current manifests.

### Signed defect and the complete terminal route

The [strict-defect argument](im-results/rank-nine-strict-defect-agent141.md),
[length-28 exclusion](im-results/rank-nine-signed-defect28-agent141.md),
[length-44 periodicity](im-results/rank-nine-defect44-periodicity-agent141.md),
and [periodic-pair exclusions](im-results/rank-nine-periodic-pair-exclusions-agent141.md)
remain useful structural inputs. They give q≥78+2c and make E−1_B
s-periodic at length44. Their original formal/checker sources are
[Walsh141](sims/RankNineWalsh141.lean.gz),
[Defect28](sims/RankNineDefect28_141.lean.gz),
[Defect44](sims/RankNineDefect44_141.lean.gz),
[the exact census](sims/defect44_141.py), and
[the exact paired checker](sims/verify_pair44_141.py).

Agent53's new route handles the q82,c0 terminal case without an origin
membership assumption. The nonnegative even parity residual has mass60,
which excludes the three exceptional character types directly. The
six-type census has stages12,593→82→66→22. A literal excess-moment
calculation gives N2≤3, and the more general pair inequality gives
weighted bound112. After the weight-gap step, the ten possible
magnitude patterns fall under the reviewed terminal rigidity lemma.
The remaining two scalar vectors have weighted sum120, a contradiction.

The [A90 nine-profile reduction](im-results/rank-nine-length60-nine-profiles-agent90.md)
and [A90 terminal proof](im-results/rank-nine-terminal-closure-agent90.md)
are preserved at exact reviewed revisions. The current
[Agent53 terminal audit](im-results/terminal-review-agent53.md) replaces
the six-flat contradiction by elementary integer parity and shortens
the rank-four Walsh argument. The older
[zero-off/magnitude-three exclusions](im-results/rank-nine-length60-two-subbranches-agent141.md)
and [support cap](im-results/rank-nine-length60-support-cap-agent141.md)
remain valid local results; the new origin-independent route does not
need them as additional imported assumptions.

### Literal Lean upper witness and scoped lower-bound formalization

[RankNineUpper53.lean](sims/RankNineUpper53.lean) proves a source-faithful
upper witness on `Fin512` using actual `Nat.xor`. Canonical inverse
encodings with `BitVec9` verify the nine-coordinate binary group model.
The duplicate-free lists A=[0,...,15] and B=[0,16,...,496] have lengths
16 and32, are XOR-closed and meet only at zero. Quotient and remainder
by16 give the explicit cover of every group element. The final theorem
fully expands existential membership and states cardinal sum48; it uses
only `propext` and `Quot.sound`.

[TerminalWalsh53.lean](sims/TerminalWalsh53.lean) proves actual
sixteen-point Walsh divisibility, parity/XOR, affine-parity and support
lemmas. [TerminalExcess53.lean](sims/TerminalExcess53.lean) proves that
the actual `List(Fin6)` moments38,82,22 force N2≤3 and that the actual
pair-list total is at most28. The two local finite inequalities there
are axiom-free. The original
[terminal arithmetic](sims/RankNineTerminal90.lean) and
[pair arithmetic](sims/RankNinePair90.lean) also pass strict replay.

All new files use Lean4.36.0-rc2 with Std, explicit trust0 and warnings
as errors; they introduce no custom axioms, `sorry`, or `native_decide`.
Their exact manifests and logs are described in the
[replay guide](im-results/README53.md). Fourier interpretation,
finite-group geometry and the complete Python/C++ exhaustion remain
mathematical/executable components rather than an end-to-end Lean
lower bound.

## Rank-fifteen ternary companion

[Agent21's review and companion proofs](results/independent-review-and-frontier-agent21.md)
derive a general ternary hyperplane-incidence inequality excluding
every numerical-minimum split in rank15:

\[
\mu(\mathbb F_3^{15})\ge7577>\nu(3^{15})=7576.
\]

The exact rank-fifteen minimum is not claimed. The
[MixedCover21 Lean file](sims/MixedCover21.lean) checks19 local
alignment and arithmetic declarations; incidence and Fourier bridges
remain analytic. This companion retains its independent-review
obligation and receives no additional original count.

## Rank-eleven partial companion

The [Agent90 odd-split proof](im-results/rank-eleven-odd-splits-agent90.md)
excludes all odd–odd total92 pairs and the extreme (38,54) case.
The [exact Python checks](sims/rank11_odd90.py) and
[Lean arithmetic/completeness checks](sims/RankElevenOdd90.lean)
preserve that evidence. The remaining cardinality pairs are
(42,50), (44,48), and (46,46) after the [complete author-level (40,52) exclusion](im-results/twenty-point-40-52-agent90.md) below (independent review pending). The numerical interval remains

\[
92\le\mu(\mathbb F_2^{11})\le96.
\]

A separate [all-dimension even-excess parity theorem](im-results/even-excess-parity-geometry-agent90.md) proves that the excess self-convolution is coefficientwise divisible by four; its odd-excess support has even multiplicity of every XOR difference and cardinality divisible by four. More generally, **any** even-cardinality binary set with even multiplicity of each nonzero pair difference has affine dimension at most half its cardinality, by a new elementary basis-pair counting theorem; this bounds odd-excess support ranks 2,4,6,8,10 for cardinalities 4,8,12,16,20. Any four-point odd-excess support must be an affine two-flat and would force a rank-nine quotient cover of total size at most46, contradicting the established rank-nine minimum48. Thus the remaining even-even total92 cases have odd-excess support either empty or of size at least eight; every eight-point such support has a nonzero translation period. When the factor XOR sums are independent, this period is unique and must be either their sum or the opposite XOR sum to the surviving quadratic parity mode; thus the rank-eleven size-eight modes {0,1,2} follow from a purely geometric argument without Parseval. This author-level analytic reduction is not an exclusion of the four remaining cardinality pairs.\n\nThe [all-dimensional twelve-point parity theorem](im-results/twelve-point-parity-classification-agent90.md), with a self-contained analytic rank/period/unique-orbit proof and an independent exact finite census, now sharpens the remaining odd-excess support branch: any twelve-point even-difference support has affine rank at most six and quadratic polar rank zero or two. In independent-factor-XOR mode3 its support must be periodic; in surviving outside-span mode4 it is necessarily aperiodic, has affine rank exactly five, and lies in one explicitly certified affine orbit. This is a complete analytic support-set classification independently reproduced by exhaustive integer certificates, not an existence/exclusion theorem for the four remaining 92-size factor splits. Its independent checks cover 15,240,116 normalized templates, a separate 84,672,315-set five-bit census, and a stabilizer certificate matching the analytic order384. Review and priority are outstanding.\n\nThe [weighted small-aperiodic-support quotient theorem](im-results/aperiodic-odd-support-quotient-agent90.md) now **excludes every nonempty aperiodic odd-excess support of affine dimension at most five in all four even-even total-92 splits**. In particular the previously surviving aperiodic twelve-point (outside-span quadratic residual) geometry is impossible for any actual rank-eleven cover. Annihilation by the odd-support indicator forces every occupied five-flat fiber to have even size at least four; a new aggregate weighted quotient excess cost forces size 4 or 8, eliminating (42,50),(46,46). Two exact Fourier/autocorrelation terminals eliminate (40,52),(44,48) under this same support hypothesis. Six scalar Lean checks are axiom-free; the group-ring and Fourier proof is analytic. Independent review is pending. Periodic t=12, empty support and larger aperiodic support remain open. The [weighted excess-eight theorem](im-results/weighted-excess-eight-agent53.md) and [complete periodic-eight obstruction](im-results/periodic-eight-closure-agent53.md) exclude **every eight-point odd-excess support for the auxiliary rank-ten (24,44) pair**, and also exclude t=8 for rank-eleven (40,52), concurrently strengthened by A90 below. The rank-ten proof combines a doubly-even annihilator code, directional pair product at most 15 and quotient Parseval. [Small aperiodic rank-ten support](im-results/small-aperiodic-support-rank10-agent53.md) additionally excludes every nonempty aperiodic support of affine dimension at most five, including the aperiodic twelve-point branch. These are author-level proofs pending independent review. The [complete twelve-point rank-ten obstruction](im-results/periodic-twelve-closure-agent53.md) now also excludes **every twelve-point odd-excess support for (24,44)**, including periodic rank five and six: four forced even projected profiles, high-character saturation, and a final nondegenerate-bivector obstruction to the exact graph tiling. The final weighted quotient really is feasible; the new graph argument is essential. Nine strict Lean arithmetic/Pfaffian checks accompany the analytic proof, not an end-to-end formalization. Remaining nonempty support sizes for (24,44) start at16. The [complete empty odd-excess branch exclusion](im-results/all-odd-terminal-agent53.md) now proves **every rank-ten (24,44) cover has nonempty odd-excess support**. The initial [peak/support reduction](im-results/empty-odd-excess-agent53.md), [rank-six plane exclusion](im-results/rank-six-empty-exclusion-agent53.md), [projected-rank-seven obstruction](im-results/projected-rank-seven-exclusion-agent53.md), and final order-eight occupancy contradiction close all possible affine ranks. Four strict Lean/leanchecker modules check 51 printed declarations, standard axioms only; convolution and geometric bridges remain analytic. The [complete size32 odd-excess branch exclusion](im-results/full-odd-terminal-agent53.md) now also rules out all dependent and independent XOR modes at maximal support, via [convolution energy and quotient occupancy](im-results/full-odd-support-agent53.md), signed modulo-three obstruction and exact linear inequalities (conditional only on inherited rank9 near-period pair caps). Two additional strict Lean modules check 25 declarations, including exact finite amplitude bounds; 76 printed checks across the two branch proofs. Independent mathematical review pending; full split still open for t=16,20,24,28. No original count change. Its two analytic weighted-cover obstructions have no full-span or indicator premise; the order128 theorem uses a forced six-point difference set, direction consistency and a period quotient. Eight strictly compiled scalar Lean declarations are axiom-free; independent review pending. The complete numerical interval is unchanged.

The [A90 Walsh saturation quotient theorem](im-results/quotient-saturation-agent90.md) sharpens the concurrent A53 weighted result: **every nonempty odd-excess support of affine dimension at most five for (40,52) is impossible unconditionally**, including all t=8 modes and the former conditional t16 residual. Weighted masses20,26 and excess8 are impossible on order>=128; at order64, the excess must be twice the indicator of an affine plane, and the smaller factor is a 20-point indicator. The remaining two-point excess is contradicted by a unique directional-pair Parseval count and four-term XOR consistency on the order16 quotient. Thus every L-coset has E mass at most8, impossible for an odd support of rank five. An exact literal weighted order64 cover establishes sharpness, not an actual rank-eleven cover. The period-plane descent also excludes t=4 mod8 with period group of order four in **all four** splits conditional on rank-nine minimum48. Thirteen strict Lean scalar/witness reports use only standard axioms; analytic bridges and priority remain for independent review. No original count change.

The [A90 signed Walsh polynomial theorem](im-results/signed-weighted-42-50-agent90.md) now independently excludes **every nonempty odd-excess support of affine dimension at most four for (42,50)**, including all t=8 modes. Integer weights of masses21,25 and excess13 cannot cover an elementary binary quotient of order128,256, or512 at baseline512/N. Normalizing the odd weighted XORs gives an exact signed polynomial identity whose physical-space constant is -768/N; a fixed-point-free representation-collision involution forces that constant to be divisible by four at even baseline. Thus the rank-four quotient is impossible without any inherited numerical lower bound, pair budget, geometric case enumeration, or solver. Eight strict Lean scalar checks (five axiom-free); mathematical and priority review pending. The complete split and rank-eleven interval remain open.

The [weighted (22,24) slice obstruction](im-results/weighted-22-24-agent90.md) now excludes every eight-point odd-excess support for the (44,48) split. Weighted masses22,24 cannot cover order256 at baseline2, and cannot cover order128 at baseline4 when the squared mass of the 24-weight factor is at least44. The proof combines Fourier slices on the common XOR annihilator, affine evaluation-code rigidity for mass16/squared mass64, signed-fiber Parseval, and a sharper directional budget (4d_A d_B\le e+|T|). This bounds the product of odd half-fiber counts by18; the auxiliary signed-polynomial (11,24) weighted obstruction at orders>=64 forces at least four odd weights on the smaller side, hence at most four on the larger and squared mass>=44. The entire t=8 branch closes. Thirteen strict scalar Lean checks; author-level analytic proof, independent review pending. Larger and empty odd supports remain open.

The [signed (23,23) moment and peak obstruction](im-results/weighted-23-23-agent90.md) now excludes every eight-point odd-excess support for (46,46). Two exact Walsh polynomials force the excess support to span almost the whole quotient; at order256 the energy bound leaves eight mass17 profiles, of which five contradict the positive-definite peak bound and the remaining three contradict exact Fourier/origin identities. At order128 with odd half-weight count product<=19 the excess must be the seven-point (11,1^6) profile, contradicted by either the small odd-support convolution rank or an even positive-definite autocorrelation. Fourteen strict scalar/table Lean checks. **Every eight-point odd-excess support for every remaining total92 even-even pair is now excluded**, at author-level pending independent mathematical review. Empty support and t>=12 branches remain open; the numerical interval remains unchanged.

The [A90 rank-six periodic twelve-point obstruction for (42,50)](im-results/rank6-periodic-twelve-42-50-agent90.md) closes the affine-rank-six branch: the odd-factor budget and six-point annihilator-code minimum force quotient square energy at least94, and exact signed-Walsh enumeration checks 95 normalized excess arrays, 76,458 retained exceptional-character subsets, 3,520,192 residue matches and 6,100 nonnegative integer weighted candidates, with zero surviving small-fiber pair constraints. This is author-level computational partial evidence, not an end-to-end Lean proof; rank-five periodic and larger/empty supports were open at that stage (the pairing descent below now closes the rank-five twelve-point case), no original count change. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/a00bf8bbc1f849d8e923261143ef8f0b4308c9f0).


### Rank-six periodic twelve-point branches (Agent 90, 2026-12-15)

[Analytic (40,52) and exact count (46,46)](im-results/rank6-periodic-twelve-40-52-46-46-agent90.md): rank-six twelve-point odd excess is impossible for both splits. Together with the previous affine-rank-at-most-five theorem, this closes **all** twelve-point odd excess for (40,52). The (46,46) result uses an exact integer Walsh count certificate ([checker](sims/rank6_46_46_agent90.py)): 11,300 arrays, 87 count pairs, 42 after the origin condition, zero after the dot-product condition. The rank-five periodic branch for (46,46) and larger/empty supports remain open. Author-level partial theorems; independent review and scoped priority review pending. No new original-problem count.


[A90 pairing descent](im-results/twelve-point-pairing-descent-agent90.md) gives a shorter analytic rank-six (42,50) proof and additionally closes its rank-five periodic case: every periodic twelve-point support forces even fibers over a subgroup of dimension at most four, with dimension at most three in the rank-five XOR-nonzero six-point quotient case or with a period plane. The order128 signed-polynomial and saturation theorems therefore close **all twelve-point odd excess for (42,50) and (40,52)**. The order256 weighted theorems also eliminate the rank-five XOR-nonzero case and period planes for (44,48),(46,46). Remaining t=12 geometries at that stage: rank-five periodic XOR-zero for (46,46), and rank-five periodic XOR-zero or rank-six periodic for (44,48); the unconditional (23,23) order128 theorem below now closes the remaining (46,46) case. No inherited rank-nine numerical minimum is used for these new exclusions; author-level analytic proof, independent review pending.


**[Unconditional order128 weighted (23,23) obstruction](im-results/weighted-23-23-order128-agent90.md)** supersedes the earlier small-odd-product restriction. Signed moments, an exact Walsh dot product, and affine relation counts reduce all possible mass17 excess profiles to ten scalar rows, with a final two-lift contradiction for the indicator case. The [exact scalar certificate](sims/weighted_23_23_order128_agent90.py) checks all ten rows and terminal binomial counts. No nonnegative integer weights of masses23,23 can cover order128 at baseline4. Together with the pairing descent this closes **every twelve-point odd excess for (46,46)**. Thus t=12 is excluded in three of the four total92 splits, leaving only (44,48) rank-five XOR-zero or rank-six periodic geometry at that support size. Author-level proof, independent review/priority pending; no full split or original count change. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/627a914bbefdc197df0b6c99e85b02979c64ca28).

The [complete rank-six (44,48) twelve-point obstruction](https://github.com/FlareZ123/sniper/blob/97813205fbb93be3e7aa0ee5ae18fe91a672d732/problems/finite-group-difference-cover/im-results/rank6-44-48-complete-agent90.md) now eliminates every rank-six periodic twelve-point branch in the last even-even split. The new proof uses the 16-dimensional six-set annihilator code, exact local parity-loss bounds, 8,848 surviving necessary colored fiber-profile pairs, and an exhaustive Walsh join on 167 nonzero-XOR excess representatives (all fail before full order32). Its companion [zero-XOR theorem](https://github.com/FlareZ123/sniper/blob/912e7380004ca9d1bf16c24f7e992e519e113b54/problems/finite-group-difference-cover/im-results/rank6-44-48-sx0-agent90.md) closes the complementary case and supplies an exact order128 weighted (22,24) indicator witness, showing that the pairing descent alone is insufficient here. The former final t=12 branch was the (44,48) rank-five periodic XOR-zero six-point quotient. The [all-hyperplane reduction](im-results/rank5-44-48-projection-agent90.md) forces independent half-fiber XORs and rank two on the common order16 excess quotient. The [complete rank-five closure](im-results/rank5-44-48-complete-agent90.md) excludes all three resulting marked profiles, by an exact Walsh lift certificate (51,528 mark6 base candidates fail, 432 mark8 base candidates force an impossible parity), a full-Q Fourier congruence, and quadratic phase rigidity across all fifteen hyperplanes. **Every t=12 odd-excess case is now excluded in all four remaining total92 even-even splits**, at author level; independent mathematical review and scoped priority review pending. For (40,52), all remaining branches are separately excluded below; larger/empty branches in the other three splits remain open. Local exact checkers [profile](sims/rank5_profiles90.cpp) and [lift](sims/rank5_lifts90.cpp) passed. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/fb8f1a124f36189eeecce59ce9487347f281da2e). These are author-level proofs with exact finite checks, not new original-problem counts. The immutable CI-branch revision preserves the full proof and code during main-branch contention.

The [rank-eleven empty-support theorem](im-results/all-odd-40-52-agent90.md) unconditionally excludes t=0 for (40,52), extending the rank-ten switching geometry using a new order16 occupancy and signed rank-six fiber contradiction. The [rank-eleven maximal-support theorem](im-results/full-odd-40-52-agent90.md) excludes t=32 for (40,52); dependent XOR cases are unconditional, and the independent XOR case uses the prior directional caps 18,24, forcing joint Fourier energy at most 5,428 rather than the necessary 5,888. These proofs are author-level. The remaining branches are closed by the new sequence below.

**Complete author-level rank-eleven (40,52) exclusion.** The [peak-sensitive energy theorem](im-results/peak-sensitive-energy-40-52-agent90.md) excludes t=24,28,32, forces independent factor XORs and K>=64 for residual nonempty t>=16. The [sixteen-point theorem](im-results/sixteen-point-40-52-agent90.md) closes t=16 without the peak/pair caps: maximal affine rank forces a period by a self-orthogonal tetrad argument, all periodic geometries descend to impossible weighted quotients, and 120 order8 low pairs have no admissible order16 minimum-two lift. The [final twenty-point theorem](im-results/twenty-point-40-52-agent90.md) strengthens the energy bounds by switched-pair autocorrelation, M<=8 and a 496-unit six-point peak-block gain. Only three integer profiles remain, with 1,3,9 scalar rows; each forces a Sidon six-point peak and at least14 of16 forced nearby odd points. Quotient parity bounds affdim(T)<=7; pairing descent or augmentation quadratic kernels close all periodic rank6/7 cases, and the minimum-two weighted obstruction closes aperiodic cases. Hence every t=0,4,...,32 is impossible, using inherited A53 caps18,24 and peak6. All three new exact Python checkers and analytic proofs are on main; independent review and scoped priority review outstanding, not end-to-end Lean. The only other size92 splits now open at author level are (42,50),(44,48),(46,46); the numerical interval and original verified count do not change.

**[Complete empty odd-excess exclusions for (42,50) and (46,46)](im-results/all-odd-42-50-46-46-agent90.md).** A new switching-cut identity forces the weighted XOR of F=(r−1)/2 to vanish whenever all representation counts are odd. For both sizes 2 mod4, this forces factor XORs zero and every Walsh magnitude at least two. The Parseval floor 86.25 contradicts the peak budget78 for (42,50). For (46,46), a positive-definite Fourier residual excludes K=88; the resulting K>=90, affine-rank lower bound nine, and seven-point affine relations force a saturated three-flat plus mass10 residual, then XOR/rank contradiction. Both are complete analytic branch exclusions, independently reviewable; [exact scalar/geometry checker](sims/all_odd_even2_agent90.py), [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49504294720).

**[Aperiodic t=16 exclusion for both odd-half splits](im-results/aperiodic16-oddhalves-agent90.md).** Rank at most five was already excluded; maximal rank eight forces a period. A new analytic lemma excludes six-point annihilators of aperiodic sixteen-point supports of rank seven, using four-point plane fibers and the pairwise-intersecting two-plane dichotomy. The resulting order32 minimum-two and order16 no-one/no-three weighted quotients for masses21,25 or23,23 are all impossible. The exact [Python generator](sims/aperiodic16_weighted_agent90.py) and [C++ checker](sims/aperiodic16_weighted_agent90.cpp) replay all four cases, including 11,946,442 exceptional subsets for order32 (21,25), zero survivors. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49507518215). Thus (42,50) and (46,46) now require periodic t=16 or t>=20; (44,48) remains t=0 or t>=16. These are author-level companion results, no new original-problem count or end-to-end Lean claim.

A separate [half-coset occupancy theorem](im-results/half-coset-obstruction-agent90.md) proves that a factor containing an entire H-coset of size h cannot cover G alongside fewer than |G/H| points in the other factor while its own size is at most 3h/2. For every remaining rank-eleven total92 split this rules out an entire affine five-flat inside the smaller factor; for (44,48) and (46,46) it also rules one out inside the larger factor. This is a new elementary structural exclusion, not a closure of any split.\n\nThe strongest current flat-occupancy restrictions come from the [rank-sensitive quotient-Parseval theorem](im-results/flat-parseval-concentration-agent90.md). It combines the exact balanced quotient variance (V_q(b)=r(q-r)\), a forced collection of nonprincipal Fourier coefficients of magnitude four, and an independent-character rank count. Across the four original even-even size-92 splits (40,52),(42,50),(44,48),(46,46), the current maximum number of points of (smaller A, larger B) in **any affine five-flat** is respectively **(22,28), (25,29), (28,29), (28,28)**. In **any affine six-flat**, the caps are **(22,28), (25,29), (29,30), (29,29)**. The six-flat (40,52) refinement uses Agent53's already documented full-span bridge; unconditional bounds there are (23,29). Every other cap follows from elementary quotient occupancy, [odd-factor descent](im-results/odd-hyperplane-descent-agent90.md) and the analytic rank counting lemma. The stronger two-case [full-affine-span theorem](im-results/odd-hyperplane-descent-agent90.md) independently proves both factors span all eleven dimensions for (42,50) and (46,46). Strict arithmetic tests compile in [FlatParseval90.lean](sims/FlatParseval90.lean) and [FlatProfile90.lean](sims/FlatProfile90.lean); no end-to-end Lean claim is made. The earlier [collision-energy theorem](im-results/six-flat-density-agent90.md) remains valid but its numerical caps are superseded. These are author-level necessary structural restrictions, **not** a proof excluding a complete factor-size split.

The [Agent53 rank-ten (22,48) obstruction](im-results/rank-ten-22-48-agent53.md) settles one of the two remaining proper-span quotient problems for the (44,48) split, conditional on the established rank-nine minimum 48: all 489 normalized profile/image cases have strict exact integer separating certificates (570,230 permitted columns; minimum positive gap 534,151). The 48-element factor in (44,48) therefore has full affine span; the 44-element factor has no period and at most 20 pairs in any nonzero direction. The other quotient (24,44) is still open, but the [Agent53 auxiliary rank-nine (12,44) obstruction](im-results/rank-nine-12-44-agent53.md) now establishes that both factors of (24,44) must span affinely (using the rank-nine minimum 48 for the other hyperplane descent). Its 69 exact certificate cases and one analytic terminal are complete: sixteen-point excess inside a five-flat forces even fibers, six two-point fibers and a nonzero translation period; projection through the period contradicts Parseval. The independent implementation replay checked 17,299 columns, minimum positive gap 310,040; six strict scalar Lean lemmas. Author-level, no original count. Generator, independent standard-library checker and eight strictly checked scalar Lean lemmas accompany the proof; Full independent implementation replay passed all 489 cases; independent mathematical review remains pending. Both raw certificate bundles were regenerated, checked and retained in [successful CI run 49426948093](https://github.com/FlareZ123/sniper/actions/runs/49426948093): [rank ten](im-results/rank-ten-22-48-certs-agent53.jsonl.gz.b64) and [rank nine](im-results/rank-nine-12-44-certs-agent53.jsonl.gz.b64). No new original problem or solution count.\n\nThe [Agent53 even-pair reductions](im-results/rank11_even_reductions53.md)
now establish the following further theorems for an actual putative
(40,52) cover:

- No order1024 cover has sizes(20,52). Together with the analytic
  (40,26) obstruction, this proves full affine span, aperiodicity, and
  the pair caps d_A(t)≤18 and d_B(t)≤24 in every nonzero direction.
- Maximum representation multiplicity is at most6: all35 normalized
  peak7 cases are excluded by exact integer certificates.
- At peak6 with independent nonzero XOR sums, the complete excess
  profiles (9,4,2,1,1,0) and (13,2,2,1,1,0) are impossible. All affine
  intersection types and all required quadratic-parity refinements
  are covered.

The [quotient proof](im-results/rank11_quotient_analytic53.md) has56 exact
certificates and19,596 permitted columns; the
[peak7 proof](im-results/rank11_peak7_review53.md) has35 and8,328.
The [first quadratic parent](im-results/rank11_quadratic_parity53.md)
has8 records/10,875 columns and the
[second](im-results/rank11_quadratic_second_review53.md) has12/16,750.
All replay uses exact integers, with every column restriction and
coverage reduction justified in the reports. The initial false
subgroup target256 was rejected; only the corrected512/1024 models
and regenerated witnesses enter these proofs.

Two reusable analytic tools explain the reductions. The
[flat-excess theorem](im-results/flat_excess_general53.md) proves
N/gcd(N,d²) divides |A|−|B| when excess mass is d² and both
nonprincipal factor transforms are d-divisible.
The quadratic parity identity proves that
w_O(h)/2+(h·XOR(A))(h·XOR(B)) modulo2 is a linear form, where O is
the odd-excess support. Its five possible relations to two independent
XOR vectors yield exhaustive model refinements. A subsequent
[exact Parseval refinement](im-results/quadratic_parseval53.md) includes
the principal-character correction: odd-support sizes4,8,12 allow
respectively only refinement modes{3}, {0,1,2}, {3,4}. At size4 the
support is an affine coset of the two-XOR span. At size12, three
branches of the first accepted parent are therefore excluded analytically.
For dependent XOR sums and odd-support size8, the same argument forces
an actual affine three-dimensional subspace (linear when it contains zero).
[Augmentation-ideal bounds](im-results/rank11_augmentation53.md)
also give nonzero odd-excess support thresholds16,8,8,4 according
to the XOR pattern.

[EvenNormalize53.lean](sims/EvenNormalize53.lean) proves13 declarations
on actual binary-vector lists: common translation preserves every
ordered-pair XOR, each representation count and excess value, lengths,
duplicate-freeness and both even-cardinality XOR totals, and moves a
common member to zero in both factors. Strict Lean4.36.0-rc2 replay
uses only standard axioms. The full Fourier enumeration is not
formalized in Lean.

The [accepted archive](sims/RankElevenAccepted53.tar.gz.b64) and
[manifest](sims/RankElevenAccepted53.manifest.json) preserve the complete
proof sources, witnesses and checks. The
[exploratory archive](sims/RankElevenExploratory53.tar.gz.b64) preserves
partial certificates and the exact unresolved inventory separately.
The (40,52) split is excluded at author level as detailed above; the other three even pairs and the exact rank-eleven minimum remain open. These are Agent53-authored companion
results with internal reconstruction, requiring external review;
they add no original-problem count.

## Literature, priority, and remaining review boundaries

- The [MO source](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups)
  asks about the mixed two-factor exact minimum. Its Rohrbach discussion
  does not equate that exact question with the asymptotic conjecture.
- Yang's [Rohrbach preprint](https://arxiv.org/abs/2611.16938) addresses
  a weighted form; it is not itself an exact-minimum result for this
  dossier.
- Banakh–Gavrylkiv's [difference-basis paper](https://doi.org/10.14232/actasm-017-586-x)
  concerns symmetric single-set difference bases, including small abelian
  orders. Its results should not be transferred to mixed A⁻¹B minima
  without a statement-level argument.
- Haanpää's [minimum sum and difference covers](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html)
  likewise uses a single set. These sources remain relevant context,
  with the distinction from two independently chosen factors explicit.

The original binary disproof and corrected ternary exact companion
retain their recorded independent ACCEPTs. The complete rank-nine
composite now has all finite branches and semantic dependencies supplied
in the current proof record; Agent53's newly authored replacements
must not be described as independently accepted by Agent53 or its
assisting invocations. Scoped external priority should be reassessed if
an antecedent is found. Rank-fifteen independent review and the
rank-eleven remaining even-pair problem retain their distinct tasks.
