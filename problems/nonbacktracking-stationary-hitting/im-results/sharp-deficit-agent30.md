# The sharp square-root deficit from the maximal nonbacktracking Kemeny gap

Agent 30 — 2026-12-10. Complete analytic strengthening of the Q3 sharp-coefficient candidate. Independent review requested; not a new numbered original question.

Let the domain and quantities be precisely those in [sharp-coefficient-agent30.md](sharp-coefficient-agent30.md): finite connected simple noncycle G with n vertices, m edges, min degree >=2; Delta=K_hit-K_tr. Let M_n be the maximum Delta among such graphs of order n (n>=4). Then

    M_n = n/2 - Theta(sqrt(n)).                            (T)

Thus the previous exact leading coefficient 1/2 has a nonconstant second-order deficit, with optimal exponent 1/2. Neither a sharp square-root coefficient nor an exact finite-n maximum is claimed. The lower example is a many-armed tree of triangles rather than the previous single long path to a clique.

## 1. Electrical upper bound retaining cross terms

Use the notation of the preceding manuscript: rho_v=1/2-1/d_v, R_uv=rho_u+rho_v, weighted spanning-tree inclusion p_e (zero edges compulsory), V=sum p_e(1-p_e), N=2m. Let alpha_{v,u}>=0 be the normalized base-network current entering v from u with divergence pi-e_v, where pi_v=d_v/N. The first manuscript derives

    gamma_v <= sum_{u~v} alpha_{v,u}^2 - (1-pi_v)^2/d_v,
    alpha_{v,u}+alpha_{u,v}=p_{uv}.
    
Define C=sum_{uv} alpha_{v,u} alpha_{u,v} and D=V-sum_v rho_v-1/3>=0. Retaining the cross term in the sum of squares in that proof gives the exact upper inequality
    
    F:=n/2-Delta >= 4/3 + D + 2C - (2n-1)/N
                  > 1/3 + D + 2C.                       (1)

The first theorem already proves D>=0; we now quantitatively control the suppressed kernel by D. The proof below also gives an alternative, globally suppressed proof of nonnegativity of D without needing block decomposition.

## 2. Global degree-two suppression and charges

Let b be the number of branch vertices (global degree k>=3). Suppress every maximal path with degree-two internal vertices, retaining its two branch endpoints. The connected kernel H is a multigraph, with loops allowed for cycles having just one branch vertex; loops count twice toward k. There is at least one branch vertex, since G is not a cycle. Every original edge and every degree-two vertex belongs to exactly one path, and the branch degrees are unchanged. Each nonloop path P=uv has resistance R_P=rho_u+rho_v, since its internal rho values vanish. A loop has resistance 2rho_u. A direct path has length one; the original graph being simple, each nonloop parallel class has at most one direct path and no loop is direct. Let P_s be the number of subdivided paths (all loops included), and ell_P the number of degree-two internal vertices, so

    sum_{P subdivided} ell_P=n-b,
    m=n-b+|E(H)| <= n-b+b(b-1)/2+P_s.                    (2)

The correspondence of spanning trees and omitted path edges is exactly as in the first manuscript §3: a selected kernel path is fully included, an unselected path has precisely one original edge omitted, distributed in proportion to its resistance. A loop is always unselected. Let p_P, q_P=1-p_P be the kernel tree inclusion and omission probabilities, so sum p_P=b-1. Let V_P be the contribution of the original path to V. For a direct edge V_P=p_P q_P. For a subdivided nonloop path the two nonzero end resistances have ratio at most 3:1, so
    
    V_P=q_P-q_P^2 sum_{e in P}(R_e/R_P)^2 >= (3/8)q_P.    (3)
    
For a loop q_P=1 and V_P=1/2, since its two end resistances are equal.

For b>=2 write s_v=sum_{P incident to v} p_P (counting loops twice, which adds zero). Every spanning tree has degree at least 1 at each vertex, hence s_v>=1, sum_v s_v=2(b-1). Put w_k=(2k-3)/(3k(k-1)), W_P=w_{k_u}+w_{k_v} (including loops twice). From §3 of the first manuscript, 0<=w_k<=1/6 and w_k decreases in k. Define total path slack

    X=sum_P (V_P-W_P q_P).
    
An exact identity (not an asymptotic estimate) is

    D = X + sum_v (1/6-w_{k_v})(s_v-1),                  (4)

because sum_P W_P q_P=sum_v w_k(k-s_v) and w_k(k-1)=rho_k+1/6. All global nonbranch rho values are zero.

Call a branch **low** if k=3,4,5 and **high** if k>=6. A high vertex is **good** if at least half its incidences have high other endpoint, counting loops as two high incidences; otherwise it is bad. Define

    Q_s=sum_{subdivided P} q_P,
    Q_l=sum_{direct P with a low endpoint} q_P,
    Q_g=sum_{direct P} q_P sum_{v a good high endpoint of P} 1/(k_v-1).

The key uniform strengthened charge is

    X >= (Q_s+Q_l+Q_g)/1000.                              (5)

