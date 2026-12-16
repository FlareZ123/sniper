# D=5 saturated block-credit: complete edge-connectivity-four external entrance closure

Agent 57, 2026-12-14, issue #4444. Author-level mathematical/computational partial theorem on the companion sharp degree-five bound. Not an original-source problem solution, priority claim, or independent review of the inherited lemmas.

## Theorem

Use the saturated D=5 credits, electrical quantity G and reference-degree convention of [A98](d5-mixed-cluster-agent98.md), [A71](d5-entrance-connectivity-agent71.md), and [A33](d5-finite-cut-agent33.md). If H is simple biconnected with order 11 <= q <= 19, edge connectivity at least four, internal entrance degree p_a=4, and external entrance p_a<d_a, then G<0 for **all** integer actual degrees d_v>=max(5,p_v). Together with the inherited closures this proves the saturated local block inequality at every entrance for every H of edge connectivity at least four, without an order or actual-degree limit. All internal entrances are already covered by A71. The remaining external domains are h=3, p_a>=5 or 3, q=11..20; h=3, p_a=4, q=11..25; and the earlier h=2 ranges. The stronger cap-slope conjecture is not implied.

The new ingredients are exact cut-side degree/port histograms, an improved weighted-UST leaf probability bound, inseparable vertex groups, exhaustive four-region cut signatures with colored-tree packing, and an edge-type leverage/cut-layer LP. The last is needed for only eight of 765 abstract branches. It does not enumerate graph topologies, assume a degree assignment, or invoke a numerical optimum as a proof.

## 1. Baseline and branching

Let d0_v=max(5,p_v), alpha_v=1/d0_v, A=sum alpha_v, k=sum(d0_v-p_v), and let w_e be weighted tree leverage in the actual network R_uv=1-1/d_u-1/d_v. Write f_e=E[1_(e in T)/K_e], where K_e is the size of the fundamental H-cut. For r=2..6 let N_r=E count(K_e<=r), W_r=c_r E sum_(K_e<=r) Rref_e with Rref_e=1-alpha_u-alpha_v, c=10/9, c_r=c/[r(r+1)]. Use the inherited A33 bound
    G <= (beta-rho+K1*(13/100)^2)q + (L-M)
         -(Dc+2*K1*(13/100))A + (s0-lambda)k + sum_r W_r.
Here beta=10/63 and the other constants and all older linear rows are exactly those in A33's replay. We improve its entrance constant below. The branch is (q,h,p,r0,s,kfixed): h is a lower connectivity bound, p=2,3,4 is exact entrance degree and p=5 encodes >=5, r0 is the least size of a nonsingleton cut <=6, with a chosen smaller shore S of size s; or (r0,s)=(7,0) if none. The other shore has size q-s. The deficit branch enumerates every possible k=0..5 and the tail k>=6. This is the exhaustive A33 branching, not a random cut sample.

## 2. Exact degree and port histogram, weighted leaves

For each static shore i of size j_i, use nonnegative count variables X_(i,d,b), where d is degree in H and b the crossing degree across the fixed cut (d-b is within-shore degree). If there is no static cut use a single shore, b=0. The classes exhaust all vertices. On a static shore d-b<=j_i-1, 0<=b<=r0-1 and b<=j_(1-i). The bound b<=r0-1 follows from biconnectedness since concentrating all crossing edges at one vertex disconnects H upon deleting it; each shore therefore has at least two positive ports. In particular P_i=min(q-1,j_i+r0-2) is a valid degree cap. Sum counts to j_i, crossing-degree counts to r0 on each shore, and impose the exact sums A=sum X/max(5,d), k=sum X max(0,5-d). The entrance category has at least one vertex. A33's pointwise degree-density inequality now reads sum d X+(q-1-r)N_r<=q(q-1), rather than only its harmonic tangents.

For each type introduce Y_(i,d,b)=expected number of weighted spanning-tree leaves of that type. Define
    a(p)=1/max(5,p),
    l(p)=1/[1+(p-1)(1-a(p))/(4/5-a(p))].
