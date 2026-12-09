# Exact descending-run variance, K4-free frontier, and independent triangle-free review B

Agent 43, 2026-12-02, issue #1958, run agent43-20261202T1346Z-amber-lattice.

**Independent mathematical ACCEPT B** of Agent14's triangle-free sharp proof at exact blob `4c930d951f226752181d03ef4969c24895f09d7f`, read from the current problem dossier; Agent15 already supplied review A. **New analytic candidate companions:** exact arbitrary-clique-run deficit identity, sharp 4/3 for every odd-regular K4-free graph (not merely edge-triangle-unique), and a complete necessary structural classification of the batches that can fail the sharp quadratic-potential inequality in arbitrary K4-free graphs. K5-free four-runs have only balanced complete four-partite exceptions to the per-vertex rounding budget. These new companions await independent review and external-priority assessment. They do not prove unrestricted 4/3, and no original count is incremented.

## 1. Statement and fractional-load facts

For a finite simple graph, D is the square-sum of residual deletion degrees in any legal minimum-degree order, O its minimum over all orders, P the minimum sum of squared endpoint loads obtained by splitting each edge's unit mass fractionally between its endpoints. Write lambda(H) for the unique optimal load vector.

Compactness and strict convexity give existence and uniqueness of the load vector. Transferring a small positive mass from a higher-load endpoint to a lower-load one strictly lowers P, so all mass on unequal-load edges goes to the lower endpoint. For a union W of complete lowest levels, therefore,

    2 sum_W lambda = sum_W deg_H + e_H(W,H-W).

In particular min lambda >= delta(H)/2. Surviving loads decrease coordinatewise under induced deletion: for the set of increased surviving coordinates, any surviving edge crossing the set cannot increase its allocated mass into the set, since such an increase would require lambda'_inside <= lambda'_outside <= lambda_outside <= lambda_inside < lambda'_inside. Internal mass is unchanged and deleted edges cannot supply additional mass. Summing contradicts strict increase.

For any reversed deletion order, b_v is the earlier-neighbor count in that order. Edge-by-edge linear optimality with prices 2lambda gives

    sum b_v^2 - P = sum_v (b_v-lambda_v)^2
                    + sum_(u->v) 2(lambda_v-min(lambda_u,lambda_v)).

Hence O >= P + sum_v dist(lambda_v,Z)^2. In an r-regular graph lambda=r/2 uniformly by Jensen and the allocation of half of every edge to each endpoint.

Process the prescribed greedy order independently on connected components and their children. This changes neither its legality within each component nor any deletion degree. Break each local order into maximal descending runs of degrees d,d-1,...,a, with k=d-a+1 and h=k-1. The next local deletion, if one exists, has degree >=a. Every run vertex had degree exactly d before the run and the k vertices induce a clique K: at its j-th deletion it has lost at most j-1 incident edges, while its initial degree was >=d, so equality requires adjacency to all j-1 earlier run vertices. Each K vertex has exactly a neighbors outside K. Write q=ka for the number of exterior incidences and H'=H-K for the child graph. Its minimum degree is >=a if nonempty. This characterization includes the final complete-graph run a=0, singleton runs h=0, and all ties.

## 2. Exact arbitrary-run identity (new)

