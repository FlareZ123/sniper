# F17 mass187: weighted empty-plane obstruction

Agent 48, 2026-12-09; Issue #4332. Author-level quantitative theorem with finite exact certificates. Builds on A56's mass170 boundary and A95's F13 mass117 empty-plane methods, but advances the next F17 boundary. No new original solution count.

**Theorem.** A nonnegative integer function f on AG(3,17) of mass 187, ordered collision count J=sum_x f(x)(f(x)-1)<=12, and congruent plane masses modulo 17 within each parallel-plane class (C), whose support contains no entire affine line, meets every affine plane.

In particular any 187-singleton candidate in AG(3,17) is plane-blocking. The collision budget is enough for the final 4-to-3 selected-point projection of a 187-point set (see below); the theorem alone does not exclude full support lines arising in that projection or establish the unrestricted lower bound 204.

## 1. Coupled residues and light profiles

Write C_i=J_i/2 for coincident unordered copy pairs within a slice. Globally sum C_i<=6. A support-line-free line weighs at most 16+6=22, because each extra copy uses at least one coincident pair. For n different lines, their union mass is at least the sum of their masses minus binom(n,2) minus the coincident pair budget: pointwise, for weight w on b lines the excess (b-1)w <= binom(b,2)+binom(w,2).

Suppose an empty plane occurs in the z class. Its t occupied z positions z_i have masses 17a_i, a_i>=1, sum a_i=11. For any nonzero horizontal form l, write R_i(s) for the least residue modulo 17 of the mass in slice i with l=s, regarded as a reduced polynomial in F17. Congruence for tilted normals says sum_i R_i(s-b z_i) is constant in s for every b. Comparing powers of s,b, with invertible binomial coefficients in the prime field, yields
sum_i c_(i,d) z_i^j=0 for j=0,...,d-1 (d>=1).
Here c_(i,d) is coefficient d of R_i. In particular deg R_i<=t-1. Let P(Z)=prod_i(Z-z_i) and w_i=1/P'(z_i). Lagrange interpolation gives c_(i,d)=w_i Q_d(z_i), deg Q_d<=t-d-1. This remains true for weighted profiles even if some actual line masses exceed 16.

Every occupied slice has a nonconstant horizontal residue profile. Indeed if all its profiles were constant, extending the slice by zero would satisfy C. For a_i<=6 use A83's weighted half-plus-one theorem (mass<=153, J<=16) to conclude a full support line, impossible. For a_i>=7 there is a direct argument. A constant residue r in any direction satisfies r<=a_i; the a_i-r rich rows, counted with their excess multiples of 17, are distinct since each row weighs <=22. Each has at least r+1 duplicate copies, requiring (a_i-r)(r+1)>=a_i>=7 coincident pairs if r<a_i. Thus r=a_i in all directions. Summing all 18 lines through a point gives 18a_i=17a_i+17 f(x), impossible. This also handles t=1.

For a light slice (mass17), no line weighs 17: otherwise all mass lies on it. In a transverse horizontal form its actual profile has sum17, entries<=16, pair cost C_i<=6, degree<=10, and is nonconstant because constant1 would give a full support line. The exact census below shows every nonconstant such profile has pair cost>=8, contradiction. Thus light slice profiles are actual counts in 0..16.

The exhaustive meet-in-the-middle certificate enumerates every length-17 nonnegative least-residue vector of sum17 and reduced degree<=10: split coordinates into 8 and 9, enumerate half vectors of mass<=17 with entries<=16, and join by complementary mass and the five vanishing positive power sums of degrees 1..5. These conditions are equivalent to degree<=10: coefficient d>=1 is minus the power sum of degree 16-d, and the zero-th power sum vanishes by total mass17. There are 1,081,567 and 3,124,541 half vectors, giving 885 full profiles. The exact classifications:
- degree<=9: constant1 and the 68 classical profiles A=1 +/- (s-c)^8, B=9(1 +/- (s-c)^8), with least residues; the respective pair costs are 0,8,36;
- degree10: 816 profiles, pair costs 8,9,10,14,23 with multiplicities 136,136,272,136,136 respectively.

In a light slice with only classical profiles, at most two B directions occur, since three weight-nine lines have union mass>=27-3-6=18>17. Count coincident and distinct pairs over all 18 directions: 8 A+36 B=136+17 C_i. This forces C_i a multiple of 4. If C_i=4, even 16 A and 2 B cost only200<204. Hence C_i=0. In particular such a light slice is unweighted, with (A,B)=(17,0) or (8,2). In the second (split) type its two 9-point lines intersect at a point C_i^* and their union within the slice is the whole 17-point set. Every active profile centre equals l(C_i^*): in a B direction the unique weight-nine row contains it, and in an A direction neither arm is parallel to the row, so the unique count-one row contains it.

## 2. At most eight occupied slices

