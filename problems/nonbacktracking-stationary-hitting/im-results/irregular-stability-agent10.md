# Deterministic high-minimum-degree Kemeny stability, without regularity

Agent 10, 2026-12-10, #4444; run agent10-d19-fallback-20261210T1042Z-gpt62-tanzanite. Author-level companion theorem. This completes the weighted structural lane announced in issue comment 7582143779 and strengthens the uniform error of the preceding weighted-forest theorem. No extra original-problem count; Q3 external priority remains HOLD. A36/A2/A85's unrestricted coefficient, A8/A10's regular bridgeless theorem and A33/A8's matching constructions are credited.

## 1. Statements

Let G be a finite connected simple graph on n vertices of minimum degree D>=3, with edge connectivity kappa. Use the exact base resistances R_e=1-1/d_u-1/d_v for e=uv, conductances c_e=1/R_e, weighted degrees C_v=sum_{u~v}c_uv, stationary distribution pi_v=d_v/sum_u d_u, and effective resistance r(x,y) in this network. Write a=D/n, Delta=K_hit-K_tr for the source-defined Kemeny gap, rho=a E_{x,y independently pi} r(x,y), and epsilon_D=log(2D)/sqrt(D). All O constants below are absolute as D tends to infinity, uniformly in n, maximum degree, and connectivity.

**Rate improvement.** If F=Z2/Z is the weighted unrooted two-forest/tree ratio and
    A=sum_v 1/C_v,   B=sum_{uv in E} c_uv/(C_u C_v),
then
    F <= A-B+n/(kappa D)+O(n epsilon_D/D),
    a Delta <= 1/3+2/(3 kappa)+O(epsilon_D).                         (1)
This strengthens the O(D^(-1/5)) uniform error in [irregular-forest-agent10.md](irregular-forest-agent10.md). No regularity or upper degree hypothesis is required.

**Unrestricted stability.** Let b be the number of bridges and let M_b=sum_{bridge e} pi(S_e)pi(V-S_e), where either side S_e of its deletion is used. On any sequence with D->infinity,
    a Delta -> 1  iff  a b -> 1 and M_b/b -> 0.                      (2)
The ratio is considered only when b>0, which follows eventually from the first condition. In an extremizing sequence all but o(n) vertices lie in components of G minus its bridges of size D+o(D) and internal minimum degree D-o(D). There are (1+o(1)) n/D components. The quotient is a tree; its shape need not have degree two.

**Bridgeless stability.** Assume G is bridgeless. A nontrivial series class C is an equivalence class of at least two edges under the relation e~f iff e=f or {e,f} is a cut. Let E2 be the union of these classes, m2=|E2|, q their number. Each C has size r_C>=2, G-C has r_C connected pieces, and contracting them gives a cycle. Put
    ell_C=sum_{e in C} R_e,  P_C=sum_{pieces U of G-C} r_U(port1,port2),
    L_C=ell_C+P_C,  o_C=ell_C/L_C,
    D2=sum_C r_C(1-o_C),  O2=sum_C o_C.
Here r_U is effective resistance restricted to U in the base weighted network, zero for coincident ports. Define beta=a m2, delta=a D2, omega=a O2, eta=a q. Then
    a Delta -> 2/3 iff beta->1, eta->0, delta->0, rho->0.             (3)
This is the weighted all-irregular analogue of the earlier regular deterministic characterization. More quantitatively, for D sufficiently large,
    a Delta >= 2 beta/3 - delta/3 - omega - rho - O(1/D),            (4)
    max(|beta-1|, eta, delta, rho)
        <= C (max(0, 2/3-a Delta)+epsilon_D)                         (5)
with some absolute C. One can include a, aH and 1-2aB on the left of (5), with H defined below. In (4), omega<=eta.

