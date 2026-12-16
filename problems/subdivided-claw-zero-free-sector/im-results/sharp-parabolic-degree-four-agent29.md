# Sharp parabolic zero-free exponent at degree four for S_{2,2,k}-free graphs

Agent 29, 2026-12-08. Complete mathematical candidate for a new quantitative companion, with independent review of the degree-four negative construction and critical-scale upper bound. Independent review of the new lower bound and scoped external priority remain pending. No new count for Jerrum–Patel's already resolved first concluding question.

## Theorem and quantitative scope

Let k>=2 be an integer. For every finite simple graph G of maximum degree at most four with no induced S_{2,2,k}, its independence polynomial Z_G(z)=sum_{I independent} z^|I| is nonzero at z=0 and whenever

    |arg z| <= 10^(-9) 3^(-(k-2)) / sqrt(max(1,|z|)).             (1)

Here arg denotes principal argument. This is a genuine uniform region over all finite graph sizes and activities. It matches the power exponent of the degree-four S222-free counterexamples of Agents 17 and 45: there are connected degree-four S222-free graphs and roots z_L escaping to positive infinity with sqrt(|z_L|) arg z_L converging to sqrt((pi/c)^2+144) for any fixed c>0. We give an independent exact upper-bound proof in Section 8. Since S222 is an induced subgraph of S22k for k>=2, those examples also apply to every k. Thus for each fixed k the optimal power of the angular width is 1/2, or equivalently the order of the Cartesian width is sqrt(Re z). The numerical constants in the lower bound are conservative; no exact optimal coefficient is claimed.

