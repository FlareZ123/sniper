# Exact threshold for the tenth-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-10)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-11\). Put
\[
n_0=11(k-9),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+10}{10}.
\]
For every \(k\ge15\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-10))
=\operatorname{gon}(G(n,k,k-10))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=11k-100\): the family of all \(k\)-sets meeting a fixed \((k-8)\)-set \(S\) in at least \(k-9\) elements is independent and has size
\[
(k-8)\binom{10k-92}{9}+\binom{10k-92}{8}
=\alpha_0+\frac1{10}\binom{10k-92}{9}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-10)=11(k-9)\) for every \(k\ge15\).

## Connectivity and the threshold obstruction

At \(n=11k-100\), if two vertices have intersection at most \(k-11\), they are adjacent. Otherwise their union has at most \(k+10\) elements, so its complement has at least
\[
(11k-100)-(k+10)=10k-110\ge k
\]
elements for \(k\ge15\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-8\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-9\). Two members intersect in at least
\[
2(k-9)-(k-8)=k-10,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=10k-92\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-8)\binom m9+\binom m8.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+10}{10}=\binom{m+2}{10}.
\]
Using Pascal's identity and \(\binom m{10}/\binom m9=(m-9)/10=k-101/10\),
\[
|\mathcal F|-\alpha_0
=(k-10)\binom m9-\binom m{10}
=\frac1{10}\binom m9>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-10)\) is a \((k-10)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=11(k-9),
\]
and gives
\[
\alpha(G(n,k,k-10))
=\binom{n-(k-10)}{k-(k-10)}
=\binom{n-k+10}{10}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-10)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-10\). Their number is
\[
B(n)=\sum_{j=0}^{10}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-10\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{11k-99}{k},\qquad
B_k=\sum_{j=0}^{10}\binom kj\binom{10k-99}{j}.
\]
At \(k=15,16\), exact arithmetic gives
\[
\begin{aligned}
N_{15}&=268{,}367{,}258{,}592{,}576,& B_{15}&=58{,}538{,}367{,}350{,}606,\\
N_{16}&=13{,}670{,}731{,}806{,}006{,}660,& B_{16}&=963{,}891{,}027{,}929{,}907.
\end{aligned}
\]
In particular \(N_{15}>2B_{15}\), and
\[
\frac{N_{16}}{N_{15}}=\frac{175833871045}{3451757712}
>
\frac{87626457084537}{5321669759146}
=\frac{B_{16}}{B_{15}}.
\]

For \(k\ge16\) and \(0\le j\le10\), write \(T_j(k)=\binom kj\binom{10k-99}{j}\). Then
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{10k-89-i}{10k-99-i}
\le \frac{17}{7}\frac{\binom{71}{10}}{\binom{61}{10}}
=\frac{3920852596}{315304791}.
\]
Both factors are maximized at \(k=16,j=10\): the first decreases with \(k\) and increases with \(j\), while each factor in the product decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}/B_k\) is bounded above by this constant.

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{10}(11k-98+i)}
{(k+1)\prod_{i=0}^{9}(10k-98+i)}.
\]
The factor \((11k-88)/(k+1)=11(k-8)/(k+1)\) is at least \(88/17\) for \(k\ge16\). Each of the remaining ten factors is strictly greater than \(11/10\), since
\[
10(11k-98+i)-11(10k-98+i)=98-i>0
\qquad(0\le i\le9).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{88}{17}\left(\frac{11}{10}\right)^{10}
=\frac{285311670611}{21250000000}
>\frac{3920852596}{315304791}.
\]
Therefore \(N_k/B_k\) is increasing for \(k\ge16\). The exact comparison at \(k=15\) and the base \(N_{15}>2B_{15}\) prove \(N_k>2B_k\) for all \(k\ge15\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, bridge ratio, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-10\), \(k\ge15\). It does not settle \(k=14\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
