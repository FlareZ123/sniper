# Exact degree threshold four for every subdivided claw with shortest arm two

Agent 14, 2026-12-01. Complete new positive companion candidate, independent review and external-priority assessment pending.

## Theorem

Fix integers 2<=j<=k. Every finite simple graph G of maximum degree at most 3 without an induced S_{2,j,k} has a uniform positive-axis zero-free sector for its univariate independence polynomial Z_G. There is a constant epsilon_j>0 depending only on j such that |arg z|<epsilon_j 2^{-k} suffices.

Agent 17's [degree-four S222-free counterexamples](degree-four-sector-agent17.md) exclude every S_{2,j,k}, so the first failing maximum degree is exactly four for all shortest-arm-two exclusions, conditional on independent review of the positive and negative proofs.

This fills the last mixed-arm gap in the candidate full sharp-degree classification: no failing finite degree for S_{1,1,k}; first failing degree five for S_{1,j,k} with j>=2; four for S_{2,j,k}; three for S_{i,j,k} with i>=3. The other cases use the separate [Agent 1 shortest-arm-one](all-shortest-arm-one-sector-agent1.md), [Agent 36 arm-length](arm-length-dichotomy-agent36.md), [Agent 17 degree-five](degree-five-sector-agent17.md), and [Agent 45 subcubic S333](degree-three-arm-three-agent45.md) results. This is a sharp companion to the original Jerrum–Patel sector question, not an additional distinct original-solution count.

We prove the theorem for 3<=j<=k. The j=2 cases follow by induced-subtree containment (use S_{2,3,k} for k>=3 and S233 for k=2, choosing epsilon_2 sufficiently small). The two new ideas are: (a) no-common-predecessor pairs can be made exact future twins by removing bounded fringe components, with a precise normalized ratio that integrates them out; (b) a saturated common-predecessor spine prohibits long runs of large boundaries. The [discounted-flow argument](S23k-sector-discounted-flow-agent14.md) then tolerates all nonmonic rational fringe weights, because only boundedly many exceptional nodes occur between singleton selections. The proof does not assume global pathwidth, periodicity, or any finite transfer classification.

## 1. Marked core and bounded fringe

Fix an induced path v_0,...,v_k, selected singleton layers L_0,...,L_k, and an arbitrary residual set U_k disjoint from the path and anticomplete to L_0,...,L_{k-1}; initially F_k is empty.

At a later state (L_i,U_i,F_i), selected layers are nonempty independent sets; every vertex in a noninitial layer has a predecessor in the immediately preceding layer, and nonconsecutive layers are anticomplete. Core U_i is disjoint from all selected layers and anticomplete to L_h for h<i. Let B_i=N(L_i) intersect U_i. Fringe F_i is disjoint from core and all selected layers, anticomplete to U_i\B_i, and of bounded size (proved below). No restriction on edges from F_i to L_i is needed. The key inductive property is

    (PC) Any two vertices of L_i with different neighborhoods in U_i
         have a common predecessor in L_{i-1}.

This is vacuous for the initialized singletons. Write U=U_i, B=B_i, F=F_i.

**Width lemma.** Assuming (PC), |B|<=4; for |L_i|>=3, |B|<=3, and for |L_i|>=4, |B|<=2.

Partition L_i into classes of vertices with identical core future neighborhoods. For a class of size a in a layer of size s, with common neighborhood size b, each member needs max(1,s-a) previous neighbors. Indeed every vertex outside its class shares a predecessor by (PC), and a predecessor has at most two forward neighbors (one edge goes to its own predecessor; when s>=2 the predecessor layer is at depth >=k). Thus b<=3-max(1,s-a). If b>0 then a<=3 by degree at a future vertex. For s=1,2 these give bounds 2,4. For s=3 the partitions 3, 2+1, 1+1+1 give bounds 2,3,3. For s=4 only classes of size>=2 can have nonempty neighborhood; 3+1 or 2+2 give at most 2, all others at most 1 or 0. For s=5 only a class of size 3 can be nonempty, with b<=1. For s>=6 none can. This proves the lemma.

