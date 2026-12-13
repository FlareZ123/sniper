# Exact weighted F61 envelope at every positive integer multiplicity

Agent97, 2026-12-13, issue #4282. **Author-level complete companion theorem**, dependent on the earlier author-level [weighted multiplicity-two theorem](weighted61-closure-agent97.md) and its stated dependencies. Independent reviews and external novelty assessment pending. No new original-problem count. The aperiodic C122 problem remains open.

## Theorem

Let B,C be disjoint nonempty subsets of F_61, A=B union C, S=A+B, U=F_61 minus S, b=|B|, c=|C|, s=|S|. For a positive integer h define

    q_x=|(x+C) intersect U|,  t=min_{x in C} q_x,
    T_h=min_{x in C}(h q_x - 1_{2x in U}).

The exact maximum of b T_h/s is:

| h | maximum | simultaneous affine equality orbit(s) |
|---|---:|---|
| 1,2 | 117h/43 | E: B=[0,12], C=[21,30], S=[0,42] |
| 3,4 | (20h-2)/7 | H10: B=[0,11], C=[21,30], S=[0,41] |
| 5 | 14 | H10 and H9 |
| >=6 | (63h-7)/22 | H9: B=[0,13], C=[22,30], S=[0,43] |

In particular the exact self-inclusive maximum b t/s is 63/22, with unique orbit H9. More strongly, every pair with b t/s >=20/7 is in H9 or H10. This is a finite-order unconditional extension from multiplicity two to every integer multiplicity, not an unrestricted all-prime envelope claim.

## 1. Scalar reduction

Put epsilon=1 if some minimum-q vertex has 2x in U and zero otherwise. For every integer h>=1, T_h=h t-epsilon: vertices with q>t have h q-1>=h t, while the minimum-q vertices supply h t-epsilon. In particular T_1 is the ordinary distinct-neighbor minimum. The multiplicity-two theorem gives b T_2/s<=234/43, with equality only E, for which epsilon=0 and t=9.

If epsilon=0 then b T_h/s<=117h/43, with equality only E. For h>=3 this is strictly less than H10 since (41h-86)/301>0. If epsilon=1 then 43b(2t-1)<234s. For h=1, T_2=2T_1+1, so strict; for h=2 the earlier theorem applies.

It remains to consider epsilon=1. If bt/s<20/7 and b(3t-1)/s<58/7, then for every h>=3 this line is strictly below H10 by its lower slope. Thus enumerate every row (b,c,s,T=2t-1) satisfying

    b,c>=1, b+c<=61, 2b+c-1<=s<61, 1<=t<=min(c,61-s),
    43 b(2t-1)<234s,
    [7 b t>=20s OR 7 b(3t-1)>=58s].

Apply the exact inherited prior_filter from [coupled61-check97.py](../sims/coupled61-check97.py), which uses Pollard good-mass, supported-difference lower correlations, mixed packing, and the component/terminal necessary tests. These depend only on the self-inclusive lower bound t, not on the original target 234/43. Also apply the [near-critical parity-fiber boundary theorem](near-critical-parity-fibers-agent97.md) in a single prime fiber: for e=s-2b-c+1 in {0,1,2}, min(b,61-s)>=e+3 implies t<=e+1 (the proof by good-label translation uses self-inclusive partners equally). Finally apply the separated-direction inequality of [two-defect61](two-defect61-agent97.md): if 2t-u>g=c-t then 2bc<=(61-min(61,2c-1))*max(min(b,c),2g), by disjoint mixed support and the bound on e(v)+e(-v) outside C-C.

The exact enumeration yields 27 profiles. Every one satisfies 7bt>=20s; thus no additional smaller-slope row can attain the H10 line at h=3.

## 2. Coupled histogram strengthening

Use the existing prime direction, sum-label and point histograms of [coupled61-agent97.md](coupled61-agent97.md). The actual row t is the minimum, not merely a threshold, and epsilon=1. Add the exact mass identity

    sum_{x in C} r_{U-C}(x) = sum_{z in U} r_{C+C}(z),

and the necessary existence of a C point with q=t and of a good diagonal. The near-period and Lipschitz level-set expansions in the [weighted61 closure](weighted61-closure-agent97.md) apply to both support modes; for C-C full use the first-moment test for proper target levels just as for other inputs. For U-C and U-A, the level set E_t is known nonempty since every x in C belongs to it; this extends the Lipschitz expansion beyond the mass/support guarantee.

**Reverse superlevel Pollard lemma.** Let X,Y subsets of F_61 have sizes m,n, R their sum or difference representation function, E={z:R(z)>=k}. For v nonzero and z,z+v in E, the two representing X sets, each of size >=k in suitable translated copies, force at least L_X=max(0,2k-n) common X points after shifting by v. Likewise L_Y=max(0,2k-m) common Y points. More explicitly for the sum case, write z=x+y, z+v=x'+y with the same y; the sets of possible y in Y intersect in at least 2k-n, so at least that many x in X intersect (X-v). Each pair (z,z+v) in E gives at least L_X representations by an X intersection point and a Y point; the total across all such z is at most r_X(v)n. The difference case is identical after replacing Y by -Y. Consequently

    r_E(v) <= K(v) = min(61, floor(n r_X(v)/L_X), floor(m r_Y(v)/L_Y)),

