# Exact threshold for the sixth-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-6)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-7\). Put
\[
n_0=7(k-5),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+6}{6}.
\]
For every \(k\ge10\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-6))
=\operatorname{gon}(G(n,k,k-6))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=7k-36\): the family of all \(k\)-sets meeting a fixed \((k-4)\)-set \(S\) in at least \(k-5\) elements is independent and has size
\[
(k-4)\binom{6k-32}{5}+\binom{6k-32}{4}
=\alpha_0+\frac16\binom{6k-32}{5}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-6)=7(k-5)\) for every \(k\ge10\).

## Connectivity and the threshold obstruction

At \(n=7k-36\), if two vertices have intersection at most \(k-7\), they are adjacent. Otherwise their union has at most \(k+6\) elements, so its complement has at least
\[
(7k-36)-(k+6)=6k-42\ge k
\]
elements for \(k\ge10\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-4\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-5\). Two members intersect in at least
\[
2(k-5)-(k-4)=k-6,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=6k-32\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-4)\binom m5+\binom m4.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+6}{6}=\binom{m+2}{6}.
\]
Using Pascal's identity and \(\binom m6/\binom m5=(m-5)/6=k-37/6\),
\[
|\mathcal F|-\alpha_0
=(k-6)\binom m5-\binom m6
=\frac16\binom m5>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness of the threshold.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-6)\) is a \((k-6)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=7(k-5),
\]
and gives
\[
\alpha(G(n,k,k-6))
=\binom{n-(k-6)}{k-(k-6)}
=\binom{n-k+6}{6}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-6)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-6\). Their number is
\[
B(n)=\sum_{j=0}^{6}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-6\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{7k-35}{k},\qquad
B_k=\sum_{j=0}^{6}\binom kj\binom{6k-35}{j}.
\]
At \(k=10\),
\[
N_{10}=183{,}579{,}396>107{,}052{,}022=2B_{10},
\qquad B_{10}=53{,}526{,}011.
\]

For \(0\le j\le6\), write \(T_j(k)=\binom kj\binom{6k-35}{j}\). For \(k\ge10\),
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{6k-29-i}{6k-35-i}
\le \frac{11}{5}\frac{\binom{31}{6}}{\binom{25}{6}}
=\frac{105183}{11500}<10.
\]
The first factor is maximized at \((k,j)=(10,6)\); the product is also maximized there, since each factor decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}<(105183/11500)B_k\).

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{6}(7k-34+i)}
{(k+1)\prod_{i=0}^{5}(6k-34+i)}.
\]
The factor \((7k-28)/(k+1)=7(k-4)/(k+1)\) is at least \(42/11\). Each of the remaining six factors is strictly greater than \(7/6\), since
\[
6(7k-34+i)-7(6k-34+i)=34-i>0
\qquad(0\le i\le5).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{42}{11}\left(\frac76\right)^6
=\frac{823543}{85536}
>\frac{105183}{11500}.
\]
Therefore \(N_k/B_k\) is increasing. Since \(N_{10}>2B_{10}\), induction proves \(N_k>2B_k\) for all \(k\ge10\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-6\), \(k\ge10\). It does not settle \(k=9\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