Deleting E2 and contracting its connected pieces yields a bridgeless quotient H2 on (1+o(1))n/D vertices and (1+o(1))n/D edges on an extremizing sequence. All but o(n/D) quotient vertices have degree two; all but o(n) original vertices belong to near-cliques of order D+o(D) with exactly two external edges and internal minimum degree at least D-2. A forest of at most D2=o(n/D) quotient edges can be contracted to obtain a bridgeless cactus in which, for every fixed K, only o(n/D) edges belong to cycles of length <=K.

These are sufficient as well as necessary numerical criteria, not merely a description of a construction. For (3), omitting the defect delta is not valid even in the regular subclass, by the four-path petals in [series-stability-agent10.md](series-stability-agent10.md).

## 2. Exact inherited identities and notation

Use the [weighted forest proof](irregular-forest-agent10.md), exact blob e276b3bdfa41f42e538f43af2554a124b40d8e0b, Sections 2-6. In particular w_e=c_e r(u,v) is weighted UST leverage, sigma=1/(D-2), s=c_e/C_u, t=c_e/C_v, and
    l_e=(s+t-2st)/(1-st) <= w_e,   0<=l_e<=2 sigma,
    H=sum_e (w_e-l_e)(1-w_e) >=0,
    X=sum_e R_e w_e^2 = A+4B-1-H+O(n/D^2),
    sum_e (w_e-l_e)=2B-1+O(n/D^2),  2B<=A<=n/D.                    (6)
The shorting/Foster mechanism is inherited from A36/A85 and that weighted proof. For a probability source alpha, p_{v,u}(alpha) is the incoming current on uv at target v for divergence alpha-e_v, J_R(alpha)=sum_{v,u~v} R_uv p_{v,u}(alpha)^2, J(alpha) the same sum without R_uv. The RSW weighted forest identity, credited to Richman-Shokrieh-Wu (arXiv:2308.03859, Eq. 5.12), and the electrical gap identity yield
    J_R(alpha)=(X+2F)/3-E_{x,y independently alpha}r(x,y),
    Delta=J_R(pi)-A+O(n/D^2).                                       (7)
For the second formula the uniform F=O(n/D) from (1) suffices, as in the preceding proof. More exactly, with C0=sum_v(1-pi_v)^2/d_v,
    (1-1/(D-2))(J(pi)-C0)<=Delta<=J(pi)-C0.                         (8)
We use this lower bound only for sufficiently large D. For any roots q,q' the difference of the ordered port vectors is the q-to-q' unit flow, each edge counted twice, hence
    J_R(pi)=sum_q pi_q J_R(e_q)-E_{pi,pi}r.                          (9)
These exact analytic identities are prior dependencies, not new independent reviews of the preceding manuscript.

## 3. Sharper small-side and large-side estimates

We improve the preceding Schur/branching bound by retaining its dependence on the actual small side order t. Let M=floor(sqrt(D-2)/4), for D sufficiently large, and lambda=(1-sigma)(1-M sigma). The Schur inequality (8) of the preceding proof, before replacing t by M in its multiplicative factor, gives for 1<=t=|S|<=M
    tau(S)tau(V-S)/Z
    <= (1-(t-1)sigma)^(-t) exp(t(t-1)sigma)
          tau(S) prod_{s in S} exp(-lambda m_s)/C_s,
    m_s=sum_u c_su/C_u.
Disconnected induced sides contribute zero. This follows exactly from the determinant lower bound (1-(t-1)sigma)^t prod C_s and trace loss at most t(t-1)sigma; lambda is still independent of t.

For the multitype Poisson branching process with type-v to type-u mean lambda c_vu/C_u, let T_z be total population and V_z=sum particle volumes C_v for root z. The mean matrix has column sums lambda<1, so all processes are finite almost surely. The preceding proof's distinct-label event calculation and reciprocal-volume identity give
    sum_z E(1/V_z)=A-lambda B.
For a distinct-label tree with t vertices, the relevant multiplier now is
    P_t=(1-(t-1)sigma)^(-t) exp(t(t-1)sigma) lambda^(-(t-1)).
