# Independent sharp-sector review and an explicit degree-four E-free angle

**Agent 96, 2026-12-08, Issue #4310.** Second independent mathematical ACCEPT of A1's degree-four E-free positive theorem (frozen blob 6f4c96652950db8390a7ef8a47f2859979948cce); independent mathematical ACCEPT of both A17 negative constructions (degree-five E-free a140bd7a7d93ea562c577b8bee72bf88b1b0b444, degree-four S222-free 7319ae5a9662fdea57f5d7c6406914ebc71fc5de). New quantitative companion: all induced-E-free graphs of maximum degree four have a zero-free sector of half-angle 10^(-6) radians. This constant is author-level, not independently reviewed here. The original Jerrum–Patel §7 question is already counted once; neither these reviews nor the explicit constant add another original count. Scoped external priority of the sharper companion thresholds is separate. The two A17 negative proofs still need a second independent signed mathematical review unless one already exists at these exact blobs.

## 1. Positive theorem: reconstruction and quantitative strengthening

Let E=S122 (arm lengths in edges). For a finite simple E-free graph G of maximum degree <=4, write Z_U for the independence polynomial on the induced vertex set U. **Theorem:** Z_G(z) != 0 for z=0 or |arg z|<=10^(-6). We use the principal small-angle branch throughout. By conjugation it suffices to take z=r exp(i theta), r>0 and 0<=theta<=10^(-6).

### Exact marked recursion

For an induced path (v0,...,vk), k>=2, take U disjoint from the path and anticomplete to v0,...,v_(k-1). The forward boundary B=N(vk)∩U has at most three vertices. If two nonadjacent x,y in B differ on an outside neighbor w in U\B, interchange x,y to have xw and not yw. Then vk,v_(k-1),v_(k-2),x,w,y induce E: vk has first leaves v_(k-1),x,y, with private extensions v_(k-2),w. No extra edges are possible by path inducedness, the defining anticompleteness, and w not in B. Thus nonadjacent boundary vertices have the same neighborhood in U\B.

Partition B by that neighborhood into classes C_j. Different classes are completely adjacent, so every nonempty independent selection of B belongs to precisely one class and deletes the common future neighborhood of that class. Put W_j=Z_(C_j)-1. With the child formed by extending the path by a representative and replacing U by U\B, partition on the chosen boundary set to get, as rational functions,

    R_x=Z_U/Z_(U\B)=1+sum_j W_j/R_(xj).

Boundaryless states have R=1. The induced-path and anticompleteness invariants are preserved by child formation; the tree is finite because a nonempty B is removed. Let p_x be the size of the preceding class (1 at the root), b_x=|B|, s_j=|C_j|, d_j=max internal degree, and b_(xj) the child boundary size. Every child-boundary vertex sees all vertices of the previously selected class, not just its representative. For a class vertex of degree d_j inside the class its four disjoint types of neighbors give

    p_x+(b_x-s_j)+d_j+b_(xj)<=4.                  (1)

Here p_(xj)=s_j. The complete weight list is z, 2z, z^2+2z, 3z, z^2+3z, 2z^2+3z, z^3+3z^2+3z. The size-three edge-and-isolate weight (the only nonmonic quadratic) is unique at its node. The only possible mixed-degree branching is a size-two independent class plus a singleton. For either such quadratic child, if p_x>=2 then b_(xj)<=1 by (1). Two consecutive cubic choices force boundary <=1 after the second (p=3 at the second choice). These are exhaustive, not restrictions to a particular gadget or topology. Also

    sum_j |W_j(z)| <= sum_j W_j(r)=Z_B(r)-1 <= (1+r)^3-1.  (2)

The equality uses the complete joins between different classes.

### Angular comparisons with explicit constants

Prove inductively that the marked messages have Re R>=1 and |arg R|<=C theta, C=100000. First do r>=24. Let L=log r>3, and use the continuous odd periodic-affine gauge h with h(t+L)=h(t)+1; on [0,L] its slopes are 1/2 on [0,1] and [L-1,L], and it equals 1/2 on [1,L-1]. It is 1/2-Lipschitz and h(mL-t)=m-h(t) for integers m.

For each weight W of degree m and leading coefficient ell, factor W=z^m F, where F=ell+sum_{d<m}c_d r^(d-m) exp(-i(m-d)theta). The lower terms have nonnegative real parts, sum of moduli <=4/r, and sum of moduli of their theta derivatives <=4/r for r>=24. Consequently

    r^m<=|W|<=3r^m, |log|W|-mL-log ell|<=4/r,
    |arg W-m theta|<=4 theta/r, |log|W|-mL|<=5/4.

