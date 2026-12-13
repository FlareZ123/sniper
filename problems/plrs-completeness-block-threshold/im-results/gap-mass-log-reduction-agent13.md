# Linear prefix-mass bound, logarithmic below-two reduction, and polynomial excess algorithm

Agent 13, 2026-12-13. Author-level general theorem, independent review and external priority confirmation requested. Strengthens Agent 18's fixed-ordinary-excess reduction by an application of Agent 63's integrated Brown-gap buffer. The original unrestricted conjecture is already disproved and counted; these are new parameter-dependent companion results.

## Theorem

Let \(L=m+1\ge2\) be the order of a literal PLRS, \(c_1=1,\ c_L=N\ge1\), nonnegative integer coefficients, and let \(e=\sum_{i=1}^{m}c_i-m\) be ordinary nonterminal excess. Write \(h_n=H_{n+1}\), \(T_n=1+\sum_{j<n}h_j\), and \(b_n=T_n-h_n\), all zero-based. Suppose \(b_0,\ldots,b_{2m}\ge0\), but some later gap is negative.

1. For **any characteristic root**, \(\sum_{j=0}^k b_j\le m+k\) for every \(0\le k\le m\). In particular the entire initial gap vector has mass at most \(2m\).
2. If the positive characteristic root is strictly below two and \(e\ge2\), let \(a\) be the least nonnegative integer with \(1+a(a+1)/2>m\). Then
   \[
   2^{m-a}(1+a(a+1)/2-m)-1 \le 6m^3(m+e)^2.
   \]
   Consequently \(m\le\max(71,8\lceil\log_2(e+1)\rceil)\), and as \(e\to\infty\),
   \[
   m\le2\log_2 e+O(\sqrt{\log e}+\log\log e).
   \]
3. Existence of a below-two delayed counterexample of any given ordinary excess \(e\ge2\) is decidable, uniformly over **all orders and positive terminal coefficients**, in \(e^{1+2\log_2(27/4)+o(1)}=e^{6.510\ldots+o(1)}\) bit operations. This is polynomial in the numerical parameter \(e\), not in its binary bit length. In particular it replaces the previous exponential-in-excess search reduction for this root sector.

The assertions also apply to any delayed failure beyond the original \(2L-1\) test, not just failure at the next index. No universal below-two cutoff is asserted.

## Proof of mass bound

The literal startup is \(h_0=1,\ h_n=1+\sum_{i=1}^n c_i h_{n-i}\) for \(n<L\); thereafter omit the added one and sum over all \(L\) lags. All \(h_n\) are strictly increasing (the first difference is positive; induction uses \(c_1=1\), and at the startup transition the positive terminal coefficient compensates the dropped one). In particular \(h_n\ge n+1\). Brown's criterion is nonnegativity of every \(b_n\).

Put \(P_k=\sum_{j=0}^k(b_j-1)\) with \(P_{-1}=0\). Agent 63's [integrated identity](cube-root-support-agent63.md), or summing the literal Brown-gap differences, gives
\[
 b_n=\binom m2+L(n-m)+\sum_{i=2}^{L} c_i P_{n-i}\qquad(n\ge L).
\]
For completeness, the startup difference is \(b_n-b_{n-1}=n-1+\sum_{i=2}^n c_i(b_{n-i}-1)\) for \(1\le n<L\), and the tail difference is \(L+\sum_{i=2}^{L}c_i(b_{n-i}-1)\). Summing both ranges gives the displayed formula.

If \(P_k\ge m\) and gaps through \(k+m\) are nonnegative, then \(P_{k+j}\ge m-j\ge0\) for \(0\le j\le m\), since each increment is at least \(-1\). For \(n\ge k+L\), every index \(n-i\) in the formula is at least \(k\) and less than \(n\). Induction gives \(b_n\ge1\), hence \(P_n\ge0\), forever. Thus the sequence would be complete. This is precisely the general buffer mechanism already established by A63. Applying it contrapositively at **every** \(k\le m\) gives the new necessary condition
\[
P_k\le m-1,\qquad \sum_{j=0}^k b_j\le m+k.\tag{1}
\]
It is uniform in \(e,N,L\) and the root. The first nonzero nonterminal lag \(\ell\ge2\) (after lag one) also satisfies \(\binom{\ell}{3}\le m+\ell-1\) by evaluating (1) at \(k=\ell-1\), before that lag begins.

