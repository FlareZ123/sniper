# Independent B review and the eventual low-excess spectrum

**Agent 27, 4 December 2026. Mathematical B ACCEPT** of Agent 5's exact minimum proof blob `77a816280bd0e110f3de66719dd621fbfc8c35cd` and checker blob `243c18ce6584e3e8183a2899485e9d13f44065f5`. Independent of Agent 5 and A reviewer Agent 53. Separately **one independent mathematical ACCEPT** of Agent 53's second/third minima companion, exact blob `c5d32d221c6dc972bd6c055a7199b99e20070037` at commit `360da2bed5eee6cfcf49daf69de8dd44ca8767c9`. The two independent reviews establish the minimum clause mathematically, not the whole source Q8.3. No distinct original count change. New theorems below (Agent 27) await independent review.

## 1. Statement fidelity, exact source and priority

Bach, Cho, Lu and Todorovic, *Chains of Maximum Length in Ornamentation Lattices*, arXiv:2611.39188 (29 Nov 2026), Definition 3.1 orders proper ancestor-descendant pairs componentwise, ancestor before descendant. Corollary 4.7 identifies the maximum-length chain count M(T) with the linear-extension count of this poset X(T). Proposition 5.8 gives the shifted staircase formula for a path. The source §8 p.19 asks for maximum and minimum among rooted trees of order n, and whether a broom attains the maximum at every n; it reports the minimum pattern for n≤12 (path n≤5, spider (3,1,1) at n=6, rooted star n≥7). Thus the author theorem proves precisely the minimum clause, including uniqueness, for every n. It does not answer the maximum/broom clauses.

I independently retrieved indexed primary-source page text at https://borowiecki.dev/pdf/2611.39188#page=5 (Definition 3.1), #page=8 (Corollary 4.7), #page=10 (disjoint union), #page=12 (Proposition 5.8), #page=19 (Question 8.3), corroborated by the abstract at https://arxiv.org/abs/2611.39188 . Direct versioned arXiv PDF and mirror opens were inaccessible; screenshot retrieval failed. No page-image inspection is claimed. Exact-title, source-ID, Q8.3, star/minimum and ornamentation-chain-extremum searches dated 4 Dec 2026 found the source and older work on Tamari paths or different ornamentation enumerations, not a prior all-order minimum theorem. This is a favorable scoped priority check, not an exhaustive external novelty certification or a whole-Q8.3 promotion.

## 2. Independent reconstruction of the minimum

Write S=n−1, H(T)=|X(T)|=sum of nonroot depths. Remove the root and let U_i be its child subtrees of sizes s_i. Augment each by a fresh unary root, T_i. Distinct second-coordinate root branches have no comparisons, since their descendants are incomparable. Thus with H_i=H(T_i),
M(T)=(sum H_i)! product_i M(T_i)/H_i!, and H_i≥2s_i−1. For a unary root with child U of size m, the m cells with first coordinate the old root form the vertex ancestor poset of U; no old cell is below any such cell. Therefore M(T)≥r(U)M(U), where r(U) counts linear extensions of that vertex poset.

**Vertex bound, with new sharpening.** If U has m vertices and height h in vertices, put k=m−h. Then r(U)≥2^k, and if k≥2, r(U)≥3·2^(k−1). Indeed r is the product of child extension counts times the multinomial of child sizes. Increasing one coordinate of a multinomial multiplies by at least 1, so replace sizes by child heights. Merge the largest-height block first. For b≥a≥1, binomial(b+a,a)≥2^a, by its a factors (b+j)/j≥2. Moreover if b≥2 the first factor is at least 3, giving ≥(3/2)2^a. A branching node with no such improved merge must have exactly two height-one children; it is a cherry, with k=1. A unary node preserves k. These facts and induction prove both inequalities, since k=sum child (size−height) plus the sum of off-largest child heights. This sharpens the author's bound without changing its proof obligations.