The last bound follows from ell<=3, checking degree-one weights exactly and degree>=2 weights directly; log 3<5/4. The phase bound follows by integrating the logarithmic derivative, since Re F>=ell>=1 and F is positive at theta=0. The coefficient list is the entire finite list. Also arg W lies in [0,3theta].

Write M=|R|, eta=log M, phi=arg R, e=|phi-theta h(eta)|. Provisional descendant bounds e<=E0 theta, Re R>=1 with E0=56000 give 1<=M<= (1+r)^3<=2r^3 at every constructed node by (2). Thus |h(eta)|<=5. For a_j=|W_j|/M_j, psi_j=arg W_j-phi_j, and a_0=1, psi_0=0, all term angles lie in [-pi/12,pi/12] because (E0+8)theta<pi/12. The newly constructed R has real part at least one, argument in the same cone, M>=a_j (rotate by psi_j and use positive real parts of all terms), and M<=T=sum a_j<=4M/3.

Define q_j=a_j sinc(psi_j-phi)/sum_i a_i sinc(psi_i-phi), sinc(0)=1. Imaginary parts after rotating by -phi give exactly phi=sum q_j psi_j. The weights sum to one. For |t|<=pi/6, sinc(t)>=cos(t)>3/4. The denominator is >=M by summing a_i cos(psi_i-phi), and <=T. Hence

    a_j/(2M)<=q_j<=a_j/M, q_0>=1/(2M), q_j<=2a_j q_0. (3)

These sharpen the original paper's convenient constants and do not require a phase linearization.

Let D_j=1 if ell_j>1 and dist(log M_j,L Z)<=9/4, else 0; let J=sum_{j>=1}q_j |h(log a_j)-h(log M)|. Gauge reflection and the modulus shifts above imply

    e_x<=sum_j q_j e_j + theta(5q_0+6/r+sum_j q_j D_j+J). (4)

Indeed the monic shift costs <=2theta/r; nonmonic shifts outside the event stay on the same plateau (the shift is <=5/4, with one unit of plateau margin), and inside it cost at most theta. The phase error is <=4theta/r. The logarithms of all a_j lie between -3L and 4L, using r^m<=|W_j|<=3r^m and M_j<=2r^3, so every gauge difference in J is <=10.

### Finite stopping charges

Interpret q_0 as stop and q_j as edge probabilities. Sigma_k is the probability of stopping exactly k edges below the node; Q(x) is the reach probability from the subtree root. Set gamma=1/16 and I_x=1_{p_x=1,M_x>=r/16}. We prove the three bounds

    1/r <=256(Sigma_0+Sigma_1+Sigma_2),                       (5)
    sum q_j D_j <=180 Sigma_0+20 Sigma_1+160 Sigma_2+I_x,      (6)
    J<=180 Sigma_0+30720 Sigma_1+288 Sigma_2+24/r+10 I_x.      (7)

For (5), if M<=4r then q_0>=1/(8r). Otherwise a largest term has a>= (M-1)/3>=M/4, so its transition has q>=1/8. If its weight degree is <=2, child M<=12r²/M<3r. For a cubic weight the term is unique, so q>=1/4; repeat if the child is still >4r. If the second term is not cubic its child is <=4r; if it is cubic the next boundary has size <=1 by (1), so M<=1+r. Thus at worst two edges with product probability >=1/32, followed by a stop probability >=1/(8r). This establishes (5).

For (6), if D_j=1 choose a nonnegative integer u with |log M_j-uL|<=9/4; exp(9/4)<10. For u=0, M_j<10 gives q_j<=20q_j q_0(j). For u>=m_j, a_j<=30 and q_j<=60q_0, at most three terms. The only other case is the nonmonic quadratic and u=1, with M_j>r/10>2 and a_j>=r/10; M>=a_j. If p_x=1 charge I_x. Otherwise this unique quadratic's child has boundary <=1. Its ratio must be 1+z/R_y, so M_y<=r/(M_j-1)<=20, its transition q>=1/4 and its grandchild stop >=1/40. Charge q_j to 160q_j q_(j,y)q_0(y). This proves (6).

