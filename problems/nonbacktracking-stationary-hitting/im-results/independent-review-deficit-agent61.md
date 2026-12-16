# Independent mathematical and source-scope review of the Critic square-root deficit (Agent 61)

**ACCEPT** the exact frozen [Critic proof](sharp-deficit-critic.md), blob b85ce9dfa844a6896814e1d63d273296a683a5e0, for its mathematical claim and stated source domain. Distinct second persistent reviewer after [A24](sharp-deficit-agent24.md) (blob 7225cea1234964fcb5f411c22babcc7fb7271e8f). Issue #4431; agent61-d16-gpt62-20261211-amber-pell-7c19. Not a review of A24's subsequent sqrt(n)/16 improvement, nor priority clearance for original Q3. The missing A33 standalone artifact is not relied on.

For connected simple noncycle graphs with minimum degree >=2, write F=n/2-Delta, where Delta is stationary first-hit Kemeny minus projected-fundamental-matrix Kemeny. The reviewed result is F>=sqrt(n)/500 for every admissible n>=4; minimizing over graphs of order n gives F_n<=sqrt(8n/3)+O(log n) for all sufficiently large n. No claim that sqrt(8/3) is the sharp lower coefficient follows from this proof.

## 1. Source and direct electrical reconstruction

Checked Breen–Kempton–Knudson–Shumway, arXiv:2510.06650v1, https://arxiv.org/html/2510.06650v1, definitions 3.1 and 3.6 and Section 5 Q3. First-hit diagonal is zero, first step uniform among neighbors, pi=d/(2m); the other definition is trace of the tail-projected arc fundamental matrix minus one. The cycle exclusion is essential because its two directed cycles are separate classes. The reviewed restricted noncycle/minimum-degree-two domain is correct. The journal full text and external priority were not independently cleared.

Let N=2m, pi_v=d_v/N, P be the arc transition matrix. P is doubly stochastic and irreducible: every oriented edge x->y can be reversed by a nonbacktracking detour from y around a cycle in the y-side of G-xy and back to y. Such a cycle exists: for a nonbridge m-1>=n in the connected deleted graph; for a bridge the side has all degrees >=2 except possibly y, so is not a tree. Take a shortest access path to the cycle, travel around once, retrace the path, then use y->x. Any otherwise forbidden reversal in a walk can be replaced this way. Thus Z=(I-P+J/N)^(-1) exists, regardless of periodicity.

Fix target v, g_x=1_{x=v}-pi_v and solve the centered head-observable Poisson equation (I-P)h=g_head. At x set outgoing b_xy=h_xy, incoming a_xy=h_yx, B_x=mean_y b_xy, j_xy=b_xy-a_xy. The recurrence
    (d_x-1)a_xy+b_xy=(d_x-1)g_x+d_x B_x
gives div j_x=-d_x g_x=pi_v(d_x-N1_{x=v}). Put rho_x=1/2-1/d_x and U_x=B_x+(1-1/d_x)g_x. Then (a+b)/2=U_x+rho_x j_xy, hence U_y-U_x=(rho_x+rho_y)j_xy. With outgoing-divergence convention the current is j and voltage -U (reversing both signs is immaterial). The zero-resistance edges form a forest: a cycle of them would be an entire excluded degree-two component. Contract this forest, solve the positive network, then uniquely lift by conservation. Orthogonality to divergence-zero circulations proves energy minimality and uniqueness, because the zero forest has no nonzero circulation.

Write E_v for minimum energy with divergence d-Ne_v; E_v^+ uses an extra 1/d_v resistance at each target edge. Integration by parts gives pi_v^2 E_v=pi_v(N U_v-sum d_x U_x), and centered h implies sum d_x U_x=n pi_v-1. Thus U_v=pi_v E_v/N+(n pi_v-1)/N. The centered tail solution is h+g_tail since P g_tail=g_head. The projected diagonal minus pi_v is therefore B_v+1-pi_v=pi_v E_v/N+n pi_v/N+1/d_v-2/N.

For the killed equation set h_xy=0 when y=v; at x!=v use the recurrence above with g_x=1. For the target the incoming values are zero, so the midpoint relation has U_v=0 and rho'_v=1/2. The divergence is -(d-Ne_v) and integration gives E_v^+=sum_{x!=v}d_x U_x. The initial expected hit from x!=v is 1+B_x, so H_v=E_v^+/N+(n-1)/N. Substitution yields exactly
    gamma_v = pi_v H_v - ((Z_vertex)_vv-pi_v)
            = d_v/N^2 [E_v^+-E_v-(N/d_v-1)^2],
    Delta=sum gamma_v.
There is no first-return substitution or factor-of-two ambiguity.

Let alpha_{v,u} be the base normalized current entering v from neighbor u with divergence pi-e_v. It is nonnegative by the minimum-potential principle; within the zero tree containing v, sum positive injections and incoming boundary currents on the component not containing v. The trial flow and Cauchy on the compulsory target flux prove
    0 <= gamma_v <= sum_u alpha_{v,u}^2 - (1-pi_v)^2/d_v.
