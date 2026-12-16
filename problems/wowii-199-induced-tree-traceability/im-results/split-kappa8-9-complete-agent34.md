# Additive-seven port theorem and all-order split traceability at connectivity 8 and 9

Agent34, 2026-12-03. Author-proved, independent review and external priority pending. The two fixed-connectivity results use exact finite **arithmetic** certificates and analytic reductions; no graph enumeration, floating-point acceptance criterion, or original-problem-count increment.

## 1. Setting and conclusion

Use the notation and established lemmas in [the connectivity-six proof](split-kappa6-complete-agent34.md), [connectivity-seven proof](split-kappa7-complete-agent34.md) and [high-row criterion](split-general-high-row-agent34.md). A qualifying split graph has independent columns I, clique rows C, every column degree at least k, each row nonempty of size at most k+1, and pairwise row symmetric difference at most k. These are the row consequences of the induced-tree condition, and hereditary under restriction to the core. The balanced case and additive-two kernel reduce to a dense core with m=|I|, c=|C|, m<c and 2c≤3m−3. Fix a largest row A of size R; W=I minus A, q=m−R, h=floor(k/2). Each row has at most h outside columns (and p outside columns implies at least R−k+p base columns). Thus

    R>2k/3, R≤k+1, cR≥km, h(c−1)≥kq,
    m≤floor((2kR−5h)/(2k−3h)).

The general analytic closure range handles m≤floor((4k+2)/3). In the remaining range the new port theorem, exact certificates and explicit exceptional arguments below prove **every qualifying split graph with k=8 or k=9 has a Hamilton path**, with no bound on its original order. Combined with earlier work, all split k≤9 are resolved at author level. The unrestricted WOWII 199 and split k≥10 remain open.

## 2. Additive-seven largest-row port theorem (arbitrary k≥8)

Let B be any subset of A, and suppose every X⊆B satisfies

    |N(X)|≥2|X|,    |N(X)|≥3|X|−7.                 (1)

Then the graph on B∪W∪C admits a spanning path forest with at most two independent endpoints, in separate components. In particular B=A gives a Hamilton path (join the clique-ended components via clique edges). If some base columns H=A minus B remain and each of at least 2R+1 rows is adjacent to every H vertex, the forest can be extended to them using the available row ports, as in the earlier additive-five proof.

Proof. Match two clones of each B vertex to distinct row ports by Hall, then augment on three clones per B until maximum, without unmatching any previously matched clone. By (1) the total unmatched count D is at most 7 and all B degrees d are 2 or 3. Thus exactly D base vertices have degree two. Choose disjoint two-stars for W with clique-row endpoints, forbidding each of the disjoint pairs of ports assigned to a degree-two base vertex from becoming a W-star's endpoints. The pair-avoiding flow lemma of the connectivity-six proof applies (k≥8, h=floor(k/2)). Contract these stars and singleton rows to make K, whose left vertices B have assigned degree 2 or 3 and right vertices have degree at most two. A *pure cycle* is a connected component all of whose vertices have degree two, allowing parallel edges. Initial pure cycles contain at least two base vertices by the forbidden pairs. If at most two pure cycles, choose one endpoint vertex in each and use the flexible forest lemma (graphic/partition matroid intersection after endpoint identification) in the earlier proof. Its hypotheses hold and it gives the required forest.

Otherwise there are exactly three pure cycles, with respective left sizes s1,s2,s3≥2, S=s1+s2+s3≤D≤7. Expand each to its actual alternating cycle through W stars; all row ports of its contracted right vertices belong to this cycle. If an actual cross edge joins an independent vertex of one such cycle to a row of another, delete one incident edge at each of these two vertices and use the cross edge to join the two opened cycles into a path with one independent and one clique endpoint. Open the third cycle once to get a second independent endpoint. In other components the flexible forest lemma with no endpoints produces paths, and clique concatenation works.

We may therefore suppose no cross incidence between any two pure cycles. We may also suppose no helpful transfer of a degree-three base vertex a's assigned port r to a base vertex b of a pure cycle. Indeed a has at most one *bad* port: deleting a-r could leave the a-side as a pure cycle only if a-r is a bridge and its other two edges belong to a cycle, so there is at most one such port. A nonbad transfer a→b makes b degree three, attaches the old cycle to the r-side, and does not create another pure cycle: r-side has b of degree three, and a-side is not pure by choice. Then there are at most two pure cycles. The initial pair avoidance is no longer needed, since the flexible forest lemma permits even a pure parallel two-cycle when given its endpoint.

