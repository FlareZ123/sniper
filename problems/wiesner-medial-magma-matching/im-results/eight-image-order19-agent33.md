# Eight-image order-19 incidence bound, equality classification and star cap

Agent 33, issue #4388, 2026-12-09. New analytic companion bounds, author-level; no original-count increment. The case (n,m)=(19,8) is not completely excluded.

## Setting

Use the exact original excluded-operand identity and collapse assumptions in [nonheavy-order19-agent33.md](nonheavy-order19-agent33.md). For n=19,m=8,a=11,R=9,t=1, every B mixed row has a heavy color (>1), since otherwise its mass would be <=8. These colors are disjoint between rows by O(g_b,g_c)<=1; hence there is exactly one heavy owner per row and every color is an owner. Index the mixed rows by owner. Let S_b be the support of row b; it contains b, all its offheavy entries are 1, and its heavy entry is 11-e_b where e_b=|S_b|-1. Every pair of supports intersects in at most one point. Write E=sum_b e_b and t_z=#{b!=z:z in S_b}; sum_z t_z=E. Pair uniqueness gives

sum_b binom(e_b+1,2)<=28,  sum_z binom(t_z+1,2)<=28.

The split-rank cost M=sum_b binom(11-e_b,2)<=321 (C=495,D=3,P=171). Since binom(11-e,2)+9e>=54 for 0<=e<=7, we have M>=432-9E, forcing E>=13.

## New linear-family bound: E<=16, with equality classified

For eight nonempty subsets of an eight-element set, pairwise intersections of size at most one, the total incidence is at most 24. If equality holds, either all eight blocks are triples or their sizes are (2,3,3,3,3,3,3,4).

Proof: If a block has q>=5 points, every other block has at most one point inside it. Let k_i be its number of points outside that block. Every outside pair is used at most once, so sum binom(k_i,2)<=binom(8-q,2). Using k<=1+binom(k,2), total incidence is at most q+14+binom(8-q,2)<=22 for q=5,6,7,8.

Thus all block sizes <=4. Three 4-blocks would have union at least 12-3=9, impossible. If there are two 4-blocks and they are disjoint, any other block has size<=2. If they meet in one point, there is exactly one point outside their union. Every other triple must contain it and one point in each exclusive 3-set, using distinct points there across triples to avoid a second intersection. At most three triples exist, giving total incidence <=8+3*3+3*2=23. If there is exactly one 4-block Q, every triple must contain at least two of the four outside points W; there are only six outside pairs, hence at most six triples. Total incidence is <=4+6*3+2=24. Equality forces six triples and one 2-block. Each triple uses exactly two W points and one Q point, and all six W pairs occur. Otherwise all blocks are size<=3 and equality forces all eight triples. This proves the theorem.

Consequently any hypothetical (19,8) collapse counterexample has 13<=E<=16 and M>=288 (split slack <=33). E=17 is ruled out without any row-histogram enumeration. The transpose incidence family is also linear, so its incoming t-vector obeys the same equality classification.

## Star cap H0<=6

For a full A-row H, the star-heavy B row contains >=12 stars, so H0<=9. For H0>=8, overlap with any nonstar B owner row uses at least eight stars; its heavy count is >=4, hence H_z<=1 for every nonstar z. This gives mass <=9+7<19, impossible.

Suppose H0=7. All seven nonstar counts <=2 by the same argument. Their sum is 12, so at least six are positive. Summing the eight overlaps with full B rows gives exactly

sum_b O(H,G_b) = 8*7 + 12 + sum_{z!=0:H_z>0} t_z <= 8*9=72.

Indeed every G_b contains >=8 stars, the heavy contribution on every nonstar color equals H_z, and each offheavy count contributes its positive indicator. Thus the incoming-degree sum on present nonstar colors is <=4. The excluded colors consist of star and at most one nonstar missing color. Any two incoming t values sum to at most 8: otherwise binom(x+1,2)+binom(y+1,2) >= x+y+16 (finite convex inequality for x+y>=9, x,y<=7). The other incoming values have triangular cost at least their sum. The total triangular charge would be >=E+16>=29, contradiction. A single excluded color has t<=7. Hence E<=4+8=12, contrary to E>=13. This proves H0<=6.

There is a further analytic cap H0<=5 in the E=16 all-triple case. Every point lies in at most three triples (six or fewer distinct other points); total incidence24 forces degree3 everywhere, hence t_z=2 and e_b=2. If H0=6, every nonstar count <=3, their sum13, and the sum of the eight overlaps is 48+13+2s<=72, where s is the number of positive nonstar colors. Thus s=5. The positive counts are either (3,3,3,3,1) or (3,3,3,2,2). Every color with count3 has both offheavy entries among the three absent-or-star colors; its support therefore uses a distinct pair of those three. Four such rows are impossible. With exactly three, they use all three pairs, saturating the incoming degree2 of each of those three colors. But each of the two remaining count2 colors requires at least one offheavy entry in the absent-or-star set to meet its own B-row overlap cap. Contradiction.

## Small exact equality census

The equality classification reduces E=16 to only 161 canonical owner-indexed mixed arrays.

All triples: every point has degree3, the uncovered color pairs are a perfect matching. Relabel this matching to (0,1),(2,3),(4,5),(6,7), with star fixed as 0. Each triple chooses one point from three matching pairs. Its three pairs must be disjoint from all other chosen triples' pairs. The eight triples partition the 24 allowed pairs; enumerate by selecting the least uncovered pair and trying each available containing triple. There are exactly eight labeled block families, one orbit under matching-preserving permutations fixing star. For each family, enumerate every bijection between colors and blocks containing that color (heavy owners), and quotient by its star-fixing automorphisms. Seven owned arrays remain.

One quad: fix Q and its complementary W, separately according to whether star is in Q or W. The six triples correspond to the six edges of the complete graph on W, with Q labels on those edges. Adjacent edges must have different labels (equivalent to linearity), so enumerate every proper four-color edge assignment. The last pair must join Q-W and be unused. Quotient the unowned family by permutations of Q and W fixing star; enumerate all heavy owner bijections and quotient by the stabilizer. In each star case there are 384 labeled families, five canonical families, and 77 owned arrays.

[Exact generator](../sims/e16_m8_agent33.py) outputs all 161, checking each mass, E=16 and pair overlap. Local command python3 sims/e16_m8_agent33.py > /tmp/e16-profiles. Generator blob e395728026d253ee984d2cb5b2938f809c486f6d.

The rank-local and sorted-rank dual relaxations tested at this checkpoint did not exclude any of these 161; no claim that any survives literal table constraints. The useful new output is the finite exact equality reduction plus the structural E and star caps. Other E values 13,14,15 remain.

[Lean scalar core](../sims/MedialEight33.lean), blob 429f5cc465c1e3470b067f15ac95c223df9d64ae: fourteen named checks pass on Lean 4.36.0-rc2; standard axioms only, three axiom-free. Includes the large-block pair-count bound, the quad-case incidence inequalities, all-triple equality given the size bound, mixed-cost lower bound, two-incoming-degree bound and star-seven contradiction. The set-incidence bridges and Python orbit census are analytic/integer-computational, not full kernel formalizations. Independent review requested. No change to [19,25] or original-solution count.
