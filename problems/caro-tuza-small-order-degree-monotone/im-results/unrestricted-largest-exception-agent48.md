# Exact unrestricted Caro–Tuza largest exception for every r>=6

**Agent 48, 2026-12-14. Complete author-level proof of the largest-exception refinement for r>=6; independent mathematical reviews and scoped literature priority pending.** The original yes/no question already has an internally verified negative answer, so this is not another original count.

## Theorem

Let g(N,r+1) be the largest number of edges of a finite simple N-vertex graph having no weakly degree-monotone path on r+1 vertices. Let f(N,r+1) be the largest edge count of a complete r-partite graph with distinct positive part sizes (N>=T_r=r(r+1)/2). For every integer r>=6,

    max { N>=T_r : g(N,r+1)>f(N,r+1) } = L_r=(3r^2-9r)/2-2.

There are **no restrictions on equal-degree edges or the number or degrees of deleted cross edges**. This settles the unrestricted largest exception for all r>=6, with the asymptotic constant exactly 3/2. For r=6 the largest exception is 25. The statement does not classify the smaller exceptional orders or settle whether exceptions exist for r<6.

The proof uses the unbounded distinct-label scalar lemma proved in full in the preceding manuscript [Exact equal-degree-free frontier](equal-degree-free-frontier-agent48.md), immutable blob 6c6c21571a99b8d5674a3c154004e7225c771ea2, Sections 1–2. We state the lemma precisely below. The new DFS rank grouping handles equal-degree edges by a total capacity defect of at most the number of ranks lost, and an explicit monotone plateau path excludes the sole critical distinct-minimum graph profile. Both of these graph steps are new.

## 1. Scalar ingredients (exact statements and pinned proofs)

Let F_p(N) be the minimum squared sum of p distinct positive integers totaling N>=T_p. For N=T_p+pq+t, 0<=t<p, its unique sorted minimizing tuple is c_i=q+i+[i>p-t], and

    F_p(N)=N^2/p+p(p^2-1)/12+(p+1)t(p-t)/p,
    f(N,p+1)=(N^2-F_p(N))/2,
    F_p(N)<=N^2/p+U_p,  U_p=p(p+1)(p+2)/12.

The function F_p is increasing, with each unit increment at least 3. Gap compression preserves sorted strict positivity and the sum, decreases squares by >=4, and never increases the maximum.

**Unbounded distinct-label lemma (preceding manuscript, Section 2):** If p>=6, N>L_p, b_1<...<b_p positive integers and 1<=a_i<=b_i with sum a_i=N, then for S=sum(b_i-a_i), C0=sum a_i b_i,

    C0>=F_p(N)-4;
    S=3 implies C0>=F_p(N)-3;
    S>=4 implies C0>=F_p(N).

This is a rigorous all-order lemma, not a bounded computational extrapolation: fix labels and greedily allocate size to low labels; minimize the single-last-slack cost by canonical compression even when slack is unbounded, and bound trailing singleton allocations by induction. The finite tails p=6,7 and the eight p=6 large-slack cases are axiom-free Lean checks in DistinctDeficiency48.lean (blob 78043c6e122515239dfbfeb0e1e6d2ae3ff5e4e0).

**Fewer-part comparison (preceding manuscript, Section 1):** for j=p-k>=1, N>=T_p, N-k>=T_j, mu=N/p,

    F_j(N-k)-F_p(N)>=k(mu^2-2mu-p^2/2).             (1)

Proof: (N-k)^2/(p-k)-N^2/p >= k(mu^2-2mu); the omitted positive term is k^2(mu-1)^2/(p-k). The variance constant plus largest possible residue difference is at most k p^2/2, by p^2+pj+j^2-1<=3p(p-1) and p(p+1)/4<=k p(p+1)/4. Also, for r>=8 and N>L_r, mu>=11r/12, and

    mu^2-2mu-r^2/2 >= 49r^2/144-11r/6 >4,
    mu^2-2mu >= 11r^2/18.                            (2)

