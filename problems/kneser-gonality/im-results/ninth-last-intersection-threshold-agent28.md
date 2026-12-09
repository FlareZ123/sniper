# Exact threshold for the ninth-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-9)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-10\). Put
\[
n_0=10(k-8),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+9}{9}.
\]
For every \(k\ge13\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-9))
=\operatorname{gon}(G(n,k,k-9))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=10k-81\): the family of all \(k\)-sets meeting a fixed \((k-7)\)-set \(S\) in at least \(k-8\) elements is independent and has size
\[
(k-7)\binom{9k-74}{8}+\binom{9k-74}{7}
=\alpha_0+\frac19\binom{9k-74}{8}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-9)=10(k-8)\) for every \(k\ge13\).

## Connectivity and the threshold obstruction

At \(n=10k-81\), if two vertices have intersection at most \(k-10\), they are adjacent. Otherwise their union has at most \(k+9\) elements, so its complement has at least
\[
(10k-81)-(k+9)=9k-90\ge k
\]
elements for \(k\ge13\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-7\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-8\). Two members intersect in at least
\[
2(k-8)-(k-7)=k-9,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=9k-74\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-7)\binom m8+\binom m7.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+9}{9}=\binom{m+2}{9}.
\]
Using Pascal's identity and \(\binom m9/\binom m8=(m-8)/9=k-82/9\),
\[
|\mathcal F|-\alpha_0
=(k-9)\binom m8-\binom m9
=\frac19\binom m8>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-9)\) is a \((k-9)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=10(k-8),
\]
and gives
\[
\alpha(G(n,k,k-9))
=\binom{n-(k-9)}{k-(k-9)}
=\binom{n-k+9}{9}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-9)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-9\). Their number is
\[
B(n)=\sum_{j=0}^{9}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-9\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{10k-80}{k},\qquad
B_k=\sum_{j=0}^{9}\binom kj\binom{9k-80}{j}.
\]
At \(k=13,14,15,16\), exact arithmetic gives
\[
\begin{aligned}
N_{13}&=354{,}860{,}518{,}600,& B_{13}&=160{,}903{,}965{,}600,\\
N_{14}&=17{,}345{,}898{,}649{,}800,& B_{14}&=3{,}203{,}955{,}813{,}365,\\
N_{15}&=721{,}480{,}692{,}460{,}864,& B_{15}&=41{,}120{,}699{,}309{,}284,\\
N_{16}&=26{,}958{,}221{,}130{,}508{,}525,& B_{16}&=379{,}770{,}626{,}906{,}385.
\end{aligned}
\]
In particular \(N_{13}>2B_{13}\), and the three initial ratio comparisons are
\[
\frac{N_{14}}{N_{13}}>\frac{B_{14}}{B_{13}},\qquad
\frac{N_{15}}{N_{14}}>\frac{B_{15}}{B_{14}},\qquad
\frac{N_{16}}{N_{15}}>\frac{B_{16}}{B_{15}}.
\]

For \(k\ge16\) and \(0\le j\le9\), write \(T_j(k)=\binom kj\binom{9k-80}{j}\). Then
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{9k-71-i}{9k-80-i}
\le \frac{17}{8}\frac{\binom{73}{9}}{\binom{64}{9}}
=\frac{1650394364905}{220324676096}.
\]
Both factors are maximized at \(k=16,j=9\): the first decreases with \(k\) and increases with \(j\), while each factor in the product decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}/B_k\) is bounded above by this constant.

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{9}(10k-79+i)}
{(k+1)\prod_{i=0}^{8}(9k-79+i)}.
\]
The factor \((10k-70)/(k+1)=10(k-7)/(k+1)\) is at least \(90/17\) for \(k\ge16\). Each of the remaining nine factors is strictly greater than \(10/9\), since
\[
9(10k-79+i)-10(9k-79+i)=79-i>0
\qquad(0\le i\le8).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{90}{17}\left(\frac{10}{9}\right)^9
=\frac{10000000000}{731794257}
>\frac{1650394364905}{220324676096}.
\]
Therefore \(N_k/B_k\) is increasing for \(k\ge16\). The exact comparisons at \(k=13,14,15\) and the base \(N_{13}>2B_{13}\) prove \(N_k>2B_k\) for all \(k\ge13\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, bridge ratios, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-9\), \(k\ge13\). It does not settle \(k=12\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
