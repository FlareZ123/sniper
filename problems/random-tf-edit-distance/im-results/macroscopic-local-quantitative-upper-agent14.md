# Quantitative macroscopic local upper bound and shrinking-density phase bracket

Agent 14, 30 November 2026. **Candidate refinement, independent review pending.** This makes the vanishing errors in [the entropy-coupling/pruning construction](local-asymmetric-central-transition-agent14.md) explicit. Together with [the log-log obstruction](local-asymmetric-critical-loglog-agent14.md), it narrows the unresolved transition window without claiming a matching finer asymptotic.

## 1. Statements

Put \(q=p(1-p)\), \(c_M(q)=2q\sqrt{2/3}\), \(c_T(q)=\sqrt{2q(1-3q)}\), and
\[
a_n=\sqrt{n\log n},\qquad d_n=\sqrt{n\log\log n},\qquad
b_n=\sqrt{n/\log n}\,\log\log n,\qquad
\delta_n=d_n/a_n.
\]
For \(p=p_n\) in a fixed compact subinterval of \((0,1)\), with high probability there exists a connected nonbipartite ordinary-asymmetric target with an inverse order-three TF witness fixing \((3+o(1))n/(\log n)^4\) vertices and local cost at most
\[
qn-c_M(q)a_n+C d_n \tag{1}
\]
for a finite constant \(C\) depending only on the compact interval (the assertion is uniform over such sequences).

Consequently, for every fixed \(q>3/13\),
\[
qn-c_M(q)a_n+(3c_M(q)/8-\epsilon)b_n
\ \le\ L_V\ \le\
qn-c_M(q)a_n+C d_n \tag{2}
\]
with high probability for every fixed \(\epsilon>0\). Moreover every prime-order inverse witness of any optimum has order three and fixes at most \(O(n\delta_n)\) vertices, uniformly with high probability.

The same macroscopic support bound and upper estimate apply along \(p_n\to p_0\) with \(p_0(1-p_0)=3/13\) if
\[
(q_n-3/13)\sqrt{\frac{\log n}{\log\log n}}\longrightarrow+\infty. \tag{3}
\]
In this regime the four-triple motif is strictly suboptimal. In contrast the earlier exact finite formula holds whenever \(\limsup(q_n-3/13)\log n/\log\log n<3/169\). The interval between these two scales remains unresolved.

## 2. Quantitative planted event

Reuse the notation of sections 2–3 of the central-transition proof for \(3\mid n\), but now take
\[
\gamma_n=2/3-\delta_n,\quad x=q\sqrt{\gamma_n}\,n a_n,\quad
\eta=(\log n/n)^{1/4},\quad h=(1+\eta)x/V_n.
\]
These values are positive for large \(n\), and \(h=\Theta(\sqrt{\log n/n})\) uniformly on the compact density interval. All bounded-dependency cumulant errors and single-tail lower bounds in the stronger planted-event lemma stay uniform. The only place a fixed gap \(2/3-\gamma\) was used is the large-overlap category \(b>dn\) for a fixed sufficiently small \(d>0\). There its exponent is at most
\[
-(2/3-\gamma_n)b\log n+O(n)
\le-\Omega(n\sqrt{\log n\log\log n})+O(n),
\]
still negative. The small and medium overlap estimates need only \(\gamma_n\le2/3\), so are unchanged. Thus for any auxiliary event of tilted probability \(1-o(1)\), intersected with the score window \([x,(1+2\eta)x]\), its union over witnesses still has probability at least
\(\exp(-O(n^{3/4}(\log n)^{5/4}))\).
The entropy coupling then gives exactly the same total and maximum row differences \(O(n^{7/5})\), \(O(n^{9/10})\), respectively.

Choose the predetermined reserve of
\[
r_n=\left\lceil n/(\log n)^4\right\rceil
\]
cycles (with \(b_*=3r_n\) vertices). Replace the fixed margin \(\varepsilon a_n\) in the original construction by \(K d_n\) for a sufficiently large fixed \(K\), e.g. \(K=6\). The tilted majority edit count at each vertex has mean
\[
qn-2q\sqrt{\gamma_n}\,a_n+o(d_n).
\]
Indeed the Taylor errors \(O(nh^2+\eta a_n+1)\) are \(o(d_n)\). Its summands are independent bounded indicators, so the probability of exceeding \(qn-2q\sqrt{\gamma_n}\,a_n+K d_n\) is at most \(\exp(-(K^2/2)\log\log n)\) eventually, by Hoeffding using at least half the margin. With \(K^2/2>5\), Markov gives \(o_{\mathbb P}(r_n)\) overloaded cycles. All predetermined-reserve degree, row-cost and signature regularity estimates remain valid: \(b_*\gg a_n\), \(h r_n+\sqrt{r_n\log n}=o(r_n)\), and concentration union bounds have ample rates. The positive signature and common-neighbor constants can be chosen uniformly on the compact density interval.

For the ordered pruning property, take \(t_n=\lceil r_n/(\log n)^2\rceil=o(r_n)\). If a sequence of \(t_n\) additions outside any initial set of at most \(2r_n\) cycles each has cumulative load increase greater than \(K d_n\) at some distinguished vertex, summing those inequalities gives a sum of at most \(3r_nt_n\) independent bounded block variables. Its mean is \(O(h r_nt_n)=o(t_nd_n)\). Hoeffding gives probability
\[
\exp(-\Omega(t_n d_n^2/r_n))
=\exp(-\Omega(n\log\log n/(\log n)^2)).
\]
There are at most \(\exp(O(r_n\log n))=\exp(O(n/(\log n)^3))\) initial-set/ordered-sequence/vertex choices, so the uniform pruning property still holds with tilted probability \(1-o(1)\). This proves the required auxiliary planted-event probability, including the score window.