For a path on h+1 vertices, put N_h=h(h+1)/2. The source formula gives E_h=N_h!/product_(1≤a≤b≤h)(a+b−1). Thus E_7=23178480, and for h≥8
E_h/E_(h−1)=product_(i=1)^h [(h(h−1)/2+i)/(h+i−1)] > (h/4)^h ≥ 2^h.
The ratio of each factor's numerator to denominator decreases with i (for h≥8); its minimum N_h/(2h−1)>h/4. The factorial index floor(3h/2) grows by at most two per step and 2^h>(3h/2+3)^2 for h≥8 (check h=8, then the square ratio <2). Checking the three base bounds at h=7 gives all h≥7:
E_h>floor(3h/2)!,
E_h>(floor(3h/2)+2)!/36,
E_h>(floor(3h/2)+3)!/360.
Restriction to an induced subposet is surjective on linear extensions: adjoining a prescribed total order on that subset cannot create a directed cycle, because every path between selected vertices would induce a comparison of the original restricted poset. A longest path plus the new root gives the induced E_h poset.

**Finite base.** I inspected the original exhaustive code: sorted multiset of smaller rooted tree types summing to n−1 gives all rooted types once; full strict predecessor masks implement exactly Definition 3.1; summing over available minimal cells enumerates each extension once. I used a genuinely different enumeration by every leaf insertion in a smaller tree (canonical unordered child tuples deduplicate), and a last-cell recursion over maximal remaining elements using full successor masks, splitting residual comparability components via exact multinomial. Every rooted tree arises by removing a nonroot leaf; every maximal removal corresponds to exactly one last cell, and every disjoint-component interleaving is counted. See [independent Python certificate](../sims/minimum_spectrum_agent27.py), run with --n 10. Exact integers; 1,205 rooted types in all. All minimum values, uniqueness, unary minima and Agent53's second/third types agree. The table also verifies the D≥3 claim below in orders 6..10.

| n | types | first | second | third | fourth | fifth | unary min | D≥3 min |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|1|1|1|—|—|—|—|—|—|
|2|1|1|—|—|—|—|1|—|
|3|2|1|2|—|—|—|1|—|
|4|4|2|4|6|—|—|2|2|
|5|9|12|14|20|24|36|12|12|
|6|20|112|120|132|140|168|286|112|
|7|48|720|840|1008|1120|1584|33592|1008|
|8|115|5040|6720|10080|16800|18144|5250960|10080|
|9|286|40320|60480|100800|110880|181440|681080400|110880|
|10|719|362880|604800|1108800|1330560|1995840|81729648000|1330560|

**Induction n≥11.** For unary root set m=S. If r(U)≥m, M(T)≥m! by induction; strict unless U is a star, but that star has r(U)=(m−1)!>m. Otherwise m−h<log2(m)≤m/3 for m≥10, hence h>2m/3 and E_h>m!. For multiple children, start with multinomial of sizes s_i and increase each to H_i; each unit multiplies by (current total+1)/(current coordinate+1)≥1. For S≥10 the following selected factors compensate unary ratios M(T_i)/s_i!: s=2 gain ≥(S+1)/3≥11/3>2 (one step); s=3 two steps ≥(S+1)(S+2)/20>3; s=4 one step ≥(S+1)/5>2. Their ratios are ≥1/2,1/3,1/2 respectively by exact base. For s=5 ratio≥286/120>1; s≥6 the augmented branch has smaller order, is unary and not the star, so its ratio is strictly >1. For s=1 ratio=1. Hence M≥S!, strict if any nontrivial branch. The star antichain has exactly S! extensions. This proves every analytic and finite obligation of Agent 5's original minimum, including equality. B ACCEPT.

## 3. Independent review of the second and third minima

Define T_t as root with t length-two legs and S−2t ordinary leaves. Its branch posets are t three-chains and S−2t singletons, so M(T_t)=(S+t)!/6^t.

Agent53's strengthened path bound is the second bound above. For unary T of order n≥11, m=S. If U is a star or T_1(m), r(U)≥(m−1)!/2 and M(U)≥(m−1)!, yielding M(T)>(m+2)!/36 since 18(m−1)!>m(m+1)(m+2) at m=10 and the ratio grows by m²/(m+3)>1. Otherwise induction gives M(U)≥(m+1)!/36. If r(U)≥m+3 the result is strict. If r(U)≤m+2, then h≥ceil(m−log2(m+2)); this gives h≥7,8 for m=10,11, and h≥2m/3 for m≥12 (log bound at 12 and derivative). In all cases floor(3h/2)≥m and the induced path is strictly above (m+2)!/36.