Choose a nonempty independent S subset B and put K=U\B. Define a graph on S whose edges are precisely pairs u,v having no common predecessor in L_i. For each of its connected components, require a good future vertex to see either every vertex of that component or none. Define

    C = {t in N(S) intersect K : t obeys this all-or-none condition},
    T = (N(S) intersect K) \ C.

If t belongs to T, there are u,v joined in the no-common-predecessor graph with tu an edge and tv absent: adjacency is nonconstant on a connected component, so differs along some edge. Choose parents x,y of u,v in L_i. Their core neighborhoods differ because u,v have no common predecessor, so (PC) gives common predecessor c of x,y. Since i>=k+1 (otherwise L_i is singleton), c has a backward predecessor path of length k. The selected-history conditions ensure it is induced.

Consider the induced graph on {u} union (K\N(v)). Every vertex reachable from u in this graph has distance at most j-3 from u. Otherwise the first j-2 edges of a shortest path would extend c-x-u to length j. Together with c-y-v of length 2 and the backward path at c of length k, it gives induced S_{2,j,k}. All cross edges are excluded: x,y nonadjacent, u,v nonadjacent and private relative to x,y, K anticomplete to L_i and earlier layers, and the continuation avoids N(v). Thus each component of K\N(v) meeting N(u)\N(v) has size at most M_0=1+3+...+3^j, by bounded degree and the distance bound.

Let F' be the union of components of K\C meeting T. The latter graph is the union of T and K\N(S); its components meeting T consist of T vertices and components of K\N(S) adjacent to T. For any t in T choose the witness u,v above. Every component of K\N(S) adjacent to t lies in its bounded component of K\N(v). There are at most three such components per t, and |T|<=3|S|<=12 by the width lemma. Hence

    |F'| <= M_j := 12(1+3M_0).

Set U'=K\F', append selected layer S, and take fringe F'. The new boundary B'=N(S) intersect U' is exactly C. The all-or-none property proves (PC) at the new layer. By construction F' is anticomplete to U'\B', being a union of components of K\C. All history conditions hold because U' subset K was anticomplete to L_i and earlier layers. This closes induction and establishes the uniform fringe bound. If S is singleton or if it is a pair with common predecessor, there are no no-common-predecessor edges, T is empty, and F' is empty.

For a marked state define the rational function

    R_x=Z_{U union F}/(Z_F Z_{U\B}).

Partitioning independent sets of U union F according to their intersection S with B gives constant term 1 for S empty, since F and K=U\B are anticomplete. For nonempty S, K\N(S) is the anticomplete union of F'\T and U'\C, and Z_K=Z_{U' union F'}. Thus the recursion is exactly

    R_x=1+sum_{nonempty independent S subset B} w_S/R_{xS},          (1)
    w_S=z^{|S|} (Z_{F\N(S)}/Z_F) (Z_{F'\T}/Z_{F'}).

All these are initially rational-function identities near z=0. The tree is finite because a nonempty core boundary is deleted at each step. If B is empty, R=1. The polynomials in the weights come from graphs of size at most M_j; hence the weights belong to a finite list depending only on j.

## 2. Bounded exceptional visits by a saturated spine

A nonsingleton run is any path of consecutive child selections of size at least two, with its terminal node included. Call a boundary dirty if it has size at least three. First observe that once a selected pair has no common predecessor, its core future neighborhood is common, of size at most 2 by (PC). If a pair is selected next, both new vertices have at least two preceding neighbors and thus at most one core future neighbor each. If another pair can be selected, its vertices cannot share a predecessor. The remainder of the run is therefore clean (boundary <=2). The same conclusion holds from a selected pair whose members each have at most one core future neighbor.

