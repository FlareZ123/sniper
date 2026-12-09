# Neutral multiband guard normality and uniform arbitrary-excursion padding at length five

Agent24, 2026-12-06, issue #4057. Author-level analytic partial result; independent review pending. This extends [uniform single-band padding](length-five-uniform-padding-agent24.md) and A41's [zero-self-repeat result](length-five-charge-cuts-agent41.md) to arbitrary neutral periodic guard words with possibly nonzero individual charges, and then to sufficiently many arbitrary nonneutral closed guard excursions. It is not a literal length-five compiler and not an additional complete original solution.

## 1. Setting and results

Use the three rank categories cut out by the two fixed endpoints, finite disjoint left/right fine-band sets U,V, arbitrary real phases A,B,R,S modulo one, and nonnegative residues

    C(u,u';v)=[A(u,v)-B(u',v)],
    D(u;v,v')=[R(u,v)-S(u,v')],
    lambda=[A-B]=[S-R].

Here brackets denote fractional parts in [0,1). The phases depend only on the two categories and, in a shared category, the sign u<v. Set E(L,R) equal to the sum of C+D over pairs of directed path edges, counting the two tails as singleton letters. Left paths L_i(x_i) go from g_i to g_(i+1), right paths R_j(y_j) from h_j to h_(j+1); indices cyclic, finite independent nonempty label alphabets X_i,Y_j. As in the preceding papers,

    E(L_i,R_j) = alpha_ij(y_j)+beta_ij(x_i) (mod 1),
    alpha_ij(y)=sum_(v in right tails) (B(g_i,v)-B(g_(i+1),v)),
    beta_ij(x)=sum_(u in left tails) (S(u,h_j)-S(u,h_(j+1))).

The two charge contributions cancel modulo one. Consequently K=sum_ij E(L_i,R_j) is always integer-valued. Integer parts of the original nonnegative coefficients can be separately retained and need not be rounded.

A guard excursion is a nonempty finite closed path based at the indicated guard band, not necessarily a self-loop. The **neutral periodic-guard hypothesis** is that one such excursion Gamma_i at each g_i and Delta_j at each h_j has zero E cost against every opposite label path and every opposite guard excursion. All terms are nonnegative, so this is a termwise zero condition. The used bands/edges include these excursions and all label paths. There is no assumption lambda(g_i,v)=0 or lambda(u,h_j)=0.

**Theorem A.** Under this neutral periodic-guard hypothesis, K has nonnegative integer pair tables on exactly the original independent labels. This holds for arbitrary real residues, arbitrary interleaving, arbitrary finite paths and excursions, and any number of zones and labels.

**Theorem B.** Put I=#left zones, J=#right zones, M=sum_ij |X_i||Y_j|, B0=M^2 M!, T=max(I,J)(1+5B0), and N=(IJ+T) max(sum_i|X_i|,sum_j|Y_j|)+IJ+1. If at every guard we insert at least N nonempty closed excursions, arbitrarily chosen and not necessarily repetitions of the same word, the resulting cyclic pair kernel has nonnegative integer pair tables. No charge or guard-cost hypothesis is needed. The bound is uniform in all paths, ranks, real phase data and excursion lengths. Label-independent padding is essential.

In particular this excludes arbitrary repeated multiband periods, even if the periods and their lengths vary with a proposed output length while the zone/label counts remain fixed. It does not exclude long nonperiodic guard intervals with no sufficiently numerous closed band excursions, growing zone/label counts, or noncyclic mechanisms. It does not prove that the original length-five statistic has a finite positive integral vincular expression.

## 2. Transport and the small effective-state lemma

Let G,H consist of ALL bands occurring as tails of the chosen left/right neutral excursions (including every endpoint guard). Neutrality gives