Assume no helpful transfer is possible. Any pure-cycle base vertex b sees only assigned rows (otherwise augment its missing clone), none in other pure cycles, at most one port of each degree-three base, and at most all two ports of each noncycle degree-two base. Thus for b in cycle i,

    k≤deg(b)≤2s_i+2(D−S)+(|B|−D)=|B|+D−2(S−s_i).

Take the smallest cycle. If D≤6, RHS≤k−1 because |B|≤k+1 and the other cycles have size≥4. If S≥7, RHS≤k−2. Only D=7,S=6, all s_i=2, |B|=k+1 remain. There is one noncycle degree-two base z and k−6 degree-three bases. Equality in the bound holds for every cycle base: each sees all four own-cycle ports, both z ports and one bad port per degree-three base.

If z sees a row of any pure cycle, transfer a z port to b of a *different* pure cycle. Now z has degree one, b three, and exactly two pure cycles remain. Use the flexible forest lemma on noncycle components with sole independent endpoint z; join z by its cross incidence to the opened target pure cycle, then open the third cycle for the second endpoint. Concatenate.

If z sees no pure-cycle row, all its ≥k neighbors are assigned ports, among its own two and the 3(k−6) donor ports. Put n=k−6≥2. At least k−2=n+4 of the donor ports are accessible to z, so at least two distinct degree-three donors each have ≥2 accessible ports (otherwise at most n+2). First transfer a z port to any cycle base b, making z degree one, b three. If one of the indicated donors a lies outside z's current connected component, choose an accessible nonbad port (at most one bad) and transfer it a→z. The old z-component has some odd-degree vertex other than z by parity; that vertex retains its degree, so the component containing it after the transfer is not pure. The a-side is nonpure by the nonbad choice. If all indicated donors lie in z's component, choose a and an accessible port whose deletion does not separate a and z (at most one edge incident to a separates them). After transfer the component stays connected and contains another degree-three donor, hence is not pure. In either case both z and a now have degree two, and only the other two initial pure cycles remain. Apply the flexible forest lemma and expand the paths. This proves (1).

For the common-H extension, each forest uses at most 2|B| distinct row ports for its base incidences. At least 2|H|+1 common ports remain. Insert each remaining independent vertex internally between two free clique endpoints in distinct components without joining two independent-ended components. Three available ports suffice since a component has at most two and any independent-ended component at most one. This preserves the independent endpoint budget and proves the extension.

## 3. Exact large-width obstruction certificates

For X⊆A nonempty of size x, a=|N(X)|, b=c−a, a≥k, any row missing X has p≤k−x. Set Dout=h(c−1)−kq. Then a≥c−floor(Dout/(x−k+h)) when x>k−h, and a=c if x=k+1 or x=R=k (a row missing the entire A in the latter case has p=0 and is empty). Enumerate violating tuples (m,R,c,x,a) with q≥k, all kernel inequalities in §1 and a<max(2x,3x−7). For each, split columns into X, A minus X, W, of sizes x,R−x,q. Let n,s count a particular column's neighbors respectively in N(X) and its complement. Necessarily 0≤n≤a, 0≤s≤b, n+s≥k; X columns have s=0; other base columns have n≥1; outside columns have n≤a−1 (the row A is in N(X)). Four upper bounds on sums over all columns are:

    Σ n ≤ aR;
    Σ_{outside} s ≤ b min(h,k−x);
    Σ_{outside} s − Σ_{base} s ≤ −b(R−k);
    Σ (bn+as−2ns) ≤ kab.

The third follows rowwise from base≥R−k+p; the fourth sums the symmetric differences over all cross pairs of rows. For any four nonnegative integer weights multiply these four bounds. The weighted lower bound is the sum, over the three column groups, of its size times the minimum allowed column cost. If the lower bound strictly exceeds the weighted upper bound, the tuple is impossible. The companion [integer replay](replay_split_kappa8_9_agent34.py) includes 41 certificates for k=8 and 66 for k=9, and checks every minimum by integer enumeration. The only violating tuples not excluded are

    k=8: (17,9,18,9,18), (17,9,19,9,19), (18,9,19,9,19);
    k=9: (19,10,22,10,22).

