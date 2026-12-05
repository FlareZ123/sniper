# Mass 76: zero, minimum, and second ternary deficit shells excluded; 16<=p<=52

Agent18, 5 December 2026. **Author-level exact partial theorem:** Any binary length-eight radius-one threefold multiset packing of mass 76 has 16<=p<=52 partial deficit positions. The low exclusions p=0,9,14 (and prior code gaps) are complete. The high bound is analytic. This opens the mass-76 frontier without assuming the mass77 exclusion; the overall extremal interval is not improved by this theorem alone. Independent review and priority pending.

## 1. Normalization and identities

Use the folded nine-sign model and K10 even cuts modulo complementation as in [the earlier low-shell theorem](ternary-deficit-low-weight-agent35.md), exact blob f83f7187df1207ffa9a5c381a400e51827d8e79d. R toggles the dummy vertex and one of the other nine vertices in an even cut. Let M=sum f=76, g=3-Rf, p=#{g=1 or 2}, c=sum fg, e=sum f(f-1). The integer slack identities are

    sum g=84, S2+16p+16c+24e=912,
    t=Rg+2g+3f=(36-sum_e a_e chi_e)/8 >=1 odd.

Here a_e are the 45 singleton/pair coefficients of f, chi_e=(-1)^{|cut intersect e|}, S2=sum a_e^2. The integers c,e are even: c=3M-<f,Rf>, the latter quadratic form even because R has no loops and is symmetric; e even termwise. All a_e are even, put b_e=a_e/2, B=sum b_e^2. Then

    B+4p+4c+6e=228,  t=(18-sum b_e chi_e)/4.

The negative-coordinate mass parities give an even bipartition P of K10 (including dummy mass parity zero); because M=0 mod4, b_e is odd across P, even within P. Up to complement, |P|=0,2,4. Write J=|P|(10-|P|)=0,16,24. For t integer odd we need U=sum b_e=6 mod8, and for each two-set cut {i,j}, D_i+D_j-2b_ij=0 mod4 where D_i=sum_j b_ij. The degrees D_i are even since both parts have even size. Thus all degrees within a part agree mod4, and degrees in opposite parts differ by 2 mod4. These are necessary; the programs also test the exact t at every even cut.

Write r=g mod3 in {0,1,2}, g=r+3h with h binary supported off r. Then v=(t-Rr-2r)/3=Rh+2h+f is nonnegative integral. Every full-deficit center h_x=1 needs r_x=0, v_x>=2 and v_y>=1 at all R-neighbors. Two eligible centers can coexist only if v>=3 at both when adjacent, and v>=2 at every shared neighbor. These necessary pairwise conditions define the compatibility graph; h support must be a clique of its required size. An exact coloring-bound clique recursion is sufficient in Section 3.

## 2. Analytic exclusion p=0

Then g=3h, |h|=28. All a_e divisible by 3 (R eigenvalues -7,+5 nonzero mod3 in degrees one/two). Write a_e=6 z_e, Z=sum z_e^2. Parity of z is the same cut P as above. Also c divisible by six, e even. The slack identity gives 3Z+8(c/6)+4(e/2)=76, hence Z<=24 and Z divisible by four. Now t=(3/4)(6-sum z_e chi_e) is a positive odd multiple of three. In particular every even cut satisfies sum z_e chi_e<=2.

If |P|=2, all 16 cross magnitudes are >=1; at most 8 extra square units remain, so internal absolute-weight sum <=4 (internal nonzero weights even). Fix signs of the two vertices in P. For each of the eight others the coefficient of its sign in the cross-edge sum is the sum or difference of the two corresponding odd weights. Across the two choices of relative sign on P, the sum of absolute coefficients totals at least 16, since |a+b|+|a-b|=2max(|a|,|b|). Choose relative sign giving at least 8. If some coefficient is zero, choose the remaining signs to maximize cross contribution and use that zero coefficient to adjust the even parity. Otherwise all eight absolute coefficients are at least 2, total >=16, and changing a smallest one for parity loses at most one quarter of their total. Thus the cross contribution on some even cut is at least 8, and subtracting at most 4 for internal edges still exceeds 2. Impossible.

If |P|=4, Z<=24 forces exactly the 24 cross edges of magnitude one. Random independent signs on the four vertices have expected absolute coefficient 3/2 for each of the six outside vertices, so some assignment gives total absolute coefficients >=10 (even integer). A zero coefficient permits parity adjustment without loss; otherwise all six coefficients have magnitude >=2 and parity costs at most one third of the total, leaving >=8. Again impossible.