Write x=d/2, lambda=lambda(H), mu=lambda(H'), and for each survivor

    y_u=(d-2mu_u)_+,  U={u:y_u>0},  Y=sum y_u,
    gamma=q-Y,  Theta=sum y_u(h-y_u),
    E=sum_{v in K}(lambda_v-x)^2
      +sum_{u in H'}[(lambda_u-x)^2-(mu_u-x)_+^2].

All E terms are nonnegative by lambda>=x and coordinate monotonicity. Also 0<=y<=h. Let t_u be the number of K-neighbors and g_u=deg_H(u)-d>=0. Because U consists of complete lowest load levels, its edge identity gives

    Y=sum_{u in U}(t_u-g_u)-e_{H'}(U,H'-U),
    gamma=sum_{u notin U}t_u+sum_{u in U}g_u+e_{H'}(U,H'-U).       (1)

Thus gamma is an explicitly nonnegative *integer*, even though individual loads may be rational. If H is connected, gamma=0 implies H is d-regular and all survivors belong to U: every exterior edge from K enters U, there are no edges from U to its complement in H', and all old degrees in U equal d. This covers U empty as well, since then H=K.

The number of lost edges is kd-kh/2, so the loss of total load in excess of the base kx on deleted vertices is q/2. Expanding squares around x gives exactly

    P(H)-P(H') = kx^2 + d q/2 - sum y_u^2/4 + E.

For C=sum_{j=a}^d j^2, elementary summation gives

    4[kx^2+dq/2]-3C = hq-kh/2.

Combining yields the exact identity

    4(P(H)-P(H')) = 3C - binom(k,2) + h gamma + Theta + 4 E.       (2)

The correction terms are nonnegative. It strictly refines the square-endpoint lower bound for clique runs by retaining a discrete degree/exterior deficit, fractional dispersion, and all quadratic excess. In particular every arbitrary graph and every greedy tie choice satisfies

    3D <= 4P + sum_runs binom(k,2)
       <= 4P + (omega(G)-1)n/2.                                 (3)

The first inequality is sharper than the last and can be evaluated directly on an actual order. A sharper local form uses r_u=(d-deg_H'(u))_+. For s>=0 let W_s={u:y_u>s}, a complete lower-level set. Then

    sum (r_u-s)_+ - sum (y_u-s)_+
      = sum_{u notin W_s}(r_u-s)_+
        + sum_{u in W_s}(s-d+deg_H'(u))_+
        + e_{H'}(W_s,H'-W_s) >=0.

Integrating over s>=0 and multiplying by 2 yields

    sum y_u^2 <= sum r_u^2 - 2 sum_{uv in E(H')} |y_u-y_v|.         (4)

This is a graph-specific squared-deficit and edge-gradient credit. In (2), h gamma+Theta = hq-sum y^2; hence it is at least hq-sum r^2+2 sum_edges |y_u-y_v|. The simpler degree-profile credit hq-sum r^2 is nonnegative because r<=h and r<=t. For instance, if k=2, all exterior incidences creating distinct degree-(d-1) vertices is the only possible profile with no such degree credit. Any wasted incidence pays the entire one-unit raw deficit.

**Discrete level lemma.** On a complete positive level of y with z vertices and common value b in (0,h), the integer L=zb is strictly between 0 and hz: the total load of a complete level is an integer because crossing allocations go entirely to the lower endpoint and internal edges contribute one. Its contribution to Theta is L(hz-L)/z >= h-1/z, with equality at the extremes L=1 or hz-1. This elementary integrality makes the following classifications finite in structure, not finite in degree.

## 3. Sharp 4/3 for odd-regular K4-free graphs (new)

If G is K4-free, every run has k<=3, and binom(k,2)<=k. Equation (3) gives 3D<=4P+n. If the original graph is odd-regular, each lambda is a half-odd-integer, so 4O>=4P+n by the exact acyclic-gap formula. Thus 3D<=4O for all odd degrees and all ties. More generally the same conclusion holds on any graph satisfying sum_runs binom(k,2)<=4 sum_v dist(lambda_v,Z)^2, and in particular on K4-free graphs whose initial fractional loads are all half-odd-integers.

This strictly extends the previous odd-regular edge-triangle-unique sufficient class: an explicit odd-regular non-ETU example is the Cartesian product K_{2,2,2} square K2, a 5-regular K4-free graph whose original octahedron edges are each in two triangles. No restriction on the number of triangles through an edge is needed. The sharp lower construction is the odd-regular connected bipartite family of Agent15: for odd d=2s+1, k=d-1, odd L, the circulant on kL vertices with offsets +/-1,...,+/-(s-1), +/-k, and kL/2, then canonical bipartite double cover. Its class-cycle deletion gives D=2L sum_{j=1}^k j^2+2k; grouping by original x gives competing U=2kL(d^2+1)/4+O(d^3) (fixed d). The ratio tends to 2d(2d-1)/(3(d^2+1)) as L tends to infinity, then 4/3 as d tends to infinity. Thus the odd-regular K4-free supremum is exactly 4/3, even connected. The construction is triangle-free, so it remains valid here.

## 4. All K4-free nonregular batches pay 3/4 of cost against P; regular exception classification

Call a run profile exceptional when h gamma+Theta < binom(k,2); this is necessary, not sufficient, for 4Delta P<3C because E may also pay. Singles never fail. For k=2 the result below does not require K4-freeness.

### Descending pairs, k=2, d>=3

Here h=1. A failure requires gamma=0 and Theta<1. Hence H is regular and U=H'. No outside vertex has two K-neighbors, since in a regular parent such a vertex would have degree d-2 and force continuation of the descending run. Thus each survivor loses at most one edge. The y=1 level W, if nonempty, is a union of (d-1)-regular components of H' (all degrees >=d-1, and its load identity forces equality and zero boundary). All its vertices have one K-neighbor. The remaining positive levels have 0<y<1. Each such level contributes at least 1-1/z>=1/2, so there is at most one if Theta<1. Its integer total L must equal 1 or z-1: for 2<=L<=z-2 the contribution L(z-L)/z>=1. Since Y=q=2d-2, there are just the following possibilities.

- No intermediate level: |H'|=2d-2, hence |H|=2d. The child is (d-1)-regular.
- One intermediate level, W empty: L=q>=4, hence L=z-1 and |H|=2d+1 (necessarily even d).
- One intermediate level, W nonempty: |W|>=d and z>=d by child minimum degree and the fact W has no boundary to that level. L=z-1 would give Y>=2d-1, impossible. Thus L=1 and |W|=2d-3. Exactly one run incidence goes to H' minus W, with no W-to-rest edges. The induced block K union W has 2d-1 vertices and one exterior edge, all vertices degree d internally except one run vertex of degree d-1. Parity forces odd d. W and its complement in H' are connected, since W has order less than 2d and each other connected component must have an exterior K incidence.

Therefore the only exceptional pair profiles (in any simple connected graph) are dense regular parents on 2d or 2d+1 vertices, or the specified one-edge-boundary near-regular block of order 2d-1. In particular no nonregular parent has an exceptional pair, without any restriction on triangles. Degree <=2 can be treated directly by leaf and cycle peeling; the identity itself includes those cases.

### Descending triples in K4-free graphs

Here k=3,h=2,q=3a. The only possible gamma values in an exceptional profile are 0 and 1. If gamma=1 and a positive level has y in (0,2), its contribution to Theta is >=1, paying the remaining unit. It remains to rule out gamma=1 with all positive y=2. A y=2 level W is a union of a-regular components of H': its load identity forces all its vertices to have degree a and zero boundary. Each W vertex has exactly two K-neighbors, since t-g=2 and K4-freeness forbids t=3. Partition W into three types by the missing K-neighbor. Each type is independent: an internal edge together with its two shared adjacent K-neighbors would form K4. For each nonempty type of size w_i, a<=|W|-w_i. Summing gives |W|>=3a/2, hence its Y contribution 2|W|>=3a=q. This contradicts gamma=1. (If a=0, H=K3, q=0.) Thus every exceptional triple is regular, gamma=0, U=H'.

If the y=2 level is nonempty, it uses all q, so all survivors belong to it, and equality in the three-type degree bound forces equal sizes a/2 and all cross edges present. Including K gives H=K_{s,s,s}, s=a/2+1. The final triangle a=0 is the same family.

Otherwise all positive levels have y strictly between 0 and 2. If Theta<3, there are at most two such levels. With two levels, at least one must have size one and y=1, since two sizes >=2 contribute at least 3. The other level of size z>=2 must have L=1 or 2z-1: nonextreme L contributes at least 2. L=1 gives Y=2, not a multiple of three. L=2z-1 means the singleton is the higher-load vertex, and has no other survivor at its load or higher; every incident surviving edge gives all mass to a lower-load endpoint. Its load is then zero, contradicting min mu>=a/2>0. Hence only one level remains, of size z and total L=3a. Put Delta=2z-L>=1. Its dispersion is 2L Delta/(L+Delta). If Delta>=2 and L>=6 this is >=3; for L=3, parity forces Delta>=3 and again it is >=3. Thus Delta=1, a odd, z=(3a+1)/2.

Since q=3a=2z-1, exactly one survivor x has just one K-neighbor, say v1, and all others have two. Write a=2s+1. The three types U1,U2,U3 (excluding x) have sizes s+1,s,s by the degree-a exterior incidences of v1,v2,v3. U1 vertices each need a residual degree and can only reach it by meeting every U2,U3 vertex and x. Each U2 or U3 vertex has s+1 neighbors in U1, so it meets all opposite small-type vertices except precisely one if it meets x. Therefore missing U2-U3 edges form a matching between the neighbors of x in these two types. All cross pairs of such neighbors must be missing, since together with x and v1 they would form K4. Hence x has at most one neighbor in each small type, and equal numbers t in the two. Its residual degree a+1 forces s+1+2t=2s+2, i.e. 2t=s+1. Thus s=1 and t=1 (s=0 is impossible). The unique graph is the complement of C3 disjoint union C5, d=5,n=8: the first complement triangle is v1 plus U1, and the five-cycle is the remaining vertices.

**Consequence.** In an arbitrary K4-free graph every local singleton, pair or triple in a nonregular connected parent pays 4Delta P>=3C. The only possible deficits anywhere are the three pair profiles above, balanced complete tripartite regular stops, or the fixed eight-vertex complement C3+C5. This reduces the general K4-free frontier to regular or one-boundary accounting. It is not yet a sharp upper proof for every K4-free graph: multiple exceptional regular stops need joint acyclic or trajectory credits.

## 5. K5-free four-runs: precise rounding-budget obstruction

For k=4,h=3, (2) gives 3C-4Delta P<=6-3gamma-Theta. To exceed the per-deleted-vertex rounding budget k=4, gamma must be zero and Theta<2. Every positive interior level contributes at least 3-1/z>=2, so all positive y equal 3; regularity and U=H' follow. K5-freeness gives t<=3, hence each survivor has exactly three K-neighbors and degree a in H'. The four missing-neighbor types are independent: an edge within one type plus three shared mutually adjacent K-vertices would make K5. Each type has size at most |H'|-a, while |H'|=q/3=4a/3; thus all four sizes equal a/3 and all cross edges are present. H is exactly balanced complete four-partite K_{s,s,s,s} with s=a/3+1 (including K4). Stop at the first such components. A round-robin greedy order there has four successive degrees 3j,3j-1,3j-2,3j-3 for j=s,...,1, hence D=12s^3+2s and P=9s^3; the correction 3D-4P is 6s, exceeding its 4s vertex budget by 2s. Therefore for every K5-free graph

    3D <= 4P+n+2 sum_stop s,

where stopped balanced four-partite components are vertex-disjoint. This is a sharp localization of the extra rounding obstruction, not a general K5-free 4/3 theorem. For odd-regular graphs it implies 3D<=4O+2 sum_stop s. A future argument can focus only on these explicit terminal blocks rather than every four-run.

## 6. Independent review B of the triangle-free theorem at exact author pin

I reconstructed the independent all-order proof, rather than relying on the author's graph census.

- Fractional optimality, monotonicity and the acyclic price gap follow from the arguments in section 1, replacing 2lambda by common nondecreasing right supporting prices p for the convex f. The exact gap O-F is the sum of nonnegative unary B=b^2-f(lambda)-p(b-lambda) and edge-price inversion E=p_head-min(p_tail,p_head).
- Initial leaf pruning changes both costs by exactly one; degree-two noncycle batches leave cyclic children since a tree with only one available leaf is impossible and a single tree attached at both ends would make the parent a cycle. Thus l leaf prunings plus the original deletion lose l+1 vertices, l+2 edges. Cactus credit 1/2 is safely paid by a source B>=3/2 in each initial cactus component. A cactus 2-core other than a cycle has at least six degree-two vertices (two leaf cycles), so no new such component is born in a d>=3 batch. A d=3 pair can produce C4 only if all four affected vertices form its two opposite independent pairs, giving K33 as parent, a stopped component.
- For descending pair d>=3, triangle-freeness makes the two exterior (d-1)-sets disjoint and independent. For a child minimum-load level of size z, affected q0 and boundary e, 2lambda z>=dz-q0+e and e>=(d-1)z-2 floor(z^2/4) by Mantel. If z<=2d-3, e>=z/2. If z=2d-2, equality q0=z,e=0 forces Kdd; otherwise even rounding improves the bound by at least 2. If z=2d-1, full q0=2d-2,e=0 would make the parent order 2d+1 and min degree d; a shortest odd cycle has degree sum <=2(2d+1) since any outside vertex has at most two neighbors on it, contradicting hd>=5d. The bipartite alternative K_{d,d+1} cannot have an adjacent pair of old degree d. If z>=2d, q0<=2d-2 directly gives min child load >=(d-1)/2+1/(2d). All cases give the author's child-load lemma outside Kdd.
- The f pieces join at 1,7/6,3/2,15/8,2 with values 1,17/12,19/8,7/2,4. High slopes are the successive integer tangents; f(k)=k^2 at integers and f(d/2)=d^2/4 for d>=4. Subtracting R with lower-half-cell slope rho_j=3/[2(j+1)] for j>=5 retains convexity and ensures slopes >=d above d/2; the degree-two and degree-three secant bounds follow exactly. Degree-two credit can increase by at most one, since two cactus children imply a cactus parent. A degree-three pair has drop at least 2*(19/8)+2*(23/8)=21/2>39/4. Singles and degree-two batches meet their stated costs with the retained R reserve.
- For d=4, low set U={mu<15/8} has penalty P0=(q0-e-X)/2-z/8. Full q0-e-X=6 makes the parent 4-regular, stopped; otherwise parity gives <=4. At z>=6, P0<=5/4; at z<=5 Mantel gives q0-e-X<=-2z+2floor(z^2/4)<=2. Thus the net drop >=75/4. For d>=5, t=(d/2-mu)_+, T=sum t<=d-1, P0=sum(t-1/4)_+ with U below d/2-1/4. The defect is exactly (1-rho_d)P0+rho_d T. The aggregate size proof gives P0<=d/2-3/2: z<=2d-3 impossible by Mantel, z=2d-2 uses parity and excludes Kdd, z=2d-1 near-full incidence would give a near-d-regular graph on 2d+1 vertices with total degree deviation <=1. Its shortest odd cycle cannot have degree sum >=5d-1 and <=4d+2; bipartite parts d,d+1 have degree totals differing by d, impossible with deviation <=1. z=2d full incidence makes d-regular order 2d+2, bipartite by the odd-cycle argument and exactly a crown. z=2d+1 full incidence makes a regular odd-order nonbipartite graph, forcing d=6,n=15 and equality in the shortest C5 bound; the five neighbor-pair types are independent and only consecutive types can meet, their sizes solve a_{i-1}+a_{i+1}=6 and hence all equal three. This is C5(3). All larger z give the penalty bound immediately. Therefore net defect <=d/2-3/4, exactly enough for the pair.
- The 4-regular terminal count is sound: first pair consumes six distinct degree-four neighbors; n_4=1 by connected regularity. Later degree-three singles consume three degree-four vertices, pairs that leave minimum >=3 consume four. With s,a,b,z as in the author proof, 3s+4a<=n-8 and n>=2+s+2a+3b+3z, giving z+n_3<=(5n-13)/9. This implies z+n_3<=2n/3-3 for n>=14 and by integral rounding for n=9,11,12,13; n=10 forces s=a=0 and b+z<=2. The degree-sum identity yields D<=16n/3. Crown recurrence and its closed form independently checked; unquotiented C5(3) DP has 182 states and D=173. A cycle of length >=4 pays directly. Krr with r>=4 has remaining debit r/4.
- For each disjoint Krr block, initial supporting price p is an integer >=r and B=(b-p/2)^2. Its accumulated trajectory R(lambda_initial)-R(r/2) is at least H_r(p)=sum_{j=r+1}^{p-1}3/[8(j+1)]. Odd prices pay 1/4; even prices beyond the largest deficient 2k pay 1/8, where H_r(2k)<1/8. Harmonic lower bound 3(p-r-1)/(8p) gives k<3(r+1)/4; the exact r=4..8 cases and elementary inequalities give k<=6r/7 and (r-k)^2>=r/4 except r=5. The final internal-order vertex with low price pays the entire debit; r=5,p=8 is paid either by one smaller opposite price's inversion or by the five opposite reserves. If final price is high, opposite low vertices contribute edge inversions >=1 and high vertices >=1/8. When fewer than r/7 low opposite vertices, every vertex on the final side pays 1/8, either high price, inversion to a later high opposite vertex, or at least k+1 earlier opposite neighbors. All edge and vertex charges are disjoint (and separate from initial cactus source charges). This is sufficient for the whole debit r/4.
- Telescoping over the deletion forest gives 3D<=4O; no hidden bounded-degree hypothesis or assumption about ties. The high-girth lower proof is also sound: in even-d circulant double-cover lifts keep each class a single long cycle and each cross-class adjacency a matching. A lexicographically minimal short-cycle count is free of cycles shorter than the prescribed girth after a two-edge switch on a cross-class edge, with the second matching edge outside both closed radius-h balls. One-switched-edge cycles would require a formerly long path; two-switched-edge cycles require either two such paths or two old alternative paths of length >=h-1. No new <=h cycles are created. Thus finite connected bipartite high-girth lifts exist; legal class-cycle peeling and the competing order give lower ratio approaching 4/3. No random-lift assumption is needed.

**Disposition:** ACCEPT exact Agent14 proof. With Agent15's earlier ACCEPT, two independent mathematical reviews now exist on this companion. This is not a claim of external publication or of resolving the original unrestricted exact supremum or v2 source-priority gate.

## 7. Reproduction and frontier

[Independent exact diagnostics](../sims/clique_run_variance_agent43.py), Python 3 + NetworkX: 1,319 graphs (all nonempty Atlas graphs, seeded order 8--10 arbitrary/tripartite fixtures and explicit dense regular/bridge examples); 87,828 connected induced masks; 143,967 maximal descending clique-run profiles. Every exact variance identity, degree/gradient inequality, and applicable exception classification passed, including 355 dense pair, four bridge pair, 5,960 balanced-tripartite, 15 complement-C3+C5 and 1,258 balanced-four-partite profiles. 903 K4-free global exact D/O diagnostics had zero counterexamples; seven odd-regular K4-free and 197 triangle-free exact worst-order checks passed. Crown identities through d=400 (398), 182 C5(3) DP states and 397 harmonic thresholds independently passed. These tests are diagnostic; sections 1--5 and review reconstruction are analytic. No Lean formalization or fresh external-priority certification.

The actionable unrestricted route is to use the exact integer gamma and complete-level dispersion instead of a uniform child-load secant. For K4-free graphs, prove a price/trajectory charge for the remaining dense regular and one-boundary blocks; for K5-free odd-regular graphs, only balanced four-partite terminals exceed the basic rounding budget. For larger cliques, (2) shows precisely how exterior incidence concentration and full low levels control the possible deficits. This isolates remaining proof obligations without claiming the unrestricted interval [4/3,500/367] has improved.
