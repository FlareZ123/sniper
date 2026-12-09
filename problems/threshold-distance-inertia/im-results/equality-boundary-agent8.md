# Exact attainment profile on the sharp order boundary (Agent 8)

**Status:** new rigorous structural companion to Problem 8.4; independent review and external novelty check pending. Not an additional original-problem count. This goes beyond proving the bound is sharp at each order: it determines exactly which prescribed numbers of creation-run pairs can attain equality \(n=6p(D)-4\), with a single rational recurrence and explicit witnesses, and characterizes the sharp asymptotic run-density threshold by a circle rotation number.

Use the tridiagonal matrix \(S\) of the original proof and independent A review: it has size \(L=2h\), diagonal \((m_1-2,m_2,\ldots,m_{L-1},m_L-2)\), off-diagonals \(\sqrt2\); put \(q=L-p(S)=h+1-p(D)\). The original order bound is \(n\ge6p(D)-4\).

## The exact theorem

Define \(C_0=0\). For \(j\ge1\), start at
\[
C_1=4,\qquad y_1=1/2.
\]
At step \(j\), let
\[
B(y)=\min\left(\frac{1+y}{1-y},\,2\frac{2+y}{2-y}\right),\qquad
d(y)=\begin{cases}5&y<2/3,\\6&y\ge2/3.\end{cases}
\]
Then set \(C_{j+1}=C_j+d(y_j)\), \(y_{j+1}=2^{3-d(y_j)}B(y_j)\).
All \(y_j\) are rational and in \([1/2,1)\); no transcendental comparison is needed.

**Theorem.** For integers \(h\ge1\), \(1\le p\le h+1\), a connected threshold graph with exactly \(2h\) creation-runs, order \(n=6p-4\), and positive distance index \(p\) exists precisely as follows:

- If \(q=h+1-p=0\), it always exists.
- If \(q\ge1\), it exists if and only if
  \[
  2h\ge2q+C_{q-1}.
  \]

The recurrence uses \(O(q)\) rational arithmetic operations on integers of \(O(q)\) bit length. In particular it replaces the more general polynomial-time joint profile algorithm by a scalar test on the equality boundary. The first \(C_j\), \(j=0,\ldots,10\), are \(0,4,9,15,20,26,31,37,43,48,54\).

Moreover, there is a specific orientation-preserving circle homeomorphism with rotation number \(\rho\) such that
\[
C_j=4+5(j-1)+\lfloor F^{j-1}(0)\rfloor,\quad
C_j=(5+\rho)j+O(1).
\]
Here \(F\) is its degree-one increasing lift defined below. Exact rational iteration proves
\[
\frac{11338}{19405}\le\rho\le\frac{513}{878},
\qquad
0.5842824014429\ldots\le\rho\le0.5842824601367\ldots .
\]
Thus among order-equality graphs with \(h\to\infty\), the sharp asymptotic minimum \(p(D)/h\) is
\[
1-\frac{2}{7+\rho}=0.736296740\ldots
\]
(the enclosing endpoints are approximately 0.7362967392 and 0.7362967413). Equivalently the greatest asymptotic \(h/p\) is its reciprocal. This improves the earlier necessary gap estimate; it is a characterization by an explicit dynamical constant, not an asserted elementary closed form or an assertion that \(\rho\) is irrational.

## 1. Tight words

Here are the needed tight transitions from the earlier joint-profile proof, or directly from the three-state potential for the original sharp order bound. Write effective weights \(a_i=m_i\) except \(a_L=m_L-2\). Start at fictitious pivot \(x=1\), and let \(s=\Phi(x)=0,1,2\) according as \(x\in(0,1],(1,2],(2,\infty]\). The next scalar pivot is \(a_i-2/x\). For equality \(n=6p-4\), every transition must be tight in the original potential inequality.

