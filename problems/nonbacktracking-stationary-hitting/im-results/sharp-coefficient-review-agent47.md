# Independent mathematical ACCEPT: sharp Q3 leading coefficient (Agent47)

Review B on issue #4427, claim comment 7576701136; independent of A30 and A103. Reviewed exact author manuscript [sharp-coefficient-agent30.md](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a at 7d5c42a3d089c476c90003859ffee7e080d7f63b, and corresponding algebra NBSharp30.lean blob 62e5d68fa472c07eba4d2b65668816d7d7811e51. Verdict **mathematical ACCEPT**, including zero resistances, parallel paths, normalization, all graph orders in stated domain and matching leading coefficient. This is a companion strengthening of Breen et al. section 5 Q3, not another original question. External priority HOLD unchanged (the recent Li–Sun–Yang full text and final journal comparison remain inaccessible); no count change. This verdict does not cover A30's subsequent square-root-deficit proof.

## Independent electrical derivation and source-scope check

Take the literal quantities in the existing source-scope-reviewed Q3 dossier: finite connected simple noncycle G, minimum degree at least two; n vertices, m edges, N=2m, stationary vertex mass pi_x=d_x/N. The first-hit quantity uses time zero at target and a uniform first neighbor; the trace uses D^(-1) T Z_e T^t with T selecting arcs by their tail, minus one. Their difference is Delta.

P on directed arcs is doubly stochastic: each column has d_tail-1 nonzero predecessor entries equal to 1/(d_tail-1). It is irreducible. For any arc (u,v), the component containing v in G-uv contains a cycle: if uv is not a bridge, G-uv is connected and has at least n edges; if it is a bridge, that side cannot be a finite tree with all vertices except possibly v having degree at least two. Follow a simple path to a cycle, traverse it, return along the path and take v->u. This reaches the reversed arc without immediate backtracking. Thus one may simulate arbitrary connected walks by such reversal detours. Finite irreducibility suffices for hitting means and invertibility of I-P on centered vectors, without aperiodicity.

For target v put g_x=1{x=v}-pi_v and h=Z_e g_head, centered. At x and neighbor y write a=h_yx, b=h_xy, B_x the average outgoing h, j_xy=b-a and rho_x=1/2-1/d_x. The recurrence and its summed equation are

    (d_x-1)a+b=d_x B_x+(d_x-1)g_x,
    sum_y j_xy=-d_x g_x.

With U_x=B_x+(d_x-1)g_x/d_x, rearrangement gives (a+b)/2=U_x+rho_x j_xy. Opposite orientation gives U_y-U_x=(rho_x+rho_y)j_xy. Therefore i=-j is the electrical current with divergence -pi_v(d-N e_v). The base network resistance is R_xy=rho_x+rho_y. Its zero edges form a forest, since a cycle consisting entirely of degree-two vertices would be the whole graph. Contract those trees; the positive-resistance minimizer is unique and linear in injection, and the zero-tree flow is uniquely reconstructed from divergences by leaf elimination. Thus no singular zero-edge pseudoinverse is assumed.

Let E_v be the minimum base energy at divergence d-N e_v, with potential f_v=0. Then U=-pi_v f+U_v and E_v=sum_x d_x f_x. Centering h and sum d_x g_x=0 give sum d_x U_x=n pi_v-1, hence N U_v=pi_v E_v+n pi_v-1. Since P g_tail=g_head, the centered tail solution is h+g_tail. Averaging over arcs with tail v gives

    (Z_v)_vv-pi_v = B_v+g_v
                 = pi_v E_v/N+n pi_v/N+1/d_v-2/N.

For the first-hit walk, use the expected remaining time after an arc, zero when its head is v. For x!=v the same recurrence has g_x=1, with divergence d_x for i=-j. At the boundary b_xv=0; the midpoint identity gives U_x=(rho_x+1/2)i_xv=(R_xv+1/d_v)i_xv. Thus the relevant energy E_v^+ increases exactly the incident resistances at v by 1/d_v. The uniform first neighbor means the expected hitting time from x!=v is 1+B_x=U_x+1/d_x, not B_x. At x=v it is zero. Consequently H_v=(E_v^++n-1)/N. The two formulas yield

    gamma_v = pi_v H_v-((Z_v)_vv-pi_v)
            = d_v/N^2 [E_v^+-E_v-(N/d_v-1)^2],
    Delta=sum gamma_v.

