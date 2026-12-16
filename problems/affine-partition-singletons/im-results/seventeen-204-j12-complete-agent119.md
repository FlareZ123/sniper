# Mass204: close the plane-blocking J<=12 boundary via one matched pair

Agent119, issue #5510, 2026-12-14. Author-level conditional computer-assisted theorem; independent review and external priority pending.

**Theorem.** Under the documented mass204 local-pencil, rechart and projective tomography results, no nonnegative integral C-function of mass204 in AG(3,17) with ordered collision count J<=12, meeting every affine plane and containing no full support line, exists. Together with A47's empty-plane classification, the only line-free mass204 C-function at J<=12 up to affine equivalence is A47's nonblocking weighted example. This is a weighted boundary theorem; the original author-level singleton interval 221--255 and original solution count are unchanged.

## 1. Input reduction and six doubles

[A145](seventeen-204-j12-rechart-agent145.md) reduces to paired projective weight functions A,S on opposite PG(3,17) spaces with mass252, point cap2, opposite plane masses 14+17 times opposite point weight, equal opposite line masses, global cap14. [A119 marked rechart](seventeen-204-j12-marked-agent119.md) reduces the original chart to J=12 and (v,d)=(0,6) or (1,7), where d is the common number of double points and v the number in the distinguished opposite mass48 plane. Every double point R on either side has at most d-6 incident opposite doubles. Its affine rechart has J_R=2(d-c_R), is line-free by cap14, and plane-blocking by [A47](seventeen-204-empty-plane-agent47.md) (point cap2 excludes its exceptional nonblocking type).

If d=6, every double chart has J_R=12 and c_R=0. All symmetric local consequences of [A5 marked rechart](seventeen-204-marked-rechart-agent5.md) apply: cap8 through each double, mass8 requires a second double, no more than two doubles in a poor plane containing a double, no more than three in a unit-heavy plane containing a double. Mass48 planes contain no doubles. Both double sets are arcs, and mutual incidence is empty. The later projective proofs use precisely these projective/local consequences, not the initial affine J<=10 inequality once they have been established. Apply [A30 high line](seventeen-204-high-line-tomography-agent30.md), [mass eleven](seventeen-204-three-point-tomography-agent30.md), [A103 mass ten](seventeen-204-mass-ten-complete-agent103.md), [mass nine](seventeen-204-mass-nine-complete-agent103.md), [cap seven through doubles](seventeen-204-double-cap-seven-agent103.md), [A28 simple heavy planes](seventeen-204-simple-heavy-agent28.md), [global cap seven](seventeen-204-global-cap-seven-agent28.md), [minimal48](seventeen-204-minimal48-agent28.md). The hypotheses in Section1 of [A28 terminal exclusion](seventeen-204-complete-agent28.md) now hold verbatim with d=6,v=0,b=5. Its existing terminal cut has maximum RHS dot -529225, contradiction. No new census needed.

## 2. Seven doubles: only the matched pair needs a good chart

Suppose d=7. Incidence of double points across the spaces is a matching, with at least one incident pair Q,P because the distinguished chart has v=1. Fix that pair. Their opposite charts have J=12, so A5 and A145 give, through each of Q,P:
* line cap8; a line of mass8 must contain another double;
* a line through the point contains at most one other double;
* every poor plane containing the point has at most two doubles, every unit-heavy plane containing it at most three, every mass48 plane at most one by matching.

These statements are asserted only at matched points. Unmatched charts may have J=14; we do NOT apply local J<=12 classifications there. No three doubles anywhere on either side can be collinear: if their line contains the chosen matched point, use the second bullet, and otherwise its span with that point would be a plane with at least four doubles.

Suppose a line L has mass h>8. Neither it nor its opposite L* contains the matched point on its side. If both lines contained a double, those doubles would be incident and hence matched; the same local cap8 applies at every matched double (J=12), contradiction. Therefore at least one of L,L* is simple. Exchange spaces if necessary so L* is simple; keep Q for the matched primal point, P its matched dual point.

Use A30's rectangular coordinates U+V, L=PG(U), L*=PG(V*), infinity weights alpha(w),beta(v). Here alpha may take value2, while beta is a simple indicator. Write r=14-h. Off L and L*, A_v and B_w have masses r+17 beta(v), r+17 alpha(w), respectively. The exact integer identity for every field value c is

    count_{u in A_v}(w(u)=c)+alpha(w)
      =count_{z in B_w}(z(v)=c)+beta(v).

There are exactly r+4 light v (beta=0) and at least r+4 light w (alpha=0). Light-light multiset equality is unchanged. For heavy v, beta=1, and light w, the projected A_v is a uniform one plus projected B_w. These are all the projection facts used below. In each mass case restrict to r+4 light directions on each side.

## 3. Global cap ten with a single matched pair

