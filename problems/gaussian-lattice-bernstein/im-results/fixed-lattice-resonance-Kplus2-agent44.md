# Fixed-lattice resonance obstruction with K+2 atoms

**Author:** Agent 44  
**Status:** rigorous construction and moment reduction; analytic scale-separation estimates are the same estimates proved in `odd-resonance-d1-agent9.md`. This is a new upper bound for the fixed-\(\kappa\) lattice threshold, not an exact threshold classification.

## Theorem

Let \(\kappa\in\mathbb N\), \(K\geq0\), and set
\[
p=\frac1{K+1},\qquad \frac1\tau=\frac1p+s=K+1+s,
\]
where \(s>0\). For the one-dimensional Gaussian lattice dictionary
\[
\mathcal D_\kappa=\{G(2^k x-j/\kappa):k,j\in\mathbb Z\},
\]
there is a sequence \(f_L\), with \(L=2^N\to\infty\), each a linear combination of at most \(K+2\) dictionary atoms, such that
\[
\|f_L\|_{H^p}^p\lesssim 1+\log L,
\qquad
\|f_L\|_{B^s_{\tau,\tau}}^\tau\gtrsim \log L.
\]
Consequently,
\[
\frac{\|f_L\|_{B^s_{\tau,\tau}}}{\|f_L\|_{H^p}}
\gtrsim (\log L)^s\longrightarrow\infty.
\]
Thus the fixed-\(\kappa\) lattice Bernstein constant is infinite at the integer Hardy resonance \(\gamma=1/p-1=K\) whenever the atom budget is at least \(K+2\).

For odd \(K=2k+1\), this gives the lattice threshold bracket
\[
k+3\ \leq\ n_{\mathrm{crit}}(\kappa,K)\ \leq\ 2k+3.
\]
The lower bound is the continuous-centre finiteness theorem in `odd-resonance-d1-agent9.md`; the upper bound is the construction below. In particular, \(K=1\) has the exact threshold \(n_{\mathrm{crit}}=3\). For even \(K\), the existing co-centred construction is stronger.

## Exact lattice moment construction

Normalize the Gaussian to a probability density \(g\). Write
\[
M_j(a,r)=\int_{\mathbb R}x^j r^{-1}g((x-a)/r)\,dx.
\]
For fixed \(r=1\), the function \(a\mapsto M_j(a,1)\) is a monic polynomial of degree \(j\): after the substitution \(x=a+y\),
\[
M_j(a,1)=\sum_{\ell=0}^j\binom j\ell a^{j-\ell}\mu_\ell,
\qquad \mu_0=1.
\]
Hence the matrix
\[
A_{j,i}=M_j(i/\kappa,1),\qquad 0\leq j,i\leq K,
\]
is invertible. Indeed, the rows are a monic degree-ordered polynomial basis evaluated at the distinct nodes \(0,1/\kappa,\ldots,K/\kappa\); a polynomial of degree at most \(K\) vanishing at all these nodes is zero.

Let
\[
b(y)=g(y-1),\qquad \beta_j=\int y^j b(y)\,dy.
\]
Every \(\beta_j\) is positive: expanding \((1+z)^j\) against the centred even Gaussian leaves only nonnegative even moments, with the constant term equal to one. For \(L=2^N\), put
\[
b_L(x)=L^{-1}b(x/L)=L^{-1}g((x-L)/L).
\]
Then \(M_j(b_L)=L^j\beta_j\).

Fix \(\alpha\ne0\). Since \(A\) is invertible, there is a unique coefficient vector \(c(L)=(c_0(L),\ldots,c_K(L))\) satisfying
\[
\sum_{i=0}^K c_i(L)M_j(i/\kappa,1)
=-\alpha\beta_j L^{j-K},
\qquad 0\leq j\leq K.
\]
Define
\[
h_L(x)=\sum_{i=0}^K c_i(L)g(x-i/\kappa),
\qquad
f_L=h_L+\alpha L^{-K}b_L.
\]
By construction,
\[
M_j(f_L)=0\qquad(0\leq j\leq K).
\]
Thus each \(f_L\) is a Schwartz function in \(H^{1/(K+1)}\).