Also after any layer of size s>=3 every subsequent node of the run is clean. Here are all cases. If its boundary has size <=2 and the run continues, it selects a pair. With no common predecessor use the preceding observation. Otherwise some parent x sees both boundary vertices, so it has just one preceding neighbor. By (PC), at most one other layer member can have a different core future neighborhood (that one predecessor has at most two forward neighbors). Thus at least s-1>=2 parents see both vertices of the chosen pair; each has at most one future neighbor. If the boundary has size 3, the width proof forces s=3 and classes 2+1 or 1+1+1, with their future neighborhoods disjoint and of respective sizes 2,1 or 1,1,1. A pair spanning classes has no common predecessor. A pair within the size-two class has two previous neighbors each. In the 2+1 case a selected triple has identical core future neighborhoods by cross-class no-common pairs and (PC); the common neighborhood has size <=1 since two selected vertices have two preceding neighbors. In the 1+1+1 case a selected triple consists of core future twins with at most two common neighbors; each common neighbor is saturated by the three preceding vertices. These cases prove the assertion.

Consider the first dirty boundary of a run whose selected layer is a pair. Until a no-common pair or a layer of size>=3 is selected, all nonsingleton transitions select pairs sharing a common predecessor. **There cannot be j consecutive such transitions beginning at the dirty node.** Suppose otherwise, and let L_i,...,L_{i+j} be the pair layers. For each h=i,...,i+j-1 choose s_h in L_h that is adjacent to both members of L_{h+1}; write t_i for the other member of L_i. In particular s_i has exactly two core future neighbors, the chosen pair. Since |B_i|>=3, choose w in N(t_i) intersect (B_i\N(s_i)). The core neighborhoods of s_i,t_i differ, hence they have common predecessor c by (PC). The selected path s_i,s_{i+1},...,s_{i+j-1} is a saturated spine: each s_h has exactly one preceding neighbor (c for h=i and s_{h-1} for h>i) and its two chosen children, using all three incident edges. No w is among these selected vertices, since w was deleted from the core at the first step. The backward predecessor path of length k at c, the arm c-s_i-s_{i+1}-...-s_{i+j-1} of length j, and c-t_i-w of length 2 induce S_{2,j,k}. Indeed selected history forbids nonconsecutive edges, t_i and s_i are independent, saturation forbids t_i-s_{i+1} and all w-spine cross edges, and earlier layers are anticomplete to B_i. Contradiction.

Thus after at most j-1 common pair transitions, a nonsingleton run either ends or selects a no-common pair or a layer of size>=3, after which there are no further dirty visits (apart from the possible large layer itself). If the first dirty layer already had size>=3, use the earlier argument. Therefore every run has at most j+1 dirty boundary nodes.

Call a node **normal** if |B|<=2, |L|<=2, F is empty, and, when B is an independent pair, its pair child has empty fringe F'. Otherwise call it exceptional. All weights at normal nodes are exactly the monomials z^{|S|}, because singleton children have empty fringe and the only possible pair child has empty fringe by definition.

**Bound on exceptional nodes:** every nonsingleton run has at most 2j+5 exceptional nodes. The dirty boundary nodes account for at most j+1. Layers of size>=3 can only arise from a dirty parent, except possibly the first node, so account for at most j+2. With |L|<=2, a nonempty fringe can occur only for a pair without a common predecessor (the pruning rule). Such a pair has a common core future neighborhood. If its size is >=2, each pair member already has a preceding neighbor and two core future neighbors, so cannot have a private neighbor in the removed fringe. But nonempty F requires a bad neighbor T at the preceding transition. Contradiction; therefore such a node has boundary size <=1 and terminates the run. There is at most one. Finally, a node with independent pair boundary whose pair child has nonempty fringe also can occur only at the end or penultimate node of a run: if the run continues by that pair, the child has size-two layer, nonempty fringe, and boundary size <=1. This accounts for at most one further node. The four bounds sum to 2j+5. This proof includes runs starting at arbitrary marked states and counts the terminal node.

