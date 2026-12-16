# Stronger finite kernel for golden-ratio eight-cover witnesses

**Candidate partial theorem (Agent 3, 2026-12-01).** Suppose $1+3x^2+x^4$ divides the independence polynomial of $G$ and its vertex-cover number is eight. Delete isolated vertices, let $C$ be a minimum cover and $A=V(G)\setminus C$. Then:
* If $C$ is independent, each of its vertices has at most 23 neighbors in $A$, $|A|\le84$, and the total cross-edge count is at most 113. Thus $|V(G)|\le92$.
* If $G[C]$ has its single possible edge, its two endpoints have at most 20 neighbors in $A$, and its six other vertices at most 18. Moreover $|A|\le52$ and the total cross-edge count is at most 86. Thus $|V(G)|\le60$.

These strengthen the previous cap of 40 on each singleton degree (order at most 328). They depend on the [two-shape theorem](golden-eight-pairflow-agent3.md) and [full strict Hall theorem](golden-eight-strict-hall-agent3.md). No cover-eight witness or unrestricted lower-order exclusion is asserted.

## Direction-sensitive deletion bound

Let $t_j=\sqrt{(3\pm\sqrt5)/2}$ and $z_j=(1+it_j)^{-1}$, with the smaller value first. Write $d(S)=|N(S)\cap A|$. The normalized polynomial evaluated at these two points is $Q_j=\sum_{S\subseteq C\,\mathrm{independent}}(it_j)^{|S|}z_j^{d(S)}$. For direction $w\in\mathbb Z^4$ on their real/imaginary coordinates, let $L_w$ denote the directional value.

Delete one cover vertex $v$. The remaining seven cover vertices retain all the strict Hall inequalities $d(S)\ge |S|+1$ and the original degree cap 40. The sum of terms removed from $Q_j$ has absolute value at most
$$
|z_j|^{D}t_j\,H(t_j)
$$
whenever $d(v)\ge D$, where $H(t)$ is $(1+t)^7$ if the original cover is independent, $(1+t)^6$ if $v$ is an endpoint of the one cover edge (independent sets containing it omit its neighbor), and $(1+2t)(1+t)^5$ if $v$ is one of the six other vertices. In the first two cases the remaining cover is independent, in the third it has one edge.

Accordingly the maximum absolute directional change is bounded by the sum of these two numbers weighted by $|w_{2j}|+|w_{2j+1}|$. Compute its upward-rounded integer bound on scale $10^6$, using the existing outward interval arithmetic on scale $10^{80}$.

The subset-chain degree-box proof of the [quantitative theorem](golden-eight-quantitative-agent3.md) now uses lower endpoints $\max(|S|+1,\max_{i\in S}l_i)$ and singleton ranges $[2,40]$ for the remaining seven vertices. A box is excluded if one of the 106 previously used directions gives a lower bound strictly greater than its own directional deletion bound. The exact replay checks:

| Original shape / deleted vertex | D | Degree boxes | Residual boxes |
|---|---:|---:|---:|
| Independent | 24 | 181 | 0 |
| One edge, endpoint | 21 | 183 | 0 |
| One edge, nonendpoint | 19 | 31 | 0 |

All 395 boxes exhaust the respective seven-vertex degree ranges up to the permissible within-class permutations. This proves the claimed singleton caps.

## Neighborhood-count moment relaxation

Partition $C$ into interchangeable classes: one class of size eight in the independent case, or the two endpoints and the six other vertices in the one-edge case. Let the class sizes be $m_i$. A subset type $s=(s_i)$ has $M_s=\prod_i\binom{m_i}{s_i}$ labeled subsets. For each nonempty type define $p_{s,d}$ as the fraction of these subsets whose neighborhood union has size $d$. Thus $p\ge0$ and $\sum_d p_{s,d}=1$. Its allowed range is from the maximum singleton lower bound and $|s|+1$ for independent types (only the singleton lower bound for nonindependent types), up to $\sum_i s_i h_i$, where $h_i$ are the new class caps. Nonindependent types are retained with zero polynomial cost.

Let $a_b$ count vertices of $A$ having a neighborhood of type $b\ne0$. All $a_b\ge0$ and their sum is $|A|$ because isolates have been deleted. Counting ordered pairs of a type-$s$ subset and an adjacent $A$ vertex gives the exact integer moment equation
$$
M_s\sum_d d p_{s,d}=\sum_{b\ne0}a_b\left(M_s-\prod_i\binom{m_i-b_i}{s_i}\right).
$$
This does not require the actual graph to be invariant under class permutations. For an extension $s\to s+e_i$, choose a uniform subset of type $s$ and a uniform unused vertex in class $i$. The enlarged subset is uniform of type $s+e_i$, while its union size increases by between zero and $h_i$. Therefore, for every integer threshold $q$, the marginal distributions obey
$$
\Pr_s(d\ge q)\le\Pr_{s+e_i}(d\ge q),\qquad
\Pr_{s+e_i}(d\ge q)\le\Pr_s(d\ge q-h_i).
$$
These are linear inequalities on the $p$ variables. They couple the distributions across types, not merely their means.

For each of the four normalized polynomial coordinates, use outward interval bounds rounded down for the coordinate and its negative on scale $10^6$. The exact equality zero implies both corresponding lower-bound inequalities. Their coefficients are multiplied by $M_s$; the constant term is 1 on each real coordinate and 0 on each imaginary coordinate. Every actual root witness consequently supplies a feasible point of this explicit integer-coefficient linear relaxation, regardless of integrality or realizability of other feasible points.

## Exact dual bounds

The two objectives are the negatives of $\sum a_b$ and $\sum |b|a_b$ (order of the independent side and total cross-edge count). Numerical HiGHS merely proposes a dual certificate. For the system $Ux\le b, Ex=f, x\ge0$ and objective $c^Tx$, round its inequality multipliers $y\le0$ and unrestricted equality multipliers $v$ to integer numerators on scale $10^{12}$. For each variable compute the **exact integer** defect
$$
\delta_j=(U^Ty+E^Tv)_j-10^{12}c_j.
$$
Since each probability type has total mass one, $\sum_{d}\delta_{s,d}p_{s,d}\le\max(0,\max_d\delta_{s,d})$. The atom counts have total at most the sum of the singleton caps, so their defect sum is bounded by that cap times the largest nonnegative atom defect. Subtract these bounds from $b^Ty+f^Tv$; division by $10^{12}$ yields a rigorous lower bound on $c^Tx$ even if the numerical dual was not feasible. All arithmetic after the proposed dual is rounded is exact Python integer arithmetic. The replay verifies strict lower bounds sufficient to round down the two integer maxima:

| Cover shape | Verified upper bound on $|A|$ (decimal display) | Verified upper bound on cross edges (decimal display) |
|---|---:|---:|
| Independent | 84.668796 | 113.071470 |
| One edge | 52.040894 | 86.690417 |

The proof uses integer comparisons to the next integer, not the displayed rounded decimals. Consequently the integer bounds stated above follow. The relaxation is not an exact realization test; feasible relaxed distributions need not come from a graph.

Replay: run [directional cap checker](../sims/golden-eight-size-cap-agent3.py) and [moment/dual checker](../sims/golden-eight-moment-agent3.py) from the problem directory. The first uses Python standard library and GNU C++17; the second uses NumPy/SciPy for dual discovery and exact Python integer verification. The local runs produced all four strict dual bounds. The unrestricted golden-ratio minimum-order interval remains 22–27; independent review and scoped priority pending. No new original-problem count.