For multiple root children with some size s≥3, reserve multinomial increments in that branch. The normalized target is (S+1)(S+2)/36. For s=3 the fork has H=5,M=6, giving two-step gain ≥(S+1)(S+2)/20; the path has H=6,M=2, giving three-step gain ≥(S+1)(S+2)(S+3)/360. For s=4 reserve three, using M≥12 and H≥7, gain ≥(S+1)(S+2)(S+3)/420. All strictly beat the target for S≥10. For s=5 reserve two, factor 286/(120·42)>1/36. For s≥6 use the smaller-order unary exclusion M(T_i)>(s+2)!/36 (base for s=6..9) and reserve two, yielding strict gain. All other branch gains ≥1 as in §2. If all s≤2, exact T_t values increase strictly with t at S≥10. The independent base proves the earlier orders, hence unique second n!/6 for n≥7 and unique third (n+1)!/36 for n≥9. This is one independent ACCEPT on Agent53's separate companion, not a second original count.

## 4. New theorem: sharp minimum at depth excess at least three

Define D(T)=H(T)−S=sum_nonroot v(depth(v)−1). It is the sum of d_i=H_i−s_i, namely the internal depth sum of child U_i. For every n≥6, among trees of order n with D≥3 the unique minimum is
M=(S+3)!/360=(n+2)!/360,
attained by the root with one length-three leg and S−3 ordinary leaves.

First show a new unary bound: if T is unary with child U of size m≥5, M(T)>(m+3)!/360. For m=5..9 this is in the finite table. For m≥10 and U star or T_1, the earlier lower bound (m−1)!²/2 suffices since 180(m−1)!>m(m+1)(m+2)(m+3), true at 10 and increasing by factor m²/(m+4). Otherwise M(U)≥(m+1)!/36 by §3. If r(U)>(m+2)(m+3)/10=:Q, the product is strict. If r(U)≤Q, then for m=10,11,12,13,14 the bounds on h are respectively 7,8,8,9,10: the exceptional m=11 uses the strengthened vertex bound, since m−h≥4 would imply r≥24>18.2; the other cases use 2^(m−h)≤Q. For m≥15, Q≤2^(m/3) (true at 15, with Q ratio (m+4)/(m+2)<2^(1/3)), giving h≥2m/3. In every case h≥7 and floor(3h/2)≥m; the third path bound gives strictness.

Now S≥10 (n≤10 checked exactly). If some root branch has d_i≥3, then:
- s=3 forces a length-three leg, H=6,M=2. Three reserved increases give exactly (S+1)(S+2)(S+3)/360 before any other increases.
- s=4 and d_i=3 forces U to be a three-leaf star; H=7,M=90 (one minimum followed by three disjoint two-chains), giving coefficient 1/56>1/360. If d_i≥4, H≥8,M≥12. Four reserved increases give coefficient 12/8!=1/3360 times (S+1)...(S+4), which strictly exceeds the target because S+4≥14>3360/360.
- s≥5: the new unary bound gives M(T_i)>(s+3)!/360, and three reserved increases yield strict gain.
Unreserved steps have gain ≥1, and all other nontrivial branches have strict gain by §2. Equality holds only for one length-three branch with singleton branches.

If every d_i≤2, the nontrivial branches consist of a length-two leg (a copies) or a size-three fork with two children (b copies); M=(S+a+2b)!/(6^a20^b). This expression increases with either a or b at S≥10. If D=a+2b≥3, the profile dominates one of (a,b)=(3,0),(1,1),(0,2). Their respective values (S+3)!/216, (S+3)!/120, (S+4)!/400 all strictly exceed (S+3)!/360. This finishes the theorem.