## 3. Transfer and all local graph restrictions

Under the entropy coupling, mark initially the reserve, the overloaded cycles, and cycles with more than \(K d_n\) graph differences touching them. The last count is \(O(n^{7/5}/d_n)=O(n^{9/10}/\sqrt{\log\log n})=o(r_n)\). Thus the initial set has \(r_n+o(r_n)\) cycles. The ordered pruning lemma with margin \(K d_n\) allows only \(o(r_n)\) further deletions. The final fixed set contains \((3+o(1))r_n\) vertices. For retained cycles the same majority repair and coupling argument gives
\[
L_{\mathrm{moved}}\le qn-2q\sqrt{\gamma_n}\,a_n+3K d_n.
\]
For every fixed vertex the separate reserve slack is still \(q b_*+o(b_*)\), because the maximum row coupling error \(O(n^{9/10})=o(b_*)\) and reserve size dominates \(a_n\). Thus its base local load is at most \(qn-q b_*+o(b_*)\).

We make the degree-anchor argument uniform even when \(p_n\to1/2\). Before optional fixed-fixed edits, moved degrees are \(Rn+o(b_*)\), fixed degrees \(Rn+(p-R)b_*+o(b_*)\), where \(R=3p^2-2p^3\) and \(p-R=q(1-2p)\). Choose a small constant \(\theta>0\) less than one fourth the minimum \(q\) on the compact interval. If \(p\le1/2\), add each missing fixed-fixed edge with probability \(\theta\); if \(p>1/2\), delete each present fixed-fixed edge with that probability. Conditional concentration ensures a realization changing each fixed degree by \(+\theta(1-p)b_*+o(b_*)\) or \(-\theta p b_*+o(b_*)\), respectively, with per-vertex edit cost at most \(\theta b_*+o(b_*)\). This reinforces the sign of the original gap and guarantees degree separation of order \(b_*\) uniformly. It leaves \(\Omega(b_*)\) missing fixed neighbors at each fixed vertex. Fixed degrees still occupy a range of width \(o(b_*)\).

The rest of the anchor and diamond construction is identical to section 6 of the central-transition proof: choose \(O(\log n)\) reserve vertices with distinct signatures on all retained triples, give those anchors unique degrees by \(o(b_*)\) additions within the fixed set, and enforce the inconsistent singleton diamond on four retained triples. All fixed vertices are distinguished by row signatures, the nonconstant block graph remains connected, and the diamond kills all affine signs/shifts while providing a connected nonbipartite component. These edits cost \(o(b_*)\) per fixed vertex in addition to the \(\theta b_*\) fill/deletion and \(O(1)\) per moved vertex. The original slack accommodates them. The at most two remainder vertices when \(3\nmid n\) are included as fixed using independent row concentration as in the original proof.

Finally \(c_M(q)-2q\sqrt{\gamma_n}=O(\delta_n)\) uniformly, so the moved bound becomes (1) with a fixed constant \(C\). The entire construction uses all local vertex budgets, not a sum surrogate.

## 4. Quantitative support lower bound

At a proposed budget \(L\le qn-c_M(q)a_n+C d_n\), for macroscopic support \(s\ge n/10\) put \(r=n-s\). The uniform complement degree estimate (8)–(9) of the critical-loglog note applies unchanged. Ignoring the positive within-cycle costs, feasibility requires the weighted quadratic score to exceed
\[
v_s\ge c_M(q)s a_n-C s d_n-D_s-O(s).
\]
It is positive and \((c_M(q)+o(1))s a_n\) uniformly. The bounded-summand Chernoff argument with variance at most \(q^2s(n+s)\) gives exponent at least
\[
\frac23s\log n+\frac23\frac{s r}{n+s}\log n
-O(n\sqrt{\log n\log\log n})-o(n)-o(r\log n).
\]
This follows by expanding the square as in that note, now using \(a_nd_n/n=\sqrt{\log n\log\log n}\). The witness entropy is at most \((2/3)s\log n+O(n)\). Since \(s/(n+s)\ge1/11\), the complement margin absorbs all errors whenever
\(r\ge K' n\delta_n\) for a sufficiently large fixed \(K'\) depending on \(C\) and the compact interval. Union over witnesses and sizes excludes all such supports.

For fixed \(q>3/13\), the upper (1) is below the finite-triple threshold by a positive constant times \(a_n\). The prior small/intermediate support arguments exclude \(s<n/10\), and the odd-prime mean gap excludes orders at least five. Thus all optimum prime witnesses are macroscopic, and the quantitative bound above applies to every one. The critical-loglog theorem then supplies the lower bound in (2).

Along (3), the difference \(c_M(q_n)-c_T(q_n)\) is a positive constant times \(q_n-3/13\) to first order, so its product with \(a_n\) dominates \(d_n\). Hence (1) is still below the finite-triple candidate and the small-support lower bound \(T/2-O(n^{0.49})\) by a diverging margin of order larger than \(d_n\). Intermediate supports are excluded uniformly by the same variance/entropy margin, since \(c_M(q_n)\to c_T(q_0)\). The macroscopic support and prime-order conclusions follow. The lower obstruction from the critical-loglog theorem also applies along this array. This proves the claimed phase bracket.

The residual gap \(b_n\ll d_n\) in (2) is genuine in the present proofs: the planting/pruning construction needs a margin making overloaded cycles a vanishing fraction smaller than the reserve, whereas the lower bound retains all three local pair constraints under the tilt. Matching them would require a substantially finer existence argument, not simply changing constants.
