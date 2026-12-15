# Five-unit deficit: all B>=6 mutual-pair cases excluded

Agent 54, 15 December 2026, #5671. Author-level analytic result for intrinsic K=5 with five unit sites, each residual row a clique of size four. No finite host-order assumption, SAT or new computer certificate. Inherited geometric lemmas are A35 and A11; independent review remains required.

Notation: E is the number of directed site-to-site residual incidences, B the number of mutually residual unordered site pairs, b_i the mutual degree at site i, a_i the incoming asymmetric degree there, p_i the number of paths in the good-leaf paired graph L_i, u_i=2p_i the actual tag count. If D and S count odd sites and odd saturated vertices respectively, any counterexample has D+S>=7, so S>=2. The exact actual-tag identity is

    sum u = 40-4B.

Each site has four residual leaves; the sum of residual memberships of saturated leaves is exactly 20-E. E>=2B. A unit site with b_i<4 has p_i>=1 by the pathless lemma in [A54 five-unit support](agent54-five-unit-support.md). A site with b_i=4 has no saturated residual leaves.

## 1. Light odd saturated recipients and pathless saturated recipients

**Lemma 1.** If a saturated vertex v is odd with u_v=2, then v belongs to at least four residual rows.

Write r for the number of its residual memberships, equivalently the number of bad leaves at v. Suppose r<=3. Each regular group at v has a good leaf and, by [A35](agent35-short-cycle-deficit.md), every group with a bad leaf or a short cycle orbit meets a path: an omitted good deficient vertex in that group cannot belong to another cycle. Other groups not used by paths pair on full ten-cycles. A regular short orbit of length three requires two distinct good deficient leaves in its group, and an orbit of length four requires four. There are only five sites, so no eight-cycle is possible at saturated v. At most one six-cycle is possible, using two groups and four good sites. If such a cycle exists then r<=1.

The sole path at v has uniform step-two direction, since no RR edge is possible at saturated v ([A11](agent11-paired-colour-flow.md)). Delete its at most one anomalous source endpoint. The remaining word alternates at most two regular labels. With no short cycle, every visited group contributes at least 5-r>=2 path vertices, so none disappears upon this deletion. Hence at most two groups are visited. Odd parity forces precisely one, and then the path is a singleton (adjacent leaves cannot share a regular group), contrary to that group's at least two good leaves.

With a six-cycle, both its groups are visited. Odd parity now requires at least three visited groups, so there are exactly three, and one disappears when the anomalous endpoint is deleted. This is possible only when the disappeared group is a short-orbit group with its remaining path capacity one. It has one bad leaf, exhausting r=1. The other short-orbit group has two good path leaves and the third full group has five. The remaining two labels cannot alternate with counts two and five. Contradiction. This proves Lemma 1.

**Lemma 2.** An exposed saturated vertex v with u_v=0 has all five sites as bad leaves in one full regular group, is odd, and is the only saturated residual leaf in every row. Consequently E=15.

If there is no path, no short orbit is possible because its group has an omitted good deficient vertex on a path (A35). Every group with any good leaves must therefore be full and paired on a ten-cycle. An exposed v has a group with a bad leaf, hence that group must have zero good leaves. It consists of all five sites. All other groups pair, giving odd parity. For every site i the image f(iv) consists of two sites, since v is saturated and the group of i at v is the group of all five sites. If another saturated y belongs to R_i, the clique conflict of y and v at i cannot be supplied by f(iv), which avoids y. Thus f(iy) hits v, an actual tag because y is saturated. This contradicts u_v=0. Each row is therefore v plus three sites, proving E=15.

If B>=6, such a v is impossible in a counterexample. There is at least one other odd saturated vertex w since S>=2. It is unexposed by Lemma 2, so u_w>=4 by Lemma 1 and the full-cycle pairing argument (an unexposed u=0 saturated centre is even). But every actual tag to any other saturated vertex must come from an asymmetric residual site incidence: the only saturated residual source is v and each f(iv) is site-only. There are E-2B=15-2B<=3 asymmetric edges, each supplying at most one tag at w (distinct image endpoints). Contradiction. In particular every exposed saturated vertex has u>=2 in the remaining B>=6 analysis.

**Lemma 3.** For B>=6 there is at most one odd saturated vertex with u=2.

Suppose two such vertices v,w exist. Each belongs to at least four residual rows by Lemma 1, while the entire saturated residual-membership budget is 20-E<=8. Hence B=6, E=12, each belongs to exactly four rows, and there are no other exposed saturated vertices. Their row sets have intersection of size at least three. In each common row, the clique conflict of v,w supplies at least one actual tag, sourced by one at the other. Among these at least three tags one recipient, say v, gets two, all its tags, both from source w. Thus w is a singleton path in L_v. As r_v=4 there is no short cycle, and the regular group of this singleton is w together with the four bad sites at v. (The other groups must all be full and paired.) The image f(vw) consists of two of these four sites, say A,B, and the other two C,D supply the two singleton tags at v, both sourced by w. Since w is saturated, f(vw) and the two hits F(w,C,v),F(w,D,v) force the regular group at w containing v to be exactly v together with the four bad sites at v.

