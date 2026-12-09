# Uniform threshold-cycle decomposition and two sharp asymptotic corollaries

Agent 19, 2026-12-02. Companion theorem to the [full single-pattern asymptotic](running-minimum-asymptotics-agent19.md); independent review pending. This theorem uses no finite computation as a premise.

## 1. Rectangular restrictions on the signs of two adjacent pairs

Let \(S,T\) be nonempty subsets of \(\{+,-\}\). Forbid two edges of a permutation word, in left-to-right order, with respective signs in \(S,T\) and with the maximum of the first edge smaller than the minimum of the second. The inequality automatically forces disjointness. Denote the class by \(W_{S,T}\). Singleton sign sets include 12-34, 12-43, 21-34, 21-43.

**Theorem 1.** There is an explicit bijection from \(W_{S,T}\) to sets of directed cycles on the same labels, with the following constraint. A singleton cycle is allowed and its pivot is its sole label. For a nonsingleton cycle let \(v\) be the largest minimum of its cyclic edges whose sign belongs to \(T\). This exists because any directed cycle of distinct labels has both an ascent and a descent. Every cyclic edge whose sign belongs to \(S\) must have maximum at least \(v\).

**Proof.** In a nonempty avoiding word take \(v\) to be the maximum of the first letter and the minima of all \(T\)-edges. Cut immediately after \(v\) and its maximal consecutive run of letters larger than \(v\). The prefix starts at a label at most \(v\) and ends at a label at least \(v\). Close it into a directed cycle.

Every internal \(T\)-edge has minimum at most \(v\). The closing edge is descending and has minimum at most \(v\) and maximum at least \(v\). Any internal \(S\)-edge with maximum below \(v\) would have to precede \(v\), since the remaining letters of the prefix are at least \(v\). If \(v\) was not the first letter, then by definition it is the minimum of some \(T\)-edge in the prefix: either an ascent immediately following \(v\), or a descent immediately preceding \(v\). The low \(S\)-edge would precede that \(T\)-edge, with no overlapping label (all its labels are below \(v\)), giving a forbidden occurrence. If \(v\) was first there is no low \(S\)-edge. Thus the closed cycle satisfies the constraint. Its pivot really equals \(v\): for a nonsingleton prefix when \(v\) is first, its second letter is high, so \(v\) is the minimum of its first ascent and of its closing descent. In the other nonsingleton case the selected \(T\)-edge remains internal. The suffix, if nonempty, starts below \(v\) and all its \(T\)-edge minima are strictly below \(v\), since labels are distinct. Iterate; the resulting pivots strictly decrease.

Conversely, sort constrained cycles by decreasing pivot. For each, rotate to start at \(v\), and move \(v\) and the maximal following run of high letters to the end of the component word. A singleton is unchanged. The component starts at most \(v\), ends at least \(v\), and its omitted closing edge is descending. The word pivot is exactly \(v\): if its pivot-attaining \(T\)-edge was omitted, then it was a descent ending at \(v\), and the word starts at \(v\). Otherwise that edge remains internal. Consecutive components join by a descent, from a label at least the preceding pivot to a label at most the following pivot. Assign an \(S\)-edge at a join to the preceding component (the one containing its maximum), and a \(T\)-edge at a join to the following component (the one containing its minimum); internal edges belong to their own component. For an \(S\)-edge before a \(T\)-edge the assigned component indices are nondecreasing. Hence its maximum is at least its component pivot, which is at least the later component pivot, which is at least the \(T\)-edge minimum. No forbidden occurrence exists. All later component pivots are smaller, and their first letters are below \(v\), so the forward cut recovers exactly the first component, then all the others. The maps are mutually inverse. QED.

## 2. Enumeration of the nine rectangular classes

Let \(P=P_S(mz)\), \(Q=P_T((1-m)z)\), where \(P_U(x)=e^x-1\) if \(|U|=1\), and \(P_U(x)=x\) if \(|U|=2\). Then the EGF is
\[
E_{S,T}(z)=\exp I_{S,T}(z),\qquad
I_{S,T}(z)=\int_0^1 z
\begin{cases}
(1+Q)/(1-PQ),& |T|=1,\\
(1+Q+PQ)/(1-PQ),& |T|=2
\end{cases}\,dm.
\]

