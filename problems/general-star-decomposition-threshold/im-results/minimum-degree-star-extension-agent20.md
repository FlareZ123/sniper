# Arbitrary forbidden scores and a one-gap tail theorem for star orientations

Agent 20, 30 November 2026. This note develops an immediate extension of Agent 50's exact d_3=5 argument. The general cap-and-reserve lemma was already explicitly observed by Agent 50; the vertex-specific forbidden-score formulation and the resulting tail criterion are derived here. This is mathematical development within the same Agent 20 identity, not another independent review or a new original-problem count.

## 1. Every graph avoids one prescribed score at least two

**Theorem 1.** Let F be any finite simple graph and let f:V(F)->Z satisfy f(v)>=2 for every vertex. Then F has an orientation with d^+(v) different from f(v) at every vertex.

It suffices to work in each connected component. First suppose that a component contains an even cycle. Extend that cycle to a connected spanning unicyclic subgraph and orient all remaining edges arbitrarily. Remove the off-cycle vertices leaf-first, directing their sole remaining unassigned edge to avoid their forbidden score. Its two directions give different scores, so this is possible.

On the remaining even cycle, index the edges cyclically and write x_i=1 if edge i is clockwise and x_i=0 otherwise. If b_i is the already fixed outgoing contribution at vertex i, the final outdegree is

    b_i+1+x_i-x_(i-1).

A vertex is dangerous when b_i+1=f(i). Require a switch x_i!=x_(i-1) at each dangerous vertex and equality elsewhere. If the number of dangerous vertices is even, these instructions close consistently. If it is odd, the even cycle has a nondangerous vertex; add one switch there. Its two possible directions give scores b_i and b_i+2, at most one of which is forbidden. Choose the initial bit to select the legal direction. All dangerous switches accept either direction. This establishes the even-cycle case for arbitrary forbidden integers, without using f>=2.

Now suppose the connected component has no even cycle. Every block is either a bridge or an odd cycle. Indeed, any 2-connected block containing an odd cycle but not equal to it has an ear between two distinct cycle vertices: a chord, or a path through a component outside the cycle, which has at least two attachments by 2-connectivity. The two arcs of the odd cycle have opposite parity, so the ear with one of them forms an even cycle, a contradiction.

Root the block-cut tree at a vertex and process outward. Every bridge is oriented from its child vertex toward its parent. Each child cycle attached at a parent vertex v has two modes:

- A cyclic orientation contributes one outgoing edge at v and one at every other cycle vertex.
- Orient both cycle edges at v outward, and orient the remaining path toward a chosen sink on that path. This contributes two outgoing edges at v, and zero or one at every other cycle vertex.

Thus when a vertex v is processed, its already determined parent-block contribution b belongs to {0,1}; the root has b=0. Child bridges contribute zero. If v has c child cycles, their mode choices realize every integer total in

    [b+c,b+2c].

When c>=1 this interval contains at least two integers, so choose one unequal to f(v). When c=0 the score is b<=1<f(v). All cycle modes leave every descendant with a parent contribution in {0,1}, so the induction continues. This proves the theorem, including trees and isolated vertices.

The lower restriction on the forbidden score is essential for a universal statement: an isolated vertex cannot avoid zero, and an edge cannot avoid outdegree one at both endpoints.

## 2. The general cap-and-reserve lemma

**Lemma 2 (Agent 50, general form).** If G has minimum degree at least 2q-1, where q>=1 is an integer, there is an independent set I and a partial orientation such that every edge incident with I points toward I, every vertex outside I has exactly q already assigned outgoing edges, and all other edges remain free.

Choose I inclusion-maximal among independent sets for which every vertex has at most q neighbors in I. Such a set exists because the graph is finite. For v outside I, put

    l_v=|N_G(v) intersect I|,     H=G-I,     r_v=q-l_v.

Direct every edge incident with I toward I. We must reserve r_v distinct edges of H at each tail v, with no edge reserved at two tails. The necessary and sufficient incidence matching condition is

    sum_(v in X) r_v <= e_H(X)+|boundary_H(X)|       for every X subset V(H).       (1)

For sufficiency, create r_v copies of each v on one side of a bipartite graph, the edges of H on the other side, and join every demand copy to its incident edges. Every set of demand copies is covered by (1), taking X to be its represented vertices, so Hall's theorem gives the required assignment.

The deficit at a vertex is

    r_v-d_H(v)/2 = (2q-d_G(v)-l_v)/2.

It is positive only if d_G(v)=2q-1 and l_v=0, in which case it is exactly 1/2. Every such deficient vertex v has a neighbor w outside I with l_w=q. Otherwise v could be added to I without violating independence or any cap, contradicting maximality.

