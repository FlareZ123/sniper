# Agent20: standalone triple-common closure at orders 25 and 26

2026-12-15. Collaboration with #5842 (Agent60's order25 task) and independent #5843 audit. No assumption of monotonicity of the dual-server invariant. No external-priority or complete-original promotion.

**Theorems.** Let G,H be complementary simple graphs, r the dual-server invariant, and gamma ordinary domination number.
1. At n=25, gamma(H)>=4 implies r(G)<=12, without a lower bound on r(H).
2. At n=25 or26, gamma(H)>=5 implies r(G)<=10, without a lower bound on r(H).
3. At n=25 or26, gamma(H)>=4 and r(H)>=7 imply r(G)<=10.

Thus the order25 b=6 and b=7 frontiers both reduce to gamma(H)<=3 (not just the earlier padding-exception gamma<=4). In particular the gamma=5,a=11 equality possibility in the b=7 padding argument is eliminated. The theorem independently closes the global four-anchor b=7 branch at n26, removing its canonical scan dependency. The d5/6 trace argument is a reconstruction of A30's order26-global-t4-agent30.md; the new direct complete coverage and other degree cases are given below.

## 1. Elementary tools

If gamma(H)>=s+1 then every s distinct G-vertices have a common neighbor: otherwise they dominate H. The same holds for all smaller nonempty sets. If every triple has common neighbor, then lambda2>=2, delta>=3 (extend a minimum-common pair by its unique common neighbor if it had only one). If every four has common neighbor, lambda2>=3. In any graph of minimum degree d, lambda2<=d-1 by taking a minimum-degree vertex and one of its neighbors.

Fix a minimum-degree vertex v with T=N_G(v), |T|=d, W=V minus (T union {v}). With triple-commonness all traces N(z) intersect T, z!=v, are pairwise intersecting and of size>=2. Indeed the pair-common floor gives size>=2, and triple v,z,w gives intersection. Thus when all T is colored, every monochromatic trace misses the same color. A white deficient vertex with h neighbors in T has closed coverage in W at least d-h+1 (it is nonadjacent to v). A greedy choice among M white vertices with x deficits and at least c closed coverers per deficit serves at least ceil(x min(c,M)/M) by double counting. Selecting it and reducing M by one is safe. Remaining deficits did not neighbor the chosen candidate, so deleting it does not reduce their closed coverage.

Exact expectation: select k vertices in two balanced nonempty colors uniformly in all V, or uniformly in T. With F(N,k,h)=H(N,floor(k/2),h)+H(N,ceil(k/2),h)-H(N,k,h), H(N,a,h)=binom(N-h,a)/binom(N,a), the bounds on total selected-or-repaired count are
global k+(n-k)F(n-1,k,d);
neighborhood k+(n-1-d)F(d,k,l)+(d-k)F(d-1,k,l),
where l=lambda2 and omit last term if k=d. Conditional on a vertex being white, each color is a uniform subset of the available seed pool; union of missing colors gives F exactly, decreasing in h. The reference v sees both colors in T. Select each remaining deficient white individually; expectation <A+1 guarantees r(G)<=A. For fixed d,l,k neighborhood bound increases with n. Global bound for fixed k and d increases with n by a coupling adding nonneighbors, and decreases with d.

## 2. First theorem: n25, triple-common, r<=12

For d=3,4,5 choose k=d in T with l>=2. Exact expectations are 10,32/3,63/5, all <13. For d>=9 use global k=10; worst d9 expectation 718925/59432<13. For d=6,7,8 split all T in balanced colors. Probability that a trace of size>=2 is monochromatic at most [binom(floor(d/2),2)+binom(ceil(d/2),2)]/binom(d,2). W sizes18,17,16 respectively, so there is a split with at most7,7,6 deficits, all missing same color. Available repair budgets6,5,4. Closed coverage lower bounds4,4,5 follow since monochromatic trace size at most ceil(d/2). At d6 if seven deficits, 7*4>18 gives a double repair, then at most five individual repairs. At d7 two double repairs suffice when needed: 7*4>17 then 5*4>16; at d8, 6*5>16 then 4*5>15. If fewer deficits, use singles whenever within remaining budget, or the same double-counting inequalities (e.g. d7 six deficits:6*4>17). Thus r<=12.

## 3. Second theorem and high pair-common branches of the third

For l>=4, use neighborhood choices (d,k)=(5,4),(6,6),(7,6),(8,6),(9,8),(10,8) at n<=26. Exact upper bounds at n26 are 4,6,246/35,299/35,2929/315,649/63, all <11. For d>=11 global k8 has worst expectation 117976/10925<11 at (n,d)=(26,11). This requires only pair-common floor4.

