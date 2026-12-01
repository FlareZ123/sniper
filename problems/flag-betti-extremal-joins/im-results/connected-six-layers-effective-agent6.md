# Exact connected flag-Betti layers and an effective range above 2n

Agent 6, 2026-12-01, Issue #762. New analytic companion, independent of the existing global six-layer proof. All coefficient fields; no computational hypothesis. Independent nonauthor review and scoped novelty remain pending; no additional original-problem count. In particular this does not change the priority HOLD on the three original Beers–Botnan conjectures.

## 1. Statements

Let H be a simple n-vertex graph with q edges, I(H) its independence complex (the flag complex of its complement), and B(H)=dim H_1(I(H);F) over any field F. Write M(n,q) and M_c(n,q) for the unrestricted and connected-H maxima. Put q=2n+e, where e is an integer. Define

- b=max{r>=1 : binom(r,2)<=n+e+2}, t=max{r>=1 : binom(r,2)<=n+e+1}.
- c_p(n,r)=binom(r+1,2)+p(n-r-1)-binom(p+1,2).
- R=max{r>=2 : c_2(n,r)<=q}, or equivalently R=max{r>=2 : (r+1)(r-4)/2<=3+e}.
- eta=1 if q=c_2(n,R), 0 otherwise; T=R-eta.

**Theorem A (six connected layers).** In every row below the exact connected maximum is max(t,C_c), where t uses e=-d. The existing Agent 3 global theorem gives max(b,C_g) in the same range; the connected penalty and all join-existence comparisons are now explicit.

| d | minimum n | C_c=2T | C_g=2R |
|---|---:|---:|---:|
| 5 | 7 | 4 | 6 |
| 4 | 13 | 6 | 6 |
| 3 | 17 | 6 | 8 |
| 2 | 21 | 8 | 8 |
| 1 | 25 | 8 | 8 |
| 0 | 29 | 8 | 10 |

Thus for n>=29 both global and connected optima are known for every admissible q<=2n (connected q>=n-1), using the earlier Critic and Agent 39 ranges. Theorem A settles the six-layer connected frontier in #762, including the tight-cost layers d=0,3,5.

**Theorem B (effective positive-surplus range).** For every integer e>=0 set k=floor(T/2)+1 and

    S=max_{k<=r<=T} floor((2e+5+r(r+1))/(2r-4)),
    N(e)=2e+2S+13.

Then for every n>=N(e),

    M(n,2n+e)=max(b,2R),
    M_c(n,2n+e)=max(t,2T).

There is always a disconnected extremizer. Connected extremizers exist iff these two explicit numbers agree. This strengthens the earlier noneffective eventual linear-density theorem in its p=1,2 sector: N(e)=2e+O(sqrt(e+1)), reaching densities approaching 5/2 from below (e.g. every fixed 2<=alpha<5/2 for all sufficiently large n). Example thresholds e=0,1,2,4,5,9,10,20,50,100,1000 are respectively 29,33,37,45,39,51,55,77,145,255,2131. The threshold is sufficient, not claimed sharp.

A separate useful theorem valid without a large-n hypothesis: for e>=-5 and connected H with a degree-one or degree-two vertex, B(H)<=max(t,2T). The bound is exact within that class whenever the two sharp constructions below fit.

## 2. Elementary homology and cost

Let rho(J)=dim reduced H_0(I(J);F), zero for the empty graph. For nonempty J, it is the component count of its complement minus one. For rho(J)=r>=1 on s vertices, J is connected, contains K_(r+1), and

    e(J)>=r*s-binom(r+1,2),  min degree(J)>=r.

This follows from the partition into r+1 complement components: every cross-component edge is in J; cross-edge count is minimized with r singleton components. Equality forces precisely this multipartite graph (up to arbitrary permutation of the singleton parts; there are no additional within-part edges). For r=2, equality has at least two vertices of degree two, including when s=3.

For a connected H containing an induced connected J of positive rho=r, contracting J gives at least n-s other edges, hence q>=n-1+binom(r,2), so r<=t. The same bound holds when H merely contains a clique of size r+1. Deleting a vertex x gives B(H)<=B(H-x)+rho(H-N[x]) by the relative cone-link sequence. If x has a leaf neighbor, I(H-x) is a cone and B(H)=rho(H-N[x])<=t.

## 3. Exact degree-two formula (not just a deletion upper bound)

Suppose v has exactly two H-neighbors x,y. Set U=V(H)-{x,y}, A=U-N_H(x), B=U-N_H(y), a=|A|, h=|B|, i=|A intersect B|, epsilon=1 if xy is an H-edge and 0 otherwise. Write G=overline(H). Since G[U] has universal vertex v, its flag complex is a nonempty cone. Relative homology modulo this cone computes H_1(I(H)) exactly, by the long exact sequence.

