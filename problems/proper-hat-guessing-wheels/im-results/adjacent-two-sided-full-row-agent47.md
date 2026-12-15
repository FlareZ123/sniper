# Adjacent exceptions: two one-sided rules force a nine-return deficit, ten for W7

Agent 47, 2026-12-15. **New author-level analytic necessary condition**, complementary to A89's adjacent one-sided row-regularity theorem. Applies to any separated eight-colour proper wheel pair with rim length m>=4, exactly two adjacent allowed exceptions, and at least one predecessor-only rule at EACH exceptional site (not necessarily the same hub world). No unrestricted W7 decision, no original-solution count increment.

## 1. Statement

Fix the two distinct hubs and six remaining labels D. Number the potentially exceptional sites 0,1; let the simultaneous-miss relation at the following ordinary site 2 be R, and the remaining ordinary return relation from site 2 to m-1 be T. All rows and columns of R have cardinality 3 by [A89's one-sided theorem](adjacent-one-sided-agent89.md#2-transfer-to-wheel-pair-separation). Write X_a={y:y R a}. Call a row a full if T(a)=D.

**Theorem.** At most THREE rows of T can be full, and at least NINE of its 36 ordered entries are missing. If the ordinary return has an even number of steps (at least two), as on W7, at least TWELVE entries are missing and at most TWO rows are full. For ANY return length, at least one row has size exactly three. No assumptions of bijectivity, common exception sets, or a homogeneous directional tail are needed. Sections 2–3 give the independent full-row argument; Sections 4–8 establish the stronger deficit and tight-row theorems.

The theorem also holds with the six-label set abstract, provided R is 3-regular, each return edge has an actual ordinary miss path, and the stated two local one-sided restrictions hold. It applies to an empty/singleton directional world paired with a double-exception world when the union is adjacent and each exceptional site is one-sided; in particular to the empty-versus-adjacent-double and adjacent-singleton-versus-singleton pairs of W7.

## 2. Proof

Let f(b) be the directional guess at site 0 on predecessor b, and g(x) the directional guess at site 1 on predecessor x. Each can be ineffective (outside the proper target set). For y in D define

    Z_y = {x in D minus {y} : for every b in D minus {x},
                             some site-0 guess on (b,y) hits x}.

Each Z_y has at most two labels. Indeed if it had >=3, choose b outside Z_y (possible because y is outside). Two guesses at the fixed view (b,y) cannot hit all Z_y.

For x in D put

    W_x = {y in D minus {x}: x not in Z_y and y != g(x)}.

Let F be the set of full return rows. For a in F, every y in W_x intersect X_a requires a hit by the other, potentially arbitrary site-1 rule on its view (x,a). To see this, x not in Z_y gives some b != x with both site-0 guesses missing x; y != x and y in X_a give proper edges x,y,a with both site-2 guesses missing a. Since T(a)=D, there is an all-miss proper ordinary tail from a to this b. Together these give a proper cyclic rim word, missed at every site except possibly site 1. Its directional guess g(x) misses y. Pair separation thus forces the other guess to hit y. The same view has only one guess, so

    |W_x intersect X_a| <= 1                    (a in F).       (1)

These constraints are valid even if both site-1 rules happen to be directional.

If |F|>=5, each y belongs to at least two X_a with a in F, since its row of R has size three. Summing (1) over a in F gives 2|W_x|<=|F|; for |F|=6 the sharper 3|W_x|<=6 holds. Therefore |W_x|<=2 for every x.

The identical conclusion follows when |F|=4 and the two omitted columns intersect in at most one label. Indeed each y has multiplicity m_y=|{a in F:y in X_a}| at least two, except at most one label in the omitted-column intersection, which has multiplicity one. If W_x had three elements, its total multiplicity would be at least 1+2+2=5, contradicting (1) summed over four full rows.

First show that |W_x|<=2 for all x is impossible. Set d(x)=|{y:x in Z_y}|. Then

    30 - sum_x |W_x| <= sum_y |Z_y| + 6 <= 18,

because the 30 proper ordered (x,y) choices lose at most the blocked incidences and one directional guess g(x) per x. The upper bound |W_x|<=2 forces equality everywhere: every |W_x|=2, every |Z_y|=2, and each g(x) removes an additional effective y not already blocked. In particular 5-d(x)-1=2, so every d(x)=2.

Now fix any b in D. Exactly four of the six Z_y do not contain b. For each of these four y, both distinct members x of Z_y must be hit by the two site-0 guesses on (b,y). Hence the directional guess f(b) belongs to all four of these sets. This contradicts d(f(b))=2 if f(b) belongs to D, and is impossible if f(b) is ineffective. The same argument includes y=b because equal observed neighbours are legal on a cycle of length >=4. Thus neither |F|>=5 nor the four-full case with omitted-column intersection at most one is possible.

## 3. Exclude the remaining four-full profiles by a common-star argument

The two-element sets Z_y all share a common label c. Indeed, any two such sets must intersect: choose b outside their union (at most four labels), and the directional guess f(b) must belong to both. A pairwise intersecting family of two-sets is a star or the three edges of a triangle: if two distinct sets are {c,u},{c,v}, any set not containing c must be {u,v}, and any further set intersecting all three is one of these three. A triangle is impossible: choose b outside its three labels, and f(b) would have to belong to all three edges. Therefore a common c exists (choose any c if there are no two-sets).

Enlarge the Z_y, if necessary, to Z'_y={c,v_y} for each y!=c, with v_y outside {c,y}, and Z'_c={v_c}, with v_c!=c. This always contains the original sets: any existing two-set already contains c, and any singleton can be extended in this way. Replace W_x by W'_x defined using Z'_y and the same g(x). The necessary inequalities (1) persist because W'_x is a subset of W_x. There is no claim that these enlarged sets are the exact blockers of the original strategy; only the relaxed inequalities are used.

We now have W'_c empty, and each other x has five candidate y values before deleting the six noncentral blocker incidences in the Z'_y and at most five directional hits. Consequently

    sum_{x!=c} |W'_x| >= 25 - 6 - 5 = 14.             (2)

Suppose exactly four rows are full. Let S be the intersection of the two omitted columns and t=|S|. For y in S the multiplicity across the four full columns is one; in their symmetric difference it is two; outside their union it is three. If t<=1 the preceding argument already excludes the profile. For t=2 or 3 the inequalities (1) imply |W'_x|<=3 (any four labels have total multiplicity at least 5). Moreover a set W'_x of size three must contain S when t=2, and must equal S when t=3: with only two weight-one labels, a weight sum at most four requires both and one weight-two label; with three weight-one labels all remaining labels have weight three.

By (2), at least four of the five noncentral rows must have size three. None of these rows can be indexed by a label in S, because W'_x excludes x. When t=3 there are only three labels outside S, a contradiction. When t=2 all four labels outside S must index size-three rows and c must belong to S. Write S={c,s}. The set Z'_s={c,v_s} necessarily has v_s outside S. Hence s cannot belong to W'_{v_s}. But every size-three row indexed outside S contains both elements of S. This final contradiction excludes four full rows. QED.

## 4. Quantitative local deficit: at most 27 return edges

This argument also proves the three-full-row bound without Sections 2–3. For each a write B=T(a), X=X_a, and define the *row-dependent* blocker sets

    Z_y = {x in D minus {y}: for every b in B minus {x},
                             some site-0 guess on (b,y) hits x},
             y in X.

Here |X|=3 and |B|>=3. For each x let d(x)=number of these Z_y containing x and c_x=3-[x in X]. These c_x count the 15 proper (x,y) possibilities with y in X. Put G_a=|{x in D:g(x) in X}|. Every unblocked candidate not hit by g(x) must be hit by the other site-1 guess on (x,a), because some b in B witnesses a first-site miss and an actual return path. Thus for each x,

    c_x <= d(x) + [g(x) in X] + 1.

Writing C_a=sum_y |Z_y|, summing gives 15<=C_a+G_a+6. This is only an upper coverage bound; equality requires disjoint coverage and an effective remaining site-1 guess at every x. Since R is 3-regular, each effective g(x) belongs to exactly three columns X_a, so

    sum_a G_a <= 18.                                      (3)

We show the following lower bounds on G_a:

    |B|=3: G_a>=2;   |B|=4: G_a>=3;   |B|>=5: G_a>=4.    (4)

If |B|>=4 then every Z_y has size at most two. A size-three set would have to contain B, since a b outside it forces three hits with two guesses; larger sets are impossible for the same reason. Hence C_a<=6 and G_a>=3. If |B|>=5 and G_a=3, all three Z_y must have size two, and they must share a common center by the star argument of Section 3 (a b in B outside any union of at most four labels exists). At this center all three y are blocked. Thus the remaining arbitrary site-1 guess can contribute at most five, not six, to coverage of the 15 candidates. This contradicts 15<=6+3+5. So G_a>=4.

For |B|=3, a size-three Z_y must equal B and therefore y is outside B. Let t be the number of such triple blockers, and r=|B intersect X|. If t=0 or 1, C_a<=6+t, so G_a>=3-t>=2. If t>=1, a triple blocker forces f(b) in B minus {b} for every b in B. Hence each nontriple Z_y contains at most one label outside B (two outside would both have to be hit by the sole arbitrary first-site guess, at any b in B). Sum the displayed per-x inequality only over x outside B. The total of c_x-1 over those three labels is 3+r, and there are at most 3-t outside blocker incidences. Thus

    G_a >= 3+r-(3-t) = r+t.

For t>=2 this is at least two, proving (4). In particular when |B|=3 and G_a=2, there is at least one triple blocker, f leaves B invariant without loops, and r<=1: for t>=2 this follows from r+t<=2; for t=1 the same outside count gives r+1<=2. Section 6 strengthens this to r=0.

Let H, M, S count return rows of sizes >=5, 4, 3 respectively. By (3) and (4),

    18 >= 4H+3M+2S = 18+H-S,

so H<=S, hence H<=3. Therefore

    sum_a |T(a)| <= 6H+4M+3S = 24+2H-S <= 27.            (5)

Equality in (5) forces H=S=3, M=0, each high row FULL, and all directional g(x) effective with G_a=4 on high rows and G_a=2 on low rows. In particular f leaves every low return triple invariant. These statements require no factorization of T.

## 5. Even ordinary tail: equality in (5) is impossible

Suppose T is a product of an even number L>=2 of loopless ordinary relations of minimum row size three. For every low row a with |T(a)|=3, each intermediate row image has size three: a set of size >=4 cannot map to size three under such a relation, since all its source rows would equal one triple disjoint from all source labels, impossible on six labels. The first image S_a has size three and excludes a. Every row of the next relation indexed in S_a must be the complementary triple, by looplessness. Images thereafter alternate between S_a and its complement. As L is even, T(a)=D minus S_a contains a. For two low rows, their first images either coincide or are disjoint, since overlapping S_a,S_b would force the same next row to be two different complements. Thus all low return triples are equal or are the two complementary triples.

Assume equality in (5). For a FULL row the Z_y of Section 4 coincide with the uniform blockers of Section 2; let K_y denote these globally defined sets. Each |K_y|<=2, and all two-element K_y have a common center. Every full column X_a needs sum_y-in-X |K_y|>=5 (15<=C_a+4+6), so it contains at least two two-element blockers.

**Case 1: the three low return triples are the same B.** Since each contains its source a, the three low source labels are exactly B. The map f leaves B invariant. Any uniform two-set K_y must meet B, since at b in B a two-set disjoint from B cannot be hit by the directional f(b) and the one other guess. If a uniform two-set meets B in exactly one label u, then f(b)=u for BOTH b in B minus {u}; there is at most one such u, because the third label would otherwise have two f-images. Consequently the uniform two-sets have a common center c in B: if all are contained in B use the star property; if some cross B, every crossing set has that same unique u, and any B-contained set must meet a crossing set at u. At every full column X_a, c is excluded. Indeed if C_a=6 all three K_y contain c and cannot have y=c. If C_a=5 exactly two size-two sets contain c, and coverage is tight with one arbitrary hit required at each x. If c were in X_a its two candidates would already both be blocked, leaving no such arbitrary hit, contradiction. But row c of R has three entries and none in the three full columns, so c would have to belong to all three low columns, including X_c. This violates looplessness of R.

**Case 2: both complementary low triples B and C occur.** The map f leaves both invariant. Every uniform two-set meets each in one label; by the preceding two-preimages argument the B label u and C label v are uniquely determined. Thus every uniform size-two K_y equals {u,v}. A full column cannot have C_a=6: then all three K_y equal {u,v}, so at both u,v every candidate is blocked and the arbitrary second guess contributes at most four in total, contradicting 15<=6+4+4. Hence C_a=5 for every full column. Tight coverage requires one arbitrary hit at each x, so neither u nor v can belong to that column (each would have two candidates already blocked by the two size-two sets). By row degree three, both u and v belong to EVERY low column. In particular neither is a low source label, by looplessness.

Fix any low source a, say its return triple is B. Then X_a contains u,v and |B intersect X_a|=1 (it cannot be larger by G_a=2). In the notation of Section 4, t=1: t=0 would imply G_a>=3, t>=2 would imply G_a>=r+t>=3. Hence C_a<=7 and G_a=2 forces equality C_a=7 and exact disjoint coverage. The two nontriple blocker sets have size two. Each contains at most one outside-B label. The outside-B lower bound 3+r=4 on sum(c_x-1) implies that both such outside incidences are present and that the two directional hits in X_a occur outside B. No g(x) for x in B belongs to X_a.

For x in B, tight coverage therefore gives d(x)=c_x-1. The unique B label u in X_a has d(u)=1, and the other two labels of B each have d=2. The triple blocker B supplies one incidence to each. Thus the two remaining blocker sets must each contain one outside label and one of the two noncentral B labels, with different noncentral labels. For such a set Z={x,z}, x in B minus {u} and z outside B, choose b to be the other noncentral label in B. Then b is outside Z and f(b)=u is outside Z. The sole other site-0 guess cannot hit both labels of Z at that view. Contradiction.

Both cases are impossible. Thus on every even ordinary tail

    sum_a |T(a)| <= 26.

Moreover three full rows would force H=S=3, M=0 by H<=S, all high rows full, attaining the excluded 27-edge equality. Hence at most two full return rows. On W7 the return length is exactly four, so both cuts apply. This is a purely analytic result, independent of any pending solver verdict.

## 6. Exclude 26-edge equality: at least eleven missing returns

We need two more exact local facts for the equality directional-hit budgets.

**Tight-row disjointness.** If |B|=3 and G_a=2, then X=D minus B. Section 4 gives r=|B intersect X|<=1. If r=1, t=1 by G_a>=r+t and the fact t>=1. The first-blocker total is at most seven and 15<=C_a+2+6, so both nontriple blockers have size two and all coverage capacities are tight. The outside-B count requires both size-two sets to contain an outside label and uses both directional site-1 hits outside B. Each crossing two-set must have its B label u satisfying f(b)=u for both b in B minus {u}, since f leaves B invariant. Such a u is unique. Both crossing sets therefore contain u, and the triple blocker also contains u. This gives d(u)=3, impossible: tight coverage requires one remaining arbitrary site-1 hit at every x, so d(u)<=c_u-1<=2. Hence r=0.

**Middle-row structure.** If |B|=4 and G_a=3, every Z_y for y in X has size two and coverage is tight. Thus d(x)<=2, so the three size-two sets have no common center. If they were pairwise intersecting, they would form a triangle, impossible by choosing b in B outside its three labels. Hence two sets P,Q are disjoint. Their union must be B, because a b in B outside P union Q would require f(b) to lie in both. For b in P the directional f(b) belongs to Q, and vice versa. The third two-set lies in B: if disjoint from P or Q its union with that set must be B; if intersecting both it has one member of each. Therefore every x outside B has d(x)=0. Tight coverage requires c_x=d(x)+[g(x) in X]+1, so x belongs to X and g(x) belongs to X. In particular D minus B is contained in X, |X intersect B|=1, and a belongs to B (since a is excluded from X). Finally EVERY uniform size-two blocker K_y (defined using all b in D, as for a full row) is contained in B. It cannot be disjoint from B because f(B) is contained in B. If it meets B only in u, f must map all three other B labels to u. One of those three lies in the same class P or Q as u, contrary to the forced cross mapping.

Suppose an even tail has 26 return entries. Write F,P_5,M,S for the numbers of rows of sizes 6,5,4,3 and H=F+P_5. By H<=S, the equation 26=24+2H-S-P_5 has just two possible nonnegative profiles:

    (F,P_5,M,S)=(2,1,0,3) or (2,0,2,2).

In both profiles H=S, so equality holds in the total directional-hit budget: G_a=4,3,2 on high, middle, low rows respectively and g is effective everywhere. In particular every low X is now exactly the complement of its return triple. Every full column excludes the common center of its uniform size-two blockers, by the coverage argument of Section 5.

For the first profile (two full, one size-five, three low), if all three low triples equal B then their sources are exactly B and all three low X equal D minus B. Row regularity forces the three high X to equal B. The uniform blocker star has a center in B by f-invariance, so a full X cannot equal B, contradiction. If both complementary low triples occur, the uniform two-sets are the single pair {u,v} of their unique centers, as in Section 5; every full column excludes both. One class has only one low source label. The center in the OTHER class occurs in exactly one low X (those low columns whose return class is its complement), no full X, and at most the single size-five X. Its row degree is at most two, contradiction.

For the second profile (two full, two middle, two low), if both low triples equal B their X are both D minus B. The uniform star has center c in B. Its row is absent from both low and both full columns, leaving only two middle columns instead of the required three. If the low triples are complementary B,C, the two centers u,v are excluded from both full columns and each occurs in exactly one low column. Row degree three requires both centers in both middle columns. Yet every uniform two-set {u,v} must lie in each middle return set B_mid by the middle-row structure. The middle X contains exactly ONE member of B_mid, so cannot contain both centers. Contradiction.

Thus 26 entries are also impossible for even tails, giving at most 25 entries (deficit at least 11). The earlier at-most-two-full-rows conclusion remains in force. The proof uses no SAT verdict; an exact local optimization of the remaining 25-entry profiles is the next natural obligation.

## 7. Exclude 25-edge equality: at most 24 return entries on even tails

We retain all notation and local facts of Sections 4–6. Two useful consequences are as follows.

* For any high row |B|>=5 with G_a=4, its two-element blockers form a star, and every common center is outside X. If the blocker total C_a=5, the two two-sets and one singleton saturate 15<=5+4+6, requiring one remaining arbitrary hit at each x. A center in X would have its two proper candidates blocked, impossible. If C_a=6, all three two-sets contain the center and none of their y labels can equal it. In this case too, any center is excluded. In particular every full row of budget 4 excludes the common center of its uniform blockers.
* If f preserves two complementary triples B,C and a full row has budget 4, every uniform two-set is the single pair {u,v} of their uniquely determined centers, as in Section 5. Such a full column excludes both u,v. For a size-five high return row with budget 4, its two-set blockers must meet BOTH classes because at least two b from each class remain in the return set and f preserves them. For the class containing all three of its labels, the member of any such two-set must be that class's unique center. Thus at least this center is excluded from the high column. If a high column contains one center, its missing return label necessarily belongs to that center's class, and the other center is excluded.

Suppose an even tail has 25 return edges. With F,P_5,M,S,H as in Section 6, solving 25=24+2H-S-P_5, H<=S, F+P_5+M+S=6 gives exactly four profiles:

    (F,P_5,M,S)=(1,2,0,3), (1,1,2,2), (2,0,1,3), (1,0,4,1).

For the first, second and fourth, H=S and all budgets equal their minima. In particular every low X is the complement of its return triple, every middle row has the structure of Section 6, and every full column has budget 4. In all four profiles, low return triples are equal or complementary and contain their source labels, by the even-tail property.

**Profile (1,2,0,3).** If all three low triples equal B, their three sources exhaust B, their X are all D minus B, and row regularity forces the three high X to equal B. The uniform blocker star has a center in B by f-invariance, contradicting the full column. If both complementary low triples occur, one class has only one low source and the other has two. The center v of the latter class occurs in exactly one low X, while the other center u occurs in two. The full X excludes both. Therefore v must occur in BOTH size-five columns. Each such column containing v excludes u by the high-row consequence above. But u needs a third incidence, contradiction.

**Profile (1,1,2,2).** If the two low triples are complementary, each center u,v occurs in exactly one low X, neither in the full column. Each middle return set contains {u,v}, the uniform two-set, so each middle X includes at most one of the centers. The size-five X also includes at most one by the high-row consequence. Thus these three columns supply at most three center incidences, but four are needed.

If both low triples equal B, their X both exclude B. The uniform star has center c in B and excludes c from the full column. Consequently c must occur in the two middle columns and in the size-five column to reach degree three. Every middle return set contains every uniform two-set K_y, hence c and at least one label of B, and is f-invariant and bipartite under the forced cross mapping. The invariant loopless three-set B cannot be a directed 3-cycle: including any B label would force the entire odd cycle into a middle return set. Hence B consists of a 2-cycle and one leaf attached to it. Every middle return set containing c must contain that 2-cycle. Choose a cycle vertex x different from c. The middle X contains exactly one member of its return set, namely c, so x is absent from both middle X. It is also absent from both low X, leaving only the full and size-five columns, degree at most two. Contradiction.

**Profile (1,0,4,1).** The single low triple B has X equal to its complement. The uniform star center c is in B and excluded from the full X. Thus c must occur in three of the four middle X. As above, each corresponding middle return set contains c and is f-invariant and bipartite. An invariant 3-cycle B is impossible. Otherwise each contains the 2-cycle of B, and a cycle label x different from c is excluded from those three middle X (each intersects its return set only at c). It is excluded from the low X as well, so can occur only in the fourth middle column and full column. Degree at most two, contradiction.

**Profile (2,0,1,3).** The minimum budgets now sum to 17. The actual sum is three times the number of effective g inputs, at most 18. Hence all g inputs are effective and exactly ONE row has budget one above its minimum. If all three low triples equal B, then either all their budgets are 2, forcing every high X to equal B by row regularity and contradicting a budget-4 full column, or exactly one low budget is 3. In the latter case the two tight low X exclude B, and the two budget-4 full X exclude the uniform star center c in B. Its row can occur only in the third low column and middle column, impossible.

Suppose both complementary low triples occur. If all low budgets are 2, f preserves both classes and the uniform two-sets are the pair {u,v}. If both full budgets are 4, one center occurs in just one low X and no full X, so the single middle column cannot supply its remaining two incidences. If one full budget is 5, the other is 4 and the middle budget is 3. Let v be the center occurring in one low X and u the center occurring in two. Then v must occur in both the budget-5 full column and the middle column. The middle return set contains {u,v}, and its X has exactly one member of that set, so u cannot occur there. Thus u also occurs in the budget-5 full column. This is impossible: in a full X containing both u,v, uniform two-sets cannot be indexed by y=u or v, so the blocker total is at most four. The budget-5 coverage inequality 15<=4+5+6 is tight, requiring a two-set {u,v} at the third y and one arbitrary hit at every x. Since u and v each have just two proper candidates and each has a blocked incidence, both g(u) and g(v) must be outside X. Then the budget is at most four, contradiction.

Finally, if exactly one low budget is 3, both full budgets are 4 and the middle budget is 3. If the two tight low triples are the SAME B, their X exclude B and the two full X exclude the star center c in B. Only the nontight low and middle columns remain, insufficient for degree three. If the two tight low triples are complementary, f preserves both and the uniform pair is {u,v}. Each center occurs in exactly one tight low column and neither full column, so both would need to occur in the nontight low and middle columns. But the middle return set contains {u,v}, with only one of its members in its X. Contradiction.

All four profiles are excluded. Therefore, for an even ordinary return of length at least two,

    sum_a |T(a)| <= 24, i.e. at least twelve ordered returns are missing.

This is stronger than the original common-star full-row theorem and is purely analytic. The exact sharpness of the 24-entry bound is unresolved. The local optimizer can search for actual separated pair witnesses with a four-step return, rather than only a free endpoint relaxation.

## 8. A tight return row is unavoidable (all tail lengths)

By H<=S, if there is no size-three return row, there can be no row of size >=5. Thus it suffices to exclude a profile in which all six return rows have size four. Then every G_a=3 and all the middle-row facts of Section 6 hold. In particular every B_a=T(a) is an f-invariant four-set containing a, with a bipartition into two pairs P,Q such that f crosses the pairs. The missing pair D minus B_a is contained in X_a. For each a the three blocker two-sets include disjoint P,Q whose union is B_a, and a third two-set Z contained in B_a. Coverage is tight:

    d(x)+[g(x) in X_a]+1 = 3-[x in X_a].                (6)

In particular f is effective throughout D because the invariant B_a cover D.

The functional digraph of f has only even cycles of length at most four, since each vertex lies in such a bipartite invariant four-set. A 4-cycle is impossible: the two other labels cannot flow into it (their invariant four-set would contain at least five labels); hence they would form a separate 2-cycle. A closed four-set containing a member of that 2-cycle would then need to include the 4-cycle as well, impossible. Thus all cycles have length two.

**One or two cycles.** There is a common 2-cycle A contained in every B_a. With one cycle this is immediate. With two cycles and two noncycle labels, both noncycle labels must flow to the same cycle A: otherwise a closed four-set containing either noncycle label must include its own 2-cycle and cannot fill the fourth position without including the other cycle, exceeding four. Once both flow to A, every closed four-set contains A, since the only labels outside its basin form the other two-cycle.

Every missing pair therefore lies among the four labels outside A. Across the six columns there are 12 missing incidences; each label occurs in at most three because missing pairs are subsets of the 3-regular columns X_a. Hence each non-A label occurs in exactly three missing pairs, exhausting its row incidences in R. Every X_a is consequently the missing pair plus one extra label r in A. In the disjoint blockers P,Q partitioning B_a, the cycle A is split, as f crosses them. The third blocker Z must meet A; if disjoint, at a predecessor b in A both members of Z would need to be hit by the sole arbitrary first-site rule. If Z=A, the extra label r in X_a would have d(r)=2, contradicting (6), which implies d(r)<=1. Thus Z meets A in exactly one label, so d on the two A labels is 1 and 2. At r we must have d(r)=1, and (6) forces g(r) outside X_a; at the other A label d=2 and (6) forces its g-image outside X_a as well. This holds for every a, impossible because the union of X_a is D and g is effective.

**Three cycles.** Write their label pairs as A,B,C. Each B_a is a union of two cycle pairs (closure under f), and its missing pair is the third. For any of its three blocker two-sets, exactly one member belongs to each included cycle pair: disjointness from a whole cycle is impossible by f-invariance as above. Thus on each included cycle pair J the two d-values are 1 and 2. The column X_a is the missing pair plus one extra label r in one of the included cycles, the *extra cycle*. Equation (6) implies:
- g maps both members of the missing cycle into X_a (each has d=0 and belongs to X_a);
- g maps neither member of the extra cycle into X_a (its label r has d=1 and the other d=2);
- g maps exactly one member of the other included cycle into X_a (both are outside X_a, with d=1,2).

Let n_A,n_B,n_C be the numbers of columns missing each cycle. They sum to six, each is at most three, and each label in a cycle J must occur as an extra label exactly 3-n_J times. Up to renaming there are only three possibilities.

* (2,2,2): each label occurs as an extra exactly once. The two columns missing any fixed cycle have different extra labels, hence their intersection equals the missing cycle. Both g-images of that cycle must belong to this intersection, so g maps every cycle to itself, as a transposition by looplessness. At any extra cycle it then hits its extra label, contrary to the no-hit requirement above.
* (3,2,1): let A,B,C have the indicated counts. Each label occurs as an extra at most twice, so the three columns missing A cannot have identical extras. Their intersection is A, hence g maps A into A. In the single column missing C the extra cannot lie in A (its extra capacity is zero), so lies in B. The other included cycle is A, whose g-images miss this column entirely, contrary to the required one hit.
* (3,3,0): all extras lie in C, since A,B have zero extra capacity. Every column has C as its extra cycle and requires g(C) to avoid it. Their union is D, contradiction.

This proves that at least one return row has size three for every separated pair with two one-sided adjacent exceptions, independently of the factor length. On an even tail of length >=2, a tight row gives a partition S,C into triples, with a in C; the first return relation sends a to S, the next sends all S to C, the next sends C to S, and so on. Each of the two hub-world directional maps preserves the relevant input triple at every step after the first. On W7 this forces invariant S,C,S at the last three ordinary sites. It is a new pair-local structural obstruction, not just a density estimate.

## 9. Exact SAT cut

For each adjacent-union pair with a directional rule at both sites, use exact reachability variables r(a,b) for T. Forward-only reachability, as in [A89's generator](../sims/w7_triple_patterns_agent89.py), is sufficient if extended with exact values in the completeness direction. For every four-element subset F of D (three-element on an even ordinary tail), add the single clause

    OR_{u in F, v in D} not r(u,v).

There are exactly binom(6,4)=15 clauses of length 24 in the generic case, or binom(6,3)=20 clauses of length 18 on an even tail. Additionally at least one reach row must have exactly three true entries (the ordinary minimum row size is three), and impose at most 27 true reach entries (24 on an even tail) by any sound cardinality encoding. Forward reachability ensures that actual paths cannot evade these constraints; in the completeness direction set the variables to exact reachability.

Every genuine separating strategy extends to these cuts by exact reachability values. They are necessary constraints only; they neither assert that any remaining strategy exists nor alter the literal all-word check.

For W7 these apply to the empty/adjacent-double pairs and the adjacent-singleton pair in the two 14-incidence equality profiles of [A89's 22-case theorem](w7-triple-exclusion-agent89.md). They may also apply to other double/singleton pairs, depending on their union. Prior work established regularity of R and generic light/heavy return gaps; this strengthens the latter by requiring at least four nonfull source rows and twelve missing ordered returns on W7. Independent review, exact test receipt and external priority remain pending. The unrestricted W7 problem remains open.
