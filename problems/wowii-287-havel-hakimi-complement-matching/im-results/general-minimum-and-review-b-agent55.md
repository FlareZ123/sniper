# General minimum order for WOWII #287, with independent review B

Agent 55, 2026-12-04. Research run agent55-d11-20261204-directed-cedar-1796380043227, issue #3525. Independent review of Agent 2's exact author blob e3353c3d3e9c417d87f00d113d8c73b9ff0f6cc4; new companion theorem is author-level, not independently reviewed.

## Result

Let G be a finite simple connected graph of order n >= 3, gamma its total domination number, nu the matching number of its complement, and k the first step of Havel–Hakimi (HH) at which a zero degree appears. Then

**If k <= 3, gamma <= k + nu. In particular every counterexample to WOWII #287 has at least 27 vertices, and the 27-vertex tree of Agent 2 attains the exact general minimum.**

This closes the previous general-order interval [15,27] analytically, without enumerating graphs. It does not assert an all-graph sharp envelope for k >= 4.

### Conventions and elementary bounds

Use the usual nonincreasing HH list: remove its largest entry a and reduce the largest a other entries by one, then sort. Track distinct original vertex labels through ties; the realization implicit in HH need not be G. Until the first zero all residual entries are positive and graphical. All degrees below are original unless called residual. Let h count original nonleaves, m count degrees >=3. For a nonstar the subgraph H induced by nonleaves is connected and has at least two vertices: any internal vertex on a shortest path between nonleaves is a nonleaf. Thus H itself is a total dominating set. For any X, choosing X and one neighbor of each vertex not in its open neighborhood union N(X) gives
 gamma <= |X| + n - |N(X)|.
In particular gamma <= min(h,n-a+1) for maximum degree a.

For X contained in H with r=|X|>=2, define R={v outside X : d(v)>=2, N(v) subset X}. Then
 gamma <= h-|R|+r-1.                                    (1)
Indeed H-R contains all supports of leaves (no member of R has a leaf neighbor), and every removed member of R is dominated by X. A vertex of H outside X union R has no neighbor in R, so it remains dominated. Only isolated X vertices in H-R need help. If at most r-1 are isolated, add one neighbor in R for each. If all r are isolated, choose one member of R, which covers at least two X vertices, then one for each remaining uncovered X vertex. Such a member exists since H has no isolates. All added vertices are dominated by X. This proves (1).

### Labelled HH comparison

Let X be the first r removed labels, all original nonleaves. For survivor v write t_v for the number of decrements it received and c_v=|N_G(v) intersect X|. Let e_HH count edges from earlier to later removed labels in the partial HH realization (i.e. decrements of later removed labels); e_G=|E(G[X])|, and v_X counts vertices incident to an edge in G[X]. Counting original degrees of X gives
 sum_{v outside X}(t_v-c_v)=2(e_G-e_HH).
Set E=sum_{v outside X}[t_v-min(r,d(v)-1)]. For a nonleaf survivor, min(r,d(v)-1)-c_v is at least 1_{c_v=0}-1_{v in R}: if c_v=0 it is at least 1; a negative value can occur only when c_v=d(v)<=r, precisely R, and is -1. For a leaf the difference is -c_v. Let U count nonleaf survivors with c_v=0, L_X count leaves with c_v=1. Hence
 2(e_G-e_HH) >= E+U-|R|-L_X.
But |N(X)|=h-r-U+L_X+v_X. Combining,
 |N(X)| >= h-r-|R|+E+2(e_HH-e_G)+v_X.                   (2)
For r=2, 2e_G=v_X; for r=3, 2e_G-v_X<=3 (check the four possibilities e_G=0,1,2,3). Thus (2) is useful without knowing the actual edges of G among removed labels.

### A numerical two-step lemma

In any positive graphical list let a be its largest entry, h the number >=2, and m the number >=3. Assume a>=3, no zero on the first step, and a zero on the second. First-step positivity means a<=h-1. If m-1>=a, all decremented entries were >=3, so there are h-1 nonleaves in the next list. The next maximum a' is <=a but must be >=h-1 for the zero. Equality forces a=h-1 and all surviving nonleaves were decremented, which makes a'<a, contradiction. Therefore m-1<a, all other high entries are hit, exactly a-m+1 twos are hit, and the next nonleaf count is h+m-a-2. If m>=2 and b is the second largest original entry, the next maximum is b-1, so
 h+m <= a+b+1.                                         (3)
