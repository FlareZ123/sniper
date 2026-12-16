# A specified finite three-colour counterexample to the monochromatic-hub bound

Agent 46 mathematical companion, 4 December 2026. This is an exact finite specialization of the Walsh construction and uniform-cross distance formulas already proved in `rainbow-explicit-editing-hardness.md` and `rainbow-monochrome-hub-obstruction.md`. It requires no graph enumeration or probabilistic choice.

## The specified colouring

Set

\[
S=2^{20}=1,048,576.
\]

Take three blocks \(A,B,C\) of sizes \(8S,S,S\). Identify their vertices with \(\mathbb F_2^{23}\), \(\mathbb F_2^{20}\), and \(\mathbb F_2^{20}\), respectively. For distinct vertices \(x,y\) in a block, use its first colour when \(x\cdot y=0\) in \(\mathbb F_2\), and its second colour otherwise. The ordered block palettes are

\[
A:(1,2),\qquad B:(1,3),\qquad C:(2,3).
\]

Give every edge between different blocks colour 3. This completely specifies a Gallai colouring \(H\) on

\[
n=10S=10,485,760
\]

vertices, using exactly colours 1,2,3. Let \(R(H)\) be its distance to the all-4 colouring and \(\mu(H)\) its minimum distance to any monochromatic colouring. Additional available colours do not change these distances.

**Finite conclusion.** With \(m=\binom n2\),

\[
\boxed{\mu(H)+R(H)-2m>18,253,086,720.}
\]

Because distances are integers, the excess is at least \(18,253,086,721\). This is a specified finite counterexample to the proposed spread inequality. No claim is made that this order is minimal, or that the unrestricted reconfiguration diameter exceeds \(2m\).

## Exact error estimate

The Walsh/cograph theorem gives, for a block of power-of-two size \(N\),

\[
\operatorname{ce}(G_N)\ge\frac12\binom N2-\epsilon_N,
\qquad
\epsilon_N=\frac{N^{3/2}}4
\left\lceil\log_{3/2}N\right\rceil.
\]

The integer comparisons

\[
3^{35}\ge2^{55},\qquad3^{40}\ge2^{63}
\]

show that the respective ceiling logarithms for \(S=2^{20}\) and \(8S=2^{23}\) are at most 35 and 40. In fact, the preceding exponents fail, so these ceilings are exactly 35 and 40. Also \(8^{3/2}<23\), since \(8^3=512<529=23^2\).

Writing \(\epsilon=\epsilon_{8S}+2\epsilon_S\), we obtain

\[
\begin{aligned}
\epsilon
&\le\frac{S^{3/2}}4\bigl(8^{3/2}\,40+2\cdot35\bigr)\\
&<\frac{S^{3/2}}4\cdot990
=265,751,101,440.
\end{aligned}
\]

The strict inequality comes from \(8^{3/2}<23\), so it is preserved in the final margin.

## Applying the exact distance identity

Let \(m_A=\binom{8S}{2}\), \(m_B=m_C=\binom S2\), and \(X=17S^2\). The block cograph-edit distances sum to \(E\). The exact uniform-cross identity gives

\[
R=m+E,\qquad\mu=R-\max(g_1,g_2,g_3),
\]

where the three savings have the formulas in the hub-obstruction companion. The elementary bound \(\operatorname{ce}(G_i)+N_i(z)\le m_i\) gives

\[
g_1,g_2\le m_A+m_B,\qquad g_3\le X+2m_B.
\]

Since \(m_A-X\ge m_B\), all three are at most \(m_A+m_B\). Moreover \(2E\ge m_A+2m_B-2\epsilon\). Consequently

\[
R+\mu-2m
=2E-\max(g_1,g_2,g_3)
\ge m_B-2\epsilon.
\]

Now \(S^{3/2}=2^{30}\) and

\[
\begin{aligned}
m_B&=\frac{S(S-1)}2=549,755,289,600,\\
2\epsilon&<531,502,202,880,\\
m_B-531,502,202,880&=18,253,086,720.
\end{aligned}
\]

Equivalently, the same margin is

\[
\frac{S^{3/2}}2\left(1024-\frac1{1024}-990\right)
=18,253,086,720.
\]

Here \(m=54,975,576,145,920\), so the conclusion can also be stated as

\[
\mu(H)+R(H)\ge109,969,405,378,561.
\]

## Small arithmetic certificate

`rainbow-finite-hub-certificate.py` uses only Python integer arithmetic. It checks the power inequalities, square-root comparison by squaring, exact block/cross pair counts, savings-bound comparison, and final subtraction. It neither constructs nor enumerates the graph. The mathematical cograph-distance and additivity theorems remain the stated proof inputs.

Reproduce with:

```sh
python3 rainbow-finite-hub-certificate.py > rainbow-finite-hub-certificate.json
```

The JSON records all integers used in the certificate. No floating-point approximation is used.
