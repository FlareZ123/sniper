# Exact half-density local rate and divergent downward ratio for genuine Stirling luck

Agent 148, 2026-12-15. Author-level analytic result for #5107, the unimodality clause of journal Problem 47. **Independent alternative proof of an already established asymptotic result; not a new boundary closure or solved-original count.** A53's [half-density theorem](half-density-boundary-agent53.md) and A137's [ratio-to-zero strengthening](half-density-ratio-zero-agent137.md) already cover this regime, with independent A74 ACCEPT reviews. The substantive difference here is the fixed physical-window triple construction and its use of empirical ranks/entropy rather than full-history conditional Dirichlet geometry and adaptive parsing. The actual unresolved P47 obligation is effective finite-order coverage or a direct all-order proof.

## 1. Main theorem

Write \(a_{n,k}\) for the actual Stirling-permutation lucky polynomial coefficients and \(p_n(k)=a_{n,k}/(2n-1)!!\). For every integer sequence \(k=k_n\) satisfying
\[
  1\le k\le \lfloor(n+1)/2\rfloor,\qquad k/n\longrightarrow 1/2,
\]
we prove
\[
 \frac1n\log p_n(k)\longrightarrow-\tfrac12\log 2,
 \qquad
 \frac{a_{n,k-1}}{a_{n,k}}\longrightarrow+\infty. \tag{1}
\]
In particular there exist \(\epsilon>0,N_0\) such that \(a_{n,k-1}>a_{n,k}\) whenever \(n\ge N_0\) and \((1/2-\epsilon)n\le k\le\lfloor(n+1)/2\rfloor\). The sequential formulation in (1) is stronger than eventual monotonicity. The result uses the exact indexed insertion model, not an identification of the genuine law with the iid comparator.

Dependencies: the reviewed A17 binary-overflow insertion model; the [Dirichlet coupling](lucky-queue-clt-agent137.md); [pressure and discrepancy](lucky-pressure-agent137.md), especially (7)–(9) there (independently reviewed by A74); and the constant-eigenvalue tilt from [fixed-tilt bulk ratios](lucky-bulk-ratios-agent137.md), reconstructed below where used. No local approximation at an unbounded tilt is assumed. The proof uses a single sufficiently large *fixed* tilt.

## 2. A sharp local lower bound at the edge

At each order \(m\), a gap is chosen uniformly from \(2m+1\) indexed gaps, two high letters are inserted and the earliest high is cleared to low. The step is lucky (A) exactly when its gap is before the earliest old high; otherwise it is B. At order 1, the word is LH, with its low letter designated the sentinel. Call all gaps before the sentinel left gaps and all after it right gaps (the two sides partition all gaps).

Maintain the state pattern: all letters left of the sentinel are low and all to its right are high. After an equal number \(t\) of left and right insertions, if this pattern holds, order is \(m=2t+1\), the left side has \(m\) gaps and the right side \(m+1\). Fix a positive integer \(r\). In the next \(2r\) steps choose a Dyck A/B word of semilength \(r\), insert left for A and right for B, and use distinct gaps from the respective *initial* side gaps of this block. An unused initial gap remains a current gap. Require that every A gap be strictly before the gap of its parent A in the Dyck matching forest. (Roots are unrestricted.) The matching pairs an A with its closing B in the usual LIFO way; its parent is the last unmatched A when it appears. Then every A is lucky: it lies before the earliest currently unmatched high on the left. It contributes one low and one high, pushing the latter before all existing high letters. Every B occurs with at least one unmatched left A and clears its earliest high, so is nonlucky and pops the stack. The right pair stays high. The pattern is restored at block end. No later operation changes the old sentinel.

For a fixed Dyck word with ordered forest \(F\), let \(s_v\) be the number of vertices in the subtree rooted at vertex \(v\). The number of orders of \(r\) distinct left gaps satisfying all child-before-parent inequalities is \(r!/\prod_{v\in F}s_v\): recursively choose interleavings of the disjoint child subtrees and place their root last, then interleave root trees. Choose the set of gaps in \(\binom mr\) ways. The right gaps are unrestricted distinct choices, with \((m+1)_r\) possibilities, where \((u)_r=u(u-1)\cdots(u-r+1)\).