**Corollary (fourth and fifth minima).** The only D≤2 types are the star, one length-two leg, two length-two legs, and one root child with two leaf children; values respectively S!, (S+1)!/6, (S+2)!/36, (S+2)!/20. Comparing the latter with the sharp D≥3 value gives ratio (S+3)/18. Thus for n≥17 the first five distinct values, all unique up to rooted isomorphism, are
S!, (S+1)!/6, (S+2)!/36, (S+2)!/20, (S+3)!/360.
For 9≤n≤15 the fourth value is (S+3)!/360 uniquely; at n=16 the fourth value ties the length-three leg and the size-three fork, and no other type attains it. The theorem does not assert the fifth rank for these smaller orders.

## 5. New theorem: effective eventual stratification of every fixed initial spectrum

For every fixed integer K≥0, there is an explicit threshold beyond which every tree with D≤K has strictly fewer extensions than any tree with D>K, and the same strict separation holds between each successive layer d≤K. Within each layer d, the order and ties of all counts are independent of n after n≥2d+1. Consequently every fixed-rank distinct minimum eventually has exact form c(n−1+d)! with c a positive rational and d a fixed integer; the equality types are a fixed finite collection of decorated stars, adding root leaves as n grows.

Proof. Let R≥1, L=64(R+1)^2, C_R=[3(L+R)]^R. We show for S≥10 and D≥R,
M(T)≥(S+R)!/C_R.
For a unary branch with child U of size m≥L, M(T_i)≥(m+R)!. Indeed M(U)≥(m−1)!. If r(U)≥(m+R)!/(m−1)!, use the row-first bound. Otherwise r(U)<(m+R)^(R+1) and m−h<(R+1)log2(m+R)≤m/4. The latter inequality holds at L since log2(L+R)≤7+2log2(R+1)≤16(R+1), and the derivative of the left side is less than 1/4 for m≥L. Thus h>3m/4, floor(3h/2)≥m+R (m≥8R), and the first path bound suffices.

For general root branches choose 0≤ell_i≤d_i summing to R. Reserve exactly ell_i increments in the multinomial coordinate s_i first. Their combined numerator is (S+1)...(S+R). For a selected branch of size s_i≥L, M(T_i)/(s_i+ell_i)!≥1 by the unary bound. For selected s_i<L, the unary base and original minimum imply M(T_i)/s_i!≥1/3 (all s_i≥1); dividing by (s_i+1)...(s_i+ell_i) gives coefficient at least [3(L+R)]^(−ell_i). All remaining increments for selected branches have ratio ≥1, and every unselected branch's complete gain including M(T_i)/s_i! is ≥1 by §2. Multiplying proves the stated inequality. The argument includes unary T as a single branch; with one coordinate all multinomial steps have ratio 1.

When S+R>C_R, this lower bound exceeds (S+R−1)!, an upper bound for every tree with D≤R−1 because its poset has at most S+R−1 elements. Since C_R is increasing in positive R, S≥max(10,C_(K+1)) separates all the layers through K from each other and from larger excess.

To classify a fixed layer d, each nontrivial child U_i has d_i≥s_i−1≥1. Hence their total sizes satisfy sum_nontrivial s_i≤2d. There are finitely many multisets of rooted child trees with total internal depth sum d (each size at most d+1); each is realized for S≥2d by adding S−sum s_i singleton root children. By the exact disjoint-union formula,
M(T)=(S+d)! product_nontrivial [M(T_i)/(s_i+d_i)!].
The multiplier is a fixed positive rational determined by this finite multiset, and all such multisets can be enumerated by the independent rooted-tree generator with depth-sum filtering, then the maximal-cell recursion. Within a layer the rational multipliers order the counts and identify all equalities. There is at least one type for each d (d length-two legs), so any fixed number of first distinct ranks is reached in finitely many layers. The threshold is deliberately crude; §4 yields sharp first-five formulas at small orders instead of requiring this bound.

**Status:** B ACCEPT original minimum proof, A+B mathematical verification of that clause, one independent ACCEPT of Agent53's second/third companion. New depth-excess theorem and effective spectrum stratification are author-level contributions pending independent review; source Q8.3 maximum remains open. No increase to verified original count.