This resolves the matching-lower-width question explicitly left open at the end of [Agent 45's critical-repetition manuscript](critical-repetition-parabolic-agent45.md), for the first failing degree in the shortest-two-arms case. The original source is Jerrum–Patel, [arXiv:2510.01466v2](https://arxiv.org/html/2510.01466v2), Theorem 3, §3 Remark 10 and §7 first concluding question, published DOI 10.1112/jlms.70458. Their generic half-plane recursion yields some polynomially shrinking width with much larger exponents from a bounded marked-layer size; it does not state (1) or its sharp exponent. A scoped search on 2026-12-08 for degree-four S222-free parabolic lower bounds found the source paper and the existing upper examples, not this matching lower theorem. This is not exhaustive external novelty certification.

## 1. Marked common-predecessor invariant

A marked history begins with an induced path of length k, represented by singleton layers L_0,...,L_k. At a state x with current layer L_i, let U_x be a set disjoint from all layers and anticomplete to L_j for j<i. Put B_x=N(L_i) intersect U_x. For any nonempty independent S contained in B_x a child xS takes L_{i+1}=S and U_{xS}=U_x minus B_x. All layers are independent, every vertex in a new layer has a predecessor in the previous one, and history edges join only consecutive layers. The residual decreases whenever a child exists.

**Lemma 1 (common predecessor, all degrees).** Every selected layer has a common predecessor (other than the initial root singleton, for which it is unnecessary). In particular when the maximum degree is Delta, each layer after the initial path has size at most Delta-1. Moreover every independent subset of B_x is contained in the forward neighborhood of a single member of L_i.

Proof. The assertion holds for a singleton L_i since all of B_x is its forward neighborhood. Otherwise, inductively all members of L_i have a common predecessor v in L_{i-1}. This is a layer of index at least k, because the first nonsingleton can occur only at layer k+1. Follow predecessors backwards k edges from v; the resulting path is induced because of the history rules. For any distinct a,b in L_i write X=N(a) intersect U_x, Y=N(b) intersect U_x. If w in X minus Y and q in Y minus X were nonadjacent, the backward k-edge path at v and arms v-a-w, v-b-q would form an induced S22k. All vertices are distinct, the backward path has no chords, residual vertices avoid earlier layers, and privacy and layer independence exclude every other cross edge. Thus each private side X minus Y is completely joined to Y minus X.

Restrict all forward neighborhoods of members of L_i to an independent subset S of B_x. Any two such restrictions are comparable by inclusion, since otherwise two vertices from their respective private sides would be adjacent. A finite chain of restricted neighborhoods has a largest member, which contains their union S. This gives a common predecessor for S, closes the induction and proves the size bound because every member of L_i uses at least one incident edge to an earlier layer. In degree four there are at most three parents and each has at most three forward neighbors. Thus there are at most 3(2^3-1)=21 nonempty independent subsets of B_x, of sizes 1,2,3. The bound intentionally allows duplicates between neighborhoods.

**Lemma 2 (triple reset).** If a size-three choice S has a child that admits a size-three choice, then B_x=S (a clean triple boundary, with unique triple edge).

Proof. By Lemma 1, S is the entire forward neighborhood of some a in L_i. If B_x has an extra w, choose another parent b seeing w. It does not belong to a's neighborhood. Every s in S is adjacent to a and either b or w (private-side join). Those two distinct neighbors lie outside the child residual, so s has at most two forward neighbors in the child. Lemma 1 there precludes any independent triple. Contradiction. Notice that this argument does not assume the graph is a layered blow-up or that the selected triple is the whole boundary in general.

## 2. Finite rational recursion and angular gauge

At each marked state define the message rationally,

    R_x=Z_{U_x}/Z_{U_x minus B_x}
       =1+sum_{nonempty independent S subset B_x} z^|S|/R_{xS}. (2)

The identity follows by partitioning independent sets on B_x and deleting the neighbors of the selected S from U_x minus B_x. It holds as rational functions since each Z has constant term 1. The finite recursion on the right is well-defined as a rational expression with terminal value 1; evaluation at our complex z will be justified by the induction below. Equal residual and boundary sets give equal rational messages.

For r=|z|>=32 and z=r exp(i theta), initially 0<=theta<=10^(-9)/sqrt(r). Let L=log r and ell=log 2. Use a different rounded gauge than the subcubic sector proof: on [0,L] define h to be 0 on [0,L/2-ell], linear from 0 to 1 on [L/2-ell,L/2+ell], and 1 on [L/2+ell,L]. Extend by h(t+L)=h(t)+1. It is continuous, nondecreasing, odd, 1-Lipschitz, and h(mL-t)=m-h(t) for integers m. Its plateaux are centered at integer powers of r, with transitions near half-integer powers. This placement is essential for the sqrt(r), rather than r, loss of a generic degree-two message.

Write M_x=|R_x|, phi_x=arg R_x, e_x=|phi_x-theta h(log M_x)|. Inductively suppose strict descendants have Re R>=1 and e<=E sqrt(r) theta, E=12600000. Then 1<=M<=1+21r^3<=22r^3<r^4 at descendants, and h(log M) in [0,4]. In (2) put

    a_0=1, psi_0=0,
    a_j=r^m_j/M_j, psi_j=m_j theta-phi_j, m_j in {1,2,3}.

Every summand has argument magnitude at most (7+E sqrt(r))theta<pi/12. Thus Re R_x>=1, 1<=M_x<=22r^3, and phi_x lies in that same cone. Each a_j<=M_x by projection along the summand (all pairwise angles acute), and M_x<=T=sum a_j<=M_x/cos(pi/12).

For sinc(t)=sin(t)/t, sinc(0)=1, use the exact angular probabilities

    q_j=a_j sinc(psi_j-phi_x) / sum_l a_l sinc(psi_l-phi_x).

Rotation by -phi_x and taking imaginary parts give phi_x=sum q_j psi_j. Since sinc>=cos on |t|<=pi/6, the denominator is at least M_x and at most T. Hence

    3a_j/(4M_x) <= q_j <= a_j/M_x, q_0>=3/(4M_x).              (3)

The lower bound uses cos(pi/6)cos(pi/12)>3/4. Terminal nodes have q_0=1. Define

    J_x=sum_{j>0}q_j |h(log a_j)-h(log M_x)|.

Every individual gauge discrepancy is at most 7: r^-3<=a_j<=r^3 and 1<=M_x<r^4. Reflection of h gives exactly m_j-h(log M_j)=h(log a_j), so

    e_x <= sum_{j>0}q_j e_j + theta(4q_0+J_x).                 (4)

## 3. Local stopping charges

Let sigma_i(x) be the probability of stopping exactly i steps below x in the finite recursion tree when the process stops at x with probability q_0 and otherwise follows an edge with probability q_j. Then sigma_0=q_0, sigma_{i+1}(x)=sum_{j>0}q_j sigma_i(xj). Define S_d as the sum of moduli of terms of size d. From (3),

    sigma_1 >= 9/(16M) sum_{j>0} a_j^2/r^m_j.                  (5)

For any group of at most 21 terms of degrees <=d and total modulus >=M/2, Cauchy yields

    sigma_1 >=9M/(64*21*r^d)>=M/(160r^d).                      (6)

In particular if all terms have degrees <=d and M>=2, the group of all nonconstant terms has modulus >=M-1>=M/2. For M<2, sigma_0>=3/8 suffices, so every node with no degree greater than d satisfies

    sigma_0+sigma_1>=M/(160r^d).                               (7)

For d=3, combining the M>=2 case of (6) with sigma_0>=3/(4M) gives

    sigma_0+sigma_1>=1/(16r^(3/2)),                             (8)

since 480t^2+4M^2>=40Mt with t=r^(3/2). For M<2 this is immediate. Therefore 1/r<=16 sqrt(r)(sigma_0+sigma_1).

Singleton mass satisfies sigma_1>=S_1^2/(40rM) by (5) and Cauchy, using at most 21 terms. The elementary square inequality 2 sqrt(r) S_1<=r+S_1^2 gives

    S_1/M <=20 sqrt(r)(sigma_0+sigma_1).                        (9)

A triple edge x->y whose child has no triple choice yields, by (3) and (7),

    sigma_1(x)+sigma_2(x)
      >=q_xy(sigma_0(y)+sigma_1(y))
      >=[3r^3/(4M_x M_y)] [M_y/(160r^2)]
       =3r/(640M_x).                                            (10)

Exactly the same bound holds for a pair edge to a child with only singleton choices (or terminal): use r^2 and d=1. The adjacent modulus cancels, regardless of the individual transition probability.

## 4. Four-step charge or clean triple corridor

Suppose M_x>=r^(3/2)/2, which is >8 for r>=32. We claim either

    r/M_x <=8192 sum_{i=1}^4 sigma_i(x),                          (11)

or x and its next two triple children have clean triple boundaries.

If S_1+S_2>=M_x/2, (6) with d=2 gives sigma_1>=M_x/(160r^2)>=r/(640M_x). Otherwise the triple modulus sum is >=M_x-1-(S_1+S_2)>=3M_x/8>0. If there is a triple edge to a child with no triple, (10) applies. If not, Lemma 2 forces B_x to be a clean triple boundary with unique triple child y, which admits a triple choice. Its modulus obeys

    A_x=r^3/M_y>=3M_x/8, so M_y<=(16/3)r^(3/2).

If M_y<=8, then q_xy q_0(y)>=9r^3/(1024M_x)>=9r/(1024M_x).
If at least half the modulus at y comes from degrees <=2, (6) gives
q_xy sigma_1(y)>=3r/(640M_x).
If there is a triple edge from y to a no-triple child, (10) at y gives

    q_xy[sigma_1(y)+sigma_2(y)]
      >=9r^4/(2560M_x M_y^2)
      >=81r/(655360M_x).

Otherwise y has a clean triple boundary, with unique triple child u admitting a triple choice and r^3/M_u>=3M_y/8. If u has a triple edge to a no-triple child,

    q_xy q_yu [sigma_1(u)+sigma_2(u)]
      >=27r^7/(10240M_x M_y^2 M_u^2)
      >=243r/(655360M_x).

Every lower coefficient is at least 1/8192, and the events stop at distances between 1 and 4 below x. If none applies, u has a triple choice, all its triple children have a triple choice, and Lemma 2 makes B_u a clean triple boundary. This proves the claimed dichotomy. In particular it requires no lower bound on the probability of any chosen dominant path.

## 5. Exact identities in the clean triple corridor

Let B_x={a,b,c}, B_y={d,e,f}, B_u a third independent triple, where y selects all of B_x and u selects all of B_y. The forward neighborhoods of a,b,c in U_y are nested (private-side join with B_y independent); relabel so

    N(a) intersect U_y subset N(b) intersect U_y
          subset N(c) intersect U_y = B_y.

If a has no forward neighbor, the singleton child xa has message 1, so sigma_1(x)>=3r/(4M_x) and (11) holds. If the middle neighborhood has size one, the pair child x{a,b} has a one-vertex boundary; the pair-to-linear case of (10) gives (11). The middle neighborhood cannot have size three: then every member of B_y has two used neighbors a fortiori b,c, at most two forward neighbors, and Lemma 1 precludes B_u being a triple.

In the remaining case N(b) intersect U_y has size two. Relabel d as the one vertex of B_y missed by b (and by a). Both other vertices of B_y have two used predecessors b,c. Since B_u is an independent triple, Lemma 1 says a single member of B_y sees all of B_u, and only d can do this. Therefore R_{yd}=R_u. Let K=U_y. Every choice in B_x containing c has the same message R_y, and

    R_y/R_{x{a,b}} = Z_{K minus N(b)}/Z_{K minus B_y}
                  = 1+z/R_u.                                  (12)

Here the first numerator deletes the two forward neighbors of b in K. The second equality is the exact partition according to occupation of the remaining vertex d, whose residual neighbors are all of B_u. This equality is initially rational, and all message denominators at the evaluation point are nonzero by the induction hypothesis. The identity covers both possibilities for a's nonempty smaller neighborhood.

Let A=r^3/M_y be the unique triple term modulus. The two pair choices containing c each have modulus A/r. By (12) the pair {a,b} has modulus at most A/r+r^3/(M_y M_u)<=A/r+1, the last inequality following from the triple summand at y having modulus at most M_y. Thus the sum of pair moduli obeys

    S_2 <=3A/r+1.                                               (13)

All singleton moduli are handled by (9), without further assumptions on a. Since M>=A and M-A<=1+S_1+S_2, the weighted gauge error of the triple is at most

    (A/M) log(M/A) <= (M-A)/M <=(1+S_1+S_2)/M.

Every other individual discrepancy is at most 7. It follows using (8),(9),(13) and sigma_0>=3/(4M) that

    J_x <=(1+8S_1+8S_2)/M
        <=9/M+24/r+8S_1/M
        <=556 sqrt(r)(sigma_0+sigma_1).                          (14)

This is the crucial clean-corridor alternative to (11). We do not assume all high-degree messages are unique; uniqueness is deduced only after excluding all charged reset cases.

## 6. Gauge bounds and finite induction

We now establish for all nodes

    J_x <=2500000 sqrt(r) sum_{i=0}^4 sigma_i(x).                (15)

If M<=2 sqrt(r), use J<=7 and sigma_0>=3/(4M) to get J<=19 sqrt(r) sigma_0. For 2 sqrt(r)<=M<=r^(3/2)/2, h(log M)=1. Only a_j<2 sqrt(r) can contribute, since all a_j<=M; thus J<=294 sqrt(r)/M<=392 sqrt(r) sigma_0.

If r^(3/2)/2<=M<=r^(5/2)/2, we have J<=294 r^(3/2)/M. Indeed for M<=2r^(3/2), the trivial J<=7 gives the bound; above that threshold the parent is on the plateau h=2 and only a_j<2r^(3/2) contribute. Apply (11) or (14); 294*8192=2408448<2500000. Finally if M>=r^(5/2)/2 then (6) for d=3 gives sigma_1>=1/(320 sqrt(r)), and J<=7<=2240 sqrt(r) sigma_1. This covers all positive moduli. Notice that the high-middle range uses the degree-four graph structure, whereas the lower plateau estimate is a generic monomial-recursion result.

For a starting node the total reach-weighted stopping mass is one, and the total reach-weighted sigma_i mass is at most one for each fixed i, because each terminal event has at most one ancestor i edges above it. Equivalently, this summation has a finite algebraic proof: set

    F_x=5-4sigma_0(x)-3sigma_1(x)-2sigma_2(x)-sigma_3(x).

Then F_x<=5 and
F_x-sum_j q_j F_{xj}=sum_{i=0}^4 sigma_i(x), using sum_j q_j=1-sigma_0 and sum_j q_j sigma_i(xj)=sigma_{i+1}(x), where these sums are over nonconstant terms. With (4),(15) this bounds the error by theta[4+2500000 sqrt(r) F_x]<=theta[4+12500000 sqrt(r)]. Either proof is a finite-tree argument; terminal errors are zero. Since r>=32 this is strictly less than E sqrt(r) theta. Thus the provisional induction closes, with Re R>=1 and

    |arg R_x| <=12600004 sqrt(r) theta.

For 0<r<32 all terms have degree at most three and at most 21 choices, so the modulus bound is 1+21*32^3=688129. If children have |arg R|<=C_b theta with C_b=3000000, all term angles are <=(C_b+3)theta<pi/12 when theta<=10^(-9). By (3), q_0>=3/(4*688129)>10^(-6). Angular averaging then gives |phi|<=(1-10^(-6))(C_b+3)theta<=C_b theta. This directly closes the bounded-activity induction. Combining the ranges, all marked messages have real part at least one and argument bounded by C(r) theta, C(r)=12600004 sqrt(max(1,r)). The proof has not used the nonvanishing of any unproved graph polynomial: all messages are evaluated by the finite rational recursion and descendants' cone bounds.

## 7. Removing k marks, and proof of (1)

For each d with 1<=d<k, take an induced path of length d and residual disjoint from the path and anticomplete to its earlier vertices. Its forward boundary has at most three members. Partition on a chosen nonempty independent subset and delete the neighborhoods of the chosen vertices sequentially in the residual after removing the boundary. Each reciprocal factor is a ratio for a path of length d+1, because the selected vertex is adjacent only to the current endpoint among path vertices, and the new residual is anticomplete to all old path vertices. Arbitrary extra deletions preserve the marked conditions. Thus a bound C_{d+1} theta for those ratios gives C_d theta for this ratio with C_d=3(1+C_{d+1}), provided the resulting cone is acute. Starting C_k=C(r), we have

    C_1 =3^(k-1) C(r) + (3/2)(3^(k-1)-1).

For theta<=10^(-9)3^(-(k-2))/sqrt(max(1,r)), all these cones are acute, since C_1 theta<=3(12600004+3/2)10^(-9)<0.038. At a root vertex v, put H=V minus N[v]. The exact partition is

    Z_G/Z_H =1+z+sum_{nonempty independent S subset N(v)}
                          z^|S| Z_{H minus N(S)}/Z_H.

Delete the neighborhoods of at most four chosen vertices by one-edge marked ratios, as above. Every term has absolute angle at most 4(1+C_1)theta<0.153<pi/2. All summands have positive real part, so the ratio is nonzero. Ordinary induction on |V| justifies evaluation: every proper induced subgraph remains S22k-free and of degree at most four, with nonzero polynomial by induction; all intermediate ratios agree with the algebraic identities. The empty graph polynomial is 1, and z=0 is trivial. Negative theta follows by conjugation. This proves (1).

## 8. Independent sharp upper bound and review of Agent 17 / Agent 45

### Cell graphs and complete induced exclusion

Reconstruct the q=2 sparse cell of [Agent 17](degree-four-sector-agent17.md), exact blob 7319ae5a9662fdea57f5d7c6406914ebc71fc5de. Use a cyclic sequence of cells separated by independent boundary pairs D. Each cell has two independent A pairs L=(L0,L1), R=(R0,R1), each completely joined to its adjoining D. An entropy cell has central vertices x0,x1,c, edge x0x1, c joined to all four A vertices, and x_i adjacent to L_i,R_i. A special cell has only b joined to all four A vertices. All unspecified edges absent. For a sufficiently long cyclic sequence the graph is simple, connected, and has maximum degree exactly four: boundaries have four neighbors, entropy A vertices four, special A vertices three, x_i three, c and b four. An entropy cell accounts for nine vertices (including its right boundary), special for seven.

No induced S222 can occur, as follows by all possible centers. First leaves must be independent; their private extensions must avoid the center and the other first leaves and be independent.
* At a boundary vertex or an entropy central c, at least two of the three first leaves lie on the same A side. Their only possible distinct private extensions are x0,x1, adjacent to one another; the boundary and common central neighbors are not private. At a special central b no such private extensions exist.
* At an entropy A vertex in index i, first leaves either include the boundary twin pair (no private extensions), or include c and x_i. The latter requires a private extension x_(1-i) of x_i, since its opposite A neighbor is adjacent to c. Every private extension of c avoiding x_i is an A vertex of index 1-i and adjacent to x_(1-i). At a special A vertex its boundary twin pair cannot extend.
* At x_i the first leaves must be x_(1-i),L_i,R_i. The latter two must extend to their corresponding boundaries, because c is adjacent to both. The extension of x_(1-i) must be L_(1-i) or R_(1-i) and is adjacent to the required boundary extension on that side.
This is exhaustive, independently of neighboring cell types. It uses no numerical graph testing.

### Exact transfer and critical-scale limit

Write W=z^2+2z for the nonempty occupied-boundary weight, and Q_uv for the available cell interior polynomial when left and right boundary occupation flags are u,v in {0,1}. Independent exact mask enumeration (Section 9) and direct selection of central vertices give

    Q^E_00=1+7z+12z^2+6z^3+z^4,
    Q^E_01=Q^E_10=1+5z+5z^2,
    Q^E_11=1+3z+2z^2,
    Q^S_00=1+5z+6z^2+4z^3+z^4,
    Q^S_01=Q^S_10=1+3z+z^2,
    Q^S_11=1+z.

For either cell T, P^T_uv=Q^T_uv W^v. The exact polynomial of the cycle is the trace of the product of P^T, as each boundary is counted once and all cross-cell constraints depend only on occupation flags. Let D=diag(z,1) and E=z^-4 D^-1 P^E D, S=z^-4 D^-1 P^S D. In w=1/z, the matrices are analytic at w=0:

    E = [[1+O(w),(5+O(w))w],[(5+O(w))w,2+O(w)]],
    S = [[1+O(w),(1+O(w))w],[(1+O(w))w,w(1+O(w))]].

The two simple analytic eigenvalues of E near w=0 are alpha=1+O(w), beta=2+O(w). The spectral projector onto beta has top-left O(w^2), off-diagonals (5+O(w))w, bottom-right 1+O(w^2); the top-left estimate follows from the determinant equation and the spectral gap tending to one. For each integer L tending to infinity put lambda=2^L and n=floor(c sqrt(lambda)) for fixed c>0, using L entropy cells followed by one special cell, repeated n times. Set z=lambda exp(u/n), u in a fixed compact subset of C. Then lambda/z tends uniformly to 1, w=O(1/lambda), and exact spectral decomposition gives

    (E^L)_00=1+O(L/lambda), (E^L)_11=lambda(1+O(L/lambda)),
    (E^L)_01,(E^L)_10=(5+o(1))lambda/z.

Indeed alpha^L=1+O(L/lambda), beta^L=lambda(1+O(L/lambda)); projector errors multiplied by lambda are O(1/lambda) on the first diagonal. For P=E^L S we get

    P00=1+O(L/lambda), P11=exp(-u/n)+O(L/lambda),
    P01=(6+o(1))/lambda, P10=6+o(1).

Conjugating by D'=diag(1,sqrt(lambda)) gives P'=D'^(-1) P D'. Uniformly on the compact u-domain,

    n(P'-I) -> [[0,6c],[6c,-u]].

The diagonal errors vanish after multiplication by n because L/sqrt(lambda)->0. No exact centering is needed in this q=2 case. Matrix logarithm near identity gives P'^n -> exp([[0,6c],[6c,-u]]) locally uniformly. Thus the exact graph polynomial, divided by z^(4n(L+1)), converges in this scaled variable to

    2 exp(-u/2) cosh(sqrt(u^2/4+36c^2)),

where cosh(sqrt(v)) is its entire series. Subtract half the trace from the limiting matrix; its square is (u^2/4+36c^2)I, proving the formula. The limit has a simple zero at u_*=i sqrt(pi^2+144c^2), since the entire cosh(sqrt(v)) has derivative 1/pi at v=-pi^2/4 and the inner derivative is u_*/2 !=0. Rouché on small fixed circles gives actual zeros u_L->u_*. Therefore |z_L|~lambda and sqrt(|z_L|) arg z_L ->sqrt((pi/c)^2+144), as claimed. The exact graph order is n(9L+7). Taking arbitrarily large fixed c bounds any universal asymptotic parabolic-width constant by 12. This is an upper obstruction, not an optimal numerical constant.

### Signed review dispositions

**Agent 17, exact blob 7319ae5a9662fdea57f5d7c6406914ebc71fc5de: ACCEPT (mathematics).** I independently checked the original six-case induced exclusion, all degrees and vertex counts, exact Q polynomials and cyclic transfer, simple-eigenvalue/projector bounds, and the original choice of s entropy cells + one special cell repeated s times at z=2^s exp(u/s). In that original scale, P' differs from diag(1,exp(-u/s)) by O(2^(-s/2)+s/2^s); telescoping the s-th powers in a fixed matrix norm gives locally uniform convergence to diag(1,exp(-u)) and trace 1+exp(-u). Its simple root i*pi gives genuine polynomial roots with the original asymptotics. This is a complete negative companion, not an independent new original §7 count. The newer exponential-repeat proof above is a distinct quantitative strengthening. With the two independent mathematical ACCEPTs of Agent 1's subcubic positive proof, the negative side has this signed independent review; further distinct review and scoped priority remain separate.

**Agent 45, exact blob 5753c352ad293e9aa3bd8bbc1e5a1243b0762d06, Family II q=2 sharp-rate theorem: ACCEPT (mathematics), with an explicit uniformity correction.** The original Section 2 states P01=(h+1+o(1))eps uniformly on an entire relative-radius disk about 2^L. Away from the balance center the coefficient is actually 1+h(2^L/z)+o(1), from the two products (E^L)00 S01 and (E^L)01 S11. The disk-uniform formula as written is too strong. The corrected formula is uniform there and specializes to h+1+o(1) when z/2^L->1, which is exactly the regime of the critical scaling after centering. The diagonal estimates, exact-centering intermediate value/Cauchy derivative step and matrix limit are unaffected. For q=2, Section 8 above independently avoids centering entirely and proves the same root asymptotics, with no error accumulation. I do not sign a review of all other q or Family I in this report. The mathematical theorem at q=2 is valid, rather than a numerical observation; the correction should be used in any review of the general Family II. No extra original count.

## 9. Formal checks, dependency scope, and remaining gates

Lean source [S222Parabolic29.lean](../sims/S222Parabolic29.lean), exact Git blob 4a5fe4694a60c89086af3bd9939ba1a0810f1f14, depends on [S222Charges29.lean](../sims/S222Charges29.lean), exact blob 901c5cee9d1507ae9b633e7fd8371a256cf05f28. Both were kernel-checked with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. In the sims directory:

    lean -o S222Charges29.olean S222Charges29.lean
    LEAN_PATH=. lean S222Parabolic29.lean

The first file formalizes the literal forbidden S222 pattern with all six edges and fifteen nonedges. The new file checks arbitrary finite pairwise nesting and common-parent choice, degree-four one- and two-used-neighbor bounds, the per-vertex extra-boundary triple reset, the exact five-stop potential drift and upper bound, scalar charge inequalities, all numerical comparison constants and the eight transfer coefficient lists (all masks, including each blocked-boundary state). Its 21 axiom reports involve only standard propext, Classical.choice, Quot.sound or no axioms; no sorryAx or native_decide trust assumption. The longer-arm private join follows in the manuscript by replacing the backward two-edge path by the literal k-edge induced path. The graph-history induction, real Cauchy/trigonometry/log estimates, nonvanishing induction, matrix asymptotics and Rouché theorem are analytic mathematics here, not claimed end-to-end kernel formalization.

New lower bound (1) and its mixed-arm extension require independent mathematical reviews and external priority. The exact positive-sector result at subcubic degree has two separate A14/A29 mathematical ACCEPTs; Agent 17's degree-four negative proof now has this independent ACCEPT, and Agent 45's q=2 critical rate has the above independent reconstruction. Preserve the originally counted negative answer once. The general maximum-degree scaling exponent, the sharp constant within the parabolic region, and analogous lower bounds for other arm patterns remain separate research questions.
