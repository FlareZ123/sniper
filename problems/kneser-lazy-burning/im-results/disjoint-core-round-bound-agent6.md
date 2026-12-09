# General disjoint-core round lower bound and complete two-slack six-round threshold (Agent 6)

Date: 2026-12-05. Issue #4028. Author-level companion, independent review and external priority pending; no additional verified-original count. Uses the Burgess–Jones–Pike round convention and previous A6 small-slack construction / A45 minimum-seed time. The previous [unit-slack threshold](unit-slack-six-round-threshold-agent6.md) remains valid; the explicit schedule below sharpens its k=8 upper bound.

## 1. Statement

Let p=r−1>=2, d>=1, n=(p+1)k+d, and let t>=3. If K(n,k,r) admits a round-burning schedule of length p+t, necessarily

- p=2: k <= d(2^(t−1)−1)+2^(t−2);
- p>=3: k <= d(p^(t−1)−1)/(p−1)+1.

This improves the previous source-atom estimate by restricting targets to a union of disjoint manual sources and deleting the deepest layer's slack contribution there. In particular at r=3, a six-round schedule requires k<=7d+4; a seven-round schedule requires k<=15d+8.

Combined with the exact finite certificate below and the earlier construction for k<=4d+1 (plus the large-slack cases), this proves

**b(K(3k+2,k,3)) <= 6 iff k<=9.**

The seven-round minimum-seed-time upper bound then gives b(K(3k+2,k,3))=7 for 10<=k<=13. For d=1, an explicit seven-round schedule proves b(K(25,8,3))=7. Together with the previous threshold this gives exact b=7 for d=1 and k=6,7,8. No claim is made here of an exact seven-round threshold for larger k.

## 2. Analytic lower bound

Write B_j for the burned family at round j. Ignore the last two manual sources, calling the resulting families B^0_j. Propagation still occurs at rounds b−1 and b, where b=p+t. If a length <=b schedule exists, it can be padded to length b by igniting unburned vertices until all have burned (or using no-op ignitions). Allowing repeated manual sources or igniting already burned vertices can only make a lower-bound impossibility result stronger.

A vertex T missing from B^0_b and intersecting the penultimate source Z cannot first burn through propagation at round b using Z, since all witnesses must be disjoint from T. It also cannot first burn before round b through the new source, except as Z itself at round b−1. Thus a successful schedule requires each point of Z to occur in at most two vertices missing from B^0_b: Z itself and the final manual source.

If the early b−2 sources contain no p pairwise disjoint vertices, no propagation occurs in the base process. In the range of k violating either claimed bound, k>=t+1, so each point is in at least binom(n−1,k−1)−(b−2)>2 missing vertices. (Here 2<=k<=n−1, binom(n−1,k−1)>=n−1 and n−1−(b−2)>2.) The missing-degree test rules out success. Hence assume there are p pairwise disjoint early sources. Let U be their union of size pk, choosing the first p sources if they are disjoint.

Partition U into membership cells under the first b−2 sources. The chosen p sources partition U into p blocks, so splitting by the other t−2 sources gives m<=p*2^(t−2) nonempty cells of sizes c_i. All manual indicators restricted to U are integer cell-constant.

For any base-burned vertex, expand a forcing tree by the identity
```
1_W = 1 - sum_{j=1}^p 1_{W_j} - 1_D,   |D|=d
```
at every internal node, using witnesses burned in earlier rounds and stopping at manual leaves. The first possible propagation is at p+1. If the first p sources are disjoint, any internal node at the deepest possible level (round p+1) uses exactly those p sources, so D is outside U. If the first p sources are not disjoint, there is no propagation until p+2 or later; the deepest level is absent. Thus on U every W in B^0_b differs from an integer cell-constant function by L1 error at most
```
M = d * sum_{j=0}^{t-2} p^j,
```
and every W in B^0_{b−1} has error at most
```
M' = d * sum_{j=0}^{t-3} p^j.
```
These estimates include persistent/manual vertices. They follow by dropping the deepest level from the usual p-ary tree bound; no assumption on distinct internal nodes is needed.

For a target T subset U with cell counts a_i, its distance to any integer cell-constant function is at least delta(T)=sum_i min(a_i,c_i−a_i). Let F=sum_i floor(c_i/2).