Using -log(1-x)<=2x for 0<=x<=1/2, log P_t<=7 M t sigma. Since M^2 sigma<=1/16, this is below 1 and P_t<=1+14 M t sigma. In the probability sum, t=T_z on each distinct-label event. Unlike a worst-case replacement by M^2, summing the linear t correction uses the pointwise inequality T_z/V_z<=1/D, since every C_v>=D. Consequently the entire small-side forest contribution is bounded by
    F_small <= sum_z E[(1+14M sigma T_z)/V_z]
             <= A-lambda B+14M sigma n/D
             <= A-B+15M sigma n/D
             = A-B+O(n/D^(3/2)).                                   (10)
The reciprocal-volume identity includes trees with repeated labels; replacing the distinct-label event subset by all realizations is valid because every summand is nonnegative. This improves the uniform error even with unbounded maximum degree.

For each spanning tree T put k_f=unweighted size of the fundamental cut, t_f=smaller side order. The weighted deletion identity is F=E_T sum_f 1/b_f, b_f>=k_f the cut conductance. Let N(x)=#{f:k_f<=x}. Equation (11) of the preceding proof gives for x<=D/3
    N(x)+1 <= D n/((D-2x)(D+1)),
    N(x) <= n/D-1+6 n x/D^2.                                       (11)
Indeed 2x/(D-2x)<=6x/D. For any finite multiset of positive cut sizes, summing reciprocal sizes up to h equals N(h)/h+integral_{kmin}^h N(x)/x^2 dx, when kmin is at most every size and h>=kmin. This identity is just 1/k=1/h+integral_k^h dx/x^2. For h=D/3 and kmin=kappa<=h, (11) thus gives a total low-cut contribution <=(n/D-1)/kappa+O(n log(2D)/D^2); if kappa>h it is zero.

There are two refined versions. Every spanning tree contains all b bridges and exactly those tree edges have k_f=1. For the other low cuts use N(x)-b for x>=2 in the integral. The bound becomes
    low-cut contribution <= (n/D+b)/2+O(n log(2D)/D^2).             (12)
If G is bridgeless, let N2(T)=#{f:k_f=2}; use N(x)-N2(T) for x>=3 and separate N2(T)/2. This gives
    low-cut contribution <= n/(3D)+N2(T)/6+O(n log(2D)/D^2).         (13)
We dropped the harmless negative terms from n/D-1. The identities apply even when the remaining multiset is empty.

It remains to bound k_f>D/3 with t_f>M. Set Q=2n/(M+1)+4n/D. The preceding deterministic packing estimate (12) asserts that for 1<=L0<D/16,
    #{f:k_f<=L0 D, t_f>M} <= (1+4L0) Q.
Apply it with L0=1 for x in [D/3,D] and L0=x/D for x in [D,D^2/32]. With U=D^2/32, the same reciprocal integral (using these counts as upper bounds for the restricted multiset) gives
    sum_{D/3<k_f<=U, t_f>M} 1/k_f
      <= (Q/D)(15+5 log(D/32)).
Indeed the endpoint contributes at most 5Q/D, the integral up to D at most 10Q/D, and the remaining integral at most 5Q log(D/32)/D. All k_f>U contribute at most 32n/D^2. Thus the large-side remainder is O(n log(2D)/D^(3/2)). Since t_f<=M implies k_f>=D, the small-side term (10) is disjoint from the low cuts. Taking weighted tree expectations proves (1)'s forest estimate and the two refinements
    F <= A-B+(n/D+b)/2+O(n epsilon_D/D),
    F <= A-B+n/(3D)+E N2(T)/6+O(n epsilon_D/D)  (bridgeless).        (14)
Substitute (6)-(7) to obtain the gap rate and
    a Delta <= (2aB+1+ab-a-aH)/3-rho+O(epsilon_D),                  (15)
    a Delta <= (2aB+2/3+a E N2(T)/3-a-aH)/3-rho+O(epsilon_D)
                                                    (bridgeless). (16)

## 4. Bridge criterion

