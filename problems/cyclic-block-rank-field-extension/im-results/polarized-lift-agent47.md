# Polynomial polarized threads and the exact obstruction to recursive thread lifting

Agent 47, 2026-12-07. Constructive all-field partial results on the remaining arbitrary-matching optimization. No verified-original-count increment; external priority and independent review pending. Dependencies: [exact minimal matching augmentation](augmented-thread-agent47.md) (ac64ef35a160938709ecccd872278251df6fc333), [common threads](common-thread-agent47.md) (9a1708697e4ce549ae481314d9ed94b4776d166e), [simultaneous saturation and path quotient](one-nonsurjective-agent47.md) (43ce4f7aad96cdb58752758c0db727a6ef6cb9a8). The standard affine-A decomposition dependency is inherited by the saturation result.

## 1. Polynomial exact decision for polarized threads of any dimension

Use the notation of minimal augmentation: A_i:E_i→F_i, B_i:E_(i+1)→F_i, T_i=E_i⊕G_i, P_i:T_i→F_i surjective, P_i restricted to E_i=A_i, t_i=p_i+q_i−rank A_i. Identify E_i with its embedded subspace of T_i. Fix r≥tau and a desired thread dimension d≤min t_i; for minimum-rank feasibility use d=max(0,sum t_i−(k−1)r). Put s_i=r−(p_i+q_(i+1)−rank B_i)≥0.

A **polarized thread** is a compatible family of injections L_i:F^d→T_i such that at every vertex either the entire image lies in E_i (inside), or its intersection with E_i is zero (exterior). The latter is equivalent to injectivity of the G_i-component map. Every one-dimensional thread is polarized; in higher dimension this is a genuine restriction.

If all vertices are inside, the common-thread theorem decides and constructs the thread by computing the signed original cycle kernel projection ranks.

Otherwise choose the set S of exterior vertices and cut each edge whose successor is in S. The remaining components are paths. For consecutive cuts a,b in cyclic order (allowing b=a+k if there is just one), the segment is a,a+1,...,b−1. Use T_a at the start, E_i at all subsequent vertices, and impose the exact equations P_i x_i=B_i x_(i+1) along the segment (P_i restricted to E_i=A_i at inside vertices). Let H_ab be its linear solution space. Define endpoint maps

    g_a(x)=G_a-component of x_a,
    rho_(b−1)(x)=P_(b−1)x_(b−1) modulo im B_(b−1).

A segment is feasible iff

    rank(pi_i restricted to H_ab)≥d for every segment vertex i,             (1)
    rank(g_a restricted to H_ab)≥d,                                       (2)
    rank(rho_(b−1) restricted to H_ab)≥max(0,d−s_(b−1)).                   (3)

Necessity follows from injections, the exterior condition and the cut local inequality. For sufficiency append the two endpoint maps as graph relations to the path. By simultaneous rank saturation choose a d-dimensional subspace whose projections are injective at all ordinary vertices and at G_a, and whose rho projection has maximum possible rank min(d,rank rho). This satisfies (1)–(3). At a cut the successor's intersection with E is zero, so compatibility there is vacuous and the only remaining condition is the local rank cost, exactly (3). Thus the segments can choose arbitrary independent identifications with the common F^d and concatenate to give a valid polarized thread. The singleton-segment case is included: the two appended maps are graphs on the same vertex.

No exponential enumeration of S is needed. Candidate cuts are the vertices with dim G_i≥d. Precompute (1)–(3) for every ordered forward segment between candidates (length 1..k). For each candidate start a, unfold the cycle as [a,a+k], form a directed acyclic graph with feasible segments as forward edges, and check reachability of a+k. The path of cuts yields S. There are O(k^2) distinct cyclic segments, and O(k^3) elementary reachability operations across starts, each segment rank computation being polynomial linear algebra. This gives an all-field polynomial algorithm exactly deciding polarized d-thread existence, constructing witnesses and, when positive, a rank-r completion at the required budget. It is an alternative simpler polynomial general decision for d=1.

### Why polarization does not solve general d

The restriction is strict, already for k=3 and ambient r=2. Let p=q=(1,2,2), A_0=[0], A_1=A_2=I_2, B_0=[0,1], B_1=I_2, B_2=[1,0]^T. All block pairs are reduced; t_i=2 and d=2. The completion exists in dimension two: choose U_0=[0,1], V_0=[1,0]^T, U_1=U_2=V_1=V_2=I_2. Yet the original signed kernel has a common inside thread of maximum dimension one, and the sole G_0 has dimension one, so no two-dimensional polarized thread is possible. Mixed inside/exterior directions are essential.

## 2. Quotient by a locally compatible thread: exact ranks

Let L_i:U=F^e→T_i be any compatible e-thread satisfying the local rank conditions at r (whether or not it extends to the required full d). Set

    K_i=L_i^{-1}(E_i), h_i=dim K_i, W_i=im L_i,
    V_i=P_i L_i:U→F_i, N_i=ker V_i, a_i=rank V_i.

Form the quotient spaces and induced maps

    Tbar_i=T_i/W_i, Ebar_i=(E_i+W_i)/W_i,
    Fbar_i=F_i/P_i W_i,
    Pbar_i:Tbar_i→Fbar_i, Abar_i=Pbar_i restricted to Ebar_i,
    Bbar_i:Ebar_(i+1)→Fbar_i induced by B_i.

The latter is well-defined by old-thread compatibility on K_(i+1). The quotient remains a minimal augmentation, with tbar_i=t_i−e. Indeed pbar_i=p_i−a_i, qbar_i=q_i−h_i and

    rank Abar_i=rank A_i−a_i+e−h_i,