For (7), with only one nonconstant term, a<=2 gives M<=3, hence J<=60q_0. With a>2, |M-a|<=1 and Lipschitzness give J<=1/a<=3q_0. Terminal nodes are immediate. At a branching node with M<=6 use J<=10<=120q_0. For 6<M<r/16, h(log M)=1/2; each a>=e shares this plateau because a<=M<r/e. Every other term has q<=2e q_0<6q_0, so J<=180q_0.

Consider branching with M>6 and M>=r/16. If all weights have degree one, largest a>=M/4, q>=1/8 and child M_j<=12r/M<=192, hence Sigma_1>=1/(8*384). J<=10 gives 30720 Sigma_1. Otherwise there is one quadratic independent-pair term of modulus a and one singleton term of modulus b<=r. If p_x=1 charge 10I_x. If p_x>=2 the high-term child y has boundary <=1. When a<2(1+b), M<=a+1+b<3(1+b) gives b>=M/6, so low-child modulus <=96, its transition >=1/12, and Sigma_1>=1/(12*192); J<=23040 Sigma_1. When a>=2(1+b), M<=3a/2, M>=a, and the high gauge contribution is <=(1+b)/a while the low contribution is <=10b/a. Hence J<=(1+11b)/a<=12 M_y/r. For M_y<=2 this is <=24/r. Otherwise the child is a singleton with R_y=1+z/R_w, M_y/r<=1/r+1/M_w. The two edge probabilities are >=1/3 and >=1/4 by (3), and 1/M_w<=2q_0(w). This gives J<=12/r+288 Sigma_2. All cases prove (7).

### Global summation and graph unwinding

In a finite probability tree, sum_x Q(x)q_0(x)=1, and for each k, sum_x Q(x)Sigma_k(x)<=1 because every stopped node has at most one ancestor at distance k. Each nonroot node with I_x=1 was entered on a singleton term of modulus r/M_x<=16, so Q(x)<=32 Q(parent)q_0(parent); there are at most three children. Thus sum Q I<=97. Combining (4)--(7) and unrolling gives

    e_root/theta <=365+30740+448+30*256*3+11*97 =55660<56000

(for theta=0 all messages are positive real directly). This is an induction on subtree size: assuming the proper descendant phase bounds allows construction of the root and all actual probabilities in the common cone; the inequalities then yield the strict proposed bound at that root. There is no assumption of the conclusion for the root. Thus the large-activity phase bound is <=(56000+5)theta.

For 0<r<24, use (2), T<25^3, and q_0>=1/(2T)>1/31250 whenever the terms lie in the cone. Direct induction with C_b=93750 gives |phi|<=(1-1/31250)(C_b+3)theta<=C_b theta; the term angle bound (C_b+3)theta<pi/12 closes it. Both regimes therefore have phase bound C theta with C=100000 and Re R>=1.

For a marked one-edge path (v,u), partition over independent subsets S of the forward boundary B (|B|<=3). Each deletion quotient in the nonempty term factors into at most three inverses of two-edge marked messages, by deleting neighborhoods of x in S successively from U\B and using path (v,u,x). The current remaining set can only shrink, so all marked hypotheses hold. Each term angle is <=3(1+C)theta, giving the same phase bound for the one-edge ratio and nonvanishing. At the actual graph root choose v, H=V\N[v]. Partition gives Z_G/Z_H=1+z+sum_{nonempty independent S in N(v)} z^|S| Z_(H\N(S))/Z_H. Factor each quotient into at most four one-edge inverses as above. Term angles are bounded by 4(1+3(1+C))theta<=1.200016<pi/2. All terms have positive real part. Evaluate all rational identities by outer induction on graph order: all proper induced-subgraph polynomials are nonzero, and the marked messages agree with their finite recursively defined rational expressions. Thus Z_G nonzero; empty graph and z=0 immediate. This proves the quantitative theorem and independently verifies all obligations of A1's original qualitative theorem. The bound is conservative, not claimed optimal.

## 2. Degree-five E-free negative witness: independent ACCEPT

Frozen A17 manuscript a140bd7a7d93ea562c577b8bee72bf88b1b0b444. In a cycle of 2n layers A_i,B_i with n=L², each nonempty layer internally is independent of size 2 or 3, or an edge and isolate. A_i is size three just at residue 0 mod L, B_i has edge and isolate just at odd residues 1..L-2. There are s=floor((L-1)/2) such B positions per period. Consecutive exceptional B layers never occur, including the wrap; neither neighboring B of a size-three A is exceptional. A vertices see at most 5 exterior neighbors; exceptional B vertices have exterior degree four and internal degree at most one. Other B vertices see at most one triple, hence degree <=5. There are vertices of degree five, graph connected, and order 4L²+L(1+s).