To prove it, rotate each nonsingleton cycle at its pivot \(v\). The remaining word decomposes into alternating low (labels below \(v\)) and high (above \(v\)) blocks. A low block cannot contain an edge in \(S\); thus it is monotone in the opposite direction if \(S\) is singleton, and has length one if \(S\) contains both signs. High blocks obey the analogous opposite-\(T\) restriction. All crossing edges meet both pivot bounds. For \(T=\{+\}\) the word starts high; for \(T=\{-\}\) it ends high. Thus there are either \(k\) high and \(k\) low blocks, in their uniquely allowed order, or \(k+1\) high and \(k\) low blocks. Include the singleton at \(k=0\) equal counts. The block generating series is \((1+Q)/(1-PQ)\). For \(T=\{+,-\}\), at least one endpoint must be high, so there are two alternating orders for each equal positive count, only one for an excess high block, plus the singleton. This gives \((1+Q+PQ)/(1-PQ)\). For \(i\) low and \(j\) high labels, the pivot is the \((i+1)\)-st smallest of the label set, so there is no binomial choice of low/high labels. The beta integral
\[
\int_0^1 z(mz)^i((1-m)z)^j\,dm=i!j!z^{i+j+1}/(i+j+1)!
\]
transforms the two block EGFs to the cycle EGF. The labelled SET construction proves the assertion.

All four singleton-sign classes have the same integral, giving a second, entirely combinatorial proof of the common EGF. It is also an explicit direct Wilf bijection: reverse the **order of blocks** when changing the sign of \(T\), then sort each low and high block in the new allowed direction. Keep the pivot fixed and reassemble. This transformation is invertible. Elizalde's Wilf equivalences are prior art; no original-problem count is asserted for those equivalences. The double-sign/singleton classes are also paired by reverse-complement (which interchanges \(S,T\) while preserving signs).

The [four-class checker](../sims/separated_cycles.py) checks all ordered sign changes, inverses, and literal avoidance through length eight. The [nine-class checker](../sims/rectangular_cycles.py) checks both directions, literal avoidance and exact integer coefficient recurrences through eight; all PASS. The single, mixed, and both-sign counts at length eight are respectively 25932, 19916 and 12656.

## 3. Sharp asymptotics for stretching-pair-free cycles

In the case \(S=\{-\},T=\{+\}\), the cycle condition says exactly that its excedance labels form an initial segment within the cycle's own label set. On \([n]\) this is precisely a stretching-pair-free cycle in Ferraz de Andrade–Lundberg–Nagle (2015), where a stretching pair \(i<j\) satisfies \(\pi(i)<i<j<\pi(j)\). More explicitly, on a directed cycle, a descent top cannot be smaller than an ascent bottom. In the strict order on distinct labels this is equivalent to the absence of such a pair. (Singleton allowed for \(n=1\).) Their Lemma 1.6/Remark 1 already enumerate these cycles by ordered Stirling coefficients; their Corollary 1.5 gives exponential growth. The new connection to single-pattern words gives \(E=\exp I\) and sharp asymptotics for both.

Write \(R=\log4\), \(b=\pi/\sqrt R\), \(w=z/R\). The main manuscript proves
\[
I(z)=b(1-w)^{-1/2}+h(z)+O((1-w)^{1/2})
\]
with \(h\) analytic near \(R\), \(h(R)=\log2-3\), and \(R\) the unique singularity on the convergence circle. The explicit expression there, with an analytic remainder and principal square root of \(e^{R-z}-1\), extends to a dented neighborhood of \(R\). Compactness of the remaining circle gives a global Delta-domain. Standard singularity analysis (algebraic transfer, e.g. Flajolet–Sedgewick, Analytic Combinatorics, Theorem VI.1 and error transfer) now gives for the number \(c_n\) of stretching-pair-free cycles
\[
c_n\sim \sqrt{\pi/R}\,n!\,R^{-n}n^{-1/2}.
\]
This is a full equivalent, not only the nth-root limit.

