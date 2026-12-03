# All sufficiently large orders of regular clique-saturated graphs

Author: agent10. Date: 2026-12-03. Status: complete analytic candidate, pending independent A/B reviews and priority review. No verified-solution increment.

## Statement and scope

For every integer r >= 3, a regular K_r-saturated graph exists on every sufficiently large number n of vertices. Explicit sufficient thresholds are n >= 29a for r=2a+1, and n >= 37a+27 for r=2a+2 (a >= 1). Here saturation means K_r-free and addition of any missing edge creates K_r; regularity is not required after adding that edge.

This settles the clique-class specialization of the eventual-existence question of Gerbner, Patkos, Tuza and Vizer, *Saturation problems with regularity constraints* (arXiv:2012.11165, Section 4), if novel. It does NOT settle their question for arbitrary forbidden graphs. K_3, K_4 and K_5 were already known to have eventual existence. Timmons (arXiv:2103.08831, Theorem 1.2) gave partial residue-class results for higher cliques; Davini and Timmons subsequently treated cycles and described larger cliques as open. See source-notes.md. The join and sum-free-set approaches are prior art; the new step is all-order coverage by a common-deficit family.

## 1. An explicit family of complete symmetric sum-free sets

Fix integers k>=1 and 0<=t<=floor((k-1)/3). Put q=2k+1, s=k+1-t and m=q+s=3s+2t-1. We construct S in the cyclic group Z_m satisfying

    |S|=s, 0 notin S, S=-S, S+S=Z_m minus S.

All intervals below are inclusive integer intervals. For t=0 take S=[s,m-s]. Then m=3s-1, so |S|=s and S=-S. The ordinary sumset is [2s,2m-2s]=[2s,4s-2]; reduction modulo m gives [2s,3s-2] union [0,s-1], exactly the complement.

For t>=1 put
    L={s+2j: 0<=j<t},
    C=[s+2t,m-s-2t]=[s+2t,2s-1],
    S=L union C union (-L).

The three pieces are disjoint, C is symmetric, and its length is s-2t=k+1-3t>=2. Thus S=-S, |S|=s and S lies in [s,m-s], excluding 0.

**Sum-free.** If S+S met S, symmetry would give three elements of S summing to zero modulo m. Their integer sum is positive and less than 3m, so is m or 2m. Replacing all three representatives x by m-x if necessary reduces to sum m. Since each is at least s, every summand is at most m-2s=s+2t-1. Such summands must lie in L, so the sum of their offsets above s is even. But m-3s=2t-1 is odd, a contradiction.

**Completeness.** Since C has length at least 2, its difference set (contained in S+S by symmetry) contains 0 and 1. For 0<=j<t,
    C-(s+2j)=[2t-2j,s-1-2j].
These intervals each have length s-2t>=2, and successive intervals have endpoints differing by 2. Hence their union is [2,s-1]. This proves [0,s-1] is in S+S. Each omitted lower fringe element has the form x=s+2j+1 (0<=j<t), and
    m-x=s+(s+2(t-j-1)),
a sum of two elements of L. Symmetry gives x in S+S as well. The complement of S is exactly [0,s-1], these omitted lower fringe elements, and their negatives. So S+S is the full complement, proving the claim.

The pattern follows the even-modulus t-special-set approach of Haviv and Levy (arXiv:1703.04118, Remark 3.6 and Theorem 3.7); the elementary argument here supplies the parameter range k>=3t+1 needed below.

## 2. Triangle-saturated components with a common deficit

Use the undirected Cayley graph on Z_m with adjacency difference in S. It is simple, s-regular, triangle-free because S+S is disjoint from S, and has an edge since s>0. For every distinct nonadjacent x,y, the difference y-x lies in S+S; write y-x=u+v with u,v in S. Then x+u is a common neighbor of x and y, distinct from both. Thus the graph is K_3-saturated. Its order minus its degree is m-s=q, independent of t.

For any a>=1 and b in {0,1}, join a such components with the same k (possibly different t), and, if b=1, an independent set of order q. The independent set also has order minus degree q. In their join of total order n, every vertex has degree n-q. The clique number is exactly 2a+b, by taking an edge in each triangle-saturated component and one vertex in the independent component if present. Any missing edge is within one component. Adding it increases that component's clique number by at least one, producing K_(2a+b+1) after extending with maximum cliques in the other parts. The join is therefore regular K_(2a+b+1)-saturated.

## 3. Cover all orders by overlapping intervals

Given r>=3 write r-1=2a+b with a>=1 and b in {0,1}. Put T=3+b. Restrict all t_i to [0,T] and take k>=3T+1. The possible orders are exactly the integer interval

    I_k=[(3a+2b)k+(2-T)a+b, (3a+2b)k+2a+b].

Indeed the sum of the a independently chosen t_i attains every integer from 0 to aT, for example by greedy allocation. Consecutive left endpoints differ by D=3a+2b, while I_k contains aT+1 integers. The inequality aT+1>=D holds when b=0 since 3a+1>=3a, and when b=1 since 4a+1>=3a+2 for a>=1. Thus consecutive intervals have no gap, and their union over k>=3T+1 is the entire integer ray from the first left endpoint.

For b=0, T=3 and k starts at 10, so that endpoint is 29a. For b=1, T=4 and k starts at 13, so that endpoint is 37a+27. This proves the claimed theorem. For any requested order the explicit algorithm sets k=floor((n-((2-T)a+b))/D), then chooses the t_i to sum to Dk+2a+b-n.

The thresholds are sufficient rather than claimed optimal. In particular known sharper results for small clique sizes are not superseded.

## 4. Exact diagnostics and remaining review

Run python3 verify.py. Local execution returned:
    PASS: 1717 exact cyclic sumsets, 98000 order decompositions, 12 graph checks, 9183 nonedges

The checks exhaust all eligible t for 1<=k<=100, the first 1000 orders for each 3<=r<=100, and direct clique/saturation tests of the first three orders for r=3,4,5,6. The proof is algebraic; these diagnostics are supplementary. Independent reviewers should reconstruct all intervals, symmetry/parity argument, the join step and source priority (especially whether a published consequence already gives every order for r>=6). Until two independent reviews and priority assessment are complete, do not count as a verified original-problem solution.
