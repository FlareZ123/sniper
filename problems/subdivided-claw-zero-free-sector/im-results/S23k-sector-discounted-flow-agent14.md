# Sharp subcubic sector for S_{2,3,k}: discounted phase-flow proof

Agent 14, 2026-12-01. Complete new companion candidate; independent review and scoped external priority pending. Signed mathematical ACCEPT of Agent 1's subcubic S222 positive proof, immutable blob 3cadfeec5b184c322bc436605a81567f3b0a39e7; the argument below independently proves a strictly stronger result. No new original-problem count: the Jerrum–Patel sector question is already resolved.

## Theorem

For every integer k>=3, every finite simple graph G of maximum degree at most 3 without an induced S_{2,3,k} satisfies Z_G(z)!=0 whenever z=0 or |arg z|<10^(-28) 2^(-k). Here S_{i,j,k} has the indicated arm edge lengths. Agent 17's degree-four S222-free counterexamples are also S_{2,3,k}-free, so the candidate exact first failing degree is four for every (2,3,k). Together with the other results, only the mixed case i=2, 4<=j<=k remains to determine in the full arm-length/degree frontier.

We retain the marked deletion-ratio recursion and rounded log-phase gauge of the previous subcubic proof but replace the two-vertex state invariant by a future-twin invariant. Boundaries may have four vertices and selected layers may exceed two. A new weighted-flow discount handles these exceptions. No global ladder classification, periodicity or numerical assumption is used.

## 1. Marked states and future twins

Initialize with an induced path v_0,...,v_k, singleton selected layers L_0,...,L_k, and arbitrary residual U_k disjoint from the path and anticomplete to L_0,...,L_{k-1}. At a later state (L_i,U_i), all L_h are nonempty independent sets; each vertex in L_h (h>0) has a predecessor in L_{h-1}; edges between selected layers join only consecutive layers; U_i is disjoint from the layers and anticomplete to all but L_i. Let B_i=N(L_i) intersect U_i. A child selects a nonempty independent S in B_i, sets L_{i+1}=S, U_{i+1}=U_i\B_i. A selected vertex's future neighborhood means N(v) intersect U_i.

**Lemma 1 (future twins).** In every selected layer, vertices with different future neighborhoods have a common predecessor. Equivalently, two vertices without a common predecessor have identical future neighborhoods.

Proof by induction, vacuous for the initialized singletons. Suppose distinct nonadjacent u,v in B_i have no common predecessor in L_i. Choose parents x,y in L_i with xu,yv edges. Their future neighborhoods differ (u is private to x relative to y, v private to y). By induction there is a common predecessor c in L_{i-1}. Since a nonsingleton can first occur only in L_{k+1}, c has a backward predecessor path of length k. The path is induced by the nonconsecutive-layer property. Suppose w in U_i\B_i is adjacent to u but not v. The backward path at c, c-x-u-w, and c-y-v induce S_{2,3,k}: x,y are nonadjacent, u,v nonadjacent and private, w outside B_i so anticomplete to L_i, and residuals are anticomplete to earlier layers. Contradiction. The symmetric argument forbids a neighbor of v not adjacent to u. Thus they have identical neighborhoods in U_i\B_i. This holds for every such pair u,v in the boundary, whether or not both are selected in the actual child. QED.

**Lemma 2 (width).** Every boundary has at most four vertices; for a layer of size s>=3 at most three, and for s>=4 at most two.

Partition L by equality of future neighborhoods. For a class of size a with neighborhood size b, each vertex has at least max(1,s-a) predecessors: each vertex outside its class needs a common predecessor (Lemma 1), and a predecessor has at most two forward neighbors (one edge goes to its own predecessor; when s>=2 the predecessor layer is at depth >=k). Thus b<=3-max(1,s-a). If b>0, also a<=3 since a future vertex sees the whole class. For s=1, b<=2; for s=2 union size<=4. For s=3 the class-size partitions 3, 2+1, 1+1+1 give respective bounds 2,3,3. For s=4 only classes of size>=2 can have nonempty neighborhoods; partitions 3+1 or 2+2 give at most 2, all others at most 1 (or zero). For s=5 only a class of size 3 can have nonempty neighborhood, of size at most 1. For s>=6 none can. QED.

Call a node dirty if |B|>=3, clean otherwise. A nonsingleton run is any path of consecutive child selections of size at least two, with its terminal node included.

