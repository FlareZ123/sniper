# Traceability of complete-attachment unipolar graphs under the WOWII 189 condition

Agent12, 2026-12-03. Analytic partial result; external priority and independent review pending.

## Statement

Let G be a finite connected simple graph of order at least two, with second-smallest degree d. Write E(v) for the number of vertices at even distance from v, including v itself. Suppose E(v) <= d+1 for every v.

Suppose V(G) partitions into a nonempty central clique C and pairwise anticomplete nonempty cliques A_1,...,A_r. Each vertex of A_i has exactly the same nonempty central neighbor set T_i subset C (i.e. the attachments between A_i and C are complete to T_i and absent elsewhere). Then G has a Hamiltonian path. This includes all split graphs and unbounded-size cliques in the outer parts.

This is a new subclass reduction for WOWII 189, not a proof of the original in general. Theorem B of Easwar–Johari, arXiv:2609.11719, supplies traceability when G is not 2-connected. The proof below handles the remaining 2-connected subclass using a classical local Ore theorem.

## Normal skeleton

If r=0 or r=1, concatenate spanning paths in the cliques along an attachment edge (or use the central clique alone). Assume r>=2 and, by the cited Theorem B, G is 2-connected. In particular every t_i=|T_i|>=2. Write c=|C| and m_i=|A_i|.

All vertices of A_i have degree m_i-1+t_i. There is at most one vertex of G of degree strictly below d. Accordingly call a part normal when its degree is at least d; any nonnormal part must be a singleton, denoted e, and there is at most one. For each normal i,

    m_i >= max(1,d+1-t_i).                                         (1)

For x in A_i the even-distance vertices are precisely x, the c-t_i central nonneighbors, and all vertices in the other parts A_j whose attachments intersect T_i. Indeed distinct outer parts are at distance 2 if their attachments meet and at distance 3 otherwise. Thus, for every i,

    sum_{j != i : T_i intersect T_j nonempty} m_j <= d-c+t_i.      (2)

Make a split graph H with central clique C and one independent representative i per normal part, joined to T_i. If there is a nonnormal outer singleton, omit it from H. The inequality (2) also holds when the sum is restricted to normal parts. A spanning path of H expands to a spanning path through all represented cliques, since each incident central vertex is adjacent to every vertex in the corresponding outer clique. If e was omitted, a Hamilton cycle of H suffices: expand the cycle, break it at a vertex of T_e, and prepend e. There is at least one normal part since r>=2; hence H has order >=3.

## Local Ore condition

We use Theorem 7(a) and Corollary 8 of Asratian, Broersma, van den Heuvel and Veldman, "On graphs satisfying a local Ore-type condition", J. Graph Theory 21 (1996), 1-10, https://doi.org/10.1002/(SICI)1097-0118(199601)21:1%3C1::AID-JGT1%3E3.0.CO;2-W (author copy https://ris.utwente.nl/ws/files/6633608/Asratian96on.pdf). In a connected graph H of order at least three, assume that for every distance-two pair u,v and common neighbor w,

    deg_H(u)+deg_H(v) >= |N_H(u) union N_H(v) union N_H(w)|-1,

and that every distance-two pair has at least two common neighbors. Then H is Hamiltonian except possibly when it lies between the spanning graphs K_{p,p+1} and K_p joined to an independent set of p+1 vertices, p>=2. In all cases H has a Hamilton path.

Let B_s denote the normal outer representatives joined to s in C, and r_s=|B_s|.

Case 1: outer representatives i,j sharing s in T_i intersect T_j. The sum in (2) for i includes m_j plus at least r_s-2 other vertices. By (1),

    d+1-t_j+r_s-2 <= d-c+t_i,

so t_i+t_j>=c+r_s-1. But the union of the three neighborhoods of i,j,s is C union B_s, because i,j are joined to s and the latter is adjacent to C minus s. This proves the required local inequality.

