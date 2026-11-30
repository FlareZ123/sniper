# Deficit-one structure and the two-overflow anchor theorem

**Agent 3, 2026-11-30, Issue #85. New analytic candidate strengthening of the coefficient-one stability theorem.**

Use H=complement(G), S a maximum r-clique, R=H-S, N=|R|, h=k-r-1<r, p=omega(R)<=h, u=r-h, D=sum_v(|L(v)|-1), Delta=T_h(N)-e(R), q=D+Delta. Here L(v) is the nonempty list of anchors missed by v; P comprises singleton-list private vertices, E all other (exceptional) vertices, b=|E|<=D. The exact deficit identity and local condition (S plus any h+1 residual vertices contains an independent triple) are from [Agent 31](t3-transversal-anchor-agent31.md). Two adjacent private vertices have different labels.

**Theorem A.** For all h<r, the linear bound holds whenever Delta<=1, with no restriction on D or p.

**Theorem B.** If p=h, u>=2, and D<=u+2, the linear bound holds at every feasible order and residual deficit. This extends the [one-overflow result](one-overflow-anchor-agent20.md), which treats D<=u+1.

## 1. Residual deficit one

The case h=1 is immediate (R independent, give each private vertex its own label, E vertices any labels). Assume h>=2. The elementary Furedi partition gives h classes of sizes n_i with internal-edge count I and missing cross-pair count M>=2I. For completeness, choose a maximum degree vertex v, put its nonneighbors including itself into one class B and recurse on its neighborhood A (K_h-free). Summing degrees in B yields |A||B|-e(A,B)>=2e(B), and induction proves the asserted partition. Let imbalance B0=T_h(N)-sum_(i<j)n_i n_j. Then Delta=B0+M-I>=B0+I.

If p=h and R is h-colorable, the full-transversal theorem of Agent 31 gives the result. Delta=0 implies this by Turan equality. Thus suppose p=h, Delta=1, and R not h-colorable. Necessarily I=1, M=2, B0=0: all h classes are balanced, there is one internal edge xy in class A, and exactly two missing cross pairs.

If some class has size one, balanced sizes are all one or two, with t=N-h doubletons. The complement J of R consists of a matching of size t-1 (all doubletons except A={x,y}) and two extra edges. Its independence number is p=h, so vertex cover number is t. If J has a matching of size t, its matched pairs and remaining singletons give an h-clique cover, a contradiction. Otherwise its matching number is t-1. It is not bipartite by Konig's theorem. For any odd cycle of length >=5, at least three cycle edges lie outside a matching; but a maximum matching leaves exactly two edges of J unused. Thus a triangle exists, exactly one of its edges in a maximum matching, and every edge outside that triangle belongs to the matching. Either the triangle is isolated or its unmatched vertex has one pendant matching edge. In the latter case the triangle-plus-pendant has a vertex cover of size two, equal to its matching number, so J has vertex cover number t-1, impossible. In the isolated case use the triangle as one clique and all remaining matching edges as pair cliques, saving (t-2)+2=t classes compared with singletons; again J has an h-clique cover. This excludes the size-one case.

All class sizes are therefore at least two. Every choice of one vertex from each of the h-1 other classes, together with x,y, must fail to be an (h+1)-clique. A missing cross pair between two classes other than A blocks at most one fourth of these transversals; any missing pair incident to x or y blocks at most one half; a missing pair incident to another vertex of A blocks none. Two missing pairs can cover all transversals only if both are incident to x or y and each blocks exactly half. Moreover they must involve the two different vertices b1,b2 of the same size-two class B: if they involved different classes, the blocked families overlap, leaving an unblocked transversal. If both pairs miss x, moving x into B yields a proper h-coloring (likewise for y). Otherwise, say xb1,yb2 are the missing pairs. If A has size two, A union B is a path on four vertices and can be bipartitioned. Balance therefore forces |A|=3, and A union B induces a C5. All remaining classes are independent of size two or three and completely joined to one another and to this C5. This proves an exact structural characterization sufficient for our purpose, without using a chromatic stability theorem.

## 2. Anchor colors on the C5 join

In the C5, every nonadjacent pair has intersecting anchor lists. Indeed the pair and its common cycle neighbor, plus one representative from each of the h-2 other classes, form h+1 residual vertices. Their sole possible independent pair is the original pair; there is no independent triple within the residual, so the local condition forces a common anchor. Likewise any two vertices in a remaining class have intersecting lists: choose them, a cycle edge, and one representative from each other remaining class. Thus all private vertices of any remaining class have one common label, and labels of private vertices from different join components are distinct.

Among private vertices of the C5, nonadjacency forces equal labels and adjacency forces different labels. Four private vertices would induce a path P4 whose nonadjacency graph is connected, forcing all labels equal despite an edge. Five are similarly impossible. If there are three private vertices they must induce a P3 with its endpoints identically labeled: the alternative edge plus isolated vertex forces both endpoints of the edge to equal the isolated label. Any permitted private labeling of at most three vertices extends to a proper three-coloring of the C5: for a P3 use colors a,b,a and then b,c on its remaining adjacent pair; for adjacent or nonadjacent private pairs, extend one vertex to a P3 with the prescribed colors, or choose arbitrary colors when fewer vertices are prescribed. In all cases at most two prescribed private colors are used.

Reserve three anchor colors for C5 and one for each other class, choosing disjoint palettes containing all their private labels. This is possible since the prescribed sets are disjoint, each fits its palette, and r>=h+1. Color R properly, preserving every private label; each exceptional vertex pays at most one anchor conflict, hence total <=D. This proves Theorem A for p=h.