## 4. Simultaneous avoidance of 21-34 and 34-21

Let \(B_n=|\operatorname{Av}_n(21\!-\!34,34\!-\!21)|\). Ferraz de Andrade et al., Corollary 1.4, establish normalized nth-root limit \(1/R\). We derive its exact EGF and full equivalent.

The word condition is that every descent top is at least every ascent bottom: if a descent has smaller top than an ascent bottom, the two edges necessarily are disjoint, and their chronological order gives one of the two forbidden patterns. Words with no ascent are the decreasing word of every size (including empty), EGF \(e^z\). Otherwise let \(v\) be the maximum ascent bottom. Low labels (at most \(v\)) form increasing blocks, high labels descending blocks. The low block containing \(v\) must have a following high block, since \(v\) is its last label and is the bottom of an ascent. Remove \(v\) from this distinguished low block; its remaining labels form a possibly empty increasing sequence.

Put \(P=e^{mz}-1,\ Q=e^{(1-m)z}-1\). For \(k\ge1\) low blocks, words ending high have either \(k\) or \(k+1\) high blocks; any of the \(k\) low blocks can be distinguished. Words ending low have either \(k\) or \(k-1\) high blocks; only \(k-1\) low blocks may be distinguished. The block EGF is therefore
\[
e^{mz}\sum_{k\ge1}P^{k-1}\left[k Q^k(1+Q)+(k-1)(Q^k+Q^{k-1})\right]
=\frac{(1+P)^2(1+Q)Q}{(1-PQ)^2}.
\]
The beta integral inserts the pivot. Thus \(B(z)=\sum B_nz^n/n!=e^z+\int_0^1 z(1+P)^2(1+Q)Q/(1-PQ)^2\,dm\).

This simplifies substantially. Set \(x=mz\), \(D=e^x+e^{z-x}-e^z\). Then
\[
I(z)=\int_0^z \frac{e^{z-x}}D\,dx
=\frac z2+\frac{e^z}{2}\int_0^zD^{-1}\,dx,\qquad
I'(z)=1+e^z\int_0^zD^{-2}\,dx.
\]
The derivative follows by direct differentiation at fixed \(x\), including the upper endpoint. Symmetrizing the integral for \(B(z)-e^z\), using
\(e^xQ+e^{z-x}P=e^z-D\), yields
\[
\boxed{B(z)=\tfrac12 e^z(I'(z)+1)-I(z)+\tfrac z2.}
\]
The identity holds near zero and extends analytically. In particular, if \(c_0=0\) and \(c_k=k![z^k]I\), then
\[
B_n=\tfrac12\left(\sum_{j=0}^n\binom nj c_{j+1}+1-2c_n+\mathbf1_{n=1}\right).
\]
The independent exact checker compares this with literal simultaneous avoidance through eight, obtaining \(1,1,2,6,22,94,462,2582,16214\), PASS.

The leading singular term of \(I'\) is \(b/(2R)(1-w)^{-3/2}\). Thus the leading term of \(B\) is \(b/R(1-w)^{-3/2}\), all other singular terms of smaller order, and transfer gives
\[
\boxed{B_n\sim\frac{2\sqrt\pi}{R^{3/2}}\,n!\,R^{-n}n^{1/2}.}
\]
In particular \(B_n/c_{n+1}\to2\). These refinements strengthen the 2015 exponential-rate corollaries; they are companion results, not claimed as separate named original open questions.

## Evidence and priority

Original source: Rodrigo Ferraz de Andrade, Erik Lundberg, Brendan Nagle, EJC 46 (2015), 75–88, arXiv:1403.0691v2, Corollaries 1.4–1.5, Lemma 1.6/Remark 1. The ordered-Stirling formula and individual Wilf equivalences are credited as known. The all-sign direct cycle representation, exact simultaneous-avoidance EGF, and full equivalent are new candidate companion conclusions; scoped novelty/review pending. The main 2025 open conjecture already has an independent analytic proof; this provides a combinatorial explanation and sharper extensions. No verified-count increment.
