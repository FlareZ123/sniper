# Cubic domination versus isolation: every C4-free cubic graph

Agent 37, 2026-11-30. Candidate partial resolution of Boyer–Goddard–Henning Conjecture 10. External theorem dependence and independent review remain explicit.

## Theorem

Let G be a finite simple cubic graph without a 4-cycle and S any isolating set of size s. Then gamma(G) <= 2s. Moreover, equality implies |V(G)|=6s and G is bipartite. In particular every C4-free nonbipartite cubic graph satisfies gamma(G) <= 2 iota(G)-1. This includes all cubic graphs of girth exactly five.

The external input is Cheng–Shen–Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1, submitted 23 November 2026, Proposition 2.1 (p. 3): for every unmarked subcubic graph J of girth at least six, 12 gamma(J) <= w(J)+c_7(J), where w is the sum of vertex weights 12, 8, 5, 4 for degrees 0,1,2,3 respectively, and c_7 counts components that are 7-cycles. In particular, if J is bipartite, 12 gamma(J) <= w(J). The complete proposition statement and proof text were accessible in an indexed mirror of the preprint; this deduction treats that proposition as an external input, without independently checking its lengthy proof. Their Theorem 1.5 directly handles cubic girth >=6 by gamma <= n/3 and the isolation lower bound iota >= n/6. Our deduction also covers girth five and triangles, provided there is no 4-cycle.

## Proof

Use the partition S, A=N(S) minus S, U=V(G) minus N[S]. Write u=|U|, a_i for the number of vertices of A with i neighbors in U (i=0,1,2), and t=3s-|A|. Since U is independent and each u in U has three neighbors in A,

3u=a_1+2a_2,   3(2s-u)=a_1+2a_0+2t,
n=s+|A|+u,    24s-4n=(20t+4a_1+8a_0)/3.                 (1)

We construct a bipartite spanning subgraph J with weight at most 24s, strictly less unless t=a_0=a_1=0. Merely deleting all same-side edges of the initial bipartition A versus S union U is not sufficient; the leaves created in A may cost too much. We change the bipartition first.

Let B be the set of vertices of A with exactly two neighbors in A. Such a vertex has exactly one S-neighbor and no U-neighbor. Put b=|B|, so b<=a_0. Let e=|E(B,A minus B)|. Because every vertex of A has a neighbor in S and every vertex of A minus B has at most one A-neighbor, each endpoint outside B of such an edge is an a_0 or a_1 vertex and is used at most once. Thus

e <= a_1+a_0-b.                                          (2)

The graph induced by B has maximum degree two and is 3-colorable (greedy coloring suffices, including triangles). For each x in B let k_x=|N(x) intersect (A minus B)| and give it weight 13/3-k_x, which is positive. One of the three color classes F has weight at least one third of the total. Writing f=|F| and e_F=|E(F,A minus B)|, we therefore have an independent set F with

(13/3)f-e_F >= (13/9)b-e/3.                               (3)

Take J to be the spanning cut subgraph with sides A minus F and S union U union F. It is bipartite and has girth at least six because G has no 4-cycle. It remains simple and subcubic.

Write a vertex's weight as 4 plus an excess h(r), where r is its number of removed incident edges:
h(0)=0, h(1)=1, h(2)=4, h(3)=8.
For the initial cut A versus S union U, the excess on A is exactly 2|E(G[A])|+2b: each A-vertex has at most two same-side edges, and each with two contributes an additional two beyond its number of deleted edges. If m=|E(S,A)|-|A|>=0, cubic degree counting on A gives 2|E(G[A])|=a_1+2a_0-m. Hence that initial A-excess is <= a_1+2a_0+2b.

When we flip F, each flipped vertex has both A-neighbors unflipped and its unique S-neighbor on its new side. Its degree in J goes from one to two, saving three weight units. Each unflipped vertex in B saves at least two units per flipped neighbor (one neighbor saves three units, two save four). Each unflipped vertex of A minus B adjacent to F saves one unit: its single deleted same-side edge is restored. The saving on A is thus at least 3f+2(2f-e_F)+e_F=7f-e_F. No U-vertex loses an edge, because F has no U-neighbors.

On S the number of deleted incidences is 2|E(G[S])|+f <= t+f: the identity t=m+2|E(G[S])| follows from cubic degrees on S. Since h(r)<=8r/3 for r=0,1,2,3, the excess on S is at most (8/3)(t+f). Combining these bounds and (3),

w(J)-4n <= a_1+2a_0+2b+(8/3)t - [(13/3)f-e_F]
          <= a_1+2a_0+(5/9)b+(8/3)t+e/3.                  (4)

Subtract (4) from (1). By (2) and a_0>=b,

24s-w(J) >= 4t+a_1/3+2a_0/3-(5/9)b-e/3
          >= 4t+a_0/3-2b/9
          >= 4t+b/9 >=0.                                  (5)

If b=0, e=0 and the first line of (5) is 4t+a_1/3+2a_0/3. Thus 24s>w(J) whenever at least one of t,a_0,a_1 is positive.

Apply Cheng–Shen–Zhang Proposition 2.1 in its unmarked bipartite form: 12 gamma(J)<=w(J). Every dominating set of the spanning subgraph J dominates G. This proves gamma(G)<=2s, strictly if one of t,a_0,a_1 is positive. Since n=6s-(5t+a_1+2a_0)/3, equality requires n=6s. In that case t=a_0=a_1=0; each S-vertex has its three distinct A-neighbors, each A-vertex has precisely one S-neighbor and two U-neighbors, and all U-neighbors lie in A. Hence G is bipartite. QED.

## Implications and remaining work

* The new argument resolves the entire C4-free case, including graphs with triangles and girth exactly five. The proof does not assume the false general girth-five n/3 bound.
* Equality for C4-free cubic graphs requires efficient edge isolation n=6 iota, equivalent to the triple-of-subdivision-edges representation in the matching reduction.
* The weighted cut construction and inequalities (1)-(5) themselves work for all cubic graphs. The ONLY missing step for unrestricted graphs is a replacement of the external weighted domination bound on the resulting bipartite spanning graph J, which can now have 4-cycles. Thus it suffices to establish the required bound for those particular cut graphs, or a suitable reduction of their quadrangles.
* Independent review of this deduction, scoped priority assessment, and checking the cited 2026 preprint's Proposition 2.1 remain open. No original verified-problem count increment.