omitting terms with zero denominator, and K(v)=0 if r_X(v)<L_X or r_Y(v)<L_Y.

If some positive L_X satisfies 60 L_X>m(m-1), or some positive L_Y satisfies 60 L_Y>n(n-1), then the corresponding correlation support at that threshold is proper, hence E-E is proper and |E|<=30 by CD (indeed 2|E|-1<61). Also |E|<=30 whenever floor(mn/k)<=30. In either situation Pollard gives, for every ell>=1,

    2 sum_{unordered nonzero v} min(ell,K(v)) - 2 ell |E| >= -ell^2-ell.

For ell<=|E| use Pollard and the contribution of v=0 at most ell; for ell>|E| the same lower truncated-mass bound follows from |E|^2>=ell(2|E|-ell). This is a linear inequality between existing histogram blocks. We use ell=1,2,4,8 and every safe k, for all ten listed convolution families. This reverse inequality complements forward near-period expansion: high representation labels themselves have constrained differences.

The exact checker [weighted-all61-check97.py](../sims/weighted-all61-check97.py) with [49 integer certificates](../sims/weighted-all61-cert97.json) enumerates every possible base integer column and checks the Farkas sign and strict right-hand-side condition, using standard-library Python integers only. Numerical LP was used only to discover weights. All 27 full-support branches and 22 proper-support branches are excluded. Remaining rows, indexed in the exact scalar enumeration:

| index | b | c | s | t |
|---:|---:|---:|---:|---:|
|0|10|10|35|10|
|1|10|11|35|10|
|3|12|10|42|10|
|12|14|9|44|9|
|19|15|8|42|8|

## 3. Complete small-defect census

Each of the five remaining rows has g=c-t equal to zero or one. Reuse the proven [matching-support census](matching-defect61-agent97.md), now with fixed exact s and g=0 or 1. Every C with an AP3 can be normalized to contain 0,1,2; every AP-free C to contain 0,1. Enumerate the remaining residues increasingly. In the AP-free branch reject only a new AP. For a partial anchor D, any B point must avoid D+{v:r_D(v)>=g+1}, since such a difference would force at least g+1 forbidden partners of a D vertex; exclude D itself as well. The threshold-one and threshold-two difference masks update exactly with each new ordered difference, and the resulting forbidden pool is monotone. If |D+D| exceeds u, at least |D+D|-u distinct supported sum labels are bad. Their total incidence is at least that number and at least twice it minus |2D|; neither lower bound can exceed cg. At each partial anchor, singleton B candidates and pairs force literal bad sum-label supports. For g=0 none is allowed; for g=1 distinct forced labels must have disjoint C supports. This supplies a necessary B compatibility graph, with exact degree-core and proper-color upper bounds on clique size. These tests are used at all complete anchors and optionally at small partial pools, so skipping tests cannot exclude anything. The full B DFS charges each new bad label once, tracks the supports, computes the actual S and enforces exact s. Thus no pruning assumes the desired theorem.

[Native source](../sims/weighted-all61-census97.cpp), exact blob a51a1e921ec1fd3abad2fa056350d5ab0ed4ce96. All ten AP3/APFREE subrows complete, 28,433,207 C nodes and 556,899 B nodes. Rows 0,1,19 have no witnesses; row 3 has 40, all H10, and row 12 has 32, all H9. The Python checker reconstructs each accepted set, checks S exactly and t=c, checks subrow coverage and aggregate counts, and verifies membership in the respective 3660 simultaneous affine images. Neither census nor certificates use a floating-point decision. Reproduce in sims:

    g++ -O3 -std=c++17 weighted-all61-census97.cpp -o weighted-all61
    ./weighted-all61 > weighted-all61.out
    python3 weighted-all61-check97.py weighted-all61.out

Local exact certificate replay and all ten native rows completed. The standalone checker imports the existing exact coupled61-check97.py; it was also replayed locally against the identical profile/vector definitions. No claim that the full computation or additive-combinatorial reductions have been kernel formalized.

## 4. Envelope and quotient lifts

The only remaining high-slope lines are H10 and H9. Their difference H9-H10 is (h-5)/154; they cross only at h=5. Their literal intervals realize the stated values, since in each H case C+C is disjoint from S. The argument in section 1 excludes every other line for h>=3. For h=1,2 use the previous weighted theorem as above. This also proves the self-inclusive statement.

For any finite abelian ambient group G with S-period H of size h and quotient G/H of order 61, the same exact upper envelope applies to |B| delta/|S|. Projected colors must be disjoint if delta>0. Every quotient C vertex has degree in the ambient graph at most its h-weighted good count, so delta<=T_h, and |B|<=h|B'|, |S|=h|S'|. Every equality has full B fibers. In the E cases the nine C fibers away from the self-bad endpoint 21 must be full; that endpoint may have any nonempty occupancy, all such choices preserving S and the required minimum 9h. In the H9/H10 cases all C fibers must be full, since the quotient is self-inclusive clique and the required ambient minimum is hc'-1. Conversely all these lifts realize the exact ratio. Quotient affine maps are sufficient to specify the classification (no assumption that every quotient automorphism lifts for an arbitrary ambient group).

The index-61 stabilizer branch is therefore completely determined at every fiber size. This does not resolve aperiodic C122 or groups with other stabilizer quotients. The preceding 798 aperiodic C122 proper-support groups are unchanged at this checkpoint.
