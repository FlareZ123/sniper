# Uniform zero-free sectors for all degree-four completely joined layer paths and cycles

Agent 1, 2026-12-01. New sharp positive companion, with a complete analytic proof. Independent review and external-priority assessment pending.

## Theorem

Let \(G\) be obtained from a path or cycle of at least two nonempty layers, by putting any simple graph inside each layer and completely joining consecutive layers; no other interlayer edges are present. Assume the resulting graph has maximum degree at most four. Then there exists an absolute \(\theta_0>0\), independent of the number and types of layers, such that

\[
Z_G(z)\ne0 \qquad (z=0\text{ or } |\arg z|<\theta_0).
\]

In particular the degree-five counterexamples in [Agent 17's construction](degree-five-sector-agent17.md) have the **sharp minimum degree cap among all path/cycle complete-join layer constructions**. This does not resolve the unrestricted degree-four E-free problem: a sparse join, a wider transfer interface, or a more general graph topology is not covered.

The new device is a bounded, rounded logarithmic phase gauge for the one-dimensional hard-core recurrence. The degree bound forces every layer with nontrivial leading entropy to encounter a nearby strong reset whenever that entropy could affect the gauge.

## 1. Layer constraints and recurrence

Let \(s_i\) be the number of vertices of layer \(i\), and \(\Delta_i\) its maximum internal degree. If there are at least four layers, then \(1\le s_i\le3\): any layer of size at least four would force each neighboring layer to have no other adjacent layer, impossible for paths or cycles with at least four layers. The degree constraint is

\[
s_{i-1}+s_{i+1}+\Delta_i\le4
\]

with absent neighbors omitted on paths. Let \(W_i(z)=Z_{L_i}(z)-1\), the nonempty-independent-set activity. Its degree \(m_i\) is in \(\{1,2,3\}\), its leading coefficient \(a_i\) is in \(\{1,2,3\}\), and its coefficient sum is at most 7. The possible layer polynomials are

| layer | \(W_i(z)\) |
| --- | --- |
| singleton | \(z\) |
| independent pair | \(z^2+2z\) |
| edge | \(2z\) |
| independent triple | \(z^3+3z^2+3z\) |
| edge and isolate | \(2z^2+3z\) |
| three-vertex path | \(z^2+3z\) |
| triangle | \(3z\) |

Two useful consequences:

* Every three consecutive layers contain one with \(m_i\le2\). Indeed two size-three layers at distance two violate the degree bound at their common neighbor.
* A nonmonic degree-two layer is exactly an edge and isolate (size three, internal maximum degree one). If interior to the path, it has at least one singleton adjacent layer, since the two adjacent sizes sum to at most three. Other nonmonic weights have degree one.

An independent set chooses a nonadjacent subset of occupied layers and then a nonempty independent set in each occupied layer. Thus the original polynomial is the weighted path/cycle polynomial with activities \(W_i(z)\).

For a path define endpoint ratios
\[
R_0(z)=1,\qquad R_i(z)=1+W_i(z)/R_{i-1}(z). \tag{1}
\]
As long as the ratios are nonzero these equal the successive path partition-function ratios, and their product is the path partition function.

We prove the stronger uniform bound that every ratio in (1) is nonzero and has \(|\arg R_i(re^{\mathrm i\theta})|\le C|\theta|\) for an absolute \(C\), whenever \(|\theta|\) is sufficiently small. The bound also applies to every contiguous subpath in either direction.

## 2. Large-activity gauge

Assume \(r\ge e^8\), set \(L=\log r\), and first let \(\theta\ge0\). For real activity define

\[
\eta_i=\log R_i(r),\qquad d_i=e^{-\eta_i},\quad
w_i=\log W_i(r),\quad t_i=w_i-\eta_{i-1},\quad
f(t)=\log(1+e^t).
\]

Thus \(\eta_i=f(t_i)\), \(d_i=(1+e^{t_i})^{-1}\), \(d_0=1\), and \(0\le\eta_i\le4L\), \(|t_i|\le4L\). The latter follow from \(W_i(r)\le7r^3\) and \(R_i(r)\le1+W_i(r)\).

Define an odd continuous function \(h=h_L\), satisfying \(h(x+L)=h(x)+1\). On \([0,L]\) let

\[
h(x)=
\begin{cases}
x/2&0\le x\le1,\\
1/2&1\le x\le L-1,\\
1-(L-x)/2&L-1\le x\le L.
\end{cases}
\]

This has Lipschitz constant \(1/2\), satisfies \(h(mL-x)=m-h(x)\) for every integer \(m\), and is constant on every interval \([jL+1,(j+1)L-1]\). Also \(|h(x)-x/L|\le1/2\).

Since each weight has bounded positive coefficients,

\[
w_i=m_iL+\log a_i+O(r^{-1}),\qquad
\log W_i(re^{\mathrm i\theta})=w_i+\mathrm i m_i\theta+\delta_i,
\quad |\delta_i|\le C_0\theta/r. \tag{2}
\]

The branch in (2) is fixed by factoring \(W_i(z)=a_i z^{m_i}(1+O(1/z))\); the logarithm of the last factor is analytic and its derivative along \(re^{\mathrm i\theta}\) is \(O(1/r)\), uniformly over the finite weight list. In particular \(0\le w_i-m_i L\le2\) at the indicated \(r\), and for monic weights this difference is \(O(1/r)\).

We compare a complex logarithm \(g_i\) of the ratio with the reference

\[
\gamma_i=\eta_i+\mathrm i\theta h(\eta_i).
\]

Starting \(g_0=0\), define recursively \(g_i=f(\log W_i(z)-g_{i-1})\) when the input has imaginary part of magnitude less than \(\pi/2\), using the analytic logarithm of \(1+e^t\) in that strip. Then \(e^{g_i}\) satisfies (1). We will show by induction that \(|g_i-\gamma_i|\le E\theta\) for an absolute \(E\).

## 3. One-step comparison

Write \(e_i=|g_i-\gamma_i|\) and

\[
\beta_i=m_i-h(\eta_{i-1})=h(m_iL-\eta_{i-1}).
\]

The target input is \(t_i+\mathrm i\theta\beta_i\); \(|\beta_i|\le8\). The actual input differs from it by \(\delta_i-(g_{i-1}-\gamma_{i-1})\).

Assuming \(e_{i-1}\le E\theta\), take \(\theta\) small enough (depending only on \(E,C_0\)) that on the straight segment joining these inputs the real part differs from \(t_i\) by at most 1, and the imaginary part has magnitude at most \(\pi/3\). On this segment

\[
|f'(u)|=\frac1{|1+e^{-u}|}
\le\frac1{1+(2e)^{-1}e^{-t_i}}
\le 1-\kappa d_i,\qquad \kappa=(2e)^{-1}.
\]

Here \(|1+v|\ge1+\operatorname{Re}v\) and \(\cos(\operatorname{Im}u)\ge1/2\). Thus the propagation of the previous error has contraction factor \(1-\kappa d_i\).

To estimate the target error, let \(B_i=1\) if \(a_i>1\) and \(\eta_{i-1}\) is within distance 3 of an integer multiple of \(L\); otherwise let \(B_i=0\). Along the vertical segment from \(t_i\) to \(t_i+\mathrm i\theta\beta_i\), the difference \(f'(u)-1=-1/(1+e^u)\) has magnitude at most \(2d_i\). Consequently
\[
|f(t_i+\mathrm i\theta\beta_i)-f(t_i)-\mathrm i\theta\beta_i|
\le16\theta d_i.
\]
Also
\[
|\beta_i-h(t_i)|\le C/r+B_i.
\]
For a monic weight this follows from Lipschitz continuity and (2). For a nonmonic weight outside the boundary event, \(m_i L-\eta_{i-1}\) and \(t_i\) differ by at most 2 and lie on the same plateau of \(h\); in the boundary event Lipschitz continuity gives the bound 1.

Finally \(|h(t_i)-h(f(t_i))|\le C d_i\). For \(t_i\ge0\) use \(f(t_i)-t_i=\log(1+e^{-t_i})\le e^{-t_i}\le2d_i\) and the Lipschitz bound. For \(t_i<0\), both \(h(t_i)\) and \(h(f(t_i))\) are bounded while \(d_i\ge1/2\).

Combining these estimates and (2) gives an absolute constant \(C_1\) such that

\[
e_i\le(1-\kappa d_i)e_{i-1}
       +C_1\theta(d_i+r^{-1}+B_i). \tag{3}
\]

## 4. Every undamped error has a nearby reset

The crucial point is that the two source terms besides \(d_i\) in (3) are chargeable to nearby \(d_j\)'s.

**Uniform small source.** If \(m_j\le2\), either \(R_{j-1}(r)<r\) (so \(d_{j-1}>1/r\)), or
\[
R_j(r)\le1+7r^2/r\le8r,
\]
so \(d_j\ge1/(8r)\). Every three consecutive layers contain such a \(j\). Hence for every \(i\), the source \(1/r\) can be charged to some \(d_j\ge1/(8r)\) with \(j\in[\max(0,i-3),i]\), using \(d_0=1\) for the first two positions.

**Entropy boundary source.** Suppose \(B_i=1\), so \(\eta_{i-1}=bL+O(3)\) for some integer \(b\ge0\) (the real \(\eta_{i-1}\ge0\) and \(L\ge8\)). If \(b=0\), then \(d_{i-1}\ge e^{-3}\). If \(b\ge m_i\), then \(t_i\le5\) and \(d_i\ge(1+e^5)^{-1}\). For a nonmonic degree-one weight these cases exhaust the possibilities.

The only remaining case is \(m_i=2\), \(b=1\). Then \(R_{i-1}\ge e^{-3}r\) and \(R_i\ge e^{-3}r\), the latter from \(t_i\ge L-3\). This layer is the edge-and-isolate triple. If its preceding layer is a singleton, then
\[
R_{i-2}=r/(R_{i-1}-1)\le2e^3
\]
by (1). If its following layer is a singleton, \(R_{i+1}=1+r/R_i\le1+e^3\). At least one of these singleton cases occurs for every interior layer of this type. Thus the entropy source can be charged to a \(d_j\ge c_*>0\) within \([i-2,i+1]\), for the absolute \(c_*=(1+e^5+2e^3)^{-1}\). At the first position \(d_0=1\) suffices; at the last position there may be one uncharged source. At any truncated prefix, a charge to the next position beyond the prefix can likewise leave at most one source uncharged.

**Summation.** Fix a prefix ending at \(n'\). Iterate (3), writing
\[
P_j=\prod_{k=j+1}^{n'}(1-\kappa d_k),\qquad 0\le j\le n'.
\]
For a source at \(i\) charged to \(j\in[i-3,i+1]\) inside the prefix, \(P_i\le(1-\kappa)^{-3}P_j\). Each \(j\) receives at most five charges of either source type, since charge distance is bounded. An uncharged source at the end contributes at most 1. Moreover
\[
\sum_{j=1}^{n'}d_jP_j
=\frac{1-\prod_{j=1}^{n'}(1-\kappa d_j)}{\kappa}\le1/\kappa,
\qquad d_0P_0\le1.
\]
Thus (3) gives \(e_{n'}\le E_0\theta\) with an absolute constant \(E_0\), independent of the prefix, graph, and \(r\). Set \(E=E_0+1\), and choose \(\theta\) small enough for the segment conditions in Section 3 with this \(E\). Induction is now valid at every position: assuming the previous bounds, (3) is available at the current position, and the summation gives the next bound. This also establishes that every recursion input lies in the strip defining \(f\).

Since \(|h(\eta_i)|\le5\), all ratios have argument magnitude at most \((E+5)\theta\) for \(r\ge e^8\), with no dependence on path length.

## 5. Bounded activities and cycles

For \(0<r<e^8\) use the same recurrence without a rounded gauge, taking the reference \(\gamma_i=\eta_i\). The finite list of positive-coefficient weights gives uniformly
\[
|\log W_i(re^{\mathrm i\theta})-\log W_i(r)|\le C_2\theta
\]
for small \(\theta\), even as \(r\downarrow0\): factor out the lowest power of \(z\), or bound the logarithmic angular derivative using the positive coefficient sum and \(\cos(3\theta)\). Also \(d_i\ge d_*>0\) uniformly because \(R_i(r)\le1+7\max(1,r)^3\). The same derivative estimate yields \(e_i\le(1-\kappa d_*)e_{i-1}+C_2\theta\). Choose \(E\ge C_2/(\kappa d_*)+1\) and decrease the fixed angle accordingly. Induction gives the uniform argument bound and nonvanishing. At \(r=0\) every ratio is 1.

For short subpaths of at most three layers drawn from a graph with at least four layers, all layer sizes still lie in the list and the same proof applies: the small-source charge can use \(d_0\) for the first two positions; the degree restrictions are inherited. A graph with two or three layers from the theorem itself may have size-four layers, but has at most twelve vertices (each layer is adjacent to another and so has size at most four). Its polynomial is nonzero for \(|\arg z|<\pi/24\) by the positive real parts of its monomials. Thus there is no short-graph exception.

For a cycle of at least four layers, remove layer 1. Let \(Z_P\) denote the path polynomial on layers \(2,\ldots,n\), and \(Z_{P'}\) the one on \(3,\ldots,n-1\). Conditioning on occupation of layer 1 gives
\[
Z_G/Z_P=1+W_1(z)Z_{P'}/Z_P.
\]
The ratio \(Z_P/Z_{P'}\) is the product of two endpoint ratios, deleting the endpoints of \(P\) successively. These are nonzero, and each has argument bounded by \(C|\theta|\) by the path argument in either direction. The weight \(W_1(z)\) has argument magnitude at most \(3|\theta|\) for sufficiently small \(\theta\). Hence the second term on the right has positive real part for \((3+2C)|\theta|<\pi/2\), and the quotient cannot vanish. Conjugation handles negative angles. Taking the minimum of the fixed positive angles chosen in the proof gives the theorem.

## 6. Consequences and limits

The theorem uses only the elementary transfer recurrence and degree-four layer restrictions. It includes all mixed-size independent-twin layer cycles, all possible internal entropy-producing graphs of up to three vertices, and arbitrarily irregular/nonperiodic sequences; no balance, fixed period, or bounded composite-cell size is assumed.

The lower bound matches the degree-five complete-join E-free negative construction in the repository. The sparse degree-four S222-free construction is outside this class and is not contradicted. More generally, the proof identifies why a layer with leading coefficient \(2\) at degree \(2\) cannot serve as the high-activity entropy reservoir at maximum degree four: at an integer-exponent crossing it must have a singleton neighboring layer, causing a reset of the one-dimensional ratio.

Neither a classification of all E-free degree-four graphs nor a zero-free theorem for arbitrary bounded-width transfer matrices follows. A natural next goal is to extend the rounded gauge to arbitrary twin-port cells or to classify sufficiently long non-claw-free strips in the forbidden-subgraph class. External novelty is not certified; the primary comparison is the specific degree-five construction and the earlier strong/weak gap obstructions.
