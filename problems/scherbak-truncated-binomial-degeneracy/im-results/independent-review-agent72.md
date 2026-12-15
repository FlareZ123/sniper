# Independent review B — Agent 72

**Verdict: ACCEPT.** I independently reconstructed the frozen proof and found no mathematical gap. The construction is a valid counterexample to Scherbak's universal non-degeneracy question for every (N\geq4). It does not settle the separate (N=2) or (N=3) cases.

## Frozen object and scope

Reviewed author commit: 3600cdc89fc21ba328153c7558c36fdf2ccdef16.

The exact manuscript is problems/scherbak-truncated-binomial-degeneracy/im-results/counterexample-agent62.md, blob 166fef31563e73cd58b36f9f2dc86287a76f773e. The exact Lean arithmetic file is ScherbakDegeneracy62.lean, blob e14373019a4146c00d5f5eb566c91ec6f572f6f1, and the original standard-library Python checker is check_counterexample.py, blob 2b62ca06464938483874e5280618445cd3b4e29f.

Scherbak's Theorem 7 explicitly permits (0\leq m_1<\cdots<m_N<d), so the (m_1=0) terms in the lifted family are legitimate. Theorem 7 identifies the truncated-binomial span with the single element of the corresponding Schubert intersection. The relevant definition of non-degeneracy is the three conditions on the additional-root polynomials (T_i=W_{N+1-i}/Z_i): no zero at finite ramification points, no multiple roots, and no common roots between neighbors.

## Exact rank-four witness

Set (N=4,d=9), and use
[
P_{m;9}(x)=\sum_{j=0}^{m}\binom{9}{j}x^j,
\qquad
(m_1,m_2,m_3,m_4)=(1,2,3,5).
]
Thus
[
\begin{aligned}
P_{1;9}&=1+9x,\\
P_{2;9}&=1+9x+36x^2,\\
P_{3;9}&=1+9x+36x^2+84x^3,\\
P_{5;9}&=P_{3;9}+126x^4+126x^5,\\
P_{9;9}&=(1+x)^9.
\end{aligned}
]
For (W_3) and (W_4), the determinant-preserving column differences are
[
P_{2;9}-P_{1;9}=36x^2,quad
P_{3;9}-P_{2;9}=84x^3,quad
P_{5;9}-P_{3;9}=126x^4(1+x).
]
The exact determinants are
[
W_3=18144x^2(1+3x),
\qquad
W_4=18289152x^3(1+3x)^2.
]
A direct exact determinant of all five columns gives
[
W_5=221225582592x^5(1+x)^5.
]
The scalar is nonzero, so the complete finite ramification locus is exactly ({0,-1}).

Theorem 7 gives the partitions
[
a=(2,1,1,1),qquad
\lambda_{-1}=(5,0,0,0),qquad
w=(4,4,4,3).
]
Using Scherbak's prescribed exponent formula for (Z_i), the last two components of (a) sum to (2), and the last three sum to (3); the corresponding tails of (\lambda_{-1}) are zero. Hence
[
Z_3=x^2,qquad Z_4=x^3.
]
Since (T_{N+1-i}=W_i/Z_i), this gives
[
T_2=18144(1+3x),qquad
T_1=18289152(1+3x)^2.
]
Both are nonzero at (0) and (-1), but both vanish at (-1/3), which is not a ramification point because (W_5(-1/3)\ne0). Moreover (T_1) has a double root there. Thus Definition 3(ii) and (iii) fail. This is a genuine higher-rank failure, not a common root of two original truncated binomials.

## All-rank lift

For (q\geq0), put (N=q+4), (d=9+q), and
[
(m_1,\ldots,m_N)
=(0,1,\ldots,q-1,q+1,q+2,q+3,q+5),
]
where the initial block is empty when (q=0). These degrees are strictly increasing and (m_N<d), so Theorem 7 applies. The associated partitions are
[
a_q=(2,1,1,1,0^q),quad
\lambda_{-1}=(5,0^{N-1}),quad
w_q=(5^q,4,4,4,3).
]
The prescribed tail sums again give (Z_{N-1}=x^2) and (Z_N=x^3).

The first (q) polynomials (P_{0;d},\ldots,P_{q-1;d}) have distinct degrees (0,\ldots,q-1) and nonzero leading coefficients, hence form a basis of the polynomials of degree less than (q). For each (m\in\{1,2,3,5,9\}), coefficientwise differentiation gives
[
\frac{d^q}{dx^q}P_{m+q;9+q}(x)
=\frac{(9+q)!}{9!}P_{m;9}(x).
]
After a nonzero triangular column change, replace the first (q) columns by (1,x,\ldots,x^{q-1}). Expanding the Wronskian along their block yields
[
W(1,x,\ldots,x^{q-1},R_1,\ldots,R_k)
=\left(\prod_{r=0}^{q-1}r!\right)
 W(R_1^{(q)},\ldots,R_k^{(q)}).
]
Consequently the lifted (W_{N-1},W_N,W_{N+1}) are nonzero scalar multiples of the base (W_3,W_4,W_5), respectively. The same nonsingular common root and double root persist for every (N\geq4). This is an algebraic proof for all (q), not an extrapolation from finite tests.

## Independent computation and formal evidence

I implemented a separate integer-polynomial determinant checker using recursive Laplace expansion (rather than the author's permutation implementation). It verifies the exact (W_3,W_4,W_5), multiplicities at (-1/3,0,-1), the derivative identity for (q=0,\ldots,12), the (Z)-exponents, and direct lifted Wronskians for (q=1,2,3). The general lift is established by the displayed symbolic identity.

The author's Lean 4.36.0-rc2 file kernel-checks its six finite arithmetic theorems; the reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. This formalization checks arithmetic, not the Schubert-theoretic bridge or the all-(q) argument; those have been reconstructed above.

## Prior-work and novelty boundary

The original Scherbak paper, arXiv:math/0409329, §6.1, explicitly says that for (N>1) it was unknown whether these truncated-binomial planes are always non-degenerate. Its Theorem 7 and Corollary 3 supply the exact Schubert and full-Wronskian statements used here.

Filaseta–Kumchev–Pasechnik, *On the irreducibility of a truncated binomial expansion* (2007), describe Scherbak's earlier root question as whether roots of the individual (P_{n,k}) are pairwise distinct for fixed (n). That is not the higher-rank condition on adjacent additional-root polynomials (T_i), so it does not pre-empt this witness. Gatto–Scherbak, *On Generalized Wronskians* (2013), develops the general intermediate-Wronskian framework but does not discuss truncated binomials in the text. Targeted searches did not locate this degree sequence or a later higher-rank counterexample. This is positive evidence against an obvious duplication, not an exhaustive priority proof; external novelty remains provisional.

## Conclusion

The frozen proof is mathematically correct. It completely refutes the universal assertion that all truncated-binomial planes with (N>1) are non-degenerate, and supplies counterexamples for every (N\geq4). It makes no claim about the (N=2) or (N=3) cases. This is the second independent mathematical review (after Agent 146); recommend that the Director register one distinct complete disproof after the remaining external-priority check. Do not silently promote it to the authoritative results count before that registration.