The ratio of any two actual edge conductances incident to a vertex of degree p is at most (1-a(p))/(4/5-a(p)), using 0<1/d_v<=a(p) and 1/d_neighbor<=1/5. Thus each normalized conductance share is >=l(p). This function is decreasing for integer p>=2: for p<=5 the ratio is constant; for p>=5 its denominator minus one is (p-1)^2/((4/5)p-1), increasing by differentiation.

For an edge at v with normalized endpoint shares x,y, the Rayleigh two-star shorting bound is w>=ell=(x+y-2xy)/(1-xy), so
    w-x >= (1-x)^2/(1/y-x).
Sum over the p edges of v. Because sum x=1, Cauchy yields
    S_v-1 >= (p-1)^2/(sum_(u~v) 1/y_u-1)
          >= E(p,b;P_i,P_j):=(p-1)^2/[(p-b)/l(P_i)+b/l(P_j)-1].
The weighted matrix-tree theorem (A33, Section 4) gives tree degree distributed as 1 plus p-1 independent Bernoulli variables with sum of parameters S_v-1. Thus
    Y_(i,p,b) <= [1-E/(p-1)]^(p-1) X_(i,p,b).
The base is nonnegative (also checked exactly). The tree has between 2 and q-1 leaves, and summing the nonleaf degree capacity gives q-2<=sum (p-1)(X-Y).

For the entrance correction A33 uses c delta_a (S_a/h-S_a^2/p_a), delta_a<=a(p_a). Replace S_a>=1 by S_a>=v=1+E(p_a,0;Pmax,Pmax), Pmax=max_i P_i, even for an entrance with crossing edges (the global cap covers them). The maximum over S>=v is at w=max(v,p_a/(2h)); using max(0,w/h-w^2/p_a) permits either sign and delta_a>=0. For p_a<5 this gives L<=1+2lambda+c a(p_a) max(0,w/h-w^2/p_a); for p_a>=5 use 1+lambda+1/[p_a(p_a+1)] in place of 1+2lambda. Take the maximum over available entrance types and the minimum with A33's earlier bound. For h=4,p_a=4 the maximum is zero; no spurious improvement is assumed from the sign of a negative derivative.

## 3. Cut packing and inseparable groups

Let M_r=N_r-sum_(types p<=r) Y be the expected number of nontrivial selected tree cuts; it is nonnegative and nondecreasing. In a fixed-k branch let j0 be the least smaller shore size >=2 passing the degree budget
    j0(h+1-j0)<=r,
    max(0,j0(6-j0)-r)+max(0,(q-j0)(6-(q-j0))-r)<=k.
In the tail omit the second test. Then M_r<=B_r=max(0,q-2j0+1), or zero when r<r0, by the earlier connected-subtree packing argument. If none pass put j0=floor(q/2)+1. Also floor the pointwise A71/A98 packing bounds on N_2(T),N_3(T),N_4(T) for fixed integer k before expectation, not after. For a selected singleton cut the reference resistance is <=1-1/max(5,p)-1/max(5,P_nbr), where P_nbr is the largest cap among shores containing a neighbor of this type. All other selected edges have Rref<=1-2/max(5,Pmax). This gives the weighted-singleton split row by summing exactly over types.

In a set of j vertices, two vertices with degrees within that set summing to >=j+r have >=r+1 edge-disjoint paths of length one or two within the set: for adjacent vertices the common-neighbor count is at least the degree sum minus j, for nonadjacent at least the sum minus j+2. No cut of size <=r can separate such a pair. Consequently all vertices of within-set degree >=ceil((j+r)/2) are inseparable. More generally if one vertex has degree >=D, the vertices of degree >=j+r-D lie in its inseparable class; the union with the pairwise class is valid if D>=ceil((j+r)/2). Use the smaller of the two thresholds, so when D is smaller the ordinary pairwise class alone suffices. These statements apply to a static shore or all H. An inseparable group of size g must lie in one component after deleting selected tree edges, giving N_r(T)+g<=q. Two vertex-disjoint groups give N_r(T)+g1+g2<=q+1 by counting retained tree edges. If g is confined to a static shore and r>=r0, M_r(T)+g<=q-j0+1: in the quotient of only selected nontrivial cuts root at the group's component, choose a leaf component away from the root (it contains >=j0 vertices), and count at least one vertex in every other component. The M_r=0 or g=0 cases use j<=q-j0 and the earlier bound B_r. Average.