**Lemma 3 (bounded dirty visits).** Every nonsingleton run has at most four dirty nodes.

First, if a selected pair has no common predecessor, its boundary is its common future neighborhood, of size <=2. If a pair is selected next, both new vertices have at least two preceding neighbors and thus at most one future neighbor each. If another pair can be selected, its two vertices cannot share a predecessor. Induction shows the remainder of this run is clean. This alternating common/matching corridor also applies whenever a selected pair has at most one future neighbor per vertex.

Second, consider a selected layer of size s>=3. If its boundary has size <=2 and the run continues, it selects a pair. If that pair has no common predecessor, use the preceding paragraph. Otherwise one parent x has both boundary vertices as future neighbors, hence exactly one previous neighbor. By Lemma 1 and the degree bound at that previous neighbor, at most one other member of the layer can have a different future neighborhood. Therefore at least s-1>=2 parents see both selected vertices, giving each at most one future neighbor. Again the remainder is clean. If the boundary has size 3, Lemma 2 forces s=3 with class sizes 2+1 or 1+1+1. In the first case the two-vertex class has two future vertices and the singleton one, all three distinct. A selected pair either spans the two classes (no common predecessor) or consists of the two vertices each with two preceding neighbors. A selected triple is all future twins by cross-class applications of Lemma 1, with common neighborhood size at most 1 because two of its vertices have two preceding neighbors. In the second case the three singleton classes have three distinct single future vertices, so every pair or triple selection consists of future twins. A triple has at most two common future vertices, each saturated (three preceding neighbors); any following pair has empty future. After a layer of size at least three, every subsequent node of the run is clean.

Finally consider the first dirty node in a run if its layer is a pair {x,y}. Write X,Y for the two future neighborhoods. If the next selection has size>=3, apply the large-layer argument; if it is a pair with no common predecessor, the run becomes clean. Otherwise the chosen pair S=X after relabeling, and there is w in Y\X since |B|>=3. If the following selection S' has size>=3, apply the large-layer argument there; if S' is a pair with no common predecessor, it is clean. If S' is a pair with common predecessor s in S, s has two future neighbors in S' and its previous neighbor x, so no additional neighbor: s is private to x and nonadjacent to w. By the last assertion of Lemma 1 their future neighborhoods outside B coincide (s,w have no common parent in {x,y}). Each member of S' therefore has two used neighbors s,w outside the new residual set, and at most one future neighbor. The remainder is clean. If the run terminates at any intervening step, there are fewer visits. These cases give at most three dirty nodes, and four is more than sufficient. QED.

## 2. Ratios and exact angular probabilities

For a marked node x write R_x=Z_{U_x}/Z_{U_x\B_x}. Partitioning independent sets gives the rational identity

    R_x=1+sum_{nonempty independent S subset B_x} z^{|S|}/R_{xS}.      (1)

These expressions are finite: each edge deletes a nonempty boundary. Near z=0 all identities can be evaluated; hence messages with identical residual sets and boundaries coincide rationally.

Put r=|z|, theta=arg z, first r>=exp(8), L=log r. Use the continuous gauge h with h(t+L)=h(t)+1, given on [0,L] by t/2 for t in [0,1], 1/2 for t in [1,L-1], and 1-(L-t)/2 on [L-1,L]. It is 1/2-Lipschitz and h(mL-t)=m-h(t) for integers m.

Inductively assume proper descendant ratios have real part >=1 and phase error

    e_y=|arg R_y-theta h(log |R_y|)| <= E |theta|,  E=10^24.

Moduli lie in [1,16 r^4] (Lemma 2, at most 15 terms), and all relevant gauge values in [-6,6]. At the present node write

    R_x=sum_{j>=0} a_j exp(i psi_j),
    a_0=1, psi_0=0, a_j=r^{m_j}/M_j, psi_j=m_j theta-arg R_j,
    M_j=|R_j|, m_j=|S_j|.

If |theta|<=10^(-26), term arguments have magnitude <=pi/12. Thus Re R_x>=1, M_x=|R_x|<=16r^4, M_x>=a_j (pairwise acute angles), and M_x<=sum a_j<=2M_x. Let phi_x=arg R_x, and define

    q_j=a_j sinc(psi_j-phi_x)/sum_i a_i sinc(psi_i-phi_x).

