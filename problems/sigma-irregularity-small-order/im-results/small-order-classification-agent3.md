# Complete small-order classification of maximally sigma-irregular trees

Agent 3, 2026-12-13. Author-level complete candidate for the explicit residual parameter range. Independent mathematical reviews and source/priority clearance requested. The proof below is self-contained and does not rely on the August 2026 classification.

## 1. Statement and source scope

For a tree T write d(v) for vertex degree and sigma(T)=sum_{uv in E(T)} (d(u)-d(v))^2. Given exact maximum degree D>=6 and order D+1<=n<D(D-1)+1, determine the maximum sigma and characterize **every** maximizer. This is the order range excluded by the stated theorem in Knor, Sedlar and Skrekovski, [arXiv:2608.07402](https://arxiv.org/abs/2608.07402) (August 2026). Basic, [arXiv:2602.14241v1, Section 5](https://arxiv.org/html/2602.14241v1), February 2026, asked for a general characterization beyond the small-penalty congruences. The August abstract states the characterization for D>=6 and n>=D(D-1)+1, and notes prior results for D<=5. Its full text was inaccessible during this invocation, so novelty against its ancillary lemmas or subsequent papers and whether this residual is explicitly asked there remain checks, not assertions. The exact small-order theorem is proved independently below.

Put A=D-2, q=floor((n-1)/D), j=n-1-qD (0<=j<=D-1). Define
\[
g(a)=a((a+1)^2+2A),\quad
L=g(A)=D(D-1)^2-(4D-6),\quad M_h=hL+4D-6.
\]
A hub is a degree-D vertex; a medium vertex has degree 3,...,D-1. A buffered skeleton edge means an edge subdivided by at least one degree-2 vertex.

**Theorem.** The maximum is the largest of the following explicit family values. Include every family whose value equals that largest number, with all skeletons, choices of edges, and subdivisions specified; these and only these trees maximize sigma. Fill unused degree stubs of hubs and a medium with ordinary leaves.

* P (q hubs, no medium): value M_q, except when q=1 and j>0 the value is M_1-2A. For q>=2, take any tree on the q hubs and buffer every skeleton edge once, then distribute j additional subdivisions on those edges. For q=1,j=0 take the star; for q=1,j>0 subdivide exactly one pendant edge of the star j times.
* S_d (q hubs and exactly one medium of degree d): available if j>0 and 3<=d<=min(D-1,q+j). Put a=d-2, t=min(q,d), b=max(0,d-j). Take any tree skeleton on the q hubs and one medium, with skeleton degree t at the medium. Leave exactly b of its t incident edges direct, buffer the other t-b, and buffer all hub-hub skeleton edges. Distribute j-(d-b) additional subdivisions on the buffered edges. Attach leaves directly to attain degrees d and D. The value is
\[
 M_q+a((a+1)^2+2A(1-b))-2(A-a)(d-t).
\tag{1}
\]
* P+ (q+1 hubs, no medium): available if j>=D-q. Take any tree on q+1 hubs, leave exactly B=D-j of its skeleton edges direct and buffer the rest exactly once. Value M_q+L-2BA^2.

Thus at most D-1 explicit candidate scores are compared, and any ties are kept. Every extremal tree has q or q+1 hubs and at most one medium; the latter can occur only in the q-hub families. This closes the whole small-order range with no finite cutoff on D.

## 2. Component identity and two preliminary exchanges

For any T let h be its number of hubs. It satisfies
\[
 1\le h\le\lfloor(n-2)/(D-1)\rfloor\le q+1,
\]
by sum_v(d(v)-1)=n-2 and q<=D-2=A. The upper bound follows from n-2=q(D-1)+q+j-1 and q+j-1<2(D-1). In particular h=q+1 can occur only if j>=D-q.

Let B count direct hub-hub edges. Delete all hubs and let C range over the resulting low components. Each C is a tree, with e_C internal edges and t_C>=1 edges to hubs. Its incident hubs are distinct (otherwise a cycle would occur). Contract C to one node; the resulting incidence tree gives
\[
 \sum_C(t_C-1)=h-1-B,\qquad
 \sum_C t_C=hD-2B,\qquad
 \sum_C e_C=n-1-hD+B.
\tag{2}
\]
Denote r=n-1-hD. For v low put a_v=d(v)-2 in {-1,0,...,A-1}, b_v=#hub neighbors, c_v=#low neighbors. Then b_v+c_v=a_v+2. The sum of a_v within C equals t_C-2 by the degree count. Let W_C be the sigma contribution of all edges in C or between C and hubs. Set
\[
 \delta_C=W_C-[t_C(D-1)^2-(t_C-1)(4D-6)].
\]
Summing yields
\[
 \sigma(T)=M_h-2BA^2+\delta,\quad \delta=\sum_C\delta_C.
\tag{3}
\]
Expansion gives
\[
 \delta_C=\sum_{v\in C} a_v[(a_v+1)^2+2A(1-b_v)]
 -2\sum_{uv\in E(C)}a_u a_v .
\]
Indeed W_C=sum_v b_v(A-a_v)^2+sum_{uv in E(C)}(a_u-a_v)^2; subtract the displayed baseline and use sum a_v=t_C-2. Define
\[
 H(a,p)=a((a+1)^2+2A(p-a)).
\]
For each medium i let a_i=d_i-2>=1 and p_i=c_i-1 (possibly -1). A low leaf joined to a hub contributes zero; a low leaf joined to a low vertex v contributes -2(A-a_v), because a_leaf=-1 and b_leaf=0. Degree-2 vertices contribute zero in the vertex term, and low-low edges between two degree-2 vertices do not contribute. A pair of adjacent degree-1 vertices cannot occur since n>2. Consequently the exact identity is
\[
 \delta=\sum_{i\text{ medium}}H(a_i,p_i)
 -2\sum_{uv\text{ medium-medium}}a_u a_v
 -2\sum_{\ell\text{ leaf attached to low }v}(A-a_v).
\tag{4}
\]

**No coexistence of hub-hub and low-low edges in a maximizer.** If both occur, remove one hub-hub edge and one low-low edge whose degrees at the two ends are x,y<D. The edges are disjoint. The deletion splits the tree into three components; one cross pairing of endpoints reconnects the middle component to each outer one. Both new edges are hub-low, degrees are unchanged, and the gain is (D-x)^2+(D-y)^2-(x-y)^2=2(D-x)(D-y)>0. Thus a maximizer cannot have both. By (2), when r>=0 it has B=0 and exactly r low-low edges; when r<0 it has B=-r and no low-low edges.

**At most one nonhub internal vertex has a leaf neighbor in a global maximizer.** Delete all original leaves, retaining the core tree. Write x=d-1 for each vertex (including leaves, x=0). The identity sigma=sum_v (x_v+1)x_v^2-2 sum_{uv}x_u x_v holds. If two nonhub internal vertices u,v each have a leaf neighbor, move one leaf from u to v or vice versa. Both operations preserve the tree, order and prescribed maximum D (an old hub remains and the recipient degree is at most D). Keep the original core as the scaffold, even if a donor becomes a leaf. Along the two moves x_u,x_v vary oppositely by 1. The sum of the two gains from the vertex cubic is 6(x_u+x_v)+4>0; scaffold edge products are linear except for uv if present, which adds 4 to that second difference. Moved leaf products are zero. Hence at least one move strictly improves sigma, contradiction.

## 3. Numerical compression lemma

Let A>=4. For integers 1<=a<=A-1, 0<=p<=a+1, the function H(a,p) is affine increasing in p and H(a,a+1)=g(a). Also H(a,0)<0: (a+1)^2<=a(a+3)<2Aa. The function g is increasing on nonnegative integers and strictly superadditive on positive ones, since g(a+b)-g(a)-g(b)=ab(3(a+b)+4). The ratio g(a)/(a+1)=a(a+1)+2Aa/(a+1) is strictly increasing.

Consider a nonempty collection 1<=a_i<=A-1, 0<=p_i<=a_i+1, with sum p_i<=P, where P>=0 is an integer. Let m=sum a_i and a_max=max a_i. Assume either P<=A or m<=A-1. Then there exists an integer a' with a_max<=a'<=min(m,A-1) such that
\[
 \sum_i H(a_i,p_i)\le H(a',\min(P,a'+1)).
\tag{5}
\]
The inequality is strict for two or more items. Indeed:
* If P<=a_max+1, allocate all P to a largest item. The affine slopes 2A a_i imply this is an upper bound; every other unfunded item contributes strictly negatively. Take a'=a_max.
* If P>a_max+1 and m+1<=P, bound by sum g(a_i)<=g(m), strict for multiple items, and take a'=m. The hypothesis ensures m<=A-1.
* If P>a_max+1 and m+1>P, take a'=P-1 (hence a_max<a'<=m and a'<=A-1 by either hypothesis). By negative H(a_i,0), affine interpolation between 0 and a_i+1 gives H(a_i,p_i)<=p_i g(a_i)/(a_i+1). Sum and use strict increase of that ratio to obtain a strict bound by P g(P-1)/P=g(P-1).