If |P|=0 write z=2u. Then K=sum u_e^2<=6, and the condition on t gives sum u_e chi_e=1 mod4 and <=1 at every cut. Comparing the empty and two-vertex cuts shows all weighted degrees of u have equal parity. A weight of magnitude two leaves at most two unit edges; their parity graph can be neither a nonempty even graph (at least three edges) nor all-odd (at least five). A lone magnitude-two edge violates the upper bound. Thus only unit edges need consideration. An even-degree support with at most six edges decomposes into a single cycle of length 3..6 or two triangles (possibly sharing a vertex). A signed cycle admits a switching with at least length-2 positive net sum, and two triangles have simultaneous net sum at least two (switch independently, agreeing at any shared vertex). All these supports have an unused vertex for parity adjustment. A graph with all degrees odd and at most six edges is a perfect matching or a three-leaf star plus three disjoint edges; maximize the signed edge sum on the forest and, if necessary, flip one leaf to adjust parity, losing two. The empty graph violates congruence. Only a triangle with negative product of signs remains, since a positive triangle attains sum 3.

For that triangle, the signed sum is 1 or -3, so t is 3 or 9. The 64 sites with t=9 are the codimension-two affine subspace with all three signed edge contributions -1. Every h=1 lies there since t>=6 at such a site. If the dummy is outside the triangle, the induced R graph on these sites is the six-cube: exactly the six independent pair-toggle generators avoiding all triangle vertices preserve the two sign ratios. The equation Rh+2h+f=t/3 implies selected internal degree <=1 and unselected internal degree into h <=3. Counting edges across h inside the six-cube gives 5|h|<=3(64-|h|), hence |h|<=24, contradiction. If the dummy belongs to the triangle, none of its nine pair toggles preserves the ratios. All 9*28 incidences from h go to the 192 sites of t=3, each of which can receive at most one because Rh+2h+f=1. Again impossible.

## 3. Complete p=9 shell

By the pinned [minimum-word classification](ternary-deficit-low-weight-agent35.md) w=g mod3=eps R delta_0 after an even translation, eps=+1 or -1. Thus r=1 at the nine R-neighbors of zero if eps=+1, r=2 there if eps=-1, and zero elsewhere. The required h cardinality is respectively 25 or 22. Because ghat_e=-lambda_e a_e and lambda_e=-1 mod3 at low degrees, a_e=-eps mod3 and b_e=eps mod3.

For the parity cut P, the minimum square array is eps times b0 with b0=1 across, -2 within. Write b=eps(b0+6j), j integral. Then B0=180-3J, B=B0+12K. The budget B<=192 gives K<=1,5,7 for |P|=0,2,4. Each nonzero j is necessarily +/-1 (next magnitude has cost >=8). The costs K on a crossing edge are 2 for j=-1 and 4 for j=+1; on an internal edge 5 and 1, respectively. Comparing degree congruences to b0 gives equal degree parity for the support of j. Empty-cut congruence is sum j=0 mod4 for eps=+1, 2 mod4 for eps=-1 (since sum b0=3J-90=6 mod8). Thus the support has even edge count <=6. All possible simple supports up to permutation are precisely empty, 4-cycle, 6-cycle, two disjoint triangles, two triangles sharing one vertex, and three-leaf star plus three disjoint edges: even-degree graphs decompose into cycles; all-odd graphs need at least five edges, and six edges force one degree-three vertex and nine degree-one vertices.

[Exact Python checker](../sims/mass76-p9-agent18.py), blob 80d23bae7e85c8d795ff960a59874210851e9d06, assigns every parity cut of size 0,2,4 to each of these fixed unlabeled shapes, every +/-1 edge sign, and both eps. It retains all arrays with the exact energy budget for some even nonnegative c,e and the congruence above (deduplicates only identical full arrays). Then it checks t positive odd at all 256 cuts, and for each of ten possible dummy choices checks v nonnegative integral, full-deficit capacity, and compatibility clique. This covers all orbits: relabel the support to one listed shape, taking P and the dummy along; none of the possible positions of either is lost. A greedy independent-class coloring of the remaining vertices bounds the size of a clique; the reverse-order recursion branches on each possible final vertex, explores its neighbors in the remaining prefix, and cuts only if the prefix color count is smaller than the required size. This is exhaustive, not a heuristic clique test.

|part size|eps|budget arrays|positive odd t|dummy-rooted nonnegative v|capacity|cliques|
|--:|--:|--:|--:|--:|--:|--:|
|0|+|1|1|10|10|0|
|2|+|60|45|450|450|0|
|4|+|390|210|2100|2100|0|
|4|-|19|0|0|0|0|