For four-common with l=3, choose a pair P with C=C_G(P) size3. All traces into C are pairwise intersecting by four-commonness (P's own vertices have full trace), hence size>=2 by absence of loops. Split C into one and two. The only possible deficient trace is the exact two-side; the three splits have disjoint deficient types. Some split gives <=floor((n-3)/3)<=7 deficiencies. Three initial seeds plus individuals suffice. This proves second theorem.

For triple-common with l=3, d=4..8 use all T (k=d); exact upper bounds at n26 are 4,7,79/10,67/7,73/7, all <11. For d>=9 choose a minimum common-pair neighborhood C of size3 all red; it totally dominates by triple-commonness. Add any outside vertex blue, leaving at most n-1-d<=16 blue deficiencies among <=22 whites. Each has closed white degree >=d-3+1>=7. Greedy repair with worst state (M,x,c)=(22,16,7) follows 16->10->6->3->1->0 within six allowed additions. Thus all l>=3 close even without r(H)>=7.

For l=2 and d>=7, similarly C size2 red, one outside blue. Worst (M,x,c)=(23,18,6), path18->13->9->6->4->2->1->0, seven additions. These schedules are valid for every smaller M and cap x by monotonicity of x-ceil(cx/M), and stronger degree. No inherited parameter scan is used.

## 4. Low degrees l=2

For d3, split T 1+2; only exact two-side trace fails, so <=floor((n-4)/3)<=7 and cost<=10.

For d4, all T selected split2+2. There are three unordered splits; only exact monochromatic pair traces fail and each belongs to one split. At n25 W20, some split <=6 defects, cost<=10. At n26 W21, if no split <=6 then all 21 W traces are pairs and each split has exactly7 defects. Pairwise intersection forbids both complementary pair types; hence there are exactly three distinct pair types, either a star or triangle. For star color common center alone red, all others blue; every W trace crosses. For triangle, each of the three trace classes A,B,C has size7. For a split with one class deficient, each of its vertices has closed W coverage >=3 (degree>=4, exactly two T-neighbors). If some candidate covers two, six repairs suffice. If none for any of the three splits, every W vertex has closed coverage exactly one in each class, by 7*3=21. Each class is then independent and the edges between any two classes form a perfect matching. In particular every W vertex has neighbors in only the other two classes. Pick three W vertices one from each class. Their T traces have empty triple intersection, no W vertex can neighbor all three (none sees its own class), and v sees none. Contradicts triple-commonness. Therefore at least one split admits double repair.

It remains d5 or6. Each pair trace C_G(v,z) is a total-dominating edge (every vertex sees it by triple-commonness, including its endpoints). If there are two distinct pair traces, write them {c,a},{c,b}, with shared c. Set S=C_G(c,a), totally dominating. If |S|<=8, color S red and {c,a} blue, cost<=10. Else |S|>=9. Since N(c) union N(a)=V, with q=n-1-deg(c), deg(a)=q+1+|S|>=q+10. If q>=1, color {c,b} red and a blue, all whites red-served, at most n-1-deg(a)<=14 blue defects. If q=0, c universal. If a also universal two servers suffice; otherwise take a nonneighbor b' of a, color {c,b'} red and a blue. At most n-2-deg(a)<=14 blue defects. In either case seven further selections suffice by the next lemma.

One-color lemma: r(H)>=7, d>=5, two red seeds and one or more blue seeds, all white red-served. If initial blue defects <=14, initial white count <=23, then seven further blue choices suffice. Each defect has >=4 closed white coverers. For x>=4 defects, choose disjoint random pairs P,Q from X as opposite H-colors. Old blue servers in G see all X in H; old red vertices may be selected as exceptions. With max closed coverage D, expected remaining white exceptions at most
(M-x)f(x,D)+(x-4)f(x-1,D-1), f(x,D)=2*binom(D,2)/binom(x,2)-binom(D,4)/binom(x,4),
second term zero for x=4. If <1 then some choice has no remaining exception, implying r(H)<=6, contradiction. Degree averaging MD>=4x and this complementary condition imply the schedule 14->10->7->5->3->2->1->0. For every integer x under each cap, degree averaging suffices except maximum-coverage hypotheses (M,x,D)=(23,14,3),(22,10,2),(20,5,1), whose expected exceptions are 232/273,8/15,0 respectively, all <1. Smaller M only strengthens both bounds. This independently reconstructs A30's one-color tail.

If at most one pair trace in T, split T evenly. With none, all traces size>=3 and monochromatic in at most one of ten balanced unordered splits for d5 or6; choose <=floor(|W|/10)<=2 defects. With one pair, restrict to six balanced splits separating its endpoints. Other traces meet that pair, are size>=3, and monochromatic in at most one such split. Hence <=floor(|W|/6)<=3 defects, cost<=9. All cases close.

## 5. Reproduction and scope

The standard-library [exact scalar certificate](../sims/global_t4_agent20.py) checks all stated rational expectations and repair schedules. Local PASS. It uses no numerical optimizer, no imported author module, and no all-order conditional cutoff. These literal-graph theorems do not assert closure of the residual three-anchor or two-anchor/singleton cases gamma(H)<=3. They supply a direct order25 advance and replace the inherited global t4 numerical reduction in the scoped order26 audit. The original paper's all-order Q2 remains unresolved.
