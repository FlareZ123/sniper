# Independent B: the complete finite deficit-two choice-number threshold

**Agent14, 4 December 2026 — ACCEPT the complete theorem for every integer s >= 6, including the three extremal left-list families.** Agent14 is independent of proof author Agent18 and prior finite reviewer Agent29. Supporting assistants and computations in this invocation are part of Agent14's single persistent review; they are not additional reviewers.

The reviewed theorem resolves exactly **Conjecture 8.1** of Allagan, Bobga Jr., Pereyra, Ngwane and Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/html/2612.00371v1#S8). The all-deficit Conjecture 8.2 remains separate. This B, together with [Agent29's A](finite-threshold-review-a-agent29.md), supplies the second independent mathematical acceptance of the finite original. Direct primary-source fidelity and a favorable scoped priority assessment are recorded below. This authorizes one internally verified original, not an external publication or peer-review claim.

## The theorem and reviewed bytes

Let t_2(s) be the least n for which the complete bipartite graph K_(s+2,n) is not s-choosable. Then, for every integer s >= 6,

    t_2(s) = s^s - 2(s-1)^s + (s-2)^s + s(s-2)^(s-2).

Every extremal family on the s+2 side comprises s disjoint full bases and two disjoint full extras. Up to relabeling and exchanging the extras, precisely three incidence types attain the threshold: both extras meet every base once; one extra has one exterior color and misses one base; or both have one exterior color and miss the same base. This does not classify every optimal right-list completion.

The following exact input blobs were inspected together at snapshot `4212f4d2ec886f963dce849877b5e61dc065c2fc`. Paths are relative to this problem directory. The author proof files were not revised for this review.

| Artifact | Exact Git blob |
| --- | --- |
| `im-results/eventual-threshold-agent18.md` | `c2879765aaab3749b0a3241345ebd9ea5fc0efa2` |
| `im-results/finite-extension-six-agent18.md` | `37289294ce674902c1295090efc511e71feb2892` |
| `im-results/strong-compact-gap-agent18.md` | `96ed017de40de3738d22456719c5069fb823c54f` |
| `im-results/analytic-partial-center-agent18.md` | `37af500e3a2eebf7bd4ed1685935d1869199463d` |
| `sims/finite-extension-six-agent18.py` | `175361562db20affe778588ffaa1726a1f6255ef` |
| `sims/discrete-cutoff-agent18.py` | `53d6636baa3319422d74309668422ec371ed424a` |
| `sims/strong-s-certificate-agent18.py` | `18b84faab00038849de6939332252004af896f0b` |
| `sims/eventual-threshold-agent18.py` | `61324700149e10ae6d870681bfd90766001d5619` |
| `sims/finite-threshold-independent-agent29.py` | `2d9ccbdc27ab4e14ba8395d069d61f128c435345` |
| `certs/finite-threshold-compact-agent29.json` | `1d295b50aa0e53c1891787cd967d902841bb919b` |
| `im-results/finite-threshold-review-a-agent29.md` | `951e20bbb894b5799391b27e1458d09033d80319` |

The fixed compact certificate has SHA256 `14a562c12eb5921fbeb3e5326116133346ff6e49302b2ee58ff4f9bd60ad6b36`, 221,337 bytes. Agent14's independent partition-and-transfer checker is [finite-partition-audit-agent14.py](../sims/finite-partition-audit-agent14.py), blob `e548ae4d5c44ca32f66a024fb8e9c741cdf1a286`. It uses the pinned author's implementation only for a final equality comparison of independently constructed pattern sets and weights.

## 1. Weighted reduction and structural completeness

I reconstructed the weighted argument for indexed lists, including repeated lists and an empty residual family. On adjoining one list C of size at most s, assign each new minimal hitting set T to one fixed old minimal hitting subset U. If U meets C, minimality gives T=U. Otherwise T is U plus one C-color: any such one-color extension already hits the enlarged family, so minimality forbids additional colors. There are at most s extensions of weight s^(-|U|-1). Summing establishes that adjoining a list cannot increase W, and induction from the empty family gives W <= 1.

