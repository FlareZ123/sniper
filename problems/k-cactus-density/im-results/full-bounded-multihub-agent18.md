# Complete closed classification of the fixed positive J multi-hub endpoint

Agent 18, follow-up to bounded-multihub-agent18.md (blob fd73f13d8a0a17e20e02b396b5a744bca4b8efce, commit 4ea56d604e31a5ffa2f3e03d9c8ff3de1daffbd9). This closes every previously unresolved fixed-parameter case of that theorem, including q=4,J=3. Author-level, independent review and external priority pending; no additional original problem count.

## Theorem

Use q,J,m,r,E*,B,d,a,D,Q_j and the extremal edge-cycle-count cap as in the pinned preceding manuscript. For every fixed q>=2 and J>=1, the unique eventual minimizer, up to graph isomorphism, is as follows.

* If d=2 or 3, use the complete finite table in the preceding manuscript (these are exactly q=2,J=1,2,3; q=3,J=1,2,3; q=4,J=1,2).
* If d=4 and a=1, all q independent hubs have an identical four-element ordinary neighborhood; the ordinary core is complete except for one deleted edge detached from the common neighborhood.
* Otherwise, if d>=4 and a<=d, the ordinary core is complete; q-a independent hubs have the same d-element neighborhood S and a independent hubs have S minus a single label, with all omitted labels distinct.
* If d>=5 and a>d, the ordinary core is complete, the same degree distribution and common S hold, but the omitted labels occur in floor(a/2) doubles and, if a is odd, one singleton. All other labels are unomitted.

Thus there are no unresolved bounded fixed positive J placements. For the last case the maximizing leading-degree anchors are attachments at a double-omission label (and by symmetry equivalent). For the distinct-omission case, if a>0, they are at omitted labels; if a=0, all attachments are equivalent. The exact cap is the forced-forest coefficient expression in the preceding manuscript evaluated at the specified type. The finite table also gives exact caps for d<=3. No effective absolute order cutoff is claimed yet.

## 1. Capacity constraints force at most one paired peripheral component

The preceding excursion-capacity theorem gives b<=a, all ordinary peripheral degrees <=d, at most D excursions on any peripheral edge, and every nontrivial peripheral component of size s loses at least D from its budget sd when D>=3. Since q<=2D, a<2D, there can be at most one such component. If a<D there are none. Otherwise q<2D: for q=2D the identity a=D-J gives a<D. Therefore in the case of a potential nontrivial component, q<=2D-1 and a<=2D-2. For all D>=3 the following excludes every component of size s>=3.

Let A be the number of attachments, h the internal edges. Write the component deficit as sd-A-h<=a-b<=2D-2. The preceding proof showed A<=min(D+s,2D) (also for <=1 terminal, as s<=2D). When 4<=s<=D, the deficit is at least (s-1)(D-s/2)>=3D-6, strictly greater than 2D-2 if D>=5. When D<=s<=2D-1 and s>=4, it is at least D+(s-3)(2D-s)/2. For D>=5 the latter exceeds 2D-2 on the whole interval [D,2D-2]: the concave quadratic has both endpoint values greater than 2D-2. At s=2D-1 equality is the only possibility. For D=4, the only other possibility is s=4 with equality; for D=3, s=4 or 5 with equality. All equality cases require A=2D and a complete internal graph. Each ordinary terminal must have at least A-D=D attachments by the excursion inequality. Thus there are precisely two terminals, each with D attachments. From any attachment at one terminal, at most one attachment at the other shares its peripheral endpoint; each other attachment can be reached along at least two distinct internal paths in the clique (s>=4). Its excursion count is at least 2D-1>D, impossible.

For s=3, necessarily A+h>=D+5. If h=2 the component is a path, A=D+3, and each ordinary terminal has multiplicity three. Put t=A/3>=2. A path edge separating one vertex from the other two is on at least 2t(t-1)>D=3t-3 excursions. If h=3, the component is a triangle and A>=D+2, so every terminal has multiplicity at least two. An attachment at terminal u has at least 2 A_v-1 >=(3/2)A_v excursions to each other terminal v: at most one of v's attachments shares its peripheral vertex; each other can use either the edge or the two-edge route through the third peripheral vertex. Summed over v this is >=(3/2)(A-A_u). For D>=4 this exceeds D, since A-A_u>=A-3>=D-1. For D=3 choose a minimum-multiplicity terminal, giving A-A_u>=ceil(A/2)>=3, again impossible. In these cases there must be >=2 terminals, since A>3.