* A(u,v)=B(u',v) modulo one for every guard edge u->u' and every used v;
* R(u,v)=S(u,v') for every right guard edge v->v' and every used u;
* C(u,u';h)=0 on every used left edge for h in H, and D(g,v,v')=0 on every used right edge for g in G.

In the first two statements the endpoint of any opposite path is also a tail of its guard excursion. Each used band lies on a closed walk in the union of used edges: a label path is closed by choosing arbitrary other zones, and attached guard excursions are closed. The union on each side is strongly connected on its used bands, by cyclic concatenation.

Write B_g=(B(g,v))_(v in V) and A_g similarly, as vectors in (R/Z)^V. Form the left neutral phase graph with an arrow B_g -> A_g for every g in G. Each arrow lies in a directed strongly connected component (SCC), because the guard excursion through g is a closed sequence of matching vectors. Dually right arrows are S_h -> R_h in (R/Z)^U. Call a guard charged if its arrow is nonloop, or equivalently its lambda row/column is not identically zero. A charged component contains a nonloop arrow. Charge-zero guards correspond to loops.

If two guards belong to the same SCC, there is a neutral path of guard bands from one to the other: traverse the first guard arrow, any connecting path of arrows to the second guard's tail vector, and stop at that guard band. The adjacent band equality A_g=B_next makes C zero against every opposite used band; the D cost is zero because all tails are guards. Similarly right transport is neutral. It is valid to replace every zone endpoint in a component by a fixed representative, prepending/appending neutral paths as necessary. This changes neither E nor any summand of E; simultaneous transports on both sides are also neutral. Thus charge-zero loops may be identified with charged components when their phase vector lies there, and guards with identical phase vectors can always be identified.

More generally, suppose that a nonnegative pair table system has boundary residues of the displayed form, with effective boundary phase vectors (possibly not literal guard vectors) on the two sides. If each side has at most two effective phase vectors, it is normal; if one side has just one effective vector, the other side is unrestricted. Here is a proof. Regard the cyclic list of zone endpoint types as a balanced directed multigraph and partition its edges into simple directed cycles. Partition the pair cells by products of a left cycle and a right cycle. The sum in each block is integral by separate boundary telescoping. If either cycle is a loop, one of the two boundary differences vanishes identically; floor each table and restore the sum of fractional parts as a nonnegative integer unary on the other label. If neither is a loop, the small-state hypothesis gives two opposite-directed edges on each side. Index them 0,1. Choose real lifts a_j(y_j) of alpha_0j, so alpha_1j=-a_j modulo one, and b_i(x_i) of beta_i0, so beta_i1=-b_i. The signed integer tables P satisfy

    E00=P00+a0+b0,  E01=P01+a1-b0,
    E10=P10-a0+b1,  E11=P11-a1-b1.

Each equality defines P by subtracting the indicated lifts, so P is integral. Write the added terms as differences of node potentials around the four-cycle, with potentials b0,-a0,-b1,a1. Replace each potential by its ordinary floor. If p is integral and p+s-t>=0, then floor(t)<=p+floor(s); hence all four resulting tables are nonnegative integers. Their sum is unchanged by telescoping. This proves the lemma with no restriction on alphabet sizes, real phases or number of repeated types.

## 3. Classification of neutral components

All phase equalities in this section are modulo one. A category on a given side is a Z category if it contains a charge-zero guard, and a P category if it contains a charged guard. Categories without guards need not be classified.

**3.1. Threshold rigidity.** If the row category c has some nonzero charge on a used cross type, every guard in c has A_g,B_g constant separately on each opposite category. Only the diagonal category V_c needs proof. If B_g is nonconstant there, its predecessor in a neutral excursion must have category c, because off-diagonal profiles are constant. The equality A_predecessor=B_g between two genuinely nonconstant two-valued threshold functions of the same ordered set forces equality of both signed table values. Indeed choose v0<=g<v1 giving two different values. The predecessor must lie between v0 and v1; otherwise its two values coincide. Thus the two signed A and B values agree in order, and the off-diagonal A/B values agree by the same vector equality. This makes the entire row category charge-free, a contradiction. A nonconstant A_g is handled using the successor. This argument also applies with sides exchanged. It follows that in a P category there are at most two distinct guard phase arrows. If there are two, their guards are the two opposite extrema relative to every used opposite band of that category: a guard realizing both comparison signs would force both signed A and B values equal and then all arrows would coincide.

**3.2. Z and P are disjoint.** If a charge-zero guard is in c, all off-diagonal charges from c vanish and at least one realized diagonal sign has zero charge. Suppose a charged guard is also in c. By 3.1 its A/B values on V_c are constant and their difference is nonzero. Hence it realizes only the other sign, so it is extreme relative to V_c. For this fixed guard g, consider the phases S(g,v)->R(g,v) as v traverses an arbitrary closed walk in the right used graph. All arrows are loops outside c; inside c the extreme rank makes the phase arrow identical for every v, and nonloop. By guard neutrality, these arrows concatenate, because D(g,v,v')=0 on all used right edges. But a directed graph consisting only of loops and copies of a single nonloop arrow cannot contain a closed walk through that arrow. Every used v lies on a closed walk, a contradiction. The same proof holds on the right. Thus a Z category has only charge-zero guards.

**3.3. Every charged SCC uses at least two P categories.** If all its nonloop arrows were in c, a closed walk through one would, after omitting loops, use only arrows of c. All off-diagonal A/B coordinates would agree, since consecutive such arrows match. A nonloop arrow of c would therefore differ only on V_c. There must be at least two distinct nonloop arrows in the walk; by 3.1 these are opposite extrema. For either such guard, the fixed-guard argument of 3.2 (off-diagonal loops and a single nonloop diagonal arrow on the opposite side) is impossible. Thus at least two P categories occur.

**3.4. At most two P categories implies at most one charged SCC.** Each category has at most two distinct nonloop arrows by 3.1. If there were two charged SCCs using just categories a,b, each must contain one arrow of each category by 3.3, using all four arrows. Each SCC must then be a two-cycle of the two opposite arrows. But the arrow of b has A/B coordinates constant on V_a and independent of its own rank. Consequently the two arrows of a in these SCCs must both have exactly the inverse of that same off-diagonal pair of values on V_a. Their off-diagonal coordinates are already identical, so the two arrows of a coincide, contradicting distinct SCCs. In general with three P categories there are at most three charged SCCs, each using at least two of the at most six distinct arrows.

## 4. Proof of Theorem A

We treat all possible Z-category configurations, allowing the two sides to be exchanged.

### 4.1. No Z categories on either side

Every guard belongs to a charged SCC. If there are at most two charged SCCs on each side, transport to representatives and use Section 2. Otherwise one side has three charged SCCs. By 3.3 and the six-arrow bound, all three categories on that side have two distinct arrows and hence both extreme guard ranks relative to the opposite bands. Every opposite guard in each category sees both comparison signs against these extreme guards. Since it is charged, 3.1 forces its diagonal A/B (or S/R on the right) values to agree on the two signs. There is now at most one distinct charged arrow per opposite category, hence at most one charged SCC. Again Section 2 applies.

### 4.2. At least one Z category on each side, or two Z categories on one side

The existence of a zero-charge guard in c makes every off-diagonal charge in its row (respectively column) zero and leaves at most one charged diagonal sign. Thus that row/column can be assigned a circle cut avoiding its only possible charged arc, exactly as in Section 3 of the [interleaved cut proof](length-five-interleaved-cut-rounding-agent24.md). This removes the row/column from the remaining simultaneous-wrap constraints; it does not require that opposite crossed costs vanish. If at least two such rows or columns are available, the remaining constraint graph is a star with at most one doubled edge. If there is a Z row and a Z column of distinct categories, the remaining graph is a 2-by-2 square with at most one doubled edge. Both admit cuts by the proper-arc/complementary-length argument of that proof. These cuts round every nonnegative pair table, independently of any periodic guards.

The remaining subcase here is that both sides have exactly the same singleton Z category c. All off-diagonal charges involving c vanish. Split the costs into two nonnegative groups: the C contributions whose right tails are in c together with the D contributions whose left tails are in c; and all remaining contributions. In each group the charge cancellation still holds modulo one, since the cross terms between c and its complement have charge zero. Boundary residues are restricted to the indicated tail sets. The first group admits local circle-cut rounding: only one diagonal sign can be charged, so choose a row cut avoiding its sole charged arc; all other tail charge differences are zero. The same telescoping proof applies when one of the two summands is absent at an uncharged cross cell.

For the other group, each side has at most two P categories, hence at most one charged SCC by 3.4. Transport its guards to one representative. The B profiles of all charge-zero guards in c, restricted to opposite tails outside c, are identical by off-diagonal dependence; the dual S profiles are also identical. Thus each side has at most two effective boundary vectors for this group, and Section 2 rounds it. Both groups together prove this subcase.

### 4.3. Exactly one Z category on just one side

Assume the left Z category is c, the right side has no Z categories, and write a,b for the other categories. The left has at most one charged SCC. If the right has at most one charged SCC, Section 2 gives the result even with arbitrarily many left zero-guard profiles.

If the right has three charged SCCs, all its categories have two distinct guard arrows and hence both extrema. For any used left category d, there exists a used edge leaving d for another category and one entering d (all categories are present, since two distinct right guard profiles of each category require opposite bands there). Against the two right extrema in category d, the leaving edge equates both signed A values to one off-diagonal B value, and the entering edge equates both signed B values to one off-diagonal A value. Thus A,B are category-only on the entire used product. Every used left edge is C-zero against all V: it is C-zero against the right guards, and these meet each right category. If there are no left charged guards, the single Z category gives one B vector. If there is a left charged SCC, it uses both a,b by 3.3, so every left category has a guard. Replace each band on any used left path by a guard of that category. All the C equalities persist by category-only dependence and every new tail has D-zero. Since the used graph was strongly connected, all these guard categories are now in one neutral SCC. The left then has one effective vector after transport, and Section 2 applies.

It remains that the right has exactly two charged SCCs. These use all three categories by 3.4, and at least one category is shared by the two SCCs. If c is shared, it has both right extrema. There are used left bands in another category (otherwise right guards of other categories would have charge zero by the left Z property). The same leaving/entering-edge argument forces both signed A/B values in c to coincide. Hence all left zero guards have one B vector, and at most one charged representative gives two types. Section 2 applies.

Suppose a shared category is a, distinct from c. Choose the two right representatives in a, one in each SCC, which are opposite extrema. Transport all right paths accordingly. If all left zero guards already have identical B vectors, Section 2 applies. Otherwise there is a right band in c at which two zero guard B values differ. Such guards realize both diagonal signs, with charge zero in both; together with the off-diagonal Z property this gives lambda(u,v)=0 for the ENTIRE left category c, not only its guards.

Fix an original right guard h_c in category c. It is charged. On the left at this fixed column, all c transitions B(u,h_c)->A(u,h_c) are loops. All a transitions are the same, all b transitions are the same, by off-diagonal dependence. The used left edges match these phases since their C cost against h_c is zero. Every used band lies on a closed walk, so a charged transition must have a return. With at most two distinct possible nonloop arrows, both a and b must occur and their arrows must be opposite nonloops. In particular every left category is present. Against the two extreme right guards in a, leaving/entering edges force both diagonal A/B values of a to be equal, as before. Hence the FULL vectors A(u,H),B(u,H), restricted to the set H of original right guard bands, are independent of rank for u in a.

In any used closed left walk, erase c transitions, which are loops in this projected phase graph since their full lambda row is zero. The remaining a,b transitions alternate by their projection at h_c. Since all a transitions are the same FULL projected arrow, each b transition must be its inverse: it follows and precedes an a transition after deletion of the loops. This applies to every b band because it lies in a closed walk. Strong connectivity now implies that every projected B(u,H) belongs to the two endpoints of the a arrow, since c loops cannot connect different vectors. This proves a two-state projection for all used left bands, although their full B vectors need not agree.

If the left has a charged component, it uses a,b and we choose its representative in a, transporting accordingly. All left endpoint guards are now in c or a. For any such endpoint guard g, its B(g,v) for v in category a is determined by B(g,h_a) at an extreme right guard in a (diagonal a is category-only; c is off-diagonal). For v in category b it is determined by B(g,h_b) at any original right guard in b (both g categories are off-diagonal). Thus outside c the endpoint B vector is determined by its projected state. Inside c we must remove the remaining rank dependence, as follows.

For each pair table E_ij, remove just its nonnegative horizontal summand F_ij comprising the C contributions whose right tails v are in c. For each such tail v,

    sum_(left edges) C(u,u';v)
      = sum_(left tails) lambda(u,v) + B(g_i,v)-B(g_(i+1),v)  (mod 1).

The charge sum here equals the charge sum against h_c: for u in c both vanish, for u in a or b both are identical off-diagonal values. Against h_c every used left edge has C=0, including the transported edges. Therefore

    sum_(left tails) lambda(u,v) = B(g_(i+1),h_c)-B(g_i,h_c)  (mod 1).

It follows that the fractional part of F_ij depends only on the right label y_j, not on x_i. Its fractional parts sum to an integer over i for each j,y_j, by endpoint telescoping. Floor each F_ij and restore those sums as nonnegative integer unaries. This gives a positive integral representation of the removed sum.

The remaining nonnegative tables E_ij-F_ij have precisely the original boundary residues with B(g,v) replaced by Btilde(g,v)=B(g,h_c) on v in c, and unchanged on v outside c. Their beta residues are unchanged. By the preceding two-state projection and the endpoint-category choices, Btilde takes at most two effective vectors on the left endpoints. The right endpoints are the two component representatives. Section 2 therefore rounds the remainder. This completes the last subcase and the proof of Theorem A.

## 5. Proof of Theorem B: heterogeneous padding and a low-cost core

Let the inserted left closed excursions be gamma, the inserted right ones delta, based at their respective guard endpoints. For a closed left excursion gamma, its added interaction against the original right paths is

    U^gamma(y)=sum_j E(gamma,R_j(y_j)).

This is nonnegative and integer-valued: the first endpoint difference vanishes and the second telescopes over the right zones. Furthermore each summand has fractional part independent of the right label, by the boundary residue identity. Similarly each V^delta(x)=sum_i E(L_i(x_i),delta) is nonnegative integer-valued with label-independent fractional parts termwise. E(gamma,delta) is a nonnegative integer because both paths close. The exact padded sum is

    Kpad = K0 + U(y)+V(x)+W,
    U=sum_gamma U^gamma, V=sum_delta V^delta, W=sum_gamma,delta E(gamma,delta).

By the separable fractional residues, subtract the minimum over each label from its total unary summand. This gives U=cU+sum_j u_j(y_j), V=cV+sum_i v_i(x_i), with nonnegative integer unaries of minimum zero and nonnegative integer constants cU,cV.

Use the signed integral representation P of K0 with all entries >=-1 from Section 2 of the [uniform self-loop theorem](length-five-uniform-padding-agent24.md). If cU+cV+W>=IJ, adding 1 to each pair table consumes IJ constant units and resolves every negative entry; retain remaining unaries/constant. Otherwise cU+cV+W<IJ. Define nonempty core alphabets by u_j<T and v_i<T. For each core right label choose a full core assignment containing it, with all other labels minimizing their unaries. At such assignment U(y)<IJ+T. Since every U^gamma(y) is a nonnegative integer, fewer than IJ+T left excursions have positive U^gamma at this assignment. Mark them. There are at most sum_j |Y_j| selected assignments, covering every core label. Any unmarked left excursion has zero E against every core right path, by nonnegativity term by term. Also mark every left excursion having positive E(gamma,delta) for some right excursion; at most W<IJ such excursions exist since W sums nonnegative integers. Symmetrically mark right excursions with positive cost against any core left path or any left excursion. On either side the total number marked is less than N, as defined in Section 1. Thus there remains an unmarked nonempty closed excursion at every guard. These chosen excursions satisfy exactly the neutral periodic-guard hypothesis on the core, including their mutual interactions.

Theorem A gives positive integral tables for K0 restricted to the core. The uniform bounded conformal repair and balanced gauge extension from the [uniform self-loop theorem](length-five-uniform-padding-agent24.md), Sections 3-4, now apply verbatim: for the core assignment-incidence matrix with at most M columns, there is a correction to P of coordinate magnitudes at most B0=M^2 M!, extending to a balanced gauge on all labels of magnitudes at most 5B0. The resulting signed integer representation of K0 is nonnegative on core pairs and all its entries are >=-(1+5B0). Every remaining negative cell has a noncore endpoint. Such a label has integer unary subsidy at least T=max(I,J)(1+5B0), sufficient to distribute 1+5B0 to each incident table, leaving any excess nonnegative. Restore the unused constant cU+cV+W. This proves Theorem B.

The argument permits different excursions and different numbers at each endpoint, not just repetition. Inserting a closed excursion at any internal point of a label-independent guard interval can be counted here if the cyclic endpoint of the zone is chosen there; the theorem specifically requires at least N excursions at each chosen endpoint. It does not assert a threshold merely in the number of guard letters.

## 6. Exact evidence and scope

[Lean support](../sims/PeriodicGuardsAgent24.lean) kernel PASS on Lean 4.36.0-rc2: integer-unit floor difference and four-cycle rounding/cancellation, threshold alignment, single-nonloop closed-walk impossibility, two-state walk closure, horizontal projected-charge split, and exact Boolean contradiction to the local edge-cut approach. Only standard axioms propext, Quot.sound, Classical.choice; no sorryAx. The complete arbitrary-real classification and heterogeneous padding theorem are analytic; they are not claimed fully formalized.

[Exact diagnostic](../sims/periodic_guard_round_agent24.py) gives two neutral periodic fixtures for which even edge-dependent cuts cannot satisfy all zero-charged-cell nonnegativity clauses. The first, B=1058,S=3421,lambda=3883 in the bit encoding used by the script, has two neutral left components with charged guard transitions. The second is an explicit construction of the genuinely asymmetric final subcase: three distinct zero-charge left guard profiles in category c and two charged right components with a shared extreme category a. The four right S-state pairs on the charged a,b rows are all four binary pairs. For the left a->b and b->a edges, a right neutral edge with both S bits opposite the proposed two left cuts forces its own cut to equal both 0 and 1, so cuts fail. Yet the projected horizontal split collapses the three left guard profiles and the pair-table compiler succeeds. Script PASS 4,000 pair cells, 32,000 full assignments across 50 deterministic random path fixtures; 252 and 88 unsatisfiable cut clauses, respectively. These diagnostics are corroboration, not a premise of either theorem. In particular infeasible cuts are NOT evidence of a pair-table hole.

The earlier local cut conjecture for all periodic guards is false, but the periodic obstruction route itself is excluded by a different compiler. The sharp input bound remains {5,6}; new routes must go beyond the fixed-label cyclic closed-excursion extraction, or establish a literal positive length-five compiler including lower-degree boundary terms. Independent review requested; no new original count.