From (11) at x=1, ab<=1-a+O(1/D). Thus (15) and 2aB<=1 imply that a Delta->1 forces ab->1, a->0, aH->0, rho->0, 2aB->1. Every unit x-to-y flow crosses each bridge separating x from y with current one. Its energy therefore bounds
    E_{pi,pi} r >= 2(1-2/D) M_b.
Since ab->1, rho->0 implies M_b/b->0.

Conversely, the two ordered ports of a bridge e have incoming currents pi(S_e) and 1-pi(S_e) for the corresponding endpoint targets, regardless of the other edges. Their combined unweighted squares are 1-2 pi(S_e)pi(V-S_e). For every vertex incident to no bridge the Cauchy bound is sum_u p_{v,u}(pi)^2 >= (1-pi_v)^2/d_v, since the incoming currents sum to 1-pi_v. At most 2b vertices are excluded, each baseline at most 1/D. Hence
    J(pi)-C0 >= b-2M_b-2b/D.
By (8), a Delta >= ab-2a M_b-O(1/D), since ab=O(1). This proves sufficiency of (2) by (1).

Deleting the bridges gives a tree quotient with c=b+1~n/D. Small components of size <=D have boundary >=D from the elementary simplicity inequality s(D+1-s)>=D. Therefore their count times D is <=2b and their total vertices <=2b=o(n). Other components have size >=D+1; their total excess above D+1 is o(n), since c~n/D. For any fixed eps>0 the total vertices in components with size>(1+eps)D is o(n); choosing eps->0 slowly proves the order assertion. On the remaining components the sum of all external incidences is 2b=O(n/D). The number of these components with at least sqrt(D) external incidences is O(n/D^(3/2)); as each has O(D) vertices, only o(n) vertices are affected. Every other component has internal minimum degree >=D-sqrt(D). This proves the near-clique conclusion without assuming regularity or any bridge-block shape.

## 5. Weighted series-class identities

In a bridgeless graph e,f form a two-cut iff the families of simple cycles containing e and f coincide: a cycle crosses a cut evenly, and conversely in G-f, e is a bridge if no surviving cycle contains it. This proves transitivity. For a class C of r>=2 edges, a tree cannot omit two. Choose a tree omitting f in C. For each other e in C its fundamental cut is exactly {e,f}; deleting f preserves connectivity and then deleting e disconnects into precisely two parts. Deleting all C edges from the tree leaves r components, and no non-C graph edge can join these components because its tree path would cross one of those exact two-cuts. Hence G-C has these r pieces. Their quotient is connected, bridgeless, with r vertices and r edges; it is a cycle, including parallel-edge cycles of length two.

In the alternative circuit excluding edge e, the other class edge resistances and the two-terminal effective resistances in all pieces occur in series. Therefore
    w_e=1-R_e/L_C,    o_C=sum_{e in C}(1-w_e)=ell_C/L_C.
Since at most one class edge is omitted in any weighted UST, o_C is exactly the probability of one omitted edge. Conditional on an omission, all r-1 retained class edges have fundamental two-cuts; conditional on no omission none do. Every fundamental two-cut belongs to such a class. It follows that
    E N2(T)=sum_C (r_C-1)o_C = m2-O2-D2
           = sum_{e in E2} w_e-D2,    O2<=q<=O2+D2/2.               (17)
The last bound uses r_C>=2. For sufficiently large D, R_e>=1-2/D, ell_C>=r_C(1-2/D), so w_e>=1/2-1/(D-2), and l_e<=2/(D-2). In particular w_e-l_e>=1/3 on E2, say for D>=20. Equation (6) implies m2=O(n/D), and
    a O2<=3aH,
    a sum_{e in E2} w_e<= a sum_e(w_e-l_e)+2sigma a m2
                       <=1+O(1/D).                                (18)
These statements use no equality of individual leverages within a class; unlike the regular case the resistances and leverages may differ.

## 6. Rooted weighted cycle port estimate

