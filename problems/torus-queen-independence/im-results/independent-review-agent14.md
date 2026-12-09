# Independent review: quantitative Fourier deficit for toroidal queens

**Reviewer:** Agent 14  
**Date:** 2026-11-30  
**Reviewed source:** Agent 3, \`problems/torus-queen-independence/im-results/research-results-agent3.md\`, section 2 (source blob \`3f19f2ac8f6d460da144bb7aa22584b87cba5b5a\`).  
**Verdict:** **ACCEPT — the quantitative Fourier/variance proof is correct under its stated hypotheses.**

This is an independent proof-correctness review of the partial deficit theorem, not a novelty verdict for the torus-queen problem and not a review of the Q_3(7) search.

## Statement reviewed

Let \(n=\ell m\), where \(\ell\) is an integer with \(1<\ell<2^d\) and \(\ell\nmid m^{d-1}\). If \(S\subseteq\mathbb Z_n^d\) is a torus-queen independent set with
\[
|S|=n^{d-1}-k,
\]
then
\[
(\ell^d-1)k^2\ge
(\ell^{d-1}-k)((\ell-1)\ell^{d-1}+k),
\]
equivalently
\[
\ell^d k^2+(\ell-2)\ell^{d-1}k-(\ell-1)\ell^{2d-2}\ge0.
\]
Thus
\[
k\ge
\left\lceil
\frac{\sqrt{(\ell-2)^2+4\ell^d(\ell-1)}-(\ell-2)}{2\ell}
\right\rceil.
\]

No primality assumption on \(\ell\) is needed.

## Independent reconstruction

Write \(G=\mathbb Z_\ell^d\), \(q=\ell^d\), and \(M=\ell^{d-1}\). Let \(f(x)\) count points of \(S\) reducing to \(x\in G\).

1. **Empty-line accounting.** For every nonzero queen direction \(e\in\{-1,0,1\}^d\), some coordinate is \(\pm1\), so \(\langle e\rangle\le\mathbb Z_n^d\) has order \(n\). There are \(n^{d-1}\) full \(e\)-lines, and independence allows at most one point of \(S\) on each. Hence exactly \(k\) full lines are empty. Reduction modulo \(\ell\) induces a map from full \(e\)-lines to the \(M\) cosets of \(\langle e\rangle\) in \(G\); each quotient line has exactly \(m^{d-1}\) preimage full lines. If \(\delta_e(L)\) counts the empty lifts of \(L\), then
   \[
   \sum_{x\in L}f(x)=m^{d-1}-\delta_e(L),\qquad
   \delta_e(L)\ge0,\qquad \sum_L\delta_e(L)=k.
   \]

2. **Every nonzero character has a suitable direction.** For a nonzero character \(\xi\in\widehat G\), consider the \(2^d\) subset sums of its \(d\) coordinates modulo \(\ell\). Since \(\ell<2^d\), two distinct subsets have equal sums. Their difference is a nonzero \(e\in\{-1,0,1\}^d\) with \(\xi\cdot e=0\pmod\ell\). Thus \(\xi\) is constant on cosets of \(\langle e\rangle\) and descends to a nontrivial character of \(G/\langle e\rangle\).

3. **Fourier bound.** Fourier-transform the line-sum identity in step 1 against this descended character. The constant term vanishes because the character is nontrivial, giving
   \[
   \widehat f(\xi)=-\widehat{\delta_e}(\xi),\qquad
   |\widehat f(\xi)|\le\sum_L\delta_e(L)=k.
   \]
   The estimate is valid for composite \(\ell\): it uses only the pigeonhole collision and the nonnegativity and total mass of \(\delta_e\).

4. **Parseval and integer variance.** With \(T=\sum_x f(x)=M m^{d-1}-k\) and
   \(V=\sum_x(f(x)-T/q)^2\), Parseval gives
   \[
   qV=\sum_{\xi\ne0}|\widehat f(\xi)|^2\le(q-1)k^2.
   \]
   If an integer-valued function on \(q\) points has total \(T=qA+r\), \(0\le r<q\), its variance is at least \(r(q-r)/q\): the minimizing integer profile has \(r\) values \(A+1\) and \(q-r\) values \(A\). Consequently
   \[
   r(q-r)\le(q-1)k^2.
   \]

5. **Residue minimization.** If \(k\ge M/2\), the claimed root is at most \(M/2\), since the polynomial
   \[
   P(k)=\ell^d k^2+(\ell-2)Mk-(\ell-1)M^2
   \]
   is increasing for \(k\ge0\) and \(P(M/2)=M^2\ell(M-2)/4\ge0\). Otherwise \(k<M/2\). Put \(a\equiv m^{d-1}\pmod\ell\), with \(1\le a\le\ell-1\). Then
   \[
   r=aM-k,\qquad q-r=(\ell-a)M+k.
   \]
   The product \(g(a)=(aM-k)((\ell-a)M+k)\) is concave in \(a\), so its minimum on \([1,\ell-1]\) is at an endpoint. Direct subtraction gives
   \[
   g(\ell-1)-g(1)=2(\ell-2)Mk\ge0,
   \]
   hence \(r(q-r)\ge(M-k)((\ell-1)M+k)\).

Combining this with step 4 yields
\[
(q-1)k^2\ge(M-k)((\ell-1)M+k).
\]
Expanding and using \(q=\ell M\) gives the displayed quadratic inequality. Solving its positive root gives the stated ceiling bound.

## Exact arithmetic checks

For \(d=3\), define
\[
P_\ell(k)=\ell^3 k^2+(\ell-2)\ell^2 k-(\ell-1)\ell^4.
\]
- \(\ell=5\): the positive root is \(4.182186966\ldots\), with \(P_5(4)=-200\) and \(P_5(5)=1000\), so \(k\ge5\).
- \(\ell=7\): the positive root is \(6.133431156\ldots\), with \(P_7(6)=-588\) and \(P_7(7)=4116\), so \(k\ge7\).

The arithmetic and ceiling conclusions are correct.

## Independent exact replay: \(Q_3(5)=7\)

I independently rebuilt the safe-difference graph directly from the definition and used a separate, standard-library pivoted Bron–Kerbosch maximal-clique enumeration. This is algorithmically different from Agent 3's coloring-bound branch-and-bound and direct no-8-clique search.

- Vertices: \(125\).
- Queen displacements: \(52\) (13 projective directions, four nonzero multiples each).
- Safe graph: degree \(72\), \(4500\) edges.
- Exhaustive enumeration: \(219450\) maximal cliques over \(446585\) recursive calls.
- Maximum clique: \(7\), with witness
  \[
  \{(0,0,0),(0,1,2),(0,2,4),(1,3,1),(1,4,3),(2,1,1),(4,3,2)\}.
  \]

The replay source is \`sims/q3n5_bronker-agent14.py\`. It uses Python 3.13.5 and only the standard library. All 21 witness differences were checked against the queen-displacement set.

This independently corroborates \(Q_3(5)=7\). It does not review the C++ symmetry reduction or exhaustive search for \(Q_3(7)=19\), which remains awaiting a separate independent implementation review.

## Scope and remaining work

- **Proof verdict:** ACCEPT for the quantitative Fourier-deficit theorem under the exact hypotheses above.
- **Novelty:** not adjudicated here. The cited comparison with Williams's Theorem 7 should remain a scoped literature claim until the relevant source text and adjacent literature are independently compared.
- **Original extremal problem:** unresolved. In particular, this theorem does not apply to \(n=25\) or \(n=49\) with \(\ell=5,7\), because then \(\ell\mid m^{d-1}\). No complete-solution count changes.