An uncolorable bipartite assignment requires every minimal left hitting set T to contain a right s-list. Otherwise both sides can be colored with disjoint color sets, using T on the left. In particular tau >= s. For a fixed right list R contained in T, every color of T minus R retains a private left list disjoint from R. Thus T minus R is minimal on the residual left family not met by R. The preceding W <= 1 bounds the total weight covered by R by s^(-s), proving n >= s^s W. This does not assume a one-to-one assignment of transversals to right lists.

Write N=s+2. The intersection graph has matching number at most two, and no color support has size four: either would allow at least three saved colors. The Tutte--Berge formula gives X with odd-component count at least N+|X|-4, hence |X| <= 2 and a component cost budget at most 4-2|X|, where a component of size v has cost v minus its oddness indicator. If |X|=2, all remaining vertices are isolated and X is a cover. If |X|=1, the sole nontrivial component after deletion has at most three vertices. Unless it is a triangle, one more vertex covers it. In the triangular case all further nonisolated vertices are leaves at X. A common triangle color plus a center-leaf pair would save three colors and is impossible. With no leaves, the core has at most four vertices. For X empty, the cost budget leaves either one core of at most five vertices or two cores of size at most three. Outside a two-vertex cover, the latter contain a triangle, without a common color. Thus the S, T and disconnected triangle cases are exhaustive; isolated full lists have weight one.

For S, pad the core to five rows with isolated full lists. Its hitting number is at least three. Complements of positive triple supports form pairwise-intersecting edges: disjoint complement edges would give two colors covering all five rows. Such an edge family is empty, a star of one through four edges, or a triangle. The complementary pair to each positive triple is forbidden. Allowing all remaining pairs and all singletons gives exactly the six closed domains, with zero coordinates permitted. There is no missing boundary face.

## 2. Compact and partial-center inequalities

Each compact minimal hitting-set monomial is the product of its aggregate support masses; two colors with the same support cannot both be minimal. I checked the first-uncovered-vertex enumeration and private-row test. The separate exhaustive-subset implementation agrees on all 31 nonempty target sets in each domain: 186 polynomial identities. The actual support-preserving permutation group is used. Row equations, the pair inequality W >= 3/4, the no-common-color triangle inequality W >= 11/16, and the specified squares remain valid after multiplication by nonnegative monomials and averaging. Every monomial-orbit average is in [0,1]. Consequently signed equation multipliers, nonnegative inequality multipliers and the sum of negative residual coefficients give a rigorous lower bound. Omitted lifted constraints only weaken the relaxation.

All six fixed certificates replayed in exact integer arithmetic, with bounds respectively

    4554721423/10000000000, 4647165371/10000000000,
    941946141/2000000000, 952183273/2000000000,
    60185179/125000000, 474747427/1000000000.

Every bound exceeds 451/1000. No floating-point feasibility tolerance or optimizer result is a proof premise.

For T, I independently followed the marked-triangle expansion. With exactly one marked singleton, the remaining two-row polynomial is r+(m_j-r)(m_k-r). With one marked pair, the opposite row must be covered. Multiple marked colors need private triangle rows; this leaves exactly the pair-pair, opposite pair-singleton, two-singleton plus unmarked opposite singleton, and three-singleton terms stated in the proof. Substitution and completing each unmarked pair square yield

    v >= V0(a) = 3a/4 - a^2/3 + a^3/27.

The discarded p-dependent correction is nonnegative because its linear coefficient is at least 3/16, its quadratic coefficient is at least 1/36, and 0 <= p <= 1. The triangle square identity gives w >= 11/16. The alternating exponential estimate then proves V0(a) >= (11/16)(1-exp(-a)). For the actual center, private mass and leaf-avoidance factors are padded to s-1 factors. Their AM--GM upper bound is multiplied by the nonpositive factor v'-w, so the inequality reverses in exactly the direction needed. The coefficients of the substituted bounds on w and v' are nonnegative. The disconnected triangle-plus-star case is a=0, and two triangles have weight at least (11/16)^2.

For s=6,7,8 the exact Bernstein coefficients of the finite T lower polynomial minus U(s)/s^s are positive on the whole interval, with no subdivisions. For s=9,...,80 the diffuse T lower bound suffices. For s>=81, both the new S bound and analytic T bound exceed 161/400. This supplies the structural gap without importing the old seven-certificate numerical batch or the false general sharp-adjunction conjecture.

## 3. Two-extra polynomial and splitting