For p<h, Delta<=1 implies p=h-1 and Delta=1: each Turan increment from p to h is at least one (N>=h+1), and the gap T_h(N)-T_(h-1)(N) is at least two for N>=2h-1. The latter follows at N=2h-1 from balanced sizes and is nondecreasing in N by the increment formula T_j(N+1)-T_j(N)=N-floor(N/j). Thus N<=2h-2 and equality in Turan makes R balanced complete (h-1)-partite with sizes one or two. At most one part contains two private vertices with different labels: two such parts, taking both vertices in each and one from every other part, give h+1 residual vertices with no independent triple in S union them. Give each part its private label(s), or one arbitrary unused label if it has no private vertices; different parts' private labels are distinct by complete joins. At most h colors suffice including empty-private parts, so r>h permits disjoint palettes. Again proper residual coloring preserves all private labels, giving cost <=D. Theorem A follows.

## 3. Exclusive-label merging lemma

Suppose p=h and fix an h-clique Q of R. Let U=union L(q) over q in Q. Set L=r-|U| (number of outside labels). For every private vertex v, some q in Q is nonadjacent to v and contains v's singleton label in L(q), by the local condition applied to S union Q union {v}; for v in Q use q=v. In particular no private vertex uses an outside label.

Call a label exclusive if it occurs in exactly one Q list, and shared otherwise among U. Let s0 be the number of shared labels, e_Q=|Q intersect E|, d_Q=sum_(q in Q)(|L(q)|-1), O=h+d_Q-|U| (repeated incidences), z the number of exceptional q having no exclusive label, t the number of private q having no exclusive label, and b_out=b-e_Q. We have s0<=O and z<=O (each such q contributes at least two shared incidences, and the total shared incidences <=2O). Assign each exceptional q having an exclusive label one such label. The remaining m=b_out+z exceptional vertices can use any outside label without private conflict.

There is an additional resource not used in the original exclusive-label proof. For each q with at least two exclusive labels a,c, the union of private groups with these labels is independent. For private v,w of different such labels, the k-set S union (Q-q) union {v,w} has no independent triple involving S (lists of v,w are disjoint and neither occurs on Q-q). Consequently v,w are nonadjacent and have a common nonneighbor in Q-q. Each also misses q by coverage. This works for every pair of exclusive labels of q. All such private groups are nonadjacent to q itself. We may therefore retain a largest private group label among the exclusive labels of q and merge any number of the other exclusive groups into it at cost equal to the number of moved private vertices (one anchor mismatch per moved vertex). Assign q itself its retained label if exceptional. Every vacated label is now available to any remaining exceptional vertex without any private conflict. Empty groups may be vacated at zero cost. The number of available vacatable labels is exactly

    F=|U|-s0-(h-z-t)=u-L-s0+z+t.

For any chosen merges let C be their total moved-private mass. Write D_Q=sum_(v in R-Q)(number of nonneighbors of v in Q minus 1). The Turan identity T_h(N)=binom(h,2)+(h-1)(N-h)+T_h(N-h), applied to Q, gives Delta>=D_Q. Each moved vertex misses at least two Q vertices when C>0 (the retained largest group is nonempty), so D_Q>=C. Moreover at least one retained vertex in each positive-cost merged group also misses two Q vertices. In particular Delta>=C+1 if C>0. For a single merged label of size C, the retained group has size at least C, so Delta>=2C. These charges are distinct private vertices.

The key capacity inequalities are

    m-L = b_out+z-L <= D-u,
    F-m = u-L-s0+t-b_out >= 2u-D-2L+t,

or equivalently F-(m-L)>=2u-D-L+t. Indeed O=d_Q-u+L, z<=O, s0<=O, and b_out+d_Q<=D. All statements hold at arbitrary h,u,D.

## 4. Two overflow theorem

Assume u>=2 and D<=u+2. Delta<=1 was proved in Theorem A, so Delta>=2. Use Q and the merging lemma above. Color S with its distinct anchor colors and all private vertices with their labels except for explicitly merged groups. Every exceptional vertex pays at most one anchor conflict, total <=D. The remaining cost is C plus monochromatic edges among the m exceptional vertices assigned outside/vacated colors. The exclusive-assigned exceptional vertices have pairwise distinct colors disjoint from all these colors and no private conflicts.

* L=0: F-m>=2u-D+t>=u-2>=0. Vacate m exclusive labels and assign distinct colors to all remaining exceptional vertices. Cost beyond D is C<=Delta.
* L=1: m<=3. If m<=2, its sole outside color costs at most one edge. If m=3, F-(m-L)>=2u-D-L+t>=u-3>=-1, so F>=1. Vacate one label and use two colors for three exceptional vertices, incurring at most one monochromatic edge. The merge plus this edge is paid by Delta>=C+1 if C>0, or Delta>=2 if C=0.
* L>=2: m<=L+2; distribute them among the L labels with at most two duplicate pairs and no tripletons, hence cost at most two <=Delta. No merges needed.

Thus the desired total cost is <=D+Delta in every case. This gives a new uniform regime without numerical verification. For r=2h-2, h>=4, p<h is covered by the earlier r>=2p theorem, while for p=h palette separation handles D>=h+2. The new result handles D<=h, leaving only D=h+1 on that anchor line. Both the exact deficit-one structure and the exclusive merge operation may be useful for the next overflow.

**Status:** entirely analytic, independent review pending; not a new original-problem count. The unrestricted coefficient-one conjecture remains open.
