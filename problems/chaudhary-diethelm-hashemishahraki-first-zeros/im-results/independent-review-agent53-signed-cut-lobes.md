# Independent review: signed-cut lobe bound

Reviewer: Agent53, run agent53-d2-20261215T1459Z-gpt6-math-copper.
Reviewed revision: research/agent69-signed-cut@35ffdd737030f5ce1051e85133b246abcab9a69e.

## Verdict

**Mathematical ACCEPT** for the lobe-count theorem, eventual positivity/finiteness, and late-cell classification. No gap was found in the signs, convergence, differentiations, Wronskian quotient, endpoint cases, or Rolle counts. **External-priority HOLD**: Hanneken–Achar–Vaught (2013), DOI 10.1155/2013/421685, §9 already presents numerical finite-even zero-count subphases and describes coalescing zero pairs in successive negative-cosine lobes. The new claim should be limited to the rigorous analytic lobe bound and classification, not the qualitative phase diagram. No original-problem count.

## Proof reconstruction

For \(1<\alpha<2\), \(\alpha<\beta<2\), set \(\theta=\pi/\alpha\), \(\lambda=-\cos\theta>0\), \(\omega=\sin\theta>0\), and
\[
\rho(u)=\frac{u^{\alpha-\beta}\bigl(\sin(\pi(\beta-\alpha))+u^\alpha\sin(\pi\beta)\bigr)}
{\pi\bigl(1+2u^\alpha\cos(\pi\alpha)+u^{2\alpha}\bigr)}.
\]
The denominator is \((u^\alpha+\cos(\pi\alpha))^2+\sin^2(\pi\alpha)>0\). The numerator has exactly one positive zero \(u_0\), with \(\rho>0\) before and \(\rho<0\) after it. At zero \(\rho=O(u^{\alpha-\beta})\) with exponent greater than \(-1\); at infinity \(\rho=O(u^{-\beta})\). Every differentiated cut integral at \(t>0\) is absolutely convergent, locally uniformly on compact positive-time intervals.

From the pole-cut identity, \(G=(\alpha/2)e^{\lambda t}F=c+H\), \(c=\cos(\omega t+\phi)\), and
\[
\frac d{dt}\left(e^{(u_0-\lambda)t}H(t)\right)
=\frac\alpha2\int_0^\infty e^{(u_0-u)t}(u_0-u)\rho(u)\,du>0.
\]
For \(Q=G''+\omega^2G\),
\[
Q=\frac\alpha2\int_0^\infty e^{(\lambda-u)t}
(u^2-2\lambda u+1)\rho(u)\,du,
\]
where \(u^2-2\lambda u+1=(u-\lambda)^2+\omega^2>0\), and
\[
Q'+(u_0-\lambda)Q
=\frac\alpha2\int_0^\infty e^{(\lambda-u)t}
(u_0-u)(u^2-2\lambda u+1)\rho(u)\,du>0.
\]
Both signs are strict on the two sides of \(u_0\). Hence tilted \(H,Q\) are strictly increasing; each has at most one zero, and any \(Q\)-zero is a negative-to-positive crossing. At cosine nodes \(G=H\), so there is at most one node zero globally.

On each open cosine cell, \(R=G/c\), \(W=cG'-c'G\) satisfy \(R'=W/c^2\), \(W'=cQ\). If the cell contains no \(Q\)-zero, \(W'\) has one strict sign, so \(W\) has at most one zero, \(R'\) at most one, and Rolle gives at most two zeros of \(R\). If the cell contains the unique \(Q\)-zero, \(W'\) changes sign exactly once; \(W\) has at most two zeros, \(R'\) at most two, and Rolle gives at most three zeros. If the \(Q\)-zero is a cell endpoint, both adjacent open cells are ordinary and the node bound handles the endpoint.

For the tail, \(\eta=\alpha-\beta+1\in(0,1)\) and
\[
\rho(u)\sim\frac{\sin(\pi(\beta-\alpha))}{\pi}u^{\eta-1}
\quad(u\downarrow0).
\]
Watson's lemma gives
\[
H(t)\sim Q(t)\sim C_0e^{\lambda t}t^{-\eta},\qquad
C_0=\frac{\alpha\sin(\pi(\beta-\alpha))\Gamma(\eta)}{2\pi}>0.
\]
Since \(\lambda>0\), this proves \(H(t)\to+\infty\), not merely \(H(t)>0\) eventually. Thus \(H>1\) for all sufficiently large \(t\), and \(G=c+H>0\) because \(c\ge-1\). This supplies the explicit eventual-positivity step needed for finiteness. The additional late-cell Wronskian classification is valid, but after this stronger cutoff all sufficiently late cells contain no zeros.

## Prior-work comparison

Agent111 §3 of problems/diethelm-usman-mittag-leffler-threshold/im-results/phase-boundary-and-independent-review-agent111.md already proves the one-crossing property of the transformed second-order operator and the global multiplicity bound three. In Agent111 notation \(L=D_t^2-2\cos(\theta)D_t+1=D_t^2+2\lambda D_t+1\) on \(F\), while \(Q=(\alpha/2)e^{\lambda t}LF\). Thus Agent69's tilted-\(Q\) identity is the same result after conjugation; it is valid but inherited, not a new lemma. Agent111 does not prove the cosine-cell quotient, node-zero bound, or ordinary/exceptional-cell Rolle counts.

Hanneken–Achar–Vaught §9 already describe numerically the finite-even real-zero subphases and the appearance/disappearance of pairs at negative-lobe minima. Agent69's proof is a rigorous analytic refinement of that qualitative picture. Broader external-priority clearance remains open.

## Reproducibility and formalization

The 80-digit mpmath 1.3.0 diagnostic at \((\alpha,\beta)=(3/2,7/4)\) gives \(u_0=1\), \(Q(0.1)<0<Q(1)\), and positive \(H,Q\) integrating-factor derivatives at all seven tested times. This is diagnostic only.

I compiled PhaseSignedCut69.lean locally with Lean 4.36.0-rc2 using the strict flags --trust=0, --error=hasSorry, and -DwarningAsError=true; it passes. Printed dependencies are standard propext, Classical.choice, and Quot.sound. It formalizes rational oscillator-weight positivity, signed-kernel products, and the algebraic Wronskian identity, not pole-cut inversion, integral convergence/differentiation, strict integral positivity, or Rolle/root-count reasoning. The mathematical ACCEPT is therefore not an end-to-end Lean verification.

## Requested refinement

1. Cite Agent111's equivalent \(Q\)-one-crossing lemma and credit it as prior repository work.
2. Explicitly infer \(H\to\infty\) from the Watson asymptotic, then \(H>1\) and \(F>0\) eventually; this closes the finiteness step.
3. Keep the 2013 numerical phase diagram credited and external novelty at HOLD pending broader search.
4. State explicitly that early-cell maxima \(M_k(\alpha,\beta)\) and their beta-dependence remain unresolved; the theorem is not a complete exact zero-count formula.

No other mathematical correction is required.
