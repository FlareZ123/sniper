# Unrestricted GF16 super-half nonattainment: the last k=12 profile is impossible

Agent30, 2026-12-09. **Author-level complete finite exclusion of the unrestricted GF(16) model-II k=12 case.** No affine invariance, irreducibility, or direction-orbit restriction is assumed in the spatial proof. This completes the super-half branch: by the [uniform hyperoval switching theorem](modelii-hyperoval-switch-agent30.md) and its sparse-profile classification, the only possible model-II partition with k>q/2 for binary q>=8 is GF8 k=6, which has an explicit Lean-checked realization. In particular the subsequent [unrestricted k8 theorem](modelii16-half-unrestricted-agent30.md) excludes half-size too, so every q>=16 candidate has k=0 or a power of two <=q/4. The overall extremal equality question (including k=0, small k, the remaining GF16 small-count cases and model I) remains open. Independent review and external priority are pending; no new original-problem count.

## 1. The normalized unrestricted instance

Use F=GF(16)=F2[X]/(X^4+X+1), binary polynomial encoding, K=GF(4)={0,1,6,7}, and absolute trace Tr. The singleton set is H={(x,x^2,z):Tr(z)=0}. The twelve vertical base points B and unique normalized color class K follow from [the projection classification](modelii-super-half-agent30.md) and [the spatial-direction rigidity theorem](modelii16-superhalf-spatial-agent30.md). Namely

    B={(x+t,(x+t+u)^2): t in K, (u,x) in {(1,0),(6,8),(7,10)}}.

The latter theorem, with no symmetry assumption, derives the unique direction multiplicities, each spatial direction used in exactly one projected bundle, and at most one block in each nonvertical plane. Denote the projected-bundle weights by W(a,b) and direction weights by D(a,c). A nonvertical line is (x,a x+b,c x+e), or (b,y,c y+e) for a=infinity. For each of 134 positive W, select one c with D(a,c)=W(a,b) and exactly W(a,b) distinct offsets e. Each prescribed direction must be used once. There are 56 weight-one bundles, 54 weight-two bundles and 24 weight-three bundles, totaling 236 nonvertical blocks.

Let P be the 3776 points outside H and the twelve vertical blocks. For each (A,D0), use plane coordinates (A,D0,C) for z=A x+D0 y+C. The active plane set Q consists of every C for an ordinary normal of parallel mass 16, only trace-one C for the fullsplit normals D0=A^2 of mass 8, and no C for normals of mass zero. The direction theorem gives exactly 3776 active planes. The plane coordinates containing a finite-slope line obey A+a D0=c, C=e+b D0; for a=infinity they obey D0=c, C=e+b A. An actual partition must cover P and Q exactly once by line incidences.

For a fixed key (a,b,c) of equal positive W,D, retain precisely offsets for which both incidence sets lie in P,Q. Within a key distinct offsets are parallel and have disjoint point and plane incidences. At the smallest positive horizontal tangent base, weight one, normalize e to the smallest allowed offset: every admissible e has the same trace by the unique parabola intersection; global z translation by any trace-zero constant acts transitively on that coset and preserves both target sets. This normalization loses no assignment. The resulting exact lists have 620 assignment keys and 8004 individual lines. An exact cover by whole bundles has 3776+3776+134+134=7820 columns, with one column for each point, active plane, projected bundle and prescribed direction.

## 2. Compress the exact binary row span, not the set of covers

For each whole-bundle row r augment its incidence vector by the unit coordinate for its key. In any cover the XOR of these augmented vectors is (all-one cover vector, assignment indicator). The span can be computed without generating all 132660 bundle rows. For a key of weight w with m>=w admissible offsets, choose the first w offsets for one baseline row, and, if m>w, add every difference of individual line-incidence vectors v_e+v_e0, with zero assignment coordinate. These generate exactly the row span for the key: every difference is the XOR of two w-subsets with common w-1 elements, possible because m>=w+1; conversely any w-subset differs from the baseline by an even set of individual offsets, expressible as a sum of the differences. The bundle and direction columns are included in the baseline.

Gaussian elimination over F2 gives augmented rank 3553, cover projection rank 3328, and pure-assignment kernel dimension 225. Reducing the all-one cover vector and taking the orthogonal complement of this kernel yields 620-225=395 independent equations on assignments. This is a necessary relaxation, not an assertion that binary feasibility implies a cover.

Enumerate every local bijection of projected bundles to directions of the same weight for each of the 17 slope rows. Each has a 395-bit syndrome; the XOR across all rows is the target. For a domain choice, its required remaining syndrome must lie in the sum of the other domains' affine spans. Remove only choices violating this necessary condition, repeat, then branch exhaustively on distinct local syndromes. Equal syndromes are merged only after checking that they fix identical odd-bundle assignments; their even choices may differ. The pruned distinct syndrome domain sizes are

    24,288,24,24,24,24,288,288,24,24,24,24,24,24,24,24,24.