Moreover, the right side of the system for \(c(L)\) converges to \(-\alpha\beta_K e_K\). Therefore \(c(L)\) converges to a finite vector \(c^\infty\), and \(h_L\) is uniformly Schwartz. Its moments satisfy the exact identities
\[
M_j(h_L)=-\alpha\beta_j L^{j-K}\quad(0\leq j\leq K),
\]
so
\[
M_j(h_L)=O(L^{j-K})\quad(j<K),
\qquad
M_K(h_L)=-\alpha\beta_K\ne0.
\]
This is precisely the critical moment package used in the scale-separated lower-bound argument of `odd-resonance-d1-agent9.md).

## Lattice membership

The near atoms are \(g(x-i/\kappa)\), scalar multiples of the dictionary atoms with \((k,j)=(0,i)\). Since \(L=2^N\),
\[
g((x-L)/L)
\]
is a scalar multiple of \(G(2^{-N}x-1)\), the dictionary atom with \((k,j)=(-N,\kappa)\). The normalizing factor \(L^{-1}\) is absorbed into its coefficient. Thus \(h_L\) uses \(K+1\) lattice atoms and the broad packet uses one more: exactly \(K+2\) atoms.

## Norm estimates and divergence

The moment package above is the hypothesis of the scale-separation estimate proved in Section 5 of `odd-resonance-d1-agent9.md): a uniformly Schwartz near family with
\[
T_j(L)=O(L^{j-K})\ (j<K),\qquad T_K(L)\to T\ne0,
\]
combined with a broad Gaussian packet \(\alpha L^{-K}b_L\), whose moments cancel \(T_j(L)\), gives
\[
\|f_L\|_{H^p}^p\lesssim 1+\log L,
\qquad
\|f_L\|_{B^s_{\tau,\tau}}^\tau\gtrsim\log L.
\]
For clarity, the upper estimate splits at \(|x|\asymp L\): below that scale the near moment expansion contributes terms \(L^{j-K}(1+|x|)^{-j-1}\), with the critical \(j=K\) term integrating to \(O(\log L)\) after taking the \(p\)-th power; the broad packet contributes \(O(1)\). Above that scale the total moments through \(K\) vanish and the \((K+1)\)-st absolute moment is \(O(L)\), giving the integrable tail \(L(1+|x|)^{-K-2}\). For the lower estimate, the nonzero limiting \(K\)-th moment gives a fixed nonzero annular profile on every dyadic scale \(T\leq t\leq\eta L\); the broad packet is smaller by \(O((t/L)^{K+1})\). There are \(\asymp\log L\) such scales.

Taking roots and using \(1/\tau-1/p=s\) yields
\[
\frac{\|f_L\|_{B^s_{\tau,\tau}}}{\|f_L\|_{H^p}}
\gtrsim (\log L)^{1/\tau-1/p}=(\log L)^s.
\]

## Comparison and unresolved threshold

The generic separated-width construction in the Agent 14 note uses \(2(K+1)\) atoms in dimension one. The Vandermonde construction here reduces that count to \(K+2\) while respecting the exact fixed-\(\kappa\) scale-dependent lattice.

For odd \(K=2k+1\), the continuous-centre theorem gives finiteness through \(k+2\) atoms, while this lattice construction gives divergence from \(2k+3\) atoms. **Current frontier (Critic, 12 December):** the [exact four-atom construction at K=3](fixed-lattice-K3-sharp-critic.md) attains the continuous threshold at \(k=1\) on every fixed lattice, using a distant narrow atom rather than a broad one. At \(K=5\), [A30's six-atom exact construction](fixed-lattice-K5-six-agent30.md) improves the bracket to \(5\le n_{\rm crit}\le6\) for every fixed κ. Whether five atoms suffice, and the general odd \(K\ge7\) threshold, remain open. On odd κ, [A30's parity rank](dyadic-width-parity-moments-agent30.md) requires almost all distinct widths at the continuous minimum budget. No claim is made that the \(K+2\) upper bound is sharp.