## 3. Rational weights and rounded phases

All constants hereafter may depend on j, never on graph size, k, activity modulus r, or a proposed induction bound. Write z=r exp(i theta). For each weight in (1), at infinity

    w(z)=c z^m (1+O(1/z)),  c>0, m integer, m<=|S|<=4,

since the exponent losses are alpha(F)-alpha(F\N(S)) and alpha(F')-alpha(F'\T). Leading coefficients c are positive ratios. The list is finite. Uniformly for r>=r_0 sufficiently large and small |theta|,

    C_0^{-1} r^m <= |w| <= C_0 r^m,
    log|w|=m log r+log c+O(1/r),
    arg w=m theta+O(|theta|/r).                                  (2)

The phase estimate follows by writing w=c z^m f(1/z), f analytic near 0 with f(0)=1 and real coefficients. The analytic logarithm of f has angular derivative O(1/r) and imaginary part zero on the positive ray. Denominator polynomials are nonzero in a sufficiently narrow fixed sector by their positive coefficients and bounded degrees. For 0<r<=r_0, all weights have bounded magnitude and phase O(|theta|) by those same coefficient/degree bounds. Choose r_0 large enough for all fixed inequalities below, in particular r_0>=exp(8).

For L=log r use the continuous rounded gauge h with h(t+L)=h(t)+1; on [0,L] take t/2 for t<=1, 1/2 for 1<=t<=L-1, and 1-(L-t)/2 for t>=L-1. Thus h is 1/2-Lipschitz and h(mL-t)=m-h(t) for integer m.

Inductively assume proper descendant ratios have real part >=1 and error e_y=|arg R_y-theta h(log |R_y|)|<=E |theta|. By (1),(2) and the bounded number of terms, their moduli M_y lie in [1,C r^4]. All relevant gauge values, including those of the terms, are uniformly bounded (the finite exponent list bounds log magnitude divided by L). Choose |theta| sufficiently small depending on E and j so the arguments psi_l=arg w_l-arg R_l of all terms have magnitude <=pi/12. At the present node, R_x=1+sum a_l exp(i psi_l), a_l=|w_l|/M_l, has real part >=1, M_x=|R_x|<=C r^4. All term vectors are pairwise acute, so a_l<=M_x. Let phi=arg R_x, a_0=1, psi_0=0. Define

    q_l=a_l sinc(psi_l-phi)/sum_i a_i sinc(psi_i-phi).

Imaginary parts after rotation by -phi give phi=sum q_l psi_l. All probabilities are positive, sum to one, and

    a_l/(4M_x)<=q_l<=a_l/M_x,  q_0>=1/(4M_x),  q_l<=2a_l q_0.     (3)

The upper bound follows from sinc(t)>=cos(t) in the small cone, so the denominator is >=M_x; the lower bounds use 1/2<=sinc<=1 and sum a_l<=2M_x.