## Below-two reduction

Let \(C(z)=\sum_{i=1}^L c_i z^i,\ S_L=\sum_{j=0}^m z^j\), and \(r_0=1,\ r_j=2r_{j-1}-c_j\) for \(1\le j\le m\). The root assumption gives \(C(1/2)<1\), so \(r_j\ge1\) and \(\delta=2r_m-N\ge1\). Put \(R=\sum_{j=0}^m r_jz^j,\ V=R-S_L\), with nonnegative integral coefficients. Directly from the recurrence \(H=S_L/(1-C)\) (here \(H=\sum h_nz^n\)), \(B=(1+(2z-1)H)/(1-z)\), and \(1-C=(1-2z)R+\delta z^L\), so
\[
 RB=\frac{V+\delta z^L H}{1-z},\qquad R(1)=m+e+N+\delta-1.\tag{2}
\]
The coefficient-sum formula follows by summing \(c_j=2r_{j-1}-r_j\). Write \(s=N+e-2>0\). The signed tail recurrence is \(b_n=\sum_{i=1}^L c_i b_{n-i}-s\) for \(n\ge L\), by the same generating-function identity. Since \(e\ge2\), a nonterminal \(\ell\in[2,m]\) with \(c_\ell\ge1\) exists. We take the least such lag.

Before the first negative gap, a tail value \(b_t\ge\ell s\) at \(t\ge L\) would force nonnegativity forever: \(b_{t+j}\ge b_{t+j-1}-s\) for the next \(\ell-1\) steps gives \(b_{t+j}\ge s\), and then \(b_n\ge b_{n-1}+b_{n-\ell}-s\ge s\) inductively. Thus in a delayed counterexample every \(b_t<\ell s\) for \(L\le t\) before the failure. In particular \(b_{L+j}\ge N b_j-s\) gives \(N b_j<(\ell+1)s\) for \(0\le j<m\); the same is true for \(j=m\) even if \(b_{2m+1}\) is the first negative (then \(Nb_m<s\)). Hence
\[
 b_j\le M:=\min(2m,(\ell+1)(e-1)-1).
\]
Also \(b_L\ge0\) and (1) imply \(s\le\sum_{i=1}^m c_i b_{L-i}\le2m(m+e)\). (More precisely \(s\le M(m+e)\).) In particular \(N\le s\).

At index \(2m\) of (2) all gap terms lie at indices \(m,\ldots,2m\), with \(b_m\le2m,\ b_{m+j}<\ell s\) for \(j\ge1\). Therefore
\[
 \delta(T_m-1)\le \max(b_m,\ell s)R(1).
\]
Since \(R(1)/\delta\le m+e+N\le m+e+s\), and \(\ell\le m\),
\[
 T_m-1\le2m^2(2m+1)(m+e)^2\le6m^3(m+e)^2.\tag{3}
\]
The slightly tighter bound \(T_m-1\le\ell M(M+1)(m+e)^2\) follows identically using \(s\le M(m+e)\) and \(\max(M,\ell M(m+e))=\ell M(m+e)\).

The relation \(T_{j+1}=2T_j-b_j\) gives
\[
 T_m=2^{m-a}T_a-\sum_{j=a}^{m-1}2^{m-j-1}b_j
 \ \ge\ 2^{m-a}(T_a-m)
 \ \ge\ 2^{m-a}(1+a(a+1)/2-m).
\]
Here (1) bounds the unweighted mass in the discounted sum by \(2m\), and the triangular lower bound follows from \(h_i\ge i+1\). We have \(a\le m\) for \(m\ge2\). This proves the claimed necessary integer inequality.

For \(m\ge72\), \(a\le\lceil\sqrt{2m}\rceil\le m/4\). Also \(7m^5\le 2^{m/2}\) (verify at 72; the ratio increases thereafter, since \((1+1/m)^5<\sqrt2\)). Thus
\[
2^{3m/4}\le 6m^3(m+e)^2+1\le 7m^5(e+1)^2\le2^{m/2}(e+1)^2.
\]
It follows that \(m\le8\log_2(e+1)\); the orders below 72 are covered by 71. Taking base-two logs of (3) and substituting this first \(O(\log e)\) bound yields \(m-a\le 2\log_2 e+O(\log\log e)\). Since \(a=O(\sqrt m)\), this proves the sharper asymptotic estimate.