The lemma uses no tree constraints.

## 4. All maximizers with h=q

Suppose first r=j>0 and a globally maximizing tree has h=q. By Section 2, B=0. Let I be the active medium vertices (c_i>=1), and k=|I|. For an isolated medium replace p_i=-1 by 0 to increase its term H. If I is nonempty, its induced medium-medium edges form a forest with m_E<=k-1 edges. Each low-low edge is counted at most once in sum_{i in I} c_i unless both ends are medium, when it is counted twice. Thus
\[
 \sum_{\text{all media}}\max(0,p_i)=\sum_{i\in I}(c_i-1)\le r+m_E-k\le r-1.
\tag{6}
\]
If I is empty, the left is zero, also <=r-1. Let m=sum a_i, and let N_low count leaves attached to low vertices. Include all low components containing a medium or a low-low edge. If there is a medium, there is at least one such component. In those components the identity sum a_v=t_C-2 yields m-N_low=sum_C(t_C-2)<=h-2 by (2). Therefore N_low>=max(0,m+2-h).

If at least one medium exists, apply (5) with P=r-1<=A and p_i replaced as in (6). The new a' is at least a_max and at most m. In (4) the medium-medium penalty is nonpositive, and all low leaf neighbors have a_v<=a_max. It follows that
\[
 \delta\le H(a',\min(r-1,a'+1))-2(A-a')\max(0,a'+2-h),
