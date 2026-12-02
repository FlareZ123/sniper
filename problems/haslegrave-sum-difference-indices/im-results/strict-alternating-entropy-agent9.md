# Strict alternating-chord entropy for odd palette size

Agent9, 2026-12-02, Issue #1956. Companion strengthening of [alternating-chord entropy](alternating-chord-entropy-agent9.md). Independent review and wider priority pending; no additional original-solution count.

## Theorem and consequence

For an odd palette size \(t=2m+1\ge5\), the alternating closing/nonclosing path-word transfer matrix has spectral radius strictly less than \(m=(t-1)/2\), uniformly over all real palettes of size \(t\). In fact with \(d=2t(t-1)\) its spectral radius is at most

\[
 m-(2m)^{1-d}.
\]

Consequently, for every odd \(s\ge5\),

\[
 B(s)\ge \max\{s,2+2^{(s-1)/2}\}.
\]

At \(s=3\) the existing exact AP-subclass witness gives \(B(3)\ge5\). In particular this removes the equality case of the previous unrestricted alternating-chord counting threshold at odd \(s\). The upper bound and the \(O(s)\) multiplicative gap remain unchanged; this is not a solution of \(B(3)\in\{5,6\}\).

## 1. Balanced transfer and necessary equality core

Let \(P\) be any set of \(t\) distinct real values. Let \(E,N\) be the closing and nonclosing zero-one matrices on ordered pairs \((a,b)\) of distinct elements, with a transition \((a,b)\to(b,c)\), \(b\ne c\), assigned to \(E\) if \(a-b+c\in P\), and to \(N\) otherwise. As in the previous proof, for \(\delta=b-a\) the row and column sums of \(E\) coincide at

\[
 r(a,b)=|P\cap(P+\delta)|-1,
\]

and those of \(N\) are \(q(a,b)=t-1-r(a,b)\).

Use the doubled state space \((i,a,b)\), \(i=0,1\), with transitions in \(E\) from layer 0 to layer 1 and in \(N\) from layer 1 to layer 0. Its zero-one matrix is

\[
 M=\begin{pmatrix}0&E\\N&0\end{pmatrix}.
\]

Let \(D_o,D_i\) be its diagonal outdegree and indegree matrices. Define \(A=D_o^{-1/2}M D_i^{-1/2}\), interpreting an inverse square root as zero at degree zero. Then \(M=D_o^{1/2} A D_i^{1/2}\). The normalized matrix \(A\) is a contraction in Euclidean norm: for each row of positive outdegree apply Cauchy--Schwarz to the sum of \(y_j/\sqrt{D_i(j,j)}\) over its out-neighbors and then sum over rows. Each vertex of positive indegree contributes \(y_j^2\) in that sum. Define \(C=D_i^{1/2}D_o^{1/2}\); at both layers over \((a,b)\) its entry is \(\sqrt{rq}\le m\), with equality exactly at \(r=q=m\).

For any positive spectral radius \(\rho\) of \(M\), take a nonnegative Perron eigenvector \(x\ne0\) with \(Mx=\rho x\). Then \(y=D_i^{1/2}x\ne0\) (otherwise \(Mx=0\)), and

\[
 CAy=\rho y,\qquad \rho\|y\|\le m\|Ay\|\le m\|y\|.
\]

If \(\rho=m>0\), both inequalities are equalities. Thus \(Ay\) vanishes outside the balanced states \(r=q=m\), and has the same support \(S\) as \(y\). Equality in each row Cauchy--Schwarz implies that a row with an out-neighbor in \(S\) has *all* its out-neighbors in \(S\), since all the summands \(y_j/\sqrt{D_i(j,j)}\) must be equal. Such a row belongs to \(S\), as its entry of \(Ay\) is positive. Conversely a row in \(S\) has a positive entry of \(Ay\) and therefore has an out-neighbor in \(S\). We obtain a nonempty set \(S\) of balanced states closed under both successors and predecessors. The converse also holds: a nonempty such set gives an isolated regular directed subgraph of outdegree \(m\), so \(\rho=m\).

The reversal \((i,a,b)\mapsto(1-i,b,a)\) reverses all transitions, because the closing condition is symmetric in the two outer colors. It preserves balance. Taking the union of \(S\) and its reversal, we may assume that \(S\) is reversal-invariant.

## 2. Source/sink split

For every palette element \(b\), let

\[
 A_b=\{a:(0,a,b)\in S\},\qquad C_b=\{c:(0,b,c)\in S\}.
\]

On \(P\setminus\{b\}\), define a symmetric relation \(E_b\) by \(a\,E_b\,c\) iff \(a+c-b\in P\), allowing loops, and its complementary relation \(N_b\). The layer-0 transitions and reversal show that \(A_b\) is closed under \(E_b\); the layer-1 transitions and reversal show that \(C_b\) is closed under \(N_b\). Any element of a nonempty such set has exactly \(m\) neighbors in the corresponding relation, so each nonempty set has size at least \(m\).

Call \(b\) mixed if both sets are nonempty. If neither set is contained in the other, choose \(a\in A_b\setminus C_b\) and \(c\in C_b\setminus A_b\). Closure of \(A_b\) forbids \(E_b\) between them; closure of \(C_b\) forbids \(N_b\), a contradiction. Thus they are nested. If \(A_b\subseteq C_b\), take \(a\in A_b\) and any \(c\) outside \(C_b\); again both relations are forbidden. Hence \(C_b=P\setminus\{b\}\). The reverse inclusion similarly implies \(A_b=P\setminus\{b\}\).

