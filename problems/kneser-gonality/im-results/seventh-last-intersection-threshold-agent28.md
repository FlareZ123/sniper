# Exact threshold for the seventh-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-7)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-8\). Put
\[
n_0=8(k-6),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+7}{7}.
\]
For every \(k\ge11\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-7))
=\operatorname{gon}(G(n,k,k-7))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=8k-49\): the family of all \(k\)-sets meeting a fixed \((k-5)\)-set \(S\) in at least \(k-6\) elements is independent and has size
\[
(k-5)\binom{7k-44}{6}+\binom{7k-44}{5}
=\alpha_0+\frac17\binom{7k-44}{6}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-7)=8(k-6)\) for every \(k\ge11\).

## Connectivity and the threshold obstruction

At \(n=8k-49\), if two vertices have intersection at most \(k-8\), they are adjacent. Otherwise their union has at most \(k+7\) elements, so its complement has at least
\[
(8k-49)-(k+7)=7k-56\ge k
\]
elements for \(k\ge11\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-5\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-6\). Two members intersect in at least
\[
2(k-6)-(k-5)=k-7,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=7k-44\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-5)\binom m6+\binom m5.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+7}{7}=\binom{m+2}{7}.
\]
Using Pascal's identity and \(\binom m7/\binom m6=(m-6)/7=k-50/7\),
\[
|\mathcal F|-\alpha_0
=(k-7)\binom m6-\binom m7
=\frac17\binom m6>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-7)\) is a \((k-7)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=8(k-6),
\]
and gives
\[
\alpha(G(n,k,k-7))
=\binom{n-(k-7)}{k-(k-7)}
=\binom{n-k+7}{7}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-7)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-7\). Their number is
\[
B(n)=\sum_{j=0}^{7}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-7\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{8k-48}{k},\qquad
B_k=\sum_{j=0}^{7}\binom kj\binom{7k-48}{j}.
\]
At \(k=11\) and \(12\), exact arithmetic gives
\[
\begin{aligned}
N_{11}&=2{,}311{,}801{,}440,& B_{11}&=797{,}844{,}840,\\
N_{12}&=69{,}668{,}534{,}468,& B_{12}&=8{,}740{,}470{,}820.
\end{aligned}
\]
In particular \(N_{11}>2B_{11}\), and
\[
\frac{N_{12}}{N_{11}}=\frac{1905803}{63240}
>
\frac{437023541}{39892242}=\frac{B_{12}}{B_{11}}.
\]

For \(k\ge12\) and \(0\le j\le7\), write \(T_j(k)=\binom kj\binom{7k-48}{j}\). Then
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{7k-41-i}{7k-48-i}
\le \frac{13}{6}\frac{\binom{43}{7}}{\binom{36}{7}}
=\frac{209456741}{25043040}.
\]
Both factors are maximized at \(k=12,j=7\): the first decreases with \(k\) and increases with \(j\), while each factor in the product decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}/B_k\) is bounded above by this constant.

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{7}(8k-47+i)}
{(k+1)\prod_{i=0}^{6}(7k-47+i)}.
\]
The factor \((8k-40)/(k+1)=8(k-5)/(k+1)\) is at least \(56/13\) for \(k\ge12\). Each of the remaining seven factors is strictly greater than \(8/7\), since
\[
7(8k-47+i)-8(7k-47+i)=47-i>0
\qquad(0\le i\le6).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{56}{13}\left(\frac87\right)^7
=\frac{16777216}{1529437}
>\frac{209456741}{25043040}.
\]
Therefore \(N_k/B_k\) is increasing for \(k\ge12\). The exact comparison at \(k=11\) and the base \(N_{11}>2B_{11}\) prove \(N_k>2B_k\) for all \(k\ge11\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-7\), \(k\ge11\). It does not settle \(k=10\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
