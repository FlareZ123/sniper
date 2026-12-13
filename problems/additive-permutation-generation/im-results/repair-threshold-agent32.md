# Repair obstruction below 21/5: denser local discounts and a zero-penalty start

Agent 32, 2026-12-13, Director #4100. **Author-level conditional theorem**. This improves the previously proved factor-four minimal-repair obstruction for the literal additive-permutation endpoint. It also improves the absolute component-profile bound. It is not the Q1 multiplicative equivalent or a new original solution. Independent mathematical review requested.

## 1. Statements

Use n=2r+1 and three tagged copies of I=[-r,r], with literal edges (x,y,z) satisfying x+y+z=0. Let lambda_e=n^(-1)g_1(x)g_2(y)g_3(z), with the positive factors bounded between fixed constants. Write w(J) for the product of its edge weights, m(J)=n-|J|, W_0 for full matching weight summed over all full matchings, and h(J)=min_H |J minus H|, over perfect H. The truncated Gibbs law is proportional to w(J)z^m(J) on m(J)<=M, including the perfect term when z=0.

**Theorem A.** For every fixed L>0 and 0<lambda<21/5, some beta>0 gives, uniformly for M<=n^beta and 0<=z<=L(log n)^3/n^3,

    Pr(0<m(J)<=M and h(J)<=lambda m(J))=o(1).

In fact the Gibbs probability of admitting any connected Hall-surplus-two augmentation with gain a>=1 and at most lambda a replaced edges is o(1). The isolated single-edge augmentation is included.

**Theorem B.** With the same restrictions on lambda,L and sufficiently small beta>0, the absolute mass divided by W_0 of matchings with 1<=m<=n^beta and at least one minimum-distance perfect H having h+k_0<=lambda m is o(1). Here h=|J minus H| and k_0 is the number of connected exchange components whose check hypergraph is linear (no two checks share more than one old variable) and Berge-triangle-free, including isolated old variables. In particular this holds with k_0 replaced by the total component count k. It also holds for matchings with a minimum-distance H for which every component satisfies h_i<=lambda a_i (a_i its gain).

These strengthen [A21's factor-four theorem](rank-factor-four-agent21.md) (exact blob 3f8d5643cffcc2b77a7b50ac33ecdc7139313392) and the absolute profile theorem in [A21's orbit lower bound](orbit-deficit-lower-agent21.md) (blob 3fe5a6fb0af0de0cecb4cc79764425e2541f9a7d). The substantive new ingredients are discounts for five-to-eight-variable blocks; eliminating the initial-root penalty by a two-check overlap, a last-compressed twin, or a Berge triangle; and a stronger forcing ratio for linear triangle-free systems. In particular the improvement is not a restatement of the previous (2a+h+1)/3 exponent.

**Quantitative input (P0).** We use precisely the near-square-root count pinned in [A73, fractional reset, Section 10, (15)](fractional-reset-count-agent73.md), blob fd9b772a895cf0b6c5666c08e432fc615ccb8298:

    log Z(F) <= (n-s)log n-2(n-s)-n E_0+O(s+sqrt(n)),
    log Z(empty) >= n log n-(2+E_0)n-O(sqrt(n)(log n)^(5/2)),

uniformly for balanced zero-sum prescribed deletion F of s<=c_0 n vertices per tag. This quantitative dependency is author-level to the extent not independently reviewed. All new graph/embedding arguments are proved below, conditional only on this count and the bounded product weights.

## 2. Rank-saturated systems and twin compression

We record the needed A21 machinery with its derivation. For a prescribed disjoint set D of s<=c_0 n/2 literal edges, under the above truncated Gibbs law on H with M<=n^beta, beta<1/2,

    Pr(D subset H) <= n^(-s) exp[O(s+sqrt(n)(log n)^(5/2)
                                       +M log(log n+2)+log(M+1))].       (1)