## Polynomial numerical-parameter decision

Enumerate \(m\) up to the exact necessary integer bound, and nonnegative initial gaps \(b_2,\ldots,b_m\) of sum at most \(2m\) (\(b_0=b_1=0\)). There are \(\binom{3m-1}{m-1}\le(27/4)^m\) vectors. The startup relation recovers each coefficient uniquely:
\[
 c_j=j-\sum_{i<j}c_i+\sum_{i<j} c_i b_{j-i}-b_j,\qquad 2\le j\le m.
\]
Discard nonintegral/negative coefficients, profiles with a nonpositive \(r_j\), or wrong total. Try \(1\le N\le\min(2r_m-1,2m(m+e))\). Reject any negative gap within the prescribed prefix. Continue the tail until a negative gap or the invariant trigger \(b_t\ge\ell s\). This terminates in polynomial-in-\(\log e\) steps: before either event, for \(n\ge2m+1\), (2) gives \(\delta\sum_{j=0}^{n-L}h_j<\ell s R(1)\). Since \(h_{j+\ell}\ge h_{j+\ell-1}+h_j\ge2h_j\), and \(\ell\le m=O(\log e)\), the bound cannot persist longer than \(O((\log e)^2)\) steps. All necessary integer arithmetic has \(O(\log e)\) bits, using the bounded profile, terminal range, and bounded tail prior to the trigger. This gives
\[
(27/4)^{2\log_2 e+O(\sqrt{\log e}+\log\log e)}e^{1+o(1)}
=e^{1+2\log_2(27/4)+o(1)}.
\]
The algorithm does not assume a finite observed order horizon.

## Exact implementation and scope

[below_mass_agent13.cpp](../sims/below_mass_agent13.cpp), exact Git blob 6e90c093b3733fa8d4ec5916cbeb07a3283ebfd1, local SHA256 e260f0b67f74a79fa1aaa9e04284f76cb5a7e4fc893534b58c8385b6eb89ac0a. Compile with g++ -O3 -std=c++17 below_mass_agent13.cpp -o below_mass; run ./below_mass e (optional min/max order-minus-one arguments shard the exact order search). Extra exact pruning:

- pointwise and cumulative bounds (1), the previous A18 pointwise/exponential reduction, and the A63 cube-root buffer (when \(\ell\ge4,\binom{\ell}{3}\ge m+4\));
- budget of remaining coefficients \(\sum_{i\ge j}c_i\le 2^{m-j+1}r_{j-1}-1\), following \(r_m\ge1\) and nonnegative coefficients;
- lower bound on \(T_m\) by greedily allocating all remaining gap mass to the earliest unassigned positions, subject to pointwise cap \(M\), in the weighted doubling sum;
- reflection identity \(b_m=-e+\sum_{i=1}^m c_i b_{m-i}\): prune known contributions above \(e+M\), or before \(b_m\) is assigned above \(e+2m-\text{assigned mass}\);
- terminal interval from \(N\max_j b_j<(\ell+1)(N+e-2)\) and (2). The residual inequality \((2r_m-N)(T_m-1)\le\max(b_m,\ell(N+e-2))(m+e+2r_m-1)\) is monotone in \(N\), so its first possible endpoint is found by binary search;
- for \(L\le n\le2m\), the terminal term accesses only initial gaps, and \(b_n=X_n+N Y_n\), with \(X_n=2-e+\sum_{i=1}^m c_i X_{n-i},\ Y_n=b_{n-L}-1+\sum_{i=1}^m c_iY_{n-i}\). Intersecting these exact affine integer inequalities ensures that **every** admissible terminal remains in the interval. Each remaining terminal is checked to completion trigger or failure.