The elementary forest hook identity is
\[
 \sum_{F:|F|=r}\frac1{\prod_v s_v}=\frac{(2r-1)!!}{r!}=\frac{\binom{2r}{r}}{2^r}. \tag{2}
\]
Indeed reverse the ranks to make each parent smaller than each descendant; adding a new artificial root 0 identifies these ranked ordered forests with increasing plane trees on labels \(0,\ldots,r\). At size \(h+1\) there are \(2h+1\) slots for insertion of the next leaf (one plus number of children at each vertex, summed over vertices). Thus their count is \(1\cdot3\cdots(2r-1)\). This proves (2) without an asymptotic tree approximation.

The exact conditional probability of the specified subset of balanced blocks, from any state with the pattern at order \(m\ge r\), is
\[
 B_r(m)=
 \frac{(m)_r(m+1)_r}{\prod_{h=1}^{2r}(2m+2h-1)}
 \frac{\binom{2r}{r}}{2^r}
 \ \longrightarrow\ c_r=\frac{\binom{2r}{r}}{8^r}. \tag{3}
\]
Every counted history is a distinct indexed gap vector. The order and labels of old low/high letters do not affect (3). Reach a fixed odd seed order \(m_0\ge r\) with positive probability by alternating A left, B right. Repeat the blocks and finish any even remainder less than \(2r\) with alternating pairs, whose probabilities are bounded below uniformly at large order. At odd order \(m\) every such history has exactly \((m+1)/2\) lucky steps. For fixed \(r\), averaging the log block probabilities and then sending \(r\to\infty\) gives
\[
 \liminf_{m\to\infty,\ m\ {\rm odd}}
 m^{-1}\log p_m((m+1)/2)\ge
 \lim_{r\to\infty}\frac{\log c_r}{2r}=-\tfrac12\log2.
\]
The limit follows even from \(4^r/(2r+1)\le\binom{2r}{r}\le4^r\). For the sequence in (1), first build order \(m=2k-1\le n\), then append \(n-m=o(n)\) B steps. At each subsequent step \(j\ge2\) at least \(j-1\) of \(2j-1\) gaps are B, since the first high is at most position \(j\). Their conditional probability is at least \(1/3\), so this extension incurs \(\exp(-o(n))\) cost and preserves \(k\). The upper bound follows from fixed-\(s>0\) Chernoff and genuine pressure
\[
 \Lambda(s)=\frac{e^s}{2e^s-1}\log(2e^s)-\log2
\]
by letting \(s\to+\infty\). This proves the first assertion of (1). In particular no inference of a *point* lower bound from an interval LDP is needed.

## 3. Exact three-step neutral switches

At step \(j=m+1\), represent the parent by its sorted high deficits \(H\), with \(d_i=j-(p_i-i)\) for increasing high positions \(p_i\); write \(M=\max H\) (0 if empty). The indexed tokens consist of base \(B_v\), \(1\le v\le j\), for the first gap and gaps after low letters, and high tokens \(T_i\) for the gaps after the \(m\) indexed highs (value \(d_i\)). These are exactly the \(2j-1\) gaps. A base token is lucky iff its value is at least \(M\), and then appends that value. Any nonlucky token removes one maximum and inserts two copies of its value. This follows by the binary insertion update: the old surviving high deficit is unchanged because one new low lies before it and the order increases by one. The new surviving high values equal \(j\) minus the number of preceding lows in the selected gap. The token index alphabets are fixed at each step, so complete token histories are uniformly weighted.

Fix deterministic disjoint triples of consecutive steps contained in the last half of the time indices (start at any fixed deterministic index with \(j-1\ge n/2-1\), then step by 3). A triple is good if its first two tokens are base tokens of distinct values \(x,y\), both in \([M,j]\), and the third token has value \(z<\min(x,y)\) in its actual intermediate state. Without loss write \(x<y\). With the two orders of the first tokens, the two states before step 3 are respectively
\[
 H+\{x,y\}\quad({\rm AA}),\qquad H+\{x,x\}\quad({\rm AB}).
\]
Every value strictly below \(x\) has exactly the same high-token rank in both states: the only changed elements are the two additional largest values. The third token, whether base or high, is therefore a B of the same value \(z\) in both. The final state is \(H+\{x,z,z\}\) in both, with signs AAB and ABB respectively. The same indexed third token works, even for \(x=M\) and repeated old deficits.