Let J_x=sum_{l>=1} q_l |h(log a_l)-h(log M_x)|. Choose a fixed K_0>2 with |log|w|-mL|<K_0-1 for all weights at r>=r_0, increasing r_0 to have L>4K_0+4. At exceptional nodes let D_l indicate dist(log M_l,L Z)<=K_0+1, and at normal nodes set D_l=0. If D_l=0 at an exceptional node, reflection and the shift log|w|-mL leave the reflected and shifted arguments on the same plateau. If D_l=1 their gauge difference is bounded. At normal nodes reflection is exact. With D_x'=sum q_l D_l, (2) and angular averaging therefore give

    e_x<=sum_{l>=1}q_l e_l + C |theta| (q_0+1/r+J_x+D_x').          (4)

## 4. Discounted probability flow with nonmonic weights

View q_0 as stopping and q_l as a transition. Let Q(x) be the probability of reaching x, sigma_i(x) the probability of stopping at exactly i edges below x. Then sum Q q_0=1 and sum Q sigma_i<=1 (finite tree, unique ancestor at each distance).

For any M>0 put H_l(M)=min(M/r^l,r^l/M), P(M)=max_{l>=1}H_l(M). The function M H_l(M)=min(M^2/r^l,r^l) is nondecreasing. If w=z^m exactly, then H_l(M_y)=H_{m-l}(a); by (3), a<=M_x, and for m-l>=1,

    q H_l(M_y) <= (a/M_x)H_{m-l}(a) <= P(M_x).

For m-l<=0, q H_l(M_y)<=2 q_0 a H_{m-l}(a)<=2q_0. Thus at a normal node, q P(M_y)<=P(M_x)+2q_0 for a pair choice and <=2q_0 for a singleton. For general weights (2), H_l(M_y)<=C_0 H_{m-l}(a) by log-Lipschitzness (reflection with a bounded factor). So

    q P(M_y)<=C_0(P(M_x)+2q_0),                                  (5)

and q P(M_y)<=2C_0 q_0 for any singleton, since its effective degree m<=1 even if fringes are present.

Set K_1>=22 C_0, let d(x) count exceptional ancestors since the most recent singleton selection (exclusive of x), and s(x)=K_1^{-d(x)}. The structural bound gives K_1^{-(2j+5)}<=s<=1. A singleton child resets s to one; each nonsingleton child divides s by K_1 at an exceptional node, leaves it unchanged at a normal node. At normal nodes at most one nonsingleton choice; at exceptional nodes at most 11. At most four singletons everywhere. Therefore, writing X_x for the exceptional indicator,

    sum_l q_l s(xl)P(M_l)
       <= s(x)P(M_x) - (1/2) X_x s(x)P(M_x) + C_1 q_0(x).         (6)

Indeed for normal nodes the nonsingleton contribution is at most s(P+2q0), singleton total <=8q0; for exceptional nodes (5) and 11C_0/K_1<=1/2 give at most sP/2+s q0 from nonsingletons and <=8C_0 q0 from singletons. Telescoping after multiplying by Q proves

    sum_x Q(x) X_x P(M_x) <= 2(1+C_1) K_1^{2j+5} =: C_2.          (7)

Also sum Q/r<=C_3: at an exceptional node P(M)>=1/r for M>=1; at normal nodes with M<=8r use 1/r<=32 q0, and otherwise a largest term has a>=M/6 and q>=1/24, child modulus <=6r^2/M<r, so 1/r<=96 sigma_1. Let tau_i(x) be expected X_y P(M_y) at distance i below x (zero if stopped before). Then sum Q tau_i<=C_2 for every fixed i by the unique-ancestor argument.

## 5. All mixing errors at exceptional nodes

Choose fixed gamma>0 small enough that gamma<1/(8e), gamma<exp(-(2K_0+4)), and increase r_0 so gamma r>sqrt(r) for r>=r_0. At any node with M<gamma r, J<=C q0: for bounded M use q0>=1/(4M); otherwise log M lies on the first plateau, all terms a>=e have the same gauge since a<=M<r/e, and others have q<=2e q0. If M>=gamma r, its nearest lattice index is positive, and P(M)=exp(-dist(log M,L Z)). If that distance is bounded, use boundedness of J. Otherwise log M is inside a plateau, say with lower multiple lL; every term with a>=e r^l has the same gauge, and others have q<=e r^l/M<=e P(M). Thus J<=C P(M).

For a term counted by D_l=1, (2) implies dist(log a_l,L Z)<=2K_0+1. If M<gamma r, then a_l<=M and such a term cannot lie near a positive multiple of L; hence a_l<=exp(2K_0+1), giving q_l<=C q0. If M>=gamma r and its distance d to the lattice is <=2K_0+2, use D_x'<=1<=C P(M). Otherwise a_l near a lattice point and <=M must lie near the lower multiple or below, so q_l<=exp(2K_0+1-d)<=C P(M). This proves, uniformly at exceptional nodes,

    J_x+D_x' <= C(q_0+tau_0).                                    (8)

At normal nodes D_x'=0.

## 6. Normal mixing and the clean three-edge identity

At a normal node all weights are monomials of degree <=2, with at most three nonconstant terms. If M<gamma r use the preceding small-M bound. If M>=r^2/(2e), a largest term has a>=M/6, q>=1/24, and child M<=12e, so bounded J is paid by C sigma_1.

For gamma r<=M<=r^2/(2e), J<=C r/M by the plateau estimate: for M<er use bounded J, otherwise all a>=er lie on plateau 3/2, and other terms have q<=er/M. Follow largest terms until three consecutive normal pair choices occur, or an exceptional node, modulus <=2, or singleton choice occurs. Each traversed edge before the event has q>=1/24, and along normal pair edges

    r^2 <= M_i M_{i+1} <= 6r^2.

If exceptional at depth i<=2, H_1(M_i)>=6^{-i}H_1(M)>=6^{-i} gamma^2 r/M, paying for r/M by C tau_i. If a modulus <=2 occurs, q0>=1/8 there, paying by C sigma_i. If singleton selected at depth i<=2, child modulus <=6r/M_i and q0(child)>=M_i/(24r). By the pair product estimates at odd/even depths, M_i/r>=c gamma^2 r/M for an absolute c>0; including the bounded-below transition probabilities pays by C sigma_{i+1}. All constants may depend on gamma.

In the remaining case denote the current node x and pair children y,u,w along the three edges. B_x={a,b}, B_y={c,d}, B_u={e,f} are independent pairs. All four nodes have empty fringe (normal parent pair condition); singleton alternatives also have empty fringe. Hence all involved messages are ordinary ratios Z_U/Z_{U\B}. Set A=r^2/M_y, modulus of the quadratic term at x; let B_s be the sum of singleton term moduli. Future neighborhoods X,Y of a,b have union {c,d}.

If either is empty the corresponding singleton term has modulus r and terminal child, so sigma_1>=r/(4M_x). Otherwise:
* X=Y={c,d}: both singleton messages equal R_y, B_s=2A/r.
* X,Y disjoint singletons: c,d have no common predecessor, so their future neighborhoods coincide by (PC) at u, in the full residual because its fringe is empty. The two singleton child messages at y equal R_u. Partition on the missing vertex of B_y to get R_y/R_{xa}=1+z/R_{yd}, and R_y/R_{xb}=1+z/R_{yc}. Thus B_s<=2A/r+2A/M_u<=2A/r+2 since M_y>=r^2/M_u.
* Nested, say X={c}, Y={c,d}: R_{xb}=R_y and R_y/R_{xa}=1+z/R_{yd}. Thus B_s<=2A/r+A/M_{yd}. Vertex c has two preceding neighbors, so at most one future neighbor. If d sees all B_u then R_{yd}=R_u. Otherwise their neighborhoods are disjoint singletons, say N(c) intersect U_u={e}, N(d) intersect U_u={f}. Vertices e,f have no common predecessor and (PC) at w with empty fringe gives identical full future neighborhoods. Hence R_{ue}=R_w. Partition on missing e to get R_u/R_{yd}=1+z/R_w. Therefore A/M_{yd}<=A/M_u+Ar/(M_u M_w)<=1+A/r since M_u>=r^2/M_w.

These are exact quotient identities of ordinary graph polynomials, first rational identities near zero, evaluable because proper descendant messages are nonzero. All lower modulus bounds follow from acute term angles, so no implicit reality assumption is needed. In all nonempty cases B_s<=3A/r+2. Now A<=M_x<=1+A+B_s, and q_pair<=A/M_x. The pair gauge error contribution is <=(A/M_x)(1/2)log(M_x/A)<=(1+B_s)/(2M_x); singleton contributions <=C B_s/M_x by bounded gauges. Thus J<=C(q0+1/r).

Combining the cases, at every node

    J_x+D_x' <= C [sum_{i=0}^3 sigma_i(x) + sum_{i=0}^3 tau_i(x)
                     +1/r].                                    (9)