Indeed the weight of every perfect H equals the same product gauge. Relative to that weight, a deficit-m matching has weight at most (K n)^m. Its holes and D form a balanced zero-sum deletion of s+m vertices per tag, and there are at most n^(3m) possible holes. Divide the (P0) residual upper count by its full lower count, and use the full weight as a lower bound for the partition function. Summing (K' n^3 z)^m proves (1).

A colored system consists of q unknown old literal edges (two independent coordinates each), with rows prescribing the sum of at most three coordinates of distinct variables and distinct colors, other coordinates pinned. Each variable/color slot is used at most once. If its real rank is >=q, there are <=n^q possible ordered assignments before requiring membership in H: fix at most q nonpivot coordinates and solve the pivot columns. Fix any constant Q and 0<delta<=1/100, alpha=1/2+delta. Put j=ceil(n^(1/2+delta/2)). If q<=Q and H contains j pairwise disjoint candidate tuples, the number of unordered collections is at most n^(qj)/j!, and their union consists of qj disjoint literal edges. By (1), the probability is exp[-Omega(j log n)]. Uniformity holds over all such systems: incidence/color patterns have bounded size and integer pin sums have O(n) possibilities per row, so their number is polynomial in n. Hence except for probability exp[-Omega(j log n)], simultaneously every such system has a hitting set of <=Q(j-1) old edges meeting every feasible tuple in H (take a maximal disjoint family). The number of branches obtained by selecting a variable position and a hitting edge is <=Q^2 j<=n^alpha for large n. Call such H good. This applies also to perfect H (M=0,z=0). Q may be any sufficiently large fixed constant.

In a colored exchange pattern with l=a+h old variables and h check rows, every check uses one coordinate of each color from three distinct variables. Each variable uses each color at most once. Hall-surplus-two means every nonempty row subset B has |N(B)|>=|B|+2. With U a subset of unknown variables and the others pinned, its rank is

    R(U)=|N(U)|-c_full(U),                                  (2)

where c_full counts row-containing connected components of the U/row incidence graph whose unknown variables all have degree three. Indeed a row dependence has equal coefficients on the three coordinates of every unknown variable (because x+y+z=0); absent slots have coefficient zero. Thus row coefficients are constant on each component and forced zero if an unknown has a missing slot. Conversely each full component gives exactly one dependence. A row-to-variable matching exists by Hall. Its unmatched variables A have size a; for U disjoint from A, R(U)>=|U|. The row matching injects U into its touching rows componentwise. A full component with equally many rows and unknowns would use all three slots of every row, giving a row subset with no surplus, forbidden.

If two old variables are twins, meaning they share exactly the same three checks, their three outsider variables are distinct by Hall surplus two. Outsider slots use all three colors once. Sum the three checks and the identities of the twins to obtain one literal outsider check. Delete twins and replace the three rows by that one. The result remains properly colored, connected and Hall-surplus-two (expand the new row into the three old rows in any test subset). Gain a is unchanged. Iterate t times until twin-free: h'=h-2t, l'=a+h'. For a fixed reduced assignment, each reversed compression is a two-variable rank-two system by (2). Given one hit, the other variable is forced by a coordinate in a row, so at most n^alpha lifts on good H. We will improve the cost by one whole lift when t>=1 in Section 4.

## 3. Local forcing blocks and new discounts

Given some assigned variables, exhaust singleton checks: one unknown old variable in a row is determined by the required tagged coordinate, since H is a matching. Seed another unassigned variable, then exhaust singleton checks again. A block comprises the seed and its f forced variables, with b completed rows and d=b-f. Every completed row uses at least two block variables (otherwise it was a singleton before the seed); every force completes a distinct row. Thus b>=f and 2b<=3(f+1). For f=0, b=0. In the twin-free pattern f=1 gives b<=2, and for f>=2 the degree bound gives b<=2f. In a connected traversal, first seed alone has f=0; after it choose a seed on a row meeting assigned variables. Since no singleton remains, the row has exactly two unknowns and the other is forced. All noninitial blocks have f>=1.

For a noninitial block let P be the graph on its f+1 variables formed by completed rows with exactly two block variables (pair rows). Other completed rows are triple rows. Pair rows determine either endpoint given the other and preceding assignments. The seed component of P has >=2 variables. Here are two sufficient discount criteria on good H: (i) P connected and b>=f+1, or (ii) the seed pair component has a cycle, parallel edges allowed. In (i), (2) gives rank >=f+1: at b=f+1, at least one pair row implies not every unknown has degree three, so no rank loss. A hit determines the whole block along P. In (ii) apply (2) only to the pair rows of that component: p>=v, and if all variables are degree three then p=3v/2 and p-1>=v for v>=2. A hit determines the seed and then all its singleton closure. These systems have bounded size in all applications below (<=8 variables). A discounted block therefore costs <=n^alpha instead of n.

The A21 discounts are f=1,d>=1; f=2,d>=1; f=3,d>=2. For completeness, with two block variables P is connected. With three, if the seed component is a disconnected tree it is a single pair edge and the remaining variable isolated. At least two triple rows would be required, both containing the root pair; that gives twins. With four and b>=5, the slot count gives at least three pair rows. A disconnected tree seed component of size three cannot supply them; one of size two can supply just one, and the other two vertices at most two (three would give twins). Thus the only possible case is three pair and two triple rows, all slots used, and the seed pair occurs in both triples, again twins.

**New general discounts:** f=4,d>=3 and f=5,d>=4. In the first case b=7, q=5 and at least six pair rows. If the seed component is a proper tree on s>=2 vertices, there are at most (s-1)+floor(3(5-s)/2)<=5 pairs, contradiction. In the second case b=9,q=6, all rows are pairs and all variables have pair degree three; every component contains a cycle. Thus the two discount criteria apply.

**Additional linear discounts:** if every two checks meet in at most one variable, then f=3,d>=1; f=4,d>=2; f=5,d>=3; f=6,d>=4; f=7,d>=5 are all discounted. It suffices to handle the new cases not already covered. The pair graph is simple, and a triple row cannot contain a pair edge, nor can two triple rows have two common variables. A proper tree seed component of size two cannot force a variable outside itself: the first such force would require a triple containing both endpoints of its pair edge, contrary to linearity. Thus a proper tree seed component in these cases has s>=3.
* f=3,d=1: q=4,b=4, such a proper tree has s=3 and at most two pair rows, hence >=2 triples, impossible on four variables by linearity.
* f=4,d=2: q=5,b=6, at least three pair rows. With s=3 the root is a path on three and the other two vertices must form a pair (else too few pair rows). There are exactly three pair and three triple rows. An independent triple in this pair graph must consist of the two path endpoints and one of the other pair, so at most one such triple is allowed by linearity. With s=4 the graph is a tree on four plus an isolate, again three pair and three triple rows. In the star case all independent triples lie among the four leaves/isolate vertices, allowing at most one; in the path case each independent triple contains the isolate, and their two path vertices must be disjoint across triples, allowing at most two. Both impossible.
* f=5,d=3: q=6,b=8, at least six pair rows. A proper tree seed component on s>=3 leaves at most (s-1)+min(floor(3(6-s)/2),binom(6-s,2))<=5 pair rows.
* f=6,d=4: q=7,b=10, at least nine pairs. Even allowing multiplicities, a proper tree seed component on s>=2 gives at most (s-1)+floor(3(7-s)/2)<=8.
* f=7,d=5: q=8,b=12, all rows pairs, all variables degree three, so the seed component has a cycle.

In each case excluded proper tree leaves precisely criteria (i) or (ii). The argument is deterministic and does not rely on finite tests.

For the remainder, write A=1-B and take B=5/16+delta, alpha=1/2+delta, with 0<delta<=1/100. For the generic (not necessarily linear) discounts the cost exponent c_b=1 or alpha satisfies

    c_b <= A(1-d)+B(f+d) = 1+B(f-1)-(1-2B)d.                (3)

At B=5/16 an undiscounted block satisfies 6d<=5(f-1): for f=1,2,3,4,5 the respective upper d are 0,0,1,2,3; for f>=6 use 2d<=f+3 (f=6,7 give 4,5). A discounted block has f<=5 and 6d<=8+5(f-1), with the minimum RHS of (3) being 1/2 at f=3,d=3. Increasing B by delta increases the RHS by delta(f-1+2d)>=2delta for each discounted case, so (3) holds at alpha. It still holds if any additional discount is applied, since that only lowers cost.

Summing (3) over noninitial connected blocks, using a=1+sum(1-d) and h'=sum(f+d), gives core cost <=A a+B h'+B (the initial seed costs 1 rather than A). This is already a sharper slope than the previous (2a+h+1)/3. The next step removes the additive B in all the dense cases where its presence would be problematic.

## 4. Eliminate the initial-root penalty

**Overlapping checks.** If the twin-free core is not linear, two rows share exactly two variables (three would violate Hall surplus two). Choose these common variables as the first two seeds. The second forces both distinct outsiders, so f>=2. It also has d=0: all its completed rows lie in the prefix of f+2 assigned variables, and Hall surplus two requires f+d+2<=f+2. Thus the RHS of (3) in this block is >=1+B, at least B larger than its actual cost. The initial penalty is absorbed. Core cost <=A a+B h'.

**At least one compression.** If t>=1, use the row introduced by the last compression as the initial core row (choose two of its variables as the initial seeds). Its first closure has d=0 as above; its ordinary seed costs total two. Instead of assigning those two core variables, assign the two twins removed in the last compression, in <=n^2 ways. The three original checks force all three outsider variables of the introduced row, since each has one required tagged coordinate. Now make the same remaining singleton closure in the compressed core, followed by its remaining traversal; all assigned core values agree on genuine embeddings. This enumerates the core and last twin together for no extra lift cost. Restore the earlier t-1 twin compressions at cost <=n^(alpha(t-1)). Consequently

    E <= A a+B(h-2t)+B+alpha(t-1) <= A a+B h,               (4)

since alpha<=2B and alpha>=B. The argument counts assignments in the original H throughout; no new H edge is inserted by compression. All compressed rows are equations on its assigned old variables.

**Linear core with a Berge triangle.** A Berge triangle consists of three rows e1,e2,e3 with pairwise intersections at three distinct variables u=e1∩e2, v=e2∩e3, w=e3∩e1. The three outsiders are distinct from the intersection variables and from one another by linearity. Seed u,w, forcing the outsider of e1; no further row can have two variables among e1, so that first closure ends exactly there. Seed v next, forcing the two other outsiders (and possibly more). Thus the third-seed block has f>=2. The prefix contains f+4 variables and 1+f+d completed checks, hence Hall surplus two implies d<=1. If d=0, (3) has slack >=B. If d=1 and f=2 or 3, the block is discounted (Section 3), and its RHS B(f+1) exceeds alpha by >=B because alpha<=2B. If d=1 and f>=4 the RHS B(f+1)>=1+B because B>=1/4. The initial penalty is again absorbed.

Thus any connected pattern that is nonlinear, or has a compression, or is linear with a Berge triangle, has on good H at most

    n^[A a+B h]                                              (5)

embeddings. If compression yields a linear triangle-free core, (4) still applies without any triangle assumption. No dependence on the number of checks appears in the bounded-system size Q used here.

## 5. Linear triangle-free systems

It remains to treat a pattern that itself is linear and Berge-triangle-free. For any block (even if seeds are chosen in arbitrary order), b<=9f/5. For f=1,2, linearity gives respectively b<=1,3: two pair rows on two vertices repeat a pair; four rows on three variables either include four pairs (impossible) or a triple and three pairs (each repeats a pair of the triple). For f=3, b=6 would require six simple pair rows, exactly K4 on the four block variables, giving a Berge triangle of full checks, impossible. Thus b<=5. For f=4 the slot bound gives b<=7; for f>=5, 2b<=3(f+1)<=18f/5. Also b=0 for f=0.

For connected traversal use the strengthened linear discounts in Section 3 and B'=3/10, A'=7/10. The analogue of (3) holds at alpha<=.51 (indeed <=.6): for undiscounted blocks 4d<=3(f-1). For f=1..7 the respective maximum d are 0,0,0,1,2,3,4; f=8,9 use d<=5,6; f>=10 use 2d<=f+3. For discounted blocks f<=7 and 4d<=4+3(f-1), using f=2 d<=1, f=3 d<=2 and the degree bounds. This gives RHS >=.6. Therefore

    E <= .7 a+.3 h+.3.                                      (6)

For bounded gain a<=7 and h<=lambda a, use the full bounded-system hitting property with Q=40 (all l<=36 for lambda<4.2). Pin the Hall complement A from Section 2, exhaust singletons after each pin, skipping already forced variables. At most p<=a ordinary seeds have been used. For each nonempty remaining unknown U, (2) and the Hall complement give R(U)>=|U|; branch on one hitting variable and edge, then exhaust singletons, repeating. These s discounted seeds may have f=0, but the ratio b<=9f/5 holds for every block, so total forced variables F>=5h/9 and p+s=l-F. Along every branch path,

    p+alpha s=(1-alpha)p+alpha(a+h-F)<=a+4alpha h/9.         (7)

This bounds the number of leaves even with assignment-dependent branching: at each node use the stated number of children, and the product of branch bounds on every root-to-leaf path has the displayed exponent; equivalently distribute mass uniformly among children. The entire argument is on H good for systems of size <=Q; no large-system assertion is needed.

Combining (5),(6),(7), for every fixed lambda<21/5 choose delta sufficiently small so 1+B(lambda-1)<2 (automatic if lambda<=1), and delta<=1/100. There is gamma>0 such that uniformly for all connected Hall-surplus-two patterns with h<=lambda a,

    E_pattern(H)<=n^((2-gamma)a).                            (8)

Indeed (5) has a fixed positive gap; (6) for a>=8 gives E/a<=.7+.3lambda+.3/8<1.9975; (7) for a<=7 gives E/a<=1+4*.51*4.2/9<2. The isolated variable has a=1,h=0 and n embeddings. On the exponentially small exceptional event use n^(a+h); for a<=n^beta with beta<1/2 its expected contribution is negligible uniformly. No union bound over full growing patterns is needed.

For later use the type-dependent bound for every connected pattern, without h<=lambda a, is n^(A a+B h+B*I_0), where I_0=1 for linear Berge-triangle-free patterns including isolated vertices and 0 otherwise. In the I_0=1 case (6) implies this because h>=a-1 by connectedness (l<=2h+1) and B>=.3. All these exponents are for labeled variable assignments; distinctness restrictions only reduce their number.

## 6. Gibbs and absolute mass

For connected augmentation of gain a with h replaced edges, count from the larger matching H. Label its l=a+h old variables and the h checks. The number of colored patterns is <=(l!/a!)^3 (for each color inject h checks into the l variable positions). Every actual unordered pair H,J has l!h! labelings. Since the weights are a bounded product gauge, the Gibbs weight ratio of the smaller matching J to H is <=(K n z)^a, independent of h: the factors telescope on all unchanged covered labels, leaving only those newly uncovered. The same bound follows directly with an extra fixed-constant-to-h factor using comparable edge weights, which is harmless for h<=lambda a.

By (8), for a<=M the expected number of these connected augmentations, counting the smaller J and summing over larger H under the truncated Gibbs normalization, is at most

    2 (K n z)^a (l!)^2/((a!)^3 h!) n^((2-gamma)a)
      <= 2 [K' (log n)^3 a^4 n^(-gamma)]^a.                 (9)

The factorial inequality holds for all h<=lambda a<4.2a: l!<=((1+lambda)a)^l, a!>=(a/e)^a, h!>=(h/e)^h and (a/h)^h<=exp(a/e) for h>0 give a^{h-a} times a fixed constant to the a; use <=a^(4a), and treat h=0 directly. Choose beta<min(1/2,gamma/8) so the bracket tends uniformly to zero. Sum over 1<=a<=M and O(a) values of h; the geometric bound gives o(1). The larger H stays within truncation since its deficit is smaller. This proves the augmentation assertion.

For any J choose a perfect H maximizing overlap. Exchange rows are J minus H, variables H minus J. Each row meets three distinct variables: sharing two coordinates would force the old edge itself. Any check subset B has at least |B| neighbors by slot-disjointness. If exactly |B|, the checks replace their old neighbors in H and increase overlap. If |B|+1, the three uncovered labels (one per tag) have zero total sum, so insert their literal triple as well, again contradicting maximal overlap. Thus Hall surplus two. Every nonisolated connected component has positive gain >=2; isolated old edges have gain1 and h=0. The gains sum to m, check counts to h(J). If h(J)<=lambda m then some component has h_i<=lambda a_i and is a connected augmentation of J. This proves Theorem A.

For Theorem B fix perfect H and count all qualifying minimal pairs. The product of per-component embedding upper bounds bounds the full pattern because ignoring disjointness between components only increases assignments. The type-dependent exponent is

    A m+B(h+k_0) <= [A+B lambda]m <=(2-gamma')m.

For the componentwise hypothesis use (8) on each component instead. On bad H use n^(m+h), negligible in expectation as above. Sum over perfect H with their weights, divide by W_0 and use the same factorial count and ratio (9) with a=m and h<=lambda m. Every counted J has at least one qualifying perfect H, hence overcounting pairs is valid. The geometric sum proves o(1). In particular when k_0=o(m) uniformly this extends the previous absolute profile obstruction to every fixed factor <21/5. The theorem does not claim that all patterns are linear or that k_0 is necessarily small.

## 7. Endpoint meaning, scope and checks

At the actual crossover z=(u/n)^3/(1-u/n), u=(log n+1.5 log log n+x)/3, this is in the allowed activity range for fixed x. The prior [boundary analysis](endpoint-boundary-agent73.md), blob 51ef771890cca5d108d74678ee4b54f0e6f5ae0f, makes the conditional positive-deficit law logarithmic in scale if the conjectured relative endpoint continuity holds. In that case the new repair bound requires h(J)/m(J)>=21/5-epsilon with conditional probability tending to one for every fixed epsilon>0. More generally the unconditioned truncated relative and absolute bounds above hold without assuming endpoint continuity. They exclude a strictly larger class of mechanisms for creating the noncompletable endpoint mass, but do not evaluate that mass, determine the multiplicative constant, or settle Q1. They also leave open the precise critical repair factor 21/5, whether larger factors are possible using further structural constraints, and external priority.

[RepairThreshold32.lean](../sims/RepairThreshold32.lean) kernel-checks 17 scalar arithmetic statements for the local exponents, degree counts, root-tree bounds, initial Hall inequalities and critical slopes, with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. It does not formalize the graph argument, entropy input or probabilistic theorem. Proof reviewed by the author against the pinned A21 machinery; independent review and external novelty assessment pending. Original verified count unchanged.