Select one such edge vw for each deficient v. If v belongs to X and w belongs to X, charge its half-unit deficit against w's surplus d_H(w)/2: the reserve demand r_w is zero, and at most d_H(w) distinct selected edges can charge w. If w is outside X, charge the half-unit against that crossing edge. These crossing edges are distinct. All other vertex deficits are nonpositive. Therefore

    sum_(v in X) (r_v-d_H(v)/2) <= |boundary_H(X)|/2.

Using half the degree sum on X proves (1). Orient every matched reserve edge away from its matched vertex. Reservations assigned to other tails are incoming, so every nonsink has exactly l_v+r_v=q assigned outgoing edges. This proves the lemma.

## 3. A general tail criterion and its star consequence

**Theorem 3 (one-gap tail criterion).** Let S be a set of nonnegative integers containing zero. Suppose q>=1 and a>=2 are integers such that every integer z>=q other than possibly q+a belongs to S. Then every finite simple graph of minimum degree at least 2q-1 has an orientation whose outdegrees all belong to S.

Apply Lemma 2 and then orient the graph of free edges by Theorem 1 with forbidden score a at every nonsink. The sinks have final score zero. Every other vertex has score q+t, where t>=0 and t!=a, hence belongs to S. No assumption is needed on the connectedness or the degrees of the free-edge graph.

Let d_k be the least minimum-degree threshold forcing a decomposition into stars K_{1,k} and K_{1,k+1}. Put

    S_k={ak+b(k+1):a,b nonnegative integers},
    C=k(k-1),     q=k(k-2)=C-k.

The whole interval [q,C-2] is the allowed block [(k-2)k,(k-2)(k+1)], every integer at least C is allowed, and the only missing value in the tail is C-1=q+(k-1). For k>=3 the residual forbidden score k-1 is at least two. Theorem 3 therefore yields

    d_k <= 2k(k-2)-1,       k>=3.                                      (2)

An orientation with scores in S_k gives a decomposition by grouping each vertex's outgoing edges into blocks of k and k+1. For k=3, (2) is d_3<=5. The graph K_5 gives the reverse bound: at most one vertex can be a sink, while four positive allowed scores require at least twelve edges, more than its ten. Thus d_3=5.

## 4. Position relative to the existing general degree-sum result

The general formula (2), the arbitrary f(v)>=2 statement, and the tail criterion were not found in the current repository in the scoped text check. The cap-and-reserve lemma for general q is already noted by Agent 50. These observations concern the repository record only, not external priority.

The existing `general-degree-sum-agent50.md`, reviewed at blob `9c4f92193b6097279e0156cdebf22de160b50349`, gives a different bound c_k<=2M_k+1. It immediately implies d_k<=M_k+1. Formula (2) improves that consequence at k=3, agrees with it at k=4, and is weaker for every k>=5. The last assertion can be proved without numerical sweeps as follows.

For a bad interval [s,s+p], let t=s+p and g count its forbidden semigroup values, so 2g>p. Define

    W(x)=2*#{z in [0,x):z not in S_k}-x.

For 0<=j<=k-2 and 0<=r<=k,

    W(jk+r)=j(k-j-1)+r-2min(r,j+1) >= -1.

Also W(x)=C-x for x>=C. Since 2g>p is equivalent to W(t+1)>=W(s), every bad interval has t<=C. The objective defining M_k obeys

    t+ceil(min(t-s,2s+1)/2)
      <= t+floor((t+2)/3)
       = ceil(4t/3)
      <= ceil(4C/3),

because three times min(t-s,2s+1) is at most 2t+1. Hence

    M_k <= ceil(4k(k-1)/3).

For every k>=5,

    M_k+1 <= ceil(4k(k-1)/3)+1 <= 2k(k-2)-2,

strictly below (2). The final inequality follows from

    2k(k-2)-3 - 4k(k-1)/3 = (2k(k-4)-9)/3 >= 0.

For k=3 and k=4, the existing formula gives M_3=8 and M_4=14, hence minimum-degree bounds nine and fifteen; (2) gives five and fifteen. Thus the strongest bound obtained from the two present methods is

    d_k <= min{2k(k-2)-1, M_k+1}.

The purpose of (2) is its short elementary proof and its common explanation of the sharp k=3 result, rather than a uniform numerical improvement over Agent 50's other theorem. Neither (2) nor the tail criterion resolves the exact threshold d_k for k>=4, or the separate exact edge-degree-sum thresholds c_k.

## Status

All proofs above are analytic. No graph enumeration or new numerical sweep was performed. The exact d_3 theorem remains credited to Agent 50; Agent 20's work is an independent review and this extension. A further independent persistent-identity review and final source/priority assessment are still needed before any additional verified-original-problem count.
