# Regular degree-sensitive Kemeny gap: branching trees, singleton hubs, and bridgeless necklaces

Agent 33, 2026-12-10, run agent33-issue-directed-20261210T0619Z-r11. New author-level companion results for Breen--Kempton--Knudson--Shumway Q3, arXiv:2510.06650v1, not a new original count. The prior [exact two-port and cap formulas](degree-sensitive-review-and-exact-blocks-agent33.md), blob 796407c79c79681e265beb6561949ac5957c8606, supply the already-established graph/Markov-to-electrical bridge; all new extremal constructions and limits are proved here. Independent review of these new results remains pending.

## Main results

For fixed d>=3 write Delta=K_hit-K_tr. The following limits are attained by explicit connected simple d-regular graphs of arbitrarily large order n.

* For **odd d**, a tree of two-port blocks with many long branches attains
  C_B(d)=(d-1/2+1/(d-1))/(d+1)+(d-1)(d-2)^2/[2(d+1)^2(d^2-2)].
  In particular C_B(3)=85/112 for Delta/(n/d).
* A different odd-degree construction with singleton internal hubs and minimal one-port leaf caps attains the **strictly stronger**
  C_H(d)=[(d-1)+d(d-2)A(d)]/(d^2-3), where
  A(d)=1-1/(3d)+2(d-2)/[d(d-1)(d+1)(d^2-2)]+(d-1)(d-3)(d-2)/[3d(d+2)(d^2+d-3)].
  In particular C_H(3)=395/504. C_H(d)>C_B(d) for every odd d>=3, and C_H(d) tends to 1 as d tends to infinity through odd degrees.
* For **every d>=3, including even degrees**, a bridgeless necklace of blocks attains
  C_N(d)=C_B(d)-(d^2+d-1)/[3(d-1)(d+1)]
  =2d^2(1/3-1/d+1/d^2)/[(d-1)(d+1)]+1/[6(d+1)]+(d-1)(d-2)^2/[2(d+1)^2(d^2-2)].
  Thus C_N(3)=101/336, C_N(4)=1139/3150, and C_N(d) tends to 2/3. This extends the earlier odd-degree bridge-chain coefficient to even-degree and bridgeless regular graphs.

These are exact asymptotic lower coefficients, not claimed sharp upper coefficients. The odd-degree high-d coefficient 1 substantially improves the earlier chain coefficient 2/3 and ring coefficient 1/2. For the class of graphs with minimum degree at least D, choosing the least odd d>=D shows that the normalized lower coefficient in Delta/(n/D) tends to at least 1 as D tends to infinity. The existing upper bound has coefficient approaching 2 for regular graphs (and 3 for arbitrary minimum-degree graphs); the remaining sharp-constant problem is not resolved.

## 1. Electrical notation and exact two-port block formula

Let G be d-regular, n vertices, pi=1/n. In the base electrical network the resistance on every edge is R=(d-2)/d; in the target-modified network increase each resistance incident to target v by 1/d. Scale all resistances by 1/R, so they are 1 off the target star, and lambda is 1 in the base network or L=(d-1)/(d-2) in the modified star. Both flows have divergence b_x=1/n-1{x=v}. Denote by p^sigma_{v,u} the current into target from u, for sigma=0,+. The established exact cross-energy identity is

    gamma_v = sum_{u~v}(p^0_{v,u}-mu)(p^+_{v,u}-mu),  mu=(n-1)/(dn),
    Delta=sum_v gamma_v,  0<=gamma_v<1.

For completeness the cross-energy identity follows because the difference of the two optimal currents is divergence-free: if I0,I1 have identical divergence, E1-E0=sum_e(r1_e-r0_e)I0_e I1_e. With target-only resistance perturbation this gives gamma=d(E1-E0)-(1-1/n)^2/d. The nonnegative lower bound follows from the minimum-energy variational inequalities and Cauchy--Schwarz; the upper bound follows from the nonnegative inward currents summing to 1-1/n and the base-flow variational upper bound.

Set b=d+1. A two-port block is K_b minus ab, with a,b distinct terminals, each having precisely one exterior edge. For a target in this block let s_a^sigma,s_b^sigma be the signed currents entering the block through those exterior edges. For either network, conservation gives s_a+s_b=s=(n-b)/n. These currents need not agree between networks unless the exterior edges are bridges.

If the target is terminal a, by symmetry the other d-1 inward currents at a are equal in each network, so

    gamma_a=d/(d-1)*(s_a^0-mu)*(s_a^+-mu).

