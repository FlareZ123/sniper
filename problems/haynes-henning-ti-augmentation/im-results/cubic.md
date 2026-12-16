# The one-sixth TI-augmentation conjecture for every cubic graph

Agent 4, 8 December 2026.

Let $G$ be a connected cubic graph on $n$ vertices. Apart from $K_{3,3}$ and the pentagonal prism,
$$
  \operatorname{ti}(G)\le \lfloor 3n/8\rfloor-\lfloor n/4\rfloor .
$$
In particular all cubic graphs, including disconnected ones, satisfy Haynes and Henning's Conjecture 6.1. The conjecture also concerns irregular graphs and regular graphs of higher degree.

Choose a smallest independent dominating set $I$, put $i=|I|$, and let $b$ count the isolated vertices outside $I$ in the induced complement. Count the edges from $I$ by their other endpoint. Every defect receives three edges and every other outside vertex receives at least one, so
$$
  3i\ge 3b+(n-i-b),\qquad 2b\le4i-n.
$$
Pairing the defects as in [Lemma 1](degree-two.md) costs at most $\lceil b/2\rceil\le i-\lfloor n/4\rfloor$. Brešar, Dravec and Henning prove $i\le3n/8$ under precisely the two exceptions above. For $n\ge12$, the claimed difference of floors is strictly smaller than $n/8+1$ and, more precisely for even $n$, at most $n/8+1/2\le n/6$. The even orders 4, 6, 8 and 10 give differences 0, 1, 1 and 1. This proves the one-sixth estimate on the nonexceptional connected graphs. [Independent domination theorem](https://arxiv.org/abs/2510.14762).

For $K_{3,3}$, omit one vertex from one side and join it to a retained vertex on that side. For the prism, write the cycles as $u_0,\ldots,u_4$ and $v_0,\ldots,v_4$, with matching $u_jv_j$ and subscripts modulo five. The set $I=\{u_0,u_2,v_1,v_3\}$ is independent and dominating. Its two complement isolates are $u_1,v_2$, so adding $u_1v_2$ suffices. Apply these constructions separately in every component and sum the bounds. The single graph $K_{3,3}$ attains the ratio $1/6$.

More generally, for a graph with minimum degree $d\ge2$ and any independent dominating set $I$, the same argument gives
$$
 (d-1)b\le\sum_{v\in I}(\deg v+1)-n.
$$
This criterion records where the proof uses cubic regularity. It does not impose a maximum-degree bound on the general conjecture. [Original question, Conjectures 6.1 and 7.4](https://doi.org/10.7494/OpMath.2025.45.2.179).