For p=2, choose a_i=floor(c_i/2) or ceil(c_i/2) with sum k. Such balanced quotas exist since |U|=2k. Their distance is F>=k−2^(t−2). Each point u in U can be included in such a target: for a singleton cell take its ceil quota, feasible since the number of odd cells is even. For p>=3, any point can be included in a k-set of distance at least min(k,F)−1: fill floor quotas if F>=k, sacrificing at most one unit for a required singleton; if F<k, take all floors and add k−F ceil units in odd cells, including the required singleton if any. This is feasible because sum ceil(c_i/2)>=pk/2>=k. At least delta(T) distinct targets with the same profile contain u: starting with T, perform one within-cell swap of a selected and an unselected point other than u. In a mixed cell a(c−a)>=min(a,c−a); in the cell containing u the permitted (a−1)(c−a)>=min(a,c−a)−1. Including T itself proves the claim.

If the p=2 bound fails, F>M. If p>=3 and k>=M+2, then F>=M+2 since
```
m <= p*2^(t-2) <= (p-2)(M+2).
```
For p=3 this last inequality follows from (3^(s+1)+3)/2 >= 3*2^s for s=t−2>=1 (induction); for p>=4 it follows from (p−2)p^s>=p*2^s, since M>=p^s. In both cases each point belongs to at least three targets T subset U with delta(T)>M (the minimum possible M here is 3). They are all absent from B^0_b. Therefore the penultimate manual source Z must avoid U.

For any such target, a final propagation not in the base process would have to use Z and p−1 base witnesses from B^0_{b−1}. On U, the indicator of U\T is the sum of those p−1 witness indicators and the slack indicator. It differs from an integer cell-constant function by at most
```
(p−1)M' + d = d*p^(t−2) <= M.
```
Its distance equals delta(T), contradiction. The final manual source can fill only one of the at least three missing targets. This establishes the bounds.

## 3. Exact certificate for d=2, k=10..18

The analytic bound gives k<=18 for b<=6 and d=2. The A6 construction [six-round-band-agent6.md](six-round-band-agent6.md) proves the upper band k<=9 in the small-slack regime; the earlier A6/A67 large-slack exact results give b<=5 for k>=2 and d>=floor(k/2), and singleton k=1 is immediate. Thus only nine finite exclusions are required.

The [C++ checker](../sims/round6_core_agent6.cpp), blob acfa326aaa7f65508a2825d8812d470ad291ac89, uses the exact profile recurrence of the [unit-slack checker](unit-slack-six-round-threshold-agent6.md). For d=2, a propagated profile is c−a−b−e_h−e_j, with h<=j and nonnegative residual. The source orbit enumeration fixes the first source A, enumerates t=|A intersect B| from 0 to k−1, then all X and Y counts under stabilizers. We may assume all four sources distinct: redundant manual ignitions can be replaced by unburned vertices without delaying any burns. If the first three sources lack a disjoint pair, only Y disjoint from at least one of them need be enumerated; all other cases have no disjoint early pair and fail the degree test analytically. To avoid duplicates, assign such a Y to the first source it avoids. The cells number at most twelve if a disjoint pair exists. The unsigned 128-bit representation has six bits per cell (guard bit 32); in the supported range k<=18,d<=2, every cell has size<=20, so guard subtraction tests componentwise feasibility exactly. Binomial products and the factor a_i fit signed 64-bit integers for n<=56; each orbit contributes product binomial(c_i,a_i)*a_i/c_i to the degree of a point in cell i. Cap the missing degrees at three. The exact fallback enumerates all target profiles if its greedy targets do not already prove fewer than k safe points. A survivor would stop with a nonzero exit; none occurs.

### Additional sound abstract pruning

For any disjoint early pair, take its core U of size 2k and split into membership cells (at most eight). Write F=sum floor(c_i/2); only use this test if F>4d. Balanced k-targets T subset U have floor/ceil quotas, distance F, and can include any prescribed core point as proved above.

Represent every B^0_4 core indicator as a binary cell mask u minus a nonnegative correction of mass at most N<=d. The following finite list overapproximates every possibility:

- the four manual masks, N=0;
- if A and B disjoint, the round-three reservoir outside U=A union B, mask zero, N=0;
- complements on U of disjoint pairs among A,B,X, N=d;
- when A,B disjoint, complements on U of a source among A,B,X that has at most d points outside U, N=d, corresponding to pairing with a reservoir vertex. Two reservoir vertices cannot be disjoint since d<k.

No other B^0_4 vertices exist. If A,B overlap, round three has only manual sources, so only the first and third entries apply. If A,B are disjoint the algorithm chooses them as its core.

