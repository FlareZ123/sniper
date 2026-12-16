# Short shifted-center proof for signed cubic factors at root cut four

**Status (2026-12-11, #4112):** independent alternative proof of the degree-three, root-cut >=4 regime in the genuine/physical-cap/passive incidence model. The live dossier already records A21's cubic-regular results and A112's boundary-center orientation result covering this regime; this is a simplification, not a new closed regime or an original solution. It handles regular and irregular active graphs uniformly with just 20 local type multisets and 9 shifted-spin mask checks; no orientation census of millions of boundary configurations. No end-to-end Lean claim. Independent review requested.

## Model and statement

Use the model and parity-factor reduction in [A68, Sections 1--3](signed-active-credit-agent68.md). Q is a connected bipartite incidence multigraph of odd-degree roots and independent positive-even-degree normals, each normal with a specified red parity. Ordinary genuine edges and physical caps are degree-two normals with equal physical port bits; the latter may have arbitrary type and multiplicity. Fix a signed reference coloring c0, opposite across genuine pairs, equal across caps. Gauge red incidences by c0. For a root i, d_i is its full degree, B_i=(d_i-1)/2 mod 2, and spin s_i=2r_i-d_i has form 2f_i-1+4 alpha_i modulo 8, giving physical residue R_i=(c0_i xor f_i)+2(B_i xor alpha_i) modulo 4. Every root-separating cut of Q has size >=4. The simple active comparison graph J is connected, even-order and of minimum degree 3. Other normals are passive; arbitrary incompatible virtual forbidden high-pairs are not included. The baseline f=0 has odd total prescribed parity (even baseline is solved by ordinary spanning-tree parity completion).

**Theorem.** A factor satisfying every genuine and physical-cap comparison exists. More specifically, a one-root flip at some degree-three vertex suffices, using one of two nearest spin phases or the shifted-center phase below. No assumption of regularity, active edge connectivity, bounded normal arity, connected reserve, or pure genuine connectivity. If the active graph has several components, the ordinary component contraction of A68 applies to an even component of minimum degree three, provided the inherited hypotheses hold.

## 1. Three sufficient pin strategies

At a degree-three root v set f_v=1 and all other f=0. Let its neighbors be w,x,y. Write g_i=c0_i xor c0_v and b_i=B_i xor B_v. For a=0,1 choose alpha_v=a and alpha_i=a xor b_i xor g_i on its neighbors. These are A68's comparison-safe relations: a genuine defect has equal middle and opposite high bit, whereas a cap defect has opposite middle and equal high bit, hence cannot occupy both elements of a cap's forbidden set, independently of cap bit and type. The ordinary exact pin spins are s_v=1 or -3 and s_i=-1 or 3 for alpha_i=0 or 1. In phase 1 we may use **s_v=5 instead of -3**, leaving the other pins unchanged. Since every root degree is odd and >=4, all full degrees are >=5, so all these exact pins are valid. All nonpin roots have f=0 and the full interval of permitted red counts of that parity. Their positive Lovasz correction is >=3 on either side. The one-root flip makes the total prescribed parity even.

The Lovasz parity-factor theorem and normal-removal lemma of A68/A86 reduce all tests to disjoint root sets X,Y. Write Z=X union Y, C the spin correction (+s on X, -s on Y at a pin, >=3 at a free root). Choose one distinguished degree-two normal per adjacency in J; all other normals are called reserve normals. Set chi_i=c0_i xor [i in Y]. A distinguished internal pair contributes 2 to the doubled deficit when its endpoints have equal chi (credited), 0 when different (uncredited). Let e_g,e_b be those counts. Let d be the sum of boundaries of components of Q-Z containing roots, tau the number of these counted by the parity-factor test. Then the exact identity is

    2 eta = C + 2 e_g + d - 2 tau + L_res,

where C uses the actual free-root corrections and L_res is the sum of nonnegative contributions of isolated reserve normals. An isolated normal of degree q contributes q-2*counted, so it contributes zero iff q=2 and it is counted. Counted status is determined by its prescribed parity plus the number of its stubs in Y being odd. A two-root reserve pair lying inside two test sets cannot be counted in both if exactly one endpoint changes side. All deficits 2 eta are multiples of 4. For proper nonempty Z, d>=4, 4 tau<=d, and d>=delta_J(Z). Also **d has parity |Z|**: the sum of full degrees of roots in Z is congruent to |Z|, while each isolated normal has even degree. For Z all roots, d=tau=0. For Z empty there is no obstruction.

## 2. Exhaustive scalar reduction, independent of graph order

Label a neighbor type 2g_i+b_i, so 0=cap same B, 1=cap different B, 2=genuine same B, 3=genuine different B. There are 20 unordered multisets of three types. For a candidate cut record the locations of v,w,x,y in {0,1,2}=outside,X,Y and the number F of free roots in Z. The pin correction C_pin is exact and C>=C_pin+3F. Every strategy here has total absolute pin spin <=12; any negative deficit requires C<=-4, hence F<=2. Thus only 81 locations times three F values are needed, for arbitrarily large graphs.

A safe scalar lower bound is as follows. Put z=|Z|, n0,n1 the transformed side counts of included neighbors, and E_g the exact credited center edges in Z. Let E_b be the number of uncredited center edges in Z plus max_{0<=k<=F}(n0+k)(n1+F-k). This bounds all possible uncredited internal edges since the center has no free neighbor and uncredited edges are bipartite on chi. If the exact induced star edges are known, count credited and uncredited edges there exactly and subtract n0*n1 from the maximum term (avoiding double-counting included neighbor pairs). In either version e_g>=E_g and e_b<=E_b.

For proper Z, let D be the smallest integer >=max(4,3z-2E_b-2E_g) of parity z. Then

    2 eta >= C_pin+3F+2 E_g+D-2 floor(D/4)+L_res.

Indeed d>=3z-2e_b-2e_g. On a fixed parity, d-2 floor(d/4) is nondecreasing and increases by at most two per step of two. Raising e_g by one lowers the required d by at most two and adds two credit. This proves the bound when replacing e_g by E_g. If Z is all roots (possible only if all four marked vertices are included and z is even), use instead C_pin+3F+2 max(E_g,ceil(3z/2)-E_b)+L_res. Take the smaller of the applicable bounds. A bound >=-3 suffices by divisibility. All formulas are computed independently in [Python](../sims/check_signed_cubic4_108.py) and [Lean](../sims/SignedCubicFour108.lean) (kernel `decide`, no compiler-trust axiom).

Suppose every degree-three center fails all strategies tried. For both ordinary phases to fail, the only possible neighbor types are A=(3,2,2), B=(0,2,2), C=(0,1,2), D=(0,1,1), written in the order w,x,y (w is the unique low pin in phase 0, high pin in phase 1). The following table gives **all** locations capable of a negative deficit for those types. Every entry has F=0 and scalar lower bound exactly -4.

|Type|Phase 0 locations|Phase 1 locations|
|---|---|---|
|A|0122, 2022, 2122|1211|
|B|2022, 2122|1200, 1201, 1210, 1211|
|C|0022, 0122, 2122|1200, 1201, 1211|
|D|0122|1200|

Digits are locations of v,w,x,y; included pins are adverse. For types B and C, the shifted-center strategy is (5,3,-1,-1). In B, for **every** induced-neighbor-edge mask, its only possibly negative profile is 2200. In C with exactly wx and xy present among neighbors (mask 5), its only possibly negative profiles are 2010,2200,2210,2211. These also have F=0, lower bound -4.

For later use: a proper even-order Z with d-2 tau<=2 must have d=4,tau=1; a proper odd-order Z with d-2 tau<=3 must have d=5,tau=1. These follow from 4 tau<=d and the parity of d (Lean checks both unbounded arithmetic implications). Also, a degree-three root has at least **two nonprivate reserve stubs**. Indeed its reserve degree is even, private normals supported only there have even degree, and if no nonprivate reserve touches it the cut isolating it and its private normals has size 3. If all internal isolated reserve normals contribute zero then all such normals have degree two and are counted. The number of reserve stubs in Z leading to root-containing complement components is d-delta_J(Z).

## 3. Eliminate D, then B, then C, then A

Assume every cubic center fails, so each has one of the four types above.

**D.** Phase 1 requires Z={v,w}, C=-6 and e_g>=0, hence d=4,tau=1 and all isolated reserve contributions zero. Since delta_J(Z)>=4, w is cubic and every reserve at v,w is internal to the pair and degree two. In particular at least two reserve stubs connect w to v. Phase 0 requires Z={w,x,y}, C=-7. It is proper, odd, so d=5,tau=1 and e_g=0, with zero reserve contribution. The only possible uncredited internal edges are wx,wy, since x,y have equal transformed sides. The boundary lower bound 9-2*2=5 forces both edges, all three roots cubic, and delta_J(Z)=5. But the reserve stubs from w to v cross this cut, contradiction. Thus no failed cubic center has type D.

**B.** The shifted-center profile 2200 has Z={v,w}, C=-8 and e_g=1 (both are on Y, and c0 equal). It forces d=4,tau=1, delta_J(Z)=4, w cubic, and all reserve normals incident with the pair internal, degree two and counted. At least one such reserve pair connects v to w. In any possible ordinary phase-1 deficit at v, both v,w occur on opposite sides (digits 12). The same reserve pair is then isolated but uncounted. Its extra credit 2 raises the scalar lower bound from -4 to -2, contradicting negative deficit divisibility. Thus one strategy succeeds at any type-B center.

**C.** Here w is same-B cap, x different-B cap, y same-B genuine. Phase 0 must fail at one of:

- 0022, Z={x,y}, C=-6: proper even cut; d=4,tau=1, e_g=0, forcing xy present and both roots cubic.
- 0122, Z={w,x,y}, C=-7: proper odd cut; d=5,tau=1,e_g=0, forcing wx and xy present and all three roots cubic.
- 2122, Z={v,w,x,y}, C=-8: center-x is credited. If full Z then J=K4, x cubic and xy present. If proper, d=4,tau=1,e_g=1, L_res=0. In particular wy (credited) is absent and at least one of wx,xy exists; the latter two are uncredited. The cut lower bound is 12+E-2m, where E=sum(deg_J-3) on the four roots, m is their internal edge count.

If x is cubic and xy is present, x has a different-B cap to v and a different-B genuine edge to y; no allowed failed type contains both. If x is cubic and only wx is present, it has two different-B caps (to v,w), so its only possible failed type is D, already excluded. Therefore x has degree >=4. The first two profiles and full Z are impossible, so the third proper profile holds; E>=1 forces m=5, exactly wx and xy among neighbor edges. Its d-delta_J(Z)<=1 and all internal reserve normals are degree two and counted.

Use the shifted-center strategy. For mask 5 its four possible profiles are listed above. For 2010, Z={v,x}, C=-6,e_g=0, so d=4, impossible because delta_J(Z)>=3+4-2=5. For 2200, the pair {v,w} is as in B: all its reserve normals internal, degree two and counted, with at least one connecting v,w. In the ordinary phase-0 full-star witness v is in Y and w in X, so the pair cannot have been counted there. Contradiction.

For 2210, Z'={v,w,x}, C=-9,e_g=1. It is proper odd, forcing d=5,tau=1,L_res=0. The internal triangle implies delta_J(Z')>=3+3+4-6=4; at most one reserve stub in Z' crosses. At least two nonprivate reserve stubs at v then force one degree-two internal reserve connecting v to w or x. Both endpoints occur in the ordinary full-star witness; v stays in Y and w,x change side between the two witnesses. Contradiction to both being counted.