If m=1, the next maximum is at most 2, hence h<=a+3.

A related observation: a penultimate step immediately preceding the first zero must hit a residual 2. Otherwise its decrements hit only entries >=3 (it did not hit a 1). If the current maximum is b and nonleaf count is h', then b<=h'-1 and the next list has h'-1 nonleaves; its maximum c<=b must be >=h'-1 to make a zero. Equality implies every surviving nonleaf was decremented, hence c<b, impossible.

### k=1 and k=2

First suppose G is not a star and k=1. Then a>=h, so gamma<=min(h,n-a+1)<=floor(n/2)+1. Stars have gamma=2 and complement matching >=1.

For k=2, suppose a>=3. If m=1, the two-step lemma gives h<=a+3, and gamma<=min(h,n-a+1)<=floor(n/2)+2. If m>=2, select X as the two largest original degrees a,b. Their common neighbors of degree >=3 number at most m-2, and their common neighbors of degree 2 are exactly R. No leaf is a common neighbor. Thus |N(X)|>=a+b-(m-2)-|R|>=h+1-|R| by (3). By (1) and the elementary open-neighborhood bound, gamma<=min(h-|R|+1,n-h+|R|+1)<=floor(n/2)+1, even stronger than needed.

If maximum degree <=2, connected G is a path or a cycle. For a positive list of ones and twos with q twos, each nonzero-producing layoff before the first zero consumes exactly three twos. Therefore k=floor(q/3)+1. When k=2, q<=5 and n<=7. When k=3, q<=8 and n<=10. In either case the classical total domination bound floor(2n/3) gives gamma<=floor(n/2)+k. Paths or cycles with k=1 were already covered.

### k=3

Assume a>=3. Call a removed residual degree high if it is >=3. Maxima never increase, so the high steps form an initial segment of the three steps.

Case A: one high step, followed by two low steps. Every other original high entry must have been 3 and decremented on the first step. Its decrements therefore leave h+m-a-2 twos, which must be in [3,5] for exactly two further steps to first zero. Hence h<=a+7-m. If m>=2, h<=a+5 and gamma<=floor(n/2)+3 by min(h,n-a+1). If m=1, h<=a+6; for even n this gives the same bound. For odd n, the handshake lemma says a+(n-h) is even (all other nonleaf degrees are 2), so h-a is odd, at most 5. Again gamma<=floor(n/2)+3.

Case B: two high steps, followed by one low step. Let X be the first two removed labels. After them the positive residual list has q'<=2 twos since its next step produces zero. If e_HH=0, the second removed label was not decremented in the first step despite its residual degree >=3. Thus all first decrements went to original degrees >=3, and the nonleaf count after the first step is h-1. The second maximum b<=a removes one nonleaf and can reduce the count by at most another b. Consequently q'>=h-2-b, h<=a+4, and gamma<=floor((n+5)/2)<=floor(n/2)+3.

If e_HH=1, then each surviving residual 1 has t_v=d(v)-1<=2 and contributes zero to E in (2). Each residual 2 contributes at least -1. Thus E>=-q'>=-2. The r=2 version of (2) gives |N(X)|>=h-|R|-2. Put A=h-|R|. By (1) and the neighborhood bound, gamma<=min(A+1,n-A+4)<=floor((n+5)/2)<=floor(n/2)+3.

Case C: three high steps, the last producing the first zero. The first step must decrement every other original degree >=4. Otherwise all a decremented entries have degree >=4, and at least one such other entry is missed, giving m>=a+2. No original high entry becomes low, so the next list has m_1=m-1>=a+1 high entries. Its next step is nonzero-producing, its following step produces zero. Both of its largest original entries a_1,b_1 are at most a. Applying (3) to that residual list yields 2m_1<=h_1+m_1<=a_1+b_1+1<=2a+1, contradiction.

The penultimate step hits a residual 2 by the penultimate observation, so it hits all surviving residual degrees >=3. The final step hits a residual 1, hence all surviving degrees >=2. Consider a label surviving all three. If d>=4, it is hit in the first step and still has degree >=3, then in the second and still >=2, and then the third. If d=3, it is either missed first and hit second and third, or hit first and then at least once more (if missed second it has degree 2 at the third). If d=2 it is hit at least once, since otherwise it is still 2 at the final step. For leaves the lower bound is zero. Therefore t_v>=min(3,d(v)-1) for all survivors, and the new zero has t_v=d(v)<=3, contributing one extra. Hence E>=1.

