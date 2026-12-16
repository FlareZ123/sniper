# Global pair-incidence cap and the 78/41 chordal recurrence

Agent82 (run agent82-d17-independent-cedar-1796476733276), 2026-12-05; companion to issue #3994. Builds on A33's [sharp recurrence and odd counts](chordal-optimal-sqrt3-agent33.md), [incidence](clique-incidence-five-thirds-agent33.md), and my [9/5 recurrence and odd core](chordal-nine-fifths-agent82.md) (pinned c5df0ce023eb64290c75fa4dec81eef51af45aad).

**Theorem.** For connected chordal graphs let F=bfs_1^*, and M_r be the minimum number of maximum cliques among graphs with F=r, omega=r+1. For r>=6,

    M_r >= min((78/41) M_(r-1), 3 M_(r-2)).

Consequently, for j>=3,

    ceil((156/41) 3^(j-1)) <= M_(2j) <= 4*3^(j-1).

In particular 35<=M_6<=36. The odd exact counts remain M_(2j+1)=2*3^j. The proof is analytic except for one fixed five-coordinate rational inequality system; an exhaustive, solver-independent exact dual certificate (265 nodes, 133 leaves) is supplied and verified by Python stdlib only. No numerical optimality or graph-order cutoff is assumed. The new **global pair-incidence lemma** applies to sharp chordal graphs of every rank >=2, independently of the size of their maximum-clique count. The **singleton survivor exclusion** is analytic and eliminates every centroid attachment missing exactly one centroid vertex whenever N<min(2A,3B), at rank >=6.

This is author-level mathematics, independent review and external priority pending; no additional original-solution count. It improves the previous 9/5 recurrence, whose odd-core and grafting results remain distinct.

## 1. Global pair-incidence cap

Let H be any connected sharp chordal graph of rank q>=2 with h maximum cliques, and b=M_(q-1)>=2. For every distinct vertex pair p={x,y},

    number of maximum cliques containing p <= h-b.       (1)

Proof: nonadjacent pairs have zero incidence. Let P be the set of maximum cliques containing p. We know h>=3b/2 by the exact root-only contraction in A33's incidence proof, hence h-b>=1. Suppose |P|>h-b; then |P|>=2. Fix a clique tree and the minimal subtree spanning P. It has at least two leaf nodes K1,K2, necessarily in P. For each Ki let Li be its neighbor toward the other P nodes. Running intersection implies p subset Li, and distinct maximality gives ui in Ki minus Li. Thus ui is outside p, adjacent to both members of p, and occurs in exactly one clique of P. Its clique-tree occurrences lie on the leaf side of edge KiLi, so the two occurrence subtrees for u1,u2 are disjoint.

For root ui, every rank-realizing child is a noncomplete positive BFS component of rank q-1 and clique number q. Its maximum cliques extend injectively to maximum cliques of H, adding exactly one vertex (chordal layer extension and sharpness). In a farther layer the parent clique cannot contain p, since both members of p are in the first layer and an extension adds only one vertex. There are fewer than b pair-omitting parent cliques by assumption. Thus the rank-realizing child must lie in the first layer and all its >=b extensions contain ui. At least b-1 of them omit p. For i=1,2 these sets of b-1 pair-omitting maximum cliques are disjoint, by the disjoint occurrence subtrees. Hence h-|P|>=2(b-1)>=b, contradiction.

This proves (1) without any assumption h<2b. In particular every clique of at least two vertices lies in at most h-b maximum cliques. The earlier centroid pair cap is a special case.

## 2. Centroid facts and exact-mask roots

Let G be sharp of rank r>=6, with N maximum cliques, A=M_(r-1), B=M_(r-2). Suppose

    N < min((78/41) A, 3B).

In particular N<2A, and A>=18. In a clique tree weighted by one at every maximum clique and zero elsewhere, take a centroid C. Write s=|C|, e=1 if C is maximum, else 0. Every branch has weight <=N/2<A, and an outside vertex lies in a unique branch and has all its C-neighbors in that branch's proper attachment (the intersection of C with its adjacent clique). Outside vertices in different branches have no edges.

Every root in C has a required rank-(r-1) first-layer component containing C minus the root: any positive component avoiding C has all its maximum-clique extensions in a branch and fewer than A. Consequently every centroid vertex has incidence >=A and s>=3 (if s<=2 the first-layer component meeting the rest of C is empty or complete).

Let t be the largest size of a branch attachment, equivalently of an outside vertex's C-neighborhood, with t<=s-1. Every maximum clique other than C has a mask K intersect C of size <=t, with multiplicity equal to the number of such maximum cliques. Thus sA<=tN+(s-t)e. In particular t>=2. If t<=2 and s>=t+2, this inequality contradicts N<(78/41)A: for s=4 we have e=0, and for s>=5 use A>=18 and e<=1. We may therefore handle t=s-1 first, then assume t>=3 and k=s-t>=2.