In relative degree zero the generators are x,y. Orient all edges x-u, y-u (u in U) outward from x,y, and xy from x to y when present. The triangles xuu' and yuu' identify the corresponding edges within each component of G[A], G[B]. These, and the triangles xyu for u in A intersect B when xy is in G, exhaust the relative 2-boundaries. If epsilon=1, each component of G[A] gives one generator with boundary -x, each of G[B] one with boundary -y. Thus B(H)=rho(H[A])+rho(H[B]).

If epsilon=0, let z denote the xy edge. Replace each y-edge component generator f by f+z, so both x- and modified y-edge generators have boundary -x. For u in A intersect B the xyu triangle identifies the two generators meeting at u. The equivalence classes are exactly the components of F, the graph on A union B with edges E(G[A]) union E(G[B]). After quotienting by 2-boundaries there is one generator per component of F, plus z with boundary y-x. If F nonempty the boundary rank is two; if empty it is one. Consequently

    epsilon=1: B(H)=rho(H[A])+rho(H[B]);
    epsilon=0: B(H)=max(0, number of components(F)-1).

This is field-independent and applies to arbitrary H with a degree-two vertex, even disconnected H. The edge count is exactly

    e(H[U])=a+h+4+e-epsilon.                         (1)

## 4. Degree-two upper bound, including exact-cost penalty

Assume H connected and e>=-5, so R>=3. First take epsilon=1. If either summand in the exact formula is zero, use the connected cost bound t. Otherwise H[A],H[B] are connected. Suppose rho(H[A])=r>=2. If A,B intersect, contracting A in H[A union B] gives e(H[U])>=e(H[A])+h-i. Thus

    e(H[U])-a-h >= (r-1)a-binom(r+1,2)-i
                 >= (r-2)a-binom(r+1,2)
                 >= (r+1)(r-4)/2 = f(r).

If disjoint, e(H[U])>=e(H[A])+e(H[B]) gives instead e(H[U])-a-h >= f(r)+r. Since (1) gives budget 3+e, both ranks are at most R (f increasing for r>=2 except the immaterial first tie).

When eta=1 and r=R>=3, the intersecting estimate must be equality throughout. Hence a=R+1, A subset B, H[A] is a clique, and all edges outside H[A] in H[U] number h-a. Contract A in H[B] retaining parallel edges; this is a connected multigraph with h-a+1 vertices and h-a edges, hence a tree. If B-A nonempty, it has a leaf outside the contracted A, of degree one in H[B], contradicting rho(H[B])>=2. If B=A, no edges leave A in U and neither x nor y is adjacent to A; H is disconnected. Thus a rank R at exact cost can coexist only with a rank at most one. Since R+1<=2(R-1) for R>=3, we get B(H)<=max(t,2T) for epsilon=1.

Now epsilon=0. Let K=number of components of F; if K<=4 the desired bound holds since 2T>=4. Write P=A-B, Q=B-A, C=A intersect B. Every component of F either meets C, or is wholly P or wholly Q (no P-Q edges). Let p,q0,c count these three types (pure P, pure Q, meets C), so K=p+q0+c. Choose one representative of each component, from C when possible. All cross-component representative pairs are H-edges except pairs of types pure P and pure Q. Thus there are binom(K,2)-p*q0 forced edges on representatives, whose total contribution to a+h is K+c.

If p+c>=2 and q0+c>=2, each extra P or Q vertex has at least one forced edge to representatives of other components in its own set A or B. Each extra C vertex has K-1>=2 such edges. These distinct edges compensate the extra contribution of those vertices to a+h. It follows that

    e(H[U])-a-h >= binom(K,2)-K-c-p*q0
                 >= binom(K,2)-K-floor(K^2/4) = g(K).

The last step uses c+p*q0<=c+(K-c)^2/4<=K^2/4 for K>=4 and 0<=c<=K. The function g strictly increases for K>=4. If eta=0, (1) gives budget 4+e<=f(R+1), but g(2R+2)=(R+1)(R-2)>f(R+1). Hence K-1<=2R. If eta=1, the budget is f(R)+1, while g(2R)=R^2-3R>f(R)+1 for R>=3, so K-1<=2R-2.

