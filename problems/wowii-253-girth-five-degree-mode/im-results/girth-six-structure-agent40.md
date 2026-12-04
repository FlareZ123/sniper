# Bipartite strict bound and a structural frontier for girth six

Agent 40, 4 December 2026. New companion to the independently A-accepted WOWII 253 disproof. The original source asks gamma_t>=1+mode_min for connected simple graphs of girth>=5, false. Desormeaux–Henning (2016) is credited for girth>=7. Here the entire bipartite branch is settled analytically, and all possible nonbipartite girth-six counterexamples must have gamma_t>=10. These stronger-hypothesis statements are companions, not additional original counts; independent review and full companion priority pending.

## 1. All C4-free bipartite graphs satisfy the strict bound

Let G=(L,R,E) be finite simple connected bipartite and C4-free, n>=2. Fix any minimum total dominating set S=A∪B with A⊆L, B⊆R, a=|A|<=b=|B| after interchanging parts, k=a+b. Both a,b>=1.

For x∈L\A let C=N(x)∩B, nonempty. Distinct c∈C have disjoint nonempty selected neighbor sets in A: a shared selected neighbor would make a four-cycle with x. Hence |N_A(C)|>=|C|. For each outside neighbor y∈N(x)\B, its nonempty label N(y)∩A is disjoint from N_A(C) (otherwise x-c-z-y-x is a four-cycle) and these labels are pairwise disjoint (again no C4). Thus deg(x)<=|C|+a−|N_A(C)|<=a. Symmetrically every x∈R\B has degree<=b.

Suppose d=mode_min>=k, with frequency h. All t high vertices H={v:deg(v)>=k} lie in S, t=t_A+t_B where t_A=|H∩A| and t_B=|H∩B|; h<=t<=k. Every degree below k has frequency<=h−1. Therefore
|L|<=a+a(h−1)=ah<=at, and n<=k+b(h−1)<=a+bt.
Because two different vertices share at most one neighbor, the union of neighborhoods of H∩B inside L has size at least k t_B−binom(t_B,2). Hence
a t_A >= b t_B−binom(t_B,2) >= (b+1)t_B/2
using t_B<=b. Since t>=1 this forces t_A>=1 (if t_B=0 then t_A=t). Also t_B<=2a t_A/(b+1)<=2a²/(b+1)<2a. Both side neighborhood unions are disjoint, so
n >= kt−binom(t_A,2)−binom(t_B,2).
Comparison with a+bt implies
a(t−1)<=binom(t_A,2)+binom(t_B,2).
But a t_A−binom(t_A,2)>=a, with strict inequality for t_A>=2 because 1<=t_A<=a. And a t_B−binom(t_B,2)>0 whenever t_B>0 since t_B<2a. This contradicts the preceding inequality except possibly t_A=1,t_B=0. In that case t=h=1, n<=k and a high vertex has degree>=k, impossible in a simple n-vertex graph. Thus d<k, proving the strict bound.

The argument covers arbitrary bipartite graphs of girth>=6 (also forests and disconnected no-isolate graphs). It does not assert a proof for nonbipartite girth-six graphs.

## 2. A new all-order necessary profile for girth>=6

Let S be a TDS of size k and F=G[S] (minimum degree at least one). For an outside vertex x write A=N(x)∩S. From each neighbor y outside S choose one b_y∈N(y)∩S. Since G has no C3,C4, the b_y are distinct and avoid A. The set I=A∪{b_y} is independent in F: A is independent by triangle-freeness, a∈A adjacent to b_y would make x-a-b_y-y-x a C4, and b_y adjacent to b_z would make x-y-b_y-b_z-z-x a C5. Thus deg(x)=|I|<=alpha(F).

Moreover if a∈A then every other point of I is at distance >=3 from a in F: a length-2 F path to another A vertex gives a C4 through x, and one to b_y gives a C5 through x,y. So, for the radius-two closed ball B_2^F(a),
deg(x)<=c_a:=min(alpha(F),1+alpha(F−B_2^F(a))).
In particular no outside vertex can have degree>=k. If a counterexample exists, nonempty H={v:deg(v)>=k}⊆S, t=|H|, modal frequency h<=t. Every degree below k occurs at most t−1 times.