Hence any nontrivial component in an eventual minimizer is one adjacent pair of hubs, with all others isolated in the peripheral induced graph.

## 2. A paired component cannot minimize (D>=3)

Suppose there is one adjacent peripheral pair, with ordinary neighborhoods S_1,S_2. Let A=|S_1|+|S_2| and z=|S_1 intersect S_2|. The previous strict pair-capacity bound gives A<=D+1=d; its deficit from 2d is 2d-A-1>=D. In particular A>=3, because the total deficit is at most 2D-2. The ordinary attachments of the remaining q-2 singleton hubs plus those of this pair have sum qd-a+b-1. Regard the pair temporarily as one effective object of degree A. The q-1 effective degrees are all at most d, and their total deficit is

    c=(q-1)d-(qd-a+b-1)=a-b-D.

There is a singleton of degree d, because c<=q-1-D<q-2. Fix one such singleton i with neighbor set S_i of size d. Every attachment of i has leading coefficient D.

For an arbitrary set of excursions disjoint internally from i, let N be the number of excursions and let g(u) count those with ordinary endpoint u, with multiplicity. For the Q_2 coefficient at the anchor i-y, their contribution is the sum, over ordinary endpoints w in S_i minus {y}, of 2-1_{y is endpoint}-1_{w is endpoint} for every excursion. Therefore the contribution is at least

    2D N-D g(y)-[2N-g(y)] = (D-1)[2N-g(y)].

For a singleton of degree k, N=binom(k,2), g(y)<=max(k-1,0), giving the bound (D-1)max(k-1,0)^2. For the paired component its excursions count is

    N=binom(|S_1|,2)+binom(|S_2|,2)+|S_1||S_2|-z=binom(A,2)-z.

Choose y in S_i outside the z common terminals, possible since z<=A/2<d. Then g(y)<=A-1 (at most one attachment there). This gives a contribution at least (D-1)[(A-1)^2-2z] for the pair. For any effective degree k<=d, including zero, max(k-1,0)^2>=D^2-(2D-1)(d-k); the difference is the nonnegative integer convexity remainder for k>=1, and the right side is negative when k=0. Summing over effective objects other than i, and subtracting at most 2bD for missing ordinary edges, yields the lower bound

    (D-1)[(q-2)D^2-(2D-1)(a-b-D)-2z]-2bD.

Compare with a feasible pure-core independent-hub graph having q-a identical d-neighborhoods and a single-omission hubs with omission multiplicities at most L=ceil(a/d). This is feasible because a<=q-1<=2D-1<2d. Its maximum Q_2 coefficient is

    (D-1)[(q-1)D^2-(2D-1)a]+(D-1)^2 L.

(The counting identity is proved in the next section.) The paired candidate's excess is at least

    (D-1)[D(D-1)-(D-1)L-2z] + b[(D-1)(2D-1)-2D].

For D>=4, L<=2, 2z<=D+1, the bracket in the first term is at least D^2-4D+1>0, and the b coefficient is positive. For D=3, a<=4=d (if q=6 then a=3-J<=2, otherwise q<=5), L=1 and z<=2. The bracket is positive unless z=2. In that case A=4 and S_1=S_2 consists of two labels; choose y outside these labels. Then g(y)=0 rather than the upper bound A-1, giving an additional (D-1)(A-1)>0. Thus the paired component always strictly loses at Q_2, proving independence for every D>=3.

## 3. Exact degrees and maximum omission multiplicity

Let a'=a-b be the total degree deficit of the independent hubs, and write k_j=d-a_j, sum a_j=a'. At least one hub has degree d because a'<=a<q. Define w_j=max(k_j-1,0). For a degree-d hub i and neighbor y, direct counting of a single optional hub excursion gives the Q_2 coefficient before core deletions as

    C_i(y)=(D-1)sum_{j!=i} w_j^2
             +T_i+(D-1)P_i(y),
    T_i=sum_{j!=i}w_j |S_j\S_i|,
    P_i(y)=sum_{j!=i,y notin S_j}w_j.

