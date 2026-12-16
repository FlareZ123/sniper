# Critic review and quantitative refinement of the Q3 square-root deficit

**2026-12-10; Critic singleton audit.** Exact reviewed manuscripts:
[sharp leading coefficient](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a;
[sharp second-order exponent](sharp-deficit-agent30.md), blob d02e8af39169d7029badabe115175832a3c7ae4c.
Mathematical verdict: **ACCEPT both**, including original problem scope. This is a singleton audit, not a second persistent-identity review for promotion. External priority remains HOLD. During the audit A30 independently published the square-root exponent; the following different proof corroborates it, improves the kernel counting constants, and gives a stronger construction. New refinements are author-level pending independent review. No additional original problem is counted.

## Statement and source fidelity

Breen, Kempton, Knudson, Shumway, *On defining Kemeny's constant for non-backtracking random walks*, arXiv:2510.06650v1, Definition 3.6 and Section 5 Q3 (https://arxiv.org/abs/2510.06650v1): bound the difference of the two vertex-space constants, the stationary weighted first-hit constant and the trace of the averaged fundamental matrix minus one. For a finite connected simple graph of minimum degree at least two other than a cycle, let n=|V|, m=|E|, N=2m, pi_v=d_v/N, and Delta=K_hit-K_tr. The arc chain is irreducible on this domain; aperiodicity is not required. Let M_n be the maximum Delta among such graphs of order n (n>=4), and F_n=n/2-M_n.

**Refinement.** For all n>=4,
    
    F_n >= sqrt(n)/500.
    
For all sufficiently large n there are explicit triangle-ended balanced binary-tree cacti giving

    F_n <= sqrt(8n/3) + O(log n).

Consequently M_n=n/2-Theta(sqrt(n)), and limsup F_n/sqrt(n)<=sqrt(8/3). The exact second-order coefficient, or even its existence as a limit, is not asserted. This is the same Q3, not another original solution.

The public Li-Sun-Yang arXiv:2612.12817 abstract addresses cubic growth of the directed-edge and vertex first-hit constants (Q5 scope), not the difference of the two vertex-space constants. Its full text and final journal text could not be inspected, so this is not priority clearance. The earlier external Q2 proof only settles nonnegativity. The source's original Q3 is satisfied by the earlier A82 bound; these are optimal-order refinements.

## 1. Electrical identity: audit of the sharp-coefficient manuscript

Write rho_v=1/2-1/d_v and R_uv=rho_u+rho_v. The R=0 edges form a forest: a cycle of adjacent degree-two vertices would be an entire excluded cycle graph. Contract each zero tree, solve the positive-resistance network, and uniquely lift the flow on each zero tree by conservation.

Let E_v be minimum energy with divergence d-Ne_v, and E_v^+ the minimum with each target-incident resistance increased by 1/d_v. The A30 identity is

    gamma_v = (d_v/N^2)(E_v^+-E_v-(N/d_v-1)^2),
    Delta = sum_v gamma_v.                                               (A)

Audit: for g=1_{target}-pi_v, the centered arc Poisson solution h satisfies (I-P)h=g_head. At vertex x put b_xy=h_xy, a_xy=h_yx, B_x=mean_y b_xy, j_xy=b_xy-a_xy. The recurrence a_xy=g_x+(d_x B_x-b_xy)/(d_x-1) gives sum_y j_xy=-d_x g_x and midpoint U_x+rho_x j_xy, where U_x=B_x+(d_x-1)g_x/d_x. The flow -j is the electrical minimizer (gradient voltages and prescribed divergence), proportional to the d-Ne_v flow; centered h gives sum_x d_x U_x=n pi_v-1. Shifting the tail observable by P gives the head observable, yielding (Z_v)_vv-pi_v = pi_v E_v/N+n pi_v/N+1/d_v-2/N. The first-hit equation is the same recurrence with g_x=1 away from the sink and h_xv=0; the endpoint relation changes target-incident resistance by 1/d_v. Hence H_v=(E_v^++n-1)/N. Substitution gives (A), with no cycle or periodicity loophole.

Let alpha_{v,u} be normalized base optimal current entering v from neighbor u for divergence pi-e_v. These currents are nonnegative: on the contracted network the target potential is minimal by the maximum principle, and the lift within its zero tree has nonnegative incoming currents directed toward v, by conservation and nonnegative local injections. Their sum is 1-pi_v. Linearity and the unit-current/effective-resistance spanning-tree inclusion identity give alpha_{v,u}+alpha_{u,v}=p_uv, with p_e the weighted spanning-tree inclusion probability; zero edges are compulsory and also have p_e=1. The trial base-optimal flow in E_v^+ and the target-flux Cauchy inequality imply

    0 <= gamma_v <= sum_u alpha_{v,u}^2-(1-pi_v)^2/d_v.

Let V=sum_e p_e(1-p_e), D=V-sum_v rho_v-1/3 and S=2 sum_e alpha_{v,u}alpha_{u,v}. Summing, using sum_e p_e=n-1 and sum_v (1-pi_v)^2/d_v=sum_v 1/d_v-(2n-1)/N, gives

    F=n/2-Delta >= 4/3+D+S-(2n-1)/N > 1/3+D+S.                         (1)

The last step uses m>=n+1. This verifies the normalization, zero-edge treatment, signs, and relation to the two source constants in the frozen A30 manuscripts. The A30 block proof's local/global degree distinction, simple-graph exclusion of multiple direct edges, affine corner inequalities, parallel compensation and expected-tree-degree summation were also checked; its variance bound and leading constant follow. The A30 deficit proof's improved good-high cut, path charges, high-low incidence counting, single-branch case, opposite-flow lower bounds and uniform sequence contradiction are valid. Below is a different shorter counting argument, not a replacement of those accepted manuscripts.

## 2. Global kernel, strengthened variance bound

Suppress all maximal paths with internal global degree two. The resulting connected multigraph has b>=1 branch vertices of degrees k>=3 (loops count twice). Write h for the number of subdivided paths, including loops. Direct paths form a simple graph and every loop is subdivided; consequently

    m=n-b+|E(kernel)| <= n+b(b-1)/2+h.                                   (2)

Each nonloop path resistance equals rho_u+rho_v; a loop has resistance 2rho_u. A spanning tree contains all edges of a selected kernel path, and exactly all but one edge of an unselected path. Conditional on omission, the omitted original edge is chosen proportional to its resistance. This follows by the complement-weight spanning-tree formula: contracting zero trees forces all internal zero edges, and each path's two end resistances sum to its effective resistance. Kernel tree inclusion p_P and omission q_P=1-p_P thus satisfy sum p_P=b-1. For the path variance V_P, a direct edge has V_P=p_P q_P. A subdivided nonloop has two nonzero end weights in ratio at most 3 (rho in [1/6,1/2)); hence their normalized squared sum is <=5/8 and V_P=q_P-q_P^2 sum(weight^2)<=q_P, with V_P>=3q_P/8. A loop has p=0,V_P=1/2.

Define w_k=(2k-3)/(3k(k-1)), decreasing for integers k>=3, with 0<w_k<=1/6 and w_k(k-1)=rho_k+1/6. Let W_P=w_k+w_l (loop twice), and s_v=sum_{P incident to v} p_P, expected kernel-tree degree. For b>=2, s_v>=1 and sum s_v=2(b-1). Put X=sum_P(V_P-W_P q_P). By direct summation,

    D=X+sum_v(1/6-w_k)(s_v-1).                                           (3)

Call k=3 vertices cubic, k>=4 high, and let Qs=sum_subdiv q_P, Ql=sum_cubic vertices sum_incident q_P (loop twice). We prove

    X >= (Qs+Ql)/360.                                                   (4)

Loop slack is >=1/6, enough for at most 3q/360. In all-subdivided nonloop groups the slack per path is >=q/24, also enough. It remains to examine groups with one direct edge.

For a direct nonparallel path, delete it. If disconnected, q=0. Otherwise the endpoint cuts of the remaining network are disjoint. Cauchy on unit-flow energy at each cut gives alternative resistance >=W=(rho_u+1/6)/(k-1)+(rho_v+1/6)/(l-1); loops carry no flow and do not spoil this lower bound. Let T=1/(k-1)+1/(l-1); R+W=1-T/3. Parallel conductance addition gives p>=W/(R+W)>=W. With a cubic endpoint, W>=1/6,T>=1/2, so p-W>=WT/3>=1/36. This covers up to two cubic incidences q/360.

For one direct plus t>=1 parallel subdivided paths, all kernel resistances are identical, hence p,q equal. With k<=l, deleting the direct path and using the endpoint cut at degree k (remaining path resistances >=R/2) gives p>=1/(2k-1). The small exceptional pairs improve as follows: remove all t+1 parallel paths. If a remainder connection exists its resistance is >=(rho_u+1/6)/(k-t-1)+(rho_v+1/6)/(l-t-1) by disjoint endpoint cuts. If no connection its conductance is zero. For (3,3) with two paths the remainder resistance >=R; with three paths there is no remainder, giving p>=1/3. For (3,4),(4,4) with two paths the remainder resistance >=(R+1/3)/2>=2R/3, giving p>=2/7. With three paths and both cuts nonempty only (4,4) occurs, and R_rem>=R+1/3>=4R/3, giving p>=4/15; otherwise p>=1/3. Four paths gives p>=1/4. Thus the finite lower bounds (k>=7:0; k=6:1/11; k=5:1/9; k=4,l>=5:1/7; k=3,l>=5:1/5; (3,3):1/3; (3,4),(4,4):1/4), decreasing w, and the exact rational inequalities in NBDeficitCritic.parallel_margin_checks show

    p-(2W-3/8)>=(1+2c)/360

where c is the number of cubic endpoints. Group slack is at least q[p-W+t(3/8-W)] >= q[(1+2c)/360+(t-1)/24] >= q[t+c(t+1)]/360. This covers the full charge Qs+Ql and proves (4).

## 3. Branch counting with expected high-high forest edges

Let H,L count high and cubic vertices, and y=sum_high(s_v-1). Equations (3),(4) and 1/6-w_4=1/36 imply D>=y/36+(Qs+Ql)/360.

Assume first L>0 and b>=2. For each high vertex, sum 1/k over its incidences equals 1. A direct high-high path has p>=1/(3k) for either endpoint of degree k: deleting it, the remaining unit-flow cut at that endpoint has energy >=1/[3(k-1)] (path resistances >=1/3); R<=1 gives p>=1/(3k-2), or p=1 for a bridge. Hence the sum of high-high direct incidence weights is <=6 E_HH, where E_HH is the expected number of selected high-high kernel edges. A high-high subdivided path has incidence weight <=(p+q)/2, including loops. High-low paths have high incidence weight <=(p+q)/4. Denote their selected and omitted sums by P_HL,Q_HL. Combining these inequalities (absorbing the high-high subdivided p contribution into 6 E_HH) gives

    H <= 6 E_HH + Qs/2 +(P_HL+Q_HL)/4.

In each tree the high-induced forest is proper; every component meets a low vertex via a cross edge. Thus E_HH<=y and P_HL<=H+y; Q_HL<=Ql. Also the total cubic incidence count minus its expected tree count is Ql=2L-sum_low(s_v-1)=L-H+2+y. Therefore

    H<=6y+Qs/2+(H+y+Ql)/4,  L<=Ql+H,
    b<= (50y+4Qs+5Ql)/3 <= 600D.

This avoids the extra good-high subdivision of the A30 proof. If L=0 and b>=3, y=b-2>=b/3, so b<=108D. If L=0,b=2, kernel degrees >=4 force at least four paths including loops; at most one is direct and the total q is >=3, hence Qs>=2 and b<=360D. If b=1 there are h>=2 loops, D=h/2-5/6+1/(2h)>=h/6 by (2h-3)(h-1)>=0. In all cases D>=0 and

    b<=600D,   Qs<=360D,   h<=b-1+Qs<=960D.                               (5)

## 4. Compulsory chain overlap and explicit uniform bound

For a path with ell internal degree-two vertices, let r=ell-1. Its r zero edges are compulsory. For r>=1 arrange these edges left-to-right and let a_j be alpha entering the right endpoint from the left (j=0,...,r-1). Since the opposite current equals 1-a_j and the incoming flux at each internal degree-two target is 1-1/m, consecutive a_j differ by +1/m. Thus a_j=z+j/m with z>=0,z+(r-1)/m<=1. Translating from z=0 adds r z(1-z-(r-1)/m)>=0 to sum a_j(1-a_j). Accordingly the contribution to S is >=r(r-1)/m-r(r-1)(2r-1)/(3m^2)>=r(r-1)/(3m), since r<=m. For ell=1 or 2 the stated lower bound is zero as required. Let n2=n-b; summing and Cauchy gives, if h>0,

    3mh S >= n2^2-3n2 h+2h^2.                                          (6)

For n>=576 put s=sqrt(n)>=24. Suppose F<s/500. By (1),(5), b<1.2s,h<1.92s<=2s,n2>=n/2; (2) gives m<=n+0.72n+2s<=2n. We have h>0 since n2>0, and 6h<=12s<=n/2<=n2. Equation (6) implies 3mhS>=n2^2/2>=n^2/8, whereas (1) gives S<=F and hence 3mhS<=3(2n)(2s)(s/500)=12n^2/500<n^2/8, a contradiction. For 4<=n<576, (1) and D,S>=0 give F>1/3>sqrt(n)/500. This completes the explicit all-order lower bound on deficit.

## 5. Stronger binary-tree construction

Use the A82 exact stationary excursion gap formula, independently derived and reviewed: for a vertex v of degree d, c=1/(d-1), mu=N/d, r the conditional outgoing-port excursion means, and E the symmetric stochastic reentry-port matrix,

    gamma_v=c/(d mu^2) (r-mu 1)^T (I+cE)^(-1)(r-mu 1).

If every incident edge is a bridge, E=I. On a side of m_i edges including its incident bridge, the mean excursion is 2m_i: a uniform-port excursion occupies each arc an expected 1/d times by stationarity (Kac); that side is accessible only via its own port of probability 1/d. Therefore exactly gamma_v=sum_i(m_i/m-1/d)^2.

Take k leaves in a full rooted binary tree, recursively split leaf counts floor/ceil so the height d0<=ceil(log_2 k). Replace each leaf by a triangle with one attachment vertex, and subdivide its parent edge by ell_i>=0 additional vertices. There are k-1 internal tree vertices, k-2 of them nonroot cubic, and a degree-two root; every triangle attachment has degree three. Put L=sum ell_i=n-4k+1; m=n-1+k.

* Each path-internal vertex j=1,...,ell_i counted from its triangle has child side of 3+j edges. Its exact gap is (1-2(j+3)/m)^2/2>=1/2-2(j+3)/m.
* At a triangle attachment, the bridge port returns to itself, the two triangle ports swap, and conditional means are N-6,3,3. Their centered vector is in the E=1 eigenspace. The exact gap is (2/3)(1-9/N)^2. The other triangle vertices have nonnegative gaps; in fact each has same-port probability 1/4 and means m+/-1/4 (first entry to attachment is reached in one versus two steps, followed by equal chances of taking the bridge or the remaining triangle edge, and after the bridge equal exit chances). Their gap is 1/(8m^2).
* At a nonroot internal cubic vertex let t_v be the total normalized child-side edge mass, with parent-side mass 1-t_v. The bridge formula gives gamma_v>= (1-t_v)^2-1/3>=2/3-2t_v. Each edge, including a triangle or subdivided edge, is counted in child sides of at most d0 nonroot internal vertices. Hence sum t_v<=d0. Discard the root gap.

Summing gives

    F <= 2k/3+5/6+2d0 + sum_i ell_i(ell_i+7)/m
          +6k/m -(27/2)k/m^2.                                          (7)

For balanced lengths, take ell_i in {floor(L/k),ceil(L/k)}. If a,b count the two values then k sum ell_i^2-L^2=ab<=k^2/4. Since m>=n,L<=n, the sum term in (7) is <=n/k+7+k/(4m). Thus F<=2k/3+n/k+O(log k+1). For sufficiently large n choose k=floor(sqrt(3n/2)) so L>=0. For x=sqrt(3n/2), 2k/3+n/k=4x/3+(2/3)(k-x)^2/k. This proves the claimed upper bound on the deficit, for every sufficiently large n, not just a subsequence.

For comparison, a single hub with k triangle-ended arms has m=L+4k, n=1+3k+L, exact hub gap sum_i(ell_i-L/k)^2/m^2, path and triangle gaps as above. Balancing gives F<=5k/6+n/k+O(1), hence the weaker sqrt(10n/3)+O(1). The binary tree saves a positive proportion of the sqrt(n) loss by replacing the high-degree hub with nearly one-sided cubic branch vertices.

## 6. Verification artifacts and status

* [NBDeficitCritic.lean](../sims/NBDeficitCritic.lean), blob 859d18f6778860701164f0229b9bd9aea529f3c8: eight named scalar lemmas pass.
* [NBCactusCritic.lean](../sims/NBCactusCritic.lean), blob 1738c82d451c8a431370bc3c3932c1b940de8b75: ten named scalar lemmas pass.
* [nb_cactus_critic.py](../sims/nb_cactus_critic.py), blob 4786bfd5d05e5ab6a5e504a1d635ae831bfe7ef0: standard-library exact Fraction directed-arc inversion and independent killed-chain hitting equations, checking all 70 local gaps on six star-arm cases and all 58 on four binary-arm cases. Also five balanced star sizes through 10000 verified against the exact formula. All PASS. Run python3 on the script; no external dependencies.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): every named declaration has only propext, Classical.choice, Quot.sound, no sorryAx. The unused-hypothesis linter emits warnings only. These formalize rational scalar steps (including finite parallel margins, the branch counting inequality, overlap bounds and rounding), not the original graph/Markov theorem or its real asymptotics. The analytic manuscript supplies the graph, Markov, spanning-tree, and real-variable bridges. A30's two exact manuscripts receive a mathematical/source-scope ACCEPT from this audit; priority remains HOLD. The new constants and binary construction require independent nonauthor review. Do not increment the verified count or count this singleton as a persistent identity.