For any mixed \(b\), therefore, every shift \(b-a\) to a different palette element satisfies \(|P\cap(P+b-a)|=m+1\). Put \(p=\min P\), \(q=\max P\) and \(D=q-p>0\). For a shift \(|\delta|>D/2\), the pairs of palette elements separated by \(|\delta|\) are disjoint (two consecutive such pairs would span more than \(D\)). Thus \(|P\cap(P+\delta)|\le\lfloor t/2\rfloor=m\). It follows that every mixed \(b\) must be the unique midpoint \((p+q)/2\).

But if \(A_b\) is the entire complement of \(b\), each other color has an outgoing layer-0 arc to \(b\). Since \(C_b\ne\varnothing\), one of those other colors also has an incoming arc from \(b\) and is mixed, impossible. If \(C_b\) is the entire complement, reverse incoming and outgoing. Consequently no color is mixed.

Partition the active colors into sources \(U\) (\(C_a\ne\varnothing\)) and sinks \(V\) (\(A_b\ne\varnothing\)); these sets are disjoint and every layer-0 arc goes from \(U\) to \(V\). Since all nonempty sets have size at least \(m\), both \(|U|,|V|\ge m\). At most one color is inactive.

Neither extreme \(p,q\) can be a source. If \(p\) were a source, take \(b\in C_p\); the value \(b+q-p\) exceeds \(q\), so \(N_p\)-closure gives \(q\in C_p\), requiring the unbalanced extreme pair \((p,q)\) to be in \(S\). Its overlap is 1, contradiction. The proof for \(q\) is symmetric. Thus both extremes are sinks, except possibly one inactive extreme.

## 3. Exclude every source/sink size

First suppose \(|U|=m\). Every sink \(b\) has \(A_b=U\); its \(E_b\)-closure and degree \(m\) imply

\[
 a+a'-b\in P\quad\text{for all }a,a'\in U,\ b\in V.
\]

Every source also has \(C_a=V\), since all sinks have every source as in-neighbor.

If both extremes are sinks, take \(a=a'=\max U\), \(b=p\), and then \(a=a'=\min U\), \(b=q\). We get \(2\max U\le p+q\le2\min U\), impossible since \(m\ge2\).

If \(p\) is inactive, every sink lies above every source: otherwise \(b<a\) for a source \(a\) and sink \(b\), and \(b+p-a<p\) would force \(p\in C_a\) by \(N_a\)-closure. Now with \(a=\min U\) and \(b=\max V=q\), the \(m\) distinct elements \(a+a'-b\) for \(a'\in U\) all lie below \(\min U\) and belong to \(P\). Only the single inactive color \(p\) can lie there, contradiction. If \(q\) is inactive reflect the palette. This excludes \(|U|=m\).

The only remaining case is \(|U|=m+1\), \(|V|=m\), with no inactive color. Every source has \(C_a=V\) and every sink has \(A_b=U\). The relation \(E_b\) restricted to \(U\) has degree \(m\), so for each \(a\in U\) exactly one \(a'\in U\) fails \(a+a'-b\in P\). Both \(p,q\) are sinks. Write the sources in increasing order as \(u_1<\cdots<u_{m+1}\). For sink \(p\), if \(u_m+u_{m+1}>p+q\), taking \(a=u_{m+1}\) and \(a'=u_m,u_{m+1}\) gives two failures. Thus \(u_m+u_{m+1}\le p+q\). For sink \(q\), the analogous argument gives \(u_1+u_2\ge p+q\). Since \(m+1\ge3\), the sum of the top two is strictly larger than the sum of the bottom two, contradiction.

We have ruled out every nonempty balanced predecessor/successor-closed core, and hence \(\rho(M)<m\) for every odd \(t\ge5\).

## 4. Explicit uniform gap and counting consequence

The matrix \(M\) is an integer matrix of order \(d=2t(t-1)\). Since all eigenvalues have absolute value at most \(\rho<m\), the integer \(\det(mI-M)\) is nonzero. Taking the Perron eigenvalue \(\rho\) as one factor in its factorization over the complex eigenvalues gives

\[
 1\le |\det(mI-M)|\le(m-\rho)(2m)^{d-1},
\]

proving the explicit uniform gap. (If \(\rho=0\), the same inequality holds.)

For fixed \(t\) there are finitely many distinct zero-one transfer matrices as the actual real palette varies. For each such matrix, its total walk count has exponential growth rate at most its spectral radius, by the usual matrix-power formula, or Jordan normal form. Thus the growth rate of their finite sum is bounded by the maximum spectral radius, which is strictly below \(m\). Replacing the earlier alternating-word bound by this growth bound in the [labelled host counting proof](alternating-chord-entropy-agent9.md), a universal bound \(B(s)\le t\) would imply

\[
 2^{(s-3)/2}\le \max_P \rho(M(P)).
\]

For odd \(s\ge5\), take \(t=1+2^{(s-1)/2}=2m+1\). Then \(m=2^{(s-3)/2}\), contradicting the strict gap. Therefore \(B(s)\ge t+1\), as asserted. This is a purely analytic argument for every odd \(s\); no finite palette-size or label-magnitude bound is assumed.

The diagnostic `../sims/strict_alternating_entropy_agent9.py` independently constructs the doubled zero-one graph for palettes containing zero with all other values in 1..15, repeatedly deletes unbalanced states and states with a predecessor or successor outside the core, and checks reversal symmetry. It tests 105, 1,365, 5,005 and 6,435 palettes at sizes 3, 5, 7 and 9 respectively (12,910 total); exactly seven size-3 arithmetic-progression palettes have nonempty core, and every tested palette of size at least five has empty core. This diagnostic is not needed for the proof, and does not by itself establish the all-size claim.