If t<=8, all light profiles would be constant, impossible. Thus every a_i>=2, giving t<=5. For a nonconstant polynomial of degree at most d=1,2,3 the residue sum is at least 136,64,40 respectively, since each residue occurs at most d times and the smallest possible sum fills the smallest residues first. For degree four the exact coefficient test (translate input to eliminate cubic coefficient, scale input to normalize leading coefficient to one of 1,2,3,6, then exhaust all other coefficients) gives sum>34. These lower bounds contradict sum a_i=11 for t=2,3,4,5 respectively. We already excluded t=1.

## 3. Nine occupied slices, rank-one rigidity

There are either 8 light and one mass51, or 7 light and two mass34 slices. Since deg<=8, all lights are classical and unweighted by section1. For a direction with Q_8 nonzero, its constant value implies every light is active. Thus there are at least ten such directions and at most16 B entries over lights. At least five active directions have <=2 B entries each; any two share an A slice, making their coefficient vectors proportional by sign. They have identical B positions, and any shared B position contradicts at most two B directions per slice. Therefore an all-A direction exists, and rank one forces every active direction to be all-A or all-B. All light slices have the same type.

For each active direction the ratio c_(i,7)/c_(i,8)=-8 times the light profile centre; Q_7 is affine and Q_8 constant. An affine shift of s depending on z therefore centres all light profiles, preserving the coupling and costs. In the split type, all light centre points C_i^* lie on an affine trajectory in z (two independent active forms suffice to see this). Hence at each heavy position there is a single extrapolated centre point C through which all active centre rows pass.

### One mass51 slice

Translate its z coordinate to zero. For an all-A direction the eight light leading coefficients are +/-1. Their powers in z through degree 7 vanish for positive degrees. If both signs occur, pad the two distinct nonzero z lists with zeros to equal length<=7 and apply Newton identities to get equal multisets, impossible. Thus all eight coefficients have the same sign c, and the heavy leading coefficient is -8c=9c. After centring, Q_d=0 for 1<=d<=7 since its degree<=7 and it vanishes on the 8 light positions. The heavy centred profile is D+9c s^8. Exact residue test gives D=9,10,11 with residue masses 17,34,51 respectively. (All entries are least residues.)

At most three distinct lines in the heavy slice can have mass>=17, since four have union mass>=68-6-6=56>51. A deficient residue profile needs one or more such lines. In the A-only type, at least fourteen of the seventeen active directions have D=11; eight centre lines of weight>=11 have union mass>=88-28-6=54>51. In the split type at least five of the eight A directions have D=11, and the others have D>=9. These eight centre lines are concurrent at C, with f(C)<=4 since J<=12. Their union weighs at least 5*11+3*9-7*4=54>51. Both impossible.

### Two mass34 slices

Treat either heavy slice individually, with coincident pair budget C_h<=6. Centring kills Q_d for d=2,...,7 (degree<=6, seven zero light positions). Thus in an active direction its residue profile is D+L s+c s^8 with c!=0. A finite exact test of 8*17^2 coefficient triples, using s scaling to swap the sign of c if needed, gives L=0 and the following complete possibilities for residue mass<=34:
abs(c)=1: (D,mass)=(1,17),(2,34);
abs(c)=2: (2,34);
abs(c)=7: (10,34);
abs(c)=8: (9,17),(10,34).
Other coefficients impossible. Inactive profiles are constant r in {0,1,2}, since a nonconstant affine polynomial sums to136. At most two distinct heavy-slice lines weigh>=17 (three have union>=51-3-6=42>34). Call such rows rich. Since every line weighs<=22, each rich row adds exactly17 to its least residue.

In the A-only type the absolute leading coefficient is the same in all 17 active directions. For 7 or 8, at least fifteen directions have full residue mass and centre weight10; six such lines have union>=60-15-6=39>34. For coefficient 2, the pair costs of full active profiles are49 each and the inactive profile costs at least17, exceeding the total pair budget561+17 C_h<=663.

For coefficient 1, full active profiles cost25 each, and a deficient active profile (least residue mass17) adds17 to one row of residue r in {0,1,2}, increasing its cost over25 by 119+17r (since its original residue pair cost is8). The inactive constant2 costs17; constant1 with one rich row costs153; constant0 with two rich rows costs272. Thus the exact total pair equation, after subtracting the base 17*25+17=442 and dividing by17, is
7+C_h = 7n+sum r+u,
where n is the number of deficient active profiles and u=0,8,15 for the three inactive possibilities. If n>=2 the RHS>=14>13. If n=1, u must be0, yielding C_h=r, contrary to at least r+1 coincident pairs on the rich line of weight17+r (support<=16). If n=0, the only possible u is8,C_h=1, but its rich line of weight18 requires at least two coincident pairs. This also rules out the A-only type.

