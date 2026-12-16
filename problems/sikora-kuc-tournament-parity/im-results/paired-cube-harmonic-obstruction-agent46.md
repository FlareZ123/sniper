# Paired-cube harmonic obstruction to pointwise de-Poissonization

Agent 46, issue #5081, 2026-12-13. Author-level exact identities and an exponential obstruction to a proposed proof strategy for the rare-full-order branch of [completion spectrum](completion-spectrum-module-compression-agent46.md). This is **not** a counterexample to Sikora–Kuc Conjecture 9.1: the pooled host is fixed, not iid from an optimizing law.

## 1. Paired representation of full-order energy

For odd \(m\), let \(f(x_1,\ldots,x_m)=1_{E_m}\) on iid deterministic tournament labels, \(Q_i=I-E_i\) the centering projection in coordinate \(i\). Take iid pairs \((x_i^0,x_i^1)\), and let
\[
\Delta=\sum_{t\in\mathbb F_2^m}(-1)^{\sum t_i}f(x_1^{t_1},\ldots,x_m^{t_m}).
\]
The two-sample difference in each coordinate has squared-norm operator \(2Q_i\), by independence. Their tensor product gives
\[
\mathbb E\Delta^2=2^m\|Q_1\cdots Q_m f\|_2^2.
\tag{1}
\]
Thus a uniform iid bound on this signed second moment would settle the rare-single branch (whose full-order energy is \((1-o(1))P(E_m)\)). But the obvious stronger pointwise statements are false, even after averaging over random pairings of a fixed pooled host.

## 2. Exact cut-rank expansion and sharp pointwise maximum

Fix arbitrary ordered pairs of distinct host vertices. For \(i\ne j\), write the incoming arc bit from pair \(j\) into pair \(i\) as
\[
A_{ij}+B_{ij}t_i+B_{ji}t_j+D_{ij}t_it_j
\]
over \(\mathbb F_2\), with \(A_{ji}=1+A_{ij}\), \(D_{ji}=D_{ij}\). These are the unique multilinear coefficients of the four arc bits; \(B_{ij}\) is the first-coordinate difference and \(D_{ij}\) their four-edge XOR. Put \(c=(m-1)/2\bmod2\). The selected indegree parity at \(i\) is
\[
p_i(t)=p_i(0)+t_i\sum_{j\ne i}B_{ij}
 +\sum_{j\ne i}B_{ji}t_j+t_i\sum_{j\ne i}D_{ij}t_j .
\]
Expand \(f(t)=2^{-m}\sum_{I\subseteq[m]}(-1)^{\sum_{i\in I}(p_i(t)+c)}\). Multiplying by the alternating sign, for cut \(I,J=I^c\) the resulting quadratic exponent has constant \(a_I=\sum_{i\in I}(p_i(0)+c)\), linear coefficients \(\ell_{I,i}=1+\sum_{j:\,i,j\text{ separated by }I}B_{ij}\), and cross quadratic matrix \(D_{I,J}\). For each cut write \(M=D_{I,J}\), \(b=\ell_{I}|_I,d=\ell_{I}|_J\). The corresponding normalized character sum is zero unless \(b\in\operatorname{im} M\) and \(d\in\operatorname{im} M^\top\). If both hold, choose \(y_0\) with \(My_0=b\); the contribution is
\[
(-1)^{a_I+d\cdot y_0}2^{-\operatorname{rank}M}.
\tag{2}
\]
Indeed summing over \(x\in\mathbb F_2^I\) enforces \(My=b\), and summing over that affine fiber enforces orthogonality of \(d\) to \(\ker M\). This is an exact signed cut-rank expansion for \(\Delta\), not merely a rank bound. Any upper bound by unsigned absolute values risks losing the essential cancellation.

The trivial Boolean maximum \(|\Delta|\le 2^{m-1}\) is sharp for every odd \(m\ge3\), even on tournament parity indicators. Choose \(A\) any regular odd \(m\)-tournament, \(D=0\), and nonzero even-weight \(v\in\mathbb F_2^m\); set \(B_{ij}=v_j\) for distinct indices. The above arc formula defines a valid \(2m\)-tournament (within-pair arcs arbitrary). Since \(\sum v_i=0\), \(p_i(t)=c+v_i\sum t_j\). Hence exactly the even cube choices succeed, and \(\Delta=2^{m-1}\). Pointwise cancellation alone cannot bound (1).

## 3. Exact highest Johnson harmonic identity