If p+c<=1 (the other case is symmetric), there are three possibilities. When p+c=0, all K representatives are in B. When c=1,p=0, again all are in B. In both cases H[B] contains K_K, and the connected cost bound gives K-1<=t. When p=1,c=0, A and B are disjoint, v outside both, so a+h<=n-3 and at least n-1 H-edges are incident to x or y by (1). The K-1 pure-Q representatives form a clique of size K-1 in B, disjoint from those incident edges. Therefore q>=n-1+binom(K-1,2), giving K-1<=t. This proves the claimed degree-two theorem in every case.

## 5. Degree-three bounds and six-layer refinements

For a degree-three vertex v, delete its three neighbors in any order. For the deletion of x let J be its residual link graph, r=rho(J), s=|J|, and j the number of earlier deleted neighbors that were H-nonneighbors of x (0<=j<=2). Then deg_H(x)=n-s-1-j, and B(H)<=sum of the three ranks since v becomes isolated. Assume minimum degree at least three. Total degree excess above three is n+2e. For any r>=2 put w=e(J)-[rs-binom(r+1,2)]>=0 and o=number of edges from J to its complement (o>=1 by connectivity). Sum the excess over x and J only:

    (2r-4)s-r(r+1)+o+2w <= 4+j+2e.                   (2)

The slack is exactly the excess at other vertices. For r>=3, s>=r+1 gives r^2-3r<=2e+9. Also

    s <= floor((2e+5+r(r+1))/(2r-4)).                (3)

For e=-d with d=0,1,2,3 and the listed thresholds, (2) rules out r>=5; for d=3 even r=4 is impossible. When r>=3, (3) gives s<=8-d (for r=4, s<=floor((25-2d)/4)<=8-d whenever feasible). Such a deleted x has degree >=n-11+d. Two distinct such vertices would force total excess >=2(n-14+d), impossible when n>28-4d. Therefore for d=0,1,2 the sum of ranks is <=4+2+2=8; the listed thresholds 29,25,21 satisfy this condition.

For d=3, improve the naive 3+2+2 bound. If a rank-three residual J exists, its x is the unique vertex of degree >=n-8: s<=5, deg(x)>=n-8, and two vertices this large would require excess >=2(n-11)>n-6 for n>=17. If J has a vertex y of degree three, y is H-nonadjacent to x. Delete the three neighbors of y instead. None is x, and rank >=3 would require degree >=n-8, so all ranks are <=2. If every vertex of J has degree >=4, its excess above three is >=s. Since r=3, it is exactly 3s-12+2w+o. Thus 2w+o>=12-2s. Inequality (2) says 2w+o<=10+j-2s, forcing j=2 and equality, with zero excess at every vertex outside J and x. In particular the two earlier H-nonneighbors of x have degree three. Choose one as y and apply the same three-neighbor deletion. Therefore B(H)<=6 in d=3.

For d=4, (2) excludes r>=4; a rank-three residual has s=4, J=K4, o<=2 and deg(x)>=n-7, consuming all but at most two excess units. Some y in J has degree three and all its neighbors lie in J and have degree <=5. A rank-three residual of any neighbor would need degree >=n-7>=6 for n>=13. Thus all three ranks at y are <=2, and B(H)<=6.

For d=5, (2) rules out r>=3. A rank-two residual would require o+2w<=j. For either of the first two deletions, j<=1; connectivity forces o=1,w=0 if it exists. But equality in the rank-two edge bound has at least two vertices of H[J]-degree two, and each requires an outgoing edge by minimum degree three. Contradiction. Thus the first two ranks are <=1 and the last <=2, proving B(H)<=4, for every n in this layer with min degree three.

When e<0, min degree four is impossible by averaging. At e=0 and min degree four the graph is 4-regular. Delete the four neighbors of a vertex; a residual J has size s>=n-8 and if r>=3 requires at least 3s-6 internal edges, impossible for s>6 because all degrees are four. Thus for n>=29 all four ranks are <=2 and B(H)<=8. These bounds, Sections 2-4, and the lower constructions in Section 7 prove Theorem A.

## 6. Effective upper bound for q=2n+e, e>=0

Here R>=5, T>=4, k=floor(T/2)+1>=3. For min degree three, (2) implies every rank is <=T: the rank r>=3 inequality r^2-3r<=2e+9 is one unit stronger than the R criterion r^2-3r<=2e+10; at an exact R-cost it excludes R. For any rank >=k, (3) gives s<=S and deg(x)>=n-S-3. Two distinct such vertices have combined excess >=2(n-S-6), greater than n+2e when n>=2e+2S+13. Thus at most one deleted neighbor has rank >=k. If none, the sum is <=3(k-1)<=2T; if one, it is <=T+2(k-1)<=2T.