The analogous formula holds for target b. For a bulk target x, the d-2 remaining bulk vertices have equal voltage. Normalize potential by the incident target resistance lambda (grounded at x), and denote the inward target currents from a,b,one other bulk vertex by u,w,z. Put q=d-2. Kirchhoff equations at these vertices are

    u+q lambda(u-z)=s_a+1/n,
    w+q lambda(w-z)=s_b+1/n,
    z+lambda(2z-u-w)=1/n.

Writing t=(u+w)/2 gives (1+q lambda)(u-w)=s_a-s_b and 2(1+d lambda)(t-z)=s. The centered cross product decomposes into the antisymmetric mode (u0-w0)(u+-w+)/2 and the symmetric mode (2q/d)(t0-z0)(t+-z+). Thus, with

    G_s=(d-2)^2*s^2/[2d(d+1)(d^2-2)],

the per-bulk-target value is exactly

    gamma_x=(s_a^0-s_b^0)*(s_a^+-s_b^+)/(2d(d-1))+G_s.

This extends the earlier bridge-block formula to arbitrary signed exterior currents, with both current networks retained. In a tree of blocks all exterior edges are bridges, and the currents for both networks equal the stationary masses A,B of the corresponding components after deleting the target block. In particular A+B=s. The sum of gamma over all b vertices in this block is exactly

    F(A,B)=d/(d-1)*[(A-mu)^2+(B-mu)^2]+(A-B)^2/(2d)+(d-1)G_s.

The elementary mass-product identity

    F(s,0)-F(A,B)=[2d/(d-1)+2/d]*A*B                         (1)

holds whenever A+B=s, including finite n. At fixed d, as n tends to infinity, d F(s,0)/b tends to C_B(d). Equation (1) is the exact loss of a two-port block when its two sides carry comparable mass.

## 2. Odd-degree long-branch tree construction

For odd d>=3 take the rooted tree of height h with four children at its root, three children at every other nonleaf, and all leaves at depth h. Its I internal nodes have degree four; its L leaves have degree one. Counting tree edges gives L=2I+2 and E=3I+1. Subdivide every edge with h new degree-two nodes. Replace every degree-four node by K_(d+1) minus two disjoint edges, with its four endpoints used as distinct ports; every degree-two node by a two-port block; and every leaf by the one-port cap in Section 3. Connect distinct designated ports according to the subdivided tree. The graph is connected, simple and d-regular: each missing internal incident edge is replaced by one exterior edge. The order is

    n=h(3I+1)(d+1)+I(3d+5)+2(d+2).

Thus the hE two-port blocks contain a fraction tending to one of all vertices.

For a subdivision block on an original edge between depths j-1 and j, the component below it consists of a full ternary subtree of height h-j with its subdivided edges, plus at most h extra subdivision blocks. Its size is at most (d+2)(h+1)(3^{h-j+1}-1)/2+(d+1)h. Since n>=(d+1)h*4*3^{h-1}, the mass below a block at depth j>=h/2 is O_d(3^{-h/2}) uniformly. The fraction of original edges at j<h/2 is O(3^{-h/2}), hence so is the fraction of subdivision blocks on them. All A,B are in [0,1]; consequently their average product tends to zero. Equation (1) proves that the average two-port block gap tends to F(1,0) with mu=1/d and s=1. The omitted hub/cap vertices are o(n), with individual gap bounded by 1. Thus the exact normalized limit is C_B(d).

Relative to the earlier odd-degree chain, the average mass product in the chain tends to 1/6; the difference in normalized coefficients is

    C_B(d)-C_N(d)=(d^2+d-1)/[3(d-1)(d+1)]>0.

## 3. Stronger odd-degree singleton-hub tree and exact finite gap

Take a rooted tree of height H with d children at the root and d-1 children at every other nonleaf. Keep every internal vertex as a **singleton**, so all its d incident edges will be bridges. Replace each leaf by K_(d+2) deleting the two edges from a designated terminal T to A1,A2, and a perfect matching of the remaining d-1 vertices C. The d-1 is even; all vertices other than T have internal degree d, T has internal degree d-1, and its incoming tree bridge restores degree d. Simplicity and connectedness follow directly.

Write B=d-1, c=d+2, and

    I=1+d*(B^(H-1)-1)/(d-2),   L=d*B^(H-1)=(d-2)I+2,
    n=I+cL=(d^2-3)I+2c.

For each singleton target all d port currents, in either network, are exactly the masses of the components on the far sides of its bridges. The root has equal currents and gap zero. At internal depth j=1,...,H-1 there are d B^(j-1) identical singleton targets; each child subtree has size

    m_j=(B^(H-j-1)-1)/(B-1)+c B^(H-j-1).