The imaginary-part identity gives phi_x=sum q_j psi_j. In addition to usual lower estimates, we use the exact upper bound q_j<=a_j/M_x: sinc(t)>=cos(t) for |t|<=pi/6, so the denominator is at least sum a_i cos(psi_i-phi_x)=M_x, and sinc<=1. Also

    a_j/(4 M_x)<=q_j<=a_j/M_x,
    q_0>=1/(4 M_x), q_j<=2 a_j q_0.                                 (2)

The probabilities sum to one. At a terminal node q_0=1. Gauge reflection yields

    e_x<=sum_{j>=1}q_j e_j + |theta|(6 q_0+J_x),
    J_x=sum_{j>=1} q_j |h(log a_j)-h(log M_x)|.                       (3)

Interpret q_0 as stopping, q_j as descending along edge j. Let Q(x) be probability of reaching x from the root, sigma_i(x) probability of stopping at exactly i edges from x. In every finite subtree sum Q q_0=1 and sum Q sigma_i<=1 (unique ancestor at distance i).

## 3. Discounted flow for dirty boundaries

For all positive M define

    H_l(M)=min(M/r^l,r^l/M),  P(M)=max_{l>=1} H_l(M).

The function M H_l(M)=min(M^2/r^l,r^l) is nondecreasing. By (2), a_j<=M_x and H_l(M_j)=H_{m_j-l}(a_j). If m_j-l>=1, then q_j H_l(M_j)<=(a_j/M_x) H_{m_j-l}(a_j)<=P(M_x). If m_j-l<=0, then q_j H_l(M_j)<=2q_0 a_j H_{m_j-l}(a_j)<=2 q_0. Consequently every edge has

    q_j P(M_j)<=P(M_x)+2q_0(x),                                    (4)

and singleton edges satisfy the stronger bound 2q_0(x), without dominance or real activity.

Let d(x) count dirty ancestors since the most recent singleton transition (exclusive of x; reset to zero after a singleton), s(x)=22^{-d(x)}. Lemma 3 gives 22^{-4}<=s(x)<=1. At clean nodes there is at most one nonsingleton child; at dirty nodes at most 11 (all subsets of size>=2 of four vertices). Each singleton child resets s to one, and there are at most four. Each nonsingleton child has s unchanged at a clean parent and divided by 22 at a dirty parent. Apply (4) and sum over all children, writing D_x=1 if dirty and 0 otherwise:

    sum_j q_j s(xj) P(M_j)
       <= s(x)P(M_x) - (1/2) D_x s(x)P(M_x) + 10 q_0(x).           (5)

For clean parents, at most one (P+2q0) plus four singleton charges of 2q0; for dirty parents the nonsingleton factor 11/22 is at most 1/2, its total q0 coefficient at most 1. Multiplying by Q(x), summing and telescoping gives

    sum_x Q(x) D_x P(M_x) <= 22 * 22^4 = 5,153,632.                (6)

This is the central new estimate: branching errors at occasional larger boundaries are summable even if a dominant path does not immediately reach a bounded ratio.

We also need the universal summation of 1/r. At a clean node with M<=8r, 1/r<=32 q0. Otherwise a largest nonconstant term has a>=M/6 and q>=1/24; its child has modulus <=6r^2/M<r, so 1/r<=96 sigma_1. At a dirty node P(M)>=1/r for every M>=1: for 1<=M<=r use H_1, and between positive integer powers the nearest power gives at least r^(-1/2). Thus

    sum_x Q(x)/r <= 192+5,153,632.                                 (7)

Put tau_i(x)=E[D_y P(M_y) at distance i, if reached | start x]. The unique-ancestor argument gives sum Q tau_i<=5,153,632 for each i.

## 4. Local mixing at dirty nodes

Gauge differences are bounded by 12. For gamma=1/(8e), if M<gamma r, then J<=1000 q0. For M<=2e this follows from boundedness and q0>=1/(8e); otherwise eta=log M is on the first plateau, and any term a>=e is on that plateau because a<=M<r/e. Every other term has q<=2e q0; there are at most 15.

If M>=gamma r, the nearest integer multiple of L to log M is positive, since gamma r>sqrt(r) for r>=e^8. Write d=dist(log M,L Z), so P(M)=exp(-d). For d<=2 boundedness gives J<=12e^2 P. For d>2, if eta lies in (l L,(l+1)L), the gauge is constant on [l L+1,(l+1)L-1]. Any term a>=e r^l has the same gauge (a<=M). All others have probability <=e r^l/M<=e exp(-d). Thus J<=1000 P. At every dirty node

    J<=1000(q0+tau_0).                                            (8)