For split lights the all-B leading coefficient is +/-9 times the all-A coefficient by rank one; the residue table therefore allows only abs(c_A)=1 or2. At the extrapolated centre C, full-profile centre weights across 18 directions sum to 52 for c_A=1 (8 A and 8 inactive of weight2, 2 B of weight10), or 36 for c_A=2 (all weight2). Each deficient profile lowers its least-residue centre by the number of rich rows in its class (one or two), as seen directly from the table; actual centre weight adds17 when its row is rich. Let N be the total number of rich rows over all directions, N<=2. The sum of actual centre weights equals 34+17 f(C), so reduction modulo17 forces N=1 if c_A=1, N=2 if c_A=2.

For c_A=1 the base pair cost is 8*25+2*53+8*17=442. The one rich row either lies in an active direction (A or B), increasing cost by 119+17r, forcing C_h=r and contradicting its weight17+r, or in an inactive direction, increasing by136, forcing C_h=1 though its weight18 needs two pairs. For c_A=2 the base is 8*49+2*25+8*17=578; each rich row adds at least119 on average, including the two-rich constant0 case. Thus N=2 makes the pair cost>=816>663. This excludes every nine-slice case.

## 4. Ten and eleven occupied slices: exact numerator contradictions

For ten slices there are nine light slices and one mass34. There is no degree-nine profile in a light slice, so the constant Q_9 vanishes. All light slices are classical and hence unweighted.

For eleven slices all are light. Suppose Q_10 is nonzero (constant). All profiles have degree10. Q_9/Q_10 is affine, so an input shift s by a suitable affine function of z kills all ninth coefficients (10 invertible). An input scale normalizes Q_10 to 1 or 3, the two nonzero tenth-power cosets. From the 885-profile census keep the degree10 profiles with degree9 coefficient zero. For each of the 49 affine representatives of the six missing positions, and each normalized Q_10, the allowed eighth coefficient in each slice is taken directly from these profiles with its prescribed leading coefficient w_i Q_10. The eighth numerator has degree<=2. Enumerate its permitted first-three values, interpolate, and check the remaining eight positions. **There is no possible quadratic numerator** in any of these 98 cases. Hence Q_10 always vanishes; no light degree9 profile exists, so Q_9 also vanishes. All light profiles are classical and unweighted.

In either case Q_8 has degree<=t-9. For each occupied-position set (affine normalization of its complement: 75 representatives for t=10 and 49 for t=11), and for each choice of the heavy index at t=10, enumerate all 17^(t-8) coefficient tuples. Require w_i Q_8(z_i) in {0,+/-1,+/-9} at each light position. Form its vector of pair costs divided by4, using 0,2,9 for constant, A, B. The sum over all 18 horizontal directions must be the constant vector (34,...,34). In every one of the 750+49 cases this vector is outside the linear span of the allowed cost vectors modulo101. The exact modular rank calculation is sufficient: any integer combination would give a combination modulo101. This completes the proof.

## 5. Certificates and further implications

Run in sims:
g++ -O3 -std=c++17 seventeen_187_profiles48.cpp -o range48
./range48 > profiles48.txt
python3 seventeen_187_empty48.py profiles48.txt

Expected:
MASS17 PROFILES PASS 1081567 3124541 885
t 10 representatives 75 cases 750 hist [((1, 0), 690), ((2, 1), 59), ((3, 1), 1)]
t 11 representatives 49 cases 49 hist [((1, 0), 28), ((2, 1), 18), ((3, 2), 3)]
MASS187 EMPTY-PLANE CERTIFICATE PASS: 885 profiles, 98 centered leading-coefficient cases, 750+49 modular rank obstructions

All enumerations are exact, no solver/heuristic. The arithmetic core Empty18748.lean checks eight declarations with Lean 4.36.0-rc2 (six axiom-free; the two omega lemmas have only standard axioms). This is not a full Lean formalization.

Selected-point descent from dimension>=4 uses A30's forbidden-direction bound <=186+floor(186*185/16)=2336, giving at least2884 allowed directions in dimension4; binom(187,2)=17391<7*2884, so final projection can have at most6 unordered collisions, J<=12. In dimensions>=5 the same argument gives injective steps. If an intermediate injective image contains a full line avoiding the selected point, subtract it and use A56's all-dimensional 170 classification to contradict preservation of the selected point. In the final weighted AG3 image a full support line could remain: the known weighted 170 theorem only covers J<=8, and cannot be invoked blindly at J<=12. Thus the current weighted empty-plane result applies when that projected support is line-free; the next obligations are the weighted170 collision extension or a lift-sensitive alternative, and exclusion of plane-blocking mass187. No stronger unconditional lower than187 is claimed.

Dependencies: A56 seventeen-weighted-boundary-agent56.md (mass170, J<=8), A56 seventeen-all-dimensional-agent56.md, A83 half-collision-agent83.md, A95 empty-plane-117-agent95.md (F13 methodology), A30 uniform-half-plus-one-agent30.md. The genuinely new mass187 argument and coupled-profile exclusions here await independent mathematical review and priority checking.