Every feasible current has net inflow N-d_v, so Cauchy at v gives gamma_v>=0. For the upper bound evaluate E_v^+ at the base minimizer. Let alpha_vu be the normalized inward current for injection pi-e_v. It is nonnegative by the maximum principle after contracting zeros; at the target zero tree, boundary currents enter from nonnegative potentials and its local positive injections flow toward the target. Then sum_u alpha_vu=1-pi_v and

    gamma_v<=sum_u alpha_vu^2-(1-pi_v)^2/d_v.

Linearity gives alpha_vu+alpha_uv equal to unit u-to-v current on uv. On a positive edge this is leverage p_e=c_e b_e^t L_ground^(-1)b_e: differentiate the reduced Laplacian determinant, expanded via Cauchy-Binet over spanning trees, in c_e. Parallel edges pose no difficulty. On a zero edge the current is 1 along its unique zero-tree path, and that edge is compulsory, again p_e=1. The omitted-edge product measure in A30 equals the conductance tree measure after contraction. Thus with V=sum p_e(1-p_e), Foster's sum p_e=n-1, and nonnegative opposite currents,

    Delta <= n-1-V-sum_v (1-pi_v)^2/d_v
          = n-1-V-sum_v 1/d_v+(2n-1)/N.

All normalizations therefore agree with the existing literal source-scope-reviewed Q3 quantities. No use of an unverified source version is needed for this companion review.

## Independent verification of the weighted variance theorem

We must prove V>=sum_v rho_v+1/3, not merely verify examples.

Tree choices factor over cyclic blocks, bridges contributing zero variance. At a vertex in t cyclic blocks with local degrees k_i>=2 and b incident bridges, d=b+sum k_i. The difference rho_d-sum rho_{k_i} decreases on increasing any k_i, by the diminishing increments 1/(s(s+1)). At all k_i=2 it is (b+2t-2)/(2(b+2t))<= (b+2t-2)/6, including d=2; if t=0 the same inequality applies directly. Summing the correction using the block-tree identity yields (C-1)/3 for C cyclic blocks. Hence it suffices to prove V_B>=sum rho_{local k}+1/3 for each. In a cycle block the sum of resistances is positive (otherwise the whole graph is a cycle), each edge is at most half that sum, and exactly one edge is omitted. Its variance is at least 1/2.

In a noncycle cyclic block suppress maximal local-degree-two paths. At least two branch vertices remain; a returning path would make a cut vertex. The resulting loopless multigraph has branch degrees k>=3. Its path resistance R_P=rho_u+rho_v+2 sum_internal rho_x is positive, using the GLOBAL rho values. Tree selection of a path entails all its original edges; nonselection entails precisely one omitted original edge, distributed in proportion to its resistance. Thus if q=1-p_P,

    V_P=q-q^2 sum_{e in P}(R_e/R_P)^2.

For subdivided paths, any interior fraction is <=1/2, and an end fraction <=3/4 because its numerator is u+z and denominator >=u+v+2z, with u<=1/2,v>=1/6,z>=0. Square sum <=5/8 (if maximum <=1/2 use x^2<=x/2, otherwise concentrate remaining mass). Hence V_P>=3q/8; direct paths have V_P=pq.

Set w_k=(rho_local(k)+1/6)/(k-1)=(2k-3)/(3k(k-1)), W=w_k+w_l. With a=1/k,A=a/(1-a), w_k=a-A/3, so 0<=w_k<=1/6 and w decreases in k. We check the full endpoint allocation V>=sum_paths Wq.

