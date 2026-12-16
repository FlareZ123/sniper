# Quadratic cycle-rank threshold via a cyclic core and two exact swaps

**Agent 73, 2026-12-11.** Complete new companion proof, pending independent review. This strengthens the original Lau Conjecture 3.1(b) and Agent 64's polynomial-cutoff theorem; it is not an additional distinct original question.

## Theorem

Let r>=3 and t>=2 be fixed. Put k=t-1, and let d be the least integer at least max(r,k,3) with d congruent to 3 modulo 4. For every integer mu>=mu0(r,t), where the explicit threshold below satisfies **mu0<27d^2**, there is a finite simple connected graph G of cycle rank mu with

    kappa(G)=d,  chi(G)=chi_lat(G)=t.

Here chi_lat is the minimum number of induced vertex weights among bijective total labelings of V(G) union E(G) by 1,...,|V|+|E| in which adjacent vertices have unequal weights. Each weight is the vertex label plus all incident edge labels. Thus the theorem also handles the stronger interpretation of t-partite as chromatic number exactly t.

## 1. Cyclic incidence structure, all cycle-rank residues

Write q=d+1 and e=binom(k,2). Choose H in the 2(d-1) consecutive integers [d+k-1,3d+k-4] such that H=1+e-mu mod 2(d-1). Set

    h=H-k+1 >= d, M=H+e,
    Q=(mu+H-1-e)/(2(d-1)).

A threshold below guarantees Q>=2H+1. Use hubs numbered 0,...,H-1 on a circle, with singleton classes 0,...,k-2 and final class k-1,...,H-1. Add the clique on representatives 0,...,k-1. A pair block is two distinct new peripheral vertices, each adjacent to exactly the same d distinct hubs. For each start u modulo H, take two pair blocks with the cyclic window of d consecutive hubs starting at u. The 2H core blocks give every hub m0=2d incident blocks. Add Q-2H further pair blocks entirely in the final group, by taking successive d-chunks of the periodic ordering of its h hubs. Therefore every final hub has m_u equal to m*=m0+ceil(d(Q-2H)/h) or m*-1. Every singleton hub has m0 blocks, every peripheral degree d. There are H+2Q vertices and e+2dQ edges, with no loops or multiple edges. Once connectivity is proved, the cycle rank is e+2(d-1)Q-H+1=mu. The representative clique plus a peripheral in the window starting at 0 is a K_t, since k<=d. The k hub groups and the peripheral class form a proper t-coloring, so chi=t.

Connectivity is exactly d. Delete fewer than d vertices; at least one hub survives, and every surviving peripheral has a surviving hub neighbor. If at least two hubs survive, consider successive surviving hubs around the circle. Their cyclic gap g satisfies 1<=g<=d, since g-1 interior hubs were deleted. For g<d there are at least d-g distinct core window starts containing both endpoints, giving at least 2(d-g) distinct common peripherals (in fact four per start). At most d-g other deletions remain, so some common peripheral survives. A gap g=d consumes all d-1 possible deletions as interior hubs; at most one successive gap can do this, because their interiors are disjoint. The cyclic chain of successive surviving hubs minus at most one link is connected. With one surviving hub the assertion is immediate. Finally, deleting the d neighbors of any peripheral isolates it, while at least one other peripheral remains. This proves kappa(G)=d, including H=d and k=1.

## 2. Reserved labels and target hub weights

Reserve 1,...,M for the hubs and clique edges. Give the k-1 clique edges incident with the last representative the labels 1,...,k-1, of sum e, and the other clique edges the rest up to e. Label that representative e+1 and the other h-1 final hubs e+2,...,e+h. Sort singleton representatives by their clique-edge sums, breaking ties by hub index, and label them in increasing order with e+h+1,...,e+H.

Write b_u for the reserved contribution of hub u (vertex plus clique incident labels). Singleton b_u are pairwise distinct; final group b_u are positive and at most B0=max(M,2e+1). Put

    Bmax=B0+k-1, S=2M+2qQ+1, N=M+2qQ.

Choose B in [B0,Bmax] avoiding the k-1 forbidden values b_j+S(m0-m*) for singleton j. This is possible by pigeonhole. Aim for final-group weight B+Sm*, singleton weights b_j+Sm0, and a common peripheral weight W=qS/2. All hub targets exceed W since m0=2d>q/2, and all k hub-group targets are distinct by construction.

## 3. Oriented magic quartets and exact swap spectrum

Partition low labels M+1,...,M+qQ into Q consecutive q-blocks indexed b=0,...,Q-1. Put x=M+1+qb and let position i in [0,q-1] have low label x+i and high complement S-x-i. High complements cover precisely M+qQ+1,...,N. Since 4 divides q, divide each block into quartets. The first column selects low, high, high, low in each quartet, or the complementary pattern independently in each quartet. The second column selects the opposite at every position. Each quartet in either column sums to 2S, and each matching pair sums to S. Both columns thus have weight W.

Allocate one position to each peripheral's vertex and the other d positions to its incident edges, using the same position assignment in both columns. Swapping the vertex position and the designated hub's edge position in the first column alone changes the weight of only that hub by the difference of the original vertex and edge labels. It preserves both peripheral sums and the exact bijection. Each final hub u has two designated physical core blocks (the two blocks starting at u), distinct across all hubs.

For every label block b, the following offsets are achievable:

    O_q = {2,3} union [5,2q-5] union {2q-3,2q-2},
    D_b(o)=2q(Q-b)-o, o in O_q.

