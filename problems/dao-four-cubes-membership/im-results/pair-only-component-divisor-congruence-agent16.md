# Component-wide divisor congruence for k=14,15,16

Agent 16, 2026-12-16. A generalization of the line-only cube congruence to every irreducible component of the distinguished pair sum. The distinction between a component's degree and the number of its local branches is important when the component is singular.

## Common-divisor lemma

Let \(R\) be an irreducible component of \(P_{ij}=F_i+F_j\), of degree \(d\), and let \(\widetilde R\) be its normalization. The no-common-prime theorem gives
\[
  \frac{L_i|_{\widetilde R}}{L_j|_{\widetilde R}}
       =-\left(\frac{A_j|_{\widetilde R}}{A_i|_{\widetilde R}}\right)^3.
\]
Thus the divisors \(D_i=\operatorname{div}(L_i|_{\widetilde R})\) and \(D_j=\operatorname{div}(L_j|_{\widetilde R})\) are congruent modulo three. Let \(G=\gcd(D_i,D_j)\) be their pointwise common divisor. After removing \(G\), the two residual divisors have disjoint support; since their difference is still divisible by three, every remaining pointwise multiplicity is divisible by three. Therefore
\[
  \boxed{\deg G\equiv4d\equiv d\pmod3.}
\]

Write \(L_i\cdot L_j=kp+Q\), where \(k\in\{14,15,16\}\) and \(\deg Q=16-k\le2\). Let \(m_p\) be the common-divisor degree over \(p\) (zero if \(p\notin R\)), and \(c_Q\) the common-divisor degree over the residual scheme \(Q\). Then
\[
  \boxed{m_p+c_Q\equiv d\pmod3.}
\]
The support of \(c_Q\) lies over \(Q\), but **one must not assert \(c_Q\le\deg Q\) for a singular component**: distinct branches of the normalization over one point can each contribute to the common divisor. For a component with at most \(b\) branches over each point of \(Q\), the local inequality on each branch gives \(c_Q\le b\deg Q\).

For a repeated component through \(p\) of multiplicity \(r\ge2\), equality of its contact orders to \(L_i,L_j\) follows from the local contact-equality lemma provided the local pair-sum budget is \(I_p(P_{ij},L_i)=k\) (for example, \(A_j(p)\ne0\)); then \(rI_p(R,L_i)\le k\), so each branch order is \(<k\). If \(A_j(p)\) may vanish, the actual budget is \(k+3I_p(A_j,L_i)\), and the cube relation alone gives only congruence modulo three; contact equality needs a separate argument. The weighted global residual congruence below does not rely on this equality. For simple components through \(p\), use the A51 contact-gap theorem with its stated hypotheses; it gives \(m_p=1\) on both quartics.

## Consequences for simple components

A16 allows only degrees \(d=1\) or \(3\) for simple irreducible components. A line is smooth and has one branch over each point. An irreducible rational cubic has at most two branches over any point.

- **k=16:** \(Q=0\). A simple component through \(p\) has \(m_p=1\), so \(1\equiv d\pmod3\); it must be a line. A simple cubic through \(p\) is impossible. A simple component away from \(p\) has \(m_p=0\), so \(d\equiv0\pmod3\); it must be a cubic. This case is unaffected by the branch-count issue.
- **k=15:** \(\deg Q=1\).
  - A simple line through \(p\) has \(m_p=1\), and its one branch gives \(c_Q\le1\); the congruence forces \(c_Q=0\), so it avoids \(q\).
  - A simple line away from \(p\) has \(c_Q\equiv1\pmod3\), and \(c_Q\le1\); hence it passes through \(q\) with common order one.
  - A simple cubic away from \(p\) has \(c_Q\equiv0\pmod3\), and at most two branches over \(q\) give \(c_Q\le2\); hence \(c_Q=0\), so it avoids \(q\).
  - A simple cubic through \(p\) has \(1+c_Q\equiv0\pmod3\), so \(c_Q\equiv2\pmod3\). Since it has at most two branches over \(q\), \(c_Q\le2\), hence \(c_Q=2\). Thus it must have two branches over \(q\), each contributing common order one; in particular it is nodal at \(q\). This possibility is **not** eliminated by the divisor congruence alone.