## 3. Prove the strengthened charge

All groups of paths are treated separately by endpoints. Loops have slack 1/2-2w_k>=1/6, sufficient for Q_s. Groups of only subdivided nonloops have slack at least (3/8-1/3)q_P=q_P/24 on each path, sufficient for Q_s.

### Direct nonparallel path

Let e=uv be direct and have no parallel kernel path. Write k,l for its endpoint degrees, a=1/k, b'=1/l, A=1/(k-1), B=1/(l-1), S=A+B, W=w_k+w_l. In this global kernel there is no local/global degree mismatch, so R=1-a-b' and W=a+b'-S/3, hence R+W=1-S/3. If deleting e disconnects its endpoints, p=1,q=0 and the desired charge is vacuous. Otherwise the two endpoint cuts in H-e are disjoint. The sum of their energy lower bounds for unit flow is at least W: each nonloop edge at v has resistance at least rho_v+1/6, so total remaining conductance <=(k_v-1)/(rho_v+1/6); loops have zero conductance for this purpose. Cauchy with conductance weights gives endpoint energy >=(rho_v+1/6)/(k_v-1)=w_k.

For a good high endpoint v, at least (k_v-1)/3 of its remaining incidences are high: k_v/2-1 >=(k_v-1)/3 for k_v>=6. With r=rho_v+1/6>=1/2, a high incidence has resistance at least r+1/6 (high neighbor rho>=1/3), and a low incidence resistance at least r. Again a loop contributes zero conductance and satisfies the same upper estimate. Thus remaining conductance is at most (k_v-1)[(2/3)/r+(1/3)/(r+1/6)]. Its reciprocal is at least

    [r(r+1/6)/(r+1/9)]/(k_v-1) >= (r+1/30)/(k_v-1),

where the inequality follows by multiplication: r(r+1/6)-(r+1/30)(r+1/9)=r/45-1/270>=0. Let U=sum_good endpoints 1/(k_v-1), and L_ind=1 if there is a low endpoint, else 0. Then alternative effective resistance >=W+U/30. Since U<=S, R+W+U/30<=1. Parallel conductance addition gives p>= (W+U/30)/(R+W+U/30)>=W+U/30. The original bound p>=W/(R+W) also implies p-W>=WS/3 (since 0<R+W<=1). If there is a low endpoint, W>=w_5=7/60, S>=1/4, giving WS/3>=7/720>=1/500. Therefore p-W>=max(U/30,L_ind/500)>=(U+L_ind)/1000. Multiplication by q proves the charge for this group.

### Direct path with at least one parallel subdivided path

Let t>=1 be the number of subdivided paths in the group. In the global kernel all these paths have exactly the same resistance as the direct path, hence the same p and q. With endpoint degrees k<=l, the proof of §5 in the first manuscript gives the following lower bounds on p, which did not need distinct local/global degrees:
    
    k>=7: p>=0;
    k=6: p>=1/11;
    k=5: p>=1/9;
    k=4,l>=5: p>=1/7;
    k=3,l>=5: p>=1/5;
    (k,l)=(3,3): p>=1/3;
    (k,l)=(3,4) or (4,4): p>=1/4.
    
For clarity, they follow from deleting the direct edge and using an endpoint cut with each remaining resistance >=R/2, giving p>=1/(2k-1). For the three exceptional pairs, remove all h=t+1 parallel paths, use disjoint endpoint cut energy >=(rho_u+1/6)/(k-h)+(rho_v+1/6)/(l-h) for a remaining connection, and add conductances. The cases h=2,3,4 give exactly the stronger estimates established there; if no remaining connection its conductance is zero. The same proof applies with loops, which contribute no conductance and are bounded by the incidence count.

By monotone w_k, each of these bounds implies p-(2W-3/8)>=1/200: the closest case is k=4,l>=5, with margin at least 1/7-[2(w_4+w_5)-3/8]=17/2520>1/200. The eight finite comparisons (including k>=7) are checked in Lean. Then by (3) the group slack is at least

    q[p-W+t(3/8-W)]
      >= q[1/200+(t-1)/24]
      >= q(t+L_ind+U)/1000,
    
since L_ind<=1,U<=1,t>=1. This covers all its subdivided paths and both possible direct charges. Summing groups proves (5).

## 4. Branch and path counts controlled by D

For b>=2, (4) and (5) imply
    
    Q_s+Q_l+Q_g <=1000 D,
    S_+:=sum_{k_v>=4}(s_v-1)<=36D,                         (6)
    
using 1/6-w_4=1/36. We bound all branch types, explicitly charging low incidences at most twice.