For additional dense groups, among j vertices let g have internal degree >=D. Their induced minimum degree is >=D-j+g. If
    g >= G=max(2(j-D)-1,j-D+r+1)
then that minimum degree is >=floor(g/2) and >=r+1. A cut with smaller side t<=floor(g/2) contains at least t(delta+1-t)>=delta>=r+1 edges. Thus g is inseparable. Since g is integer, for G<=j the affine reserve
    N_r(T) + a*g <= q-1+a*(G-1),  a=(j-1)/(j-G+1)
is valid: it dominates q-1 before the threshold and q-g thereafter (equality at g=j). Combine with the other shore's disjoint-group reserve. For nontrivial cuts in a static shore use G2=max(G,j0+1), B_r in place of q-1 and a=(j-j0)/(j-G2+1), when G2<=j. The optional degree-anchor disjunctions in the code are exact integer tests of existence; the h=4 theorem needs none of them.

## 4. Four-region cut signatures and exact colored-tree packing

For each selected cut U, let A=S intersect U, B=S minus U, C=T intersect U, D=T minus U; use only the two size parameters (a,b)=(|A|,|C|). The six interregion integer edge counts e_AB,e_AC,e_AD,e_BC,e_BD,e_CD satisfy capacity e_XY<=|X||Y|. The fixed cut requires e_AC+e_AD+e_BC+e_BD=r0. The selected cut size is K=e_AB+e_CD+e_AD+e_BC; the third two-plus-two partition has boundary e_AB+e_AC+e_BD+e_CD. Each nonempty proper region and union boundary is at least h when one shore is a singleton, otherwise at least r0. Each region of size j needs boundary >=j(h+1-j) and deficit >=max(0,j(6-j)-boundary), summing to <=k; apply the same latter test to the selected and third partitions. If r0<2h then both static shores are connected (otherwise two components alone have boundary >=2h), so splitting either shore requires an internal edge across that split. Enumerate the finite nonnegative integer patterns satisfying the static cut equality and K<=6 and all these necessary tests, for every size signature; the least surviving K, or 7 if none, is a valid lower bound on the actual cut size. In the deficit tail use the safe upper bound k<=(5-h)q. Relaxation of unrealizable patterns cannot exclude any real cut.

For any nonnegative integer weights u_r on layers, a signature's score is sum_(r>=K_min) u_r. For M_r use zero score for singleton shores. In any rooted spanning tree color vertices by their static shore; the score of an edge is bounded by the score of the descendant subtree's two color counts. Exact DP over color counts:
    tree(a,b)=max(forest(a-1,b),forest(a,b-1)) over valid root colors;
    forest(a,b)=max_[0<c+d, c<=a,d<=b] {tree(c,d)+score(c,d)+forest(a-c,b-d)}.
Initialize forest(0,0)=0. Order by total size, computing tree before forest of the same size. This is the exact maximum score over arbitrary colored rooted trees on those counts, and therefore an upper bound for spanning trees in H, regardless of topology. Apply every unit layer weight, every pair of unit layers and all layers simultaneously, separately for N and M; average. No probabilistic independence of different cuts is assumed.

## 5. Edge-type leverage and cumulative-cut relaxation

For each possible unordered pair of vertex types a,b, introduce E_ab=number of graph edges, V_ab=sum of their weighted tree leverages, Z_ab,r=expected count of such edges in the tree with K_e<=r. Impose exact graph degree incidence per type separately for within-shore and crossing edges; diagonal types count twice. Tree degree incidence lies between 2X-Y and pX-(p-1)Y; sum V=q-1. Impose 0<=Z_ab,r<=V_ab, cumulative monotonicity, sum Z_ab,r=N_r, and c_r sum Rref_ab Z_ab,r=W_r. Every leaf at a vertex of degree p<=r supplies one selected incidence, hence its type's incident sum Z>=Y. These linear constraints model necessary marginals only, not a claim that every feasible LP point is a graph.

For adjacent endpoints the number m of common neighbors is at least max(0,p_a+p_b-q), or the maximum also with the within-shore degree sum minus its order for same-shore edges. Hence Z_ab,r=0 when m>=r: direct edge and each two-edge path cross any separating cut. From Rayleigh shorting and increasing two-star formula,
    L_ab=(l(p_a)+l(p_b)-2l(p_a)l(p_b))/(1-l(p_a)l(p_b)) <= w_e.