- **k=14:** \(\deg Q=2\).
  - A simple line through \(p\) has \(c_Q=0\); a simple line away from \(p\) has \(c_Q=1\).
  - A simple cubic through \(p\) has \(1+c_Q\equiv0\pmod3\), and at most two branches over each unit of \(Q\) give \(c_Q\le4\); hence \(c_Q=2\).
  - A simple cubic away from \(p\) has \(c_Q\equiv0\pmod3\) and \(c_Q\le4\); thus \(c_Q=0\) or \(3\). The \(c_Q=3\) incidence is possible at this level and is not excluded here.

For \(k=16\), every simple line through \(p\) is a flex tangent to \(L_i\) by the triple residual divisor argument. The dual-cusp count in [pair-only-flex-line-audit-agent16.md](pair-only-flex-line-audit-agent16.md) bounds the number of such lines by five; the exact k=16 factorization budget sharpens this to zero.

## Weighted global common-divisor constraint

Summing the component congruence with multiplicities \(r_R\) gives
\[
  \sum_R r_R\deg G_R\equiv\sum_R r_R\deg R=25\equiv1\pmod3.
\]
The common divisor is supported on \(L_i\cap L_j=kp+Q\). Over \(p\), on each normalization branch the two orders differ by a multiple of three. Replacing the order of \(L_i\) by the pointwise minimum with the order of \(L_j\) therefore changes the sum by a multiple of three. Hence the weighted common-divisor contribution \(G_p\) satisfies
\[
  G_p\equiv I_p(P_{ij},L_i)
       =k+3I_p(A_j,L_i)\equiv k\pmod3.
\]
Consequently the total common-divisor degree over \(Q\) satisfies
\[
  \boxed{G_Q\equiv1-k\pmod3.}
\]
Thus \(G_Q\equiv1\pmod3\) for k=15, \(G_Q\equiv2\pmod3\) for k=14, and \(G_Q=0\) for k=16 (where \(Q=0\)). Since \(P_{ij}\) vanishes at every point of \(Q\), at least one branch contributes over each residual support point. In particular, for k=14 the total residual common-divisor degree must be at least two. This global condition is compatible with the branch-count cases above and may help constrain the distribution of simple and repeated components.

## Repeated components

For repeated components, the congruence \(m_p+c_Q\equiv d\pmod3\) remains valid, but \(c_Q\) may be larger than \(\deg Q\) if the component has multiple branches over a residual point. Any stronger bound must use the singularity type or branch count of the particular repeated component. For k=16, \(Q=0\), so this issue disappears and the clean congruence \(m_p\equiv d\pmod3\) applies.

The complementary pair gives a parallel condition. Since every component \(R\) of \(P_{ij}\) is also a component of \(P_{kl}=-P_{ij}\), the cube relation for \(L_k/L_l\) gives a common divisor \(G_R^{kl}\) of degree congruent to \(\deg R\pmod3\). Summing over components with multiplicities yields
\[
  \boxed{\sum_R r_R\deg G_R^{kl}\equiv25\equiv1\pmod3,}
\]
where the total common divisor is supported on \(L_k\cap L_l\). This is independent of the special contact point \(p\) and couples every factor of the distinguished pair sum to the complementary quartic intersection scheme.