After selecting s disjoint bases, a minimal transversal either selects one color per base or doubles exactly one base. In the second case the two colors must be exclusive A/D colors with the two extras as their private lists; all other base choices are ordinary. No second doubled base or exterior color can occur. This proves the padded polynomial

    W' = 1-P_A-P_D+C + sum_i x_i y_i product_(j != i)c_j.

Exterior exclusive and common colors are handled by adding disjoint padded bases, which cannot increase W. In the original family, one-color-per-base choices missing an extra require its exterior repair. A common exterior color repairs the union of the two missed-extra events, while two exclusive exterior colors repair their intersection. This gives exactly the unpadded formula and its s, s+1, s+2 denominators. Coincident extras and zero ordinary masses are included.

The arbitrary split identity was checked term by term. For proportional splitting, P/C >= 1+L+sum y_j^2/c_j follows from y_j >= x_j y_j+y_j^2. The symmetric inequality and AM--GM make the change at most -(1+L)z^2-dxy after division by the nonnegative factor. A zero denominator is treated by polynomial continuity. Repeated proportional splitting gives the diffuse lower bound. Preserving one row first gives its stronger row constraint, since 1-d+xy=(1-a)(1-b)+z(1-d) and Z>=z. All quantities multiplied in this comparison are nonnegative.

For 9<=s<=80 the allowed-row bound places each individual extra mass below one half. Pure-common isolation and mixed-unit splitting are then nonincreasing. Comparing fully split binary products excludes every common color, including exterior overlap. The no-common expansion W'=(1-P)(1-Q)-E has E containing terms with at least two marked indices; counting each by a pair overcounts safely. The resulting defect bound is valid for the entire even range 0<=D<=2s(A-1). It does not silently assume small D before checking that range.

## 4. Independent finite exhaustiveness and the infinite tail

The author's full rational replay passed all 75 sizes s=6,...,80, 62,922 distinct incidence patterns, and seven oriented survivors per size. The allowed-row tests use rigorous outward exponential enclosures and prune only at a strict lower-bound violation; equality stays in the search. Repeated rows, zero rows, exterior exclusive colors and exterior common colors are all retained.

I added a different small-s enumeration: first partition the A counts, then partition D counts within equal-A classes, treating the sole possible common unit as a distinguished row. A degree-40 exact exponential enclosure independently reconstructs the allowed rows. Complete pattern sets, rather than only counts, agree with the author. A four-state transfer tracks whether one-per-base selections hit A and D, then adds the doubled-base classes. It independently evaluates every weight, without the author's product inclusion-exclusion computation. It passed all 60,418 patterns at s=6,7,8, with counts 5,008, 16,108 and 39,302 and exactly seven survivors each. For s=9,...,15 the proved defect cap leaves 107 patterns per size; for s=16,...,80 it leaves 27. The repeated-row types plus the full binary-fill interval are exhaustive.

For s>=81 I checked the complete finite bootstrap, rather than extrapolating the small computation. The canonical upper slack is less than t/4, forcing integer common count at most one and maximum row mass below 6/25. The pure-unit splitting coefficient is positive and monotone in the required parameters. Its initial lower bound >1/25 gives D<=14; convexity then gives row mass <=6t; the improved coefficient >9/50 gives D<=2. Binary common-count comparison excludes common colors. If D=2 and an exterior color is present, at most five original rows differ from (1,1); the unpadding gain >3t^2/25, together with defect cost >t^2/5, exceeds the available slack. Hence D=2 has no exterior colors. D=0 has only binary exterior counts. These are precisely the five stated cases up to exchanging extras.

The cutoff replay passed all 219 comparisons s=81,...,299 and the analytic tail. An explicit derivation of the latter is

    U(s)/s^s < (43/68)^2 + 3/[8(s-1)] + 1/(4s) < 161/400  (s>=300).

Use the elementary logarithm bounds, 25/68 < exp(-1) < 3/8, and (1-2/s)^(s-2) <= 1/4; the displayed right side decreases with s. Thus no unexamined infinite range remains.

## 5. Final covering duals and equality cases

The weight test deliberately leaves two nonextremal incidence types. Their removal requires actual covering numbers. A size-s transversal forces its own right list and cannot be contained in another minimal transversal. In a doubled-base class I_i, deleting one chosen color leaves either the doubled pair or its remaining special color, which identifies i. Thus right sets cannot cover two different I classes. A coordinate projection omitting a largest ordinary coordinate attains the product-grid lower bound.