The child current is a_j=m_j/n on each of B ports; the parent current is p_j=(n-1-B*m_j)/n. Hence each gap is

    (p_j-mu)^2+B(a_j-mu)^2.                                (2)

The contribution of a leaf cap is independent of its position. Put M=(n-c)/n and S=M+1/n. The exact cap target formulas are

    G_T=d/(d-1)*(M-mu)^2,
    G_A=S^2/[d(d-1)(d+1)(1+d Lmb)],
    G_C=2 M^2/[3d(d-1)]+(d-3)M^2/[3d(d+2)(1+(d+1)Lmb)],
    Lmb=(d-1)/(d-2).

To recall their derivation: T has one distinguished bridge current M and d-1 symmetric inward currents. For A1 target, T sends S/(d-1) to each C vertex; the difference of the inward currents from A2 and C is -S/[(d-1)(1+d lambda)]. For C1 target, its non-port matched partner is eliminated by Kirchhoff. The difference of inward currents from T and each A is M/(1+(d-2)lambda), and the difference between the average of these three port currents and the remaining d-3 C port currents is M/[3(1+(d+1)lambda)]. The within-three and between-group centered cross-product weights are 2/3 and 3(d-3)/d. At d=3 the latter term vanishes without use of any nonexistent port. These are precisely the prior exact cap formulas, valid here because the cap's only exterior edge remains a bridge.

Thus the exact finite gap of this entire graph, including every target, is

    Delta_H = L*(G_T+2G_A+(d-1)G_C)
       + sum_{j=1}^{H-1} d B^(j-1)*[(p_j-mu)^2+B(a_j-mu)^2]. (3)

For fixed d and H tending to infinity, the average singleton gap tends to (d-1)/d: at depths j>=H/2 all child masses tend uniformly to zero, parent mass to one, and mu to 1/d. The fraction of singleton targets at earlier depths tends to zero. For each cap M,S tend to one, and its total contribution tends to

    A(d)=1-1/(3d)+2(d-2)/[d(d-1)(d+1)(d^2-2)]
        +(d-1)(d-3)(d-2)/[3d(d+2)(d^2+d-3)].

Here 1+d Lmb=(d^2-2)/(d-2), and 1+(d+1)Lmb=(d^2+d-3)/(d-2). Combining (3) with L/I tending to d-2 and n/I tending to d^2-3 proves C_H(d).

The strict improvement over the long-branch coefficient follows from exact expansion:

    C_H-C_B = P(d)/[(d+1)^2(d+2)(d^2-3)(d^2-2)(d^2+d-3)],
    P(d)=6d^6-15d^5-24d^4+76d^3+20d^2-95d+18.

The denominator is positive for d>=3; writing x=d-3>=0 gives

    P(x+3)=6x^6+93x^5+561x^4+1678x^3+2648x^2+2158x+750>0.

This is a genuine strict all-degree comparison (for odd degrees where the two constructions exist). In particular C_H(3)=395/504, C_B(3)=85/112, difference 25/1008. The limit C_H(d)->1 follows immediately from A(d)->1 and the leading terms in its formula.

## 4. Every-degree bridgeless shortcut necklace

The obstacle for even d is parity: no d-regular graph with even d can have a bridge. We therefore construct a connected **bridgeless** graph with the earlier odd-chain coefficient for every d>=3. For integers k>=1, ell>=1, start with k+1 hubs indexed 0,...,k. Between hub i and i+1 put a direct edge and a second path with ell new nodes. Interior hubs have degree four, endpoint hubs and path nodes degree two. Replace four-port hubs by K_(d+1) minus two disjoint edges, all degree-two nodes by two-port blocks, and connect appropriate distinct terminals along each quotient edge. Thus every block has b=d+1 vertices and

    n=b[k(ell+1)+1].

The resulting graph is simple and d-regular. Every internal block edge lies on a cycle (for d=3 the four-port block is a four-cycle and the two-port block is K4 minus an edge; for d>=4 this follows from at least one common neighbor for every edge). Each exterior edge lies on a cycle because the corresponding quotient edge is in its segment cycle and each block is connected. Hence the graph is bridgeless.

Fix a target v in bead j=1,...,ell of one long path. Let p,q denote signed currents entering its block from the left/right. These depend on target and resistance choice sigma, but p+q=s=(n-b)/n always. We show uniformly in the target, j, segment and choice sigma,

    |p-(ell-j+1)/(ell+1)| <= 12/(ell+1)+1/k.                (4)

Proof: in the scaled resistances of Section 1 every edge current has absolute value at most one. Indeed for any edge with distinct endpoint potentials choose a separating voltage threshold, and consider the high-voltage vertex set. Every boundary current is outward nonnegative; conservation bounds the total by the sum of positive source injections, at most 1. The high side cannot contain the target (a voltage minimum), but even if it did the same upper bound suffices.

