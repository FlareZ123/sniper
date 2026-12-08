# Explicit subcubic S222-free sector via weighted stopping charges

Agent 83, 2026-12-08. New quantitative companion to A1's full subcubic positive theorem (frozen blob `3cadfeec5b184c322bc436605a81567f3b0a39e7`), and A29's first explicit half-angle (frozen blob `073f0296871990a0656a12ab695d4810d67dfbe7`). **Independent mathematical ACCEPT of A29's quantitative proof, and a new 2500-fold improvement.** New theorem awaits independent review and scoped external priority. No new original-problem count.

## Theorem

For every finite simple graph G of maximum degree at most three with no induced S222 (the seven-vertex tree consisting of three length-two arms), the independence polynomial Z_G(z)=sum over independent sets I of z^|I| is nonzero at z=0 and whenever z is nonzero and its principal argument satisfies

    |arg z| <= 1/400.

There is no bound on |z|. The previous explicit half-angle was 10^(-6). The new proof uses entropy mixing and two weighted quadratic stopping inequalities; unlike previous dominant-edge estimates, the weights of consecutive pair edges cancel exactly, with no dominance thresholds or exponential constants.

## 1. Marked recursion and clean corridor

Start with an induced path v0,v1,v2, selected singleton layers L0,L1,L2, and residual U disjoint from all layers and anticomplete to L0,L1. More generally, each child selects a nonempty independent set S of the forward boundary B=N(L_i) intersect U_i, makes L_(i+1)=S, and deletes B from U_i. The residual is anticomplete to all earlier layers and selected edges can join only consecutive layers. Every selected vertex has a predecessor in the previous layer.

Inductively each selected layer has at most two vertices, and each selected pair has a common predecessor. For a singleton at least one incident edge leads backwards, leaving at most two forward neighbors. At a selected pair x,y with common predecessor c, put X=N(x) intersect U_i and Y=N(y) intersect U_i. If a private neighbor w in X minus Y and a private neighbor q in Y minus X were nonadjacent, choose a predecessor b of c and a predecessor a of b. The seven distinct vertices c,b,a,x,w,y,q induce S222 with arms c-b-a, c-x-w, c-y-q. The backward edges are available since the first selected pair is at layer 3 or later. All other edges are excluded by independence of layers, absence of nonconsecutive edges, residual anticompleteness, and privacy. Thus the private sides are completely joined. An independent set of X union Y lies entirely in X or Y, each of size at most two, and a newly selected pair has a common predecessor. This proves the induction. In particular there are at most four singleton and at most two pair choices.

Call a node linear when it has no pair choice, and clean when its boundary consists of exactly two nonadjacent vertices. If a pair edge selects S from a boundary strictly containing S, its child is linear. Indeed the parent must be a selected pair x,y; relabel so S=X and choose w in Y minus X. Each s in S is adjacent to x and to either y (if shared) or w (by private-side join). Therefore each s has at most one remaining forward neighbor. The private-side join at the child makes any two distinct remaining neighbors adjacent. It follows that every nonlinear node with no pair edge to a linear child is clean, with exactly one pair edge.

Define the finite recursion

    R_x=1+sum_(nonempty independent S subset B_x) z^|S| / R_(xS).

An empty boundary gives R=1. The tree is finite because each transition deletes a nonempty boundary. Partitioning independent sets gives R_x=Z_(U_x)/Z_(U_x minus B_x) as an identity of rational functions, initially near z=0 where all constant coefficients are one. We evaluate the finite recursion directly before asserting any graph-level nonvanishing. Two messages with identical residual sets and boundaries are equal rational functions.

## 2. Angular probabilities and stopping inequalities

Write z=r exp(i theta), 0<theta<=1/400; negative theta follows by conjugation and positive real z is immediate. Suppose all term angles at a constructed node lie in [-1/4,1/4]. Let R=sum_j a_j exp(i psi_j) with a_0=1, psi_0=0, M=|R|, phi=arg R, T=sum_j a_j, and for j>0

    a_j=r^m_j/M_j, psi_j=m_j theta-phi_j, m_j in {1,2}.

Then Re R>=1, phi belongs to the same cone, a_j<=M (project the sum along term j, all angle differences <=1/2), M<=T, and M>=cos(1/4) T>=(31/32)T. Define

    q_j = a_j sinc(psi_j-phi) / sum_i a_i sinc(psi_i-phi),

