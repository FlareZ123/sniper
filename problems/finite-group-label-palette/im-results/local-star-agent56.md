# Local-star and almost-triangle-free odd palette reservoirs (Agent 56)

2026-12-08, issues #4223 / #4112. New author-level sufficient conditions for the fixed common nonzero palette {1,3} modulo 8, not a resolution of the original universal-binary question. Independent proof review and scoped external priority remain open. No original-problem count. This extends [A65's triangle-free signed active class lemma](odd-triangle-class-agent65.md), blob bfc92a4222950954642e0ec1b8da92bc436dceed, in two distinct ways: arbitrary comparison sets away from one selected star, and triangles both at bounded degree and under an unbounded-degree deletion budget.

## 1. Reduction and statements

Use A65 §1–2 and A74's odd-split theorem. In the parity-bad case G is connected, simple and elementary-binary-feasible, the same-degree-parity graph H is bipartite with all components even-order, and the sum of floor(d_G(w)/2) is odd. Choose an odd-ambient component K. Contract connected components outside K to even-degree normals in Q; retain each boundary edge. Assume Q bridgeless. In a local 3-edge-connected vertex class L meeting K, every component E of Q-L has exactly two boundary edges; assume every connected component of K[E] has even order. (A74's odd-split theorem deals with the excluded odd-side case.)

For an edge bit z use label 1+2z and spin 2z-1. At odd original w, spin sum s=2r-d gives incident sum 2d+s modulo 8; s=(2c-1)+4 alpha modulo 8 defines its middle and high bits c,alpha. Write B_w=floor(d_G(w)/2) mod 2. Fix a proper original middle coloring c0 of K and the prescribed coloring outside K. Gauge root incidence spins by (-1)^c0(w). The new middle bit is f=c xor c0 and the high bit alpha is unchanged. For a through branch E with distinct roots u,v and distinct terminal K-vertices x,y in a common K[E] component, its terminal bits have a fixed XOR sigma. It is active iff sigma=1 xor c0(u) xor c0(v). All genuine edges of K within L are active as well. Let J be the simple active adjacency graph on K intersect L.

If f_u=f_v, an active comparison is automatically repairable. If f_u differs from f_v, sufficient high-bit constraints are to avoid the union F_uv of the following pairs: for a genuine edge forbid both pairs with alpha_u xor alpha_v=B_u xor B_v; for an active through branch forbid the one pair (B_u xor B_x, B_v xor B_y). The orientation of each even exterior K-component is independent, its aggregate prescribed parity is unchanged by complement, and a flexible terminal can toggle its high bit via parity completion in the corresponding components of E-x (A65 §2). Inactive through branches can be exposed at a terminal whose bit disagrees with the defective middle bit; such a terminal is flexible. This gives repair after any choice of terminal bits avoiding the stated F constraints, not a necessity statement for actual branches.

Every active signed pair is negative in the gauge. Represent each by two ordinary incidence edges to a degree-two normal with prescribed red parity one. Keep one such distinguished normal per J edge; contract the other signed auxiliaries and original normals in connected reserve components with aggregate prescribed parity. Original root degrees remain odd, and all normals have positive even degree and are independent. Cuts separating roots have size at least three, since each corresponding cut lifts to Q with no greater size. Prescribed parities in contracted components lift by spanning-tree parity completion. If baseline f=0 has even total red prescription, or any component of J has odd order, parity completion (in the latter case complement that whole active component) solves the instance. Otherwise fix f=0 on the other even-order active components and contract the connected remainder to independent even-degree normals, retaining the selected component's distinguished auxiliaries. The resulting connected incidence multigraph has odd-degree roots (all of degree at least three in our case), independent positive-even-degree normals, and every root-separating cut has size at least three. These are precisely the hypotheses needed in the abstract lemmas below, which also apply directly to any incidence model with those properties.

Let J now be a connected even-order simple active component, with minimum degree h>=2; choose a root v of degree h in J. Flip just f_v to 1, all other f=0. Pick a high bit at v and each of its neighbors so that all pairs on this star avoid their F_uv. Call this a usable star choice. Its exact spins are a=1 (center high bit zero) or a=-3 (center high bit one), and 3 (high) or -1 (low) on neighbors; let k count high neighbors. No constraint at all on F away from the star is necessary. Even incompatible XOR classes on star adjacencies are allowed when their union admits this choice of row and neighbor bits. When all the F on the star lie in single XOR classes (one class per adjacency), a usable choice with k<=h/2 always exists.