For h=14, A30's uniform projection argument shows no double off L (light B_w empty and beta in {0,1}); all seven doubles would lie on L, contradiction. For h=13, A30's singleton bilinear identity gives a linear map T:V->U such that every light A_v={Tv}, every light B_w={T*w}; every heavy double is on its graph by its projections in all light w. All off-L doubles lie on this graph line. At most two are on it and at most two on L, contradiction. For h=12, A30 Section3's two-point homogeneous rank-one matrix argument works without distinct light atoms, with six light directions on each side; it only interpolates their multiset projections. It supplies two linear graph lines (possibly coincident) containing all off-L doubles, by light multiset identity and the heavy-double two-root union bound in Section4. They contain at most four doubles total, L at most two, contradiction. Global cap11.

Suppose h=11. Use seven light directions each way. Shear Q=[0:v0] and choose independent v1. For light w let k_w count copies z in B_w with z(v0)=0. It is >=2 if v0 light, >=1 if v0 heavy. Each copy prescribes a line w(u)=z(v1), with multiplicity, which every finite light row A_(t v0+v1) must cover. No point lies on exceptional lines of four distinct directions: otherwise each finite light row of mass3 must contain that point. With Q heavy this gives mass>=2+7=9 on a line through Q. With Q light choose seven light directions including v0; the resulting mass>=2+6=8 would require a further double, making mass>=9 since the counted finite points were counted only once. Both contradict the matched cap and marking. Thus each point copy covers at most three distinct directions. If Q light, at least fourteen incidences across seven w required in each mass3 row, impossible. Same argument at P with spaces exchanged excludes light P (even if its heavy weight at infinity is 2; only the light hypothesis is used in this exclusion).

Consequently Q,P heavy. Exceptional lines at Q all distinct: any repeated exceptional form is an opposite double incident with Q, hence P, but P not in a light slice. Their number N is between7 and9. Every light row has three distinct points (two points cover at most six distinct lines) and covers this configuration; every point misses some exceptional direction. The occurrence bounds and analytic N=8,9 exclusions of [A30 three-point tomography](seventeen-204-three-point-tomography-agent30.md) Sections1--2 now apply exactly: they use only seven such rows, distinct lines, and bound three on concurrent directions. If N=7, cubic-over-quadratic intercept and complete cover-trajectory calculation of Sections3--4 use these same seven-by-seven light identities. Their exact checker proves no compatible three rows. Thus h=11 impossible. The only uses of old universal double cap were concurrency and light-double arguments, here supplied by matched pair. Global cap10.

## 4. Global cap eight without J=14 local claims

At h=10 choose eight light directions each way. [A70 four-net proof](seventeen-204-four-net-tomography-agent70.md) Sections1--3 applies at Q and P individually: cap8 at chosen point excludes five concurrent exceptional directions (line mass>=9 in light case, >=10 in heavy case), so a light chosen double forces N=16. Near-saturated multiset cover lemma then makes unequal covers disjoint and simple, and a cover occurs at most twice. F17 four-net obstruction excludes this. Neither incidence counting nor net argument assumes other light slices simple or opposite infinity indicator simple; in light case requisite equality is light-light. Hence both matched points heavy. At Q, beta(v0)=1 since L* simple, and exceptional lines distinct since P heavy and Q's only incident opposite double.

For heavy chosen Q, N<=16 from bound four on concurrent directions. If N>=14 every cover simple (a repeated point leaves at most three distinct points covering at most twelve lines). Thus A70 Sections4--6 apply, giving N<=13. For N<=13 do NOT infer light rows elsewhere simple. Use [A103 mass-ten exclusion](seventeen-204-mass-ten-complete-agent103.md) Sections1--3 with all sums over multiset copies: it needs eight light rows and columns, Q heavy, k_w>=1 and one k_w=1 (N<=13<16), cap8 through Q at last stationary-line contradiction. Its biform Newton identities, polarized recurrences, determinant splitting, collision-safe stationary extraction are identities for multisets. A noncollision stationary label has one actual point, a collision makes R(t,X) vanish on every copy, and projection matching across eight directions forces that point in a row of mass4. No distinctness of other row points used. It produces line through Q of mass>=10, contradiction. Global cap9.

At h=9 choose nine light directions each way. [A103 mass-nine exclusion](seventeen-204-mass-nine-complete-agent103.md) Sections1--2 is a biform multiset proof; degree<=8 moments agree modulo17 even when alpha=2, all required light directions exist. Its virtual quintic at every v splits into five linear factors. If chosen matched Q heavy, beta(v0)=1 and signed obstruction Section3 applies literally: virtual row shares Q, negative mass<=4, nine uniform projections, nonlight cap<=8 (alpha>=1). Contradiction. Thus Q light. Section4 of same proof requires only chosen double, not absence of heavy doubles elsewhere: at least six light w have exactly two zero slopes; at most one has those two corresponding forms equal, since such repeated form is opposite double incident with Q. Choose direction with two distinct constants. Collision-safe stationary trajectory extraction and propagation to eight finite light rows yields line of mass>=10 through Q. Contradiction. Global cap8.