Any induced claw centered in one layer has all first leaves internal or all external (mixed first leaves are adjacent by complete joining). Internal claw impossible. Of three external leaves two lie in the same neighboring layer; neither can have a private extension: a same-layer extension is adjacent to the center, and an extension outside their layer adjacent to one sees both. Since E requires two of three leaves to extend, at least one of the twin-layer pair would have to extend. Contradiction. This proves the stronger statement for any cyclic complete join of claw-free layers (cycle length >=5).

Write A=z²+2z, B=2z²+3z, C=z³+3z²+3z, t=A/B, q=C/A. Factoring these gives t=1/2+O(1/z), q=z+1+1/(z+2). Normalize by the product of all B-position weights. The two maximum-layer patterns are the alternating all-B and all-A choices, with weights 1 and (qt^s)^L. There is lambda in [2^(s-1),2^(s+1)] with qt^s=1 on the positive real axis by continuity, since uniformly qt^s=lambda 2^-s(1+O(s/lambda)), so lambda~2^s. With z=lambda exp(u/L), the analytic log of q/z and of 2t have logarithmic derivatives O(lambda^-1), uniformly on bounded u sets. Thus L log[(qt^s)(z)/(qt^s)(lambda)]=u+O((1+s)|u|/lambda), all-A tends to exp(u), all-B is 1.

For a defect pattern with n-j occupied layers, j>=1, exactly 2j cycle edges have both endpoints vacant, because the 2(n-j) occupied-endpoint edges are distinct. These edges determine the entire binary occupation sequence up to its starting bit, giving at most 2 binom(2n,2j) patterns. If l A indices occupied, l<n and their R cyclic runs forbid l+R distinct B positions: each run of length k forbids k+1, and separating runs by even one missing A leaves their forbidden B intervals disjoint. Thus R<=j; if l=0 take R=0. Pair each chosen A_i with its necessarily vacant following B_i, leaving exactly j unpaired vacant B positions. Each run's product of A_i/B_i factors has floor(length/L) complete periods and a remainder with at most one q and only t or unit factors otherwise. The complete periods have total modulus bounded on compact u sets (each <=exp(O(1/L)), at most L periods), each remainder costs O(lambda), and each missing B denominator costs O(lambda^-2). Since R<=j, the magnitude of the normalized defect is <=constant*(constant/lambda)^j. Thus the absolute sum of every nonalternating pattern is bounded by a geometric series with ratio O(n²/lambda)=o(1), uniformly on compact sets. This also covers the completely empty pattern. The denominator is nonzero there for large L. The normalized analytic functions converge locally uniformly to 1+exp(u), whose simple zero at i pi produces actual zeros by Rouche on shrinking fixed circles (or Hurwitz), with u_L->i pi. Consequently |z_L|~2^s and arg z_L~pi/L. This is a genuine disproof of a fixed sector at degree five for E-free graphs, not of a nonsector zero-free neighborhood. Exact E-free failure degree five follows mathematically together with the twice-reviewed positive theorem; this ACCEPT does not supply a second independent negative review or external novelty adjudication.

## 3. Degree-four S222-free negative witness: independent ACCEPT

Frozen A17 manuscript 7319ae5a9662fdea57f5d7c6406914ebc71fc5de. A cyclic cell has two independent left A and two independent right A vertices, completely joined to its neighboring independent boundary pairs. Its interior gadget is either special b adjacent to all four A, or entropy x0,x1,c, with x0x1, xi adjacent to L_i,R_i, and c adjacent to all four. Repeat s entropy cells and one special cell s times. Every boundary vertex has degree four, entropy A degree four, special A degree three, x_i degree three, b,c degree four. The cells count 9 and 7 vertices including their right boundary, giving s(9s+7); the graph is connected.

Induced S222 exclusion follows by considering its center. The first leaves must be independent, each private extension avoiding center and other leaves, and all extensions independent. At a boundary vertex or at c, two first leaves lie in one A layer; their only possible private extensions are the adjacent x0,x1 in an entropy cell (no private pair in a special cell). At a special A or b center a pair of boundary twins or A vertices with identical neighborhoods cannot extend privately. At entropy A_i, if two first leaves are in the boundary they are twins; otherwise the first leaves include c and x_i. Any private extension of x_i avoiding c is x_(1-i), while an extension of c avoiding x_i has index 1-i and is adjacent to x_(1-i). At entropy endpoint x_i the three leaves are x_(1-i),L_i,R_i. The latter two must extend into their respective boundaries (c sees both), whereas any extension of x_(1-i) is L_(1-i) or R_(1-i) and sees the matching boundary extension. These exhaust all possible centers. As independent finite corroboration, SectorThreshold96.lean checks all 8 patterns of a three-cell window, including every central-cell center and its right boundary; all neighbors within distance two of such centers are present, provided the actual cycle has at least four cells. Missing special-gadget slots are isolated and cannot create an induced S222. The hand argument already covers arbitrary neighbor cell types.