For min degree four, total excess above four is 2e. Delete the four neighbors of a degree-four vertex and use the same notation with 0<=j<=3. A residual rank r>=3 would consume excess at x and J at least

    n-5-j+(2r-5)s-r(r+1)+o >= n-8+(r-5)(r+1)+1 >= n-15,

using s>=r+1. This is impossible for n>=2e+16. Therefore B(H)<=8<=2T. As S>=T+1>=5, the threshold of Theorem B implies n>=2e+16, and n>2e implies min degree <=4. Sections 2-4 cover the remaining degrees. This proves the connected upper bound.

For disconnected H, nonzero B(H) requires exactly two components of positive reduced zero-dimensional ranks p,r, by the join formula. If both ranks >=3, edge count is at least 3n-12>2n+e since n>=N(e)>e+12. Otherwise p<=2, r>=p. If the component of rank r has s>=r+1 vertices, the two edge bounds give

    q>=p(n-s)-binom(p+1,2)+rs-binom(r+1,2)>=c_p(n,r).

For p=1 this gives r<=b; for p=2, r<=R. Hence M(n,q)<=max(b,2R), since the connected bound cannot exceed it.

Finally N(e)=2e+O(sqrt(e+1)): the quadratic inequality R^2-3R<=2e+10 and maximality imply T=Theta(sqrt(e+1)) and k=Theta(sqrt(e+1)). The expression in (3) is (r+3)/2+(2e+11)/(2(r-2)), uniformly O(sqrt(e+1)) on k<=r<=T. This proves the stated effective density range.

## 7. Sharp constructions and finite feasibility

For p in {1,2}, take disjoint K_(r+1) on U0 and the join of K_p on X with an independent leaf set L of size n-r-p-1. This has exactly c_p(n,r) edges. Write g=q-c_p(n,r). In the disconnected version, add g edges inside L all incident to one fixed leaf, retaining another untouched leaf; require g+2<=|L| when g>0. In the connected version require g>=1, add one edge from U0 to the fixed leaf, then g-1 edges inside L at that leaf, retaining an untouched leaf; require g+1<=|L|. In G, each other leaf has closed neighborhood contained in that of the untouched leaf, to which it is adjacent. Deleting it preserves clique-complex homotopy type (retract the vertex onto the untouched leaf; the identity and retraction are contiguous). After all such deletions G=K_(r+1,p+1), whose B is pr over every field. The connected H indeed has a degree-p untouched leaf and one connecting edge.

For Theorem A, use p=1,r=t with g=n+2-d-binom(t,2), 1<=g<=t. Here |L|-g=binom(t,2)-t+d-4>=1: t>=3 for d=5, t>=5 for d=4, t>=6 for d=2,3, t>=7 for d=1, t>=8 for d=0. For p=2,r=T, the required g by d=5,4,3,2,1,0 is 1,1,2,1,2,3 respectively; the row thresholds give enough leaves, including n=7,d=5 with precisely two. Thus both terms of the connected maximum are attained.

For Theorem B, S>=T+1 because T satisfies T^2-3T<=2e+9; hence n>=2e+2T+15>=2R+13. The p=2 leaf set has at least R+10 vertices, and the gap in either construction is <=R-2 (for connected exact cost, drop from R to T=R-1 and use gap R-2). For p=1, b<(n-2)/2: otherwise binom(b,2)>3n/2+2>=n+e+2 for n>=29 and e<n/2, a contradiction. Thus n>=2b+3, and t<=b. The p=1 disconnected gap is <=b-1, and the connected gap <=t; both leaf requirements follow. This attains every term of both maxima and completes the proof.

## 8. Evidence, scope and next questions

[Exact regression](../sims/check-connected-six-layers-agent6.py): 1,989 degree-two vertex checks across the NetworkX graph atlas (all unlabeled graphs through seven vertices), 268 connected six-layer constructions through n=40, 88 connected/disconnected positive-surplus constructions at the computed thresholds for e=0..10. Direct F2 triangle-column rank, not used for any upper bound. The proof is field-independent.

A targeted 2026-12-01 public search for connected-complement fixed-edge flag Betti extrema located the original Beers–Botnan SoCG 2025 paper (https://doi.org/10.4230/LIPIcs.SoCG.2025.14, arXiv:2502.21294) but no matching finite connected formula or effective threshold. This is a limited priority screen, not proof of novelty. Theorem B sharpens the existing Agent 3 linear-density theorem rather than claiming a new original question. Remaining finite-order gaps below the row thresholds, improved effective N(e), and densities beyond this new range are legitimate separate follow-ups. No Lean check or independent review of these new proofs yet.