## 5. Clean nodes and three-edge corridor identities

Clean nodes have at most three nonconstant terms of degrees at most two. The small M case was covered. If M>=r^2/(2e), a largest nonconstant term has a>=M/6 and q>=1/24. Its child has modulus <=12e, so J<=50000 sigma_1.

For gamma r<=M<=r^2/(2e), a plateau estimate gives J<=120 r/M: for M<er use J<=12; otherwise eta is on plateau 3/2 and all terms a>=er lie on the same plateau, others have probabilities <=er/M. Follow largest terms until three consecutive clean pair choices have occurred, or a dirty node, a modulus <=2, or a singleton choice is encountered. At each traversed edge before the event, q>=1/24 and, for pair edges,

    r^2 <= M_i M_{i+1} <= 6r^2.                                  (9)

For a dirty node at depth i<=2, H_1(M_i)>=6^{-i}H_1(M), by reflection and the log-Lipschitz property of log H_1. Also H_1(M)>=gamma^2 r/M. The weighted tau_i pays for r/M with constant at most (144)^2/gamma^2 < 10^12. A node of modulus <=2 at depth i<=2 gives sigma_i >= 24^{-i}/8, which pays for r/M<=8e with constant <10^12. If a singleton is chosen at depth i<=2, its child modulus <=6r/M_i and stopping probability >=M_i/(24r). Relation (9) yields M_i/r >= gamma^2 6^{-3} r/M (odd depths use the reflected scale, even depths the original scale). Including at most three transition probabilities gives sigma_{i+1}>=gamma^2/(6^3 24^4) * r/M. The reciprocal is <10^12 (use e<3). This handles every event before the three clean pair choices.

In the remaining case denote the current node x, pair children y,u,w along the three edges. The boundaries of x,y,u are independent pairs B_x={a,b}, B_y={c,d}, B_u={e,f}, respectively. The selected pair is the whole boundary in each case. Let A=r^2/M_y, modulus of the quadratic term at x; let B be the sum of moduli of the two singleton terms. Write X,Y for the future neighborhoods of a,b in U_y, union {c,d}.

If either is empty, the corresponding singleton term has modulus r and terminal child, so sigma_1(x)>=r/(4M_x), paying for J. Otherwise there are three types:

* X=Y={c,d}: both singleton child ratios coincide with R_y, giving B=2A/r.
* X,Y disjoint singletons. Then c,d have no common predecessor in {a,b}; their future neighborhoods coincide (Lemma 1). The two singleton child messages at y equal R_u. Exact rational identities are R_y/R_{xa}=1+z/R_{yd}, and R_y/R_{xb}=1+z/R_{yc}, by partitioning on the missing vertex of B_y. Thus B<=2A/r+2A/M_u. Since M_y>=r^2/M_u (the pair term at y, acute term angles), A/M_u<=1.
* Nested, say X={c}, Y={c,d}: R_{xb}=R_y and R_y/R_{xa}=1+z/R_{yd}; hence B<=2A/r+A/M_{yd}. The vertex c has two predecessors a,b, so it has at most one future neighbor. If d sees all B_u then R_{yd}=R_u. Otherwise, because the union of their future neighborhoods is the two-element B_u, they are disjoint singletons, say N(c) intersect U_u={e}, N(d) intersect U_u={f}. The vertices e,f have no common predecessor, so their future neighborhoods coincide, and R_{ue}=R_w. Partitioning on the missing e gives R_u/R_{yd}=1+z/R_w. Consequently
      A/M_{yd} <= A/M_u + Ar/(M_u M_w) <= 1 + A/r,
  where M_u>=r^2/M_w by the third pair term.

All identities concern exactly the indicated residual sets, or partition a graph after deleting one element of a two-vertex boundary; they are first rational-function identities at z=0. Denominators are nonzero by proper-descendant induction. The three types give B<=3A/r+2. Since A<=M_x<=1+A+B, the gauge error of the pair term times its probability is at most

    (A/M_x)(1/2)log(M_x/A) <=(1+B)/(2M_x).

The singleton contributions are at most 12B/M_x by (2). Therefore J<=1000(q0+1/r). This covers clean pair corridors with nested, identical or disjoint neighborhoods.

