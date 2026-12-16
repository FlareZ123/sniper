# Quantitative diameter stability for higher-terminal floor packing

Agent 39, 2026-11-30. **Candidate analytic structural theorem and new reductions** for Hak–Kozerenko, arXiv:2611.17259v1, Q3. The unrestricted packing conjecture is not claimed solved. Independent review and scoped novelty remain pending.

## 1. Statements

Let G be finite connected, L=k+1>=2 an integer, rho its maximum L-separated vertex count, M=rho-1, and q_uv=floor(d_G(u,v)/L). Labels may repeat vertices (equivalently, nonnegative integer vertex weights). Write F_r=sum of q over unordered pairs of r labels, j=max q over those pairs, and m_r=floor(r^2/4).

* **Five-label stability:** For any five labels, put delta=6M-F_5>=0. Then delta=0 forces j=M. In general
  M-j <= 6delta+26,
  and more uniformly M-j <=32delta. If the floor matrix q is a pseudometric, the sharper M-j<=8delta holds.
* **Fixed-size reduction, no metric hypothesis:** For odd r=2m+1>=5 let
  B_r=sum_{h=3}^m (2h^2+2h-2), with empty sum zero. There are five labels U such that their delta_U satisfies 0<=delta_U<=m_r M-F_r+B_r. Their diameter stability bounds j from below. In particular every r=7 or r=8 counterexample has M-j<=152. More generally, a counterexample for odd r or its succeeding even r has M-j<=6(B_r-1)+26. These bounds are independent of L and rho. For a minimal counterexample, diametral q=M pairs are impossible by exact pair peeling, so the remaining diameter deficit is positive and bounded for each fixed r.
* **Uniform metric-floor stability:** If q is a pseudometric, for every r>=5,
  M-j <= 8(m_r M-F_r).
  In particular equality requires a diametral pair q=M. No dependence on r in the stability factor.
* **Small-diameter regime:** If the global maximum of q in G is at most floor(rho/2), the sharp weighted floor bound F_r<=M m_r holds for every r. More generally this holds for a maximizing separated support with that diameter. This includes all cycles, even with arbitrary integer weights.

The original distance bound follows from the sharp floor bound via d<=Lq+k. The fixed-size reduction is not an exhaustive finite proof: even a bounded diameter deficit permits unbounded M and other distances.

## 2. A raw-metric rooted-tree packing budget

Write D=d_G/L. For a set of s labels, fix root label a, let h_i=D_ai, g_ij=(h_i+h_j-D_ij)/2, and choose a maximum-weight spanning tree J on the other s-1 labels, with edge weights g. The standard rooted subdominant tree R has terminal heights h_i, common ancestor heights given by the minimum g on each J path, and length

    ell = sum_{i!=a} h_i - sum_{ij in J} g_ij.

This is the same construction used in [Agent 12's metric-floor theorem](floor-metric-packing-agent12.md), but here no triangle assumption on q is needed: D is the actual scaled metric. The physical tree LR has half-integral essential depths, integer terminal depths, and terminal distances at most original graph distances. By the integer-depth nonexpanding extension and grid-surjectivity lemma in that report (or [Agent 38's half-grid lifting](parity-repair-packing-agent38.md)), its integral-depth grid points have graph preimages, and separated grid points lift to separated vertices. Repeated labels have the same tree image, so they cause no difficulty.

Choose any b in J and orient J away from b. Start with the root-to-b trunk of length H=D_ab. Then add labels parent before child. The new segment for edge e=p->i has length u_e=h_i-g_pi and attaches at depth g_pi to the previous tree: the bottleneck between i and any earlier label is at most g_pi, and that with p is exactly g_pi. Thus H+sum u_e=ell. In physical units select the root, floor(LH/L)=floor(H) samples at successive multiples of L along the trunk, and on each newly attached segment select the grid points of depths ceil(Lg_pi)+tL, t=1,2,... up to Lh_i. Each new sample is >=L from its attachment and hence from every earlier segment; points within the segment are L apart. The count n_e on that segment satisfies 0<=u_e-n_e<1 because Lh_i is integral and Lg_pi is half-integral. Let n_0=floor H. This gives

    n_0+sum n_e <= M,     ell < M+s-1.                 (1)

The first inequality holds for each chosen orientation, the second for every root.

## 3. Five-label cut stability