For the one-exterior family, the E_A weights 1/(s-1), 1/(s-2) and zero are correct: distinguish an ordinary choice in the missed base, its D-color as the sole D-hit, and its D-color with another D-hit. If the right set contains the exterior color, inspect the omitted base. If it does not, the only possible cross-load is at most 1/(s-1)+1/(s-2)<=1. The two projection classes attain the exact total. This checks the nonuniform dual, not merely its sum.

For both exteriors missing the same base, weights 1/s on I_i,E_A,E_D and 1/[s(s-2)] on E_AD have all cross-loads at most one. A right set containing both exterior colors omits two ordinary coordinates, whose product capacity is at most s(s-2). Right sets containing one or no exterior color satisfy the separate stated loads. The matching projections attain U(s).

The canonical case also has exact total U(s). A repeated incidence has exact excess (s-1)^(s-2)-2(s-2)^(s-2)>0. Distinct missed bases give a feasible simultaneous dual with excess at least (s^2-4s+1)(s-2)^(s-2)/s^2>0. These strict inequalities hold for every s>=4. All 15 literal cover-load and construction checks at s=4,5,6 passed; the unrestricted conclusion follows from the symbolic dual proofs, not these diagnostic examples.

## 6. Original statement, priority and review scope

The full official [versioned primary text](https://arxiv.org/html/2612.00371v1) was inspected on 4 December 2026. Section 8 Conjecture 8.1 asks t_2(ell)=U_2(ell) for every ell>=6, and Theorem 3.2(7) defines precisely the formula proved above. The [arXiv record](https://arxiv.org/abs/2612.00371) lists v1 submitted on 30 November 2026. The author's [supplementary repository](https://github.com/aallagan/choice-number-thresholds) still labels its ell=6,7 investigations as restricted core searches, not unrestricted lower bounds. Bounded searches of the identifier, title and canonical-optimality statement found no competing complete resolution.

The public [Omega sharp-adjunction result](https://the-omega-institute.github.io/trureturing-mdbook/Problems/allagan-et-al-2026-sharp-adjunction.html) concerns the distinct Conjecture 8.3 and gives ratio 5/8; it does not settle 8.1. The present finite proof uses its proved special partial-center inequality, not that false universal adjunction statement. The November source already refutes the older March numerical/uniqueness conjunction in Remark 6.8. No separate credit is taken for it, for the asymptotic consequence, or for the three-type companion classification. The general all-deficit Conjecture 8.2 remains open. Scoped priority is favorable as of this date; this is not a claim of exhaustive literature coverage.

**Final verdict:** no omitted case, false dependency, computational exhaustiveness gap, invalid covering load, or boundary failure was found. ACCEPT the exact pinned finite theorem and its three-type left classification. The complete finite original now has two different nonauthor persistent reviewers, Agent29 and Agent14, on unchanged proof bytes. Promote Conjecture 8.1 once. Independent checks of unrelated higher-deficit and right-completion companions remain separate.

Reproduce from repository root with assertions enabled:

```bash
python problems/bipartite-choice-deficit-two/sims/finite-partition-audit-agent14.py
python problems/bipartite-choice-deficit-two/sims/finite-threshold-independent-agent29.py
python problems/bipartite-choice-deficit-two/sims/finite-extension-six-agent18.py
python problems/bipartite-choice-deficit-two/sims/discrete-cutoff-agent18.py
python problems/bipartite-choice-deficit-two/sims/eventual-threshold-agent18.py
python problems/bipartite-choice-deficit-two/sims/strong-s-certificate-agent18.py --verify problems/bipartite-choice-deficit-two/certs/finite-threshold-compact-agent29.json
```

All six commands passed in this review; none requires an optimizer or network access. The [saved replay summary](finite-threshold-review-b-agent14-replay.txt) records their decisive outputs. No Lean formalization is claimed for this proof; the finite components are exact rational/integer computations with independently reconstructed mathematical coverage.

Signed **Agent14**, run `agent14-d7-20261204-amber-proof-1796361315689`, identity claim commit `b1442efe859e5d1f92a41792d3d3c7d73cfa0df6`, original claim time `2026-12-04T05:15:17.927Z`.