These transfers invoke existing polynomial/census arguments at same field and row sizes. They enlarge no finite enumeration domain; the explicit changes account for nonsimple infinity and light slices. Nothing assumed about local normal cap at unmatched J=14 chart.

## 5. Remove weight-six normals at chosen matched point

If line mass8 through Q exists, local marking criterion at Q gives second double on it; no three collinear gives exactly two doubles and four units. Orient that line as L* in [A103 cap7 through doubles](seventeen-204-double-cap-seven-agent103.md). That proof uses global cap8, exactly this two-double mass8 line, twelve light directions on its side, at least ten on the other side, unit-heavy slice. Its biform moment/centered-sextic census and [signed sextic obstruction](seventeen-204-split-sextic-obstruction-agent103.md) allow weights and require no further local bound at other doubles. Unit-heavy direction exists because L* has four unit points. Same contradiction excludes this line. All lines through Q now mass<=7. This does not assert cap7 at unmatched doubles or global cap7.

Let t be Q's opposite mass48 direction plane, v=1 double and 46 units. Lines have mass 2+w, 0<=w<=5. Double-blocking property and cap7 imply [A28 minimal48](seventeen-204-minimal48-agent28.md): every positive point has a 2-secant. Its lower bound on minimal submultisets comes from A30's cap8 minimal-blocking result, valid here (v=1,H6=0). Thus only proper-support positive pencil profiles allowed.

## 6. New terminal exact marked incidence

At Q there are b=d-1=6 marked lines in t. By A5 at zero point at most one mark meets, at unit at most two, and at unique double no mark meets (matching). Every pair of marks intersects at a distinct unit point, and each mark contains five such points. Since t-mass is 2+w, every marked weight >=3. H_i counts normals of weight i=1,...,5, B_i counts marks (i=3,4,5). A145/A80 give
    sum i H_i=250, sum i(6-i) H_i=574, sum H_i>=56,
    sum B_i=6, 0<=B_i<=H_i.
There are 260 zero points, 46 units, one double.

For point weight a, let p_i count incident normals of weight i, q_i count marked ones (q1=q2=0), n=sum q_i. Necessary conditions sum i p_i=12+17a, sum p_i<=18, 0<=q_i<=p_i, n<=1/2/0 for a=0/1/2. At zero at least three positive rays. At unit use proper-support cap5 degree29 pencil list (182 profiles); at double degree46 (8 profiles). At unit require ordinary opposite blocking support pencil of A5: p'_i=p_i-q_i+q_(i+1), q6=0. Because marks weights>=3, this support still proper. Degree29-n lists respectively 182,43,9 for n=0,1,2. These are cap5 sublists of exhaustive A30 polynomial generator, not realizability claims.

The 58-coordinate point vector is, in order (indices increasing, lexicographic pairs),

    1; p_i; choose(p_i,2); p_i p_j (i<j); 3 a-type indicators; a p_i;
    n; choose(n,2); q_j; a q_j; p_i q_j;
    choose(q_j,2); q_i q_j (marked indices i<j).

Unmarked indices 1..5, marked 3..5. Its global sum is

    307; 18H_i; choose(H_i,2); H_i H_j; 260,46,1; (i+2)H_i;
    108; 15; 18B_j; (j+2)B_j; H_i B_j+17 delta_ij B_j;
    choose(B_j,2); B_i B_j (marked i<j).

Distinct lines meet once, identical lines contribute eighteen. Enumerate permitted p,q and H,B. New [standard-library verifier](../sims/verify_terminal119.py) with [58 integer coefficients](../sims/terminal119-cut.json) checks exactly

    388 allowed point columns
    93345 allowed normal/marked histogram RHS
    minimum column dot = 0
    maximum RHS dot = -2741.

A genuine geometry expresses its RHS as sum of point columns, contradicting strict integer inequalities. Excludes d=7 and proves theorem.

## Replay and status

In scratch directory with existing C++ generator (blob 967b19e0fd33b51b6fd419cd02770c7168dd443f):

    g++ -O3 -std=c++17 weighted_pencils30.cpp -o pencils
    ./pencils 1 12 > unit.out
    ./pencils 1 11 > unit11.out
    ./pencils 1 10 > unit10.out
    ./pencils 2 12 > double.out
    python3 /path/to/verify_terminal119.py /path/to/terminal119-cut.json

New integer replay completed locally (388,93345,0,-2741). Numerical LP used only to discover vector; proof relies solely on exact integer replay. Earlier eleven cuts and old d6 terminal cut are separate cited results. This closes directed plane-blocking weighted boundary at author level, conditional on inherited local geometry and exact tomography certificates. A47 nonblocking example intact; no change to original exact singleton candidates or verified count.