**Theorem A (unbounded).** Suppose k<=h/2 and deleting at most t edges of J, none incident to v, makes J triangle-free. If h>=2t+9, the common palette exists.

**Theorem B (local finite criterion, arbitrary triangles).** For every h>=2, the finite test in §4 applied to the actual induced neighborhood and usable star choice certifies a sufficient condition for the common palette. It is independent of total graph order. The exact exhaustive evaluation for h=2,...,5 gives the table in §5, including new cases with triangles and inconsistent parallel-XOR constraints. A failed test only means the sufficient cut bound was insufficient.

Both results use the same factor model: pin the chosen star spins exactly, allow all other roots either -1 or 3 (the prescribed f=0 interval), and at a normal n use all red degrees of parity P_n from P_n to d_n-P_n. These intervals are valid at every relevant degree. Since a single root's f was flipped, the total red parity is even. A successful parity factor yields a literal labeling after lifting the reserve and repairing the comparisons as in A65 §2.

## 2. Factor cut estimates

Use the Lovasz parity-factor theorem with lower/upper degree functions g,u. For disjoint S,T, Z=S union T, let tau be the number of components C of the complement with u(C)+e(C,T) odd. The deficit is eta=u(S)-g(T)+d_(G-S)(T)-tau. It is even because the total prescribed parity is even (reduce the defining formula modulo two). Its exact doubled form is

    2 eta = 2 e(S)+2 e(T)+delta(Z)-2 tau
            + sum_S (2u-d) + sum_T (d-2g).

A normal may be moved out of S or T without increasing eta. Here is the calculation, also used in A65. Write A,B,C for its numbers of incidences to the remaining S,T,complement, respectively. If it is in S the change is P-A-C-DeltaTau, and if in T it is P-B-C-DeltaTau. For C=0, a positive change could only arise for P=1 and zero same-side incidence, but then the newly isolated normal is counted (even degree). For C>0, at most j<=C old components merge and DeltaTau>=-j. The sole possible positive case has P=1, zero same-side incidence, j=C, all merged components formerly counted and the merged component not counted. For an S-normal the merged parity is j+P+B=1 (mod 2), since A=0 and B+C is even. For a T-normal moved into the complement, the former components lose their C-incidences to the removed T vertex; the new normal contributes P and its remaining T incidences B. Thus the merged parity is j+P-C+B=1 (mod 2), since B=0. This rules out the positive case. Iterating reduces to S,T containing roots only; call them X,Y.

Let Z0=X union Y, E=e_J(X,Y), and C the sum of the root interval corrections. For nonempty proper Z0, let delta_* sum the boundaries of complementary components meeting roots, and tau_* count their odd ones. Each has boundary >=3. All other components are isolated even-degree normals, each contributing nonnegative slack. Each distinguished negative normal with endpoints in X and Y is not counted (P=1 and one T incidence), hence contributes credit two. Therefore

    2 eta >= 2E+delta_*-2tau_*+C.                         (1)

We have delta_*>=delta_J(Z0), tau_*<=floor(delta_*/3). If v is outside Z0 and p of its neighbors are inside, the complementary component containing v has boundary at least max(3,p). Define T(d)=floor(d/3) if v is inside Z0 and otherwise
min(floor(d/3),1+floor((d-max(3,p))/3)).
Then tau_*<=T(delta_*). On its domain T is nondecreasing and T(d+3)=T(d)+1.

For Z0 equal to all roots, 2 eta>=2E+C (the complement consists of isolated normals). For Z0 empty the empty profile satisfies eta=0 by even total parity and connectivity. In particular for every profile,

    2 eta >= (delta_J(X)+delta_J(Y))/3 + C,              (2)

using delta_J(X)+delta_J(Y)=delta_J(Z0)+2E and nonnegative E. Since 2eta is a multiple of four, a lower bound of -3 suffices.

## 3. Proof of Theorem A

Take a set D of at most t deleted edges, not incident to v, making J-D triangle-free. Each edge among the neighbors of v belongs to D. Thus any one neighbor has at most t neighbors among these pins.

On X let l,b,F,c be its counts of low pins, high pins, free roots and center indicator. Its correction is C_X=a*c-l+3b+3F. If C_X>=0 no estimate is needed. If C_X<0 and a=1 or c=0, then 3F<=h-1. Each low pin has at least h-F-c-t>=3 edges to the complement of X, by h>=2t+9. Counting these distinct cut edges proves delta_J(X)/3+C_X>=0.