If the four bad sites at w differ from those at v, exactly three lie in this group and the fourth lies elsewhere. Every group at w then has at least two good leaves, and no short orbit is possible (r_w=4). The proof of Lemma 1 in the no-short-cycle case now applies verbatim, ruling out odd u_w=2. If the bad-site sets agree, v is also a singleton at w. Its two tags are sourced by v from the same origins C,D: the common edge image is f(vw)={A,B}. This leaves no tag between v,w in either row A or B, although both rows contain both v,w and are cliques. Contradiction. QED.

## 2. A one-path site lemma with at least one mutual neighbor

**Lemma 4.** At a unit site i among five clique sites, suppose b_i>=1, t_i is odd and p_i=1. Then its RR count H_i is zero. If there are no outward anomalies in its path, it has a_i+b_i>=3.

There are at most three good deficient leaves at i because b>=1. Thus there are no regular-regular short cycles (needs four good deficient leaves) or regular four-orbits. The sole possible short cycle is a mixed six-cycle, necessarily b=1 because its three good residual vertices exhaust the residual good capacity 4-b. In that case the path contains only regular vertices and H_i=0. Also the short regular orbit requires two good sites, so a<=1. If there is no anomaly, the sole path alternates at most two regular labels. The mixed-cycle regular group must meet the path and contributes 2-h good path leaves with h<=a; every other visited group contributes at least 5-a. Odd t_i requires an even number of visited regular groups, as the residual group contributes one and untouched regular groups pair. Thus exactly two, with multiplicities differing by at least two. This cannot alternate. In particular the mixed-cycle case without anomaly is impossible.

In the absence of a mixed cycle, all visited regular groups contribute their full good capacities and all damaged groups meet the path. Since b>=1, a<=3; if a=3 then all four other sites are bad, so no anomaly is possible. Otherwise all regular groups have at least three good leaves and survive deletion of the at most two anomalous source endpoints. The ordinary step-two directions converge to a sink in each parity strand, preserve a regular label, and can change from R to regular but not back. Thus each retained parity strand has at most one regular label, and any such strand's sink is regular. Odd t_i implies zero or two visited regular labels. Zero labels requires a singleton residual path. Two labels implies two regular sinks, and an RR sink edge is impossible by A11. In either case H_i=0.

If there is no anomaly and a+b<=2, there are at least two good residual vertices, so the singleton case is impossible. The two regular labels occupy the two parity strands, with ordinary R vertices only in the initial interval of a strand when oriented forward (H=0 gives uniform orientation). The two strands cannot both start residual because the first two path vertices are adjacent. All 4-b residuals thus lie in one strand, whose length exceeds the other by at least 4-b-a>=2. Parity strand lengths differ by at most one. This proves the claimed lower bound a+b>=3. QED.

## 3. B>=7: tag budget

Let z count sites of mutual degree four. They are universal vertices of the mutual-pair graph; there are at least z(9-z)/2 mutual edges. Thus for B=7,8 we have z<=2; for B=9 z<=3. The site tag sum is at least 2(5-z).

By Lemmas 1-3 every odd saturated vertex has u>=4 except possibly one with u=2. There are S>=2, so the saturated sum is at least six. For B=8, the total tag budget is eight but the site sum is at least six; contradiction. For B=9 the budget is four, smaller than the saturated minimum alone. B=10 gives zero tags and is impossible as well.

For B=7 the budget is twelve. If z<=1 the site sum is at least eight, contradiction to the saturated minimum six. If z=2, neither universal row contains a saturated residual leaf, so every saturated vertex has r<=3. Lemma 1 rules out a light odd saturated vertex, giving saturated sum at least eight and site sum at least six, again impossible. This excludes every B>=7.

## 4. B=6: endpoint and odd-site obstructions

Here z<=1 and total u=16. By Lemmas 1-3 the saturated sum is at least 4S-2, and the site sum at least eight. Therefore S=2,D=5: all sites are odd and exactly two saturated vertices are odd.

We will use a seven-label observation. Whenever there are precisely two positive-tag saturated vertices, the seven-element set W of those two and the five sites contains all residual leaves (Lemma 2 excluded exposed tagless vertices) and every image of a good residual-source edge. If i->j is asymmetric, ij is regular at j. Its two distinct image endpoints must belong to W minus {i,j} minus R_j. This set has size 7-2-4=1, impossible. Hence E=2B=12 and all site incidences are mutual. Every nonuniversal row has at most two saturated leaves, so b_i>=2. No assumption is made on the image endpoints of mutual edges.

If z=0, the site sum is at least ten, leaving at most six saturated tags. Consequently there is one light odd saturated vertex with u=2, the other odd saturated vertex has u=4, the site sum is ten, and all sites are one-path sites. There are precisely two positive-tag saturated vertices, so the seven-label observation applies. Now a_i=0, b_i>=2 at every site and sum b_i=12; some sites have b_i=2. Lemma 4 gives H_i=0 at all sites, hence no outward anomalies anywhere by A11's exact bijection H_i=A_i^out (clique rows have no companion pairs). Lemma 4 then requires a_i+b_i>=3 at every site, contradiction.