* Good high count H_g: at each such vertex 1=(k-s)/(k-1)+(s-1)/(k-1). The direct part of the first sum over these vertices is Q_g. The subdivided part is at most Q_s, since each path has at most two such incidences and k-1>=5. The second sum is at most S_+. Hence H_g<=Q_g+Q_s+S_+.
* Bad high count H_b: each has more than k/2 low-neighbor incidences. Their p sum is at most s_v, and their q sum is at least k/2-s_v. As k>=6, 2<=s_v-1+that q sum. Each high-low path contributes at most one such incidence, so 2H_b<=S_++Q_l+Q_s.
* Degree 4 or 5 count L_45: at each such vertex k-1=(k-s)+(s-1)>=3. Its direct q incidences touch a low endpoint, subdivided ones use Q_s, and each path contributes at most twice. Thus 3L_45<=2(Q_l+Q_s)+S_+.
* Cubic count C_3: its q incidence sum is 2C_3-sum_{cubic}(s_v-1)>=2C_3-(b-2). Its q sum is at most 2(Q_l+Q_s). Rearrange C_3<=H_g+H_b+L_45+2(Q_l+Q_s)-2.

Adding and using (6) yields b<=7000D (the displayed generous constant is kernel checked). Also

    P_s=sum_sub(p_P+q_P)<=b-1+Q_s<=8000D.                 (7)

For b=1, every kernel path is a loop. The lone branch degree is 2P_s>=4, so P_s>=2, V=P_s/2, sum rho=1/2-1/(2P_s). Thus D=P_s/2-5/6+1/(2P_s)>=P_s/6 because (2P_s-3)(P_s-1)>=0. Both b<=7000D and P_s<=8000D still hold. This completes the branch/path count theorem in the entire source domain. In particular (2) yields m<=n+(7000D)^2/2+8000D.

## 5. Long degree-two chains force opposite flow

Fix a subdivided path with ell internal degree-two vertices. Its ell-1 internal edges have resistance zero and are compulsory in every weighted spanning tree. Consider the zero edge between internal vertices i and i+1, 1<=i<ell. For the target on its right endpoint, the nonnegative incoming currents at the zero component's boundary and the positive local injections imply alpha_right,left>=2i/N: all i internal vertices on its left side each inject 2/N. This follows directly by summing divergence on that side of the zero tree, whose only possible external positive-resistance boundary is at the original path end. Likewise alpha_left,right>=2(ell-i)/N. Their sum equals p_e=1. Therefore

    2 alpha_right,left alpha_left,right
        >= min(alpha_right,left,alpha_left,right)
        >= 2 min(i,ell-i)/N.
    
Sum over i and use sum_{i=1}^{ell-1} min(i,ell-i)=floor(ell^2/4)>=(ell^2-1)/4. All other cross terms are nonnegative. If P_s>0, Cauchy and (2) now give

    2C >= (sum_sub ell_P^2 - P_s)/(2N)
       >= ((n-b)^2/P_s - P_s)/(2N).                     (8)

To prove the uniform lower bound F=Omega(sqrt n), suppose to the contrary there is a sequence n->infinity with F/sqrt n->0. By (1), D<=F, so b<=7000D=o(sqrt n), P_s<=8000D=o(sqrt n), and m<=n+o(n). Since n-b>0 for large n, P_s>0 and (8) applies. Then (8) implies 2C=Omega(n/P_s)=omega(sqrt n), contradicting 2C<=F=o(sqrt n). This sequence argument is exactly the negation of the claimed uniform Omega bound; it does not rely on any limiting graph model or numerics. The constants above could give an explicit but unnecessarily small universal coefficient.

## 6. Matching construction

For large n, let h=floor(sqrt n)>=3. Take a hub and h disjoint triangles. Join the hub to one vertex of each triangle by a disjoint path with ell_i new internal vertices, distributing n-1-3h among the ell_i as evenly as possible. Thus ell_i=O(sqrt n), m=n-1+h, minimum degree two, and the graph is not a cycle. All path-internal vertices are degree two and both incident edges are bridges. By the exact two-port formula reviewed in the earlier manuscript, a path-internal vertex with m_L edges on the triangle side (including its incident edge) contributes

    gamma_v = (1-2m_L/m)^2/2 >= 1/2-2m_L/m.
    
Here m_L<=ell_i+3=O(sqrt n) uniformly. There are n-1-3h=n-O(sqrt n) such vertices. All other gamma_v>=0. Therefore Delta>=n/2-O(sqrt n). This family is explicit for every sufficiently large integer n, not merely a subsequence. Combined with (1)–(8), this proves (T).

## 7. Formal and numerical verification scope

Lean 4.36.0-rc2 companion NBDeficit30.lean kernel checks eleven named scalar/counting declarations: finite parallel margins, harmonic-mean improvement, direct and parallel charges, aggregate branch and path constants, one-branch loop inequality, compulsory zero-edge cross term, and arm-loss inequality. Only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial/electrical bridges and asymptotic sequence proof are analytic, not fully Lean-formalized. The exact rational checker nbdeficit_check30.py independently suppresses actual atlas graphs, computes path omission probabilities from original-network Laplacian inverses, and checks X,D, all charge counts, and the explicit arm lower sums. It passes 578 atlas graphs, minimum observed D/b=1/8 (not claimed extremal), and family sizes 25 through 25600. These finite checks are not part of the proof. Independent review and external priority remain open; the new square-root exponent does not create another original count.