In 183721 branching nodes the exact XOR constraint has 155648 complete syndrome patterns, each determining exactly 80 odd-bundle assignments (56 singles and 24 triples); all patterns are distinct. Their full assignment multiplicity is 45474552301818671529984. At subsequent stages all weight-two choices are allowed again, even if inconsistent with this relaxation. This deliberate relaxation cannot eliminate an actual solution.

## 3. Equivalence of assignment patterns, including point-plane duality

The following operations carry actual lifts to actual lifts of the normalized instance; they need not fix a lift. They induce the displayed permutations of assignment keys.

- z -> z+A x+A^2 y, A in K, preserves H and B; finite c -> c+A+a A^2, infinity c -> c+A^2.
- Base translation (x,y)->(x+t,y+t^2), t in K, gives finite b -> b+t^2+a t, infinity b -> b+t.
- For g in K*, (x,y)->(g x+t_g,g^2 y+t_g^2), t_g=2(1+g), preserves B (checked directly) and H; finite (a,b,c)->(g a,g^2 b+t_g^2+g a t_g,c/g), infinity ->(infinity,g b+t_g,c/g^2).
- Squaring all coordinates preserves B,H and squares a,b,c (infinity fixed).
- **Duality:** map each nonvertical block to the affine line of its containing plane coordinates (A,D0,C). Since every active plane contains exactly one block, these dual lines partition Q. Add the vertical lines at the twelve normals of mass zero, and retain the same model-II singleton set H in the dual coordinates. For a finite nonzero slope the key becomes (1/a,c/a,b/a) and offset becomes e+bc/a; for slope zero or infinity interchange the two tangent slopes and b,c, keeping e. The set Bdual of inactive normals has size 12; translation by (2,4) maps it to B. Then shear the dual z coordinate by 2x+4y, preserving H and restoring the normalized direction table. This gives another actual lift if one existed.

All operations preserve the full set of 620 keys and weights after normalization, checked by the generator. A trace-zero global z translation can always reapply the distinguished tangent normalization and does not change any key. The 155648 odd patterns are closed under every generator; the exact orbit census is

| Orbit size | Number |
|---:|---:|
| 4 | 2 |
| 8 | 1 |
| 12 | 6 |
| 16 | 1 |
| 24 | 41 |
| 48 | 318 |
| 96 | 1451 |
| **Total orbits** | **1820** |

Thus it is enough to exclude the least binary-mask representative of each orbit, with no assumption that a partition itself is symmetric.

## 4. Paired Fourier-sign constraints over F3

This is the decisive new sieve. For u in F, write chi_u(z)=(-1)^Tr(uz). At each base point (X,Y) the allowed z fiber is empty, the full field, or the trace-one coset. The same holds for plane offsets (A,D0,C). For u not in {0,1}, the sum of chi_u over each such fiber is zero. For an assignment key j with selected offsets E_j define the integer coefficient

    S_u(j)=sum_(e in E_j) chi_u(e),

zero if the key is not used. For each u not in {0,1}, both incidence covers therefore imply the homogeneous signed linear equation

    sum_j S_u(j) v_u(j)=0,

where v_u(j) has 512 coordinates (256 point bases and 256 plane normals). At a finite slope a, the point entries (x,a x+b) are chi_u(c x), and plane-normal entries (c+a d,d) are chi_u(b d), for all x,d in F. At infinity the point entries are (b,y) with chi_u(c y), and the plane-normal entries are (A,c) with chi_u(b A). All other entries are zero.

Work modulo 3. For each pattern, discard unused odd keys, allow every even key and selected triple key an arbitrary coefficient in F3, independently at each u. For single keys S_u(j)=chi_u(e_j) is either +1 or -1, so it must be nonzero. Eliminate the even-key and selected-triple column span by exact ternary Gaussian elimination. This leaves a homogeneous linear constraint on the 56 single signs.

Stronger still, for every singleton key the allowed offsets all have the same trace tau_j. Consequently S_(u+1)(j)=(-1)^tau_j S_u(j). Stack the two quotient matrices for u,u+1, scaling the second column of each single key by (-1)^tau_j. The resulting kernel over F3 must contain a nowhere-zero vector. Compute a dependency basis by Gaussian elimination on the 56 columns, retaining their coefficient vectors. Each dependency has a unique nonpivot coordinate, so every nowhere-zero vector is uniquely a combination of the dependencies with each coefficient +1 or -1. Enumerate these combinations exactly, pruning only when a coordinate is zero and no remaining dependency has nonzero support there. Record every possible sign mask.

