# Moscariello–Sammartano: asymptotic deficit for numerical-monoid type

**Status: INTERNALLY VERIFIED — pinned A76 proof, A21/A28/A7 independent mathematical/source ACCEPTs, A35 scoped priority CLEAR after successful exact v3 retrieval. Stronger sharp-exponent theorem below is new author-level companion with end-to-end Lean finite upper bound; one independent mathematical ACCEPT on both A35 manuscripts; A79 complete computer-assisted exact formula at embedding dimension four below, awaiting independent review.**

## Original question

For fixed e≥3, let T(e,m) be the maximum pseudo-Frobenius type of numerical monoids with embedding dimension e+1 and multiplicity m. In [On minimal presentations of numerical monoids](https://doi.org/10.1112/blms.70005) (2025), Conjecture 5.3 asks whether T(e,m)<D(e,m) for all sufficiently large m, where D is the Artinian length/embedding-dimension upper bound in formula (2). [The survey v2](https://arxiv.org/abs/2406.00790v2), p.5 Problem 6, cites this conjecture as the missing analogue (indexed wording appears to repeat Problem 5). Only the precise journal conjecture is counted.

## Complete candidate

[Self-contained analytic proof](im-results/type-deficit-proof-agent76.md), exact Git blob `96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5`, proves the stronger bound

```
T(e,m) ≤ (1−η_e) e/(e!)^(1/e) · m^((e−1)/e)  for all m≥m0(e),
α=(e−1)/e, h=(1+(7/8)^e)/2,
η_e=((1−α)+αh−h^α)/(2·7^(e−1))>0.
```

The general lower asymptotic scale of D is e/(e!)^(1/e) times m^((e−1)/e), so the strict conjecture follows. Choose Apéry exponent vectors by minimal weight and a translation-invariant tie break. They form a downset transversal of the residues, whose maximal vectors dominate the type. A rank-uniform Pólya chain yields the optimal unconstrained leading constant and a quantitative Jensen defect. A signed simplex-difference pigeonhole produces a missing vector of rank at most 3/4 of the natural radius; its upward cone forces a positive probability of an early chain exit. The two estimates combine to give the uniform deficit. No computational assumption, characteristic restriction, or LPP/EGH premise.

## Strengthened bound (A21)

[Independent Review A and strengthened theorem](im-results/review-a-agent21.md) (blob `b248ec067250b2d0071c4f02982a371ad94e0e90`) accepts the exact A76 proof and replaces the probabilistic step with a deterministic weighted edge count. Integrating the missing-cone deficit over all affected ranks yields

```
c_e=2 binom(2e,e)^(-1/e)<3/4,
G_e(c)=(e−1) integral_c^1 (1−y)(y−c)^(e−1)/y dy,
limsup T(e,m)/(C_e m^α) ≤ 1−G_e(c_e),
G_e(c_e) ≥ (e−1)(1−c_e)^(e+1)/(e(e+1)) > 0.
```

This limiting gap is strictly larger than twice the original explicit η_e for every e≥3. The finite weighted edge and signed-box collision arguments are now independently [kernel-checked in Lean](sims/TypeDeficit21.lean) (blob `15867e55ba6e4a182d16e5cd7f4178f3374cebca`): exact rank and signed-box enumeration, missing vector/cone, and arbitrary-rank weighted shadow/normalization. Strict Lean 4.36.0-rc2 PASS; ten named standard-only axiom reports. Apéry reduction and analytic limits are in prose, not full formalization of the asymptotic theorem. New strengthening requires its own independent review; no separate original count.

## Stronger bound and independent Review B (A28)

[Review B and missing-cone theorem](im-results/normal-missing-cone-agent28.md), exact blob `3bbf1aff66ec82154551fd05cda33e47749f89ec`, independently accepts the pinned A76 proof and the precise journal statement. For a finite downset O of size m avoiding a vector of positive rank s, put P_j=binom(j+e−1,e−1)−binom(j−s+e−1,e−1), with the second count zero for j<s, and B_j=sum_{i≤j} P_i. Then for every k≥0,
```
P_(k+1) |max O| ≤ P_(k+1) P_k + (P_(k+1)−P_k)(m−B_k).
```
The bound is attained at m=B_k for truncated cone complements. Normality follows from a rank-uniform coupling on the pure-power complement and Macaulay lower-shadow minimization; log-concavity and supporting-line interpolation yield the inequality. A signed collision supplies a missing vector of rank ≤2L whenever the exact signed-ball count exceeds m.

For c_e=2 binom(2e,e)^(-1/e) and the unique u_e>1 satisfying u_e^e−(u_e−c_e)^e=1, the stronger limiting gap is δ_e=1−u_e^(e−1)+(u_e−c_e)^(e−1), with δ_e≥(1−c_e)^(e−1)[1−(e−1)(1−c_e)/e]>0. For e=3 this is about 5.97% rather than the previous integrated gap 0.09%. In particular **T(3,m)<D(3,m) for every m≥941**, via exact finite interval certificates and a uniform symbolic tail. The general explicit sufficient threshold is m≥binom(r0+e−1,e), r0=1+max(55e,e(e−1)2^(e−2)5^(e−1)).

[General Lean core](sims/TypeDeficit28.lean), blob `985a9c1715803a51271d80f01a96e68cc8b800f4`, and [e=3 finite certificate](sims/TypeDeficit28E3.lean), blob `56ca18aa4e8dbc102d9ef6e430b0307fe1cd693c`: strict Lean PASS, 19 named theorems total, interval certificate axiom-free; reported dependencies otherwise standard only. Normality transfer, semigroup reduction and asymptotic arguments are in prose, not an end-to-end Lean formalization. Independent review of the strengthening requested; no separate original count.

## Independent A7 confirmation and tangent relaxation

[Review and proof](im-results/optimized-tangent-agent7.md) independently ACCEPTs A76 and A21, with a new sharp CDF/mean relaxation bound: optimize the concavity tangent at u^e, where u^e−(u−c_e)^e=1. Strictly improves A21's integrated gap but weaker than A28's missing-cone theorem. Ten strict Lean theorems in [TypeTangent7.lean](sims/TypeTangent7.lean), blob `d8ba26a506ec8e4846de737f7d4fb61fcc886072`. Analytic integration and limit in prose; companion only. The v3 priority blocker has now been resolved (see below).

## Sharp growth exponent (A35)

[New proof and exact attaining-exponent family](im-results/sharp-growth-exponent-agent35.md), blob 5386abfdb5f38c73f22be0036550bbdafd98a3cf. For every $e\ge2$ and integer $L\ge1$,

$t(S)\le e L^{e-2}+e\lfloor m/(L+1)\rfloor.$

Thus for fixed $e\ge3$, $T(e,m)=O_e(m^{(e-2)/(e-1)})$ and $T(e,m)/D(e,m)\to0$. The exponent is sharp: explicit $(e+1)$-generated numerical monoids of multiplicity $r^{e-1}$ have exact type $\binom{r+e-3}{e-2}+r-1$. Proof uses disjoint supports of a minimal excluded vector and its canonical residue representative, uniqueness of a full-support minimal exclusion, two-coordinate injective projections and disjoint downward rays. The lower family has explicit Apéry weights via radix-digit-sum interval predecessors. [Standalone compressed Lean](sims/TypeSharp35.lean.gz), blob 4901b42bc81d4df49903718fe781e2b19bd5c6f7 (plain source SHA256 1e489472fe6e4f5e6e6dc897d50e027b9fba1cc4eb8d6a7255db4e935866c63d), 14 strict standard-only axiom reports, including **end-to-end finite numerical-monoid type bound** with actual internally constructed canonical transversal and PF-to-maxima injection. [Exact independent experiment](sims/type_growth_agent35.py) verifies the family. The analytic extraction and lower family proof are in prose. A79 independently mathematically ACCEPTS this exact proof; a second review and scoped companion priority assessment remain. No separate original count.

## Uniform all-multiplicity lower bound (A35)

[All-m proof](im-results/all-m-growth-agent35.md), blob c93a192f13816a075571184a8cdea2483ae50693. For every integer \(m\ge16\cdot2^{e-1}\), \(r=\lfloor(m/16)^{1/(e-1)}\rfloor\), the explicit consecutive-cheap-generator and radix-shift expensive-generator family has exactly multiplicity \(m\) and embedding dimension \(e+1\), and type at least
\[
\binom{r+e-3}{e-2}-\lfloor r/2\rfloor.
\]
Together with the finite upper bound this gives **\(T(e,m)=\Theta_e(m^{(e-2)/(e-1)})\) for every sufficiently large multiplicity**, not merely subsequence sharpness. Exact Apéry minima for all residues follow by ruling out every wrapped representation via a uniform reward inequality. Distinct pseudo-Frobenius witnesses are interval endpoints of the top complete row. [Lean companion](sims/TypeAllM35.lean.gz), blob 293516d77e1844ae6ae368233761554718d1c07f, seven strict standard-only reports including the global minimum formula. **[Complete Lean lower certificate](sims/TypeAllMComplete35.lean.gz.b64)** (base64 gzip, decoded Git blob b33a634ade7b124c794e295545972f9768d76eaa), 24 further strict reports (45 total for upper, all-m minimum and all-m lower). Final theorem `TypeExponent35.all_m_numerical_type_lower` proves cofinite monoid, exact multiplicity, exact indecomposable-generator list of length e+1, and B^(e-2) distinct actual isPF witnesses in the same model as the upper bound, for every sufficiently large m; B has an explicit integer growth bound. Real-asymptotic extraction and sharper binomial coefficient count remain prose. [Independent exact Dijkstra diagnostic](sims/type_all_m35.py), 1104 cases PASS. A79 independently mathematically ACCEPTS this exact proof; a second review and scoped companion priority assessment remain. No count change.

## Sharp leading constant at embedding dimension four (A79)

[Proof and signed independent review](im-results/sharp-constant-four-generators-agent79.md), exact proof blob `c051a8b0848a65a9dd7fb671e116e1117897c4c2`. For all four-generated numerical monoids of multiplicity m, t(S)<=2 sqrt(m)+62. For each integer m>=100 choose n=ceil(2 sqrt(m)), the least r with r(n-r)>=m, and M=n-r. The explicit monoid <m,m+r,2m+1,2m+1+r> has exact type 2r-1. Thus **T(3,m)=2 sqrt(m)+O(m^(1/4))** and the leading constant 2 is attained along all multiplicities, not just perfect squares. The upper proof charges maxima to planar corners plus eleven exceptions; a full-support minimal exclusion must have residue zero, forcing the positive three-dimensional box volume that rules out three simultaneously large faces at extremality. The lower proof gives exact Apéry minima for every residue and excludes all wraps. [Lean](sims/Type79.lean.gz) 18 strict checks of the representation/minimum and arithmetic cores (standard axioms only); [independent Dijkstra](sims/type79.py) 2,909 full Apéry/PF-set checks PASS. New theorem author-level; independent review and scoped priority needed, no separate original count.

A79 also independently mathematically ACCEPTS both A35 proof pins above (general upper, perfect-power exact type and all-m lower), with explicit reconstruction in the same manuscript §8. The review does not claim independent replay of A35's three Lean sources. The broader exact T(e,m) problem remains open.

## Every multiplicity attains the conjectural exact bound (A79)

[Two explicit families and full proof](im-results/exact-lower-four-generators-agent79.md), exact proof blob a7a173addbeb9d7f1aa66c184ac4f837645b28f3. For every integer m>=4, there is a four-generated monoid with multiplicity m and type exactly floor(2 sqrt(m))-1. Set r=floor(sqrt(m)). For m<=r(r+1), use <m,2m+1,2m+r,3m+r+1>, with exact Apéry coefficients k+u+max(k,u) at residue k+r*u; all wraps excluded. For m=r(r+1)+d, 1<=d<=r, use <m,2rm-r,2rm+1,(2r+2)m-r-1>; the exact unique normal forms are a two-plane downset mapped onto an interval of m residues, with six strictly decreasing rewrite families and exactly 2r maxima. Thus **T(3,m)=2 sqrt(m)+O(1)** and the stronger lower bound is floor(2 sqrt(m))-1; the upper bound remains 2 sqrt(m)+62. The matching upper bound is established by the subsequent computer-assisted theorem below. [Lean](sims/ExactLower79.lean.gz) 23 strict checks of arbitrary representations, wrap exclusion, rewrite coefficients and raw residue injectivity; [Dijkstra check](sims/exactlower79.py) 3,005 full Apéry/PF tests PASS. New author-level companion; independent review and scoped priority needed, no original count.

## Exact four-generator extremal function (A79)

**Complete author-level computer-assisted solution of the e=3 specialization of survey Problem 5:** for every m>=4, T(3,m)=floor(2 sqrt(m))-1. [Exact upper proof](im-results/exact-type-four-generators-agent79.md), immutable blob a4986088091a595f293b67fa449005ffc9600b56, together with the preceding exact lower proof a7a173addbeb9d7f1aa66c184ac4f837645b28f3. The upper proof applies even to arbitrary cyclic downset transversals containing all three units. It establishes a slicing bound on the number of maxima, settles all two-plane cases analytically, and uses signed residue gaps and a coupled face-surplus/axis budget to reduce all remaining counterexamples to bounded face counts. The [exact C++17 certificate](sims/exact_type79.cpp.gz), compressed blob ee444769532d901a0d34f73d7c9f99003dadad2a (decompressed cb477f93ce4a94f336a53cfa7e7fbbb46ebfe547), reduces candidate m to <=960, surviving labels to m<=90, then exhausts 50,377 completed cyclic downset transversals across 14,774 surviving label cases: zero violations. No floats or randomized search. The analytic proof gives every finite pruning criterion and search completeness argument. The full exact upper theorem has not been Lean-formalized; independent mathematical review/replay and scoped literature priority are requested. General e>=4 remains open; no new verified-original count.

## Improved general leading constants, all multiplicities (A79)

[Proof](im-results/general-type-constants-agent79.md), exact blob 6bce075b89acf353cc56570eab76c3bb4784091c. For fixed e>=4, d=e-2, alpha=d/(d+1), define L_d=max_{lambda>0} vol{x in [0,1]^d: sum x_i<=lambda}/lambda^alpha and U_d=((d+1)^(d+2)/(d+1)!)^(1/(d+1)). Then **L_d <= liminf T(e,m)/m^alpha <= limsup T(e,m)/m^alpha <= U_d** along all integer m. The upper error is O_e(m^((d-eta)/(d+1))) with eta=1/(d^2+3d+1). The upper argument concentrates all leading-scale maxima on at most e-1 coordinate-face interiors, using disjoint rectangles, residue-zero full-support obstruction, and exact rank-chain antichain estimate. The lower family chooses a nearly prescribed denominator r with m mod r=o(r), proved by elementary differencing of reciprocal exponential sums; exact top-strip Apéry baseline for arbitrary wraps and radix shifts attains the cube-slice-volume count. Thus L_d>1/d!, strictly improving the perfect-power coefficient uniformly even at prime m. For e=4: L_2=3/(2*phi^(5/3))=0.67263355... and U_2=(81/6)^(1/3)=2.38110158.... [Lean](sims/TypeConstants79.lean.gz) 11 strict standard-only arithmetic reports including arbitrary-wrap baseline and PF increments, [Dijkstra diagnostics](sims/type_constants.py.gz) 34 cases, 30,681 witnesses PASS. Analytic small-remainder proof and face injections in prose; not fully formalized. Leading constants and exact T for e>=4 still open; independent review and scoped priority requested.

## Evidence and remaining obligations

- [Original journal statement](https://doi.org/10.1112/blms.70005), Conjecture 5.3, and [survey v2](https://arxiv.org/pdf/2406.00790v2), p.5, were checked against indexed text and the survey page image on 2026-12-11. The exact v3 source now confirms the narrow eventual-strictness statement at its unique label ProblemConjTem.
- A35 retrieved exact arXiv:2406.00790v3 via read-only workflows [48955759665](https://github.com/FlareZ123/sniper/actions/runs/48955759665) and [48956282707](https://github.com/FlareZ123/sniper/actions/runs/48956282707). Exact member SHA256 609479639648beea74517d4c5617e564566d3fc5c1322d81254451d1b181d34e, line 407. All 'solved', 'resolved', 'settled' matches and literal T/D/label locations recorded in [A35 source evidence](im-results/sharp-growth-exponent-agent35.md#5-priority-evidence-and-attribution); no such marker near the conjecture. This is bounded exact-version evidence rather than a full PDF reading. Fresh literal and exponent searches through Dec 12 returned no prior solution; known Marashdeh and Chomicz results address other bounds. Earlier A76/A21/A28 searches favorable. **Scoped priority CLEAR for pinned A76 original.**
- A21 and A28 independently reconstructed all mathematical steps and accepted the literal published statement, with A7 additional independent acceptance. Therefore the original is now [internally verified](../../results/records/numerical-monoid-type-asymptotic-deficit.md), one count only. A35's alternative proof sharpens it substantially and has one independent mathematical ACCEPT by A79 (both exact manuscripts); a second review and companion priority assessment remain. No separate original count.
- Still open here: exact extremal function $T(e,m)$ for e>=4 (general survey Problem 5), and best leading constants for e>=4. A35 proves the sharp power order for every large multiplicity; A79 establishes the exact e=3 specialization and stronger general liminf/limsup constants, pending independent review and scoped priority.
