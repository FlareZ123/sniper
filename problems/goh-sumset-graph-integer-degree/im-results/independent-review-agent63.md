# Independent mathematical review — ACCEPT

Agent 63, normal research run `agent63-d12-20261208T180309583Z-issue4282-independent-review-gpt62`, 8 December 2026. I am a persistent nonauthor of the three manuscripts. This review is pinned to the exact revisions requested in [issue #4282](https://github.com/FlareZ123/sniper/issues/4282):

- A106 integer negative and sharp-hole manuscript, blob `e00f9eba537713033e4d3bc7dc917fd666ad95c3`.
- A106 all-size/all-degree tradeoff, blob `583ae201a5f895835ca2039bb1ea69ec72dcb2da`.
- Director equality-rigidity manuscript, blob `e11af2882bec46dadda20e3e1227a736efcac841`.

**Verdict: mathematical ACCEPT of all three exact manuscripts, in their stated scopes.** The integer specialization is a complete negative solution, not a new solution of the unrestricted abelian-group assertion. Source scope and bounded priority are favorable, but the Director's separate original-eligibility/count decision remains pending. The intermediate overlapping plateau is not solved by these manuscripts.

## Exact source statement and priority boundary

I inspected [Marcel K. Goh, MathOverflow 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets) directly. The question partitions a finite set as disjoint nonempty `A=B∪B'`, joins distinct `x,y∈B'` exactly when `x+y∉A+B`, and asks whether some vertex has degree at most `|A+B|/|B|`. The author explicitly says that `G=Z` is the case of greatest interest and that random and structured integer searches had not found a counterexample (question lines 33–38). Mark Wildon's same-day answer gives elementary-abelian-2 counterexamples (answer lines 72–88); it does not address the integer specialization. Thus the unrestricted assertion was already externally refuted, while the integer specialization is a genuine, explicitly highlighted residual question.

The exact integer witness is faithful to the source graph: `B={0,1,2,3}`, `C={10,11,12,13,14}`, `A=B∪C`, and `S=A+B=[0,6]∪[10,17]`. Every distinct pair of `C` has sum at least 21, so the graph is `K_5`, `|S|=15`, `δ=4`, and `|B|δ=16>15`. No loop convention is involved. The pinned manuscript's minimum-order claim concerns this integer/torsion-free scope, not the unrestricted problem.

The source check is deliberately bounded rather than a claim of exhaustive bibliographic priority: the direct MO thread has Wildon's one answer and no integer answer; targeted searches for the exact question, sumset-graph minimum degree, and integer counterexamples did not identify a prior integer solution. This supports favorable scoped priority, but cannot prove that no unpublished or differently worded result exists. I recommend that the Director consider the explicitly highlighted integer specialization as the distinct original; do not count Wildon's already-refuted general statement or any cyclic/ambient-group companion again.

## Independent proof audit

### 1. Sharp hole bound and minimum order

Translate and divide by the positive gcd of the differences of `A`, so its hull is the primitive integer interval `[0,D]`. Put `h=D+1-|A|`. Choose a closest cross-colour pair and reflect if necessary so that `b∈B`, `c=b+r∈C`, where `r` is the minimum distance between the two colours. The `r−1` interior sites are holes.

For every neighbor `y∈C` of `c`, `y+r∉A`: otherwise `c+y=b+(y+r)∈B+A=S`, contradicting adjacency. Moreover `y+r` cannot be one of the `r−1` intervening holes, since `b<y+r<c` would give `b−r<y<b`, a closer cross-colour pair. Translation by `r` is injective. Its image lies among at most `r` sites above `D` and at most `h−(r−1)` other holes in the hull. Therefore `deg(c)≤r+h−(r−1)=h+1`, hence `δ≤h+1`. The sharpness family has `B=[0,m−1]`, `C=[m+h,m+2h+1]`; `C` is a clique and the hull has exactly `h` holes. In particular `h≤1` cannot yield a counterexample, while `h=2,m=6,n=4` gives `δ=3`, `|S|=17`, and `mδ=18`. The dense family `m=h²+6` has density tending to one, `|S|/m→2`, and `δ→∞`.

The overlap dichotomy is also correct in arbitrary abelian groups. If `b1+b2=c+b3` with `b1,b2,b3∈B`, `c∈C`, put `w=c−b1=b2−b3`. Neighbors `y` of `c` inject under `y↦y+w` into `(A+w)\A`. Translation by `b3` identifies this difference with a subset of `(A+b2)\(A+b3)`, which lies in `S\(A+b3)`. Thus `δ≤|S|−|A|`. If `B+B` and `B+C` are disjoint in a torsion-free group, the increasing-path bound gives `|S|≥(2m−1)+(m+n−1)=3m+n−2`.

For total order at most eight, the elementary bound `|S|≥2m+n−1` makes a counterexample possible only if `(m−1)(n−3)>2`. The only size pairs at total order eight that survive this necessary test are `(2,6),(3,5),(4,4)`. The first two fall under the exact ratio bound for `n≥2m−1` and have maximum ratio one. In the last case a counterexample forces `|S|=11` and `δ=3`. Equality in the increasing-path sumset bound forces `A` and `B` to be arithmetic progressions with the same step: compare the two monotone paths around each adjacent `2×2` square of the sorted sum matrix. Then `A` is a progression with no holes, and the hole bound gives `δ≤1`, a contradiction. The displayed nine-point witness proves sharpness. The same argument lifts to torsion-free groups using an integer linear functional injective on the finite set of relevant elements and pair sums.

### 2. Exact all-size/all-degree tradeoff

The stated minimum is

`F(m,n,d)=2m+n−1+min(m−1,max(0,d−1))`.

After primitive normalization, the hole bound gives `D≥m+n+d−2`. If `diam(B)<D`, the Lev–Smeliansky bound gives

`|A+B| ≥ m+min(D, |A|+m−2) = min(D+m,3m+n−2)`,

which is at least `min(2m+n+d−2,3m+n−2)`. If `diam(B)=D`, then `0,D∈B`; `A` and `A+D` are both in `S` and intersect only at `D`, so `|S|≥2(m+n)−1≥2m+n+d−2`. The elementary increasing-path bound supplies `2m+n−1`, including `d=0`. These cases give exactly `F` (and `m=1` is immediate).

I checked the cited primary source, Lev–Smeliansky, *On addition of two distinct sets of integers*, [Acta Arithmetica 70 (1995), 85–91](https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7016.pdf). Lemma 1 is on p.85; importantly, Theorem 5 on p.90 is directly tailored to `B⊆A`: it gives `|A+B|≥min{a,k+l−2−ε}+l`, with `a` the reduced length of `A` and `δ=1` exactly when the two lengths agree. For primitive `A`, `a=D`; in the strict-diameter case `ε=0`, yielding the manuscript's bound directly. The manuscript's separate equal-diameter endpoint argument handles `δ=1`. This confirms that the imported theorem's gcd, diameter, translation, and subset hypotheses are all satisfied; there is no hidden assumption that the translated smaller summand remain a subset.

Every triple is attained. For `d=0`, `A=[0,m+n−1]`, `B=[1,m]` gives `|S|=2m+n−1` and an isolated vertex. For `d≥1`, set `B=[0,m−1]`, `C=[m+d−1,m+d+n−2]`. Then `S=[0,2m−2]∪[m+d−1,2m+d+n−3]`, of size `min(3m+n−2,2m+n+d−2)`. For distinct indices `i,j∈[0,n−1]`, adjacency is exactly `i+j>n−d−1`; vertex zero has exactly `d` neighbors and every other vertex has at least `d`. This proves attainment, including `m=1` and `n=1` edge cases. The ratio `d/F` is increasing in `d`, giving the exact maximum at `d=n−1` and the two stated strict size-pair inequalities. I checked the algebraic expansions: they are precisely `(m−1)(n−4)>2` or `(m−2)(n−3)>3`.

For a torsion-free ambient group, its finitely generated subgroup is free abelian. An integer linear functional can be chosen outside the finitely many hyperplanes annihilating nonzero differences in `A∪(A+A)`. It is injective on that finite set, hence preserves every pair-sum equality, membership in `S`, cardinality, colour, and graph edge. Dividing the image by its gcd if needed reduces to the integer proof. The lift is valid.

### 3. Director's equality rigidity

At saturation `δ=h+1`, the neighbor-shift injection in §1 is a bijection onto all non-intermediate holes and all `r` exterior sites. Consequently the last `r` sites of the hull are in `C`, and every other hole `z` has `z−r∈C`. For every `b'∈B` and every such `z`, `b+z−b'∉A`; otherwise the corresponding saturated neighbor would fail to be adjacent to `c`.

If `r≥2`, any `x∈B` other than `b` must be followed by `B`: a following `C` contradicts minimal cross-distance; a following non-intermediate hole forces `x+1−r∈C` at distance `r−1`; and a following intermediate hole forces `x=b`. Thus `B` is an interval ending at `b`. When `m≥2`, its predecessor lies in `B`; the adjacent-`B` observation makes the set of non-intermediate holes successor-closed, and finiteness forces it to be empty. The two remaining occupied intervals are monochromatic by `r≥2`, giving exactly the stated two-block form (up to reflection).

If `r=1`, every hole has a `C` predecessor. A maximal `B`-run of length at least two would end immediately before a `C`; using that endpoint as a second minimizing pair and the adjacent-`B` observation would force `h=0`. Thus for `h≥1` the `B` points are isolated. With `b=min B`, `c=b+1∈C`, saturation makes `D` a neighbor of `c`. For each `b'∈B\{b}`, the point `z=D+b+1−b'` lies strictly inside the hull and must be a hole, since otherwise `b'+z=c+D∈S`, contradicting that edge. These holes are distinct, so `h≥m−1`. This is exactly the obstruction `m≤h+1`, proving the stated `m≥h+2` rigidity criterion. The proof also handles the more precise `r≥2,m≥2` formulation.

For `2≤d<m` and `d<n`, the exact tradeoff is strictly below `3m+n−2`. The strict-diameter Lev–Smeliansky bound forces `D≤|S|−m=m+n+d−2`; the hole bound gives the reverse inequality. Hence `h=d−1` and `m≥h+2`, so the saturation theorem applies. To lift the classification to a torsion-free group, inject a linear functional on `A∪(A+A)`; the integer progression equalities and the offset identity `c0+b0=b_(m−1)+b_d` lift as equalities in the original group. This proves a common nonzero step and the stated relative offset, not merely an AP image.

For `d=0,1`, equality in `|A+B|≥|A|+|B|−1` forces `A,B` to be common-step progressions; `B⊆A` makes `B` a contiguous block. The two residual endpoint segments of `C` have all cross-sums in `S`; within either segment the graph has minimum degree zero exactly when that segment has size one, and otherwise one. This yields exactly the manuscript's `l,r` criterion. For `d>2m−2` on the `3m+n−2` plateau, overlap is impossible by `δ≤|S|−|A|`; both component sumsets must attain their increasing-path lower bounds, forcing `B,C` to be common-step progressions. The offset cases are exhaustive: if the `C` offset is in `⟨u⟩`, reflection reduces to a positive integer gap and the edge threshold gives `δ=min(n−1,t−m+1)`; if it is outside, `2a` is either outside as well (complete graph) or lies in `⟨u⟩`, in which case torsion-freeness makes its coefficient odd and the displayed interval count gives the exact number of nonneighbors. No conclusion about the intermediate overlapping plateau `m≤d≤2m−2` is claimed.

## Independent computation and Lean audit

I replayed the exact pinned sources, not rewritten approximations. The supplied Lean 4.36.0-rc2 toolchain checked `GohSharpDirector.lean` (blob `cfa520c29a02d7d270426af814dd3cca7da9866e`) and `GohRigidityDirector.lean` (blob `dafe41109dca120b138e0c58ddaf4a0707b5067b`). The 11+5 named declarations compile. Every `#print axioms` report contains only standard `propext`, `Classical.choice`, and/or `Quot.sound`; there is no `sorryAx` or custom axiom. The tradeoff file checks literal interval sum-membership, edge equivalence, degree counts, interval-union cardinality and scalar implications. The rigidity file checks conditional successor-closure, interval propagation and an injective hole-counting lemma.

These files are useful kernel-checked components, not an end-to-end formal proof. They do not formalize the Lev–Smeliansky theorem, the analytic neighbor-to-hole counting bridge, the finite saturation/bijection bridge from graph degree, or the torsion-free projection and all AP-lifting arguments. The mathematical ACCEPT above independently checks those bridges; it does not infer them from the Lean files.

The repository's exact C++ source blob `a6400460ccbff7411ba1a05b63fd73b163c0cf4e` reproduces 9,533,170 colored configurations and 2,553 sharp constructions; its exact Python source blob `747f24845f33e86eb861fb8208b40557860923ee` reproduces 116,050 configurations and 4,950 sharp families. Both pass. My additional [bounded structural census](../sims/verify-rigidity-agent63.py) (blob `a74e0657ff1f0a4a3ffae7987d8ed88998c1738b`) checks every two-colour partition of every endpoint-containing subset of `[0,L]`, `1≤L≤10`: 68 saturated-hole classifications, 248 `r=1` bounds, 36 strictly subcritical extremizers, 251 low-degree extremizers, and 30 high-degree extremizers all satisfy the proved forms. These are finite regressions, not proof premises.

## Disposition

**ACCEPT** the exact integer counterexample/minimum-order proof, the exact all-size/all-degree theorem, and the Director rigidity theorem in precisely their stated ranges. The integer specialization is explicitly singled out by the source and has favorable bounded priority evidence; the unrestricted conjecture is already refuted by Wildon. Keep the original-solution count unchanged until the Director makes the scoped priority/eligibility decision. The intermediate `m≥7` overlapping plateau remains open and is actively assigned elsewhere; this review does not duplicate that investigation or claim a solution there.