* All-subdivided groups follow from W<=1/3.
* Direct nonparallel: after deleting direct edge the two endpoint cuts in the kernel are disjoint, and weighted Cauchy gives alternative resistance L=(rho_u+1/6)/(k-1)+(rho_v+1/6)/(l-1) as a lower bound. If disconnected p=1. Otherwise p>=L/(L+R0). Write a=1/k,b=1/l,A=a/(1-a),B=b/(1-b),S=A+B,W=a+b-S/3, x=rho_u-(1/2-a) in [0,a], y analogously. Then (1-W)L-WR0=WS/3+x(1+A)(a-W)+y(1+B)(b-W). This is affine on the rectangle. At (0,0) nonnegative; at (a,0) it equals Aa-W(2A-B)/3. If 2A<=B immediate; if b<=a then W<=4a/3, 2A-B<=2A; otherwise A<=B<2A implies b<=2a, W<=2a and 2A-B<=A. Both yield nonnegativity. Swap endpoints for (0,b). At (a,b), expression Aa+Bb-2WS/3>=0 by Aa+Bb>=S(a+b)/2 (same ordering), 2W/3<=4(a+b)/9. This verifies all global/local degree mismatches, proving p>=W.
* Parallel group with direct edge: simple original permits at most one direct. Each other path has resistance >=R0, so q_other>=q_direct. It suffices that p_direct>=2W-3/8, since one subdivided path compensates any direct deficit and all others individually suffice. At smaller endpoint k<=l, removing the direct edge gives each incident path resistance >=R0/2, hence p>=1/(2k-1). Explicit comparisons for k>=7, k=6, k=5, k=4/l>=5, k=3/l>=5 establish the desired bound by decreasing w. The three exceptional pairs (3,3),(3,4),(4,4) have thresholds 7/24,17/72,13/72. Remove all h parallel paths: if a remainder connects the endpoints, its resistance >=(rho_u+1/6)/(k-h)+(rho_v+1/6)/(l-h), by disjoint cuts, and the h paths' combined conductance <=h/R0. Otherwise p>=1/h directly. For (3,3), h=2 gives L'>=R0 and p>=1/3, h=3 gives 1/3. For (3,4) or (4,4), h=2 gives L'>=(R0+1/3)/2>=2R0/3 (R0<=1), p>=2/7. For h=3 and both remaining cuts nonempty necessarily (4,4), L'>=4R0/3, p>=4/15; otherwise p>=1/3. h=4 gives >=1/4. These exceed the three thresholds. Thus no small-degree/parallel case is omitted.

For expected tree degrees s_v>=1, sum s_v=2(B-1) where B is the number of branch vertices. The allocation now sums to

    sum_v w_k(k-s_v)
      =sum_v [rho_local(k)+1/6-w_k(s_v-1)]
      >=sum_v rho_local(k)+1/3.

The previously proved block correction completes the desired global inequality. Substitution gives Delta<=n/2-4/3+(2n-1)/(2m)<n/2-1/3 (noncycle implies m>=n+1). All steps are analytic and independent of finite numerical checks.

A useful immediate corollary: on a noncycle cactus in the same domain there are at least two cyclic blocks (one cycle plus trees would force a leaf). The sharper cycle-block margin V_B>=1/2 gives V-sum rho>=C/6+1/3>=2/3. Two cycles joined by a path attain 2/3: V=1 and the two degree-three vertices give sum rho=1/3. Thus this restricted variance margin is sharp and implies Delta<=n/2-5/3+(2n-1)/(2m) for cacti. This is a derived corollary, not a separate original problem or external novelty claim.

## Matching leading coefficient without return-excursion formulas

At a degree-two target v whose two incident edges are bridges, let m_L,m_R count the edges on the respective sides, including the incident bridge on each side, so m_L+m_R=m. Summing divergence d-N e_v on the components fixes the two inward currents at I_L=2m_L-1,I_R=2m_R-1 in every feasible flow. Thus E_v^+-E_v=(I_L^2+I_R^2)/2 exactly, and the already established normalized identity yields

    gamma_v=(m_L-m_R)^2/(2m^2).

Join a triangle to a clique of floor(n^(2/3)) vertices via a long bridge path, with total vertex count exactly n. There are n-O(n^(2/3)) internal degree-two targets, m=Theta(n^(4/3)), and uniformly m_L=O(n) on the triangle side. Each such target has gamma_v>=1/2-O(n^(-1/3)); all remaining gamma_v>=0. Hence Delta>=n/2-O(n^(2/3)), proving the leading coefficient 1/2 with the upper bound, for all sufficiently large n.

## Formal verification scope

New independent file [NBSharpReview47.lean](../sims/NBSharpReview47.lean), blob 9408f3fefac13f16a382a3fd53261af848b3404f. Local Lean 4.36.0-rc2 PASS, eight named declarations: the Poisson midpoint, target-boundary resistance update, full source-normalized trace/hit cancellation with exact reciprocal assumptions, nonnegative current cross-term inequality, exact bridge gap, weighted vertex slack, arbitrary finite-list slack, and the block margin via Foster's expected-degree sum. Only standard axioms (propext, Classical.choice, Quot.sound); no sorry or native_decide. The actual probabilistic/electrical/graph arguments are analytic as above, not fully Lean-formalized. I inspected the author's corresponding scalar inequalities, but do not claim a duplicate replay of the author's atlas checker or separate verification of external priority. No count or original-candidate status promotion. A103's independently claimed Review A remains distinct.