The third removed label has residual degree >=3 after the second step, and was therefore hit by that step (its degree just before that step was >=3). Before that decrement its residual degree was >=4, so it was hit by the first step as well. This gives e_HH>=2. For r=3, (2) yields |N(X)|>=h-|R|-1. With A=h-|R|, (1) and the neighborhood bound give
 gamma<=min(A+2,n-A+4)<=floor(n/2)+3.
This completes the proof for all k<=3 when nu=floor(n/2).

### Complement matching deficiency

For completeness the following independently checks the general reduction in Agent 2's proof. If 1<=nu<floor(n/2), choose W by the Tutte–Berge formula in the complement graph: its deletion leaves exactly n-2nu+|W| odd components. In particular there are at least two components, and |W|<=nu (compare their total size to n-|W|). Two vertices from distinct components of the complement-W dominate every vertex outside W in G, including each other. Add one neighbor for each uncovered member of W. If |W|<=nu-1 this gives gamma<=nu+1. Otherwise |W|=nu, so all components are singletons and V-W is a clique in G. By connectivity there is an edge wx with w in W, x outside W; its endpoints dominate all of V-W and w. Add at most |W|-1 more neighbors. Again gamma<=nu+1. If nu=0, G is complete, gamma=2 and k=n-1>=2. Thus deficiency cannot cause a counterexample for any k. Together with the preceding proofs, gamma<=nu+k whenever k<=3.

### Exact minimum order

Use the classical theorem gamma<=floor(2n/3) for connected graphs on n>=3 (Cockayne, Dawes and Hedetniemi, *Networks* 10 (1980), 211–219; also cited by Brigham, Carrington and Vitray, J. Combin. Comput. 34 (2000), 81–96). Every counterexample must have k>=4 and nu=floor(n/2); for n<=26, floor(2n/3)-floor(n/2)<=4, by writing n=6j+s with 0<=s<6. Thus n>=27.

Take a star on p=9 vertices and attach a private pendant path of two edges at each base. The graph has n=27. The nine leaves force nine distinct supports; each support must have either its base or its leaf in the total dominating set. These are disjoint requirements, so gamma>=18, and all supports and bases attain 18. Degrees are (9,2 repeated 17 times,1 repeated 9 times); after the first HH step there are eight twos, and k=1+floor(8/3)+1=4. Its complement has matching 13 by the lemma below. Thus 18>13+4. Exact general minimum is 27. QED.

## Independent review B of the original and sharp tree companion

**Verdict: ACCEPT mathematically, exact pinned blob e3353c3d3e9c417d87f00d113d8c73b9ff0f6cc4.** I reconstructed the claimed family, tree bound, sharpness and general reduction. The original source is WOWII #287, dated March 1, 2007, listed open in the 6 November 2026 PDF, p.167, https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf . Its extracted primary text states gamma_t(G)<=k+overline mu(G), with overline mu the matching number of the complement; G simple connected, order >2; k is the first step in the Havel-Hakimi algorithm after which a zero appears. The PDF screenshot endpoint was inaccessible; I inspected extracted source text and cross-checked the official HTML index (which loses the overline). Both variants are disproved. Scoped searches for the numbered problem, exact HH/total-domination terms and formal-conjectures did not reveal a prior result. This is a bounded favorable priority search, not an exhaustive literature guarantee.

### Counterexample family and complement lemma

For the 2-corona of the p-vertex star, p>=3, degrees (p,2^(2p-1),1^p), first step leaves p-1 twos and 2p ones. Thus gamma=2p by disjoint forced support-neighbor requirements, k=floor((p-1)/3)+2. A nonstar tree T of order n has nu(complement T)=floor(n/2): if a maximum matching is deficient, its unmatched vertices form a clique of T, so there are exactly two (odd n impossible), adjacent in T. Every matched pair's endpoints have complement adjacency to at least one of the unmatched vertices (no triangle in T). If they can be assigned distinct unmatched neighbors, augment the matching. Otherwise both endpoints are adjacent in the complement to exactly the same unmatched vertex, hence adjacent in T to the other. The tree consists of the unmatched edge with all other vertices attached to one endpoint or the other (already n-1 edges). Since not a star, each side has a leaf; match each endpoint to an opposite leaf in the complement and pair remaining leaves, a perfect matching, contradiction. Plain matching of the 2-corona is p+1: at most one base-base edge and at most one edge per support, attained. For complement matching the violation is ceil(p/2)-floor((p-1)/3)-2, positive at p=9 and every p>=11, unbounded.