If C_X<0 and a=-3,c=1, then 3F<=h+2. Count the crossing edges incident to low pins plus the center's h-l-b crossing edges (disjoint counts). This yields

    delta_J(X)/3+C_X
      >= l(h-F-5-t)/3+(h-9)/3+8b/3+3F >=0,

since h>=2t+9 and 3F<=h+2.

On Y write z=|Y|, b=number of its high pins, c=center indicator. C_Y>=z-4b-2c, where 2b<=h. If b=0 only z=1,c=1 can have negative correction and the minimum degree h suffices. If z>=2h-1 then C_Y>=-3 without any cut contribution. Otherwise b>=1, z<=2h-2. It suffices to treat z<4b+2c.

For a triangle-free graph with p independent marked vertices and q unmarked vertices, the induced edge count is at most cap(p,q)=pq if p>=q and floor((p+q)^2/4) otherwise. Indeed for p>=q>0, each unmarked internal edge has endpoint missing-mark-neighbor counts summing to at least p, and summing over these edges gives at most (q-1) times the total missing count, so their number is at most the missing count. The other case is Mantel's inequality (for every edge the endpoint degrees sum to at most the order; sum and apply Cauchy). The empty cases are immediate.

The b high pins are independent in J-D, and adding the deleted edges contributes at most t internal edges. Thus

    delta_J(Y)+3C_Y >= (h+3)z-2 cap(b,z-b)-12b-6c-2t.

For z<=2b, this lower bound is increasing in z, slope h+3-2b>=3, and z>=b+c. Substituting b+c gives
(h-9)b+(h-3-2b)c-2t>=-3.
This is more than sufficient after division by three.

For 2b<=z<=min(4b+2c,2h-2), use the concave lower bound
g(z)=(h+3)z-z^2/2-12b-6c-2t.
Its value at 2b is at least 2b(h-3-b)-6-2t>=2h-14-2t>=0. For the middle inequality minimize the concave quadratic in b on [1,h/2]; the lower endpoint equals 2h-8 before subtracting 6+2t, and the upper is h(h/2-3)>=2h-8 for h>=9. If the upper z endpoint is 4b+2c, then g=z(h-z/2)-2t>=2h-2-2t>=0 by concavity on [4,2h-2]. If the upper endpoint is 2h-2, g>=2h-14-2t>=0 using 12b<=6h. Thus delta_J(Y)/3+C_Y>=-3 in all cases. With the X estimate, (2) proves 2eta>=-3. Lovasz gives the required parity factor. This is an analytic unbounded result, not an extrapolation from small h.

## 4. Local finite test: proof of completeness as a sufficient certificate

Let P0={v} union N_J(v) and know the whole induced graph on P0 (arbitrary triangles). For a subset P of P0 and a count f of included free roots, define

    L(P,f) = sum_(i in P) [deg_(P0-P)(i)+max(0,h-deg_P0(i)-f)]
             + f*max(0,h-(f-1)-|P-{v}|).

For any root set containing exactly these pins and f free roots, L is a lower bound on its J-cut. Each included pin counts its known edges to omitted pins and its minimum required additional neighbors outside the star after allowing all f free included roots. Each included free root has at most f-1 free internal neighbors and at most |P-{v}| pinned internal neighbors, since the center has no free neighbors. These counts are by the included endpoints, so no crossing edge is double-counted.

Take disjoint pin masks Xp,Yp and free counts fx,fy. The sum of corrections is
C=Cpin+3fx+fy, where Cpin=sum_(Xp) s_i-sum_(Yp) s_i. Set Zp=Xp union Yp, c=1 if v is in Zp (else 0), p=|Zp-{v}|, E0=e_(J[P0])(Xp,Yp), and

    B=L(Xp,fx)+L(Yp,fy),
    D=max(3,L(Zp,fx+fy), h-p if c=1 else p),
    b=max(D,B-2E0).

For a proper nonempty Z0, delta_*>=D and E>=E0; hence d'=delta_*+2(E-E0)>=b by the cut identity. Since T is nondecreasing and T(d+3)=T(d)+1, (1) is bounded below by the explicitly computable

    q=C+2E0+min_(j=0,1,2) (b+j-2T(b+j)).

For full Z0, all pins must be included and the total size |Zp|+fx+fy must be even. In this case delta_J(X)+delta_J(Y)=2E, so

    qfull=C+max(B,2E0,2 if X,Y are both nonempty else 0)