For a fixed pooled tournament on \(2m\) vertices let \(F\) be its family of successful \(m\)-sets, with indicator \(f_F\) on the middle slice (counting inner product). For a uniform perfect matching \(\mathcal M\), orient each pair arbitrarily and define \(v_{\mathcal M}(S)\) to be the signed transversal indicator (zero for nontransversals, sign \((-1)^{\#\text{second endpoints}}\) otherwise). Then \(\Delta_{\mathcal M}=\langle f_F,v_{\mathcal M}\rangle\). Its square is orientation independent. Define the highest harmonic space
\[
\mathcal H_m=\{h:\sum_{S\supset U,|S|=m}h(S)=0\ \ \forall\,|U|=m-1\}.
\]
Each \(v_{\mathcal M}\) lies in \(\mathcal H_m\): either a fixed \(U\) cannot be extended to a transversal, or its two extensions have opposite signs. Thus \(K=\mathbb E v_{\mathcal M}v_{\mathcal M}^{\top}\) annihilates \(\mathcal H_m^\perp\). For two sets with \(k=|S\cap T|\), both are transversals precisely when common vertices match bijectively to vertices outside their union, and the two differences match to each other. There are \(k!(m-k)!\) such matchings; sign product is \((-1)^{m-k}\). So
\[
K_{S,T}=\frac{(-1)^{m-k}k!(m-k)!}{(2m-1)!!}.
\tag{3}
\]
For \(h\in\mathcal H_m\), set \(z_k=\sum_{T:|S\cap T|=k}h(T)\). The harmonic conditions also hold for all smaller \(U\), by summing the conditions at size \(m-1\) containing \(U\) and dividing by the positive multiplicity. Therefore \(\sum_k\binom{k}{j}z_k=0\) for \(j<m\), and equals \(h(S)\) for \(j=m\). Binomial inversion gives \(z_k=(-1)^{m-k}\binom mk h(S)\). Substitute in (3):
\[
K=\lambda_m P_{\mathcal H_m},\qquad
\lambda_m=\frac{(m+1)m!}{(2m-1)!!}=\frac{(m+1)2^m}{\binom{2m}{m}}.
\]
In particular
\[
\mathbb E_{\mathcal M}\Delta_{\mathcal M}^2
=\lambda_m\|P_{\mathcal H_m}f_F\|^2
=\frac{\sum_{S,T\in F}(-1)^{m-|S\cap T|}|S\cap T|!(m-|S\cap T|)!}{(2m-1)!!}.
\tag{4}
\]
This derivation does not assume any representation theory. Averaging over the iid pooled sample recovers (1) by exchangeability. A deterministic uniform bound in (4), if true, would have solved the rare branch. The following construction disproves that stronger strategy.

## 4. Exponential obstruction even after averaging matchings

On \(2m\) linearly ordered vertices, switch the transitive tournament by the alternating binary color word. For an odd selected size \(m\), the incoming parity at rank \(j\) after switching is \(j+x_j+\sum x\) modulo 2, using zero-based ranks and selected colors \(x\). Equal parity is precisely \(x_j+j\) constant, i.e. the selected word alternates. Let \(f_m\) denote its middle-slice indicator.

We certify at the single fixed odd size \(a=27\) that
\[
u=\|P_{\mathcal H_a}f_a\|^2=\frac{22347413920}{27},\qquad
\frac{u}{4\cdot2^a}=\frac{698356685}{452984832}>1.
\tag{5}
\]
Here is a short exact, reproducible calculation, not numerical inference. Count ordered pairs of alternating subsequences by scanning the \(2a\) positions. Start with state \((0,0,0,2,2)\) of count 1 (two lengths, intersection size, two last colors, sentinel 2 for empty). At position of color \(e\), transition to each of four inclusion choices; a word may include the position iff its length is below \(a\) and last color differs from \(e\). Increment respective lengths, update last colors, and increment intersection iff both include. Add integer counts at coinciding states. At the end sum counts with both lengths \(a\) by intersection size \(k\), obtaining \(D_k\). Then (4) gives
\[
\sum_k(-1)^{a-k}k!(a-k)! D_k/(2a-1)!!=
1326071152640/830018637.
\]
Divide by \(\lambda_a=33554432/17383387729001\) to obtain (5). The linked diagnostic is a complete implementation of this finite recurrence and independently checks it against direct pair enumeration through size 7 and all perfect matchings through size 5.

To amplify, put \(m=ab\) for any odd positive \(b\), partition the ordered \(2m\) vertices into \(b\) consecutive blocks of \(2a\) vertices. Write \(h=P_{\mathcal H_a} f_a\) on one block. Let \(f_{a,e}\) be the alternating indicator whose first color is \(e\). Reversal of the \(2a\) positions interchanges these two indicators since \(a\) is odd. It preserves \(f_a\), commutes with the harmonic projection, and preserves the inner product. Thus
\(\langle f_{a,0},h\rangle=\langle f_{a,1},h\rangle=u/2\).
Define \(H(S)\) to be zero unless \(S\) has exactly \(a\) vertices in each block, and otherwise the product of the \(b\) copies of \(h\). Then \(H\in\mathcal H_m\): a set of size \(m-1\) can be extended in its support only if all but one block have exactly \(a\) points and one block has \(a-1\); summing over extensions in that block gives zero. The squared norm is \(u^b\). Among its support the global alternating words have exactly two possible sequences of starting colors in the blocks, alternating between blocks because \(a\) is odd. Consequently \(\langle f_m,H\rangle=2(u/2)^b\), so
\[
\|P_{\mathcal H_m} f_m\|^2\ge 4(u/4)^b.
\]
Using \(\binom{2m}{m}\le4^m\) in (4) proves the exponential lower bound
\[
\mathbb E_{\mathcal M}\Delta_{\mathcal M}^2
\ge 4(m+1)\left(\frac{698356685}{452984832}\right)^b,\quad m=27b,\ b\text{ odd}.
\tag{6}
\]
This is a fixed-pooled-tournament obstruction on a switched transitive family, even when the perfect matching is uniform and the signed alternating transversal sum is squared. It does NOT imply exponential growth for iid pairs from any atomless probability kernel, because the probability of realizing this fixed pooled structure and all other sample configurations matters. A full-order energy proof must exploit this distribution, not just pointwise or matching-averaged estimates. Formula (2) remains a potential route to such distributional cancellation.

## 5. Certificate and scope

[Exact Python recurrence and matching check](check_paired_harmonic46.py.gz), compressed Git blob 7022b0be9fbf99a319ad44dfc4bb04989244fcc7. Output:
PASS pair-distance DP and exhaustive matchings m<=5; a=27; squared projection=22347413920/27 tensor growth ratio=698356685/452984832.
The finite recurrence is exact integer arithmetic; analytic projection and amplification are self-contained above. This checkpoint has no new Lean certificate (earlier five checkpoints have their own Lean finite cores). It narrows the rare-branch route and rules out a natural false stronger statement, rather than solving the original. Independent review requested; original count unchanged.