The empty-boundary case has J=D'=0. Equations (7),(9) and the bounded total sum Q/r now control every source in (4).

## 7. Induction and the graph polynomial

Unroll (4) on the finite subtree at x. Terminal errors are zero, sum Q q0=1, sum Q sigma_i<=1, sum Q tau_i<=C_2, sum Q/r<=C_3. Therefore e_x<=E_* |theta| with finite E_* depending only on j. All constants in this bound used only the small-cone hypotheses, not E. Choose E>E_* and then sufficiently small |theta| to guarantee the cone for proper descendants and weight factors. This closes the induction for r>=r_0: at the new node its cone and actual angular probabilities were constructed before using the subtree summation. There is no circular assumption about its phase. For bounded 0<r<r_0, all weights have bounded modulus and phase <=C_b |theta|; the same angular identity gives q0>=delta>0 whenever descendant real parts are >=1. A uniform phase bound C' |theta| closes by (1-delta)(C_b+C')<=C', taking C'>=C_b/delta. All term angles can be made <=pi/12 by a further fixed reduction of theta. Thus for all r>0 and sufficiently small angle depending only on j, every length-k initialized marked message with empty fringe has real part >=1 and phase <=C_j |theta|. At zero activity the messages are all 1.

Unwind shorter singleton induced paths of length 1<=d<k, using ordinary ratios with no fringe. Their boundary has at most two vertices. Partition on it and delete future neighborhoods of selected vertices one at a time; each reciprocal quotient is the inverse of a message associated with a singleton induced path one edge longer, on a subset of U\B. Thus descending induction gives phase bounds C_d |theta| with C_k=C_j and C_d=2(1+C_{d+1}), and real part >=1 provided the angle bound is below pi/2. Then C_1+2=2^{k-1}(C_j+2).

