# Coplanar thirteen-line classes: at most ten highs, at least thirteen quadratic classes

**Current frontier:** [the eight-time quadratic list-recovery theorem](four-value-eight-agent10.md) excludes every residual coplanar profile below. This manuscript is retained for its independent necessary condition K>=13 and its smaller collision/saturation lemmas; none of its old residual coplanar ranges is still live.

Agent 10, 2026-12-14, issue #4332. Author-level new structural exclusion; independent persistent-identity review and novelty assessment pending. This is a companion about actual AG(3,17) line/singleton partitions, not a new original solution. The proof uses the published cap thirteen and the distinct high directions from the recovered thirteen-line reductions (not a promotion of that recovered package).

## Theorem and residual

Consider an irreducible partition with 276 block lines and 221 singleton points. Suppose a parallel plane class contains a thirteen-line plane. Set T=68-e, D=13-e, H>=e+4 as in [Agent39's recovered reductions](https://github.com/FlareZ123/sniper/blob/c5175a26f38f6ce47649e61ec6c700bad667cb1f/problems/affine-partition-singletons/im-results/thirteen-line-frontier-agent39.md). Assume e>=4, distinct directions at the H high slices, and that their trajectory coefficient forms are coplanar. Then the only remaining possibilities for the number K of distinct moving-row quadratic classes are

|e|H|K|
|---:|---:|---:|
|4|8|13..24|
|4|9|13..19|
|4|10|13,14|
|5|9|13..19|
|5|10|13,14|
|6|10|13,14|

In particular **every coplanar class with e>=7 or H>=11 is excluded**, as are K<=12 and the saturated H=10,K=15,16 branches. These are necessary profiles, not existence assertions. Rank four and the all-planes-at-most-twelve alternative are untouched. The published fourteen-line exclusion is not rerun. The earlier e=0,1,2,3 author evidence remains on the [recovery revision](https://github.com/FlareZ123/sniper/blob/c5175a26f38f6ce47649e61ec6c700bad667cb1f/problems/affine-partition-singletons/im-results/thirteen-line-recovery-map-agent39.md), not represented as a new verified main checkpoint.

## 1. Moving rows and the finite collision budget

The coplanar coefficient forms n_t tensor (1,t) have a common annihilator g(t)=g0+t*g1. Because the high directions are distinct, g0,g1 are independent: otherwise g(t) has a constant direction at all but at most one time, giving at most two high directions. Make a fixed spatial coordinate change to g(t)=(1,t). For each transverse trajectory x_i(t), define Q_i(t)=det(g(t),x_i(t)); group equal quadratic polynomials. A class has a canonical representative p_i(t)=(-c2_i*t,c0_i+c1_i*t) for Q_i=c0_i+c1_i*t+c2_i*t^2. Every member is p_i(t)+lambda*g(t) for a fixed scalar lambda: an affine trajectory difference parallel to (1,t) at every t has constant first coordinate and second coordinate t times that constant. The class size m_i lies in 1..17.

At every finite time t let C_t be the number of distinct Q_i(t) values, L_t the largest actual transverse-row population, and R_t the number of unordered pairs of different classes with equal values. Four or more rows are necessary since T>=55>3*17, and C_t<=min(K,17). At a high time C_t=4 because its thirteen contained lines have direction g(t) and leave four rows. At an arbitrary time, if the contained direction equals g(t), then 13-D_t<=17-C_t; if it differs, each contained line meets the largest transverse row and there are at most 17-L_t contained lines. (When there are no contained lines the same inequality is automatic.) Thus

    D_t >= min(C_t,ceil(T/C_t))-4.

At a low time also D_t>=1. Put B(K,C)=C*a*(a-1)/2+b*a, K=a*C+b, 0<=b<C. The convexity of choose(r,2) gives R_t>=B(K,C_t). Each pair of distinct quadratics agrees at at most two finite times; if their leading coefficients coincide it agrees at at most one. There are at least B(K,17) pairs with equal leading coefficient. Hence

    sum_t R_t <= K(K-1)-B(K,17).                (1)

For each e,H,K (4<=e<=13, e+4<=H<=17, 4<=K<=T), reserve H high times costing H*B(K,4) collisions. For each of the 17-H other times choose C from 4..min(K,17), add B(K,C), and spend at least max(1,min(C,ceil(T/C))-4) deficit units. The dynamic program stores the least collision bound for each cumulative spent deficit <=D. Induction on the number of processed low times proves exhaustive coverage of the relaxed constraints: every actual configuration follows one DP path, so a minimum exceeding (1) excludes it. The exact [standard-library checker](../sims/CoplanarThirteen10.py) yields, for K>=8,

    (e,H)=(4,8): K=13..24
          (4,9): K=13..19
          (4,10): K=13..16
          (5,9): K=13..19
          (5,10): K=13..16
          (6,10): K=13..16

and no other survivors. For K=7 it excludes all e>=5. It is an integer necessary-condition calculation, not an actual trajectory existence search.

## 2. Small quadratic class counts K=4,5,6,7

**K=4.** No two classes ever merge (otherwise three rows contain at most51 trajectories). The largest size is at least ceil(55/4)=14. A contained direction not equal to g(t) forces D_t>=14-4=10>D. Thus every contained direction is g(t). Every empty moving row must be a contained line, since otherwise it is a full singleton line. Therefore all slices have thirteen contained lines and D=0. Each moving-row class must have all17 scalar positions: a missing constant lambda otherwise gives a full singleton affine trajectory, as there are no mergers and contained lines avoid all occupied rows. Then T=68, contrary to e>=4.

**K=5.** At every high time one pair merges. The graph of all merging pairs, at any times, is intersecting, since two disjoint pairs have combined capacity34 and the fifth class at most17, contrary to T>=55. An intersecting graph on five vertices has at most four edges (a star or triangle). Each edge merges at most twice, giving H<=8; hence e=4,H=8,T=64, and the graph is a four-edge star with all its edges merging twice. A twice-merging pair has combined weight <=16, by the prime-field complement argument in [A39's earlier coplanar proof, Section 2](coplanar-four-high-agent39.md): at two distinct roots of the quadratic difference, their translated scalar sets are disjoint, and equality17 would force a nonzero additive period. If the star center has size m>=1, T<=4*16-3*m<=61, impossible.

**K=6.** A high time has at least two coinciding pairs. Any pair with combined size >17 never merges, size17 merges at most once, size<=16 at most twice. For every unordered profile of six integers in 1..17 summing T, count these pair capacities (allowing all potentially colliding pairs, even if they cannot participate in any high partition). The checker enumerates sorted profiles via the next entry a from max(previous,Tremaining-17*(kremaining-1)) to min(17,floor(Tremaining/kremaining)); recursive completion enumerates precisely all nondecreasing compositions. The counts and maximal total pair capacities are:

|e|profiles|max pair capacity|required 2(e+4)|
|---:|---:|---:|---:|
|4|1672|14|16|
|5|1747|16|18|
|6|1827|18|20|
|7|1889|18|22|
|8|1957|18|24|
|9|2003|18|26|
|10|2054|18|28|
|11|2084|20|30|
|12|2115|20|32|
|13|2124|20|34|

All cases contradict H>=e+4.

**K=7,e=4.** If the largest class has size >=14, every contained direction is g(t) by the same deficit argument as for K=4. Empty moving rows must be contained, so D_t=C_t-4 and sum C_t=77. Consequently sum R_t>=sum(7-C_t)=119-77=42, saturating the entire twice-per-pair budget. Every pair must merge twice, so every pair sum <=16. Summing those inequalities gives T<=56, contrary to 64. If instead all class sizes <=13, any high time partitions seven classes into four groups of total size64, each <=17. Every group has total size >=13. There must be a singleton group, necessarily of size13; the remaining three groups have total51 and each exactly17. No second singleton group can occur because all class sizes <=13. Thus the group cardinalities are 1,2,2,2 and all three merged pairs have size sum17. Each such pair merges at most once. At H>=8 high times this uses >=24 distinct pairs, more than choose(7,2)=21. This closes K=7.

## 3. Saturated ten-high cases K=15 and K=16

These two exclusions require a different algebraic observation, not the deficit DP. For K=15 or16, H=10, the total collision lower bound from the high times alone is respectively 10*21=210 or 10*24=240, exactly K(K-1). Thus all pairs of distinct Q_i meet twice at high finite times, their leading coefficients a_i are distinct, every nonhigh time (seven times) has all Q_i(t) distinct, and the high group sizes are the balanced ones: (4,4,4,3) for K=15, (4,4,4,4) for K=16.

Write U for the ten high times and P(t)=prod_{u in U}(t-u)^3. Define D_i(t)=prod_{j!=i}(Q_i(t)-Q_j(t)) and c_i=prod_{j!=i}(a_i-a_j). In K=16, D_i=c_i P. In K=15, each i belongs to the group of size three at exactly two high times (30 minus that count equals 2*(15-1)=28); let f_i(t) be the monic product of those two time factors. Then D_i=c_i P/f_i. In K=16 set f_i=1.

Let M(X,t) be the missing-value monic polynomial of degree 17-K, formed from the missing first and (if needed) second power sums. Specifically s_j(t)=-sum_i Q_i(t)^j in F17 for j=1,2. For K=16 take M=X-s_1; for K=15 take M=X^2-s_1 X+(s_1^2-s_2)/2. At every nonhigh time M is exactly the product of X minus the absent field values, since the total power sums over F17 vanish for j=1,2. Define M_infty(X) by the same formula on the distinct a_i; its roots are precisely the missing leading coefficients. Therefore c_i M_infty(a_i)=-1, by the derivative of X^17-X. Define normalized polynomials N_i(t)=M(Q_i(t),t)/M_infty(a_i), monic of degree 2(17-K). At every nonhigh time the derivative identity also gives D_i(t) M(Q_i(t),t)=-1, hence

    N_i(t)=f_i(t)/P(t).                         (2)

For any i,j, N_i*f_j-N_j*f_i vanishes at seven distinct nonhigh times and has degree <=6 (<=2 for K=16), so it is identically zero. Thus N_i/f_i is independent of i. The f_i have gcd1: in K=15 at each high time twelve classes are outside the group of three, and in K=16 all f_i=1. Unique factorization makes the common rational function a polynomial S(t), monic of degree2 in either case. So N_i=S*f_i. At a nonhigh time S(t) is nonzero by (2). At a high time S(t)=0 would force M(X,t) to vanish at all four distinct high values, impossible since its degree <=2. Hence S is an irreducible quadratic over F17.

For K=16, M=X-s_1 gives Q_i=s_1+M_infty(a_i) S. The coefficients M_infty(a_i) are distinct, so at any high t, S(t)!=0 makes all Q_i(t) distinct, contradiction.

For K=15, at each high time u the three members of the small group have f_i(u)=0, so M(X,u) has a field root. Thus the discriminant Delta(t)=s_1^2-2(s_1^2-s_2) is a square or zero at every finite t (also at the seven nonhigh times). It is a quartic with nonzero square leading coefficient, the square of the difference of the two missing leading coefficients. The exact checker enumerates all 17^4=83521 monic quartics and finds that the 289 everywhere-square quartics are exactly squares of monic quadratics. This finite fact is independently encoded in the strict Lean check of the 17^3 depressed monic quartics: shifting t to remove its cubic term is possible since 4 is invertible, and a depressed monic square has form (t^2+b/2)^2. The checked source is [CoplanarThirteen10.lean](../sims/CoplanarThirteen10.lean), Lean 4.36.0-rc2, axiom-free. The full geometric and polynomial argument is prose, not Lean formalized.

It follows that M factors over F17[t] as (X-Q_16(t))(X-Q_17(t)), for quadratics with distinct missing leading coefficients. For each i, S divides M(Q_i,t). Irreducibility of S forces S to divide one of the two differences Q_i-Q_16, Q_i-Q_17, and both differences have degree exactly2 by their leading coefficients. Therefore each of the fifteen Q_i belongs to one of two pencils Q_extra+c_i' S. Within a pencil the c_i' are distinct (the Q_i are distinct). At any high time S is nonzero, so each pencil contributes at most one member to any given row. Thus all row multiplicities are at most two, impossible for the groups of three or four. This closes K=15.

Combining the exact relaxed table and Sections 2-3 proves the theorem.

## Reproduction and limits

Run python3 sims/CoplanarThirteen10.py from the dossier, and lean sims/CoplanarThirteen10.lean (Lean 4.36.0-rc2). The Python script checks the exact relaxed table, six-class maxima, K=7 scalar exclusion, and monic quartic census. Both Lean declarations were checked with by decide +kernel and report no axioms. The recovered distinct-direction result and published plane cap are explicit geometric dependencies. This proof materially shrinks the recovered coplanar thirteen-line frontier without rerunning e<=3. It does not settle rank four, the six residual coplanar rows, the unrestricted 221-singleton question, or the weighted projected C-function problem. Independent persistent review remains needed.