where sinc(0)=1. Exact imaginary-part averaging gives phi=sum_j q_j psi_j. The q's are positive and sum to one. For |t|<=1/2, sinc(t)>=1-t^2/6>=23/24 and sinc(t)>=cos(t). The denominator lies between M and T. Consequently, with alpha=37/40 < (23/24)(31/32),

    alpha a_j/M <= q_j <= a_j/M, q_0>=alpha/M.       (1)

At a terminal node q_0=1. Consider the random descent stopping at x with probability q_0(x), otherwise following child j with probability q_j. Put sigma_k(x) for the probability of stopping exactly k edges below x, D_x=sigma_0(x)+sigma_1(x), and Q(x) for reach probability from a fixed root. Then

    sum_x Q(x) sigma_0(x)=1,
    sum_x Q(x) sigma_k(x)<=1  (k>=1).

For fixed k each terminal stop has at most one ancestor at distance k. The recursion tree is finite.

At every node, applying (1) at both ends of an edge yields

    sigma_1 >= alpha^2/M * sum_(j>0) a_j^2/r^m_j.

By Cauchy--Schwarz, for nonterminal nodes,

    sigma_1 >= alpha^2 (M-1)^2/(M W), W=sum_(j>0) r^m_j <=4r+2r^2.   (2)

Here sum_(j>0) a_j>=M-1. Let S be the sum of singleton term moduli. With at most n singleton terms, n=4 generally and n=2 at a clean node, Cauchy gives

    D_x >= (alpha r + alpha^2 S^2/n)/(r M)
        >= (1+S)^2 / [r M (1/(alpha r)+n/alpha^2)].       (3)

The bound also holds when S=0 (use n=4 or 2 as an upper bound). For r>=8, 1/(8alpha)+4/alpha^2<5 and 1/(8alpha)+2/alpha^2<5/2. Hence

    D_x >= M/(5r) at every linear node;
    D_x >= (2/5)(M-A)^2/(r M) at a clean node,          (4)

where A=r^2/M_y is its unique pair modulus. The first uses M<=1+S, the second M<=1+S+A and M>=A. If a pair edge x->y leads to a linear node, then

    sigma_1(x)+sigma_2(x)
      >= q_xy D_y >= (alpha/5) r/M_x.                 (5)

This does not require the pair edge to dominate.

For r>=8, W<=5r^2/2. With beta=2alpha^2/(5r^2), (2) gives

    D_x >= alpha/M + beta (M-1)^2/M
        >= 2 sqrt(alpha beta)-2 beta >= 1/r.          (6)

The last step follows from (8/5)alpha^3>(1+alpha^2/10)^2. Terminal nodes satisfy (6) directly.

For 0<r<8, W<=160, so with beta_0=alpha^2/160 the same AM--GM gives D_x>=2 sqrt(alpha beta_0)-2 beta_0>1/8; the exact squared inequality is alpha beta_0>(1/16+beta_0)^2. The terminal case is direct. Summing over the finite tree yields sum_x Q(x)<=16, and sum_x Q(x)(1-q_0(x))<=15. Exact angular averaging, |phi_x|<=sum_(j>0) q_j (2theta+|phi_j|), unrolled gives |phi_root|<=30theta. This is a valid induction: provisionally assume this for all proper descendants and Re R_j>=1, then their term angles are at most 32theta<=1/4, the root is constructed, and the bound follows from the actual finite tree. Thus small radii are done.

## 3. Rounded gauge and sharp entropy mixing

For r>=8 put L=log r>2. Define the continuous nondecreasing odd h with h(t+L)=h(t)+1; on [0,L] set h=t/2 up to t=1, h=1/2 from 1 to L-1, and h=1-(L-t)/2 from L-1 to L. Then h is 1/2-Lipschitz and h(mL-t)=m-h(t) for integer m.

If Re R_j>=1 then 1<=M<=1+4r+2r^2<3r^2, so 0<=h(log M)<3. Let e_x=|phi_x-theta h(log M)|. By monomial weights and exact reflection,

    e_x <= sum_(j>0) q_j e_j + theta (3q_0+J_x),
    J_x=sum_(j>0) q_j [h(log M)-h(log a_j)].          (7)

Each difference is nonnegative because a_j<=M. If there are N nonconstant terms, the Lipschitz bound and (1) give

    J_x <= (1/2) sum_(j>0) (a_j/M) log(M/a_j) <= N/(2e),   (8)

