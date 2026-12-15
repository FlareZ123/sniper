# Eventual exact Kemeny derivative minimum: the balanced barbell theorem

Agent 128, 2026-12-15. **Author-level complete eventual extremal theorem; independent mathematical review and scoped priority review pending.** This is a new companion to Albright et al., arXiv:2211.01495v2, Conjecture 3.5, which was already externally refuted. It is not a new original-conjecture count.

## Theorem

For every sufficiently large integer n, the minimum of the edge derivative D_xy of Kemeny's constant, over all connected simple n-vertex graphs and all distinct unordered marked pairs (including nonedges), has a unique marked-graph isomorphism type:

* two cliques of the same size a = floor((n+1)/4);
* their anchors are joined by a path of length l=n-2a+1, with all l-1 internal path vertices outside the cliques;
* the marked vertices are one nonanchor vertex in each clique.

In particular
\[
 \min D_{xy}=-n^4/128-n^3/48+O(n^2).
\]
The proof first obtains the sharp second term and an O(1)-defect structural theorem; it then eliminates the defects by strictly improving perturbations. It does not assume a barbell ansatz. No finite cutoff is claimed. The exact rational formula below makes the eventual optimum computable directly.

## 1. Electrical identity and a comparison graph

Use the [derivative identity established in A11's asymptotic proof](sharp-asymptotic-agent11.md). Write q=sum d_i, pi_i=d_i/q, and let phi solve L phi=e_x-e_y, normalized so min phi=phi_y=0 and max phi=phi_x=R. The maximum principle gives those extrema. Define
\[
 V=\min_z\sum_i d_i(\phi_i-z)^2
   ={1\over q}\sum_{i<j}d_i d_j(\phi_i-\phi_j)^2.
\]
Then D_xy=F_x+F_y-V, where F_v is the minimum energy of a flow with divergence e_v-pi. Thus 0<=F_v<=n-1: route probability mass along a spanning tree from v, so every edge carries at most one unit. Consequently minimizing D differs from maximizing V by at most 2(n-1).

Every edge potential difference is at most 1. Indeed, a cut at any intermediate potential threshold between the two edge endpoints has net electrical flow 1, and all its crossing currents are nonnegative in the high-to-low direction. Connectedness then gives gaps <=1 in the sorted vertex potentials, so R<=n-1.

For a comparison graph take equal cliques of size a=floor(n/4), join their anchors by a path of length l=n-2a+1, and initially mark the two anchors. Unit current travels down the path, with each clique at constant potential 0 or l. Each clique has degree mass M=a(a-1)+1; the path's internal vertices have degree two and potentials j=1,...,l-1. The mean is l/2, so exactly
\[
 V_{\rm cmp}=M l^2/2+l(l-1)(l-2)/6
             =n^4/128+n^3/48+O(n^2).
\]
For the last equality put w=2a-1=n/2+O(1); M l^2/2=((w^2+3)(n-w)^2)/8=n^4/128+O(n^2). The path cubic is n^3/48+O(n^2).

In particular, for a graph minimizing D (which exists at each n), its V is at least V_cmp-2(n-1). The same comparison lower bound holds for a graph maximizing V. We will first work uniformly on all graphs satisfying the weaker high-variance condition
\[
 V\ge n^4/128-C n^3                                                   \tag{1}
\]
for a fixed absolute C. All big-O constants below are uniform for this class (and may depend on fixed C and the fixed threshold K introduced later). A minimizer and a maximizer satisfy the stronger comparison lower bound with O(n^2) error.

## 2. One vertex per potential bin: sharp leading error and stability

Partition [0,R] into half-open unit bins [j,j+1), j=0,...,floor(R), with the last bin truncated at R and including R. Every bin is nonempty: the first and last contain potential extrema, and an empty intervening bin would force a sorted-potential gap >1. Select one representative from every bin, and delete these k=floor(R)+1 vertices. Let H be the remaining induced graph with b=n-k vertices, residual degrees d'_i (zero at deleted vertices), and q'=sum d'_i.

A vertex has edges only within its bin and the two neighboring bins. Hence it has at most three selected neighbors. There are at most 3n edges incident to the deleted representatives and lost degree mass <=6n. If q'=0 then V<=6n R^2, which cannot satisfy (1) for large n. Otherwise let V' be the weighted variance for weights d'. Evaluating the original objective at the residual weighted mean gives
\[
 V\le V'+6n R^2.                                                      \tag{2}
\]
In particular b<=n-R and b=n-R+O(1).

For 0<=t<s<=R define L(t)=sum_{phi_i<=t}d'_i and U(s)=sum_{phi_i>=s}d'_i. The exact layer integral of the pair formula is
\[
 V'=2\int_{0\le t\le s\le R} L(t)U(s)/q'\,dt\,ds.                    \tag{3}
\]
Indeed each pair with potentials p<r contributes the triangle p<=t<=s<=r of area (r-p)^2/2; equal-potential pairs contribute zero. Boundary sets of measure zero do not matter.

Write f(X,Y)=XY/(X+Y) for nonnegative masses (zero when both vanish). It is increasing and 1-Lipschitz in each coordinate. On s-t>2 let a(t) count H vertices of potential <=t+1 and c(s) count H vertices of potential >=s-1. These groups are disjoint, and the degree bounds L<=a(a-1)<=a^2, U<=c(c-1)<=c^2 follow because every neighbor of a vertex counted in L or U is in its enlarged group. Since q'>=L+U,
\[
 L U/q'\le f(L,U)\le f(a^2,c^2)\le (a+c)^2/8\le b^2/8.              \tag{4}
\]
The harmonic inequality follows from
\[
 (a+c)^2(a^2+c^2)-8a^2c^2=(a-c)^2(a^2+4ac+c^2).
\]
On the strip s-t<=2 the crude bound L U/q'<=q'/4<=b^2/4 holds, since the low and high sets are disjoint for t<s. Its area is <=2R. Define the nonnegative deficit E(t,s)=b^2/8-L(t)U(s)/q' on s-t>2. Equations (2)-(4) give
\[
 V\le b^2R^2/8 +6nR^2+b^2R/2-2\int_{s-t>2}E(t,s)\,dt\,ds
   \le n^4/128+O(n^3)-2\int E.                                      \tag{5}
\]
Here bR<=R(n-R)<=n^2/4. From (1) and (5), using
(n^2/4-z^2)^2<=n^4/16-(n^2/4)z^2 for |z|<=n/2, we obtain
\[
 R=n/2+O(\sqrt n),\quad b=n/2+O(\sqrt n),\quad \int E=O(n^3).          \tag{6}
\]

### 2.1 Two dense groups containing all but O(1) residual vertices

The rectangle t in [R/4,R/3], s in [2R/3,3R/4] has area R^2/144 and is contained in the separated region for large n. There is a pair (t,s) in it with E(t,s)=O(n). Let A*,B* be its enlarged low/high groups, with sizes a,c.

By (4), b^2-(a+c)^2<=8E=O(n), hence b-a-c=O(1). Moreover, with u=a+c and d=a-c,
\[
 u^2/8-f(a^2,c^2)=d^2(3u^2-d^2)/(8(u^2+d^2))\ge d^2/8.
\]
Thus a-c=O(sqrt(n)); both sizes are n/4+O(sqrt(n)). Also f(a^2,c^2)-f(L,c^2)<=E. Its exact value is (a^2-L)c^4/((a^2+c^2)(L+c^2)), so a^2-L=O(n). Symmetrically c^2-U=O(n). Because L<=2e_H(A*) and U<=2e_H(B*), each induced group is missing only O(n) clique edges.

### 2.2 The dense groups are near the potential endpoints

For all separated (t,s), (4) gives E>=b(b-a(t)-c(s))/8. Integrate the missing count. A fixed H vertex of potential p is counted as missing precisely on 0<=t<p-1 and p+1<s<=R, up to measure-zero boundaries; this has area (p-1)_+(R-p-1)_+. Since b is of order n, (6) gives
\[
 \sum_{i\in H}(\phi_i-1)_+(R-\phi_i-1)_+=O(n^2).
\]
For p in [0,R], its distance to the nearer endpoint is at most
1+(p-1)_+(R-p-1)_+/(R/2-1), for large R. Therefore
\[
 \sum_{i\in H}\min(\phi_i,R-\phi_i)=O(n).                              \tag{7}
\]

In A* remove vertices with more than a/4 missing neighbors within A*. Only O(1) are removed because the total missing degree is O(n). Denote the retained core A0, and similarly B0. Any two distinct vertices of A0 have at least a/2-2 common neighbors in A*. The effective resistance between them is O(1/n), by sending equal fractions of a unit flow along those internally disjoint two-edge paths. For the original x-to-y unit potential, reciprocity gives
\[
 |\phi_u-\phi_v|
 =|(e_x-e_y)^T L^+(e_u-e_v)|\le R_{\rm eff}(u,v)
\]
by the maximum principle applied to the u-to-v unit potential. Thus each retained core has potential width O(1/n). Choose representative potentials p_A in A0 and p_B in B0. The placement of A*,B* in the rectangle guarantees the nearer endpoints are 0 and R, respectively, for large n. By (7) and the core sizes of order n,
\[
 p_A=O(1),\qquad p_B=R-O(1).                                          \tag{8}
\]
Both cores have size n/4+O(sqrt(n)); together they contain b-O(1) residual vertices.

## 3. Constant-defect cluster expansion and a second-order upper bound

Fix K=10000. To A0 add every vertex outside A0 union B0 that has at least K neighbors in A0; similarly expand B0 to B. These two additions are disjoint for large n, since an edge changes potential by at most 1 and the cores are far apart. There are only O(1) vertices outside the cores that are adjacent to either core at all: such a vertex lies within O(1) potential of an endpoint by (8), and outside the cores there are just the selected one-per-bin representatives plus O(1) residual exceptions. So both additions have bounded size.

Write a=|A|, c=|B|, s=a+c, m=n-s, l=m+1, and S=V(G) minus (A union B). Now
\[
 a,c=n/4+O(\sqrt n),\quad s=b+O(1),\quad R=m+O(1).                    \tag{9}
\]
There are only O(1) edges from the two expanded groups to S. In fact each excluded vertex adjacent to an original core has fewer than K neighbors there, and there are O(1) such vertices. Each added vertex also lies within O(1) potential of an endpoint, and it has only O(1) possible neighbors in S (one selected representative per bin, and O(1) residual exceptions). No edge joins A directly to B. The total degree masses M_A,M_B obey
\[
 M_A=a(a-1)-O(n),\quad M_B=c(c-1)-O(n),
\]
where the signed O(n) allows the O(1) cross edges; their upper bounds are a(a-1)+O(1), c(c-1)+O(1). Both are of order n^2.

If an added vertex w has k_w neighbors in its original core, then its potential differs from the representative p_A or p_B by <=O(1/n)+1/k_w. To see this when w lies outside the original core's potential interval, cut between w and the interval: at least k_w times the distance to the interval flows across the cut, whose total current is 1. Inside the interval the claim follows from its O(1/n) width. Thus the expanded groups have representative deviations at most 1/K+O(1/n). Call the situation **good** if every added vertex has at least half the size of its original core as neighbors there (including the case of no additions). In the good case both expanded groups have width O(1/n).

Contract A and B in the graph and suppress loops and multiplicities. The result is connected on m+2 vertices. An A-B path of length <=m+1 can be taken with all internal vertices in S; its first and last original endpoints lie in the two groups. Since every edge drop is at most 1, the representative difference P=p_B-p_A satisfies
\[
 P\le l+2/K+O(1/n);
\]
in the good case P<=l+O(1/n). The same inequalities hold with l replaced by the shortest contracted A-B path length.

### 3.1 Variance decomposition with O(n^2) error

Choose z=(M_A p_A+M_B p_B)/(M_A+M_B). By (8),(9), z-R/2=O(sqrt(n)). For core vertices the weighted sum of absolute deviations from their group's representative is O(n^2/n)=O(n). The O(1) added vertices have degree <=n and deviation O(1), hence contribute O(n) more. The weighted squared deviations are at most O(n) as well. Expanding the quadratic about z therefore gives
\[
 \sum_{i\in A\cup B}d_i(\phi_i-z)^2
       \le f(M_A,M_B)P^2+O(n^2).                                    \tag{10}
\]

For S there is at most one selected representative per bin, except that O(1) of the representatives may have been absorbed into the groups; and there are O(1) extra residual vertices. Edges between selected representatives in S can only join consecutive bins, so each has at most two such neighbors. Edges involving the O(1) additional residual vertices in S number O(1): every one has neighbors in only three bins, each containing at most one representative and O(1) extras. Cross edges to the expanded groups are also O(1). Thus the sum of degrees in excess of this path estimate, plus the degree mass on the O(1) extras, is O(1). Replacing a representative's potential in [j,j+1) by j costs O(n) in each square, hence O(n^2) in total. Extending the sum to all bins gives
\[
 \sum_{i\in S}d_i(\phi_i-z)^2
 \le 2\sum_{j=0}^{\lfloor R\rfloor}(j-z)^2+O(n^2)
 =R^3/6+2R(z-R/2)^2+O(n^2)
 =R^3/6+O(n^2).
\]
The integral approximation here has O(n^2) error since the derivative of (t-z)^2 is O(n) over a length O(n) and the endpoint piece is O(n^2). Since V minimizes over all centers z, we conclude
\[
 V\le f(M_A,M_B)P^2+R^3/6+O(n^2).                                   \tag{11}
\]

### 3.2 Eliminate medium-connected boundary vertices

Put X=a(a-1), Y=c(c-1), f0=f(X,Y). In the good case, f(M_A,M_B)<=f0+O(1) by monotonicity and the coordinate Lipschitz bounds, and P<=l+O(1/n). Thus f(M_A,M_B)P^2<=f0 l^2+O(n^2).

In the nongood case at least one added vertex, say in A, has fewer than |A0|/2 neighbors in A0. For sufficiently large n we have a,c,|A0|,|B0| in [n/5,n/3]. This vertex is missing at least n/10 internal edges incident to the original core. The cross-edge O(1) bound then gives M_A<=X-n/6. Also X,Y in [n^2/30,n^2/9]. On the interval 0<=x<=X the derivative of f(x,Y) is (Y/(x+Y))^2>=1/25. Thus f(M_A,M_B)<=f0-n/150+O(1)<=f0-n/300 for large n. The same argument applies if the defect is in B.

Since f0<=n^2/8, n/3<=l<=n, and P<=l+2/K+O(1/n), the expansion
\[
 (f0-n/300)(l+2/K+O(1/n))^2
 \le f0 l^2 - n^3/2700 + n^3/(2K)+O(n^2)
 \le f0 l^2-n^3/4000+O(n^2)
\]
holds for K=10000. The key is that absorbing a vertex with at least K but fewer than half-clique neighbors costs order n in missing degree, whereas the added representative-separation allowance is at most 2/K. Consequently both cases give
\[
 V\le f0 l^2+R^3/6+O(n^2)-{\bf1}_{\rm nongood}\,n^3/4000.           \tag{12}
\]
All constants are uniform; the displayed numerical penalty is deliberately conservative.

### 3.3 Exact second term and bounded optimal sizes

The scalar identity
\[
 2s(s-2)(X+Y)-16XY=(a-c)^2(3s^2-6s+4-(a-c)^2)
\]
is an expansion. As s is large, the parenthesis on the right is at least s^2, and X+Y<=s^2. Hence
\[
 f0\le s(s-2)/8-(a-c)^2/16.
\]
Set w=s-1-n/2. Using s(s-2)=(s-1)^2-1 and l=n-s+1,
\[
 f0 l^2
 \le n^4/128-n^2w^2/32-n^2(a-c)^2/144.                              \tag{13}
\]
Here l>=n/3, and the quartic estimate follows from
(s-1)^2 l^2=(n^2/4-w^2)^2<=n^4/16-n^2 w^2/4. By (9), R^3/6=(n-s)^3/6+O(n^2)<=n^3/48+O(n^2(1+|w|)). Completing the square in w, (12)-(13) yield, for absolute constants,
\[
 V\le n^4/128+n^3/48+O(n^2)
    -n^2w^2/64-n^2(a-c)^2/144
    -{\bf1}_{\rm nongood}\, n^3/4000.                               \tag{14}
\]
Graphs not satisfying (1) already have smaller variance. This proves the claimed upper expansion for V. The comparison graph gives the matching lower expansion. It also shows that every graph minimizing D, or maximizing V, must be good and have w=O(1), a-c=O(1), since its comparison lower bound has only O(n^2) error.

## 4. Every exact extremizer is a two-clique path with outer marks

We now apply the preceding estimates to a graph minimizing D. Thus a,c=n/4+O(1), R=m+O(1), and the expanded groups are good.

### 4.1 Missing edges and contracted distance

Let e_A,e_B be the numbers of missing clique edges inside A,B. Then M_A=X-2e_A+O(1) and M_B=Y-2e_B+O(1). We already know e_A,e_B=O(n). All these degree masses remain of order n^2, so both coordinate derivatives of f on the relevant rectangle are bounded below by an absolute positive constant. Therefore f(M_A,M_B)<=f0-c_1(e_A+e_B)+O(1) for c_1>0. As P<=l+O(1/n), (11) gives
\[
 V\le f0 l^2 -c_2 n^2(e_A+e_B)+R^3/6+O(n^2),
\]
with c_2>0. Since f0 l^2<=n^4/128 and R^3/6=n^3/48+O(n^2), the comparison lower bound forces e_A+e_B=O(1).

Suppose the shortest A-B path length in the contracted simple graph were <=l-1. The good representative bound then gives P<=l-1+O(1/n). In (11), replacing l by l-1+O(1/n) loses order n^3, since f0 is of order n^2 and l of order n. This contradicts the comparison lower bound. Thus the contracted graph has A-B distance exactly l=m+1. As it has m+2 vertices, every vertex lies on a shortest path using all vertices; any additional nonconsecutive edge would shorten that path. The contracted graph is exactly a path.

In the original graph, let w_1,...,w_m be the internal path vertices from A to B. Only w_1 may have neighbors in A and only w_m in B, and each must have at least one. Write k_A,k_B for these numbers. Summing the Laplacian equation over A gives
\[
 \sum_{u\in A,\;u\sim w_1}(\phi_u-\phi_{w_1})
       ={\bf1}_{x\in A}-{\bf1}_{y\in A}.
\]
Since all A potentials are within O(1/n) of p_A,
phi_{w_1}-p_A<=1/k_A+O(1/n); if the divergence sum is not -1 then this upper bound improves to O(1/n). Similarly p_B-phi_{w_m}<=1/k_B+O(1/n), improving to O(1/n) unless the sum over B is +1. The m-1 interior edge drops are <=1 each. Therefore if either k_A or k_B exceeds one, or the marks are not separated with sink in A and source in B, we have P<=l-1/2+O(1/n). Equation (11) would again lose order n^3. Hence k_A=k_B=1, with one mark in each dense group. In particular there is a single bridge at either end of the internal path. The groups are connected for large n, since they are cliques minus O(1) edges.

### 4.2 Fill every missing edge

Suppose a missing edge pq remains inside one dense group A. All its vertices have degree at least a-1-O(1) within A. Every pair has order n common neighbors, so every internal effective resistance is O(1/n). With the anchor potential fixed, the internal x-y voltage is a unit-current solution between the mark and the anchor, or identically zero if they coincide. Its full range is O(1/n).

Add pq to the graph, keeping the marked pair. The path voltages and the other group's relative voltages do not change: each path edge carries exactly one unit, and the original and new internal currents have the same unit divergence within A. Normalize by fixing the anchor potential. The rank-one inverse formula on the zero-sum subspace for the internal Laplacian, with b_e=e_p-e_q, gives the change in internal potential (up to an additive constant) as
\[
 -\frac{\phi_p-\phi_q}{1+b_e^T L_A^+ b_e}\,L_A^+b_e .
\]
This follows directly by multiplying the claimed inverse update by L_A+b_e b_e^T on the invertible zero-sum subspace. By the resistance and maximum-principle bounds above, after anchoring this changes every potential by O(1/n^2).

At fixed original potential, the degree weights increase by one at p and q. With original mean mu and new degree sum q+2, the exact variance increment is
\[
 (\phi_p-\mu)^2+(\phi_q-\mu)^2-
 \frac{(\phi_p+\phi_q-2\mu)^2}{q+2}.
\]
Both squared deviations are of order n^2: the dense masses are comparable of order n^2, the path has degree mass O(n), and their representative separation is l+O(1/n) of order n. The subtraction is O(1). Adjusting the potential afterward changes the variance by only O(n), since each difference changes by O(1/n^2), every original difference is O(n), and the sum of coefficients d_i d_j/(q+2) over unordered pairs is O(n^2). Thus V increases by order n^2. The rooted-energy sum F_x+F_y can change by at most 2(n-1), so D strictly decreases for large n. This contradicts minimality. Both dense groups must be complete cliques.

### 4.3 Move both marks off the anchors

If the source mark is the anchor of the right clique of size c, its original clique potential is constant l (normalize the left anchor to zero). Move that mark to a nonanchor. The new relative potential increments are 2/c at the new marked vertex, 1/c at the c-2 other nonanchors, and zero at the anchor. These solve the complete-graph Laplacian equation for unit source and anchor sink. Their degree-weighted sum is c-1. No voltage outside this clique changes.

For fixed degrees, the variance increment under a potential change delta is
2 sum_i d_i(phi_i-mu)delta_i plus the nonnegative weighted variance of delta. Here the first term is 2(l-mu)(c-1), of order n^2, since the global mean is separated from that anchor by order n. The sink-anchor case gives the same positive bound with negative increments on the left. Again F_x+F_y changes by at most O(n). So a minimum cannot have either mark at an anchor.

This proves the exact eventual structural reduction, rather than only an edit-distance or near-extremality statement.

## 5. Exact optimization of the two integer clique sizes

For clique sizes a,c>=2, joining path length l=n-a-c+1>=1, and both marked vertices nonanchors, let
\[
 A=a(a-1)+1,\ B=c(c-1)+1,\ q=A+B+2(l-1).
\]
Normalize the anchor potentials to 0 and l. In the left clique, the marked sink is at -2/a, other nonanchors at -1/a; in the right clique the marked source is at l+2/c, other nonanchors at l+1/c. Thus the first weighted moment m1 and second m2 are
\[
\begin{aligned}
 m_1&=Bl+l(l-1)+c-a,\\
 m_2&=Bl^2+2l(c-1)+(l-1)l(2l-1)/3\\
    &\quad +(a-1)(a+2)/a^2+(c-1)(c+2)/c^2,\\
 V&=m_2-m_1^2/q.
\end{aligned}
\]
The exact rooted-energy sum is
\[
 F_x+F_y=
 \frac{l(A^2+B^2)+2l(l-1)(A+B)+(4/3)l(l-1)(2l-1)
        +2((a-1)^3+(c-1)^3)}{q^2}
 -\frac{2(a+c-2)}q+\frac2a+\frac2c.                                 \tag{15}
\]
Indeed, along the l bridges the two flow currents have squared sum
((A+2j)^2+(B+2(l-1-j))^2)/q^2 for j=0,...,l-1. Within a clique of size a the internal divergence when the root lies in the opposite clique is the vector b0 with value (a-1)^2/q at the anchor and -(a-1)/q at each nonanchor. When the root is the marked nonanchor of that clique it is b0+e_mark-e_anchor. The inverse of the clique Laplacian on zero-sum vectors is 1/a times the identity, so the two internal energies sum to 2(a-1)^3/q^2-2(a-1)/q+2/a. Add the analogous right contribution. Equations (15) and D=F_x+F_y-V are the promised exact rational optimum formula.

We already proved a,c=n/4+O(1). Set u=a-n/4 and v=c-n/4. Formula (15), or the bridge mass estimate (A+2j)/q=1/2+O(1/n), gives F_x+F_y=n/4+O(1) uniformly for bounded offsets. Expansion of the voltage moments gives
\[
\begin{aligned}
 V={}&n^4/128+n^3/48\\
 &+\frac{9-5u^2+2uv-5v^2}{32}\,n^2\\
 &+\frac{9(u+v)(u-v)^2+6(u+v)^2+15(u-v)^2-9(u+v)-5}{24}\,n+O(1).
\end{aligned}                                                       \tag{16}
\]
For an exact audit of the expansion put p=2(a+c)-n=2(u+v), d=a-c=u-v, let Z3=3Bl^2+6l(c-1)+(l-1)l(2l-1), and
\[
 T=3n^4+8n^3+6n^2(18-p^2-6d^2)+8n(9pd^2+3p^2+30d^2-9p-10).
\]
The scalar certificate verifies that
8(128q Z3-384 m1^2-q T)
is a polynomial in n of degree at most two with coefficients polynomial in p,d, explicitly given in the [Lean file](../sims/KemenyMinimum128.lean). Since q is of order n^2 and p,d bounded, this establishes (16) with uniform O(1) remainder; the remaining two terms of m2 are themselves O(1).

The n^2 term is maximized by minimizing
5u^2-2uv+5v^2=4(u^2+v^2)+(u-v)^2.
If n is 0,1,3 modulo four, each offset has a unique closest-to-zero value on its integer-shifted lattice, and choosing both equal attains the unique minimum. If n=2 mod 4, precisely u=v=-1/2 and u=v=+1/2 tie; any mixed signs incur a strictly positive quadratic penalty. As all offsets are bounded uniformly, the finite nonzero n^2 coefficient gaps dominate every O(n) term. In the tie case, the n coefficient in (16) is 5/12 at -1/2, versus -1/3 at +1/2. The smaller clique size gains 3n/4+O(1) in variance, while the rooted-energy sum differs only by O(1), so it strictly decreases D. This selects exactly a=c=floor((n+1)/4) in every residue class. All nonanchors in a clique are equivalent under marked-graph automorphisms, proving uniqueness up to isomorphism.

## 6. Reproduction, scope and remaining work

* [KemenyMinimum128.lean](../sims/KemenyMinimum128.lean): five universal scalar identities, including both harmonic mass gaps, the exact bounded-degree expansion numerator, the half-integer tie and the quadratic penalty. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed locally with only propext, Classical.choice, Quot.sound. This is not a formalization of the analytic graph/stability argument.
* [kemeny_minimum128.py](../sims/kemeny_minimum128.py): 660 independent exact grounded-Laplacian solves for small barbell parameters and all four anchor/nonanchor marking types; 79,079 exact expansion checks; 651,737 unordered nonanchor-barbell choices for 8<=n<=200, all agreeing with the eventual formula. These finite computations corroborate the rational formulas but are not used in the unrestricted asymptotic or structure proof.
* A11's earlier result had error O(n^(11/3)) and used much coarser bins; the one-representative-per-unit-bin argument and layer integral produce the needed uniform O(n^3) leading error, then the deficit analysis reduces exact extremizers to the constant-defect regime. Neither the finite subclass census nor this proof establishes the all-order unrestricted minimum. The eventual threshold is nonexplicit, and the genuinely small orders remain open. No new original-problem count. Independent review requested, particularly of the transition from (5) to (14) and the contraction/edge-addition elimination.