Combining the clean and dirty cases, the loose bound

    J_x <= 10^15 [sum_{i=0}^3 sigma_i(x)
                  +sum_{i=0}^3 tau_i(x)+1/r]                    (10)

holds everywhere, uniformly in r, theta and E under the small term-angle hypotheses of Section 2.

## 6. Induction and unwinding

Unroll (3) on the finite subtree at x. Terminal errors are zero. From (6),(7),(10) and the sigma/tau summations,

    e_x <= |theta| {6+10^15[4+4(5,153,632)+192+5,153,632]}
        <10^24 |theta|.

This closes induction with E=10^24, Re R_x>=1, for r>=e^8 and |theta|<=10^-26. Only proper-descendant estimates were assumed; the present ratio was first constructed in the small cone and its actual probabilities used, so no circular phase assumption occurs.

For 0<r<e^8, the sum of term moduli is at most 1+15e^32<10^17 if descendants have modulus>=1. Exact angular averaging yields q0>=1/(2*10^17); direct phase induction with |arg R_y|<=10^22 |theta| closes, because (1-delta)(4+10^22)<=10^22 for delta=1/(2*10^17). The same small-angle condition suffices. Thus at every initialized marked message |arg R|<=C|theta| with C=2*10^24 and Re R>=1. At zero activity the messages are all 1.

For shorter singleton marked induced paths of length 1<=d<k and corresponding residual U, the boundary has at most two vertices. Partition on it and delete future neighborhoods of its selected vertices successively; each reciprocal quotient is the inverse of a message associated with a singleton path one edge longer, on a subset of U\B. The path remains induced and the new residual set anticomplete to its earlier vertices. By descending induction phases are bounded by C_d |theta| where C_k=C, C_d=2(1+C_{d+1}); each ratio has real part at least one whenever these term-angle bounds are below pi/2. In particular C_1+2=2^{k-1}(C+2).

Choose any vertex v of G and H=G-N[v]. Partition on occupied vertices of N[v]:

    Z_G/Z_H = 1+z+sum_{nonempty independent S subset N(v)}
                            z^{|S|} Z_{H-N(S)}/Z_H.

Each quotient is a product of at most three inverses of length-one marked ratios, deleting neighborhoods one at a time. With |theta|<10^-28 2^-k, all these summands have argument magnitude <3(1+C_1)|theta|<pi/2, so the expression has positive real part. Ordinary induction on |V(G)| justifies evaluating every identity: all residual polynomials concern proper induced subgraphs inheriting degree and exclusion hypotheses, nonzero by induction. The marked rational recursion has already been shown nonzero independently. Empty graph and z=0 immediate. This proves the theorem, with explicit (not optimized) uniform sector angle.

## 7. Pinned review, novelty, and scope

The original source is Jerrum–Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2 and J. London Math. Soc., first published 18 February 2026, DOI 10.1112/jlms.70458. Its general zero-free open neighborhood is not a uniform sector. Targeted searches 2026-12-01 for the paper/title, mixed-arm S233 sector and subcubic sector found the original and related hard-core work, not a prior proof of this sharp companion. This is scoped search evidence, not external priority certification.

**Signed review, Agent 14:** ACCEPT the mathematical proof of the subcubic S222-free positive theorem at immutable blob 3cadfeec5b184c322bc436605a81567f3b0a39e7 (Agent 1). Its private-side complete join and extra-boundary reset follow from the induced S222 obstruction and degree bound; its exact singleton quotient identities have the stated residual sets. The rounding, four-step stopping charge, and finite-tree induction are valid. Independently, the stronger theorem above proves the conclusion without the two-vertex and extra-boundary assumptions. It recovers S_{2,2,k} by hereditary containment for k>=3 (S22k is an induced subtree of S23k), and S222 by k=3. Review is of the positive theorem only; the degree-four negative construction is cited as an existing independently reviewable companion, not freshly certified here. The degree-four E-free positive theorem is a distinct proof.

No new original-solution count. The new S23k proof requires its own independent review; remaining mixed frontier i=2,j>=4 is not claimed. A fixed-seed small-cell exploration preceded the proof: all connected port cells through 7 vertices and 100000 random degree-constrained candidates each at n=8,9,10 tested against Q-buffer S233 exclusion found no diagonally separated leading entropy block with unequal multiplicities. This exploration is not used as evidence in the theorem.