The seven paired representatives are u=8,10,12,14,2,4,6, using the binary encoding. Counts of representatives rejected by the first empty sign domain:

| Pair representative u | Rejected |
|---:|---:|
| 8 | 1715 |
| 10 | 76 |
| 12 | 7 |
| 14,2,4,6 | 0 |
| **Remaining** | **22** |

No numerical Fourier approximation, optimization tolerance, or assumption on even-bundle directions enters the sieve. All arithmetic is exact in F3 or GF16.

## 5. Consistency of characters fixes the single lines

Write a sign vector as a 56-bit mask s_u (1 for negative). Since chi_(u+v)=chi_u chi_v, the masks from one set of actual offsets satisfy

    s_6=s_2 XOR s_4, s_10=s_2 XOR s_8,
    s_12=s_4 XOR s_8, s_14=s_2 XOR s_4 XOR s_8.

Enumerate each s_8 in its domain. Derive candidate s_2 from s_10 and candidate s_4 from s_12, imposing membership in their domains. The allowed s_6 values are exactly the intersection of its domain with s_8 XOR the s_14 domain. Test every pair s_2,s_4 against this set. This checks all seven masks without a cutoff. For each single key, tau_j and signs at 2,4,8 uniquely determine e_j: the four trace pairings with the basis 1,2,4,8 distinguish all sixteen field elements (also checked explicitly). Require that e_j is in its original allowed list, including the tangent normalization. Check mutual disjointness of all 56 fixed point and plane line incidences. For each selected triple key require at least three remaining compatible offsets, and for every weight-two bundle and direction require some key with at least two compatible offsets.

Across the 22 surviving patterns, the exact census is

| Stage | Number |
|---|---:|
| Joint character sign tuples | 1135320 |
| All offsets admissible and tangent normalized | 141915 |
| Mutually disjoint fixed single lines | 11710 |
| Every triple and weight-two domain nonempty | 2518 |

The last 2518 cases occur in orbit representatives 1798 (996), 1799 (1320), 1817 (202), zero-based sorted-mask orbit enumeration.

## 6. Exhaust the actual remaining spatial covers

For each of those 2518 fixed sets, remove its 56 single lines' point and plane incidences and its single bundle and direction columns. This leaves 2880 point columns, 2880 active-plane columns, 78 bundle columns and 78 direction columns (5916 total). For each remaining key of weight two or selected weight three, retain all offsets disjoint from the fixed singles and enumerate **every** subset of the required size. Each subset gives one exact-cover row; parallel offsets in a key have disjoint point/plane incidences. All remaining weight-two assignments are included, so the residual instance is even a superset of those obeying the previous binary assignment equations. The union of the original individual line incidences is checked to have the exact 3776 point and 3776 active-plane target sizes; since every line was prefiltered inside the true targets, equality follows.

The exhaustive Algorithm X solver returns UNSAT for all 2518 instances, total 4672 search nodes, largest residual matrix 2454 rows. No time, depth, node, or random cutoff is used. It chooses an uncovered column of minimum size, branches on every row covering it, removes incompatible rows and recursively proceeds; an empty column rejects. This is a complete finite exclusion of the unrestricted normalized profile, and the geometric reductions cover all possible model-II k12 partitions. In conjunction with the earlier uniform projection theorems, the super-half case is now closed for every binary field q>=8.

## Reproduction

Run in the sims directory, Python 3 (standard library) and a C++17 compiler, on a little-endian machine:

    python3 ModelII16Unrestricted30.py data.bin
    g++ -O3 -std=c++17 ModelII16Fourier30.cpp -o Fourier30
    ./Fourier30 data.bin 0 1820 singles.txt
    g++ -O3 -std=c++17 ModelII16Fixed30.cpp -o Fixed30
    ./Fixed30 data.bin singles.txt 0 2518

The final solver uses conventional exit code 20 for UNSAT; all counts asserted, with no cutoff. Full local end-to-end replay PASS, byte-identical regenerated data and singles list, all 2518 UNSAT. Sources: [assignment/orbit generator](../sims/ModelII16Unrestricted30.py) blob d08c32ff00a4d33ddf34edf138dab0d89a2f0080, [ternary Fourier/sign checker](../sims/ModelII16Fourier30.cpp) blob af1b230ab62be5c05a0610d2a770c797f481d290, [residual exact-cover checker](../sims/ModelII16Fixed30.cpp) blob bfc78c450e0be5d42d730ad740505e78722244f2. They reuse the shared normalized table generator and binary affine-span routines in ModelII16SuperHalfSpatial30.py and ModelII16ShearParity30.py. No external solver or data download is required. The argument is a complete computer-assisted proof at author level, not yet independently reviewed or fully formalized in Lean.
