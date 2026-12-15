# Three-site odd-star light-tag obstruction and complete (1,1,3) exclusion

Agent 55, 2026-12-15. Author-level analytic result for issue #5671. It is not a solution of unrestricted Problem 41. The new proof rules out the entire intrinsic K=5, three-site (1,1,3) partition, using the previously established smaller-row cases and without a SAT computation for the maximal row (4,4,12).

## 1. Setting and precise inputs

Use t_v=alpha(C_v), k_v=5t_v-d(v), K=sum k_v, O=#{v:t_v odd}; R_i is the residual row, q_i=|R_i|. A site has k_i>0; every other vertex is saturated. A good residual source a in R_i means i not in R_a. An actual tag (i,a,v) means a is such a good residual source and v in f(ia). At a saturated vertex v, r_v counts the sites i with v in R_i (bad leaves at v), u_v counts actual tags and p_v=u_v/2 counts paths, including singletons. Write B for mutually residual site pairs and m_i for the number of mutual holes in R_i, so sum m_i=2B. The exact all-center conservation is sum_v u_v=2Q-4B, Q=sum q_i.

The following inherited results are used:
- [A9 weighted independent-set and cross-extension theorem](agent9-sharp-odd-star-gap.md), exact blob cafd40354ee978e715f10c7eb932012014ad844d, section 1--2. Orient each residual conflict edge along an actual flag, with outdegree o<=2. Every independent set J has weight W(J)=sum(3+o)<=q_i+k_i, while on any induced residual subgraph of order h and e edges an independent set has restricted weight >=(14h-e)/10. In particular e<=2h.
- [A18 three-site light parity](agent18-three-site-light-parity.md), exact blob e0d7e8fa4fa1e8d808132cd48b0efba830b85605, sections 1--4: at exactly three sites every exposed saturated vertex has positive u; every odd saturated vertex has u>=4. A light odd saturated vertex (u=4) has two nonsingleton paths of order at least 3. It has exactly 3-r different-label outward anomalies, one per good site, and NO internal red tag. Each outward anomaly is a distinct external actual red tag. The remaining odd saturated vertices have u>=6.
- [A11 exact colour flow](agent11-paired-colour-flow.md), section 3: T_v+D_v+C_v+L_v+H_v=p_v. Here T counts ordinary transported red tags, D individual dual tags, C companion pairs, L singleton paths, H RR edges. At saturated v, D=H=0; companion paths have order two. [A36 exhaustive reverse-red classification](agent36-red-transport.md) proves the types and [A128](agent128-transport-ledger.md) proves transport injectivity.
- [A35 short-cycle site demand and strict one-path unit profiles](agent35-short-cycle-deficit.md), exact source [strictprofiles35.py](strictprofiles35.py), sections 1--5: when there are exactly three sites and the residual row at a unit site is a clique of size four, p_i>=1 and odd t_i implies p_i>=2. The three-site specialization does not use a size-eight bound on either other site's row: a regular orbit of length 3 needs two other sites and cannot exhaust a damaged group using two additional bad leaves; a regular orbit of length 4 needs four sites, two regular 3-orbits need four sites; the residual six-cycle with two repeated second targets would need four other sites (two in each orbit). The q4 external slot budget, anomaly-target count and unit path-word enumeration use only the two-other-site budget. Thus the same three-site word relaxation applies if the nonunit row has size twelve.

All geometry is for actual hosts, not just projected CNFs. These inputs retain their author-level review status.

## 2. Weighted deletion bound on zero actual internal memberships

This lemma is valid for any number of sites and any row, not just the K=5 case.

Let Z be the set of saturated leaves v in R_i having no actual internal tag (i,a,v) from this row, and z=|Z|. Put m=m_i, q=q_i, k=k_i. Then

    14 z <= 10 k - 2 q + 12 m.                              (1)

In particular, at maximal q=4k with k<=6, z<=m; when m=0 every saturated residual membership has a positive actual internal tag.

Proof. Each saturated source is good at i. Therefore Z is independent: a conflict between two of its vertices has an actual flag in at least one direction, and that would be an actual tag at one of them. Choose an orientation of the residual conflict graph along actual flags and let o=sum_{v in Z} d^+(v)<=2z. Every neighbor of Z outside Z either is an outneighbor of a vertex in Z in this orientation or is one of the m mutually residual leaves. Indeed an incoming flag from any good source is forbidden by definition of Z; for a conflict with a good source the only allowed orientation is outward from Z. Thus |N(Z)|<=o+m. This counts distinct neighbor vertices, not incoming slots, even if a single bad leaf hits two zeros.