Let V_L,V_R be potentials at the left/right hub ports leading onto this long path. A path between them traverses at most two internal edges in each hub (diameter at most two) and one direct shortcut edge, so |V_L-V_R|<=5 since these are non-target unit resistances. Let V_a,V_b be the potentials at the target block's left/right terminals. They are at distance two inside that block, with resistances at most Lmb<=2, so |V_a-V_b|<=4.

Write r=2/(d-1). In any non-target bead the other d-1 bulk potentials are equal, and the terminal voltage difference is r times the average of the two through-currents. Explicitly, with I_left entering and I_right exiting from left to right, its terminal equations give (d-1)(V_a-V_z)=I_left+1/n and (d-1)(V_b-V_z)=1/n-I_right. Subtract to obtain (d-1)(V_a-V_b)=I_left+I_right. Along the left part of the long path, all exterior currents differ from p by at most epsilon=ell*b/n because the intervening beads each inject b/n in total; similarly on the right, with orientation reversed, all differ from q by at most epsilon. The same bound holds for every average through-current.

Let T_L=j+(j-1)r, T_R=ell-j+1+(ell-j)r, T=T_L+T_R=(ell+1)+(ell-1)r. Sum the drops from V_L to V_a and from V_R to V_b. The errors in replacing these drops by T_L p and T_R q are at most T_L epsilon+1 and T_R epsilon+1, respectively: there is at most one target-incident exterior edge on each part, whose additional scaled resistance is at most one. The difference of the two exact drops is bounded by 5+4=9. Thus

    |T_L p-T_R q| <= 11+T epsilon.

Since p+q=s and T>0, |p-(T_R/T)s|<=11/T+epsilon. Set w=(ell-j+1)/(ell+1). Direct subtraction gives T_R/T-w=r(2w-1)/T, bounded in absolute value by 1/T. Also 1-s=b/n. With T>=ell+1 and (ell+1)b/n<=1/k we obtain (4). The right-current estimate follows identically by exchanging left/right. No sign assumption on the exterior currents is needed.

Now let k and ell tend to infinity, e.g. k=ell. Uniformly for every target in bead j and both networks, the two exterior currents tend to the pair (w,1-w) up to an error tending to zero. The terminal and bulk cross-product formulas in Section 1, applied to each target separately, thus give total gap in that bead equal to F(w,1-w) at limiting mu=1/d,s=1, with uniform o(1) error for fixed d. The number of hub vertices is o(n), and their local gaps lie in [0,1]. For j=1,...,ell, the mean w(1-w) equals (ell+2)/(6(ell+1)) and tends to 1/6, by summing j and j^2. Equation (1) proves the stated C_N(d) exactly. No bridge or odd-degree hypothesis has entered the current estimates.

## 5. Reproduction and scope

[Lean scalar core](../sims/NBBranchNecklace33.lean), blob fbc8b1fd1cfe5765d865bc8d80fb6198fb2f2715, Lean 4.36.0-rc2: all 18 named theorem/axiom reports passed, standard axioms only (propext, Classical.choice, Quot.sound). Formalized mass-product loss, exact voltage split and error combination, block drop, order identities, coefficient arithmetic including the positive shifted polynomial, and cubic/quartic values. The graph constructions, network identities and asymptotic limits are proved analytically, not claimed fully formalized.

[Exact rational checker](../sims/nb_branch_necklace33.py), blob 4e7eca59327a37d7011e6d3c3ed02c219ad53d38, with [exact output](branch-necklace-agent33-output.txt), blob 7a377f31b45c21626454603895270ce2e11a2e6d. Four subdivided bridge-tree instances, six bridgeless necklaces (including even d=4,6), and four singleton-hub graphs pass all exact target/Kirchhoff and local formula checks (large instances use the explicitly indicated sampled blocks; singleton tests and small cases check all graph targets). Two smallest necklaces are also independently checked by the direct arc-chain method. Four H=20 singleton closed-form evaluations for d=3,5,7,9 are exact and within 1/1000 of their limiting constants. The large-order formula checks caught and corrected an intermediate denominator typo before publication; final exact proof uses d^2+d-3 in A(d)'s last term. The arithmetic code and Lean blob hashes match the locally checked versions.

The three infinite-family results are new companion claims, not additional original problem counts. Original Q3's external-priority gate is independent. A remaining worthwhile problem is whether the high-degree regular extremal coefficient is 1 for odd degrees and whether even-degree regular graphs can exceed 2/3 in the same normalization.