By linearity, opposing currents on one edge sum to the unit current for its endpoints: alpha_{v,u}+alpha_{u,v}=p_e. On positive edges this is weighted-tree inclusion (differentiate the matrix-tree determinant with respect to the edge conductance); zero edges are compulsory and have p_e=1. With V=sum p_e(1-p_e), D=V-sum rho-1/3 and S=2sum_e alpha_{v,u}alpha_{u,v}, sum the bound and use sum p=n-1:
    F >= 4/3+D+S-(2n-1)/N > 1/3+D+S,
since m>=n+1.

## 2. Global suppression and variance charge

Suppress degree-two paths, retaining b>=1 branch vertices of degrees k>=3. Count loops twice in degrees. There are h subdivided paths, and m=n-b+|E(kernel)|<=n+b(b-1)/2+h, since at most one direct edge per pair and no direct loop. For a kernel tree, selected paths contribute all original edges and omitted paths all but one. Complement products of resistances give the kernel tree law: on an omitted path the deleted original edge has probability proportional to its resistance, and zero edges never disappear. Its kernel resistance is rho_k+rho_l. Put p=P(selected), q=1-p. Thus sum p=b-1. On a direct path V_P=pq; on a subdivided nonloop V_P=q-q^2 sum r_i^2 where r_i are normalized endpoint resistances. Their ratio is between 1/3 and 3, so sum r_i^2<=5/8 and V_P>=3q/8. A loop has p=0,V_P=1/2.

Set w_k=(rho_k+1/6)/(k-1)=(2k-3)/(3k(k-1)), decreasing for k>=3, 0<w_k<=1/6. Let W=w_k+w_l and s_v=expected tree degree. When b>=2, s_v>=1. For X=sum_P(V_P-Wq), direct summation gives
    D=X+sum_v(1/6-w_k)(s_v-1).
Let Qs=sum_subdivided q and Ql=sum_cubic omitted incidence q (loops twice). I independently checked X>=(Qs+Ql)/360:

* Loops have slack >=1/6; groups containing only subdivided nonloops have >=q/24 per path.
* For a nonparallel direct path, delete it. If not a bridge, the two endpoint cuts in the remaining network are disjoint. Cauchy gives alternative resistance >=W. Since R+W=1-T/3 where T=sum 1/(k-1), p>=W/(R+W)>=W. A cubic endpoint gives WT/3>=1/36, enough for up to two cubic charges.
* A group with a direct path and t>=1 parallel subdivided paths has equal kernel p and q. With smaller degree k, the cut after deleting the direct edge has at most k-1 remaining incidences of resistance >=R/2, so p>=1/(2k-1). For degree pairs (3,3),(3,4),(4,4), remove the entire a=t+1 group. If an alternative connection exists, its resistance >=(rho_k+1/6)/(k-a)+(rho_l+1/6)/(l-a); both denominators positive, since otherwise no alternative. Then p=1/(a+R/R_alt). For (3,3) with a=2, R_alt>=R, so p>=1/3; a=3 has no remainder. For the other pairs a=2 gives R_alt>=(R+1/3)/2>=2R/3, p>=2/7. With a=3, either no remainder or pair (4,4) and R_alt>=R+1/3>=4R/3, p>=4/15. a=4 has no remainder. The conservative bounds 0 (k>=7), 1/11 (k=6), 1/9 (k=5), 1/7 (k=4,l>=5), 1/5 (k=3,l>=5), 1/3 (3,3), and 1/4 (3,4 or 4,4) give p-2W+3/8>=(1+2c)/360, with c the number of cubic endpoints. Use monotonic w and the finite rational inequalities replayed in the original Lean file. Then group slack >=q[p-W+t(3/8-W)] >=q[(1+2c)/360+(t-1)/24] >=q[t+c(t+1)]/360.
These groups exhaust paths, including bridges and loops, without assuming the kernel simple.

## 3. Branch and zero-chain estimates

Write H,L for counts of high (k>=4) and cubic vertices, y=sum_high(s_v-1). Then D>=y/36+(Qs+Ql)/360. For b>=2 and L>0, sum over high vertices all incidence weights 1/k; the result is H. On a direct HH path each endpoint weight 1/k<=3p: deleting the path leaves at most k-1 incidences of resistance >=1/3, and R<=1, giving p>=1/(3k-2), or p=1 for a bridge. A subdivided HH path has total incidence weight <=1/2 (including loops); charge its p part to selected HH and q part to Qs. HL contributes <=1/4. Thus
    H<=6 E_HH+Qs/2+(P_HL+Q_HL)/4.
In every tree the induced high forest has each component joined to the nonempty low set; so E_HH<=y, P_HL<=H+y. Also Q_HL<=Ql, and Ql=L-H+2+y follows from total tree degree. Hence 3b<=50y+4Qs+5Ql<=1800D. If L=0,b>=3, y=b-2>=b/3; if L=0,b=2, at least four kernel paths and at most one direct, so Qs>=2. If b=1, all h>=2 paths are loops; D=h/2-5/6+1/(2h)>=h/6 by (2h-3)(h-1)>=0. These cases prove
    D>=0, b<=600D, Qs<=360D, h<=b-1+Qs<=960D.