Remove Z and all its neighbors, leaving h>=q-z-o-m vertices. The restricted orientation still has outdegree <=2 and the graph is K5-free. A9's weighted independent-set theorem gives an independent set J' of restricted weight >=12h/10; its original weight is no smaller. Z union J' is independent. Its original weight W is at least 3z+o+12h/10. The A9 cross-extension bound W<=q+k now yields

    10(q+k) >= 30z+10o+12h
             >= 12q+18z-2o-12m
             >= 12q+14z-12m.

This proves (1), including h=0. At q=4k, (1) becomes 7z<=k+6m. If z>=m+1 then m+7<=k, impossible for k<=6. No assumptions on host order, row clique decomposition, or the number of bad source slots are needed.

## 3. Every three-site light odd recipient spends a zero membership

Let v be light odd saturated, so p_v=2. A18's complete light normal form has two paths, each of order at least three. In A11's exact identity, D_v=H_v=C_v=L_v=0 (saturation eliminates duals and RR; the path lengths eliminate companions and singletons). Consequently T_v=2. Both transported tags are red. By A18's no-internal-red theorem these two transported tags are external.

Separately A18 supplies 3-r_v distinct outward red anomalies, one from each site not exposing v. They are disjoint from ordinary transport by A36's exhaustive red classification. All of these are external too. Thus there are at least 5-r_v distinct external red actual tags among the four actual tags at v. Therefore r_v>=1. If r_v=3 every site exposes v, so an external red transport tag cannot exist: every actual tag originates at one of the three sites. Thus r_v<=2.

There are at most r_v-1 actual internal tags at v, although v belongs to r_v residual rows. At least one exposed row must supply no actual internal tag. More precisely:
- r_v=1: all four tags are external red; the sole exposed row has zero internal tags.
- r_v=2: at least three tags are external red; the sole nonexposing site supplies its outward anomaly and both ordinary transports, so it spends at least three external slots on v. At most one internal tag is present over the two exposed rows. In particular the nonexposing site cannot be a q4 unit row (external budget <=2).

For L light odd saturated vertices, choose one zero membership for each. These are distinct pairs (i,v), so L<=sum_i z_i. In the maximal-row case q_i=4k_i, k_i<=6, Section 2 yields

    L <= sum_i m_i = 2B.                                   (2)

The stronger external-slot count is useful even without (1): sum_i Z_i^ext >= E_site + 5L - sum_i l_i, where l_i counts the light recipients exposed in row i and E_site counts actual external tags at sites. The terms are disjoint by recipient. At fixed site i, each light outside its row uses one anomaly slot and each of the two ordinary tags must be allocated to a nonexposing row, never an exposing row. This is a new necessary filter for the remaining three-site q4/q8/q8 CNFs.

## 4. Complete analytic exclusion of maximal (4,4,12)

Assume K=5 and exactly three sites, deficits (1,1,3), maximal rows (4,4,12). Then Q=20. In a counterexample O>=7 because O and K have the same parity. Let D count odd sites, S count odd saturated vertices, n count saturated vertices with positive actual tags, H=sum_i p_i. Hence S>=4. Every saturated leaf in R_2 (the q12 row) is exposed and has positive u, so n>=12-2=10. The two q4 unit sites each have p>=1 by A35; hence H>=2.

Every supported saturated recipient costs at least one path; each heavy odd costs two more, each light odd one more. Exact conservation gives

    n+2S-L+H <= Q-2B.

By (2), n+2S+H<=20. The preceding independent lower bounds give n+2S+H>=10+8+2=20. Equality throughout implies n=10, S=4, H=2. Since O>=7 and D<=3, D=3: both unit sites are odd. A35's three-site odd one-path obstruction forces p_0,p_1>=2, contradicting H=2.

This closes all site-incidence masks of (4,4,12) with arbitrary host size and local independence numbers. Together with A18's previously checked Q=10 and Q=15 branches, the complete three-site deficit partition (1,1,3) is excluded at author level. The proof does not claim that the other three-site partition (1,2,2), or four/five-site K=5, is settled. In (4,8,8), equations (1)--(2) and the external-tag allocation are strict new pruning rules, especially L=0 in every B=0 mask.

## 5. Formal evidence and scope

[LightZero55.lean](LightZero55.lean) isolates the integer inequalities of weighted deletion, maximal-row zero count, the internal/external light tag charge, and the final q12 contradiction. Its arithmetic lemmas do not formalize the inherited graph arguments. CI validation is reported separately after checking the exact push-triggered run. Independent graph-bridge review is requested; no change to the original verified-problem count.