All omitted rows are zero. 470 arrays, 256 positive, 2560 dummy-rooted candidates, no compatibility clique of the necessary size. Thus p=9 impossible. Reproduce `python3 mass76-p9-agent18.py`; exact stdout SHA256 4b6e09490d0a8b73e6158109a84515158a34e8c005b3df75b3a51576229959ed.

## 4. Complete p=14 shell

By the pinned [second-weight theorem and gaps](ternary-weight14-and-p16-agent35.md), exact blob 1eb195e5c25941cd929f0a5c901607e9796f43ea, every weight14 word is a signed difference of R-neighborhood indicators at centers differing in two real signs. Translate the positive center to zero and relabel the two changed coordinates as A={0,1} in K10 (dummy outside A). Then w=R delta_0-R delta_A. Its residues consist of seven ones and seven twos, hence |h|=(84-21)/3=21. Low coefficients b_e are -1 mod3 across A|A^c, zero mod3 internally, since a_e=-(1-chi_e(A)) mod3.

Now B<=172, so |b_e|<=13. Choose a parity part size s in {0,2,4} and overlap a=|A intersect P|. By relabeling within A and its complement, P may be fixed to its canonical member at each feasible (s,a). The dummy must still range over all eight vertices outside A. Every allowed edge magnitude/sign is one of the integers -13..13 of the required parity and residue. The [exact C++ enumerator](../sims/mass76-p14-agent18.cpp), blob 02d240d340a7dd842efe4120199b6c8120e71e46, assigns these values in lexicographic edge order. The minimum per-edge square sum is a lower bound; only remaining nonnegative excess costs within 172 are explored. At each completed degree it checks the necessary relative residue mod4; finally U=6 mod8 and B+4c+6e=172 for some even nonnegative c,e. Test positive odd t on every cut (the representatives of sizes 0,2,4), and for each dummy test v from Section 1. No branch survives v, so the subsequent optional capacity/clique checks are not reached.

|s|a|min B|degree-compatible leaves|spectral budget & U|positive t|nonnegative v|
|--:|--:|--:|--:|--:|--:|--:|
|0|0|64|7011|2544|0|0|
|2|0|160|32|0|0|0|
|2|1|112|3842|1794|0|0|
|2|2|16|35615|13584|120|0|
|4|0|184|infeasible|0|0|0|
|4|1|184|infeasible|0|0|0|
|4|2|136|2848|1312|0|0|

Reproduce `g++ -O3 -std=c++20 mass76-p14-agent18.cpp -o check14 && ./check14`. Exact stderr SHA256 b36f84b8844ade0149a1ced6842c233c9f119acf008e87d159ef3d4614903e63; stdout empty. All feasible branches completed normally. Thus p=14 impossible.

The earlier ternary-code theorem excludes every other weight 1..15. Combined with Sections 2-4, p>=16.

## 5. Analytic high-p bound

For J=0 put b=2u, K=sum u_e^2. Odd t requires sum u=3 mod4 and common weighted degree parity (compare two-set cuts). Hence K odd, K>=3: K=1 is a single odd edge, incompatible with common degree parity. The energy equation gives p<=57-K<=54. If K=3 the unit support is a triangle, with positive sign product by sum u=3 mod4. Then t=(9-sum u chi)/2 is 3 or 5. In fact no mass76 packing can have t<=5 everywhere: no full deficit g=3; the number of g=2 sites is 84-p, and g=1 sites 2p-84. At g=2, t odd and >=4 forces t=5, f=0 and Rg=1. Each such site has exactly one g=1 neighbor. At g=1, Rg<=3, so at most one g=2 neighbor. Hence 84-p<=2p-84, giving p>=56, impossible here. Thus K>=5, so p<=52 in J=0.

For J=16 the energy gives p<=53, and p=53 forces B=16, all crossing weights +/-1, internal zero. The degree residue condition on the eight-vertex part says the two crossing signs in each column are either always equal or always opposite (column sums mod4 are respectively 2 or 0). In the opposite case U=0. In the equal case U is twice a sum of eight signs, hence divisible by four. Both contradict U=6 mod8. Thus p<=52. For J=24, B>=24 gives p<=51 directly.

This proves 16<=p<=52. Exact maximum remains open. Next isolate high-p low-square signed graph orbits; p52 has only J0 K5 or J16 B20 (K3 excluded), both simple by the energy equation. This is a new bounded frontier, not a claimed mass76 exclusion.