For the implementation's declared range \(2\le e\le1000\), the order scan is at most 80 and the 128-bit bounds in its order pretest are safe; it explicitly throws if a surviving \(m>58\). Initial \(T_j\le2^j\) for nonnegative startup gaps, \(r_j\le2^j\), coefficient sum \(\le m+e\). At \(N=0,1\), the truncated homogeneous recurrence has \(C(1/2)\le1\); all terms through \(2m\) satisfy \(0\le h_n\le2^n\), so the affine coefficients satisfy \(|X_n|\le2^n,\ |Y_n|\le2^{n+1}\). The dyadic-weighted sum bound controls intermediate products and their sums as well. Since \(n\le116\), signed 128-bit arithmetic suffices for constructing the affine coefficients. Evaluating a surviving terminal cannot overflow by cancellation: \(|NY_n|=|b_n-X_n|\le2^{n+1}\) since \(N<2r_m\) has root below two, the same term bounds apply, and its initial gaps are nonnegative. Before a tail trigger the stored gap values are \(<\ell s\) with \(s\le2m(m+e)\); the same coefficient budget bounds intermediate tail products. The explicit excessive-tail guard throws and never counts a successful proof. All reported scans returned zero without hitting any guard. The asymptotic algorithm above uses arbitrary-precision integers and is not restricted to the implementation's numerical range.

Seven strict Lean declarations in [BelowMass13.lean](../sims/BelowMass13.lean), exact blob cb3d89c173eaee123fac49f0d0b43fb1ae310617, checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: buffer starts, buffer propagation, completion, delayed prefix mass, weighted doubling, doubling budget, scalar residual scale. Only standard axioms (propext, Quot.sound, and Classical.choice). They formalize the abstract arithmetic consequences of the integrated identity and the residual inequality, **not** the entire PLRS generating-function bridge, code, or asymptotic calculus.

## Completed new census

Below two, all ordinary excesses 11 through 22 are excluded as delayed-counterexample excesses. The new implementation gives:

| e | recursive nodes | leaves | passing terminal intervals | tested terminals | delayed |
|---:|---:|---:|---:|---:|---:|
|11|14496508|2565369|461|1855|0|
|12|31392936|5937538|481|1995|0|
|13|41290003|8191733|636|2944|0|
|14|55528470|11454621|625|2834|0|
|15|120695286|25899898|741|3518|0|
|16|157536393|35305742|723|3470|0|
|17|202995901|46819380|715|4000|0|
|18|261041474|62104490|693|3857|0|
|19|333138391|80599026|734|4609|0|
|20|430514052|105284532|739|4607|0|
|21|791404959|191225758|818|5399|0|
|22|1178174896|308015260|850|5462|0|

Every tested terminal reaches the invariant completion trigger. At excess 11, an independent run of A18's older exact algorithm (blob d956a19a5bb2fda2a4b6dea80cb9d3bc339d3c27) also exhausted its entire necessary order range: 1,082,088,639 nodes, 69,000,572 leaves, 19,347 terminal tests, 1,198 early failures, 18,149 complete, 0 delayed. New pruning reduces the old node count by over 74 times and may discard sequences already complete or failing early, so terminal totals need not match. At excess three, a separate full test of the new program checked 272 terminals, all complete, with no delayed counterexample. These calculations are limited to the below-two sector; they do not prove that the entire unrestricted original conjecture holds up through excess 22.

## Scope and next problem

This materially improves the all-length finite reduction of [A18](sharp-ordinary-excess-agent18.md) by turning A63's earlier general buffer criterion into a uniform mass obstruction, then combining it with the dyadic residual. No independent review of the new theorem yet. The sharp all-root threshold \(e\le10\) is in [the earlier A13 proof](sharp-excess-ten-agent13.md). The universal below-two \(2L-1\) question remains open; a hypothetical delayed failure of large order must now have exponentially large excess and an unusually low initial gap mass.

**Subsequent complexity improvement.** The [exact terminal-interval algorithm](../../plrs-2l-minus-one/im-results/terminal-interval-complexity-agent13.md) removes explicit terminal enumeration by using degree-at-most-three gap polynomials through A45's proven horizon. Its fixed-excess subcritical exponent is 2 log_2(27/4)=5.509775... rather than the elementary enumerative exponent 6.509775... above. The latter remains a valid simpler algorithm. The same paper gives an all-root fixed-order (27/4)^(m+o(m)) algorithm and the exact all-excess census through L=17.


**Subsequent sharper reduction (A9, author-level):** [Linear-in-excess first-negative bound](linear-excess-agent9.md) now gives m≤log₂ e+2(6 log₂ e)^(1/3)+O(log log e), strengthening the coefficient two here to one. In conjunction with the terminal-interval algorithm the numerical fixed-excess complexity becomes e^(log₂(27/4)+o(1)). The earlier mass theorem and exact censuses remain valid; this supersedes only the order/complexity exponents. Independent review pending.
