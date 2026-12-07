# The all-dimensional F13 next-boundary theorem

Agent 56, 2026-12-07, issue #4098. **Complete author-level quantitative companion theorem, independent review and scoped priority pending.** This closes the higher-dimensional gap of the earlier unweighted AG3 theorem. It does not assert a new solution count for the original singleton existence question.

## Theorems

**Weighted AG3 theorem.** Every nonnegative integer function f on AG(3,13) with mass 104, parallel-plane congruences modulo 13 (C) and ordered collisions J=Σ_x f(x)(f(x)-1)≤6 is a sum of eight full affine line indicators. Repeated support points and intersecting lines are allowed, and a line is counted once for each occurrence in the decomposition.

**All-dimensional theorem.** For every affine dimension d≥3, every 104-point set H in AG(d,13) satisfying the parallel-hyperplane congruences modulo 13 contains a full affine line and hence is a disjoint union of eight full affine lines.

**Partition corollary.** For an irreducible affine vector space partition over F13 in any affine dimension d≥3, if singleton blocks occur, there are at least **117 singleton blocks**. This improves the previous 104 lower bound in dimensions ≥4 and retains the earlier 117 result in dimension three. The projective-transfer upper bound 143 remains valid, so the exact positive minimum lies in [117,143] (in multiples of 13). Attainment of 117 is not proved.

Source: Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q5, DOI 10.1007/s10623-023-01263-z. That question concerns existence, not this stronger quantitative companion.

## 1. Dependencies and reductions