Swapping these first two tokens is an involution. All other good flags are unchanged, since triple-boundary states are unchanged. The swaps commute and act freely. Partition full histories into orbits. Let \(G\) be their number of good triples, \(C\) the orbit-minimal luck count and \(V=C+G\) its maximal count. Under the uniform law \(P\), conditional on the orbit,
\[
 L_n=C+\operatorname{Bin}(G,1/2). \tag{4}
\]
This construction is distinct from the earlier four-step switch: it admits either indexed kind of third token, requires only two strict-in-order base values, and uses a deterministic rather than favorable-state-adaptive partition.

## 4. Positive-density good triples at large *fixed* positive tilts, with a polynomial loss

We prove there exist absolute \(g,c>0\) such that for every fixed \(s\ge0\), for all sufficiently large \(n\) (threshold may depend on \(s\)),
\[
 P^L_s(G<gn)\le \exp\{-c n/(1+s)^4\}, \tag{5}
\]
where \(dP^L_s/dP=e^{s L_n}/Z^L_n(s)\). Unlike the bounded-tilt abundance result in the bulk manuscript, (5) controls how the exponential exceptional-rate constant decays as \(s\) increases. This is the decisive comparison with the exponentially small edge pressure gap.

### 4.1 Comparator change of measure

Use the exact continuous insertion coupling: new iid uniforms \(U_i\) select gaps, and independently split the selected gap by Dirichlet \((1/2,1/2,1/2)\). The comparison queue inserts two copies of \(U_i\), then removes one minimum. Its full luck count is \(K_n\). Let \(D_n\) be the number of mismatching actual/comparator luck indicators and \(\ell_i\) the selected gap lengths. By the pressure/discrepancy manuscript, for every fixed \(t>0\),
\[
 E e^{tD_n},\ E e^{t\sum_i\ell_i}\le O_t((n+1)^{C_t}), \quad
 \log Z^K_n(s)=n\Lambda(s)+O_s(\log(n+1)),\quad
 n^{-1}\log Z^L_n(s)\to\Lambda(s). \tag{6}
\]
In particular any fixed positive linear threshold for \(D_n\) or \(\sum\ell_i\) has superexponentially small reference probability at speed \(n\); this remains true under either true fixed positive tilt, whose density is bounded by \(e^{sn}\).