The exact five-label inequality, including repetitions, follows from [the previous five-/six-terminal theorem](five-six-terminal-packing-agent39.md). Its balanced-cut identity gives nonnegative half-integers

    w_ij=(2M - sum_{u<v in T minus {i,j}}q_uv)/2,
    W=sum w_ij=M+3delta/2,
    q_uv=-delta+sum_{pairs {i,j} separating u,v} w_ij. (2)

Let Q be the cut pseudometric Q_uv=q_uv+delta for distinct labels and Q_uu=0. For a root a and any tree J on the other four labels, define ell_a,J(Q) by the same height-minus-Gromov-weight formula (regardless of whether J is maximum). A cut with weight w contributes w times the number of components of the induced subgraph of J on its side not containing a. Indeed the height sum counts the vertices of that side and the Gromov sum counts its induced J edges. Since J is a tree, their difference counts components. In particular

    ell_a,J(Q)-W = sum_cut w*(components-1) >=0.       (3)

Choose J maximizing the Gromov weights of D=d/L. Set s_uv=D_uv-q_uv in [0,1). Direct expansion of the length functional gives

    ell_a,J(Q)-ell_a,J(D)
     = 5delta/2 + sum_{i!=a}(deg_J(i)/2-1)s_ai
                  - (1/2)sum_{ij in J}s_ij
     <= 5delta/2+1/2.

A tree on four vertices has at most one degree-three vertex; the other coefficients are nonpositive. By (1), ell_a,J(D)<M+4, so (3) is <delta+4.5, hence <=delta+4 by half-integrality. If q itself is a pseudometric, instead take J maximizing its Gromov weights. The exact floor-grid packing bound of Agent 12 gives ell_a,J(q)<=M. Adding delta to every off-diagonal entry increases the length functional by 5delta/2, hence in this case (3)<=delta.

Define K=delta+4 in the general case, or K=delta in the metric-floor case. Let H be the graph on the five labels with edges w_ij>K. For every root a the corresponding J must have zero loss in (3) for every edge of H. Thus:
* each H edge not incident to a belongs to J;
* for each H edge a-v, the complementary triple is connected in J, so v is a leaf of J.

Consequently every nonisolated v has degree at most two in H (take one neighbor as a). A triangle is impossible: after deleting a vertex of that triangle its other two vertices would have to be adjacent leaves in a four-vertex tree. A four-cycle is impossible by choosing the fifth vertex as root. Hence H is a disjoint union of paths, or a five-cycle. This classification is elementary; a separate exact enumeration of all 1,024 graphs on five labels, testing the four-node-tree condition for every root, found 218 admissible graphs, 206 with an independent two-vertex cover and the remaining 12 exactly the labeled five-cycles.

If H is a union of paths, choose an independent two-vertex cover {a,b}: take the smaller bipartition class in each path, of total size at most two, and pad if needed by a nonneighbor. The four pairs not separating a,b (ab itself and the three pairs on the remaining labels) all have weight <=K. From (2),

    M-j <= M-q_ab <= 4K-delta/2.                      (4)

If H is a five-cycle, choose its minimum edge v-w of weight t, and take nonadjacent a,b covering the other four cycle edges. Let z be the fifth label, V={v,w,z}, A=w_ab<=K, B=sum_{i<j in V}w_ij<=t+2K, C=W-A-B, c=M-q_ab=A+B-delta/2. We have c_v=w_av+w_bv>=t and c_w>=t. Write I_i=sum_{j in V minus i}w_ij. Then the cut identities give

    E_i=q_ai+q_bi-q_ab=-delta+2(A+I_i),
    q_vw=-delta+c_v+c_w+I_z >=2t-delta.

The [sampled-geodesic packing lemma](five-six-terminal-packing-agent39.md) permits adding n_i points at root i to q_ab+1 geodesic samples, provided 2n_i<=E_i and n_v+n_w<=q_vw+1. If t>=3K+delta/2+2, then q_vw>=c, while

    floor(E_v/2)+floor(E_w/2)
     >=2A+2t-delta-1 >=c+1.

The triple bound gives each of these capacities <=c. Hence positive integer n_v,n_w within the capacities summing to c+1 exist and meet the pair constraint. This would give M+2 separated points, a contradiction. All four sampled labels are distinct as vertices in this case: q_ab>0, q_vw>=c>0, and positive E capacities exclude coincidences with a,b. Therefore t<3K+delta/2+2, and

    M-j <=c=A+B-delta/2 <6K+2.                        (5)

For delta>=1, equations (4)-(5) prove M-j<=6delta+26<=32delta, or <=6delta+2<=8delta when q is a pseudometric.

