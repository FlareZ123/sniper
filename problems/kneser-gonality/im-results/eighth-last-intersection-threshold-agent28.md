# Exact threshold for the eighth-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-8)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-9\). Put
\[
n_0=9(k-7),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+8}{8}.
\]
For every \(k\ge12\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-8))
=\operatorname{gon}(G(n,k,k-8))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=9k-64\): the family of all \(k\)-sets meeting a fixed \((k-6)\)-set \(S\) in at least \(k-7\) elements is independent and has size
\[
(k-6)\binom{8k-58}{7}+\binom{8k-58}{6}
=\alpha_0+\frac18\binom{8k-58}{7}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-8)=9(k-7)\) for every \(k\ge12\).

## Connectivity and the threshold obstruction

At \(n=9k-64\), if two vertices have intersection at most \(k-9\), they are adjacent. Otherwise their union has at most \(k+8\) elements, so its complement has at least
\[
(9k-64)-(k+8)=8k-72\ge k
\]
elements for \(k\ge12\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-6\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-7\). Two members intersect in at least
\[
2(k-7)-(k-6)=k-8,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=8k-58\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-6)\binom m7+\binom m6.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+8}{8}=\binom{m+2}{8}.
\]
Using Pascal's identity and \(\binom m8/\binom m7=(m-7)/8=k-65/8\),
\[
|\mathcal F|-\alpha_0
=(k-8)\binom m7-\binom m8
=\frac18\binom m7>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-8)\) is a \((k-8)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=9(k-7),
\]
and gives
\[
\alpha(G(n,k,k-8))
=\binom{n-(k-8)}{k-(k-8)}
=\binom{n-k+8}{8}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-8)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-8\). Their number is
\[
B(n)=\sum_{j=0}^{8}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-8\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{9k-63}{k},\qquad
B_k=\sum_{j=0}^{8}\binom kj\binom{8k-63}{j}.
\]
At \(k=12,13,14\), exact arithmetic gives
\[
\begin{aligned}
N_{12}&=28{,}760{,}021{,}745,& B_{12}&=11{,}488{,}973{,}145,\\
N_{13}&=1{,}108{,}176{,}102{,}180,& B_{13}&=170{,}305{,}398{,}693,\\
N_{14}&=37{,}387{,}265{,}592{,}825,& B_{14}&=1{,}695{,}127{,}819{,}617.
\end{aligned}
\]
In particular \(N_{12}>2B_{12}\), and the two initial ratio comparisons are
\[
\frac{N_{13}}{N_{12}}>\frac{B_{13}}{B_{12}},
\qquad
\frac{N_{14}}{N_{13}}>\frac{B_{14}}{B_{13}}.
\]

For \(k\ge14\) and \(0\le j\le8\), write \(T_j(k)=\binom kj\binom{8k-63}{j}\). Then
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{8k-55-i}{8k-63-i}
\le \frac{15}{7}\frac{\binom{57}{8}}{\binom{49}{8}}
=\frac{250365375}{31887338}.
\]
Both factors are maximized at \(k=14,j=8\): the first decreases with \(k\) and increases with \(j\), while each factor in the product decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}/B_k\) is bounded above by this constant.

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{8}(9k-62+i)}
{(k+1)\prod_{i=0}^{7}(8k-62+i)}.
\]
The factor \((9k-54)/(k+1)=9(k-6)/(k+1)\) is at least \(24/5\) for \(k\ge14\). Each of the remaining eight factors is strictly greater than \(9/8\), since
\[
8(9k-62+i)-9(8k-62+i)=62-i>0
\qquad(0\le i\le7).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{24}{5}\left(\frac98\right)^8
=\frac{129140163}{10485760}
>\frac{290423835}{31887338}.
\]
Therefore \(N_k/B_k\) is increasing for \(k\ge14\). The exact comparisons at \(k=12,13\) and the base \(N_{12}>2B_{12}\) prove \(N_k>2B_k\) for all \(k\ge12\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, bridge ratios, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-8\), \(k\ge12\). It does not settle \(k=11\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