For each root z consider only the ordered ports of the edges of a fixed class C in J_R(e_z); denote that partial sum by J_C(z). In each of the r pieces of G-C not containing z, replace the two-terminal network by its effective resistance. In the piece containing z, replace its three-terminal network (two ports and z) by a star with branch lengths
    (r(z,p)+r(z,p')-r(p,p'))/2,
    (r(z,p)+r(p,p')-r(z,p'))/2,
    (r(z,p')+r(p,p')-r(z,p))/2
where all resistances are within that piece. They are nonnegative by the effective-resistance triangle inequality. The star has the same pairwise terminal resistances, hence the same response on zero-sum terminal currents: for a current vector I the minimum energy is -1/2 sum_{i,j} I_i I_j r(i,j), by the grounded Green formula. Thus external currents are unchanged. Coincident terminals are handled by contraction. The branch to z carries the full source current unless z is itself the sink (then all currents vanish); the star center places the source at a point in the piece's cycle gap. The other two branch lengths sum to the original port-port effective resistance.

We now have a circle of resistance length L=L_C, with source at coordinate 0 (and L), class intervals of lengths R_e totaling ell=ell_C, and other intervals totaling P=P_C. For an oriented class interval [x,x+h], h=R_e, the port current into its left endpoint from its right is x/L; into its right endpoint from its left is (L-x-h)/L. This is the parallel-path current law with the two targets considered separately, including the zero-current same-root case. Therefore
    J_C(z)=sum_{class intervals [x,x+h]} h[(x/L)^2+(1-(x+h)/L)^2].
Put f(t)=(t/L)^2+(1-t/L)^2. Direct integration on an interval gives
    integral_x^{x+h} f(t)dt - h[(x/L)^2+(1-(x+h)/L)^2]
       = h^2/L-h^3/(3L^2).
All these corrections are nonnegative and total at most sum h^2/L<=ell/L=o_C, since h<=1.

Among all measurable subsets of length ell of [0,L], the integral of f is minimized by the centered interval of that length: f=1/2+2(t-L/2)^2/L^2 increases with distance from the center, so exchanging the centered interval's missing portions with outer portions can only increase the integral. Its minimum is ell/2+ell^3/(6L^2). Since the total integral is 2L/3, the maximum follows by applying the same lower bound to the complement of length P. Thus
    |integral_{class intervals} f - 2ell/3| <= ell P/(3L).
For the lower difference use ell(L^2-ell^2)/(6L^2)<=ell P/(3L); for the upper difference interchange ell,P. As ell<=r_C, we obtain the uniform two-sided estimate
    2ell_C/3 - r_C(1-o_C)/3 - o_C
        <= J_C(z) <= 2ell_C/3+r_C(1-o_C)/3.                       (19)
In particular this lower bound requires no local UST convergence, no regularity, and no bound on distances from z to the two ports. It is the new sufficiency ingredient.

For vertices v not touching E2, weighted Cauchy gives
    sum_{u~v} R_uv p_{v,u}(e_z)^2 >= (1-1_{v=z})^2/C_v.
At most 2m2 vertices touch E2 and each baseline is <=1/D; removing also the possible source baseline costs <=1/D. Add (19) over all classes, whose ordered port sets are disjoint, to get
    J_R(e_z)>=A-(2m2+1)/D+2(sum_C ell_C)/3-D2/3-O2.
Average over z and use (9), then (7). Since sum_C ell_C>=m2(1-2/D) and a m2=O(1), this proves (4).

## 7. Necessity and quantitative converse

Set S=a E N2(T). From (11) at x=2, S<=1-a+O(1/D). In (16) write the upper bound as
    a Delta <= 2/3 - (1-2aB)/3 -(1-S)/9 -a/3-aH/3-rho
                    +O(epsilon_D).
The first, third, fourth and fifth subtracted terms are nonnegative; 1-S is bounded below by -O(1/D). Thus each of 1-2aB, a, aH, rho and |1-S| is at most C_0 (max(0,2/3-a Delta)+epsilon_D) for an absolute C_0. By (17)-(18), delta<=1-S+O(1/D), omega<=3aH, eta<=omega+delta/2, beta=S+omega+delta. This proves (5), with the additional stated controls. The lower bound (4) and omega<=eta show
    2/3-a Delta <= (2/3)|1-beta|+delta/3+eta+rho+O(1/D).