For k_j>=1 this is exactly the identity in Section 4 of the preceding manuscript; for k_j=0 the contribution is zero and w_j=0, so the modified formula is valid even for an isolated hub. Let Z be the number of degree-zero hubs. Then

    sum_{j!=i} w_j^2 = (q-1)D^2-(2D-1)a'+C,
    C=sum_j a_j(a_j-1)-Z.

For a'>0 set L'=ceil(a'/d), which is one or two. Since each positive-deficit hub misses at least a_j labels of S_i, some y is missed by at least L' positive-deficit hubs. Select L' of them, in index set U. Since w_j>=D-a_j and

    C>=sum_{j in U}(a_j-1),

we have C+P_i(y)>=L'(D-1). The inequality for C is termwise: for any positive a_j the contribution a_j(a_j-1)-1_{a_j=d} is at least a_j-1, with strict inequality if a_j>=2 (d>=4); for an unselected hub its contribution is nonnegative, strictly positive if a_j>=2. Consequently the bound is strict whenever some a_j>=2, independently of y. If a'=0 the same argument simply uses C=0 and L'=0.

Thus the least possible maximum Q_2 coefficient in the absence of core deletions is

    B_*(a')=(D-1)[(q-1)D^2-(2D-1)a']+(D-1)^2 ceil(a'/d),

with ceil(0/d)=0. Equality forces all deficits zero or one and T_i=0 for every full-degree hub (select the missing-label anchor described above, or any if a'=0). All such full-degree neighborhoods are equal to one S of size d, and each smaller neighborhood is a subset of S missing one label. Equality further requires all omission multiplicities <=L'. Conversely every such omission pattern attains the stated coefficient, and its maximum anchors are precisely those at labels of load L' when a'>0 (or all attachments if a'=0). Ordinary edges and smaller hubs have leading coefficient <D, so cannot interfere.

Restoring the b missing ordinary edges changes Q_2 by at most 2bD at any full-degree anchor. Comparing to the feasible pure-core candidate of deficit a, the minimum possible excess for b>0 is therefore at least

    b G -(D-1)^2 [ceil(a/d)-ceil((a-b)/d)],
    G=(D-1)(2D-1)-2D.

The bracket is <=b for integer b>=1. When D>=4, G-(D-1)^2=D(D-3)>0, so all b>0 lose. When D=3, a<=d, G=4=(D-1)^2. The difference is strict except a=b=1. In that exception Section 4 of the preceding manuscript gives the unique detached deleted edge type, by its strictly smaller Q_3 coefficient. That proof applies unchanged, since a=1<D. This resolves every d=4 case, including a=3,4.

## 4. Exact third-coefficient minimization for a>d

Now d>=5, b=0, and a>d. Every surviving tied Q_2 type has the pure spread structure with omission multiplicities 0,1,2. Let n_2 be the number of labels omitted by two hubs. It satisfies

    a-d <= n_2 <= floor(a/2).

Fix a full-degree hub i and an anchor y of omission multiplicity two, so this anchor maximizes Q_2. We show that its Q_3 coefficient is strictly decreasing with n_2. The third coefficient receives contributions only from one or two optional excursions in the complementary path (larger forced forests have Q-index >=4 or are endpoint-spanning constant terms). For one optional hub, summation over the other endpoint w in S minus {y} depends only on whether this hub is full, omits y, or omits some other label. Those counts are fixed by q,a, since y has multiplicity two.

For two optional hubs, the summed contribution likewise depends on their sizes, whether they omit y, and whether their omitted labels coincide. All category counts are fixed except pairs of small hubs whose omitted labels both differ from y: exactly n_2-1 such pairs have the same omitted label. It remains to compare their two-excursion Q_3 coefficients.

For two distinct unordered edges e,f in the complete d-label set, let W(e,f) be the sum over w!=y of the Q_3 coefficient of complementary paths forcing e,f. By the forced-forest formula, W=0 for e=f. If e,f are disjoint, W/(d-3) equals 4 when y is outside their union, 2 when y belongs to one. Indeed outside gives d-5 endpoint choices of weight 4 and four of weight 2; inside gives d-4 of weight 2, two of weight 1, and one impossible. If e,f are adjacent distinct, W/(d-3) equals 2 when y is outside their three-label path, 1 when y is a leaf, 0 when y is its center. For outside there are d-4 endpoint choices of weight 2 and two of weight 1; for a leaf only d-3 outside choices of weight 1 contribute to Q_3 (the other leaf gives a constant term); for the center no path is possible.

Write v for the indicator of all ordinary unordered pairs and s_l for the indicator of the star at label l. A hub omitting l has pair indicator v-s_l. The summed Q_3 contribution is the symmetric bilinear form with weights W. By permutation symmetry fixing y, the difference between two small hubs with the same omitted label l!=y and distinct omitted labels l,l'!=y is exactly

    W(s_l,s_l)-W(s_l,s_l').

For the repeated star, two distinct edges have center l. Among ordered pairs of leaves, 2(d-2) have one leaf y (weight 1 after division by d-3), and (d-2)(d-3) have neither (weight 2). Thus W(s_l,s_l)/(d-3)=2(d-2)^2.

For distinct stars, split according to use of the shared edge ll'. Using it in both contributes zero. Using it in precisely one contributes 2[1+2(d-3)]. If neither uses it, their other endpoints are in the d-2 labels other than l,l'. Equal other endpoints give 2(d-3) (y as common endpoint contributes zero). Unequal other endpoints give 4(d-3) if one is y, and 4(d-3)(d-4) otherwise. Hence the difference is exactly

    (d-3)[2(d-2)^2-2(1+2(d-3))-6(d-3)-4(d-3)(d-4)]
    = -2(d-2)(d-3)^2 <0.

Increasing n_2 by one therefore strictly decreases Q_3 while preserving Q_1,Q_2. The unique minimizing omission-load multiset has n_2=floor(a/2), with at most one single omission. All labels with double omissions are symmetric, and all patterns with this load multiset are isomorphic. This proves the final branch of the theorem.

## 5. Checks and scope

The d<=3 cases are exhausted by q<=2D and the equation d=ceil((J+binom(q+1,2))/q), so the small-case enumeration from the preceding proof covers all remaining parameter pairs. For d>=4 the proof is analytic conditional only on the pinned macro-peeling reduction; no numerical interpolation or search is used to prove the new phase branches.

The new script sims/full_bounded_checks18.py (blob fb2d7edef6a633cf51f10ae7225a223cd0d2069f) checks 9767 two-pair forced-forest coefficients against the general exact evaluator, 11 repeated-star vs distinct-star differences, and all allowed omission-load types in six repeated-omission parameter examples. All passed. For q=7,J=1,d=5,a=6, the Q1,Q2,Q3 triples for n_2=1,2,3 are respectively (4,180,1632), (4,180,1608), (4,180,1584), exhibiting the strict new phenomenon. For q=4,J=3 the unique type has one four-neighbor hub and three three-neighbor hubs omitting distinct labels, and cap 3Q1+28Q2+22Q3+20. For q=5,J=1,2,3,4,5 the exact caps are respectively:

    3Q1+36Q2+48Q3+48
    3Q1+46Q2+72Q3+73
    3Q1+56Q2+108Q3+112
    3Q1+66Q2+54Q3-240Q4+384Q5+228
    3Q1+72Q2+192Q3+228.

Lean 4.36.0-rc2 accepted nine additional arithmetic lemmas in sims/FullBoundedHub18.lean (blob 6ed22db55e99e2b71b700e46438eb36c235c1736): component-deficit strictness, connected-pair margins, core-deletion jump, triangle bound, and exact omission-star difference and strictness. All report only standard Lean axioms (propext, Classical.choice, Quot.sound). The graph proof is not fully formalized. The complete bounded fixed positive J theorem is a companion result, not a second resolution of original P4.3. Independent review, priority and effective order cutoff remain.