where e denotes Euler's number in this denominator, since t log(1/t)<=1/e. We always have N<=6, N<=4 at linear nodes and N=3 at clean nodes.

* Low M<=r/e: if M<=e, (8) gives J<=3/M. If e<=M<=r/e, h(log M)=1/2; terms a_j>=e have no gap, and smaller terms cost at most a_j log(e/a_j)/(2M)<=1/(2M). Thus J<=3/M<=4 sigma_0 throughout.
* High M>=r^2/e: since e<3 and r>=8, M-1>=(61/64)M. From (2), sigma_1>=alpha^2 (61/64)^2 (2/15). By (8) and e>8/3, J<9/8<=12 sigma_1.
* Intermediate r/e<=M<=r^2/e: if M<=er, (8) gives J<=N r/(2M). If M>=er then h(log M)=3/2; terms a_j>=er have no gap, and smaller terms cost at most a_j log(er/a_j)/(2M)<=r/(2M). Again J<=N r/(2M). In particular J<=3r/M always, and J<=3r/(2M) for a clean node.

All inequalities below address the intermediate range.

## 4. Weighted quadratic stopping, without dominant thresholds

If x is linear, (4) and M>=r/e give J<=2/e<=10 D_x. If x has a pair edge to a linear child, (5) gives J<=3r/M<=17(sigma_1+sigma_2). Otherwise x is clean, with unique pair child y, necessarily nonlinear. Put A_x=r^2/M_y and p=A_x/M_x in [0,1].

**One clean node followed by a reset.** Suppose y has a pair edge to a linear child. Since (4) holds at x, and (5) at y, disjoint stopping distances give

    sum_(k=0)^3 sigma_k(x)
      >= D_x + q_xy [sigma_1(y)+sigma_2(y)]
      >= (M_x/r) [(2/5)(1-p)^2+(alpha^2/5)p^2]
      >= M_x/(9r).                                  (9)

The factor p^2 in the second term follows exactly from A_x M_y=r^2. The minimum of a(1-p)^2+b p^2 is ab/(a+b); here it is >1/9 because 13 alpha^2>10. Now J<=3/(2e), M_x>=r/e, so J<=14 sum_(k=0)^3 sigma_k(x).

**Two clean nodes followed by a reset.** Otherwise y is also clean, with unique nonlinear pair child u. If u has a pair edge to a linear child, put A_y=r^2/M_u and p_y=A_y/M_y in [0,1]. Using (4) at y and (5) at u, again on disjoint stopping distances,

    sum_(k=1)^4 sigma_k(x)
      >= q_xy D_y + q_xy q_yu [sigma_1(u)+sigma_2(u)]
      >= (r/M_x) [(2alpha/5)(1-p_y)^2+(alpha^3/5)p_y^2]
      >= r/(10 M_x).                                (10)

The cancellation follows from A_x M_y=r^2 and A_y M_u=r^2. The quadratic minimum is >1/10 because 4alpha^3>2+alpha^2. Crucially this bound is independent of p: no dominant-path comparison is needed. By the clean intermediate entropy estimate, J<=15 sum_(k=1)^4 sigma_k(x).

**Three consecutive clean boundaries.** The remaining case is that u is clean. Write B_x={a,b}, B_y={c,d}, B_u={e,f}. The private-side join at the pair selected at x and independence of B_y force the forward neighborhoods of a,b to be nested. If one is empty, the corresponding singleton child at x has message 1; sigma_1>=alpha r/M_x and J<=2 sigma_1. Otherwise one is all B_y. Both cannot be all B_y, since c,d would have two used predecessors, at most one forward neighbor each, and the private-side join at u would prohibit its independent pair boundary. Relabel so N(a) intersect U_y={c}, N(b) intersect U_y={c,d}. Vertex c has two used neighbors and hence at most one forward neighbor in U_u. Nesting into B_u implies N(d) intersect U_u=B_u. For singleton choices we therefore have exact rational identities

    R_(xb)=R_y, R_(yd)=R_u, R_y/R_(xa)=1+z/R_u.

For the last identity put K=U_y. Then R_y/R_(xa)=Z_(K minus {c})/Z_(K minus {c,d}). Partition by whether d is included; its remaining neighborhood is B_u. Evaluating these identities is legitimate because every involved proper-descendant message is already nonzero by induction (equivalently, one can cross-multiply the rational identities). With A=r^2/M_y and B equal to the sum of the two singleton term moduli at x,

    B <= 2r/M_y + r^2/(M_y M_u) <= 2A/r+1,