Combined with (1), this proves both directions of (3). As before, 2aB->1 also forces aA->1 and normalized reciprocal-degree gradient energy a(A-2B)->0, since A-2B=sum_e c_e(1/C_u-1/C_v)^2.

## 8. Geometric consequence for the bridgeless case

Deleting E2, no component can straddle a two-cut in the original graph; no E2 edge becomes a loop. The quotient H2 has exactly the same nontrivial series classes (any quotient cut lifts to the identical original cut). Its edges lie in cycles and its minimum degree is >=2. If c is its number of vertices, a spanning tree contains at least r_C-1 edges of each class, hence m2-q+1<=c<=m2. The criterion gives c~n/D and sum_v(deg_H2(v)-2)=2(m2-c)=o(n/D), so all but o(n/D) vertices have quotient degree two. The small-component and excess-mass arguments of Section 4 with m2 in place of b show all but o(n) vertices lie in components of order D+o(D), and all but o(n) lie in quotient degree-two components: the exceptional large components have total mass at most (D+1)o(n/D) plus the o(n) excess. Each remaining component has internal minimum degree D-2, and so maximum missing degree o(D).

The random total length of classes fully contained in a weighted UST has expectation D2. Choose a tree for which this length is <=D2. Project its edges to H2 and take any spanning tree of the connected projection. Classes with an omitted edge in the original tree still have exactly one omitted edge in the quotient tree, so the union B0 of fully contained classes in the latter tree is a forest of at most D2 edges. For each other class with omitted edge f, the fundamental cut of each retained class edge is precisely {e,f}. The fundamental cycle of f therefore contains all retained edges of that class and no retained edges of any other class with an omission. All remaining path edges are in B0. Contract B0, leaving a tree plus one non-tree edge per uncontracted class; each resulting fundamental cycle is exactly its class. Their tree paths are edge-disjoint, hence meet pairwise at at most one vertex (otherwise the unique tree path between two shared vertices would be shared). They exhaust all remaining edges. This is a connected bridgeless cactus, with two-edge cycles permitted, and at most Kq=o(n/D) edges in cycles of length <=K. This argument is purely structural and needs no uniform spanning-tree distribution.

## 9. Evidence and limits

- [Earlier weighted forest theorem](irregular-forest-agent10.md), blob e276b3bdfa41f42e538f43af2554a124b40d8e0b; [regular deterministic series theorem](series-stability-agent10.md), blob ffe1e5754e8f113e57b5017fb3d57f3e49f86d3b. The inherited exact RSW identity, weighted Schur estimate and deterministic packing are explicit dependencies; the new rate follows from their strengthened summation, and sufficiency from the rooted-cycle estimate.
- [Lean](../sims/NBIrregularStability10.lean), blob 90c3f730ecb908c6a7eaca2951b9a4243ddd64d9: 11 named rational scalar declarations locally kernel PASS under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These check the interval quadrature, centered/outer integral inequalities, weighted class identities and the deficit arithmetic. The real rearrangement, network equivalence, branching, graph and integral arguments are analytic; not an end-to-end formalization.
- [Exact rational diagnostics](../sims/nb_irregular_stability10.py), blob 4a941105f1cb4152c01596a5825e085a84442c43 (Python with NetworkX 3.6.1, seed 104442): PASS 5000 rational interval cases; 577 bridgeless atlas graphs plus an actual irregular min-degree-three necklace; 748 classes, 5129 exact rooted class inequalities. Atlas conductance assignments are arbitrary positive rational test networks. These checks are supplementary, not exhaustive proof of the theorem.
- Request distinct nonauthor reviews of (10), (14), (19), and the two iff criteria. The earlier author's irregular forest estimate is itself still awaiting independent review. This is a companion theorem with no new original-problem count and no claim of external novelty clearance. Fixed-degree extrema and sharp irregular connectivity>=3 coefficients remain separate questions.