since P_i induces an isomorphism T_i/E_i→F_i/im A_i and the image of W_i in that quotient has dimension e−h_i. Hence pbar_i+qbar_i−rank Abar_i=t_i−e. The local offdiagonal cost in the quotient is

    pbar_i+qbar_(i+1)−rank Bbar_i
        =p_i+q_(i+1)−h_(i+1)−rank[B_i,P_i W_i].

Thus the old thread's local conditions are exactly the quotient local bounds at r−e, including the diagonal ones. The quotient's required thread budget is max(0,d−e) when the original d is positive and e≤d.

This does **not** make arbitrary quotient recursion sound. For example all diagonal blocks identity of order two, all offdiagonal identity except one nontrivial unipotent Jordan block of order two. Its fixed space is a line, and quotienting by this line makes every offdiagonal identity, producing a quotient fixed direction which cannot lift to a second independent fixed direction in the original. Thus even a locally feasible e-thread and a feasible quotient thread need not combine.

## 3. Exact linear obstruction to lifting a chosen quotient thread

Given the old compatible e-thread above, let Xbar_i:V=F^f→Tbar_i be a compatible f-thread of the quotient at r−e. Put

    H_i=Xbar_i^{-1}(Ebar_i), H*=intersection_i H_i, N*=sum_i N_i.

Choose arbitrary linear lifts X_i:V→T_i of Xbar_i. For x∈H_i choose a linear E_i representative Y_i(x) of Xbar_i(x), and define C_i:H_i→U uniquely by

    X_i x−Y_i x=L_i C_i x.

For edge i define a map D_i:H_(i+1)→U, choosing any linear solution to

    V_i D_i x=B_i Y_(i+1)x−P_i X_i x+V_i C_(i+1)x.                        (4)

Such solutions exist because quotient compatibility puts the first two terms in P_i W_i. Different choices differ by maps into N_i. All quantities are computable by elimination.

**Lifting theorem.** A compatible (e+f)-thread containing the old thread and inducing the chosen quotient thread exists iff

    sum_i D_i x belongs to N* for every x∈H*.                              (5)

When (5) holds the full local rank costs at r hold automatically, and a lift can be constructed by a linear system. The obstruction is independent of all choices of X_i,Y_i,D_i (as also follows from equivalence with intrinsic lift existence).

### Proof of compatibility equivalence

Every lift with fixed old and quotient parametrizations has the form

    Ztilde_i(u,x)=L_i u+X_i x+L_i Z_i x,

where Z_i:V→U are arbitrary linear maps. It is injective by the quotient and old injections. On edge i, an input (u,x) lies in the successor's inside subspace exactly when x∈H_(i+1) and u+C_(i+1)x+Z_(i+1)x∈K_(i+1). Choose u=−C_(i+1)x−Z_(i+1)x; adding an element of K_(i+1) does not change the required equality by old compatibility. The successor is then Y_(i+1)x and the predecessor's P-image is P_i X_i x+V_i(Z_i−Z_(i+1)−C_(i+1))x. Compatibility is precisely

    (Z_i−Z_(i+1)−D_i)(H_(i+1))⊂N_i.                                     (6)

Extend each D_i arbitrarily to V. Write S_i={D:V→U : D(H_(i+1))⊂N_i}. There are cyclic differences satisfying (6) iff the negative of sum_i D_i belongs to sum_i S_i, since differences around a cycle sum to zero and any tuple of differences summing to zero integrates to Z_i.

The elementary identity

    sum_i S_i = {D:V→U : D(H*)⊂N*}                                      (7)

holds over every field. Indeed S_i is the sum of Hom(V,N_i) and the maps vanishing on H_(i+1): extend its restriction to H_(i+1) into N_i, and subtract. The sum of the first families is Hom(V,N*), by choosing a linear splitting of the sum map from the direct sum of N_i. The sum of the second families is the maps vanishing on H*: in any basis of U their coordinate functionals are sums of annihilators of H_(i+1), whose sum equals the annihilator of the intersection. Combining gives (7), also directly by extending a map H*→N* and subtracting it. Therefore (6) is solvable iff (5). This proves the claimed exact obstruction and polynomial construction.

### Full local rank costs

The full image Wtilde_i of any such lift is the inverse image of im Xbar_i in T_i, independent of Z_i. Its intersection dimension with E_i is h_i+dim H_i (use the quotient map restricted to E_i); the rank of [B_i,P_i Wtilde_i] is a_i+rank[Bbar_i,Pbar_i im Xbar_i]. Substituting these into the local inequality of the exact augmentation theorem at r yields exactly the quotient local inequality at r−e, because pbar_i=p_i−a_i, qbar_(i+1)=q_(i+1)−h_(i+1). Thus no extra rank cost arises from lifting once compatibility is solved. QED.

In particular **every** chosen compatible quotient thread lifts if either H*=0 (no direction is inside at every quotient vertex) or N*=U (the old row-kernel subspaces span the old thread). These are sufficient conditions for safe extension of a given old thread; they do not justify selecting arbitrary old threads as a complete general algorithm. The obstruction (5) makes the remaining general optimization precise: select compatible threads in the quotient that annihilate this finite-dimensional residual on their all-inside intersection.

## 4. Diagnostics and limitations

[polarized_thread47.py](../sims/polarized_thread47.py) compares (5)/(7) with direct linear cyclic-difference systems on arbitrary subspaces over F2 (16,000 cases), and the polarized-segment algorithm with literal enumeration of polarized injection matrices (4,200 small random cycles with d=1,2). All passed, including the explicit mixed-required counterexample. These tests are supplemental. The exact general thread optimization for multiple defective matching blocks remains open; the present results provide an exact tractable subregime and a necessary-and-sufficient lift obstruction rather than an unrestricted solution. Independent mathematical review and external priority remain open.