For 2211, all four roots occur in Z', C=-10,e_g=2 (v-w and v-y). Since x has degree >=4 it is proper. Again d=4,tau=1,L_res=0 and at most one reserve crossing. A nonprivate internal reserve pair at v exists, and all of w,x,y change sides from the ordinary phase-0 witness, while v stays in Y. Contradiction. Thus no type C fails all strategies.

**A.** Its phase-1 witness must be 1211 on the full star, C=-8. The center-w edge is credited, and a proper witness forces d=4,tau=1,e_g=1,L_res=0, so xy is absent (credited), and at least one of wx,wy is present (uncredited). In the full-Z case J=K4, every vertex cubic and wx,wy present. If w is cubic, its adjacency to v is different-B genuine and its adjacency to at least one of x,y is different-B cap. No allowed type contains both. If w has degree >3, the proper cut bound 12+E-2m<=4 forces both wx,wy and E<=2. Since w contributes at least one unit of excess, at least one of x,y is cubic. That cubic vertex has a same-B genuine edge to v and a different-B cap to w, so its only possible failed type is C, already excluded. This completes the contradiction and the theorem.

## Reproduction and limits

`python3 sims/check_signed_cubic4_108.py` checks the 20 type multisets, every possible ordinary exceptional profile, and all 9 required shifted-star masks. `lean sims/SignedCubicFour108.lean` verifies 15 named statements (11 finite tables and 4 arithmetic implications) with only standard propext, Classical.choice and Quot.sound axioms. The graph argument is analytic and uses the stated inherited Lovasz and normal-removal results, not a graph enumeration. The main new proof idea is to force inconsistent counted status on the **same reserve pair** by changing an exact spin by eight, while keeping all comparison residues fixed. This is shorter than the existing A21/A112 routes but does not expand their solved regime. At root-cut three a cubic root can have no reserve stubs at all, spin 5 need not be available, and proper cuts can have odd size three; these are real obstacles to simply reusing the argument. Irregular connectivity-three factors and the active two-edge-cut residual of cubic factors remain the next target. No original count.