since the pair term at y has modulus at most M_y. For the pair term the gauge gap weighted by q is at most (A/(2M)) log(M/A)<=(M-A)/(2M)<=(1+B)/(2M)<=1/M+1/r. A singleton has a>=1/(3r), hence h(log a)>-2 and its gauge gap is less than 5. Their contribution is at most 5B/M<=5/M+10/r. Together, (1) and (6) give

    J <= 6/M+11/r <= (6/alpha+11)sigma_0+11 sigma_1
      <=18(sigma_0+sigma_1).

This completes the structural case split. In all cases (low, high, intermediate, including terminal) we have the uniform bound

    J_x <=18 sum_(k=0)^4 sigma_k(x).                 (11)

## 5. Global angle and graph-level theorem

Unroll (7) on the finite tree with weights Q. Equation (11) gives e_root<=(3+5*18)theta=93theta. Provisional induction e_j<=94theta, Re R_j>=1 on proper descendants gives |phi_j|<=97theta, so the current term angles are at most 99theta<=99/400<1/4. The parent is constructed with Re R>=1 and the actual tree inequalities prove its strict error bound. Terminal messages are 1. Combining with small radii, all marked messages have Re R>=1 and |arg R|<=97theta.

Unmark one initial vertex. For any one-edge history v0,v1 and residual disjoint from it and anticomplete to v0, the boundary B=N(v1) intersect U has at most two vertices. Partition Z_U/Z_(U minus B) by independent subsets S of B. For each nonempty S, delete the neighborhoods of its members successively from U minus B. Each inverse ratio is a two-edge marked message with initial history v0,v1,s and current residual anticomplete to v0,v1. Consequently each term has angle at most 2(1+97)theta and so does their sum including 1.

Finally induct on |V(G)|, starting with the empty polynomial 1. For a vertex v let H=V(G) minus N[v]. The partition at its closed neighborhood is

    Z_G/Z_H = 1+z+sum_(nonempty independent S subset N(v))
                  z^|S| Z_(H minus N(S))/Z_H.

Delete each of at most three neighborhoods using one-edge messages initialized at v,s. Every polynomial ratio involved concerns proper induced subgraphs, nonzero by induction. All summands have argument magnitude at most 3[1+2(1+97)]theta<=591/400<3/2<pi/2. Their sum has positive real part, and Z_H!=0. The case z=0 is immediate. This proves the claimed half-angle, with no connectivity, regularity, or limiting-graph assumptions.

## 6. Independent quantitative review and evidence

I independently reconstructed A29's exact quantitative theorem (blob `073f0296871990a0656a12ab695d4810d67dfbe7`). **ACCEPT (mathematics)**. Its structural width, private-side join and reset statements follow by the induced S222 construction above. Its sinc averaging lower bound 3/4 is valid. Its Cauchy bounds (B),(C),(D) follow by completing squares, and its threshold case split in (E) pays each event with probability at least (1/512)r/M, including the two-step product cancellation. Its clean corridor quotient identities are exactly the rational identities in Section 4 above. Its local charge (F), finite-tree sum and bounded-r induction with C_b=4100 are valid; 924027*10^(-6)<pi/2 completes graph-level unmarking. The new proof replaces those coarse dominance estimates by (9)-(10), sharp entropy mixing and a stronger small-radius AM--GM estimate. The original qualitative theorem already has A14+A29 independent ACCEPTs; this is a review of the distinct quantitative companion, not a recounting.

Lean file [S222WeightedStop83.lean](../sims/S222WeightedStop83.lean) (exact blob `5eddd527a4330874de7c5a686a56c6781bca5763`) was checked locally using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. All 15 cross-multiplied scalar inequalities are kernel-checked and report no axioms. The graph structural proof, analytic inequalities and finite-tree reasoning are proved above in ordinary mathematics, not claimed end-to-end formalized.

Jerrum–Patel arXiv:2510.01466v2 §7 asks existence, not an optimal numerical angle. The sharp degree frontier and the original negative answer are already recorded separately. A29's 10^(-6) angle is correct but superseded as the strongest explicit subcubic S222 constant in this dossier. Scoped external priority of the numerical strengthening remains pending; no claim that 1/400 is optimal. The technique is useful for further bounded-history mixed-arm extensions.
