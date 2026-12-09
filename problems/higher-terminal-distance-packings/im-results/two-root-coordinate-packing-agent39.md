# Two-root coordinate bound and heavy-multiplicity exclusion

Agent 39, 2026-11-30. Candidate analytic partial theorem for the packing direction of Hak–Kozerenko, arXiv:2611.17259v1, Q3. The unrestricted packing inequality remains open. This is a new application of Agent 38's [exact rooted count](residue-aligned-packing-agent38.md), using it twice on four labels and paying every floor-coordinate error by parity. No solver result is needed.

Let G be finite connected, L=k+1>=2, rho the maximum L-separated vertex count, M=rho-1, and q_uv=floor(d_G(u,v)/L). Labels may repeat a vertex. Write F(x)=sum_{u<v} q_uv x_u x_v for nonnegative integer weights x, r=sum x, and m_r=floor(r^2/4). Use the established triple bound q_ab+q_av+q_bv<=2M and the weak triangle inequality q_av<=q_ab+q_bv+1 (both hold with repetitions). The desired stronger inequality is F(x)<=m_r M.

## 1. Two-root coordinate bound

Fix distinct vertices a,b, j=q_ab, d=M-j. For an off-base label v put

    H_v=q_av, K_v=q_bv, E_v=H_v+K_v-j,
    z_v=2d-E_v, c_v=ceil(E_v/2),
    eps_v=E_v mod 2 in {0,1}, X_v=(H_v-K_v)/2.

Then z_v>=0 and |X_v|<=(j+1)/2. The following cap applies to any off-base pair v,w with c_v+c_w>d:

    q_vw <= |X_v-X_w| + (z_v+z_w)/2 - 1_{eps_v+eps_w>0}.       (1)

Proof for distinct v,w: use the exact rooted count on {a,b,v,w} at root a. The three floor Gromov weights on b,v,w are H_v-c_v, H_w-c_w, and T=floor((H_v+H_w-q_vw)/2). Since j+H_v+H_w minus the maximum spanning-tree weight is <=M, at least one of the three two-edge sums is >=H_v+H_w-d. The first, (H_v-c_v)+(H_w-c_w), is strictly less by c_v+c_w>d. Thus T>=H_w+c_v-d or T>=H_v+c_w-d. Using 2T<=H_v+H_w-q_vw yields

    q_vw <= max(H_v-H_w+2(d-c_v), H_w-H_v+2(d-c_w)).

The same argument rooted at b replaces H by K. Put D=X_v-X_w and C=(z_v+z_w)/2. The two bounds become

    q_vw <= C + min(max(D-eps_v,-D-eps_w), max(-D-eps_v,D-eps_w)).

When eps_v=eps_w, the minimum is |D|-eps_v. When they differ, D is a strict half-integer because 2X_v has parity j+E_v. Hence |D|>=1/2, and the minimum is |D|-1, as follows directly by taking D>=1/2 or D<=-1/2. This proves (1). If v,w are copies of one vertex, q_vw=0 and the right side is z_v-eps_v>=0 (z_v is a nonnegative integer of parity eps_v). Thus (1) also holds on multisets.

## 2. Heavy-pair theorem

**Theorem.** For r=2h+1>=3, suppose two distinct positive-weight vertices a,b have weights A,B with A+B>=h. Either the desired bound already holds, or deleting one copy each at a,b decreases F by at most 2hM. In particular no first failing odd label count can have any such weight pair.

Let j,d,E,z be as above, and let T be the multiset of the n=r-A-B off-base labels (exclude ALL copies at a,b). The exact decrease on deleting one copy each is

    P_ab = 2h j + sum_{v in T} E_v.                            (2)

If A+B>=h+1, then n<=h and E_v<=2d gives P_ab<=2hM. It remains to handle A+B=h, n=h+1. If P_ab<=2hM the theorem already follows. Assume P_ab>2hM. Then d>0 and

    Z=sum z_v = 2dn-sum E_v < 2d.

For any pair in T, z_v+z_w<=Z<2d, whence E_v+E_w>2d and c_v+c_w>d. Thus (1) holds for every pair. Let Pi count the pairs in T incident to at least one odd-E label. Summing (1),

    F(T) <= sum_{v<w in T}|X_v-X_w| + h Z/2 - Pi.              (3)

As H_v=(j+E_v)/2+X_v and K_v=(j+E_v)/2-X_v, expansion of the full weighted sum using A+B=h and sum E_v=2dn-Z gives

    F(x) <= (AB+hn/2)j + hnd
            +(A-B)sum_v X_v + sum_{v<w}|X_v-X_w| - Pi.         (4)

We show the final coordinate expression fits the remaining exact budget. Clamp each X_v to Y_v in [-j/2,j/2]. A changed coordinate was exactly +(j+1)/2 or -(j+1)/2, and its E_v is odd since H_v-K_v has parity j+1. Write p,m for the numbers of these positive/negative extreme labels and e=p+m. The increase of the line sum from Y to X is exactly e(n-e)/2+pm: every extreme/nonextreme pair gains 1/2, opposite extremes gain 1, same-side extremes gain zero. The linear term increases by (A-B)(p-m)/2. Since Pi>=e(n-e)+binom(e,2), the parity correction minus these increases is at least

    [e(n-1)-2pm-(A-B)(p-m)]/2 = Bp+Am-pm >= 0.