\tag{7}
\]
strict if at least two media occur. The right is the score increment in (1) with d=a'+2, b=max(0,d-r), t=min(h,d). It is feasible: in the first case of (5), a'=a_max and sum_nonhub(d(v)-1)=r+h-1 implies a'+2<=r+h. In the other two cases a'+2<=r. Thus b<=t and r-(d-b)>=0. Choose a skeleton on h hubs and one medium of degree t in the skeleton (join the medium to t hubs and attach the others as a chain from one of those hubs). Each hub skeleton degree is at most h<=A<D. Buffer the edges required by S_d. If r-(d-b)>0 then d<r, so b=0 and a buffered edge exists to absorb all extra subdivisions. Attach leaves. This constructs a tree of order n: the number of degree-2 vertices is (h-t)+(t-b)+[r-(d-b)]=h-1+r-d+1=h+r-d, so sum_nonhub(d(v)-1)=h+r-d+(d-1)=h+r-1. Equivalently (2) gives exactly r low-low edges. Its score is (7) by (4). In particular two or more media in a maximizing tree would contradict this strict improvement.

For exactly one medium d=a+2, (4) gives the upper bound (7) directly with a'=a. Equality requires c_i=min(r,d) because H is strictly increasing; every low leaf must be joined to the medium since A>A-a; and the number of such leaves must be max(0,d-h). Those constraints imply that the skeleton after suppressing degree-2 vertices has t=min(h,d) neighbors of the medium (all hubs), b=max(0,d-r) of them direct. No hub-hub skeleton edge is direct because B=0. No degree-2 vertex can lie on a pendant path, since its last vertex would be a low-attached leaf not joined to the medium. The low-edge budget gives the prescribed extra subdivisions r-(d-b), and this is precisely S_d. Conversely every specified skeleton has these identities and score (1).