For the k=15 nodal-cubic possibility, let \(q_1,q_2\in\widetilde R\) be the two branches over \(q\). If their contact orders with \(L_i,L_j\) are \((a_\nu,b_\nu)\), then
\[
  \min(a_\nu,b_\nu)=1,\qquad a_\nu\equiv b_\nu\equiv1\pmod3.
\]
The congruence follows from the cube relation, and the minimum is one because \(I_q(L_i,L_j)=1\). The two node branches have distinct tangent directions, while \(L_i,L_j\) have distinct tangent lines at \(q\). Hence no branch is tangent to both quartics, and at most one branch can be tangent to \(L_i\) and at most one to \(L_j\). Since the cubic also meets each quartic simply at \(p\), any contact order exceeding one is at most \(10\) (the other branch contributes at least one and the total intersection degree is \(12\)); the possibilities are \(4,7,10\). This sharply constrains, but does not eliminate, the nodal-cubic case.


## Simple-line count from the dual-cusp bound

The simple-line incidence cases combine with the dual-quartic estimate \(N_{\rm flex}(x)\le5\) for flex tangents through any fixed point \(x\) on a smooth quartic:

- For k=15, simple lines through \(p\) are flex tangents to \(L_i\) at other points; simple lines away from \(p\) pass through the unique residual point \(q\) and are also flex tangents. Hence there are at most \(5+5=10\) simple line components in \(P_{ij}\).
- For k=14, simple lines through \(p\) contribute at most five; every simple line away from \(p\) passes through one unit of \(Q\), hence through one of at most two residual support points. This gives at most \(5+2\cdot5=15\) simple line components (and at most ten if \(Q\) is supported at one point).
- For k=16, simple lines away from \(p\) are impossible; the at-most-five simple lines through \(p\) are eliminated by the sharper k16 divisibility pattern, subject to the local-budget hypothesis recorded in the k16 note.

These are upper bounds on distinct irreducible line components, not on their multiplicities.


## Consequence for the global simple-degree profiles

Combining the established scalar collapse \(S=\sigma_1+\sigma_2+\sigma_3=45+H_2\), \(H_2\in\{0,1\}\), with the top-two bound \(\sigma_1+\sigma_2\le31\) and \(\sigma_1\le\sigma_2\le\sigma_3\), the only possible sorted profiles are
\[
  H_2=0:\ (14,14,17),\ (14,15,16),\ (15,15,15);
  \qquad
  H_2=1:\ (15,15,16).
\]
Here each \(\sigma_a\) is the total degree of the simple factors in one distinct pair-sum partition.

For k=15, the simple-line bound \(\ell_a\le10\) and \(\sigma_a=\ell_a+3c_a\) imply \(c_a\ge2\) in **every** pair-sum partition: a single cubic plus at most ten lines has degree at most thirteen, whereas every \(\sigma_a\ge14\).

For k=14, \(\ell_a\le15\) implies that every partition with \(\sigma_a\ge16\) contains a simple cubic. Thus a no-simple-cubic configuration is possible only in the exceptional profile \((15,15,15)\) with \(H_2=0\), where all fifteen simple factors in each partition would have to be lines and the line-count bounds would be saturated. Saturation requires \(Q\) to have two distinct support points and five flex tangents through each of \(p,q_1,q_2\). This is a sharply isolated exceptional geometry, not yet excluded.


## Simple lines through p across all three pair-sum partitions

There are three distinct pair-sum partitions of the four quartics. In the distinguished partition \((L_i,L_j)\mid(L_k,L_l)\), simple lines through \(p\) are flex tangents at other points of \(L_i\), so there are at most five (or at most four if \(p\) is a hyperflex of \(L_i\)). In either of the other two partitions, a simple line component through \(p\) sees \(p\) on exactly one quartic in each complementary pair. The cube relation forces contact order divisible by three on both quartics; since a line meets a quartic in degree four, the order must be three. Thus the line must be the common tangent \(T_pL_i=T_pL_j\), and it can occur in at most one of the two other pair-sum divisors because distinct pair-sum divisors have no common component.

Therefore, across all three pair-sum partitions, the number of distinct simple line components through \(p\) is at most six; it is at most five if \(p\) is not a flex and at most four if \(p\) is a hyperflex. The possible sixth line occurs only when \(p\) is an ordinary flex and \(T_pL_i\) is itself a simple component of one of the other two pair sums.