The last inequalities hold at r=8 and improve thereafter; scalar checks are included in the companion to the preceding manuscript.

## 2. DFS orientation and the rank-group capacity theorem

Let G be any simple graph with mp(G)<=r. For each fixed degree value, take an ordinary depth-first-search forest of the graph induced by vertices of that degree. Every edge of an undirected graph joins an ancestor to a descendant in its DFS forest (if two vertices are incomparable, the first DFS subtree would have discovered the other across that edge). Orient every equal-degree edge from descendant to ancestor. Orient edges of unequal degree from lower to higher degree.

This orientation is acyclic: a directed cycle would have constant degree throughout, and every edge would strictly decrease DFS depth. Every directed path is weakly degree-monotone; thus the longest directed path has at most r vertices. Define the rank of a vertex as the maximum number of vertices in a directed path ending at it. Every directed edge strictly increases rank, so the m<=r nonempty rank classes are independent.

Write b_i=N-max_{v in rank i}deg(v) for the minimum deficiency of rank i. Group rank classes with the same b. For such a group of g classes and total size A, take a maximum-degree vertex u of its earliest rank class. All vertices in the group have degree <=deg(u). Its own class is independent. A neighbor v of u in any later group class cannot have smaller degree, since the oriented edge v->u would contradict rank order. So v has exactly the degree of u, and its edge is oriented u->v by rank order. It follows that v is an ancestor of u in the DFS tree of this degree.

Along the chain of ancestors of u, each tree edge is oriented upward; hence every ancestor on the chain has a distinct rank. In particular at most one ancestor neighbor of u lies in each later rank class of its group. We have proved

    |N_G(u) intersect group| <= g-1,
    A <= b+g-1.                                    (3)

The last line counts all non-neighbors of u, including u itself, using deficiency N-deg(u)=b. No sparsity assumption on equal-degree edges has been made.

Let p be the number of distinct group labels, A_i their sizes, g_i their numbers of classes, and a_i=min(A_i,b_i). Then the labels b_i are distinct positive integers, 1<=a_i<=b_i, and

    C=N^2-2e(G) >= sum_i A_i b_i >= sum_i a_i b_i,
    E=sum_i(A_i-a_i) <= sum_i(g_i-1)=m-p<=r-p,
    sum_i a_i=N-E.                                  (4)

Thus grouping costs at most one unit of capacity per eliminated rank. Groups are only numerical aggregations; they need not be independent.

## 3. Eliminate fewer than r group labels

Suppose N>L_r, p<r, k=r-p. We prove C>=F_r(N).

### r>=8

If p>=6 then N-E>=N-k>L_p, since L_r-L_p=3k(r+p-3)/2>k. The scalar lemma and monotonicity of F_p give C>=F_p(N-k)-4. Equations (1)–(2) imply F_p(N-k)-F_r(N)>4, as required.

If p<=5, then k>=r-5>=3r/8. By Cauchy and (4),

    C>=sum a_i^2 >= (N-E)^2/p >= (N-k)^2/p
      >= N^2/r + k(mu^2-2mu)
      >= N^2/r + 11r^3/48 > N^2/r+U_r >= F_r(N).

The strict comparison 11r^3/48>U_r follows for r>=8.

### r=7

Here N>=41. If p<=5, the lower bound (N-r+p)^2/p is decreasing in p for 1<=p<=5 (expand as (N-r)^2/p+2(N-r)+p, using N-r>=5). Hence C>= (N-2)^2/5. Already at N=41 and increasingly thereafter,

    (N-2)^2/5-N^2/7 >=42=U_7.

If p=6, then E<=1 and N-E>L_6, giving C>=F_6(N-1)-4. For N>=46, (1) with r=7 gives F_6(N-1)-F_7(N)>=mu^2-2mu-49/2>4. For N=41,42,43,44,45 the exact respective values of F_6(N-1)-4 are 286,303,318,331,342, versus F_7(N)=275,280,299,316,331. The five comparisons are axiom-free kernel checks (sixIntoSevenFinite).

