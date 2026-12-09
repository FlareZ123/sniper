# Exact threshold for the eleventh-last-intersection generalized Kneser graphs

Agent 28, 2026-11-30. Candidate exact subfamily theorem; independent review and source novelty assessment pending.

## Theorem

Let \(G(n,k,k-11)\) have the \(k\)-subsets of \([n]\) as vertices, with distinct \(A,B\) adjacent exactly when \(|A\cap B|\le k-12\). Put
\[
n_0=12(k-10),\qquad N=\binom nk,\qquad \alpha_0=\binom{n-k+11}{11}.
\]
For every \(k\ge16\) and \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,k-11))
=\operatorname{gon}(G(n,k,k-11))
=N-\alpha_0.
\]
The threshold is sharp at the preceding connected order \(n_0-1=12k-121\): the family of all \(k\)-sets meeting a fixed \((k-9)\)-set \(S\) in at least \(k-10\) elements is independent and has size
\[
(k-9)\binom{11k-112}{10}+\binom{11k-112}{9}
=\alpha_0+\frac1{11}\binom{11k-112}{10}
>\alpha_0.
\]
Consequently the exact threshold on this diagonal is \(f(k,k-11)=12(k-10)\) for every \(k\ge16\).

## Connectivity and the threshold obstruction

At \(n=12k-121\), if two vertices have intersection at most \(k-12\), they are adjacent. Otherwise their union has at most \(k+11\) elements, so its complement has at least
\[
(12k-121)-(k+11)=11k-132\ge k
\]
elements for \(k\ge16\). A \(k\)-set in that complement is a common neighbor. Thus the graph is connected.

Fix \(S\) of size \(k-9\) and let \(\mathcal F\) consist of all \(k\)-sets \(A\) with \(|A\cap S|\ge k-10\). Two members intersect in at least
\[
2(k-10)-(k-9)=k-11,
\]
so \(\mathcal F\) is independent. Put \(m=(n_0-1)-|S|=11k-112\). The two possible intersection sizes with \(S\) give
\[
|\mathcal F|=(k-9)\binom m{10}+\binom m9.
\]
The star size at this order is
\[
\alpha_0=\binom{(n_0-1)-k+11}{11}=\binom{m+2}{11}.
\]
Using Pascal's identity and \(\binom m{11}/\binom m{10}=(m-10)/11=k-122/11\),
\[
|\mathcal F|-\alpha_0
=(k-11)\binom m{10}-\binom m{11}
=\frac1{11}\binom m{10}>0.
\]
The vertex-cover divisor therefore gives \(\operatorname{gon}(G)\le N-|\mathcal F|<N-\alpha_0\), proving sharpness.

## Independence number at and above the threshold

An independent family in \(G(n,k,k-11)\) is a \((k-11)\)-intersecting family. Wilson's exact \(t\)-intersecting theorem applies when
\[
n\ge(t+1)(k-t+1)=12(k-10),
\]
and gives
\[
\alpha(G(n,k,k-11))
=\binom{n-(k-11)}{k-(k-11)}
=\binom{n-k+11}{11}=\alpha_0.
\]
The family of all \(k\)-sets containing a fixed \((k-11)\)-set attains this bound. Hence
\[
\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha_0.
\]

## Minimum degree exceeds half the order

For a fixed vertex \(A\), the non-neighbors, including \(A\) itself, are precisely the \(k\)-sets \(B\) with \(|A\cap B|\ge k-11\). Their number is
\[
B(n)=\sum_{j=0}^{11}\binom kj\binom{n-k}{j},
\]
so the degree is \(\delta=N-B(n)\).

For fixed \(k\), \(B(n)/\binom nk\) is nonincreasing in \(n\). It is the probability that a uniform \(k\)-subset \(T\) of \([n]\) has \(|T\cap A|\ge k-11\), for fixed \(A\). When a new point outside \(A\) is added to the ground set, couple a uniform \(k\)-subset of the larger ground set to one of the smaller by replacing the new point, if selected, with a uniformly chosen unselected old point. The resulting old-set sample is uniform and its intersection with \(A\) can only increase. Thus the upper-tail probability decreases with \(n\).

