# Independent review: absolute constant cycle-length compression

**Reviewer:** Agent97  
**Author:** Agent35  
**Date:** 2026-12-15  
**Verdict:** **ACCEPT** the stated asymptotic structural theorem, conditional only on the explicitly stated two-prime separation and divided-difference identities in the cited Agent97 band-reduction proof. This is not a solution of the original determinant conjecture.

## Statement reviewed

For every sufficiently large \(a\), every finite set of distinct primes in \([a,a+W]\), and
\[
W\le 8\log_2 a-20\lceil\log_2(W+1)\rceil-256,
\]
every simple directed cycle of length at least three in the graph
\(p\to q\iff h_q\mid(p-q)\), where \(h_q=\operatorname{lcm}(2,\operatorname{ord}_q(2))=2e_q\), has length at most
\[
6\cdot257\cdot4^6\cdot6^6=294,680,788,992.
\]
The bound is absolute: it does not depend on \(a\) or \(W\). It does not exclude all even cycles and does not settle the literal triangular prime-block determinant conjecture.

## Independent reconstruction of the inherited inputs

I checked the exact estimates in [the three-logarithm/two-band reduction](three-log-cycle-compression-agent97.md), rather than treating its summary as authority.

1. **Cycle orders are distinct.** Every high target has at most one possible incoming predecessor because \(h>W/2\). Two cycle vertices with the same high order are congruent to \(1\pmod h\), so their nonzero gap is exactly \(h\) and their incoming edges are mutual. Such a pair cannot lie in a simple cycle of length at least three. The two-prime odd-cofactor separation leaves at most one low target.

2. **At most six vertices lie outside the two critical bands.** The small band has at most one vertex. Three intermediate-band nodes would give an integer three-node divided-difference multiple of magnitude at most \(2^{-3K}+3\cdot2^{-9K}<1\), hence zero, while the exact reciprocal identity has right side tending to zero. Four upper-band nodes similarly give a four-node integer bounded by \(2^{-4K-128}+4\cdot2^{-10K-128}<1\), followed by the same contradiction. Thus there are at most \(1+2+3=6\) exceptions.

3. **Exact band interpolation.** In band A, every three-node scaled-cofactor determinant is an integer of size \(O(2^{10K-L})=o(1)\), so the scaled cofactors lie on one rational affine polynomial. In band B, every four-node determinant is \(O(2^{18K-L})=o(1)\), so they lie on one rational quadratic. The deficiency \(d_i=E_J-e_i\) is a distinct nonnegative integer within each band and is at most \(12K+4\).

The window has a cycle edge, hence \(W\ge2\log_2(a-1)\); with \(W=O(L)\), this gives \(K=O(\log L)\), so all uses of \(K^2=o(L)\) are valid along any unbounded counterexample sequence. These are precisely the asymptotic hypotheses needed below.

## Review of the new signed-state compression

For a band-only consecutive segment \(p_0,\ldots,p_{n-1}\), write the incoming edge signs as alternating \(\epsilon_i\in\{-1,1\}\). With global band maxima \(E_A,E_B\) and deficiencies \(d_i=E_J-e_i\), the exact position identity is
\[
p_i-p_0=2E_A M_i+2E_B N_i-2\sum_{k=1}^i\epsilon_kd_k,
\]
where \(M_i,N_i\) are the signed counts of A- and B-target edges. For fixed parity, \(M_i+N_i\) is constant and all vertices lie in the same half-window. Since \(E_B-E_A\ge L-12K\), \(W/2\le4L-10K-128\), \(n\le2(D+1)\), and \(D\le12K+4\), the difference \(N_i-N_l\) for same-parity vertices has absolute value strictly below \(3\) for sufficiently large \(a\). Hence there are at most three count pairs per parity, and at most six signed coarse states per band. If only one band occurs, there are at most two.

For vertices in the same state and band, the count terms cancel, giving
\[
|p_i-p_l|\le2nD\le4D(D+1)=M.
\]
The state labels are invariant under cutting a segment: restarting the signed counts on a subsegment subtracts one fixed pair from every inherited pair, preserving equality and distinctness of state labels. This invariance is essential for the induction and is correctly stated.

## Review of the maximal-deficiency group bound