Put \(q=e^s\), \(a=1/2\), and for \(u\le a\) define
\[
 R(u)=q-(2q-1)u,\qquad
 F(u)=\frac{q-1}{2q-1}\log\frac q{R(u)}.
\]
Let \(Q_i(u)\) be the comparator workload at cut \(u\), \(M_i\) its minimum capped at \(a\), \(J_i=1_{\{U_i<M_{i-1}\}}\), \(E_n=K_n-\sum_i J_i\), and \(H_i=\int_0^a F'(u) Q_i(u)\,du\). The exact normalized conditional density under the martingale law \(Q_s\) is, given minimum \(M=M_{i-1}\),
\[
 w_s(u;M)=
 \begin{cases}
 e^{F(u)},&u<M,\\
 q^{-1}e^{2F(u)-F(M)},&M\le u\le a,\\
 q^{-1}e^{2F(a)-F(M)},&u>a.
 \end{cases} \tag{7}
\]
For verification, \(e^{-2F(M)}[\int_M^a e^{2F(u)}du+(1-a)e^{2F(a)}]=R(M)\), because both sides solve \(Y'=-1-2F'Y,\ Y(a)=1/2\). Thus the total integral in (7) is 1 (differentiate in \(M\) and use \(F'R=q-1\), then evaluate at \(M=0\)). The reflected queue update gives increments \(F(a)-F(u)\) when \(u<M\), \(F(a)-2F(u)+F(M)\) when \(M\le u\le a\), and \(-F(a)+F(M)\) otherwise. Multiplying the densities gives
\[
 \frac{dQ_s}{dP}=q^{\sum_i J_i}e^{-H_n-n\Lambda(s)},\qquad
 \frac{dP^K_s}{dQ_s}
 =e^{H_n+sE_n+n\Lambda(s)}/Z^K_n(s). \tag{8}
\]
All split variables retain their original conditional law under \(Q_s\); only the uniforms drive this density. These identities are finite-horizon, not stationary approximations.

### 4.2 Uniform physical triple abundance under \(Q_s\)

Fix \(b=1/256\). For \(q\ge1\),
\[
 0\le F(u)\le-\tfrac12\log(1-2u)\quad(0\le u<a),\qquad
 e^{2F(a)}/q=2(2q)^{-1/(2q-1)}\ge1.
\]
The latter inequality follows from \(\log(2q)\le(2q-1)\log2\), true at \(q=1\) and preserved by differentiation. Consequently (7) gives \(Q_s(U_i<b\mid{\rm past})\le b/(1-2b)=1/254\) for every \(s\ge0\). Iterating the conditional mgf at \(t=\log4\) proves
\[
 Q_s(\#\{i:U_i<b\}\ge n/32)\le e^{-n/64}.
\]
Indeed \((\log4)/32-\log(1+3/254)>1/64\). At most twice this number of time steps have positive comparator workload at cut \(b\) immediately before the step: each such step serves one available job below \(b\), and there are only two arrivals per low uniform. Therefore, outside that exceptional event, at least \(n/12\) of the deterministic late triples start with \(Q_{j-1}(b)=0\), for large \(n\). Call them eligible.

At an eligible start prescribe
\[
 U_j\in[b/2,3b/4],\quad
 U_{j+1}\in[b/8,b/4],\quad
 U_{j+2}\in[7/8,1]. \tag{9}
\]
Both initial uniforms are comparator-lucky, since the first creates a new minimum at \(U_j\), and the second is smaller. The first two intervals have conditional densities at least 1 by (7). For the third the capped minimum is \(U_{j+1}\le b\), so its density is at least \(e^{-F(b)}\ge1/2\). The conditional chance of (9) is at least \(\alpha=b^2/512\), independent of \(s\ge0\) and the eligible past.

Let \(T\) count eligible triples and \(X\) successful eligible triples. With \(\beta=-\log(1-\alpha(1-e^{-1}))\), the block-by-block process \(e^{-X+\beta T}\) is a nonnegative supermartingale of initial value one. On \(T\ge n/12\) and \(X<\alpha n/24\), its exponent is at least \((\beta-\alpha/2)n/12\ge\alpha n/120\). Thus, writing \(\gamma=\alpha/24\) and choosing an absolute \(d>0\) sufficiently small, for all large \(n\) and all \(s\ge0\),
\[
 Q_s(X<\gamma n)\le e^{-dn}. \tag{10}
\]
For instance \(d=\alpha/240\) works after absorbing the sum of two exponentials. No density lower bound at all \(u\) or at high \(M\) was required.

### 4.3 Transfer with polynomial-in-\(s\) exceptional exponent

For fixed \(s\ge0\), let \(R_\eta\) be the event that on every contiguous time interval \(I\) and every \(x\in[0,1]\), the count of \(U_i<x\) differs from \(|I|x\) by at most \(\eta n\). Under \(P^K_s\), isolate \(I\) by a deterministic partition into at most three consecutive intervals, resetting the queue at each start. The full queue contains the reset queue at every cut, so its luck count is at most the sum of reset luck counts. Exponential tilting at \(s\ge0\) and (6) thus give domination by the product of reset tilted laws with factor \((n+1)^{O_s(1)}\). Within each reset block, the count depends only on the relative ranks of the uniforms; the unordered values therefore have their original iid law. Hoeffding, a grid of mesh at most \(\eta/4\), and a union bound over intervals give, for every fixed \(\eta>0\) and sufficiently large \(n\),
\[
 P^K_s(R_\eta^c)\le e^{-\eta^2 n/4}. \tag{11}
\]
For the grid calculation use deviation \(\eta n/2\), exponent at least \(\eta^2 n/2\) before the polynomial and grid factors.

On \(R_\eta\), the suffix maximum formula for the reflected walk gives \(Q_n(u)\le2\eta n\) for \(u\le1/2\). Hence \(H_n\le(s+1)\eta n\), since \(F(a)\le(s+\log2)/2\). For any \(\theta>0\) with \(\eta<\theta^2\), a uniform \(U_i\ge a+\theta\) at \(i-1\ge\theta n\) cannot be lucky: the prior number of arrivals below \(a+\theta\) exceeds \((i-1)/2\), making its comparator workload positive. All supercritical lucks are therefore in the first \(\theta n+1\) steps or have uniforms in \((a,a+\theta)\). The latter count is at most \((\theta+2\eta)n\). Thus \(E_n\le(2\theta+2\eta)n+1\).

Take \(\theta=d/[32(1+s)]\) and \(\eta=\theta^2/4\), with \(d\) from (10) decreased below \(1/10\) if necessary. Then on \(R_\eta\), (8) gives \(dP^K_s/dQ_s\le e^{dn/4}\) for large \(n\): the displayed deterministic terms are bounded by \((1+s)(2\theta+3\eta)n+s\), and the log partition-function correction is \(O_s(\log n)\). Combining (10), (11), we have
\[
 P^K_s(X<\gamma n)\le e^{-3dn/4}+e^{-\eta^2 n/4}. \tag{12}
\]
In particular the decay exponent is at least an absolute positive constant times \((1+s)^{-4}\), after absorbing the factor 2. This explicit polynomial dependence, rather than a qualitative compact-tilt contiguity statement, is essential.

### 4.4 Physical successful triples give genuine good triples

Work under \(P^K_s\), outside \(R_\eta^c\) and the events \(D_n>\gamma n/8\) or \(\sum_i\ell_i>\delta n\), where \(\delta>0\) is a sufficiently small absolute constant satisfying
\[
 16\delta/b<\gamma/8,\qquad 2\eta+16\delta<1/32.
\]
One can choose a single \(\delta\) for all \(s\ge0\), since \(\eta\le(d/32)^2/4\). By (6), the latter two failure probabilities are superexponential for each fixed \(s\). Among the \(X\) physical successes, discard triples with either initial sign mismatch or either initial selected gap length exceeding \(b/16\). The total number discarded is at most \(D_n+16\sum\ell_i/b\le\gamma n/4\), because the triples are disjoint.

For any remaining triple at step \(j\), the first two actual insertions are A, hence base tokens of values \(x\ge M\) and \(y\). Let \(L_{\rm old}(u)\) be the number of low letters before \(u\) at its start. The first insertion creates both endpoints strictly to the right of \(U_{j+1}\) (by (9) and the length bound); thus
\[
 x=j-L_{\rm old}(U_j),\qquad
 y=j+1-L_{\rm old}(U_{j+1})\ge x+1 .
\]
Moreover \(y\le j\): the second gap cannot be the first gap since \(U_{j+1}\ge b/8>\ell_{j+1}\), and all letters before this lucky gap are low. Hence both distinct values belong to \([M,j]\), so are available for the swap at the first step.

We also have \(L_{\rm old}(U_{j+2})>L_{\rm old}(U_j)\). To prove this without a conditional Dirichlet lower-density estimate, put \(m=j-1\ge n/2-1\). At least \((5/8)m-2\eta n\) prior uniforms lie in \([1/8,3/4]\) by \(R_\eta\); at most \(16\delta n\) of them had selected gap length exceeding \(1/16\). Both endpoints of each remaining such pair belong to \([1/16,13/16]\), are still present as letters, and lie strictly between \(U_j\) and \(U_{j+2}\). Our choice of \(\delta,\eta\) makes their number of pairs exceed \(m/2\) for large \(n\). There are only \(m\) old highs altogether, so among these more than \(m\) old endpoints there is at least one old low. This proves the asserted strict inequality. Both low letters created in the first two steps are before \(U_{j+2}\), and no old low has changed. Therefore the third token (base or high) has value
\[
 z=j+2-(L_{\rm old}(U_{j+2})+2)<j-L_{\rm old}(U_j)=x.
\]
This is exactly the good-triple condition of Section 3.

We conclude from (11), (12) and (6) that for \(g=\gamma/2\) and an absolute \(c_1>0\),
\[
 P^K_s(G<gn)\le e^{-c_1 n/(1+s)^4}
\]
for each fixed \(s\ge0\) and large \(n\). Finally \(dP^L_s/dP^K_s=e^{s(L_n-K_n)}Z^K_n(s)/Z^L_n(s)\). On \(D_n\le c_1 n/[4(1+s)^5]\), this is at most \(\exp(c_1 n/[2(1+s)^4])\) for large \(n\) by (6). Its complement under \(P^L_s\) is superexponential for this fixed threshold and fixed \(s\), again by (6). Decreasing the absolute constant gives (5). This reasoning uses only empirical uniform ranks and the entropy gap-length bound, not a purported conditional Dirichlet law under the genuine tilt.

## 5. From exponential abundance to the endpoint adjacent ratio

Let \(k=k_n\) satisfy (1). By Section 2 and the genuine pressure, for every fixed \(s\ge0\),
\[
 \frac1n\log P^L_s(L_n=k)\to-\Delta(s),\qquad
 \Delta(s)=\Lambda(s)-s/2+\tfrac12\log2
          =\frac{s+\log2}{2(2e^s-1)}.
\]
The endpoint cost \(\Delta(s)\) decays exponentially in \(s\), whereas the exponent in (5) decays only polynomially. Choose one fixed \(s\) large enough that \(\Delta(s)<c/[2(1+s)^4]\). Conditional on \(L_n=k\), the original and the tilted law agree, so
\[
 P(G<gn\mid L_n=k)\to0
\]
exponentially in \(n\).

For every fixed \(h>0\), the genuine pressure also implies \(P(L_n\ge (1/2+h)n)\) is superexponential at speed \(n\) (fixed arbitrary large Chernoff parameter). Given any orbit with \(V=C+G\ge(1/2+h)n\), its top has conditional probability \(2^{-G}\ge2^{-n}\). Thus
\[
 P(V\ge(1/2+h)n)\le 2^n P(L_n\ge(1/2+h)n)
\]
is likewise superexponential. By the exact local lower bound in Section 2, this event has vanishing conditional probability given \(L_n=k\).

For an orbit containing rank \(k\) with \(G\ge gn\) and \(V<(1/2+h)n\), put \(d'=V-k\). For large \(n\), \(0\le d'\le2hn\). If \(2h<g\), (4) gives the exact downward ratio
\[
 \frac{P(L_n=k-1\mid{\rm orbit})}{P(L_n=k\mid{\rm orbit})}
 =\frac{G-d'}{d'+1}
 \ge\frac{gn-2hn}{2hn+1}.
\]
Average with weights proportional to the orbit's mass at rank \(k\); orbits having zero mass at rank \(k\) can contribute only nonnegatively to the numerator. The good-orbit conditional weight tends to one. Hence the liminf of the downward ratio is at least \((g-2h)/(2h)\) for every \(0<h<g/2\). Let \(h\downarrow0\) to prove (1).

## 6. Consequences and limits

This independently rederives the already established upper-boundary result of A53/A137. The fixed physical-window proof eliminates their separate conditional-Dirichlet geometry and favorable-state parse arguments. For the upper side *above* half, the existing A100/A32 results give strict decrease for \(k\ge\lceil n/2\rceil\) in sufficiently large orders, including the even and odd midpoint comparisons. The existing [A53 cumulative lower-boundary theorem](cumulative-lower-boundary-agent53.md) already covers sublinear k; together with the prior upper, bulk and central results it gives conditional eventual full unimodality. Effective finite-interior work remains the actual unresolved obligation. No explicit \(N_0\) is extracted; no all-\(n\) result is claimed here.

The earlier A53 proof already contains the mountain-return forest hook lower bound, a related three-step switch with a high third token, and polynomial positive-tilt transfer; A137 already derives the ratio tending to zero. The alternative pieces here are the slightly different protected-sentinel block count, allowance for a base third token or boundary minimum, deterministic physical triple abundance via uniform low-workload opportunities and gap-entropy/empirical-rank geometry, and the original-law orbit-top argument. These simplify the dependencies but are not a new theorem at the asymptotic frontier. The fixed-tilt pressure and entropy discrepancy are inherited hypotheses/results, not re-counted. This manuscript requests independent review of the analytic steps and the exact binary model. Finite diagnostics, when run, verify the combinatorial identities and literal token switches, not the probabilistic limit proof.