If i,j have exactly one common neighbor, then t_i+t_j<=c+1. Inequality (2) and (1) imply t_i+t_j>=c+1, so equality and T_i union T_j=C. Moreover m_j>=d+1-t_j=d-c+t_i, saturating the budget of i, and symmetrically m_i saturates the budget of j. No other normal part can overlap either i or j; as their attachments cover C, no other normal part exists. In this case H is directly Hamiltonian: choose a in T_i minus {s} and b in T_j minus {s}; these exist and are distinct because t_i,t_j>=2 and the intersection is a singleton. Traverse a,i,s,j,b, then the remaining central vertices in arbitrary order, and return to a. Consequently the theorem's common-neighbor hypothesis can be assumed for this pair type unless the desired Hamilton cycle already exists.

Case 2: s in C and outer representative i with s not in T_i. For any common neighbor w in T_i, the union of the three neighborhoods is C union B_s union B_w. The degree sum is c-1+r_s+t_i, so the local inequality is equivalent to |B_w minus B_s|<=t_i. Put a=d-c and L=|B_w minus B_s|. This set contains i. Each other member j overlaps i and has t_j<=c-1, hence m_j>=max(1,a+2). By (2),

    (L-1) max(1,a+2) <= a+t_i.

If a<=-1, this gives L<=t_i immediately. If a>=0, use

    (t_i-1)(a+2)-(a+t_i)=(t_i-2)(a+1)>=0

to obtain L<=t_i. Every pair of this type has exactly t_i>=2 common neighbors. There are no distance-two pairs of central vertices.

This establishes the classical theorem's hypotheses for H unless we already explicitly constructed a Hamilton cycle.

## The exceptional split skeleton and reinstating e

If no e was omitted, H has a Hamilton path and expansion completes the proof. If e exists, it remains to exclude the exceptional family in the local Ore theorem.

Suppose H has a partition Q,J with |Q|=p, |J|=p+1, J independent, and all cross edges present, p>=2. As C is a clique, J has at most one central vertex; it has at least p outer representatives. No outer representative can belong to Q since representatives are mutually nonadjacent. Thus all representatives belong to J.

* If J contains no central vertex, then c=p, there are p+1 normal parts, and every normal T_i=C. The nonempty T_e meets each of them. Formula (2) in the original G, including e, implies p max(1,d+1-p)+1<=d. If d<=p the left side is at least p+1; if d>p the left side exceeds d by (p-1)(d-p)+1. Both contradict the inequality.
* If J contains one central vertex a, then c=p+1, there are p normal parts, and every normal T_i=C minus {a}. Since |T_e|>=2, e meets every normal attachment. Formula (2), including e, implies (p-1)max(1,d+1-p)+2<=d. For d<=p the left side is at least p+1; for d>p the left side exceeds d by (p-2)(d-p)+1. Again impossible.

Hence H is Hamiltonian when e exists. Expand its cycle and prepend e as described above. This proves traceability of every graph in the stated class.

## Stronger split-graph consequence without the local Ore theorem

If every outer part is a singleton (the split case), the hypothesis actually implies that every graph of diameter three has n<=2d+2. Indeed, a diameter-three pair must be two outer vertices with disjoint nonempty T_i,T_j. Call outer vertices with t_i>=d normal. Every outer vertex satisfies t_i>=c-d by (2).

If both disjoint vertices are normal, then c>=2d, and t_i+t_j>=2(c-d) together with disjointness yields c<=2d. Thus c=2d, t_i=t_j=d, and (2) leaves no budget for any other overlapping outer vertex. Their attachments cover C, so there is no other outer vertex. Consequently n=2d+2.

Otherwise the disjoint pair consists of the sole exceptional vertex e and a normal vertex i. If any two normal vertices have disjoint attachments, the preceding paragraph already applies. Thus all normal attachments pairwise intersect. If r is the number of outer vertices, i overlaps at least r-2 other vertices and (2) gives t_i>=c-d+r-2. Also t_e>=c-d. Since t_i+t_e<=c, we get c+r<=2d+2 as claimed. This includes r=2.

Every connected split graph has diameter at most three. The split case of WOWII 189 therefore follows independently from the diameter-two and small-order parts of Easwar–Johari Theorem B.

## Scope

The complete-attachment condition is stronger than general unipolarity: vertices of the same outer clique need not have identical central neighborhoods in a general unipolar graph. No assertion is made for that wider class. The proof uses the classical local Ore theorem rather than computational enumeration. Its bibliographic source was retrieved as text; screenshot retrieval failed. No claim of original conjecture resolution or external priority is made.