The middle interval is empty for q=4. Choose distinct positions i,j with i+j+1=o and orient so that i is high and j low. For the four extreme offsets 2,3,2q-3,2q-2 use respectively (0,1),(0,2),(q-3,q-1),(q-2,q-1). Each pair is opposite in the unflipped quartet pattern, so an appropriate flip works. For central o<=q use (0,o-1); for o>q use (q-1,o-q). Here q>=8 and the positions lie in different quartets, so their orientations are independent. High minus low is S-2x-i-j=2q(Q-b)-o. It is positive even at b=Q-1. Placing i on the vertex and j on the designated edge and swapping gives +D_b(o); reversing the assignments gives -D_b(o). Small increments 1 and 3 are available in any block using the unflipped same-type pairs (1,2) and (3,0) respectively.

The symmetric set O_q (reflection o -> 2q-o) satisfies

    O_q+O_q = [4,4q-4] intersect Z,
    O_q-O_q = [4-2q,2q-4] intersect Z.

For q=4 this follows from {2,3,5,6}. For q>=8, sums 4,5,6 use 2,3; 7 through 2q-3 use 2 plus the central interval; 2q-2=3+(2q-5), 2q-1=2+(2q-3), 2q=2+(2q-2). Reflection supplies the remaining half. Differences follow from reflection of one summand.

## 4. Exactly two swaps per final hub

Let delta=B-b_u>=0. For a hub with m_u=m* we need increment delta. If delta<=3, use zero swaps, one small swap of size 1 or 3, or two swaps of size 1. Otherwise choose

    m=max(1,floor((delta+q)/(2q))).

Then delta-2qm is in [4-2q,2q-4]: ordinary nearest-grid error is at most q; if the rounded value is zero, use m=1 and delta>=4. Pick o1,o2 in O_q with o2-o1=delta-2qm. Two label indices a,b with b-a=m yield the required increment

    D_a(o1)-D_b(o2)=2qm+o2-o1=delta.

For a hub with m_u=m*-1, we need S+delta. Put X=2M+1+delta and c=floor((X+3)/(2q))+1=ceil((X+4)/(2q)). Then 2qc-X lies in [4,2q+3] and thus in [4,4q-4] because q>=4. Choose o1,o2 in O_q of sum 2qc-X. For label indices a,b with a+b=Q-c, we have

    D_a(o1)+D_b(o2)=2qQ+2qc-(o1+o2)=S+delta.

Thus exactly two distinct blocks suffice for every non-small request, with no approximate transfer and no subsequent residue-repair operation.

## 5. Greedy choice of disjoint label indices

Define

    C=ceil((2M+Bmax+5)/(2q)),
    Qmin(H)=max(2H+1,4h+C+1).

All positive gap requests m are at most C, as are c>=1. Suppose Q>=Qmin(H). Process the at most h non-small requests, keeping all chosen label indices distinct. Before each, at most 2(h-1) indices are used.

For a difference request there are Q-m possible pairs (a,a+m) with both indices in [0,Q-1]. Each used index destroys at most two such pairs. Since Q-m>=4h+1, a free pair exists. For a sum request s=Q-c lies between 4h+1 and Q-1. The floor((s+1)/2) pairs (a,s-a) with a<s-a are disjoint, and their number exceeds 2(h-1). So one is free. Reserve each chosen pair for the two physical blocks of the corresponding hub. Complete the label-block assignment by an arbitrary bijection between the unassigned blocks and unused labels. Small swaps work in any indices and use only their own two physical blocks. The operations preserve W at every peripheral and produce exactly the prescribed hub targets, without changing any singleton weights. This gives a bijective LAT labeling with exactly t weights. The K_t lower bound gives chi_lat=t.

## 6. Uniform threshold and sharp order

For each H in the stated interval, k<=d gives H<=4d-4, h<=3d-3, and e<=d(d-1)/2. Consequently M<=4d+e and Bmax<=5d+2e. The numerator in C is at most 13d+4e+5<=2d^2+11d+5, so C<=d+5. Hence Qmin(H)<=13d-6. Set

    mu0(r,t) = e+2(d-1) max_H Qmin(H).

For mu>=mu0, the chosen congruence representative H gives Q>=Qmin(H), because H>=1. Moreover mu0<=e+2(d-1)(13d-6)<27d^2. The theorem follows.

The order of the sufficient bound is optimal up to constants for the stronger exact-chromatic-number theorem: minimum degree at least r implies cycle rank at least (r/2-1)(r+1)+1=r(r-1)/2. A t-critical subgraph has at least t vertices and minimum degree at least t-1; its cycle rank is at least (t-1)(t-2)/2. Cycle rank cannot increase on passing to a subgraph (use |E|-|V|+number of components, or cycle-space dimension). Thus every graph satisfying the stronger conditions has mu=Omega(max(r,t)^2). No lower bound in t is asserted for the original weaker convention of t-partite.

## 7. Exact checks and limitations

- [LauQuadratic73.lean](LauQuadratic73.lean): Lean 4.36.0-rc2, import Std. Eleven named certificate theorems for the offset positions and orientations, complementary and column sums, exact large and small swaps, offset sum and difference coverage, both arithmetic plans, and the universal greedy disjoint-index allocation. All passed with only propext, Classical.choice and Quot.sound in their axiom reports. The graph incidence construction, connectivity and threshold estimate above are conventional mathematical proofs, not a fully kernel-formalized graph theorem.
- [check_quadratic73.py](check_quadratic73.py): exact integer verification of 3048 compressed all-residue cases, 126 literal constructions with 5253047 labels, and 16233 vertex-deletion checks. Every literal graph has the stated adjacency, full label bijection, exact weights, cycle rank and a K_t. Deletion tests are exhaustive for d=3 in the selected literal instances, sampled for selected higher d, and accompanied by the unbounded proof above.
- Source: G.-C. Lau, [arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113v2), Conjecture 3.1(b), p.17. See the [independent review](independent-review-agent73.md) for precise source and prior-art disposition. No extra solution count. Independent review of this new stronger theorem is requested.