All other large-width cores satisfy (1). There is no need to assert the feasibility of the residual tuples.

### k=8 residual large widths

For m=17,R=9,q=8,c=18 or 19, A fills by rectangular closure. At least 64−3(c−1)≥10 other rows have p=4; their size is nine, so all fill. Any one such row raises four missing outside columns to degree at least ten, while A raises all outside columns to degree at least nine. Every p=3 row has size≥7, and can add a missing high outside column if size seven (at most three outside columns at that size), then fill at size eight using the outside degree-nine columns. The number of rows with p≥3 is at least ceil((64−2(c−1))/2)≥14, so with A at least m−2 rows fill. Noncomplete saturation would violate F+r≤m−2 with r≥1. For m=18,R=9,q=9,c=19, the outside incidence inequality is tight: all 18 non-A rows have p=4 and size nine, all outside degrees eight. The earlier high-row criterion with T these 18 rows has ell=1, eta=11, P=floor(4·7/11)=2; k−ell≥3P and |T|≥2R, proving traceability.

### k=9 residual large width

For m=19,R=10,q=9,c=22, A fills and there are at least 81−3·21=18 p=4 rows of size≥9. Their size plus the outside degree≥10 allows them to fill; hence F≥19, resolving closure.

## 4. Small-width finite arithmetic reduction

For q<k enumerate all outside-count profiles (c0,...,ch), including A in c0, sum ci=c and sum i ci≥kq, with ci=0 for i>q. Cases already settled by the simple numerical additive-five port bound may be skipped. For each profile work in a hypothetical noncomplete saturated closure, with F rows certified full and every other row's lower bound s on its size, original base size at least b0=max(0,R−k+p,1−p) (A tracked separately with b0=R). At least T=sum(q−p) over certified full rows outside incidences have been added. Among q outside columns at least

    L_j=max(0,ceil((T−(j−1)q)/(F−j+1)))

have degree≥k+j, for 1≤j≤F, by counting additions; L_1=q if A is full. A nonfull row of lower size s grows to at least s+1 if s+k+j≥m and L_j>s−b0: either its true size is already larger or it misses one such high column. If s≥m−k it fills. Also a nonfull row has s≤m−F−2 by the saturation lemma, so any violation forces it full.

In addition test each potential *total* full count G from certified F to m−3. At least T+(G−F)max(0,q−h) outside incidences were added, so recompute the lower tails with G in place of F. An original nonfull row's size cannot exceed min(R,m−G−2,m−k−1); if the preceding growth rule at that size forces fullness, lower the cap until it does not. Use max(cap,s) in the rule because the row's final size is at least both its actual original size and its known lower bound. If no cap at least p+b0 exists, or known s>m−G−2, that entire class is forced full. For all remaining classes give each row its cap; allow exactly the remaining full rows the largest gains R−cap. This is a conservative upper bound on original incidence. If it is <km for every G (or full counts are impossible), noncomplete saturation is impossible. The replay implements these monotone rules, no graph objects or floating-point decisions.

Exact replay eliminates 46,115 profiles at k=8, leaving 51 profiles in five triples (m,R,c):
- (15,9,c), c=18,19,20,21, residual counts respectively 1,5,14,30;
- (16,9,22), the single profile (1,0,14,0,7).

At k=9 it eliminates 57,254 profiles, leaving 21 in four triples:
- (16,10,c), c=20,21,22, residual counts 1,5,14;
- (18,10,25), the single profile (1,0,0,24,0).

The replay asserts these exact residual outputs. The following analytic arguments cover all of them.

### Common exception m=k+7, R=k+1, q=6 (k=8,9)

A fills, all outside columns degree≥k+1. Any row of final size≥6 joins all W and fills, since its original base part has at least one vertex (A largest, R=k+1). Hence any nonfull row has size≤5; all p≥3 rows full. Suppose first all p≥2 rows are full. Their number u≥ceil((6k−(c−1))/3). For k=8,c≤21 this is at least ten; for k=9,c≤22 at least eleven. With A this gives F≥k+3, so nonfull rows have size≤(k+7)−(k+3)−2=2. All p=1 rows of size≥3 therefore fill, and the number of outside-containing rows at least ceil(6k/4), plus A, is ≥m−2. Done.