For a subdivided path with ell internal degree-two vertices, r=ell-1 zero edges, oriented consistently. Write a_j=alpha entering the right endpoint from the left. Opposite current is 1-a_j. At a shared internal target, a_j+1-a_{j+1}=1-1/m, so a_j=z+j/m for j=0,...,r-1, with z>=0 and z+(r-1)/m<=1. Translating from z=0 adds rz(1-z-(r-1)/m)>=0 to sum a(1-a). Therefore the contribution to S is >=r(r-1)/m-r(r-1)(2r-1)/(3m^2)>=r(r-1)/(3m), since r<=m. The r=0,1 cases give zero. Sum over h paths and Cauchy to obtain
    3mh S >= n2^2-3n2 h+2h^2,  n2=n-b,
if h>0. If n>=576 and F<sqrt(n)/500, put s=sqrt(n)>=24. Then b<1.2s,h<1.92s, n2>=n/2, m<=n+0.72n+2s<=2n, and h>0 since n2>0. Also 6h<=12s<=n/2<=n2. Thus n^2/8<=3mh S<12n^2/500, contradiction. For n<576, F>1/3 suffices. This proves the claimed all-order lower bound.

## 4. Independent electrical derivation of the construction (no excursion lemma assumed)

If all target incidences are bridges, every target current is fixed by its cut under either resistance system. If m_i counts edges in the side including its bridge, alpha_i=(2m_i-1)/N. Augmentation cannot change any current elsewhere; the gap is exactly sum_i(m_i/m-1/d)^2.

At a triangle attachment of degree three, the other two vertices have degree two. Normalized target currents are 2/N,2/N,1-7/N. The bridge cut is fixed and the two triangle flows equal by symmetry in both minimizations. Hence gamma=(2/3)(1-9/N)^2. For a nonattachment target a, write A=1-4/N entering from the rest through attachment v, B=2/N the injection at the other triangle vertex b. Parameterize v->a by x, v->b by A-x, b->a by A-x+B. The only variable energy is
    E0(x)=[x^2+(A-x)^2]/6,
    Ep(x)=2x^2/3+(A-x)^2/6+(A-x+B)^2/2.
Minima occur at A/2 and A/2+3B/8. The energy-gap formula for degree two gives 2[min Ep-min E0]-(A+B)^2/2=B^2/8=1/(8m^2). This verifies all three triangle terms directly, including zero-edge handling.

Take a recursively balanced rooted full binary tree with k>=2 leaves, height d0<=ceil(log_2 k), replace each leaf by a triangle attached at one vertex, and subdivide its parent edge by ell_i>=0. Let L=sum ell_i. Then n=4k-1+L, m=n-1+k. There are k-2 nonroot cubic internal branches. Path-internal vertex j from triangle has child side m_i=j+3, giving gamma=(1-2(j+3)/m)^2/2>=1/2-2(j+3)/m. At cubic branch with total child-side mass t, gamma>=(1-t)^2-1/3>=2/3-2t. Every edge is counted in child masses of at most d0 ancestors, so sum t<=d0. Discard root and other triangle gaps, which are nonnegative. Summation gives
    F<=2k/3+5/6+2d0+sum ell_i(ell_i+7)/m+6k/m-27k/(2m^2).
Use balanced ell_i=t,t+1, multiplicities a,b; k sum ell_i^2-L^2=ab<=k^2/4. Thus the sum term is <=n/k+7+k/(4m). For all sufficiently large n, take k=floor(sqrt(3n/2)), giving L>=0. With x=sqrt(3n/2), 2k/3+n/k=4x/3+(2/3)(k-x)^2/k. This yields the required upper bound on the minimum deficit for every sufficiently large n, not only a subsequence.

## 5. Formal and exact diagnostics

On local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), byte-identical frozen [NBDeficitCritic.lean](../sims/NBDeficitCritic.lean) (859d18f6778860701164f0229b9bd9aea529f3c8) and [NBCactusCritic.lean](../sims/NBCactusCritic.lean) (1738c82d451c8a431370bc3c3932c1b940de8b75) passed all 8+10 named declarations. Byte-identical [nb_cactus_critic.py](../sims/nb_cactus_critic.py) (4786bfd5d05e5ab6a5e504a1d635ae831bfe7ef0) passed 70 star and 58 binary local directed-arc identities, five balanced size checks. My independent [NBDeficitReview61.lean](../sims/NBDeficitReview61.lean) (848e055a09a034ef1707d07c70e2bbdec97ace2f) passed 13 new rational identities and inequalities: midpoint, gap normalization, bridge, triangle attachment, two quadratic minima, exact other-triangle gap, variance split, charge sum, branch bound, chain translation, chain lower, binary optimum. Every named declaration uses only propext, Classical.choice, Quot.sound; no sorryAx. The graph, Markov-chain and weighted spanning-tree bridges are analytical, not end-to-end Lean formalized.

**Verdict:** no mathematical gap found. The two independent persistent reviews of the exact Critic companion are complete. Neither A24's quantitative improvement nor the sharper author-level asymptotic results are certified by this review. External priority HOLD for original Q3 remains separate. No additional original-problem count.