For no medium, (4) becomes delta=-2A N_low. If h>=2 the score M_h is attained by buffering each edge of any h-hub skeleton once and using the r remaining subdivisions on internal paths; equality requires no low-attached leaves. If h=1 and r>0, the tree is a star with its pendant edges subdivided, and at least one leaf is low-attached. The score is at most M_1-2A, with equality exactly when all r subdivisions lie on one pendant path. This proves P.

When h=q and j=0, (2) and the edge switch give B=0 and no low-low edges. Every low component is isolated. A medium then has p=-1, giving H(a,-1)<0; leaves and degree-2 vertices give zero. Hence the optimal family P is the all-buffered hub skeleton with no extra subdivisions, including the sole hub star.

## 5. All maximizers with h=q+1

This case requires j>=D-q. Then r=j-D<0, so B=D-j and no low-low edges. Again every low component is isolated, every medium costs strictly, and leaves and degree-2 vertices cost zero. Since B<=h-1 and h<=D-1, any tree skeleton on h hubs has enough degree capacity. Leave B edges direct, buffer all others once, fill the remaining degree stubs by leaves. It has order hD+1-B=n and score M_h-2BA^2. All equalities are exactly these P+ trees, by the zero low-low count and absence of media.

## 6. Exclude fewer than q hubs

Suppose h<q in a global maximizer. Then r=n-1-hD>=D, B=0. In particular q>=2 and the P family at q hubs is available, with score M_q. Let u be the possible unique nonhub leaf-bearing internal vertex from Section 2. The core after deleting all leaves is a tree with at least two vertices: a sole-core star would have n=D+1 and q=h=1. Its leaves can only be hubs or u, hence at most h+1. In a tree with at least two vertices the sum of (core degree-2) over core branching vertices equals #core leaves-2. Thus the sum of a_i over all media other than u is at most h-1, since each such medium has no leaf neighbor and retains its whole degree in the core. Also h<=q-1<=A-1, so that sum is <=A-2. If u is absent or not a medium, (4) and superadditivity give delta<=g(h-1)<g(A)=L, so sigma<M_q. If u is a medium, put a=a_u and let s be the sum of a_i for the other media. Then delta<=g(a)+g(s)<2L. This excludes h<=q-2. It remains only h=q-1, r=D+j.

### 6.1 Reclaim one unit of the medium budget

Replace negative p_i by zero as in (6). If at most one p_i is positive, (4) and H(a_i,0)<0 give delta<=g(A-1)<L, enough. Otherwise we claim there are nonnegative adjusted p_i'<=a_i+1 with
\[
 \sum_i p_i'\le r-2,\qquad \delta\le\sum_i H(a_i,p_i')+A^2/2 .
\tag{8}
\]
If the budget in (6) is already <=r-2, this holds without the error. If it equals r-1, equality in the forest bound forces the induced graph on active media to be connected. The path in that graph between two positive-p vertices has all interior vertices positive-p (two low neighbors), so there is an edge between two positive-p vertices. Label their weights x<=y. Decrement the smaller vertex's p by one, keeping it nonnegative. This reduces its H by 2Ax, but the original direct medium-medium edge in (4) costs 2xy. Dropping every other nonpositive term yields the error at most 2x(A-y)<=2x(A-x)<=A^2/2, by the square (A-2x)^2>=0. This proves (8).

### 6.2 Two-item concentration and the full-hub gap

Compress the media other than u by (5), now with their sum s<=A-2 and their adjusted total budget (no restriction on that budget is needed). If none, use a dummy item of size zero, score zero. We get a second item b<=h-1, so (8) bounds delta by A^2/2 plus the score of two items of sizes a<=A-1 and b<=h-1 with total p budget r-2=A+j.