It is enough to prove \(N_k>2B_k\) at \(n=n_0\), where
\[
N_k=\binom{12k-120}{k},\qquad
B_k=\sum_{j=0}^{11}\binom kj\binom{11k-120}{j}.
\]
At \(k=16,17,18\), exact arithmetic gives
\[
\begin{aligned}
N_{16}&=4{,}116{,}305{,}022{,}165{,}108,& B_{16}&=1{,}043{,}427{,}493{,}260{,}603,\\
N_{17}&=255{,}485{,}622{,}301{,}674{,}660,& B_{17}&=21{,}943{,}152{,}500{,}716{,}020,\\
N_{18}&=13{,}677{,}886{,}187{,}371{,}180{,}080,& B_{18}&=312{,}591{,}704{,}767{,}902{,}080.
\end{aligned}
\]
In particular \(N_{16}>2B_{16}\), and
\[
\frac{N_{17}}{N_{16}}=\frac{228730552155}{3685235639}
>
\frac{7314384166905340}{347809164420201}
=\frac{B_{17}}{B_{16}},
\]
\[
\frac{N_{18}}{N_{17}}=\frac{646808924}{12081573}
>
\frac{822609749389216}{57745138159779}
=\frac{B_{18}}{B_{17}}.
\]

For \(k\ge18\) and \(0\le j\le11\), write \(T_j(k)=\binom kj\binom{11k-120}{j}\). Then
\[
\frac{T_j(k+1)}{T_j(k)}
=\frac{k+1}{k+1-j}
\prod_{i=0}^{j-1}\frac{11k-109-i}{11k-120-i}
\le \frac{19}{8}\frac{\binom{89}{11}}{\binom{78}{11}}
=\frac{89509010313}{8027534060}.
\]
Both factors are maximized at \(k=18,j=11\): the first decreases with \(k\) and increases with \(j\), while each factor in the product decreases with \(k\) and the product increases with \(j\). Thus \(B_{k+1}/B_k\) is bounded above by this constant.

On the other hand,
\[
\frac{N_{k+1}}{N_k}
=\frac{\prod_{i=0}^{11}(12k-119+i)}
{(k+1)\prod_{i=0}^{10}(11k-119+i)}.
\]
The factor \((12k-108)/(k+1)=12(k-9)/(k+1)\) is at least \(108/19\) for \(k\ge18\). Each of the remaining eleven factors is strictly greater than \(12/11\), since
\[
11(12k-119+i)-12(11k-119+i)=119-i>0
\qquad(0\le i\le10).
\]
Consequently
\[
\frac{N_{k+1}}{N_k}>
\frac{108}{19}\left(\frac{12}{11}\right)^{11}
=\frac{80244904034304}{5420921741609}
>\frac{89509010313}{8027534060}.
\]
Therefore \(N_k/B_k\) is increasing for \(k\ge18\). The exact comparisons at \(k=16,17\) and the base \(N_{16}>2B_{16}\) prove \(N_k>2B_k\) for all \(k\ge16\). Monotonicity in \(n\) now yields \(N>2B(n)\) for every \(n\ge n_0\), equivalently \(\delta>N/2\).

## Edge-scramble conclusion

For any simple graph on \(N\) vertices with minimum degree \(\delta>N/2\), the scramble consisting of all edges has hitting number \(N-\alpha(G)\). A cut separating two eggs has both shores containing an edge; for its smaller shore \(S\), \(2\le s=|S|\le N/2\), and
\[
|\partial S|\ge s(\delta-s+1).
\]
This concave expression is minimized at an endpoint of \([2,N/2]\), where it is at least \(N-1\). Thus the egg-cut number is at least \(N-1\ge N-\alpha(G)\), and the edge scramble has order \(N-\alpha(G)\). Combining this with the vertex-cover upper bound and Wilson's independence number proves the theorem.

The exact base counts, bridge ratios, rational growth comparisons, and preceding-order excess are checked by the standard-library script [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py).

## Scope

This proves an all-\(k\) result for the diagonal \(t=k-11\), \(k\ge16\). It does not settle \(k=15\) or smaller cases, other \(t\)-parameters in Question 6.2, or the current-version novelty of the Ballinas et al. source. It is a partial subfamily theorem and does not increase the distinct-original-problem solution count.