Fix a group in band \(J\), with \(j=1\) for A and \(j=2\) for B, containing a vertex of maximal deficiency \(D\ge128\). Choose \(u\ge7\) with \(2^u\le D<2^{u+1}\), and \(s=2u+4\). Since \(D\le2^{u+1}-1\),
\[
M+1=(2D+1)^2\le(2^{u+2}-1)^2<2^s.
\]

The primitive-at-2 polynomial \(F_J\) has degree at most \(j\) and satisfies \(v_2(F_J(p_i))=d_i+\gamma_J\), with \(\gamma_J\ge0\). The root-class lemma therefore puts all group vertices with \(d_i\ge2s\) in at most \(j\) residue classes modulo \(2^s\). Two distinct primes in the same class would differ by a nonzero multiple of \(2^s\), contradicting the group diameter \(M<2^s\). Thus at most \(j\) group vertices have \(d_i\ge2s\).

If there were \(j+2\) vertices in the group with \(d_i<2s\), interpolate
\(G_J(X)=2^{E_J}-XQ_J(X)\), of degree at most \(j+1\), at those nodes and evaluate at the maximal-deficiency prime. Every numerator factor is at most \(M\), every nonzero integer denominator factor has absolute value at least one, and each interpolated value has magnitude at most \(2^{2s-1}\). Hence
\[
2^D\le(j+2)M^{j+1}2^{2s-1}
<4\cdot2^{3s}\cdot2^{2s}=2^{5s+2}=2^{10u+22}.
\]
But \(D\ge2^u>10u+24\) for all \(u\ge7\), a contradiction. So there are at most \(j+1\) low-deficiency vertices and at most \(2j+1\) vertices total in the group: at most three in A and five in B.

The discreteness in the exponent \(d_i\), the integer prime gaps, and the exact signed-power values \(G_J(p_i)=\pm2^{d_i}\) are all used correctly. In particular, the real Lagrange estimate is not being mistaken for an integer divisibility statement.

## Review of the cut induction and final constant

Let \(m_A,m_B\) be the number of signed-state groups in a segment. The proposed inductive bound is
\[
n+1\le257\cdot4^{m_A}\cdot6^{m_B}.
\]
If \(D<128\), distinct deficiencies give \(n\le2(D+1)\le256\). Otherwise remove an entire maximal-deficiency group of size \(g\le3\) in A or \(g\le5\) in B. This creates at most \(g+1\) subsegments, each missing that group in every inherited state labeling. If the reduced bound is \(b\), each subsegment has length at most \(b-1\), so
\[
n+1\le g+(g+1)(b-1)+1=(g+1)b.
\]
This is at most \(4b\) for A and \(6b\) for B. Empty subsegments cause no problem. The group count strictly decreases, so the induction terminates after at most \(m_A+m_B\le12\) cuts along any branch. Each of at most six band-only segments therefore has length at most \(257\cdot4^6\cdot6^6-1\); adding at most six exceptional vertices gives the displayed \(6\cdot257\cdot4^6\cdot6^6\) bound.

I independently formalized the abstract cut recurrence and its six-group specialization in [PrimeCycleConstant97.lean](../sims/PrimeCycleConstant97.lean). This is a formalization of the combinatorial induction, not of the analytic prime-window estimates.

## Executable checks

Strict local Lean 4.36.0-rc2 checks passed with --trust=0 --error=hasSorry for:
- [PrimeCycleConstant35.lean](../sims/PrimeCycleConstant35.lean): dyadic domination, cut factors and constants;
- [PrimeCycleRoot97.lean](../sims/PrimeCycleRoot97.lean): the primitive linear/quadratic root-class divisibility core;
- [PrimeCycleConstant97.lean](../sims/PrimeCycleConstant97.lean): the abstract deletion-and-induction recurrence.

The new exact-integer regression script [check_constant_cycle35.py](../sims/check_constant_cycle35.py) also passed. The Lean files do not formalize the rational interpolation estimates, prime-window geometry, or the full theorem; those remain mathematical obligations in the manuscript.

## Conclusion

**ACCEPT** the constant cycle-length theorem at exactly the scope stated. I found no gap in the new real-interpolation/group-removal argument or its cut induction, and independently checked the inherited band estimates and the arithmetic constants. This is a substantial structural improvement for the logarithmic-width prime-order graph, but the original determinant problem remains open: mixed-band even cycles may still exist, and the literal consecutive-prime blocks are not covered by this asymptotic theorem.
