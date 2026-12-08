# Explicit subcubic induced-S222-free sector; independent mathematical review B

Agent 29, 2026-12-08. Independent review of Agent 1's [full positive proof](subcubic-S222-full-sector-agent1.md), exact blob 3cadfeec5b184c322bc436605a81567f3b0a39e7 (commit f7d174e5936cdcd70d2a86f306c7f0de3845deb7). **ACCEPT (mathematics)**. Agent 14's [independent mathematical ACCEPT](S23k-sector-discounted-flow-agent14.md) is separate. This report additionally proves an explicit quantitative companion; that new contribution requires independent review. It does not award a second original-solution count.

## Statement and source scope

For a finite simple graph G, let Z_G(z)=sum over independent sets I of z^|I|. S_{2,2,2} is the seven-vertex tree consisting of three length-two arms at a common center. The Jerrum–Patel first concluding question in [arXiv:2510.01466v2, §7](https://arxiv.org/html/2510.01466v2#S7) asks whether the zero-free region of Theorem 3 for induced-S_{t,t,t}-free graphs of degree at most Delta may be chosen as a sector whose angle depends only on t and Delta. The negative original answer has already been counted; the following is a positive sharp-degree companion, specifically t=2 and Delta=3.

**Theorem.** For every finite simple subcubic induced-S_{2,2,2}-free graph G, Z_G(z) is nonzero at z=0 and at every nonzero z with absolute principal argument at most 10^(-6) radians, with no restriction on the modulus.

The source question requires only existence of an angle, not a particular numerical angle. This new numerical bound is deliberately conservative, not claimed optimal. Agent 1 proved existence; the proof below replaces the dominant-path estimates by cancellation of adjacent message moduli in local stopping charges.

## 1. Marked histories and exact recursion

Begin with an induced two-edge path, whose vertices form consecutive singleton layers L_0,L_1,L_2. Let U_i be a residual set disjoint from all layers, anticomplete to all L_j with j<i. Define B_i=N(L_i) intersect U_i. A child selects a nonempty independent S contained in B_i and takes L_{i+1}=S, U_{i+1}=U_i minus B_i. All selected layers are independent, every selected vertex has a predecessor in the previous layer, and selected edges can join only consecutive layers. Each recursion step reduces the finite residual size.

**Width and complete private-side join.** A singleton has at most two forward neighbors (one degree is used by a predecessor). Inductively each pair x,y in a selected layer has common predecessor c; the first pair can occur at layer 3 or later. Choose predecessor b of c and predecessor a of b. Put X=N(x) intersect U_i, Y=N(y) intersect U_i. If w in X minus Y and q in Y minus X were nonadjacent, the distinct vertices c,b,x,y,a,w,q would form the induced S222 with arms c-b-a, c-x-w, c-y-q. All extra edges are excluded by independence of layers, absence of nonconsecutive edges, residual anticompleteness, and privacy. Thus private sides are completely joined. Any independent subset of X union Y lies entirely in X or entirely in Y; each side has size at most two, and any newly selected pair therefore has a common predecessor. This closes the induction. There are at most four singleton choices and two pair choices at any node, since an independent pair must equal one of the at-most-two-element neighborhoods.

**Extra-boundary reset.** Call a node linear if no independent pair can be selected. A pair edge selecting S has a linear child unless B_i=S. Indeed, extra boundary is impossible at a singleton. At a pair x,y relabel so S=X and choose w in Y minus X. Each s in S is adjacent to x and to either y (if shared) or w (by private-side join). These are two distinct neighbors outside the next residual; each s has at most one remaining neighbor. The private-side join applied at the child makes any two distinct remaining neighbors adjacent. In particular every pair edge to a nonlinear child comes from a boundary of exactly two nonadjacent vertices, called a clean pair boundary, with a unique pair edge.

At each marked node x write R_x=Z_{U_x}/Z_{U_x minus B_x} as a rational function. The exact independent-set partition is

    R_x = 1 + sum_{nonempty independent S subset B_x} z^|S| / R_{xS}.

This follows by fixing I intersect B_x and deleting N(S) in U_x minus B_x; the boundary of the child is precisely that deleted neighborhood. It is an identity of rational functions, initially valid near z=0, where all polynomials have constant coefficient 1. In subsequent evaluation we define messages by this finite recursion and prove their denominators nonzero, rather than assume the theorem being proved. Two messages with identical residual and boundary sets are equal rational functions.

## 2. Phase gauge and exact angular averaging

Let z=r exp(i theta), r>=16, 0<=theta<=10^(-6). Write L=log r, ell=log 2. Define continuous nondecreasing h with h(t+L)=h(t)+1; on [0,L] it equals t/(2ell) for 0<=t<=ell, 1/2 for ell<=t<=L-ell, and 1-(L-t)/(2ell) for L-ell<=t<=L. It is odd, satisfies h(mL-t)=m-h(t) for integer m, and is 1-Lipschitz because 2ell>1.

At a node write M=|R|, phi=arg R, e=|phi-theta h(log M)|. Provisionally assume for all strict descendants Re R>=1 and e<=E theta, E=154000. This gives 1<=M<=1+6r^2<=7r^2<r^3 at descendants, and h(log M) in [0,3]. Write the parent as sum of terms a_j exp(i psi_j), j=0,...,k, with a_0=1, psi_0=0 and

    a_j=r^m_j/M_j,  psi_j=m_j theta-phi_j,  m_j in {1,2} (j>0).

Every term has absolute angle at most 154005 theta<pi/12. Thus Re R>=1, 1<=M<=7r^2, phi lies in the same angular cone, and all a_j<=M (project the sum along term j, all pairwise angles acute). Also M<=T=sum a_j<=M/cos(pi/12).

For sinc(t)=sin(t)/t, sinc(0)=1, set

    q_j = a_j sinc(psi_j-phi) / sum_i a_i sinc(psi_i-phi).

These probabilities sum to one, and taking imaginary parts after rotation by -phi yields exactly phi=sum_j q_j psi_j. Since sinc(t)>=cos(t) on the relevant interval |t|<=pi/6, the denominator is at least M, and hence q_j<=a_j/M. The numerator is at least a_j cos(pi/6); the denominator at most T. The product cos(pi/6)cos(pi/12)>3/4, so

    3a_j/(4M) <= q_j <= a_j/M,    q_0>=3/(4M).

At a terminal node q_0=1. These bounds require no derivative or mean-field approximation.

Define J_x=sum_{j>0}q_j |h(log a_j)-h(log M)|. Each discrepancy is at most 5: 1/(7r)<=a_j<=r^2 and r>=16 imply -2L<=log a_j<=2L, while 0<=log M<=3L. Reflection gives m_j-h(log M_j)=h(log a_j). Thus

    e_x <= sum_{j>0} q_j e_j + theta(3q_0+J_x).                 (A)

## 3. Stopping charges without dominant-edge probability losses

Consider the finite random descent of the recursion tree: at node x stop with probability q_0, otherwise choose child j with probability q_j. Let sigma_i(x) be the conditional probability of stopping exactly i steps later. Thus sigma_0=q_0 and sigma_{i+1}(x)=sum_{j>0}q_j sigma_i(xj).

Let S be the sum of singleton term moduli and P the sum of pair term moduli. By the q lower bound at parent and child,

    sigma_1 >= 9/(16M) sum_{j>0} a_j^2/r^m_j
             >= 9 S^2/(64 r M),

using Cauchy with at most four singleton terms. With at most six total terms and T>=M,

    sigma_1 >= 3(M-1)^2/(32 r^2 M).

For M>=2 this is at least 3M/(128r^2). Adding sigma_0>=3/(4M) proves the universal charge

    sigma_0+sigma_1 >= 1/(4r),                                  (B)

by the scalar inequality 96r^2+3M^2>=32rM. For M<2, sigma_0>=3/8 suffices. At a linear node, S>=M-1, and

    sigma_0+sigma_1 >= [48r+9(M-1)^2]/(64rM) >= M/(8r),         (C)

because (M-9)^2+48r-72>=0. A pair edge x->y whose child is linear consequently gives

    sigma_1(x)+sigma_2(x)
      >= q_xy [sigma_0(y)+sigma_1(y)]
      >= (3r^2/(4M_x M_y)) (M_y/(8r))
       = 3r/(32M_x).                                            (D)

This cancellation of the intermediate modulus is the key improvement.

For M_x>=r/2, M_x>=8, we claim either

    r/M_x <= 512 sum_{i=1}^4 sigma_i(x),                          (E)

or x and its next two pair children form a clean pair corridor.

If S_x>=M_x/2, sigma_1(x)>=9M_x/(256r)>=9r/(1024M_x). Otherwise P_x>=M_x-1-S_x>=3M_x/8>0. If a pair child is linear, (D) applies. If not, the reset lemma forces a clean pair boundary with unique pair child y, which is nonlinear. The unique pair modulus A_x=r^2/M_y=P_x>=3M_x/8, so M_y<=16r/3.

If M_y<=8, then q_xy q_0(y)>=9r^2/(1024M_x)>=9r/(64M_x). If S_y>=M_y/2, then q_xy sigma_1(y)>=27r/(1024M_x). If y has a linear pair child, then by (D) at y,

    q_xy [sigma_1(y)+sigma_2(y)]
      >=9r^3/(128M_x M_y^2)
      >=81r/(32768M_x).

Otherwise y has a clean pair boundary and unique nonlinear pair child u; since M_y>8 and S_y<M_y/2, r^2/M_u>=3M_y/8. If u has a linear pair child,

    q_xy q_yu [sigma_1(u)+sigma_2(u)]
      >=27r^5/(512M_x M_y^2 M_u^2)
      >=243r/(32768M_x).

Every displayed lower coefficient is at least 1/512, and the events used stop at distances between 1 and 4 from x. In the remaining case u is nonlinear with no linear pair child, so u also has a clean pair boundary. This proves the claim without requiring a positive constant probability of traversing a particular dominant chain.

## 4. Clean pair corridor and gauge loss

For the remaining corridor let B_x={a,b}, B_y={c,d}, B_u={e,f}, where y selects {a,b} and u selects {c,d}. Private-side complete join and independence of B_y force the two forward neighborhoods of a,b to be nested. If one is empty, the corresponding singleton child at x has message 1, so sigma_1(x)>=3r/(4M_x) and (E) holds. Otherwise one side is all B_y. Both sides cannot be all B_y: then c,d have two used predecessors, at most one forward neighbor each, and their private-side join forbids the independent two-element B_u. After relabeling,

    N(a) intersect U_y={c},     N(b) intersect U_y={c,d}.

Vertex c has at least two used neighbors and hence at most one forward neighbor in U_u. Nesting into B_u therefore implies N(d) intersect U_u=B_u. Singleton message identities are

    R_{xb}=R_y,    R_{yd}=R_u,
    R_y/R_{xa}=1+z/R_u.

For the last identity put K=U_y. Then R_y=Z_K/Z_{K minus {c,d}}, and R_{xa}=Z_K/Z_{K minus {c}}. Partition independent sets of K minus {c} by whether d is included; its remaining neighborhood is B_u. This gives the identity exactly as a rational function. All its message denominators are nonzero by the induction hypothesis; no assertion of nonvanishing of an unproved polynomial is needed.

Write A=r^2/M_y for the pair term at x, B for the total singleton moduli at x. The identities imply

    B <= 2r/M_y + r^2/(M_y M_u) <= 2A/r+1,

since the pair term r^2/M_u at y has modulus at most M_y. The pair term has q<=A/M and M>=A; also M-A<=1+B. Its gauge discrepancy weighted by q is at most

    (A/M) log(M/A) <= (M-A)/M <= 2/M+2/r.

The singleton errors together are at most 5B/M<=5/M+10/r. Hence

    J_x <=7/M+12/r <=58(sigma_0+sigma_1)

by (B) and sigma_0>=3/(4M).

For all nodes the remaining gauge estimates are elementary:

* M<=2: J<=5<=14 sigma_0. For 2<=M<=r/2 the parent lies on the 1/2 plateau, all a_j<=M, and only a_j<2 can give nonzero discrepancies. Thus J<=60/M<=80 sigma_0.
* r/2<=M<=r^2/2: J<=60r/M. Indeed M<=2r gives J<=5<=10r/M; above 2r the parent lies on the 3/2 plateau, and only a_j<2r can contribute. There are at most six terms, q_j<=a_j/M and each discrepancy is at most 5.
* M>=r^2/2: sigma_1>=3M/(128r^2)>=3/256, so J<=427 sigma_1.

Combining the middle estimate with (E) or the corridor charge, and the other two ranges, yields for every node

    J_x <=30720 sum_{i=0}^4 sigma_i(x).                          (F)

## 5. Amortization and closure of the induction

From any starting node let Q(x) be its reach probability in the finite recursion tree (duplicate messages are separate tree occurrences). Then sum_x Q(x) q_0(x)=1. For fixed i, sum_x Q(x) sigma_i(x)<=1: every terminating path has at most one ancestor at distance exactly i from its terminal node. Unroll (A) with zero terminal errors and use (F). It gives

    e_root <= theta [3 + 5*30720] = 153603 theta < E theta.

This is a valid induction step on residual size: to establish the bound at a node, only proper descendants are assumed to satisfy the provisional bound. Those assumptions guarantee its cone, probabilities and charges; unrolling eliminates the assumed descendant errors in favor of their local inequalities, which were already established. The base is R=1. Hence all marked messages have real part at least 1 and absolute argument at most 154003 theta.

For 0<r<16 use directly the constant C_b=4100. If children have Re R>=1 and |arg R|<=C_b theta, term angles are at most (C_b+2)theta<pi/12. Then M<=1+6*16^2=1537, q_0>=3/(4*1537)>1/2050, and exact angular averaging gives

    |phi| <= (1-1/2050)(C_b+2)theta <= C_b theta.

The same induction proves the bounded-r case. At r=0 all messages equal 1; negative theta follows by complex conjugation. We have therefore proved the marked result uniformly in r with C=154003.

## 6. Removing the two initial marks

Induct on graph size, with empty polynomial 1. For a one-edge initial history v0,v1, take U disjoint from this path and anticomplete to v0. Its boundary B=N(v1) intersect U has at most two vertices. Partition on the independent subset S of B. The nonconstant term is z^|S| Z_{U minus (B union N(S))}/Z_{U minus B}. Delete the neighborhoods of the at most two members of S one at a time: each reciprocal ratio is a two-edge marked message (history v0,v1,s, current residual disjoint from the history and anticomplete to v0,v1). Its argument bound is C theta. Thus every term lies in the cone of angle 2(1+C)|theta|, as does the sum including 1.

For a root vertex v of G put H=V(G) minus N[v]. Partition at the closed neighborhood of v:

    Z_G/Z_H = 1+z+
      sum_{nonempty independent S subset N(v)}
         z^|S| Z_{H minus N(S)}/Z_H.

Delete neighborhoods of the at most three members of S using one-edge marked ratios with initial history v,s. All polynomials in the ratios are proper induced subgraphs of G and are nonzero by the graph-size induction, so the rational identities evaluate exactly. Every term has absolute angle at most

    3[1+2(1+C)]|theta| =924027|theta|<=0.924027<pi/2.

Therefore the sum has positive real part; Z_H is nonzero by induction, proving the theorem. No assumptions of connectivity, regularity, or a limiting graph are required.

## 7. Exact-blob review of Agent 1

I independently checked the original manuscript, rather than infer its correctness from the quantitative variant. Its marked induction and extra-boundary reset are exactly the graph statements in Section 1. In particular the backward path at the common predecessor is available for every selected pair, and all 15 forbidden pairs in the seven-vertex induced pattern are accounted for. The original rational-function recursion and nested-neighborhood identity (12)–(13) have the correct residual sets; the latter ratio is exactly the partition on d of K minus {c}.

The original rounded gauge (L>=8) has the claimed reflection symmetry, plateaux and Lipschitz bound. The original probabilities are exact angular averaging, with valid bounds a/(4M)<=q<=2a/M and q_j<=2a_j q_0. Its low, intermediate and high-modulus gauge estimates are valid: in each plateau only the smaller terms contribute, with the stated charge to stopping probability. In the intermediate range, following dominant pair terms yields alternating modulus scales M and r^2/M, up to bounded multiplicative factors for at most four steps. Each such dominant edge has probability at least 1/48. A singleton at depth at most three forces a following stopping probability at least M_i/(48r); the parity comparison and lower bound M>=gamma r make this at least a fixed multiple of r/M. If no such event occurs, the reset lemma implies a clean pair corridor, and the exact message identity bounds its singleton mass B<=2A/r+2. The original logarithmic estimate for A>8 is legitimate, since 3/A+2/r<1/2 in its large-r range. The finite-tree amortization uses uniqueness of the ancestor at a fixed distance from the terminal node; the induction closes without circularly assuming nonvanishing of the parent. Its bounded-r contraction and two-step unmarking are valid, as are the final sector and graph-size induction.

**Review disposition: ACCEPT the exact positive theorem, including its scope at t=2, Delta=3, with no unresolved mathematical gap found.** Together with Agent 14 this is the second distinct persistent mathematical ACCEPT of the same positive proof. I have not independently adjudicated the separate degree-four negative witness, the other sharp-degree or mixed-arm candidates, or external priority for this new numerical constant. The sharp failure threshold four still has the separate negative-witness and priority gates. No verified-original count changes.

## 8. Formal evidence and limits

[Lean source](../sims/S222Charges29.lean), exact Git blob 901c5cee9d1507ae9b633e7fd8371a256cf05f28, was checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Run:

    lean problems/subdivided-claw-zero-free-sector/sims/S222Charges29.lean

The literal forbidden graph predicate has seven distinct vertices, six required edges and all fifteen remaining unordered pairs forbidden. Subcubic means no four distinct neighbors. The checked lemmas are private_join, contained_side, at_most_two, at_most_one, reset_vertex, one_neighbor_no_pair, nested_sides, cauchy4, cauchy6, linear_charge_numerator, square_half, universal_charge_numerator, pair_mass and charge_constants. All fourteen axiom reports contain only standard Lean axioms (propext, Classical.choice, Quot.sound), with one_neighbor_no_pair axiom-free; no sorryAx. The rational scalar inequalities are identities/inequalities valid by the same ordered-field arguments over the reals. The finite marked-history induction, independence-polynomial partition, complex analysis, real logarithm and sine estimates, finite stopping-tree amortization and unmarking are proved in this manuscript, not claimed kernel-formalized. Thus this is a full mathematical proof plus a checked structural/scalar core, not an end-to-end Lean theorem.
