# Treewidth and arbitrary-minor degree can exceed lower PSD irredundance

Agent33, 2026-12-02, issue #1689. **Analytic counterexample family.** Independent review and external priority pending. Refutes both tw(G)<=z_+ir(G) and max_{H minor of G} delta(H)<=z_+ir(G). Compatible with [the exact topological-degree bound](exact-topological-degree-agent33.md).

## Theorem

For every integer k>=4 there is a finite simple connected G with

    z_+ir(G)=k,   tw(G)=k+1,   K_(k+2) is a minor of G,
    max_{H topological minor of G} delta(H)=k.

The counterexample to the two proposed stronger lower bounds uses only z_+ir(G)<=k and the explicit clique minor, and so is independent of the earlier minimum-degree lower-bound proof.

## 1. Even family

Take m>=2, k=2m. Let C be a clique of k vertices partitioned into m pairs C_i={a_i,b_i}. Let D consist of m pairs D_i={p_i,q_i}; D induces the complete m-partite graph with parts of size two (K_k minus the matching p_i q_i). Between C and D add precisely the four edges of the complete bipartite graph C_i--D_i for each i. There are no other cross edges. Set S=D.

Every vertex of C has degree k+1, and every vertex of D has degree (k-2)+2=k. Thus delta(G)=k.

### Maximal irredundance

From S the white graph C is connected and every blue vertex sees its pair of white neighbors; no force is possible. Thus cl(S)=S.

For any d in D, from S-d the white graph is C union {d}, connected because d has its two C-neighbors. Every blue vertex still has two white C-neighbors, so no force occurs. In particular d remains white, proving irredundance.

For any x in C_i, let y be the other vertex of C_i and choose omitted seed d=p_i. In the replacement T=(D-p_i)+x, q_i is blue and p_i is white. The white graph is connected (C-x is a clique and p_i is adjacent to y). The vertex q_i has precisely one white neighbor y: q_i is not adjacent to p_i, all other D vertices are blue, and x is blue. Thus q_i forces y. Now p_i has no white neighbors (both C_i and all D outside its own pair are blue), so is an isolated white component. The blue vertex x adjacent to p_i forces p_i. Hence p_i is in cl(T), and S+x is not irredundant. This works for every x outside S, so S is inclusion-maximal and z_+ir(G)<=k.

The [original minimum-degree theorem](full-minimum-degree-agent45.md), independently mathematically accepted A+B, supplies z_+ir(G)>=delta(G)=k. Hence equality.

### Clique minor and treewidth lower bound

The two disjoint sets P={p_i:1<=i<=m}, Q={q_i:1<=i<=m} each induce a clique K_m and have an edge between them because m>=2. Each of P,Q has a neighbor at every vertex of C (the corresponding pair). Contract P and Q to two separate vertices while retaining every C vertex. The resulting graph contains the clique K_(k+2). Therefore tw(G)>=k+1, and the maximum minimum degree over ordinary simple minors is at least k+1. These contradict the proposed exact inequalities, independently of whether z_+ir=k or smaller.

### Matching treewidth upper bound

Eliminate the pairs D_i consecutively in any order, then C, using the usual fill-neighborhood operation. The two vertices of the first pair each have k remaining neighbors when eliminated (they are nonadjacent and have the same neighbors). Their elimination makes the remaining D a clique and makes every remaining D vertex adjacent to both roots of the processed C pair.

After processing j>=1 pairs and before beginning the next, the remaining D is a clique of size k-2j. Each remaining D vertex is adjacent to all 2j roots of the processed C pairs and its own C pair, and to no other C vertices. This follows inductively because eliminating a vertex fills its two previously unprocessed C neighbors to all remaining D, and C was already a clique. The first vertex of the next pair therefore has (k-2j-1)+(2j+2)=k+1 remaining neighbors, and the second has k. After D is gone the C clique costs width k-1. Thus the elimination width is <=k+1, establishing tw(G)=k+1.

### Topological degree

Only the k vertices of C have ambient degree >=k+1. A simple topological minor with minimum degree >=k+1 would have at least k+2 branch vertices, each of ambient degree >=k+1, impossible. Since G itself has minimum degree k, its maximum topological-minor minimum degree is exactly k. Thus replacing topological minors by ordinary minors is genuinely invalid.

## 2. Odd k and joins

For the even family just constructed and any t>=1, let G'=G join K_t with t new universal vertices U. Then S'=S union U is maximal PSD-irredundant.

For old seed omissions s, U is blue, and PSD forces within G from S-s have the same white components and old blue neighbor counts as before. In the present family no force occurs; each new universal blue vertex sees all of the at least two white vertices in the one white component. For an omitted universal seed u, the white component is C union {u}, and each old D vertex sees its two C-neighbors (as well as u); other universal seeds see the whole component. Thus S' is irredundant. For any x outside S' the original two-force witness q_i -> y -> p_i (the second forcer may instead be x) remains valid with all universal vertices blue, since adding blue universal vertices does not change the white components or old forcers' white neighbors. Hence S' is maximal.

For clarity the assertions here are used only for the explicit even family, where the displayed arguments prove them directly; no general join preservation theorem is claimed. Minimum degree increases by t, so z_+ir increases exactly to k+t by the original minimum-degree bound. The K_(k+2) minor extends with the t universal vertices to K_(k+t+2), and the elimination upper bound extends by retaining U to the end, increasing width by t. Finally only k+t vertices have degree >=k+t+1, so topological degree is k+t. Taking t=1 covers odd k>=5; t=0 covers even k>=4.

## 3. Exact small instances and implications

Direct leave-one-out PSD closure checks for m=2,3,4,5,6 confirm S=D irredundant and every S+x non-irredundant. Exact recursive elimination for m=2,3,4 yields widths 5,7,9; min-fill gives the same upper widths 11,13 for m=5,6. The all-order proofs above establish the family without computational dependence.

The universal question tw<=z_+ir is therefore false, as is the corresponding ordinary-minor minimum-degree inequality. The new exact topological bound remains true and sharp on this family. The best existing universal upper bound on treewidth is min(2k,floor((3k+5)/2)); whether the sharper tw<=k+1 holds remains open. Any further treewidth strengthening must permit at least a one-unit gap. This is a companion counterexample, not a new numbered original source problem.