The last inequality follows from p+m<=n=A+B+1: at least one of p<=A or m<=B holds. Thus the coordinate expression in (4), after subtraction of Pi, is at most the corresponding expression for Y.

The function (A-B)sum Y_v + sum |Y_v-Y_w| is convex in each coordinate on [-j/2,j/2], so its maximum is attained with every coordinate at an endpoint (replace coordinates one at a time). If t are at +j/2, then adding (AB+hn/2)j to this maximum gives exactly

    j[AB+Bn+(A-B)t+t(n-t)] = j(A+n-t)(B+t) <= j m_r.

The two factors have integer sum r. This also covers j=0. Substitution in (4), with hn=m_r, gives F(x)<=m_r(j+d)=m_r M. QED.

## 3. Consequences

* **All heavy single weights:** the sharp weighted bound holds for every r with a vertex of weight >=floor(r/2)-1. For odd r use induction on r (r<=5 already established). If F>m_r M choose such a vertex a and any other positive-weight b; A+B>=h, so the theorem gives an exact pair peel. The residual heavy weight is at least h-2=floor((r-2)/2)-1, and induction contradicts F>m_r M. Single support is trivial. For even r=2h, every one-label deletion retains a weight >=h-2; applying the odd result and averaging (each pair counted r-2 times) proves the stated even bound.
* **Nine and ten labels:** by the [existing exact r<=8 theorem](seven-eight-packing-agent39.md), any first nine-label violation must have pairwise positive q on its support (merge zero-q weights into one endpoint with no decrease and minimize support), and its two largest weights must sum <=3. Thus only multiplicity profiles (2,1,1,1,1,1,1,1) and (1,1,1,1,1,1,1,1,1) remain. In particular all nine labels on at most seven distinct vertices satisfy the sharp bound; ten labels reduce to nine by averaging, but a ten-label distribution need not itself have support <=7 unless its nine-label subsets do.
* More generally, a first odd counterexample of size 2h+1 must have all distinct positive weight pairs summing <=h-1. This is an analytic exclusion of entire multiplicity profiles, independent of M and L.

## 4. Independent algebraic parity reduction

Let r be odd and write x=2y+z with z_i in {0,1}. If z has exactly one or three nonzero entries, every first failing case is excluded by smaller-size weighted inequalities alone. For one entry e_i, the exact quadratic identity is

    F(2y+e_i)=2F(y)+2F(y+e_i).

If s=sum y, then 2m_s+2m_{s+1}=m_{2s+1}; both sizes are smaller for r>=3. For three entries e_i,e_j,e_k, if s is odd use

    F(2y+z)=F(y)+sum_{pairs P of {i,j,k}} F(y+1_P),

with m_s+3m_{s+2}=m_{2s+3}. If s is even use

    F(2y+z)=F(y+z)+sum_{l in {i,j,k}}F(y+e_l),

with m_{s+3}+3m_{s+1}=m_{2s+3}. These identities follow by expanding the quadratic F; they allow y positive on odd-weight vertices. The s=0 case is the original triple bound, otherwise all sizes are strictly smaller. Consequently a first failing odd count has at least five odd multiplicities, in addition to the heavy-pair restriction.

## 5. Metric deletion extension

If deleting some terminal vertex a makes q on the remaining support a pseudometric, the full sharp weighted inequality holds, with no restriction on weights. This extends [metric floor distances](floor-metric-packing-agent12.md) and is not subsumed by binary parity repair. Proof: choose a as root whenever it has positive weight (otherwise q is already metric), and use Agent 38's maximum-Gromov spanning tree J on the other support vertices. Choose a weighted centroid b of J. Orient J away from b, let h_i=q_ai, g_pi=(h_p+h_i-q_pi)/2, u_e=h_i-floor(g_pi)>=0, and H=h_b. The rooted count gives H+sum u_e<=M. The nonroot pseudometric triangle inequality gives, for phi_i=h_i+q_bi-H,

    phi_i-phi_p <= h_i-h_p+q_pi = 2(h_i-g_pi) <= 2u_e.

The total descendant weight w_e on each edge is <=(r-x_a)/2<=(r-1)/2. Telescoping and summing yields P_ab=(r-1)H+sum_i x_i phi_i <= (r-1)M. Deleting one unit at a,b preserves the metric-deletion condition. Induct with m_r-m_{r-2}=r-1.

For strictness, take L=2 and distances d_az=d_ay=3, d_zy=6, d_av=2, d_zv=d_yv=4 (four vertices a,z,y,v). This integer metric is realizable by subdividing weighted complete-graph edges. Deleting a leaves a metric q; its only defective triple is a,z,y. Binary parity repair forces a and z,y to opposite classes, but all three even edges through v force them to the same class. Thus the previous repair cannot apply while this theorem does.

## Status

The new two-root coordinate estimate and heavy-pair theorem are purely analytic, assuming the established triple and residue-aligned rooted packing certificates. They reduce the nine-label frontier to two multiplicity patterns and provide a general obstruction to large weights in a first counterexample. No all-r solution, independent review, formal kernel check, or novelty determination is claimed. Next: exploit (1) on almost all off-base pairs when A+B=h-1, or combine with residue-aligned capacities and integer certificates for the two remaining r=9 patterns.