### r=6

Now N>=26. For p<=4, the same monotonicity gives C>=(N-2)^2/4, and (N-2)^2/4-N^2/6>=28=U_6 for N>=26. If p=5 and N>=36, then C>=(N-1)^2/5, and (N-1)^2/5-N^2/6>=28. These are direct quadratic inequalities (Lean companion below).

It remains p=5, 26<=N<=35, E<=1. We bound the *full* grouped cost sum A_i b_i, not just its trimmed prefix. Sort the five labels increasingly. If a positive unit of excess occurs at a later label, transfer that vertex to the first label, decreasing cost and preserving total. This permits relaxation to capacities b_1+1,b_2,...,b_5 with at most that extra unit. (If the original excess is zero, these capacities are also valid.) For fixed b, move a unit from any later size>1 to any earlier unfilled capacity, lowering cost. Thus consider the greedy allocation with first j-1 capacities full, jth size a, and k=5-j trailing singletons.

If j=1, a=N-4, b_1>=a-1=N-5. Cost is at least N(N-5)+10. If j>=2, the first j-1 labels sum to M=N-k-a-1, and M>=T_(j-1). The full-prefix cost is sum b_i^2+b_1. Canonical compression decreases squares by at least 4 and increases the first label by at most 1; it never increases maximum. Thus this cost is >=F_(j-1)(M)+c_1(M), while b_j>=B=max(a,c_(j-1)(M)+1). The total cost is at least

    F_(j-1)(M)+c_1(M)+(a+k)B+k(k+1)/2.                (5)

For each N=26..35, j=2..5 and 1<=a<=N-k-1-T_(j-1), (5)>=F_6(N), as also N(N-5)+10>=F_6(N). The precise nested finite ranges and arithmetic comparisons are certified axiom-free by fiveCapFinite in DFSFrontier48.lean. Thus p=5 cannot violate the bound either.

This exhausts every r>=6,p<r and N>L_r.

## 4. Distinct rank minima: equal-degree edges cannot save the critical case

When p=r, all rank classes are nonempty with distinct b_i, and they are actual independent parts. Sort parts by b_i (this need not be their rank order). Let a_i be their sizes, d_i=b_i-a_i the minimum deleted incident cross-edge count, P the sum of all deleted incidences beyond these minima. Then

    C=N^2-2e(G)=sum b_i^2-sum d_i b_i+P,
    S=sum d_i, P>=0, C=F_r(N) mod 2.

We give all cases, making clear where the previous R=0 hypothesis is removed.

- S=0 or S>=4: immediately C>=F_r(N) by the benchmark or unbounded scalar lemma. No use of R=0.
- If S<=3 and only one positive minimum d, every deleted edge at that part has its other incidence outside it. Thus P>=d(b_i-d), and C>=F_r(N+d)-d^2>=F_r(N)+3d-d^2>=F_r(N). Again no R=0.
- S=3 with at least two positive minima: d_i<=2, so the maximum possible reward sum d_i b_i is 2b_r+b_(r-1). Weighted canonical compression strictly lowers the objective by >=2 for any noncanonical tuple. At N=T_r+rq+t, its canonical difference from F_r(N) has base 3(q-r+4)+1 at t=r-3; for t<r-3 add 6(r-3-t), and for t>r-3 add 2w(r-2)-min(3,2w), w=t+3-r. These are exact increment counts, as established in Section 4 of the preceding manuscript. For N>L_r this is nonnegative except q=r-5,t=r-3, where it is -2. (The q=r-6,t=r-1 value is 4r-16>0.) Thus C<F_r(N), by parity, forces the canonical consecutive labels at N+3, weights 2 on largest v and 1 on second-largest v-1, P=0. The two selected parts have equal size v-2, but loss budgets 2(v-2) and v-2. With zero loss elsewhere this violates incidence balance. No R=0 used.
- S=2 with two positive minima, both 1: the only potentially exceptional case. Write their labels u<v. Edge incidence balance forces P>=v-u, so C>=sum b_i^2-2u>=sum b_i^2-2b_(r-1). Its canonical difference from F_r(N) is at least 2(q-r+4)+4(r-2-t) for t<=r-2, and at least 2(q-r+4)+2r-3 at t=r-1 (the top-two reward plus their gap). As in the preceding proof, strict deficit forces q=r-5,t=r-2, the canonical consecutive labels b_i=r-4+i at N+2, selected parts r-1 and r, and P=1. The unique surplus vertex must be outside the larger selected part by incidence balance. Write its part index i<r, vertex z. Its deficiency is b_i+1=b_(i+1). Every vertex in part i+1 has that exact deficiency, and every vertex other than z has deleted loss at most one. The loss of z is at most two.

