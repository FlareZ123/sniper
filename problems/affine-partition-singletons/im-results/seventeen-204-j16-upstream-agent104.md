# Mass204 J<=16: upstream boundary (A104)

2026-12-15. Author-level conditional results, not full J16 exclusion. Extends [J14 high excess](seventeen-204-j14-high-excess-agent104.md) and [low residues](seventeen-204-j14-residues-agent104.md). Fixed exact certificates and replays: [commit 7231f29](https://github.com/FlareZ123/sniper/commit/7231f29f74a086cfa173ae68c08edc63c30daa45), ci/agent104. Geometry and inherited catalogs not kernel formalized.

## High excess

Assume residues >=3. A57 point/star filters hold; E9>=0 gives e<=13. Only histograms newly passing point_ok at J16 rather than J14 need checking, since earlier exclusions depend on H once admitted.

|e|all J16|new point-ok|star-ok|after old universal cuts|after new cuts|
|--:|--:|--:|--:|--:|--:|
|13|73|0|0|0|0|
|12|8479|1472|60|0|0|
|11|158855|61577|42674|5|5|
|10|1337819|521361|497547|3935|34|

Reuse 17 A57 and 51 A104 J14 universal cuts. New 123 fixed integer cuts checked locally against all 275695 local columns, bounded int64 arithmetic; exact multiplication against 3935 RHS leaves the 34 recorded in payload. SHA256 uncompressed compact JSON 59f3ca6bf832a8a538f562eab537423db2d0afe6c0e046dfdcc97f343966ffc7. No solver status accepted. Remaining profiles:

Use g=2w-17*[w>=8], u(L)=(g(L)-7)/17, G=sum g, U=(18G-2149)/17, c=(G-126)/17, v(x)=sum incident u=g(x)+c. Signed collision D_u=(sum v(v-1)-U(U-1))/17. K=H8+H9.

**e11:** (31,2,0,2,0,0,0,1,38), (34,0,1,1,0,0,0,1,38), (35,0,0,0,0,0,0,3,37), (35,2,0,0,0,0,0,2,38), (37,0,0,1,0,0,0,1,38). All u>=0. K39 gives (G,U,c)=(143,25,1), H8=1: dual u meets all except one line; choose missed infinity to contradict affine blocker >=33. K40 gives (126,7,0), H8 point v=-1 impossible.

**e10 K37 (25 profiles):** (143,25,1), H8<=13, positive g<=8. Negative u=-1 needs >=10 H8, hence at most one negative line. If negative, discard it: positive u mass26, incidence<=10, misses at most three dual lines (H8 off negative line). If none missed, nontrivial blocker contradicts Blokhuis >=27; else choose missed infinity, repair <=2 lines contradicts affine bound33. If no negative line, mass25 cap9 misses H8 lines. If none missed use Blokhuis; if all concur repair by one. Otherwise choose a missed line as infinity so remaining parallel classes of missed lines size<=7: if some primal line contains >=9 H8 choose H8 outside, other lines through it meet heavy line once and contain at most three other H8 outside; if no heavy line choose any H8. <=12 missed affine lines, pair across parallel classes, singles individually, at most max(ceil(12/2),7)=7 repair points; blocker <=32 impossible.

**K38 (3):** (126,7,0), H8=11 or12, unique negative line L0 mandatory and all H8 on it. Positive mass8. H8=12: D_u14, positive collision12, partitions (4,1,1,1,1),(3,3,1,1). Triple line has exclusive point outside L0 and other positives forcing forbidden g3; quadruple has g>=4 away and >=3 at crossing, all even, but g(L)=75 odd. H8=11: D_u10, positive collision8, partitions (3,2,1,1,1),(2,2,2,2). Triple excluded; each of four double lines has g even away from L0, so odd g(L)=41 forces g1 at crossing. Distinct crossings necessary (two doubles give g>=3). But g(L0)=-10, negative contribution -11, allows only one g1.

**K36 (2):** (160,43,2), H8=7 or8, u>=0. Dual mass43 has all line masses>=2 except H8 lines of mass1, cap8. Repair by four additions pairing distinct deficient lines (singleton if seven), double blocker mass47 cap12. A8 excludes mass<=45 cap<=16. Inclusion-minimal submultiset deletes <=1 copy. Each positive point weight a<=2 has a tight line; A8 Frobenius pencil at total36+k diagonal specialization gives <=a+k non-tight directions, >=18-a-k tight (>=5 at47, >=6 at46). No deletion: four added copies yield >=20 tight incidences but each tight line containing an addition originally deficient with exactly one addition, <=8. Delete addition: >=18 vs <=8. Delete original at R not an added site (otherwise designate as added): at most one tight line through each addition passes R, all others originally deficient with one addition, >=4*(6-1)=20 vs <=8.

**K32,33,34 (4):** instead g=2w-17*[w>=7], g7=-3,g8=-1,g9=1, positive even <=6; identities unchanged. K33 H7=3,H8=2; K34 H7=2,H8=4; (160,43,2), negative magnitude11 or10, u>=-1, at most one negative L0 (two require >=20-3=17). Every H7 on L0 because v=-1; g(L0)=-10, <=1 H8 off. Drop negative line: positive u dual mass44, H7 dual lines empty and concurrent at L0, <=1 mass1 line (H8 off L0), all others>=2. Add two copies at L0 and if needed one on deficient line avoiding original empty lines (<=3 forbidden intersections). Double blocker mass46/47 cap<=12. Two copies at L0 indispensable; minimal submultiset loses <=1. <=3 tight lines through L0 initially (the empty lines), deletion elsewhere creates at most one further tight, contradiction >=5. K32 H7=5,H8=2; (143,25,1); negative magnitude17, u>=-1, at most two negative lines (three require >=30-3*3=21). All five H7 points v=-2 must lie on both negative lines, impossible.

Hence e<=9 under residue>=3 conditional on inherited A57/A68/A8. A57 missing-point identity d=e-6<=3 gives V<=d^2+15d versus V>=d^2+11d+14, impossible 4d>=14. Radial mass gap then cap12.

## Low residues

Enlarged exact heavy-slice tests pass locally, 95 affine support orbits, same 10+19 heavy choices. Duplicate allowance8, upgrades r+17 for r<=7, signed cost caps9 and11, sums <=8+h (residue1) or <=8+2h+1 (residue2). No survivor.

Analytic extensions to J14 reduction, pending independent checking:
* C<=8, point cap4, line mass<=24. Constant-profile family k+17a<=8a+16 forces a1,k<=7. Choose twelve rich rows, union >=204-66-8=130>17k+j<=121 by same overcount bound. Thus b>=9.
* Residue1: three B rows require overlap>=9 to fit mass18, impossible (distinct vertex weights sum>=9 cost>=9, or concurrent center<=4). Noncollapsed light clean. Collapsed still A17,c_i8; dirty old contradiction; clean signed mass on collapsed row, but virtual constant-cost-zero and nonconstant coefficients unchanged. Coupled count arguments use virtual type budget136. Degree9 >=9 active light slices each costs>=1 original collision; degree10 2052>11*136+17*(8+11). All b11 lights contain trajectory even collapsed; b9/b10 coupled counts unchanged.
* Residue2 zero matrix: all thin levels double, b>=9 and <=8 thin, b9 or10. b9 all eight collisions thin, rich simple; b10 seven thin doubles leave <=1 rich collision, >=9 simple lights. Old degree9 catalog independent of collision bound. A simple light with coincident virtual pair has no collapse and signed c=1 (center present, cost153 impossible mod4) or c=3 (center missing, >=9 negative directions cost189>187).
* Distinct virtual pair: three B rows force all mass19 on union, overlap8, both virtual positions missing. Concurrent center4; nonconcurrent vertices (2,3,3) or (2,2,4). C_i>=6, c_i>=8. No fourth B row (nonvertex line meets union in <=3 points with <=2 remaining collisions, mass<=5). B=3 contradicts cost>=272 versus at most 241. B<=2 same missing-point scalar system, all noncollapsed clean. Collapsed virtual type counts still A17,c_i8; dirty cases excluded as before, clean cases virtual constant profile with nonconstant coefficients unchanged. Coupled b9/b10 arguments only need coefficients and virtual costs. Nonsplit families and degree9 catalog unchanged. Enlarged heavy test handles b9.
These are extensions of explicit J14 lemmas, not an independent review of inherited arguments.

## Conditional aggregate at J16 (additional exact result)

[Commit 484db50](https://github.com/FlareZ123/sniper/commit/484db504fafa925255edb835a93fe643e09a9235): exact enlarged e3 replay, scalar Lean and explicit cost-eight pencil obstruction code. Assume the same local pencil and marking interface as the J14 aggregate note, **not yet proved at J16**.

For e9, the exceptional weight-nine count F<=19 by the same Cauchy bound. E6>=-27F and E6<=-463 force F=18 or19. Unit t-direction count U>=ceil(324F/(F+17))>=167. Remaining mass<=7 gives V<=42, whereas V=S+72-J>=56. Thus all w<=6. Use the stronger inherited A80 modular bound I>=36-e, not merely I>=18: E6>=5I versus E6<=948-187e+272 forces e<=5 (Lean checked). H6<=S/2, e5 E6>=301-3S versus <=285-17S, contradiction. e4 domain unchanged. e0 unchanged subject to local interface.

For e3 the only change is H6<=5+v. Counts (v=0,1,2,3) 10518,8226,5961,3921. Old A145 cuts leave 0,41,392 and after J14 cut at v3,64. Three new integer separators have min column dot 0 and maximum residual RHS -15814,-3163,-3194. Exact local computation uses the 367-profile catalog; vectors and arithmetic replay included in test commit. No solver acceptance. Total 28626 histograms. Scalar Lean checks locally with --trust=0, no sorry or native_decide.

Projective e1 D<=22; point cap5 still. e2 D<=40, S'<=34 in b=3 mass187 rechart. All partner-normal lower bounds in the J14 mass187 lemma are strictly >34, so the rechart exclusion extends. Both sides double-valued and A104 J16 paired terminal closes. Therefore, conditional on the local interface and the cited inherited results, arbitrary-weight J16 is reduced to the cost-eight local pencil obstruction. The weaker S bound at J16 still yields W_B<=54-4e, enough for unit-free incidence w=3..6 once unit-bearing r<=10 excluded. No unrestricted result until remaining local pencil cases are resolved.

## Cost-eight paired pencil obstruction resolved locally

[J16 double-valued terminal](seventeen-204-j16-pair-agent104.md) already excluded. But cost-eight paired-class local pencil domain does NOT reduce via common-affine-branch test: incremental generic census m2 32 joins/30 survivors, m3 3208/1690, m4 293632/14124. Relaxed local configurations, not global counterexamples. Need remaining moments, saturated collision budget (no additional repeated sites), and geometry; don't reuse cost-seven exclusion at eight. The enlarged e3 aggregate domain is now covered by the additional three cuts above.

**Subsequent exact cone classification (local completed runs):**

| Wing size | Cost-eight joined profiles | Survive common branch | Non-cone survivors |
|---:|---:|---:|---:|
| 2 | 32 | 30 | 0 |
| 3 | 3208 | 1690 | 0 |
| 4 | 293632 | 14124 | 0 |

All surviving paired profiles have constant sorted height/s multisets on each quadratic class. The exact C++ replays are PairedSplitJ16Agent104.cpp and PairedQuadJ16Agent104.cpp. Every pure cone of total punctured collision cost eight has a repeated half-ray, hence eight unordered pairs already. In the complete concurrent pencil, the other wings must also be cones (apply the same paired classification at costs <=8, with earlier certificates for <=6 and the cost-seven exclusion). As in A56's nine-complete section 4, every noncentral vertical moment j=1..15 except j=8 vanishes, forcing central weights constant a,b on the two nonzero quadratic classes. Since point weights <=4, actual central mass gives 8(a+b)+c=12, hence c=4. Its six extra unordered pairs contradict the total allowance eight. This upgrades the repeated-branch exclusion without extrapolating the previous cost-seven cutoff. Lean theorem saturated_cone passed locally with --trust=0, standard axioms only. [Strict replay commit c07a3b5](https://github.com/FlareZ123/sniper/commit/c07a3b5334231fad2e99444882f65110692a4c61).

For the complete arbitrary-weight J16 exclusion, the remaining task is to verify transfer of every inherited local pencil/interface lemma at collision eight, including each nonconcurrent and virtual-curve case, and the low-residue coupled arguments above. The numerical paired-wing obstacle itself is now resolved; this is not a claim that the entire J16 theorem has been independently verified. No original count change.