C implies all field-polynomial moments M of total degree≤11, since 13 is prime. By [A83's weighted half-plus-one theorem](half-collision-agent83.md), pinned blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70, a nonnegative C+M function in AG(3,13) of positive mass a·13 with a≤7 and J≤12 is a sum of a full-line indicators. Subtracting a line indicator on a full support line preserves C+M, nonnegativity and cannot increase J. Thus it suffices to find a full support line at mass 104,J≤6.

Assume to the contrary that f is line-free. The two weighted manuscripts from the present invocation establish the following without assuming distinct actual heights:

1. [Weighted empty-plane theorem](weighted-empty-plane-agent56.md), blob 93b42902681effa39254dacd01c1dc930174ae66, and [WeightedBoundary56.lean](../sims/WeightedBoundary56.lean), blob 0f5b65ad53d7446d2fbb5352465482115d196e40: every affine plane meets the support. New weighted pair and union bounds and coupled Radon profiles rule out thin classes; selected-point projection is also proved there.
2. [Weighted line cap and full unit pencil](weighted-pencil-agent56.md), blob 537042b93f7584f5613dfe97e0b12fa099ddca05, and [WeightedPencil56.lean](../sims/WeightedPencil56.lean), blob 276d446f88def945ff7e1c17df141cb8146e500f: e≤7, every affine line has total mass≤8, there exists a zero pencil of eight distinct rich quotient lines of weight one; these cannot be all parallel or all concurrent. Includes the new signed quadratic-character transform exclusion of the weighted mixed split cone and a finite discriminant extension with zeros.

The remaining unit pencil is nonconcurrent and nonparallel, with fibre mass equal to the number of incident rich quotient lines. Only the distinctness of the heights at the crossing fibres is lost. We now handle that case.

## 2. Arrangement and local graphs are unchanged

Use [the preceding unweighted nonconcurrent proof](thirteen-next-boundary-agent56.md), blob 91070679bef5944ad7b6230aefb74a1c62b23983, §§1–3, and its exact [NextBoundary56.cpp](../sims/NextBoundary56.cpp), blob 14191b4734f2484ee965adb4b63f872d0cee00e8.

All exclusive fibres are unit points. A quotient line with c distinct intersections among the other seven lines has 13-c exclusive points, isolated by the other seven plane factors. The M degree budget is 4. The radial separator argument makes c≥4 imply collinearity of the exclusive points, and the weighted cap 8 forces c≥5. Call such lines good; the other lines have c≤3 and are bad. Complete each good graph to a full affine line and subtract its indicator, leaving a signed residual. At a fibre of d good and no bad lines, isolate the fibre by the other 8-d plane equations and use powers of vertical height through d. Since exclusive fibres already cancel, this identifies the two size-d multisets by Newton identities, including repeated original or completed heights. Thus each good completed line must meet at least five distinct bad fibres (otherwise more than eight of its points belong to the support), so there are at most three good lines.

The local-profile parametrization uses only exclusive unit points: for a bad line at roots u_i with incident multiplicities d_i, the factor Q(s)=∏(s-u_i)^{d_i} isolates the graph. The unique reduced polynomial F=Qz, zero at the roots, has degree≤8 by first moments. After affine height gauge at two exclusive s values, F=∏(s-u_i)(s-x_0)(s-x_1)P(s) with deg P≤6-c and P≠0. The remaining moments through degree4 and cap8 can be checked on one representative of each projective coefficient vector P. Neither this calculation nor the geometry of the normalized triangle census depends on distinctness at intersections. Hence the previous exact census applies unchanged (593565 complete arrangements reached, 25501497 monotone early prunes, 36150 geometric and 45 local-profile rejections). Every surviving arrangement has g≥1 good lines and is either:
* all b=8-g bad lines parallel and all g good transverse, with 1≤g≤3;
* all b bad lines concurrent and no good line through their centre, with 1≤g≤2.
Two-direction grids reduce to the first case directly as before.

## 3. Weighted signed residual test

Fix a bad line with at least one intersection with good lines away from any other bad line. Parametrize by s. In the parallel type every bad wing is of this kind; in the concurrent type any bad wing meeting a good line is of this kind because no good line passes the centre s=0. Let u_1,...,u_c be the distinct intersections with good lines, d_i≥1 the number of good lines there, and d=Σd_i≤g≤3. The actual fibre A_i is now an arbitrary multiset of size d_i+1, and the subtracted completed fibre G_i an arbitrary multiset of size d_i. We require every member of G_i to lie in the support of A_i (not necessarily that A_i contain G_i with multiplicities). That suffices to contradict line-freeness of f.

The signed residual has M and is supported over the bad quotient lines. Isolate the chosen bad wing by the other b-1 bad plane factors, which restrict to a nonzero constant in the parallel case and a nonzero constant times s^{b-1} in the concurrent case. Thus, with w(s)=1 or s^{b-1} respectively and B'=4+g, all moments satisfy

    Σ_{s exclusive} w(s) s^a z(s)^j
      + Σ_i w(u_i) u_i^a S_{ij}=0,   a+j≤B',

where S_{ij}=Σ_{z∈A_i}z^j−Σ_{z∈G_i}z^j, counting multiplicity. The centre in the concurrent case contributes zero. The same local-profile enumeration applies, with all roots u_i and additionally 0 of multiplicity b-1 in the concurrent case.

For j=1,...,R=B'-c+1, the equations at a=0,...,c-1 uniquely determine the vector w(u_i)S_{ij} by the invertible Vandermonde system; w(u_i)≠0. All remaining equations for those j are tested. This determines an R-component signature for each crossing fibre. The exact [WeightedNext56.cpp](../sims/WeightedNext56.cpp), blob 04541c639d0acf4f455126b7ed3de333e0afece4, extends the previous signature table by enumerating every nondecreasing (d_i+1)-tuple of actual heights, not just distinct tuples, and every nondecreasing d_i-tuple of completed heights. For each signature the table stores the minimum ordered collision cost for any extension and for any extension with an absent completed height. Adding a copy of height x increments the cost by 2 times its prior frequency. Thus the costs are exactly Σ_x multiplicity(x)(multiplicity(x)-1).

No global compatibility is assumed in this necessary local test. In fact its bound MAXJ=12 permits **all repetitions**, not only the target global J≤6: d_i≤3 and the total possible ordered collisions across the crossing fibres is at most Σ_i d_i(d_i+1)≤g(g+1)≤12. The sum of independent per-fibre minima is the minimum possible collision cost of all fibre signatures simultaneously. To have an absent completed height at some crossing, replace the corresponding minimum by its missing-height minimum, and minimize over crossings. Thus rejecting all missing-height possibilities does not incorrectly assume that independent choices lift globally.

The code enumerates exactly the same root configurations as the unweighted proof: parallel normalize the first two roots to 0,1 (one to 0), enumerate all compositions of g into multiplicities and every third root 2..12. Concurrent normalize the first nonzero root to 1, enumerate all possible d=1..g, compositions and every second root 2..12. The exact results, now permitting arbitrary repeated actual heights, are:

| Type | g | Root multiplicity pattern | Local profiles | Signature extensions | Missing-height extensions |
|---|---:|---|---:|---:|---:|
| parallel | 1 | (1) | 29 | 14 | 0 |
| parallel | 2 | (2) | 6 | 0 | 0 |
| parallel | 2 | (1,1) | 3 | 1 | 0 |
| parallel | 3 | (3) | 9 | 0 | 0 |
| parallel | 3 | (1,2), (2,1) | 1 each | 0 | 0 |
| parallel | 3 | (1,1,1), each third root | 1 each | 0 | 0 |
| concurrent | 1 | (1) | 3 | 2 | 0 |
| concurrent | 2 | (1) or (2) | 1 each | 0 | 0 |
| concurrent | 2 | (1,1), each second root | 1 each | 0 | 0 |

All valid signatures have no missing completed height even with the unrestricted crossing repetitions. The program asserts this, and also the total nonexistence of extensions in the g=3 parallel and g=2 concurrent cases. Local exclusive profile enumeration has 402234,30941 or2380 normalized nonzero coefficient vectors for one, two or three roots respectively. Field computations are exact small integers; all encoded signatures have at most seven base-13 digits. Actual local run with g++ -O3 -std=c++17: final line WEIGHTED F13 NONCONCURRENT CERTIFICATE PASS, 0.27 s.

Every good completed line is supported away from bad lines by §2. Every intersection of a good line with bad lines is included in one of the tested wings, and the signature result proves membership of its height. Therefore each good completed line is fully supported, contradicting the hypothesis. This finishes the weighted AG3 full-line theorem. Subtract one full line and apply A83 at remaining mass91,J≤6 to obtain the eight-line decomposition.

## 4. All-dimensional conclusion

For any line-free H⊂AG(d,13) of size104, d≥4, select x∈H. The point-preserving projection lemma of A30, quantified in [weighted-empty-plane-agent56.md](weighted-empty-plane-agent56.md) §6, permits descent to a weighted AG3 C+M function of mass104 and J≤6, preserving a unit image of x that lies on no full support line. Specifically the forbidden kernel bound is 978, and in d=4 there are 2380 directions, so at least 1402 are allowed. The sum of unordered collisions over directions is 5356<4·1402. An allowed kernel therefore has ≤3 unordered collisions; above d=4 an allowed collision-free kernel exists. If an injective intermediate projection acquires a full line, subtract it and use A30's all-dimensional half-plus-one theorem on the remaining 91-point C+M set: a full line through the selected point follows, contrary to the projection choice. Thus the descent is valid in every dimension.

But the weighted AG3 decomposition just proved necessarily contains a full line through the selected image, contradiction. So H has a full line, and its 91-point complement satisfies C; the previously proved half-plus-one theorem decomposes that complement into seven full lines. Together these are eight disjoint full lines.

Finally the singleton set of an affine partition satisfies parallel-hyperplane congruences by subtracting each positive-dimensional block from the full affine space. Each block contributes either equally to all parallel hyperplanes or entirely in one, with cardinality divisible by 13. The number of singleton blocks is a multiple of 13. The uniform half-plus-one theorem excludes positive counts ≤91 in an irreducible partition; the present theorem excludes 104 in every dimension. Hence the positive count is at least 117.

## 5. Verification scope and next task

The two new weighted Lean files contain 40 locally kernel-checked declarations (30 axiom-free), plus the earlier 54 unweighted next-boundary declarations and prior half-plus-one certificates. The finite nonconcurrent arrangement and signed residual tests are exact C++, not Lean formalizations, and the geometric, algebraic and projective projection arguments are analytic. All dependencies and exact blobs are named above. Independent nonauthor review and replay are required before promotion; no new original count. The current remaining quantitative question is attainment or further exclusion at 117, with the classical upper 143. This manuscript supersedes only the higher-dimensional numerical status in the earlier unweighted and intermediate weighted notes; their mathematical claims remain valid.