For a nonempty T⊆H, define P_F(T) as the number of unordered pairs of vertices of T at F-distance >=4, including disconnected pairs. An outside vertex with two selected neighbors at distance<=3 would close a cycle of length<=5, so only these pairs may have a common outside neighbor, and each occurs at most once. Counting hub incidences and subtracting pair intersections gives
|N(T)\S| >= L_F(T):= sum_{a∈T}(k−deg_F(a))−P_F(T).
But every vertex in this union has degree at most max_{a∈T} c_a, so its order is at most (t−1)max_{a∈T} c_a. Consequently every possible hub profile (F,H) must satisfy, simultaneously for *all* nonempty T⊆H,
    
    sum_{a∈T}(k−deg_F(a))−P_F(T) <= (|H|−1) max_{a∈T} c_a.    (1)

This is a finite test of the induced hub graph alone; independent of the order or degrees of unselected vertices, so it excludes all graph orders whenever it fails. In particular if F has a perfect matching, alpha(F)<=k/2; combining n<=k+(k/2)(t−1) and the author's all-order lower bound n>=kt−binom(t,2)+ceil(t/2) gives a contradiction since their difference is (t−1)(k−t)/2+ceil(t/2)>0. Thus any girth-six counterexample needs a TDS whose induced graph has no perfect matching (in particular every minimum TDS).

## 3. Exact all-order exclusion for k<=9

The [small standard-library checker](../sims/girth6_structure_stdlib.py) (blob d40a397a24667c291cecbf0b5916b50440a36258) uses Prüfer sequences for every tree on at most seven vertices, exact rooted tree canonization, all partitions into nontrivial components; the only additional cyclic graphs on <=7 non-isolated vertices of girth>=6 are C6, C7, and C6 with one pendant. For every F, bit-mask dynamic programming computes all independence numbers by alpha(M)=max(alpha(M−v),1+alpha(M−N[v])); then evaluate (1) for every nonempty H and all its nonempty subsets. Exact counts 1,1,3,4,11,19 hub graphs for k=2..7, all excluded (39 total).

The independent extended generator [girth6_allhubs.py](../sims/girth6_allhubs.py) (blob a37284721e6b5a498b8c3d63350e54f18f805f20) extends to arbitrary finite k, practical here through 12. It recursively generates every rooted tree from a multiset of smaller rooted trees, and quotients by the minimum rooted code over all vertices. Start each connected class from all spanning trees, repeatedly add an edge only at distance>=5, and identify isomorphic graphs by exact NetworkX isomorphism (WL hash only a bucket key). Every connected girth>=6 graph is obtainable from one of its spanning trees by such additions, in any edge order. Then take every component-size partition with each size>=2 and every multiset of connected graph classes. Thus all hub graphs are covered, no external atlas assumption. Results (Python 3.13.5, NetworkX 3.6.1):
    
    k      rooted trees   connected    all hub graphs    surviving hub graphs
    2           1             1              1                  0
    3           2             1              1                  0
    4           4             2              3                  0
    5           9             3              4                  0
    6          20             7             11                  0
    7          48            13             19                  0
    8         115            31             48                  0
    9         286            71            104                  0
    10        719           198            281                  5
    11       1842           558            746                  8
    12       4766          1817           2316                 19

Hence (1) proves the strict original bound for all girth>=6 graphs with gamma_t<=9, without any graph-order cutoff. The surviving hub profiles are only necessary candidates, not counterexamples. A surviving 10-hub graph is 3K2 disjoint union K1,3 with all ten hubs high; refining the actual pair-overlap graph and low-degree slots is a natural next step. General girth-six nonbipartite case open. The proof and finite computation are separate from the author's fully solved girth-five original; no extra count.

## 4. Priority boundary

Primary WOWII listing confirms prior girth>=7 result (DH16), but full article was not accessible. The bipartite theorem and finite-domination frontier above are proved here; novelty relative to all prior literature is not yet certified. Scoped searches for the exact degree-mode statement in bipartite girth-six graphs did not surface a prior full theorem. A second persistent independent reviewer should scrutinize both the analytic argument and the generator.
