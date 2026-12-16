# M3 at degree five: exclusion of the small two-singleton products

Agent 44, 2026-12-14, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic subclass theorem, dependent on the existing graph/Fourier proof chain; independent reconstruction and priority pending. No new solved-original count.

## Result

In the rational-first, primitive-absent, no-equitable-CRT-grid, odd cyclic two-layer setting with five distinct primary primes and full degree d=5, a primitive mixed M3 block admits no minimum three-factor first-unit-mask cover with two singleton private sets. This note treats the previously remaining products pq=15 and 21; combine with [the large-product theorem](shared-private-m3-agent44.md) and [A14](two-singleton-private-box-agent14.md). Exponents are arbitrary. Together with A17's three-singleton theorem, every minimum three-cover must have the disjoint private-size pattern (1,2,2). There are no finite graph searches or numerical exponent cutoffs.

## 1. Common notation and inputs

Use the graph and Fourier lemmas cited in [the large-product theorem](shared-private-m3-agent44.md), particularly [A17's high-coatom transport](mixed-coatom-transport-agent17.md), [A17's singleton noncoarsening](terminal-mixed-agent17.md), [A30's early-separated-axis dichotomy](early-separated-primary-agent30.md), [full-power separated-root matching](primitive-principal-arithmetic-agent30.md) and [multi-unit signed digits](multiple-unit-anchors-agent39.md). These are explicit author-level dependencies.

The labels E,A,B,C,D denote the five distinct integral eigenvalues of grades 1,2,3,4,5. Write X=A-C, Y=B-C, Z=D-B. Choose mixed M1 factors P,Q,R with private sets {p},{q},S, respectively. Either S has size three (all masks disjoint), or S has size two and the fifth coordinate t is nonprivate, belonging to at least two masks. The entire S-private slab has all coordinates outside S unit. Its upper box has free ranks j_v>=max(rank_v P,rank_v Q) for v in S. It contains AB at its bottom and BC at its top. Both singleton coatom slabs L_p,L_q contain AB and BC. On these two slabs and the entire S-private slab the possible unordered label pairs are AB,BB,BC,CC,CD, by completing to primitive and multiplying back with the omitted mixed first factor. Along each primary fiber the unordered residue pair is invariant. Thus p,q divide X.

The high-coatom transport argument holds for either size of S: use two copies of R to attain all its free ranks, and the other singleton owner to fill the non-omitted singleton; then the omitted singleton owner does not disturb the attained free ranks in the upper box. For the shared coordinate t, at least one of the retained factors has a unit. Consequently occurrence of CC on the upper box or either singleton coatom implies B=C mod both p and q; occurrence of CD there implies D=B mod both. These conclusions do not require pq>32.

Call a singleton separated if B and C differ mod it. At an unseparated singleton q, A=B=C mod q. If E is distinct from this class, the early-separated-axis dichotomy either gives first-support saturation along q or requires E=C mod q. The first is impossible at a singleton private prime (lift another selected first factor and omit the singleton owner), the second contradicts distinctness. Thus E also lies in the class. The nonprincipal residue partition is not indiscrete, so D is isolated. If both singleton primes were unseparated their partitions would coincide, contradicting singleton-private noncoarsening (no other primary partition coarsens that of a singleton private prime). At least one is separated. In particular CC is absent on the upper box and both singleton coatoms.

We repeatedly use the trace recurrence at primary u, with descending frequency rank indexed by i=0,...,e_u:

    T_i-T_(i-1) = u^i(a_i-a_(i+1)), |a_i|<=16, a_(e_u+1)=0.       (1)

Here a_i are integral radial partial spatial trace coefficients with four unit anchors. If the full coatom trace is constant mod an alien Q coprime to u, all nonzero spatial coefficients are divisible by Q. More generally with m unit anchors the partial spatial coefficients are integral and bounded by 2^m; a full slab constant modulo Q coprime to all its free primes has all nonzero spatial coefficients divisible by Q. For clarity, inverse Fourier across the free group gives Q-divisibility in its integer ring after multiplying by the free group order; that order is prime to Q. The coefficients are rational integers by unit invariance and integrality. Their bound follows by averaging primitive characters on every anchor (two ternary averages per anchor with alternating signs). All divisibility of individual digits below is on full slabs, not merely truncated boxes.

If a coatom has just two states with distinct traces, its last nonzero transition at i=b has signed jump equal to u^b a_b, since all subsequent differences vanish and a_(e+1)=0. In particular the prime-to-u part of the jump magnitude is <=16. With separated residues the full-power characteristic congruence also matches each root within its residue channel modulo u^i at step i.

## 2. Exactly one separated singleton

Let p be separated and q unseparated. Since q isolates D, CD is absent on the upper box and singleton coatoms, by high transport. L_p contains only AB and BC (BB has the wrong p residue pair). Its last jump gives

    X = q p^h m, 0<|q m|<=16, p does not divide m, h>=1.

If every v in S fails to divide X, a path through the upper box from BC at the top to AB at the bottom is impossible. First change the coordinates at which A=B mod v. Along each, BC is isolated in the alphabet AB,BB,BC since B differs from C; thus the state remains BC. Then change all remaining coordinates, along each of which AB is isolated since A differs from B and C. AB cannot be entered. Hence some r in S divides X. The bound forces q,r to be 3,5 in either order and X=+/-15 p^h. For pq=15 this is impossible because r differs from p,q. For pq=21 the sole possibility is p=7,q=3,r=5. Every other free prime v in S differs from 3,5,7 and fails to divide X.

We need grade 5 absent on L_q and L_r. This holds on the whole p-unit slab when S has size three, and on the p,t-unit slab when S has size two. Given a target there, the three factors R,R,P can attain its coordinates except q: two R units at each v in S can realize any rank after subtracting the P coordinate, P fills p, and at shared t either the two R units or the P unit suffice. All three are nonunit at q. The resulting block has full grade <=4 (upgrade one of the factors). Its q-residue pair avoids isolated D, hence so does the target's. This proves the required absence even with nonzero nonunit ranks and incomplete complementary masks.

### 2.1. The exceptional free prime must merge B and C

Suppose r does not divide Y. Then AB and BC have the same r-key, BB has a distinct r-key. Among the other free coordinates, first change those merging A=B; BC remains BC. Change r next, and then all other coordinates (AB isolated on them). Because the path ends AB, the r-step must have changed BC to AB. This produces two cells differing only at r with states BC and AB.

This pair of states can be transported intact along any other free prime v. At least one of BC and AB is isolated along v (otherwise v merges A=B=C, contradicting v not dividing X). Its endpoint stays fixed; r-key matching excludes BB at the other endpoint, and the distinct v-keys of AB and BC exclude interchange. Therefore fill all other free coordinates to units, preserving the AB endpoint. Now L_r contains AB. But A=C and B differs from C mod r, and D is absent on the entire L_r; its alphabet is just AB,BC. Its last jump would give the prime-to-5 part of |X| equal to 3*7^h<=16, impossible. Thus r divides Y.

### 2.2. The signed 3/5 tails contradict each other

Put x=X/15=+/-7^h, y=Y/15. On L_q=L_3, the only states are AB,BB,BC. BB must occur: otherwise the trace would be constant modulo 35, an alien modulus >16, hence actually constant by the digit bound. All trace offsets from B+C are 15 times 0,x,y, so the nonzero spatial digits are divisible by the alien 5. Normalize offsets t_i=(T_i-B-C)/15. Then

    t_i-t_(i-1)=3^(i-1)(b_i-b_(i+1)), |b_i|<=3, b_(e+1)=0.

All lower t_i have a common residue mod 3; x occurs, is nonzero modulo 3, and |x|>=7. Thus no lower t_i is zero and the first one cannot be x (first jump <=6), so it is y, with |y|<=6. Both occur; the last transition gives

    x-y = +/-3^(i-1)b_i, i>=2, 0<|b_i|<=3.                    (2)

In particular no prime >=5 divides x-y. Each free v other than r thus divides neither X nor X-Y. AB is isolated along those v in the upper box; fill all to units from the AB corner. This attains AB on L_r inside the upper interval.

On the entire L_5 only AB,BB,BC,CC are possible (grade 5 absent). The nonzero spatial digits are divisible by 3. The normalized offsets are x,y,0,-y, and recurrence

    t_i-t_(i-1)=5^(i-1)(c_i-c_(i+1)), |c_i|<=5, c_(e+1)=0.

Every lower offset is congruent to x mod 5, so BC and BB are excluded by (2). The first lower rank lies in the upper interval and excludes CC, hence t_1=x. Its magnitude <=10 forces h=1. Negate all offsets and digits if necessary so x=7. From |y|<=6 and y=1 mod 3, y is -5,-2,1,4. The value -5 is excluded by (2): 12 has 3-adic order one but quotient 4. Thus y is -2,1,4. If CC ever occurs, -y=7 mod 5 forces y=-2.

If all lower states are AB, the first digit c_1=7 violates its bound. Otherwise y=-2 and all lower offsets are 7 or 2, starting 7. A change of magnitude 5 at i>=2 can occur only at i=2 by the recurrence. So the tail is constantly 2 thereafter, giving c_2=-1 and c_1=6, again impossible. This closes the one-separated small-product case.

## 3. Both singleton primes separated: no third divisor of X

Take p=3 and q=5 or 7. On L_3 the allowed states are AB,BC,CD, and if CD occurs then 3q divides Z. Divide the trace offsets by q; put x=X/q, z=Z/q (when CD occurs), m_i=a_i/q, and M=floor(16/q). The recurrence becomes

    t_i-t_(i-1)=3^i(m_i-m_(i+1)), |m_i|<=M, m_(e+1)=0.

Suppose a third distinct odd primary divides X. Write h=v_3(x), F=|x|/3^h. Then F>=7 if q=5, F>=5 if q=7, so 3F>2M(1+1/3) and F>M.

Let b be the first AB rank index. The separated root channels imply 3^b|x. If the predecessor is BC, |x|/3^b<=2M, forcing b=h. If the predecessor is CD, let a<b be the last earlier BC-to-CD transition. Full-power matching gives 3^b|z as well. The jumps at a,b give |z|/3^a<=2M and |x-z|/3^b<=2M, whence |x|/3^b<=2M(1+1/3), again forcing b=h. In either case no subsequent departure from AB is possible because it would require 3^(b+1)|x. The final digits after b vanish.

In the BC predecessor case m_b=x/3^b, giving F<=M, contradiction. In the CD predecessor case m_b=(x-z)/3^b and m_a=m_b+z/3^a (all intervening states CD), so

    x/3^b = (1-3^(a-b))m_b+3^(a-b)m_a.

The convex combination again has magnitude <=M. Contradiction. Thus no primary in S divides X.

## 4. Exact four-state residue rectangle

In the upper box the only possible states are AB,BB,BC,CD. Along every free coordinate AB and BC have distinct keys (A differs from C). Choose AB and BC cells of minimum Hamming distance, which is at least two. If the distance is two, their two crossed cells must be BB and CD in some order: each crossed key differs from that of both original cells, and the crossed keys differ from each other.

If the distance is three, use the eight corners of their binary subcube. The other six corners can only be BB or CD by minimality. At each coordinate the neighbors of opposite endpoints must be different (otherwise AB and BC have equal keys along that coordinate). Consequently every coordinate is one of the following two exact residue types on the four states:

* U: A=B=D differs from C, classes {AB,BB} and {BC,CD}.
* V: B=C and A=D differ, classes {AB,CD} and {BB,BC}.

Both types must occur, since a common key partition across all coordinates would prevent the endpoint key from changing anywhere. One type repeats; if two U directions and one V, hold one U coordinate at the AB endpoint rank and the other at the BC endpoint rank. The two remaining V-direction cells have U-key respectively that of AB and BC (U-key invariant along either U direction), and share V-key. Therefore one is AB or BC. This contradicts minimal distance three. The case of two V directions is identical with the keys interchanged. A finite kernel check of this cube statement is included in the companion but the argument is analytic.

Hence in both sizes of S there are two coordinates u,v of types U,V respectively, obtained from a distance-two crossed rectangle. CD occurs, so pq|Z.

If S has a third free coordinate w, consider its residues. If B differs from C mod w, then the w-fiber through primitive BC permits only BC and CD (A differs from C); subsequent variation in u also permits only BC,CD. This statement is on the full u,w slab with all other coordinates unit. Its traces are congruent mod pq>=15, exceeding the three-anchor digit bound 8. Therefore the trace is constant on that slab, forcing BC everywhere. Now vary v from unit within the upper box: V-key permits only BC and BB there (CC is absent), contradicting the AB bottom. Thus w merges B=C. If w does not merge D=A, AB is isolated along w in the upper box. Fill w to unit at the AB bottom and hold it unit, leaving a two-dimensional slab containing AB and primitive BC. Otherwise w is also type V.

We now have either a full two-free-primary slab u,v (all other coordinates unit), or a full three-free-primary slab u,v,w with both v,w type V. Each has AB and BC. The U-key of a state is independent of u, and its V-key independent of v (and w if present). The two V-key classes both occur. CC, though possibly allowed by the elementary grade bound outside the upper box, has its own U-key and the V-key of BC. If CC occurred, varying u to a rank with the AB V-key would require a state sharing CC's U-key but with the other V-key, which does not exist. Thus CC is absent on the entire slab.

It follows that the full trace is exactly

    T - B - C = Z f(u) + Y g(v[,w]) + W f(u)g(v[,w]),
    W=X-Y-Z,                                                   (3)

where f and g are nonconstant binary functions, zero at simultaneous unit ranks. Indeed the four states for (f,g)=(0,0),(1,0),(0,1),(1,1) are BC,CD,BB,AB. The variables here refer to radial primary frequency ranks; (3) is a product formula on all frequencies in the slab, not just the upper box.

On the full L_u only BC,CD occur, both attained because f is nonconstant. The last jump implies the prime-to-u part of Z has magnitude <=16, while pq|Z. Product 21 is impossible. For product 15 we obtain Z=+/-15U with U=u^a, a>=1. Since u>=7, no earlier jump is possible: it would require a digit difference of magnitude at least 15u>32. Thus f has exactly one step, being the indicator of frequencies whose rank is <=e_u-a.

## 5. Final Fourier obstruction for pq=15

We have p=3, q=5, Z=+/-15U. Its 3-adic and 5-adic orders are both exactly one. CD cannot occur on L_3 or L_5: in the separated residue channel of B and D, any change of CD-presence at index i requires 3^i|Z or 5^i|Z, respectively. A CD appearance at the only possible index 1 would persist thereafter, making the required AB impossible. So both singleton coatoms contain only AB,BC. Last jumps bound both the 3-free and 5-free parts of X by 16. Since 15|X, this gives

    |X| in {15,30,45}.                                         (4)

Negate all offsets and Fourier digits if necessary to take Z=15U. The normalized inverse Fourier of f is 1/U on a spatial subgroup of order U and zero elsewhere. Let G denote the normalized inverse Fourier of g on its free group; G(0)>0. Write K=-W/U. At a nonzero x in the support of the inverse of f, and spatial y in the other free group, the partial trace digit from (3) is

    A(x,y) = 15*delta_(y=0) - K G(y),
    A(0,y) = (Y-K) G(y) for y!=0.

These are integral and bounded by M=8 in the two-free case and M=4 in the three-free case. In particular K G(0)>=15-M>0, so K>0. Rearranging W=-KU gives Y=X-15U+KU.

### 5.1. Two free primaries

On L_v with u unit only BC and BB occur, both attained since g is nonconstant. Let b be the last transition, d=Y/v^b a nonzero integer with |d|<=16. Let c be the first transition. The first jump gives |Y|/v^c<=32, so v^(b-c)<=32 and b-c<=1 because v>=7. Either g has just one transition at b, or two at b-1,b. In the second case b>=2, g is the band between the two low-rank subgroup indicators, and the recurrence gives the earlier spatial digit (v-1)d, so |d|<=2.

In either case, inverse g at a spatial element of order v^b is +/-1/v^b. Hence k=K/v^b is a positive integer by the digit integrality at (x,y). In the one-step case G(0)=1/v^b so k>=7. In the two-step case G(0)=(v-1)/v^b, so k>=1.

The rearranged equation gives d=Uk+(X-15U)/v^b. In the one-step case v^b>=7, so

    d >= 7U-(15U+45)/7 = (34U-45)/7 >16.

In the two-step case v^b>=49, so

    d >= U-(15U+45)/49 = (34U-45)/49 >2.

Both contradict the corresponding digit bound, for every U>=7.

### 5.2. Three free primaries

The other free primes v,w both have type V. Since g is binary and zero on simultaneous units,

    0<G(0)<=1/v+1/w-1/(vw).

As g is nonconstant, there exists nonzero spatial y with G(y)!=0. For that y, k_y=K G(y) is a nonzero integer of magnitude <=4; also l_y=(Y-K)G(y) is integral of magnitude <=4. Their ratio is

    R=l_y/k_y = U-1-(15U-X)/K.                                (5)

If U>=11, the distinct v,w are at least 7 and 11 in increasing order, so G(0)<=17/77 and K>=11*77/17>49. Equation (5) gives R>U-1-(15U+45)/49>4, impossible.

If U=7, then v,w are at least 11,13, G(0)<=23/143 and K>=11*143/23>68. Thus R>6-150/68>3. The nonzero integer k_y and bound |l_y|<=4 force |k_y|=1 and R=4. Hence Y=5K. Combining with Y=X-105+7K yields 2K=105-X and 2Y=5(105-X). Thus 5 divides Y, contrary to singleton separation at q=5.

This completes both small products and, with the previous large-product theorem and A17's three-singleton exclusion, the entire d=5 M3 two-singleton lane.

## Evidence and scope

[SmallPrivate44.lean](../sims/SmallPrivate44.lean), Git blob 133b24954e4164149aa776eb8756aabcbf277ad0, SHA256 c08a42d312a414dea0a06f3ac27093683e0b6cac094cc51736ea959d6791c7f7. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: eleven named declarations PASS using only standard axioms (propext, Quot.sound, Classical.choice; cube check and a numerical bound axiom-free). The companion checks the finite cube and final scalar inequalities. Graph-theoretic and Fourier bridges, the valuation arguments, and deduction of (3) are handwritten. No claim of full Lean formalization.

Remaining d5 M3 cover structure: every minimum three-cover has disjoint masks of sizes (1,2,2). In particular all first masks have size <=2: any mask of size three plus witnesses on its two missing coordinates gives a three-cover with two singleton privates (a two-cover is already impossible); larger masks would give a two-cover. For a selected (1,2,2) cover, no first mask can pair its singleton prime with any other coordinate, since replacing the singleton by that paired mask gives a shared-coordinate cover with two singleton privates. This applies to first projection on either sheet, by completing with the selected mixed witnesses. Higher d M3, M2 and C3 are not resolved here. Independent proof-chain reconstruction and scoped literature priority remain outstanding.