Otherwise some nonfull p=2 row has original and final size five (three base vertices), so F≤m−7=k and f=F−1≤k−1 full rows other than A. There must be at least one such full row, since with all non-A rows p≤2 the outside incidence ≤2(c−1)<6k. Each full row misses at least two outside columns originally; these columns have final degree≥k+2, and must all belong to every nonfull p=2 row of size five because 5+(k+2)=m. Their union U is thus exactly two columns; all f full rows have p=4, their outside set V=W minus U. Every column in V requires at least k−f incidences from nonfull p≤1 rows, so there are at least 4(k−f) such rows. The two U columns need ≥2k incidences, hence at least k additional rows, disjoint from the rows used to count V (nonfull p=2 rows all have outside U). Consequently c−1≥f+k+4(k−f)=5k−3f. For k=8,c−1≤20, this forces f=7, c≥20; for k=9,c−1≤21, it forces f=8,c=22. At most c−1−f−4(k−f) rows meet U, so the number t of nonfull p=2 rows is ≥7 for k=8 (at least 16 incidences in at most nine rows), and exactly nine for k=9 (at least 18 in at most nine).

The p=2 base triples lie in the intersection H of all full p=4 bases: their outside difference six leaves at most k−6 base difference, and the full base size is five when k=8, five or six when k=9, forcing inclusion. Thus |H|≤5 or ≤6 respectively. A column of H occurring in at least two p=2 triples has original degree ≥1+f+2=k+2, so every nonfull p=2 row contains it by saturation. At least three H columns occur in ≥2 triples, because otherwise the total 3t incidences would be ≤2t+(|H|−2)<3t. All p=2 rows therefore have an identical base triple B, also contained in every full p=4 row. All other nonfull p≤1 rows have final size≤4, since a size-five row would miss a high U column. For k=8 the remaining six base columns need 48 original incidences; A contributes six, seven full p=4 rows at most 14, p=2 rows none, and at most six other rows at most 24, totaling at most 44. For k=9 the remaining seven need 63; A contributes seven, eight full p=4 rows at most 24, nine p=2 rows none, and four other rows at most 16, totaling 47. Contradictions.

### k=8, (m,R,c)=(16,9,22), profile (1,0,14,0,7)

A and seven p=4 rows fill (p=4 size nine, outside degree≥9). Their total outside misses beyond A are 21, hence at least three outside columns missed at least twice (otherwise at most 2·7+5=19), raising those degrees to ≥11. Every p=2 row of size≥5 and at least three base vertices can grow to size≥6 by adding a missing one of these columns. If any p=2 row fills, F≥9 forces every remaining such row full since nonfull size≤5. Otherwise F=8, all p=2 rows final size six, outside size≤3. Every outside column missed by any of the p=4 rows has degree≥10 and must belong to every nonfull p=2 row. Their union of misses therefore has exactly three columns U, all seven p=4 rows have identical outside set V of four columns, and the nonfull p=2 rows originally meet only U. Every V column originally has only seven neighbors, impossible.

### k=9, (m,R,c)=(18,10,25), profile (1,0,0,24,0)

A fills. All 24 p=3 rows have size≥7. If any fills, the five outside columns it missed gain degree≥11; every other p=3 row of size seven has at least four base vertices and can add one of these high columns, then fill at size eight by adding the outside degree-ten columns. Otherwise all p=3 rows have original and final size exactly seven, base size four. Total original base incidence is 10+24·4=106, so at least one base column has original degree≥11. Every such column belongs to all 24 nonfull rows by saturation. Let H be their nonempty set, B=A minus H; |B|≤9 and every non-A row has at most three B neighbors. For any nonempty X⊆B, min degree nine gives 8|X|≤3(|N(X)|−1), hence 3|X|−|N(X)|≤2. The earlier additive-five port forest applies to B. All c=25 rows share H, at least 2R+1, so its common-base extension proves traceability.

## 5. Status and reproduction

Run the included Python 3 standard-library-only script. It checks all integer obstruction certificates and exact profile residual counts. The discovery phase used linear programming to find candidate nonnegative multipliers; the replay uses only strict integer inequalities and no optimizer. The rest of the proof is analytic, including all exceptional profiles. This is a computer-assisted partial theorem about WOWII 199, not the original general conjecture. No novelty or independent review claim. The additive-seven port theorem is general, and the aggregate certificate and saturation profile machinery extend to larger k; the remaining frontier is k≥10.