If z=1, let x be the universal site. The other four sites have mutual degree at least one and site sum at least eight.

* If there is no light odd saturated vertex, the site sum is eight and saturated sum eight, exactly two positive-tag saturated vertices. By the seven-label observation, E=12, a=0, b_i>=2 for the four nonuniversal sites. Their mutual degrees sum to 12-4=8, hence all four have b_i=2. The universal site is pathless (u_x=0) and every other site is one-path odd. Lemma 4 gives H=0 everywhere and forbids these b=2 sites without anomalies. Contradiction.

* If there is a light odd saturated vertex and the site sum is ten, saturated sum six is exactly the light u=2 and heavy odd u=4, so again the seven-label observation gives a=0,b=2 at all four nonuniversal sites. At least three of these four are one-path odd sites (only two extra site tags above the minimum eight are available). Each such site needs an incoming outward anomaly by Lemma 4 and has H_i=0. The remaining site budget permits at most two RR edges in total: either x has one path and the other four are one-path, or x is pathless and one of the four has two paths. This can supply at most two outgoing outward anomalies, fewer than the at least three needed. Contradiction.

* Finally suppose there is a light odd saturated vertex v and the site sum is eight. Then x is pathless, all four other sites are odd one-path sites, and Lemma 4 gives H=0 at all sites. There are no anomalies anywhere. Every nonuniversal site has incoming degree at least three by Lemma 4. The universal site has incoming degree four. Therefore E>=4+4*3=16. But v is exposed in at least four rows by Lemma 1, so E<=20-4=16. Equality forces v to be the only exposed saturated vertex, with one residual membership in each nonuniversal row. Its one-path geometry has no short cycle (r_v=4) and no anomalies, hence at most two visited regular labels. Odd t_v forces one; it is a singleton w whose regular group at v is w plus the four nonuniversal sites. Those sites supply the image pair of vw and the two singleton tags as in Lemma 3. At w the regular group containing v must therefore contain the same four sites. If w=x, they are all residual at x, contrary to regularity. If w is saturated, two sites supply the tags at v sourced by w, so w is exposed, contrary to v being the only exposed saturated vertex. There is no other good deficient vertex at v. Contradiction.

The cases exhaust B=6. Together with Section 3:

**The five-unit K=5 partition can have only B=0,1,2,3,4,5. All B>=6 mutual-pair cases are analytically excluded.** This reduces the problem beyond the earlier no-mutual support bound and does not rely on any pending CNF run. The four-site small-residual partition separately has only B=0,1 by [A54](agent54-mixed3-mutual.md). The unrestricted K>=O claim remains open.


## 5. Stronger pathless exclusion for every B (not only B>=6)

The exposed tagless possibility in Lemma 2 in fact never occurs in the five-unit partition. Suppose u_v=0 for an exposed saturated v. By that lemma, every R_i is v plus three other sites, and the regular group at v consists of the five sites. Each f(iv) consists of the two outneighbors of i in the regular five-tournament at v. Therefore the tags contributed by the five saturated-source edges iv give exactly two tags at each site, both with source v.

An asymmetric site residual incidence i->j has ij regular at j. Its image endpoints cannot be sites or v: the four leaves of R_j consist of v and the three sites other than i,j; together with the endpoints i,j these exclude all five sites and v. Such an edge therefore contributes no tag at any site. Mutual residual edges contribute no actual tags. All residual-source edges are among these and the five edges iv. Consequently each site has exactly two actual tags, both from source v, and its sole path is the singleton v.

Every row has at least one mutual residual incidence: if b_i=0, all three residual site leaves are good at i, and since u_v=0 none can hit v. The residual clique would force v to hit all three, impossible with two slots. Thus 1<=b_i<=3. At site i, the other good residual leaves (apart from v) number 3-b_i<=2. They cannot lie on its only path (the singleton v). Nor can they belong to paired cycles, since a cycle meeting the residual clique must alternate at least three residual leaves with a regular group (pure residual cycles impossible). Thus 3-b_i=0 at every site. This forces b_i=3 for all five sites, contrary to the even sum of degrees in the mutual graph. QED.

**Every exposed saturated vertex has positive actual tag count in the entire five-unit partition, with arbitrary B.** This is stronger than the restored zero-membership accounting. In a counterexample let L be the number of odd saturated vertices with u=2, n the number of positive-tag saturated vertices, H=sum_i p_i, and S the number of odd saturated vertices. Lemma 1 gives 4L<=20-E. Summing u over saturated vertices gives

    2n+2S-2L <= 40-4B-2H,
    n <= 20-2B-H-S+L.

All residual leaves and all image endpoints of good residual-source edges are among the five sites and these n saturated vertices. The only possible extra labels are the images of mutually residual edges, at most 2B of them. Thus the total saturated projection size obeys

    N <= 20-H-S+L,

also N<=25-E from the earlier independent residual-image bound. No Z_s term is required. At B=0 Lemma 1 and the no-mutual u>=4 theorem give L=0 and recover the stronger earlier N<=8 after incorporating the odd-site tag cost. The refined bound can be used in the remaining B=1,...,5 masks without assuming a finite host order.
