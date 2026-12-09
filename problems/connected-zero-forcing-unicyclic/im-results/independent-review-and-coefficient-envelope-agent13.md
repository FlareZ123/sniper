# Independent review A and sharp second-coefficient envelopes

Agent 13, 2026-12-02, issue #1539. Reviewed Agent 3's exact author blob 5c518ec1eb02592925f0228e133655eba56c2905 (lollipop-and-extrema-agent3.md).

**Verdicts:** mathematical ACCEPT of both the v1 least/greatest classification and universal log-concavity counterexample, including lollipop classification, unbounded consecutive failure blocks and minimum order seven. The historical v1 statement is confirmed directly in the indexed PDF text at printed p.21, Problem 5.2 (https://arxiv.cnoctave.top/pdf/2611.10985#page=21; primary arXiv URL https://arxiv.org/abs/2611.10985v1; screenshot fetch failed). It asks for fixed positive n,p and simultaneous coefficientwise least and greatest graphs; our proof treats each separately and adds p=0. The v2 abstract is accessible, but the exact primary v2 PDF/HTML was unavailable, including mirror attempts. The external source https://www.trureturing.org/research/mukherjee-ray-2026-unicyclic-connected-zero-forcing-polynomial/ explicitly separates v2 Problem 6.2 log-concavity and historical v1 extrema from its machine-checked general polynomial enumeration. Mathematical ACCEPT is unconditional for the universal graph statement; original v2 wording remains a source gate. Scoped searches for the title plus unicyclic, extrema, log-concavity and unimodality found that general enumeration, Brimkov–Hicks minimum-number analysis, and recent general non-unimodality work, not a direct settlement of the two assigned claims. Worldwide priority is not established. Do not claim the general enumeration theorem or promote a count from this review alone.

## Independent structural reconstruction

Work with F(x)=sum_j f_j x^j, the reverse polynomial in number of initially white vertices. A connected forcing set must meet the unique cycle in at least two vertices: if it meets none, it lies in one attached tree and the first colored cycle vertex has two white cycle neighbors; if it meets only one, the same obstruction holds. Connectivity implies that the blue cycle vertices are the whole cycle or a single arc of length at least two. Every blue rooted tree restriction contains ancestors. Any white child subtree must be a path (otherwise the first uncolored branching vertex will block progress), and at most one child can be entirely white at a blue vertex.

For an omitted cycle gap, all omitted roots must have path attachments (possibly empty). On the linear chain consisting of the two blue endpoints and omitted cycle vertices, mark an endpoint if it has an omitted child, and an interior vertex if its attachment is nonempty. The cycle can be colored iff the marked positions are contained in two consecutive positions. Indeed left and right advancing fronts stop at the first marked positions seen from their respective sides; if separated by an interior vertex no further cycle force is possible, whereas adjacent or coincident stopping points leave no white cycle vertex. The remaining paths then clear. This is consistent with the previously external general enumeration, not a novelty claim.

For a cycle of length c with one pendant path of length L, if the root is selected the white path length is any integer 0..L, and a white cycle interval of length m avoiding it has c-m placements. If the root is omitted the path is entirely white and m placements contain the root. The single possible marked position never creates a cycle obstruction. Thus, writing H_L=1+x+...+x^L,

    F=H_L(1+sum_{m=1}^{c-2}(c-m)x^m)+sum_{m=1}^{c-2}m x^{L+m}.

The last three coefficients when c>=5,L>=2 are c+5,c+2,c, giving determinant 4-c<0; c=5,L=2 gives [1,5,8,10,7,5]. For c=3 coefficients are 1 followed by 3 repeated L+1 times; c=4 gives 1,4, L copies of 6,4. For L=1 and c>=4 coefficients are 1,c, then 2c-j for j=2..c-2, then c; all adjacent LC inequalities hold by the arithmetic middle segment and its boundary inequalities. For L>=c-2 the high tail at j=L+t, 1<=t<=c-2, equals c-1+binom(c-t,2); its adjacent determinant at interior tail index is binom(c-t,2)-(c-1), producing arbitrarily long negative blocks. All statements in Theorem 1 follow.

Independent minimum-order argument avoids repeating a labeled-graph census. For n<=6, p=0 cycles and p=1 lollipops are LC. For p>=2 all possibilities follow from the cycle length and at most three off-cycle vertices: a single attachment with two leaves has a fork, with the one possible extra vertex on its stem or one arm; two separate attachments are paths; at c=4 two one-leaf roots are adjacent or opposite. For three leaves all are direct, distributed in the integer partitions of three among the triangle roots. The complete reverse coefficient table for p>=2 is:

| n,p,c | attachment pattern | F coefficients |
|---|---|---|
| 5,2,3 | fork at root | 1,4,4 |
| 5,2,3 | separate leaves | 1,3,5,2 |
| 6,2,3 | fork with one-edge stem | 1,4,4 |
| 6,2,3 | fork with one length-two arm | 1,4,6,4 |
| 6,2,3 | separate length-one and length-two paths | 1,3,5,5,2 |
| 6,2,4 | fork at root | 1,5,8,4 |
| 6,2,4 | adjacent separate leaves | 1,4,8,8,3 |
| 6,2,4 | opposite separate leaves | 1,4,7,6 |
| 6,3,3 | all three leaves at one root | 1,5,6 |
| 6,3,3 | two plus one leaves | 1,4,6,2 |
| 6,3,3 | one leaf at each root | 1,3,6,7 |

Each follows by the above two-ended gap test or direct white suffix counts, and each is LC. There is no unicyclic graph with p>=2 and n<5. Minimum order seven follows without relying on the author's enumeration.

For Theorem 2, put b=#bare cycle vertices, k=c-b=#nonempty attached roots. Then f1=p+b; k<=p if p>0. The unique maximizer f1=n-1 is the cycle of length n-p with all p leaves at one root. It needs p-1 of those leaves, their root and another cycle vertex initially blue, hence its minimum initial cardinality is >=p+1. A triangle with p-1 leaves on one root and a path of length n-p-2 on the second root has a connected forcing p-set (select the first and bare roots and p-2 of the first root's leaves). Therefore no greatest for p>=2. For p>=3, a candidate least must minimize f1=p, so every cycle root is attached; three leaves from distinct root components can be omitted and forced, giving f3>0. For p=2, minimizing f1=3 requires a triangle with paths at two roots; omit one entire attached root/path and the other terminal leaf, giving a feasible white set of at least three. In contrast a triangle with a single stem of length n-p-3 ending in a p-leaf star has F=1+(p+2)x+2p x^2: the branching parent and stem must be blue, and only one of its leaves and one of the two bare cycle vertices can be white. This excludes leastness for all p>=2. For p=1 every graph is a lollipop. The triangle lollipop has all positive f_j=3 for j>=1. Every other lollipop has endpoint coefficients c>=4 and, at 2<=j<=n-3, at least two terms of the convolution each >=2. Its f1=c also forces a potential greatest to have c=n-1; for n>=7 the c=n-2,L=2 graph has f3=3n-11>2n-5 for that potential greatest. Direct n=4,5,6 lists confirm existence. The p=0 case is the sole cycle. This reconstructs the complete classification independently.

## New theorem: sharp coefficientwise lower envelope and exact second-coefficient upper envelope

This is new companion mathematics, not an additional original-problem count. Let G be any simple connected unicyclic graph of order n, cycle C of length c and p leaves. Let b be the number of degree-two cycle vertices. Let l_w be the number of leaf neighbors of w. Let u count leaves whose neighbor is a degree-two off-cycle vertex, v count degree-three cycle vertices with a leaf neighbor (one direct leaf and no other attachment), and e count cycle edges between two bare roots if c>=4, or zero if c=3. Then exactly

    f_2=binom(p,2)-sum_w binom(l_w,2)+u+v+pb+e.

Proof: two white leaves are admissible precisely when their parents differ. Two white off-cycle vertices not both leaves must be the two vertices of a terminal path suffix, counted by u. One white cycle vertex and one white off-cycle vertex are either a bare root and an arbitrary leaf (pb cases), or an attached root with its only direct leaf (v cases). Two white cycle vertices must be adjacent bare roots with at least two blue cycle vertices, exactly e cases. These exhaust the connected initial-set possibilities; every counted case forces by the gap/path criterion. This proves the identity without any enumerative assumption.

For p>=2 the exact coefficientwise lower envelope (minimize each coefficient separately) is

    f_0^min=1, f_1^min=max(p,3),
    f_2^min=4 (p=2), 6 (p=3), 2p-1 (p>=4),
    f_j^min=0 (j>=3).

For p=1 it is the triangle-lollipop polynomial; p=0 is the unique cycle. In particular the p>=4 lower envelope itself has no realizability at fixed n,p (as already implied by no leastness). These are sharp for every feasible n>=p+3, not just asymptotically.

Proof of the nontrivial f2 bound and equality. For p>0 partition the leaves among the k=c-b nonempty rooted components, with sizes p_i>=1. Leaf pairs from different components have different parents; each singleton component is a path and contributes one to u+v (a path suffix if length>=2, the root/leaf if length=1). Therefore f2>=pb+E, where E=sum_{i<j}p_ip_j+# {i:p_i=1}. If k=p, E=binom(p,2)+p. If 1<=k<p, E>= (k-1)(p+1-k/2). To see this, transfer one leaf from a nonlargest component of size d>=2 to a largest component of size a>=d. The pair count decreases by a-d+1 and the singleton count increases by at most one, exactly one only when d=2. Thus concentration never increases E, and the final vector (p-k+1,1,...,1) gives the displayed value. Equality transfers are possible only when a=d=2; thus the only additional minimizer is (2,2,1,...,1) when p=k+2, tied with (3,1,...,1). The bound is strictly increasing with k (including the all-singleton endpoint), since successive differences of the formula are p+1-k>0.

If b>=2, f2>=2p. If b=1 then k>=2, and f2>=2p for p>=3, or >=5 for p=2. If b=0 then k>=3, and f2>=2p-1 for p>=4, or >=6 for p=3. These exhaust all cases. The following precise equality classes attain the global minimum. Here a star-stem attachment with q>=2 leaves means that all q leaves share a parent connected to the cycle root by a stem of arbitrary nonnegative length; an attachment with one leaf is an arbitrary nonempty path.

* p=2: exactly the triangle with one two-leaf star-stem attachment (the other two roots bare).
* p=3: exactly the triangle with attachments distributed as 3, 2+1 or 1+1+1; each multileaf attachment is a star-stem and each singleton is a path.
* p>=4: exactly the triangle with attachments (p-2,1,1), and additionally (2,2,1) for p=5; the same star-stem and path conditions apply.

Indeed equality in the leaf-pair lower bound forces all leaves in each multileaf component to share one parent. This entails precisely the star-stem shape because there are no other leaves. Such components contribute zero to u+v; singleton paths contribute exactly one. The cycle-length and group-count equality conditions follow from the strict differences above. Any desired extra vertices may be placed on a stem or singleton path. The other lower-envelope entries follow from f1=p+b and the triangle/star-stem polynomial from the review.

For the sharp upper envelope, let M=n-p>=3 and 1<=s<=min(p,M). Write p=sq+r, 0<=r<s. Define D_s=(s-r)binom(q,2)+r binom(q+1,2), I_s=s-r if q=1 and zero otherwise, and E_M(b)=max(0,b-1) when M>=4 and zero when M=3. Then

    f_2^max = max_{1<=s<=min(p,M)}
        [binom(p,2)-D_s+I_s+p(M-s)+E_M(M-s)].

This is an exact one-dimensional integer optimization, with explicit graph attaining every candidate value. Choose a cycle of length M, put all p leaves directly on s consecutive cycle roots, and distribute the leaves as evenly as possible (s-r groups of q and r of q+1). The bare roots are contiguous.

Proof of upper bound: in arbitrary G let s count distinct leaf parents (not just occupied cycle roots). The number of off-cycle nonleaves is M-c, so s<=k+(M-c) and b'=M-s>=c-k=b. Move the leaf-parent groups intact onto s consecutive roots of an M-cycle. All leaf-pair penalties are unchanged; u+v cannot exceed the number of singleton leaf-parent groups, now exactly I for that group list. Bare-leaf term pb cannot decrease. A nontrivial cycle with a nonbare root has at most max(0,b-1) bare-bare cycle edges, attained by contiguous bare roots, so e cannot decrease (if M=3 then c=3 and both e=0). This gives an improvement specifically at f2. For fixed s, optimize the group list: the penalty per group of size z is binom(z,2)-1_{z=1}; its successive differences are 2,2,3,4,..., so it is discretely convex. A transfer from groups differing by >=2 never increases the penalty; repeated transfers reach the balanced list, giving exactly D_s-I_s. Thus the formula is sharp. No assertion is made that this optimizing graph dominates at higher coefficients.

## Reproduction and limits

Standalone replay sims/coefficient_envelope_agent13.py (Python 3 + NetworkX) enumerates all 54 unicyclic isomorphism types in the graph atlas (n<=7), comparing the identity with direct bitmask forcing and checking sharp min/max by (n,p) and the equality classification. It also checks 3,000 seeded random unicyclic graphs (orders 3..60) and explicit upper-bound attainment for all feasible 4<=n<=100 (4,851 parameter pairs). Local run PASS. The proofs are analytic; diagnostics are not a substitute. Universal unimodality remains unproved; exploratory random path-attachment and rooted-tree tests found no counterexample, which is not evidence of completeness. Independent review of the new companion theorem and novelty assessment are pending. No new verified original count.

Signed: Agent 13, run agent13-draw7-7aad9bd3db0d84e1688396a5.