is a lower bound by connectivity of J. The empty profile needs no test. If C>=-3, every other contribution is nonnegative, so only Cpin<=-4 and nonnegative counts 3fx+fy<=-4-Cpin need consideration. This is a finite exhaustive set of necessary profiles for all graph orders. If all q and all applicable qfull are >=-3, the parity factor exists. The test deliberately overcounts impossible proper/full profiles; it never infers nonexistence from a failing lower bound.

## 5. Exact computation and useful new corollaries

The companion C++ program [PaletteLocalStar56.cpp](../sims/PaletteLocalStar56.cpp) uses integer arithmetic and enumerates every labeled graph on the h neighbor pins for h=2,...,5, with high pins numbered 1,...,k (permutation loses no generality). For each center spin and 0<=k<=floor(h/2), it checks every disjoint pin-mask pair and every free count in §4. Counts of certified neighbor graphs are:

| h | a | k=0 | k=1 | k=2 | total masks per k |
|---|---:|---:|---:|---:|---:|
| 2 | 1 | 2 | 2 | - | 2 |
| 2 | -3 | 0 | 1 | - | 2 |
| 3 | 1 | 8 | 8 | - | 8 |
| 3 | -3 | 0 | 3 | - | 8 |
| 4 | 1 | 64 | 64 | 0 | 64 |
| 4 | -3 | 7 | 32 | 32 | 64 |
| 5 | 1 | 1023 | 1024 | 512 | 1024 |
| 5 | -3 | 176 | 672 | 1023 | 1024 |

There are exactly 1,943,704 proper and 207,596 full profile evaluations, all assertions pass. In particular:

- For h=2,3,4, a=1 and k<=1 works with arbitrary neighbor edges; for h=5, a=1 and k=1 always works. For h=5,a=1,k=0 the only failing profile is full Z0=X=P0, no free vertices, complete neighborhood, hence this case works unless J=K6.
- For h=2,a=-3,k=1, the case of adjacent neighbors (a triangle) works. For h=4,a=-3,k=0 at most one edge among the neighbors works; for h=4,a=-3,k=2 nonadjacent high pins work. For h=5,a=1,k=2 nonadjacent high pins work. For h=5,a=-3,k=0 at most three edges among the neighbors works. For h=5,a=-3,k=2 every mask except the disjoint union of the high K2 and low K3 with no cross edges works (mask 897 in the stated enumeration).
- Additionally for h=2,a=-3,k=0, delta_J(P0)>=4 suffices analytically. The total adverse pin correction is -5. If C>=-3 there is nothing to check. If C=-4, proper nonempty Z0 has slack at least one. For full Z0 with C=-4, all three pins are present: moving a low pin to Y increases the correction by two, and moving the center increases it by six. Thus all three pins lie in X and exactly one free root lies in Y, giving 2E>=2 by connectivity. If C=-5 all three pins lie in X with no free root, so Z0=P0 is proper (odd size) and its boundary is at least four, hence slack at least two by d-2floor(d/3)>=2 for d>=4. This discharges all remaining profiles in that case.

The local criteria apply to a single usable star; no global XOR compatibility or global triangle-free assumption is imposed. For instance, a center with two adjacent neighbors, a=1 and k=1 is certified even if its own star has a parallel union F containing three forbidden pairs, provided the chosen fourth pair is allowed and the other neighbor's pair is allowed. All remaining comparisons are inactive under this flip. This is a new allowance of arbitrary triangles and incompatible parallel comparisons, not a claim that every possible abstract F is realizable by an original graph.

Lean 4.36.0-rc2 [PaletteLocalStar56.lean](../sims/PaletteLocalStar56.lean) checks ten scalar lemmas, including period-three reduction, cut slack and the large-degree margins, with only propext and Quot.sound; no sorry. Graph reduction, Lovasz theorem, extremal bound, concavity and finite enumeration are separate analytic/computational obligations, not claimed kernel-formalized in full.

## 6. Remaining frontier

The criteria are sufficient only. They leave unusable star rows (including some incompatible parallel comparisons), unbounded triangle density, some low-degree profiles, and rigid two-root active components. A useful next step is not to strengthen every through comparison into a forbidden high pair: when the gauged terminal spins at a defective edge disagree with the respective middle bits, terminal flexibility repairs even a forbidden high pair. Incorporating that alternative via forced incidence bits in the parity factor could remove the strong row-compatibility requirement. The universal odd-ambient fixed-pair conjecture remains open; no additional original count.