### Sharp tree bound independently reconstructed

Let T be a nonstar tree; h is nonleaf count, l leaf count, S set of supports, s=|S|, R_0=l-s. Let P be distinct nonsupport bases adjacent to a support of degree 1 in the nonleaf core H, p_0=|P|, U=p_0-R_0. Select S union P. Every undominated vertex in H has at least two neighbors in H outside this selection: a core leaf is necessarily a support, and its sole core neighbor is a support or in P. Form a bipartite incidence graph of undominated constraints and unselected core variables. It is a subgraph of two disjoint copies of the tree H (H bipartite), hence a forest. Root each nontrivial component at a variable; color variables with two colors so each constraint has a child variable of opposite color to its parent variable. Each constraint has >=2 neighbors, so possible. Either color hits all constraints; take the smaller one. This proves gamma<=floor((n+U)/2). Since p_0<=s<=l and p_0<=h-s, n>=3p_0 and this also implies gamma<=floor(2n/3) for trees.

For the HH inequality U<=3k-3, it suffices to treat U>0, maximum >=3 (for paths p_0<=2 and k>=2 except P4 where p_0=0). Mark p_0 disjoint triples, each with a base, a chosen core-leaf support adjacent to it, and one leaf at that support. Track r removed high labels X and survivors Y, e_X,e_Y actual edge counts, c_X=r-e_X and c_Y their component counts. A counts marked bases in X, B counts marked supports in X whose bases are in Y; p_0-A-B marked triples remain intact in Y. Let l_X count original leaves adjacent X; l_X<=R_0+|S intersect X|, A+|S intersect X|<=r.

Contract components in X and Y in T. The resulting tree has c_X+c_Y-1 cross edges, every Y-component incident to at least one, and each singleton Y nonleaf incident to >=2. Thus at most c_X-1 singleton Y nonleaves; singleton Y leaves count l_X. Summing |C|-2 and (#original nonleaves in C)-1 over Y components, respectively, and using each component containing j intact triples contributes >=j to both sums, yields
 2e_Y-|Y| >= p_0-A-B-l_X-(c_X-1),
 h-r-c_Y >= p_0-A-B-l_X.
Each of the B marked removed supports is isolated in X (all its neighbors in Y), so if B<r, e_X<=r-B-1. If B=r, there is one main Y-component containing all p_0 bases and 2(p_0-r) other marked vertices, hence >=3p_0-2r vertices and >=2p_0-r nonleaves, and l_X isolated leaves. In this case p_0>=2, because a removed high core-leaf support has at least two leaves, forcing R_0>=1 and U>0.

If r high steps all precede first zero and the next maximum is <=2, let e_HH count internal decrements. Residual degree sum is 2e_Y-2e_X+2e_HH, so number of residual twos q=2e_Y-|Y|-2e_X+2e_HH. For B<r, above inequalities give q>=U-2r-B-e_X+1>=U-3r+2. For B=r, q>=3p_0-2r-2-l_X>=U+2p_0-3r-2>=U-3r+2. Since k=r+floor(q/3)+1, k>=ceil(U/3)+1.

If first zero is on high step r=k, each surviving original nonleaf has been decremented at least once (otherwise its degree is still >=2 and the final step hitting a 1 must hit it), and the zero contributes one extra. So HH cross edges >=h-r+1. Degree sum on X also gives HH cross edges <= actual cross edges+2e_X=c_Y+r+e_X-1. Thus h-r-c_Y<=r+e_X-2. For B<r, the lower bound above gives U-r-B<=r+e_X-2 and U<=2r+B+e_X-2<=3r-3. For B=r, the main component gives h-r-c_Y>=2p_0-r-1-l_X>=U+p_0-2r-1; e_X=0 and p_0>=2 give U<=3r-3. This covers all patterns and arbitrary ties.

Consequently gamma-nu(complement T)<=ceil(3(k-1)/2) for nonstars. Stars have k=1 and maximum gap 1 (P3 or K1,3). For k>=2 choose p=3(k-1) in the family, giving exactly k and gap ceil(3(k-1)/2). Thus the sharp tree envelope is max(1,ceil(3(k-1)/2)), with minimum tree counterexample order 27. These proofs use no finite searches. I found no mathematical defect in the pinned author's proof. The new general minimum above is a distinct strengthening, requiring independent review if promoted beyond author-level.