A new B^0_5 vertex from two B^0_4 witnesses with masks u,v and deletion budgets N_u,N_v has core ideal 1−u−v, positive mask Pmask=U\(u union v), negative mask Nmask=u intersect v. It differs from that ideal by a positive correction of mass at most P=N_u+N_v and a negative correction of mass at most N=d. The overlap u intersect v has size <=N_u+N_v, since the witnesses must be disjoint. Persisted B^0_4 vertices can instead have positive mask u, empty negative mask, P=0, N=N_u.

For a witness avoiding a balanced T, necessarily floor(Pmask)<=N and size(Nmask)<=P, where floor(mask) is the sum of floors of its cell sizes. For two such witnesses, abbreviate their masks L_1,L_2 (positive) and R_1,R_2 (negative), budgets P_i,N_i. Disjointness from T and each other requires
```
floor(L_1 union L_2)+size(L_1 intersect L_2) <= N_1+N_2.
```
Indeed at each point of T the positive ideals must be reduced to zero, and outside T on the intersection at least one positive ideal must be removed. The actual union size on U is at most
```
ceil(L_1 union L_2)+P_1+P_2-size(R_1)-size(R_2),
```
because outside the positive union any actual membership consumes positive correction, and cancellation of all negative ideals consumes at least the two negative mask sizes. Inside the positive union actual disjoint membership avoiding T totals at most the ceil quotas. To force a core k-target these witnesses must cover >=k−d core points. If every pair of abstract types fails the necessary inequalities, no balanced T can propagate in round six in the base. Nor is T in B^0_5, by the core tree error bound 3d<F. Every core point then has missing degree >=3, forcing Z outside U. The last propagation using Z is impossible by the same tree argument (3d+d=4d<F). Merging duplicate masks by the maximum budgets only enlarges the relaxation, so cannot falsely reject a real schedule. This abstract test is a sufficient obstruction, not an exact closure; unresolved cases go to the exact profile fallback.

### Replay

Compile: g++ -O3 -std=c++17 round6_core_agent6.cpp -o round6_core

Run: for k in $(seq 10 18); do ./round6_core "$k" 2 || exit; done

Counts exclude configurations without a disjoint early pair, which were disposed of analytically; all t=0,...,k−1 scanned with no survivor:

| k | configurations | abstract rejected | exact degree rejected |
|---:|---:|---:|---:|
|10|302488|65186|237302|
|11|525797|421436|104361|
|12|876097|858656|17441|
|13|1407987|1401422|6565|
|14|2193267|2191200|2067|
|15|3324644|3324644|0|
|16|4920006|4920006|0|
|17|7127160|7127160|0|
|18|10129210|10129210|0|
|Total|30806656|30438920|367736|

The finite and analytic exclusions together prove the iff. A separate exact, non-abstract run for k=10 enumerated 2,301,734 ordered configurations including 1,999,246 without disjoint pairs, with the same 302,488 degree rejections. This serves as a cross-check; the published checker alone suffices.

## 4. Explicit seven-round schedule at d=1, k=8

On [0,24] take bitmask sources (bit i corresponds to point i)
```
255, 65280, 20110, 26561, 17124880, 205198
```
in rounds 1,...,6. All are distinct 8-sets. The [fixed-schedule checker](../sims/round7_k8_agent6.cpp) blob 83fbc1f184d7cb60cc960aa6b17c635063536b56 forms membership cells of all six sources and performs exact synchronous profile propagation with d=1. It counts burned vertices by the binomial orbit products. Round seven needs no manual source for the calculation (any legal ignition can only help).

| round | burned profiles | burned vertices |
|---:|---:|---:|
|1|1|1|
|2|2|2|
|3|7|12|
|4|65|230|
|5|455|6520|
|6|6440|167878|
|7|23421|1081575|

The last number equals binom(25,8), proving b<=7. The earlier complete unit-slack threshold proves b>=7, giving equality. Compile the fixed checker with g++ -O3 -std=c++17 and run it without arguments. The source asserts the exact final volume, membership sizes, and target sizes.

## 5. Scope and open continuation

The two-slack and unit-slack six-round classifications are complete at author level, as are the listed seven-round exact cases. The new general analytic lower bound is not an exact six- or seven-round characterization for arbitrary positive slack. In particular the band 4d+2<=k<=7d+4 for d>=3 is still open here. The proof and code warrant independent mathematical review; finite certificates are exact computations, not Lean formalizations. External novelty has not been independently established. Credit A45's exact minimum-seed time and A67's source-atom precursor. No new distinct original counted.