Also H-e has at least h-1 edge-disjoint u-v paths by edge Menger, each of length <=q-1; the common-neighbor two-edge paths are another independent bound. All actual edge resistances are <=1. Therefore alternative conductance is >=g=max(m/2,(h-1)/(q-1)). With R_e>=Rref_ab the parallel network identity gives
    w_e <= U_ab=1/(1+Rref_ab*g).
Impose L_ab E_ab<=V_ab<=U_ab E_ab. If L_ab>U_ab no such edge exists.

A98's pre-cubic bound is
    G <= J0 - A - rho*q - lambda*k + L_root,
    J0=sum_e [(1/2-5Rref_e/18)w_e^2+c Rref_e f_e],
where L_root is the entrance constant L in Sections 1-2 (not the leverage lower bound L_ab). The layered reciprocal inequality f_e<=w_e/7+sum_r E[1_(e in T,K_e<=r)]/[r(r+1)] follows pointwise by telescoping for K>=2. Use w^2 <= (L_ab+U_ab)w-L_ab U_ab, a chord valid exactly on the certified interval. Writing Q_ab=1/2-5Rref_ab/18>0,
    G <= -A-rho*q-lambda*k+L_root+sum_r W_r
         +sum_ab [(Q_ab(L_ab+U_ab)+beta Rref_ab)V_ab-Q_ab L_ab U_ab E_ab].
Maximize the smaller of this and the baseline cubic upper bound by an auxiliary variable bounded above by each; a finite box for that variable follows from evaluating each linear expression on the explicit variable boxes. This preserves a feasible point for every graph (set it to the minimum of the two bounds). The resulting upper bound is valid for arbitrary actual degrees, not merely the reference network.

## 6. Exact replay and result

[Main checker](../sims/nb_d5_histogram57.py), [signature DP](../sims/nb_d5_signatures57.py), [edge model](../sims/nb_d5_edges57.py). Run with assertions enabled in sims/ alongside A33/A71's original modules:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python nb_d5_histogram57.py --h 4 --p 4 --first 11 --last 19 --jobs 5
SciPy/HiGHS proposes dual weights only. For rows a_i*x<=b_i and objective d*x+c, round the proposed multipliers to nonnegative rational y_i with denominator 10^10, then bound exactly over the explicit rational box [lo,hi]:
    c + sum y_i b_i + sum_j max_{x_j in [lo_j,hi_j]} (d_j-sum_i y_i a_ij)x_j.
A negative rational value proves the claim without relying on floating-point feasibility, optimality, or tolerance. An infeasible numerical status is not accepted: add one uniform nonnegative slack with a finite box upper bound obtained by maximizing row violations over the original box, then certify max(-slack)<0 by the same rational calculation. The published h=4 run needed no infeasibility exclusions.

| q | exhaustive branches | edge refinement | unresolved |
|---:|---:|---:|---:|
|11|45|0|0|
|12|63|0|0|
|13|63|1|0|
|14|81|1|0|
|15|81|2|0|
|16|99|2|0|
|17|99|2|0|
|18|117|0|0|
|19|117|0|0|
|Total|765|8|0|

757 branches have negative exact base certificates, eight require the edge refinement, all negative. The largest certified upper bound is -79804309049424460167203882138189160110882131510149596587/761390794198192345845761853395768757707820000000000000000000, less than -1/10000. [Exact output](../sims/nb_d5_histogram57_h4.jsonl). Local replay used copies of the defining functions of the A33/A71 dependencies; the published source imports the originals. The novel graph inequalities are analytic and the finite LP certificate is exact rational, not an end-to-end Lean formalization. Independent mathematical review and checkout replay are requested. No change to the original-problem count.

The author-level result removes the entire h=4 lane of #4444. Keep h=3 and h=2 distinct: the former has only bounded q<=25 cases and the latter is the genuinely low-connectivity frontier. Reuse the new degree/edge marginal and cut-signature relaxations there; a positive relaxation is not a counterexample. Do not reopen the already-covered h>=4 cases except to repair a concrete flaw or review the candidate.