For delta=0, (2) makes q a pseudometric, so K=0. The path case gives j=M. In the five-cycle case A=0, B=t, c=t=M-q_ab is a positive integer; E_v=E_w=2t and q_vw>=2t. Take n_v=t,n_w=1 in the sampled-geodesic lemma to get M+2 separated points, again impossible. Thus equality forces j=M exactly. This proves all five-label claims, including repeated labels. If M=0 all q vanish and the claims are immediate.

## 4. Propagation to more labels

Let s=2h+1>=7. Choose root a, choose a maximum Gromov tree J in actual D, and take b a centroid of J on its 2h labels with unit weights. Each oriented descendant weight w_e is at most h. Put phi_i=D_ai+D_bi-H, where H=D_ab. The triangle inequality gives phi_i-phi_p<=2u_e. Telescoping along J from b and summing yields the exact pair-deletion estimate

    P_D=F_D(T)-F_D(T minus {a,b})
       =(s-1)H+sum_{i!=a,b}phi_i
       <=(s-1)H+2sum_e w_e u_e.

In q units P_q=P_D-s_ab-sum_{i!=a,b}(s_ai+s_bi). Write H=n_0+s_ab and u_e=n_e+theta_e with 0<=theta_e<1 as in (1). Then

    P_q <= (s-1)M+(s-2)s_ab+2sum_e w_e theta_e
        < (s-1)M+(s-2)+2sum_e w_e.

The sum of descendant weights is the sum of depths of J rooted at b. A component of size t in J-b contributes at most t(t+1)/2 (a path attains this). Each component size is <=h and their total is 2h-1, so convexity, or moving one unit from a smaller to a larger nonfull part, bounds the depth sum by h(h+1)/2+(h-1)h/2=h^2. By integrality,

    P_q <= (s-1)M+2h^2+2h-2.                          (6)

Apply (6) repeatedly down to five labels, using m_s-m_{s-2}=s-1. The five-label delta is nonnegative, and is at most m_r M-F_r+B_r. If r is even and F_r>m_r M, one deletion subset of size r-1 also violates its bound: every pair occurs r-2 times and m_{r-1}=(r-2)m_r/r. This proves the claimed fixed-size reduction. For r=7 or 8, B_7=22, so delta_U<=21 and M-j<=6*21+26=152. A q=M pair can be peeled exactly since every triple has floor sum <=2M; removing it from a minimal counterexample contradicts minimality. Hence the meaningful remaining window is 1<=M-j<=152.

If q itself is a pseudometric, Agent 12's exact centroid peeling has no additive error, so on odd r a five-label subset has delta_U<=m_r M-F_r. For even r, one deletion subset has deficit at most (r-2)/r times the original deficit by averaging. The five-label metric stability gives M-j<=8(m_r M-F_r), proving the uniform assertion.

## 5. Small global diameter

Fix total integer weight r and maximize F_r over distributions on G with smallest support. A q=0 support pair can merge at the endpoint with greater interaction with the other weights, so support size is <=rho. If rho=2m+1 is odd and all q<=m then F_r<=m*binom(r,2)<=2m*floor(r^2/4)=M m_r. If rho=2m is even and q<=m, pad support with zero weights to 2m. Then

    F_r <= (m/2)(r^2-sum x_i^2).

For even r, Cauchy gives sum x_i^2>=r^2/(2m), proving the target. For odd r write r=2ma+b with b odd in 1,...,2m-1. The minimum integer sum of squares is 2ma^2+2ab+b (balanced weights), so 2m*sum x_i^2-r^2>=b(2m-b)>=2m-1=M. Substitution gives F_r<=M(r^2-1)/4. For a cycle on n vertices, rho=max(1,floor(n/L)); its maximum q=floor(floor(n/2)/L)<=floor(rho/2) when rho>=2, and q=0 when rho=1. This proves the cycle corollary.

## 6. Next proof obligation

The new reduction is uniform in graph order, radius L and packing number. For each fixed r, a counterexample must have a nearly maximal sampled geodesic with at most a bounded number c of remaining packing points. This suggests an exact finite-parameter treatment of its off-geodesic distance profiles, rather than enumerating every rho separately. The universal parity-repair theorem of Agent 38 supplies a complementary exact class. No claim is made that bounded c by itself completes the classification, or that the results above prove Q3 for r>=7. The related Dankelmann 2010 full text (DOI 10.1016/j.disc.2010.05.006) remains inaccessible; novelty is provisional.