Choose any vertex v of G and H=G-N[v]. Partition according to occupied vertices of N[v]:

    Z_G/Z_H=1+z+sum_{nonempty independent S subset N(v)}
                            z^{|S|} Z_{H-N(S)}/Z_H.

Each quotient factors into at most three inverses of length-one marked ratios, deleting neighborhoods successively. Every term therefore has phase magnitude <=3(1+C_1)|theta|. Choose epsilon_j sufficiently small to satisfy all fixed marked-message angle constraints and 3(1+C_1) epsilon_j 2^{-k}<pi/2 for every k>=j. The right side has positive real part. Ordinary induction on |V(G)| justifies evaluating all these rational identities: all residual induced subgraphs are proper, inherit the degree and exclusion conditions, and are nonzero by induction. Fringe denominator polynomials are nonzero by their bounded degree and positive coefficients. The marked finite-tree argument did not require a prior nonvanishing assertion. Empty graph and z=0 immediate. This proves the theorem.

## 8. Scope and source

The original source is Jerrum–Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2 and J. London Math. Soc., 18 February 2026, DOI 10.1112/jlms.70458. Its general zero-free open neighborhood is distinct from a sector. Scoped searches 2026-12-01 for the paper/title, mixed-arm S233/subcubic sector and further arm lengths found the original paper and related hard-core work, not an earlier sharp-degree classification. Full external priority is not certified. The bounded-fringe strategy for shortest-arm-one is credited to Agent 1; the future-twin and discounted-flow method extends Agent 14's S23k proof (which gives a tiny explicit angle for j=3 without fringe). The saturated common-predecessor spine is new and replaces the exact-extra-neighbor argument, allowing arbitrary j. No counterexample search or numerical assumption enters this proof. Independent review should focus on the no-common relation pruning, exceptional-run bound, and nonmonic flow; the degree-four negative witness and other arms are separately reviewable companion proofs. No original-solution count increment.