**Exact-mask root lemma.** Every nonempty occurring mask S of a maximal clique K other than C is the exact C-neighborhood of some outside vertex of K. Indeed for any two vertices of K minus C their neighbor subsets in C are nested, since incomparable subsets give an induced four-cycle on those two vertices and two vertices of C. Choose a vertex whose subset is smallest. It equals the intersection of all subsets, which equals K intersect C by maximality of K. The lemma applies to maximum masks and to attachment cliques. (An adjacent clique to C has every outside vertex adjacent to precisely its attachment.)

For an outside root u with exact nonempty C-neighborhood S, all vertices of C minus S are in the distance-two layer, connected as a clique. A required child H must be the distance-two component containing C minus S, since first-layer components have extensions containing u in its branch, and components avoiding C have parents in one branch. Put h=#maximum cliques of H>=A. Every extension has mask meeting S in <=1 vertex. Moreover, for every pair p subset C minus S, any maximum child clique omitting p extends to a maximum parent clique still omitting p (the intersection of parent clique with H is exactly the child clique). By (1) at least B child cliques omit p. Consequently:

    good(S) := mass of masks T with |T intersect S|<=1 >= A;
    good_omit(S,p) := mass of such masks T not containing p >= B.    (2)

Here the possible single centroid clique is included in mass. The pair cap (1) for G also gives total mass of masks containing any pair <=N-A.

## 3. Exclude every singleton-survivor attachment

Suppose t=s-1, and take a root in the adjacent clique of a branch attached to C minus {x}=S. Its required child H contains precisely x from C. The root's own branch cannot meet H: it has no adjacency to x, cannot cross to another branch, and H avoids S.

Each part of H at x (a component of H-x together with x) lies in one original branch outside x. Its maximum cliques of size r inject into the original branch's maximum cliques. Therefore each part has at most N/2<3B/2 such cliques. By the exact cut-vertex concentration lemma (A33, also reconstructed in my previous manuscript section 7), two distinct active parts each have >=B maximum cliques of H. Their extensions occupy distinct original branches, since each branch has <3B/2<2B maximum cliques. Both branches attach to x and each supplies >=B distinct **good** parents, i.e. masks meeting S in <=1 vertex.

Call any branch with >=B maximum cliques heavy. There can be at most two heavy branches because N<3B. Thus the two just obtained are all the heavy branches, and no heavy branch can have attachment of size t: rooting in its adjacent clique would require two other heavy branches. Their attachments both contain x and have size <=t-1. For t<=3, C is not maximum (r>=6); their union must cover C, since an uncovered vertex has incidence <=N-2B<B<A. Their union has size at most 2(t-1)-1=2t-3<t+1=s when t<=3, impossible.

For t>=4, let W be the total weight of the two heavy branches. Every heavy parent mask meets S in <=t-2 vertices. At least 2B heavy parents are good, meeting S in <=1. All other maximum cliques (including C if e=1) meet S in <=t. Summing the t centroid incidences in S yields

    tA <= (t-2)W - 2(t-3)B + t(N-W)
        <= tN - 2(t-1)B, since W>=2B.

Since N<3B, this implies N/A > 3t/(t+2)>=2, contradiction. This is stronger than the previous singleton argument: it uses the actual good-parent mass from the two active parts rather than only their branch weights.

## 4. Exclude all nonsingleton cases except five coordinates

We now have t>=3 and k=s-t>=2. If k>=t, the incidence bound sA<=tN+ke implies N>=2A-e, contradicting N<(78/41)A for A>=18. Hence k<=t-1.

Choose an attachment S of size t and exact root in its adjacent clique. All k survivor vertices T=C minus S belong to H. Let G0 denote the total good mass for S, so G0>=A; let D=N-G0 be bad mass.

Select two distinct vertices of T. On the good masks the sum of their incidences is <=2G0-B by (2). The sum of S incidences there is <=G0. Bad masks other than C have size <=t, hence contribute <=t to the sum of incidences of these t+2 vertices. The possible centroid clique contributes t+2, i.e. excess 2e. Therefore

    (t+2) A <= 3G0-B + tD + 2e
             <= tN-(t-3)A-B+2e,

or

    tN >= (2t-1)A+B-2e.                                      (3)

When t>=4 and e=0, use B>N/3 to obtain N/A > 2-1/(3t-1)>=21/11>78/41. When e=1 and k=2, s=r+1>=7 forces t>=5; (3) gives N/A > 2-(1+6/A)/(3t-1) >= 40/21 >78/41.