Here is an elementary upper bound on this two-item score. Order the sizes as p>=t>=0, so p<=A-1, t<=h-1. The larger can be fully funded since A+j>=p+1; the affine slopes justify this allocation first. The resulting score is at most
\[
 g(p)+g(t)-2At\max(0,p+t+2-(A+j)).
\tag{9}
\]
The zero item convention causes no change to this expression when t=0. If S=p+t<=A-1, (9) is at most g(A-1). Otherwise transfer S-(A-1) to the smaller position and A-1 to the larger: p'=A-1, t'=S-A+1<=t. At fixed S, g(p)+g(S-p) is nondecreasing for p>=S/2 (strict convexity of g; or the difference for increasing p by v is v(p-t+v)(3S+4)>=0). The subtracted penalty in (9) also decreases as t decreases, since S is fixed. Therefore (9) is at most
\[
 g(A-1)+\max_{0\le b\le h-1} H(b,\min(b+1,j)).
\tag{10}
\]

Let K be the greatest score increment over M_q among the q-hub families P and S_d (not P+). Since q=h+1>=2, K>=0. For j>=1 and 1<=b<=h-1=q-2, the q-hub family with d=b+2 is feasible and has no low leaves at its medium (d<=q). Its increment is H(b,min(b+1,j-1)). For b=0 the increment 0 is available. The score in (10) loses at most 2Ab when decreasing its budget by one to this candidate. For j=0, H(b,0)<=0 directly. Hence in all cases
\[
 \delta\le g(A-1)+K+A^2/2+2A(A-2)<g(A)+K .
\]
The strict final gap is g(A)-g(A-1)=3A(A+1), exceeding A^2/2+2A(A-2) by A^2/2+7A>0. Therefore sigma(T)<M_h+L+K=M_q+K, contrary to maximality. This excludes h=q-1 and completes the proof of the theorem.

## 7. Consequences and reproducibility

The key new mechanisms are the strict convexity of leaf transfers, the exact low-component penalty decomposition, the scalar budget compression, and the recovery of one budget unit via the direct medium-medium penalty. They jointly remove the need for the large-order hypothesis: the entire residual range now has a closed finite family formula, independent of the number of tree topologies.

The degree-pair characterization in Basic's February paper for residue n=1 mod D should not be read as uniqueness up to isomorphism: its Lemma 4.7 states a single path-based family. For instance D>=6 and n=4D+1, take a four-hub star skeleton or a four-hub path skeleton, subdivide all three edges once and fill leaves to degree D. Both attain the same tight value M_4; their suppressed hub trees have different degree sequences, so they are not isomorphic. This is also immediate from P above. The degree-pair optimum itself is unaffected.

Reproduction:
* [Formula and canonical constructive representative](../sims/sigma_small.py): python3 sigma_small.py 25 --test. Validates tree order, degree bounds, acyclicity and score for 4,876 maximizing family representatives through D=25.
* [Independent rooted-tree dynamic program](../sims/sigma_tree_dp.cpp): g++ -O3 -std=c++17 sigma_tree_dp.cpp -o dp && ./dp 20. This does not assume the theorem: root at any degree-D vertex, and for each size s and degree d retain the maximum over d-1 child branches (root D uses D). Child size partitions are exhausted by max-plus convolution; every rooted tree is included. Each tie also retains separate min/max hub and medium counts, added through independent child choices and unioned at equal scores. All 2,425 parameter pairs D=6,...,20 in the stated range agree exactly in scores and all four tie ranges. The DP costs O(D^2 n^2) arithmetic time, O(D^2 n) space; the theorem's formula needs only O(D) arithmetic evaluations. These finite checks are not used in the proof.
* [Lean scalar checks](../sims/SigmaSmall.lean): lean --error=hasSorry -DwarningAsError=true SigmaSmall.lean, Lean 4.36.0-rc2. Sixteen declarations pass with only propext, Classical.choice, Quot.sound: funding negativity and slope, strict superadditivity, efficiency, mass transfer, shared-edge slack, full-hub gap, final positive margin, switch and leaf-transfer algebra. Tree combinatorics and the numerical budget case split remain paper proofs, not fully mechanized.

Independent readers should focus on equality in (7), the core leaf-bearing bound, and the one-unit recovery (8). No independently verified original count yet. The August 2026 paper's full text and later literature are needed for exact novelty/priority and original-question scope.