A positive scalar transition to state \(s'\) has \(a=3+s'-s\) and new pivot \(a-2/x\) in that state; at the terminal scalar it must end in state 0. Every negative nonterminal pair has weights \((1,1)\), is entered with \(2/3<x\le1\), and exits at \((2+x)/(2-x)\in(2,3]\); it consumes one nonpositive eigenvalue. The terminal negative pair has effective weights \((1,-1)\), actual run sizes \((1,1)\), same incoming interval. Zero-pivot pairs and single nonpositive terminal pivots cannot be tight. Thus \(q\) is exactly the number of such pairs. These facts follow because the scalar deficit \(3-a\) is at most \(\Phi(x)-\Phi(x')\), and a negative pair's deficit is at most \(4\) (nonterminal), or \(6\) (terminal); each charged pair has budget \(6+\Phi(x)-\Phi(x')\). Equality forces all deficits to saturate. A zero-pivot pair would need incoming state 0 with \(x=2\), impossible. A single terminal nonpositive pivot has strict slack. The initial and final potentials are 0. Conversely these tight transitions telescope to order equality.

In a tight word all positive pivots are at most 3. Indeed the starting pivot is 1, each pair exits at most 3, and a tight scalar transition to state \(s'\) from \(x=s+z\) with \(z\in(0,1]\) has output
\[
s'+g_s(z),\quad g_0(z)=3-2/z,\quad g_1(z)=2z/(1+z),\quad
g_2(z)=z/(2+z).
\]
For \(s=0\) the transition is possible only when \(g_0(z)>0\); all possible outputs have normalized part in \((0,1]\). For \(s=1,2\), the normalized part is always in \((0,1]\). This also proves the upper bound by induction. Crucially, whenever a scalar transition is possible, **every** destination state is possible with that same normalized part by choosing \(a=3+s'-s\).

## 2. Optimal return gap between pairs

Between consecutive negative pairs there are \(k\) positive scalar transitions, from state 2 to state 0 with pivot \(x'>2/3\). The functions \(g_s\) are increasing on their positive domains, and \(g_1\) dominates both others on \((0,1]\) where they are defined. For \(g_0\) this follows from
\[
g_1(z)-g_0(z)=\frac{(1-z)(z+2)}{z(1+z)}\ge0;
\]
for \(g_2\) it is immediate. Therefore for a fixed gap length \(k\ge2\) the greatest possible next incoming pivot is obtained by first moving from state 2 to state 1, remaining in state 1 for \(k-2\) steps, then moving to state 0. This has scalar word \(2,3^{k-2},2\). For \(k=1\) a direct state 2 to state 0 move is possible but cannot reach the necessary incoming interval; \(k=0\) is impossible because the previous pair exits in state 2.

Parametrize an incoming pair by \(y=2(1-x)/x\in[0,1)\), decreasing as \(x\) increases. The first normalized part after a nonterminal pair at \(x\) is \((3x-2)/(2-x)\); applying \(g_2\) gives \((3x-2)/(x+2)\). The map \(g_1\) halves the odds \((1-z)/z\). After \(k-1\) further scalar applications the best next incoming parameter is exactly
\[
y'=2^{3-k}\frac{1+y}{1-y}.
\]
Thus the gap is viable precisely when this value is less than 1. In particular \(k\ge4\). Smaller incoming \(y\) is always better for every subsequent gap, because these rational return maps increase with \(y\).

Before the first pair one can always start at the best input \(x=1\), i.e. \(y=0\), by omitting the scalar prefix. Starting at a smaller \(x\) cannot help. If a tight word has \(q\ge1\) pairs, its gap lengths therefore give a viable return word of \(j=q-1\) gaps starting at 0, with total length at most \(L-2q\). Conversely, given such a return word, take a scalar prefix of weight 3 as long as needed (preserves pivot 1), then the first pair, the indicated optimal scalar gaps and remaining pairs, making the last pair terminal. All steps are tight. If \(q=0\), simply choose effective weights 3 throughout (actual last size 5), giving all positive scalar pivots. This proves that it suffices to find the minimum total length \(C_j\) of \(j\) viable gaps.

## 3. Exact scalar recurrence and constructive witness

Let \(Y_j(c)\) be the smallest possible final parameter for \(j\) viable gaps starting at 0, with total length exactly \(c\); undefined if none exist. We prove that, for every \(j\ge1\), the feasible costs are all integers \(c\ge C_j\), and
\[
Y_j(C_j+r)=2^{-r}y_j\quad(r=0,1,\ldots),\qquad 1/2\le y_j<1,
\]
with the stated scalar recurrence. For \(j=1\), \(k\ge4\) and \(Y_1(c)=2^{3-c}\), as claimed.

Suppose this is true for \(j\). To append a gap with length at least 4, let the old cost be \(C_j+r\) and the new cost \(C_j+d\), so \(0\le r\le d-4\). By monotonicity in the incoming parameter, the smallest output (before requiring it less than 1) is
\[
2^{3-d}\min_{0\le r\le d-4} A_r,\qquad
A_r=2^r\frac{1+2^{-r}y_j}{1-2^{-r}y_j}.
\]
No \(d\le3\) is possible. At \(d=4\), only \(r=0\) is allowed, and \(A_0\ge3\), so the output is at least \(3/2\), not viable. For \(d\ge5\), the minimum is always between \(A_0,A_1\): \(A_1<6\), \(A_r\ge8\) for \(r\ge3\), and
\[
A_1=2(2+y)/(2-y)\le4(4+y)/(4-y)=A_2
\]
because \(y^2+6y-8\le0\) for \(0\le y<1\). Hence the minimum is precisely \(B(y_j)\). At \(d=5\), viability requires \(B(y_j)<4\), which is equivalent to \(y_j<2/3\): \(A_1<4\) exactly on this interval, while \(A_0<4\) requires \(y_j<3/5\). At \(d=6\) it is always viable because \(B(y_j)<6<8\). The least \(d\) is therefore the stated \(d(y_j)\), and for all larger \(d\) the output scales by the appropriate factor \(1/2\). Finally \(B(y_j)\ge3\) and is increasing; the new \(y_{j+1}\) lies in \([3/4,1)\) when \(d=5\), in \([1/2,3/4)\) when \(d=6\). This proves the induction and exact theorem.

To recover an optimal gap word, start with \([4]\). At a recurrence step with \(B=A_0\), append \(d\). At a step with \(B=A_1\), increase the last old gap by 1 (halves its output) and append \(d-1\). Ties may use either. The comparison \(A_0\le A_1\) is exactly \(y^2+3y-2\le0\). With \(y=a/b\), this is \(a^2+3ab\le2b^2\), and \(d=5\) iff \(3a<2b\). Each step consists of bounded-coefficient integer transformations, so the bit lengths grow linearly in \(j\).

For \(q\ge1\), take the recovered gap list for \(j=q-1\), put \(r=2h-2q-C_{q-1}\), and use \(r\) leading run sizes 3, followed by the \(q\) pairs of actual sizes \(1,1\), separated by the gap words \(2,3^{k-2},2\). The resulting word has length \(2h\), mass \(2q+\sum(3k-2)+3r=6p-4\) and exactly the required positive inertia. This is constructive for every attainable pair.

## 4. Rotation number and sharp asymptotic density

For \(x\in[0,1)\), put \(y=2^{x-1}\) and
\[
F(x)=\log_2 B(2^{x-1})-1.
\]
Extend to all real \(x\) by \(F(x+1)=F(x)+1\). The minimum of the two continuous strictly increasing functions defining \(B\) is continuous and strictly increasing. At \(x=0\), \(B(1/2)=3\), whereas as \(x\uparrow1\), \(B(y)\to6\), so the extension is continuous and strictly increasing with degree one. It is an increasing lift of a circle homeomorphism. The normalized logarithmic coordinate \(x_j=\log_2(2y_j)\in[0,1)\) obeys \(x_{j+1}=F(x_j)-(d(y_j)-5)\); \(d(y_j)-5\) is 0 or 1 and equals \(\lfloor F(x_j)\rfloor\). Since \(x_1=0\), iterating the lift gives the exact formula for \(C_j\).

For completeness, the rotation number \(\rho=\lim_{t\to\infty}(F^t(x)-x)/t\) exists and is independent of \(x\): write \(U_t=\sup_x(F^t(x)-x)\), \(V_t=\inf_x(F^t(x)-x)\) over a period. Degree-one monotonicity implies \(U_t-V_t\le1\). Composition gives subadditivity of \(U_t\), superadditivity of \(V_t\), so by the elementary subadditive limit lemma both divided by \(t\) converge to the same limit. Also \(V_t\le t\rho\le U_t\), hence \(|F^t(x)-x-t\rho|\le1\) for every \(x,t\). This proves \(C_j=(5+\rho)j+O(1)\). A simpler exact enclosure at any \(t\) uses \(s=\lfloor F^t(0)\rfloor\): by monotonicity and integer equivariance the iterates \(F^{rt}(0)\) lie between \(rs\) and \(r(s+1)\); thus \(s/t\le\rho\le(s+1)/t\). No numerical evaluation of logarithms is necessary since \(s=C_{t+1}-4-5t\).

The attached integer program certifies \(C_{879}=4906\), \(C_{19406}=108367\). Thus the first gives \(\rho\le513/878\) and the second gives \(\rho\ge11338/19405\). The rational enclosure width is \(1/(19405\cdot878)\), about \(5.87\cdot10^{-8}\).

For equality words the exact criterion is \(2h\ge2q+C_{q-1}=(7+\rho)q+O(1)\) as \(q\to\infty\). For each \(h\), choosing the greatest integer \(q\ge1\) satisfying the criterion maximizes the run count relative to \(p=h+1-q\); feasibility is constructive. As \(h\to\infty\), this greatest \(q\) equals \(2h/(7+\rho)+O(1)\) because the criterion's left requirement is increasing and differs from \((7+\rho)q\) by a uniformly bounded constant. This gives the sharp asymptotic minimum \(p/h=1-2/(7+\rho)\). No equidistribution or irrationality assumption on \(\rho\) is used.

## Reproducibility

The accompanying script ../sims/equality-boundary-agent8.py uses only Python integer/rational operations. Its exact gap-prefix DP cross-check through 20 gaps verifies the scalar recurrence and witness recovery at every tested cost; its rotation calculation uses exact integer transformations. The general exact order/run profile through order 60 independently agreed on all 145 parameter pairs with \(n+4\) divisible by 6; each constructed witness also passed the infinitesimal determinant inertia calculation. These checks are diagnostics; the proof above is analytic for all orders. Independent review and scoped priority remain pending.