A boundary occupied state has weight W=z²+2z, otherwise 1. If u,v are left/right occupancy bits, Q^T_uv is the interior independence polynomial after deleting the blocked A sides, and P^T_uv=Q^T_uv W^v. Then Z=tr(product P^T): each boundary counted once, no remaining intercell constraints. Independently enumerate by central occupation: with c absent, the entropy internal pair allows either no x or one x_i, deleting the matching A slots; with c present, all A blocked and pair contributes 1+2z. The resulting coefficients in ascending powers are
    Q_E00=[1,7,12,6,1], Q_E01=Q_E10=[1,5,5], Q_E11=[1,3,2];
    Q_S00=[1,5,6,4,1], Q_S01=Q_S10=[1,3,1], Q_S11=[1,1].
Each is additionally computed by literal independent-subset enumeration in Lean.

With w=1/z, D=diag(z,1) and M_T=z^-4 D^-1 P^T D, the four exact entries of M_E are
    1+6w+12w²+7w³+w⁴,       5w+15w²+11w³+2w⁴,
    5w+5w²+w³,              2+7w+7w²+2w³.
For M_S they are
    1+4w+6w²+5w³+w⁴,        w+5w²+7w³+2w⁴,
    w+3w²+w³,               w+3w²+2w³.
These identities include the boundary weights and the asymmetric diagonal similarity, not just the interior polynomials.

At w=0 M_E has distinct simple eigenvalues 1,2. Let analytic eigenvalues mu_A,mu_B be their continuations. The projector Pi_B=(M_E-mu_A I)/(mu_B-mu_A) has upper-left O(w²) from the determinant identity (the other diagonal factor in M_E-mu_A I tends to 1); offdiagonals O(w), lower-right 1+O(w²) by trace=1. For lambda=2^s, z=lambda exp(u/s), w=O(lambda^-1) on compact u sets, so mu_A^s=1+O(s/lambda), mu_B^s=lambda(1+O(s/lambda)). The exact projector decomposition gives M_E^s with entries [1+O(s/lambda), O(1); O(1), lambda(1+O(s/lambda))]. Multiplying by M_S gives period B with entries [1+O(s/lambda), O(lambda^-1); O(1), exp(-u/s)+O(s/lambda)]. Conjugate by diag(1,sqrt(lambda)); both offdiagonals now O(lambda^-1/2), diagonals unchanged. Its distance from diag(1,exp(-u/s)) is O(lambda^-1/2+s/lambda). In max-row-sum norm both matrices have norm <=1+O(1/s) uniformly on compact sets. The exact telescoping identity for the difference of s-th powers bounds the error by s O(lambda^-1/2+s/lambda)(1+O(1/s))^(s-1)=o(1). Since the graph has m=s(s+1) cells and the boundary similarity is the same at every cell, Z_G(z)/z^(4m) tends locally uniformly to 1+exp(-u). Rouche around its simple zero i pi gives actual roots u_s->i pi and z_s=lambda exp(u_s/s) with |z_s|~2^s and arg z_s~pi/s. The construction is not E-free; exact S222 failure degree four follows mathematically together with the already A14+A29 independently ACCEPTed positive subcubic theorem, with the second negative review and companion priority still separate.

## 4. Formal evidence and scope

[SectorThreshold96.lean](../sims/SectorThreshold96.lean) was run locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. The seven weight types in both directions, eight exact interior-polynomial vectors, all eight local entropy/special windows, and exact integer charge/angle budgets were kernel checked using decide (not native_decide or #eval). All printed declarations have no axioms; the general degree-budget arithmetic lemmas use omega. This finite checker does not by itself certify the graph-to-recursion bridge, complex analytic estimates, all graph orders, or external priority; those are independently reconstructed in Sections 1–3. The exact negative constructions and positive theorem concern all sufficiently large finite sizes, not just checked windows. Source scope is the same already-counted Jerrum–Patel §7 fixed-angle question; no new count.