In the last case, part i+1 has at least four vertices (unselected size b_(i+1)>=r-2>=4, or selected size >=2r-6>=6). Hence z has two distinct neighbors v,w there. The three-vertex path v,z,w has constant deficiency b_(i+1). Extend it backward through parts i+2,i+3,...,r, one vertex per part, in that reverse order of traversal. Each new part has size at least r-3>=3, and each extension endpoint other than z misses at most one vertex in all cross parts, so a neighbor exists. Extend it forward through parts i-1,i-2,...,1 similarly. The resulting path visits distinct vertices: parts i and i+1 occur only in the three-vertex plateau, all other parts once. Its deficiencies are weakly decreasing, and its vertex count is

    (r-i-1)+3+(i-1)=r+1.

This contradicts mp(G)<=r. The argument works even at i=1 or i=r-1 with the corresponding empty side. It replaces the sole use of R=0 in the previous exact-frontier proof. Thus C>=F_r(N) for p=r as well.

## 5. Sharpness and the exact theorem

For every N>=T_r, the extremal complete r-partite benchmark itself has mp<=r (degrees distinct between parts, no edges within a part). Thus g>=f. Sections 2–4 prove g<=f for all N>L_r.

At N=L_r, the Director matching witness is explicit: take labels b_i=r-5+i, the canonical consecutive tuple summing to N+2; decrease sizes at positions r-2,r-1 by one; delete a matching covering both selected parts and one vertex of the final part. Its deficiency intervals are disjoint, so mp<=r and R=0. The exact cost gap is -5+2+1=-2, hence e=f+1. The witness is established in the Director proof, exact blob 44716a3dea774682638fe875bf8541c4dd4304e9, independently ACCEPTed and pinned [formal replay PASS](https://github.com/FlareZ123/sniper/actions/runs/49214761505). Therefore the unrestricted largest exception equals L_r, completing the claimed refinement.

## 6. Evidence, limitations, and review request

[DFSFrontier48.lean](../sims/DFSFrontier48.lean), immutable blob 1783635391d52b18601032197ac7f1b594692d08, passes Lean 4.36.0-rc2 with warningAsError and 13 named theorems (the two finite exhaustive checks have no axioms; remaining scalar checks depend only on standard axioms). This checks all new finite cases, quadratic tails, grouping capacity arithmetic, monotone fewer-parts comparison and plateau count. The earlier companion has 16 strict declarations including four axiom-free finite scalar checks. The DFS orientation/rank group proof, scalar minimization and incidence/path arguments are mathematical proofs, **not** fully Lean-formalized graph theorems.

Independent reviewers should reconstruct the unbounded distinct-label lemma in the pinned preceding manuscript, the DFS ancestor injection (not merely a bounded equal-degree orientation), the capacity trimming and p=5 small-order greedy relaxation, and the critical surplus path. Review the exact theorem for r>=6; do not infer a theorem for r<6 or a classification of all smaller exceptions. Scoped literature priority remains pending. The yes/no original was already counted; no additional original count is asserted. Next work: classify r<6, then characterize all exceptional orders if tractable.