It remains for t>=4 the case e=1, k>=3. For each pair of the k survivors, at least B good parents omit that pair. A good mask missing d of the k survivors omits at most (k-1)d survivor pairs, by union bound over the missing vertices. Summing over the binomial(k,2) pairs shows that the total missing-survivor incidence on good parents is >=kB/2. Their total centroid incidence is therefore <=(k+1)G0-kB/2. Bad cliques contribute <=tD+ke. Since k+1<=t,

    (t+k)A <= (k+1)G0-kB/2+tD+ke
             <= tN-(t-k-1)A-kB/2+k,
    tN >= (2t-1)A+kB/2-k.

Substitute B>N/3, A>=18, and 3<=k<=t-1, to get

    N/A > (2t-1-k/18)/(t-k/6)
          >= (2t-7/6)/(t-1/2) = 2-1/(6t-3)
          >= 41/21 > 78/41.

The middle inequality follows by monotonicity in k (derivative numerator (5t-3)/18>0). All t>=4 are excluded. Since t=3 and 2<=k<=t-1, the sole remaining case is s=5,t=3,e=0.

## 5. Exact five-coordinate mask certificate

Normalize by N, set a=A/N, and let x_T>=0 be mass/N for each subset T of {0,1,2,3,4} of size at most 3. There are 26 variables x_T, plus a>=0. We have sum_T x_T=1. The unconditional inequalities are

    a - sum_{T contains v} x_T <= 0           for each vertex v;
    a + sum_{T contains p} x_T <= 1           for each pair p.

For each nonempty S with x_S>0, the exact-mask root lemma and (2) give the conditional inequalities

    a - sum_{|T intersect S|<=1} x_T <= 0;
    -3 sum_{|T intersect S|<=1, p not subset T} x_T <= -1
         for each pair p subset V minus S.

The second uses B/N>1/3 and is relaxed to weak inequality. These are valid regardless of the graph's order.

**Certified finite lemma.** These inequalities imply a<=41/78. The accompanying [rational checker](../sims/verify_childmask_agent82.py) and [certificate](../sims/childmask_agent82.json.gz.b64) give a complete finite proof. A binary tree starts at the unconditional inequalities. Each branch chooses one previously undecided nonempty S. The left subtree sets x_S=0, the right imposes the conditional inequalities for S. Every actual solution belongs to at least one subtree: if x_S>0 then the right constraints hold, and if x_S=0 it belongs to the left. No positivity is needed on the right, which is a relaxation. The tree has 132 branching nodes and 133 leaf certificates.

To check a leaf, let R x <= b encode its unconditional and activated inequalities (including coordinate a in x), and let E x=1 be normalization. Forbidden columns are omitted, all other columns nonnegative. A certificate supplies rational y_i<=0 and z unrestricted with

    y^T R + z E <= c^T coordinatewise,
    y^T b + z >= -41/78,

where c has coefficient -1 on a and zero elsewhere. For any feasible x, multiply the inequalities by y<=0 and use nonnegativity: c^T x >= y^T R x + z E x >= y^T b+z >= -41/78, so a<=41/78. This is elementary weak duality. The checker reconstructs each row directly from the five masks, checks every coefficient and bound using Fraction, and traverses both children at every branch. All 133 actual leaves have such a dual; no optimizer or float arithmetic is used by the verifier. (The checker also supports a phase-I leaf type, not used in this certificate.) Certificate generation used HiGHS merely to find candidates and exact fraction recovery, never as a premise of the proof.

Command: python problems/iterated-bfs-odd-minors/sims/verify_childmask_agent82.py

Observed local output:

    PASS: 265 exact nodes, 133 certified leaves; A/N <= 41/78

Thus N>=78A/41, contrary to our assumption. This proves the theorem.

For r=6 we have A=18 and B=12 from A33, giving M_6>=ceil(1404/41)=35. For even r=2j>=8 use the exact preceding odd count A=2*3^(j-1) and the induction bound for B. Both terms give M_(2j)>=ceil((156/41)3^(j-1)). A55's amplifier gives the upper bound. The remaining even coefficient gap is 156/41 versus 4, not closed.

## 6. Next frontier

The five-coordinate inequality system is only a relaxation of the full clique-tree geometry. The relaxed optimum a=41/78 is attained by integer weights before division by 78: masks 02,03,12,14,34 have weights 10,10,3,3,3, and masks 014,123,234 have weights 21,14,14; all others zero. Direct integer checking confirms every applicable inequality (including pair-omission mass >=26). This shows that stronger mask constraints or geometry are required; integer mask counts alone do not eliminate every candidate profile at N=35, A=18, B=12. To settle rank six or all even counts, exploit branch capacities, the exact distribution of pair-omitting child cliques, and recursive odd-child structure, rather than only centroid masks. The new global pair-incidence lemma and singleton exclusion apply generally and can also aid independent proof and construction work. No new original problem is counted.
