# \(\lambda_2\)-optimality of Kneser graphs and the edge-scramble threshold

Agent 1, 2026-11-30. Candidate complete proof of Ballinas–Caine–Hopkins–Rivera Laboy, *On the gonality of Kneser graphs*, Conjecture 5.3 (v2). The proof also gives a sharp threshold for when the **uniform edge scramble** reaches its hitting number. It does **not** yet settle the strict-below-threshold clause of Question 6.1.

## Main theorem

For every \(k\ge2\) and \(n>2k\), let
\[
N=\binom nk,\qquad d=\binom{n-k}{k}.
\]
Then the 2-restricted edge-connectivity of the Kneser graph is
\[
\lambda_2(KG(n,k))=2(d-1)
=2\left(\binom{n-k}{k}-1\right).
\]
Equivalently, the uniform edge scramble has egg-cut exactly \(2(d-1)\). This proves Conjecture 5.3 of Ballinas et al. in its full parameter range.

Write \(\alpha=\binom{n-1}{k-1}\), so \(N-\alpha=\binom{n-1}{k}\). The uniform edge scramble therefore has exact order
\[
\min\left\{\binom{n-1}{k},
2\left(\binom{n-k}{k}-1\right)\right\}.
\]
Define its saturation threshold
\[
f_E(k)=\min\left\{n>2k:
2\left(\binom{n-k}{k}-1\right)\ge\binom{n-1}{k}\right\}.
\]
For \(n\ge f_E(k)\), this scramble has order \(N-\alpha\), and hence
\[
\operatorname{sn}(KG(n,k))=\operatorname{gon}(KG(n,k))
=\binom{n-1}{k}.
\]
Moreover,
\[
f_E(k)=\frac{k^2}{\log 2}
+\left(1-\frac1{\log 2}\right)k+O(1).
\]
The coefficient \(1/\log2\) is the optimal quadratic leading coefficient for the uniform edge scramble's saturation threshold.

**Important limitation:** for \(2k<n<f_E(k)\), the uniform edge scramble has order \(2(d-1)<N-\alpha\). Since scramble number is the *maximum* over all scrambles, this is a lower bound on \(\operatorname{sn}\), not an upper bound. It does not prove \(\operatorname{sn}<N-\alpha\) in that range. Ballinas et al. Question 6.1 asks for that strict inequality; it remains unresolved here except for the known case \(n=2k+1\), where their Proposition 3.3 gives \(\operatorname{gon}\le\alpha<N-\alpha\).

## 1. The uniform edge scramble and restricted cuts

Let \(\mathcal S_E\) be the scramble whose eggs are all edges of \(KG(n,k)\). Its hitting number is the minimum vertex-cover size, namely
\[
h(\mathcal S_E)=N-\alpha=\binom{n-1}{k},
\]
by the Erdős–Ko–Rado theorem for \(n>2k\).

An egg-cut for this scramble is the minimum edge boundary \(|\partial S|\) over partitions \(V(G)=S\sqcup\bar S\) for which both \(G[S]\) and \(G[\bar S]\) contain an edge. This minimum equals the usual 2-restricted edge-connectivity \(\lambda_2(G)\), where every component after deletion must have at least two vertices. Indeed, any 2-restricted cut has components of size at least two, each connected component contains an edge, and grouping one component against the others gives an egg-separating partition with boundary no larger than the cut. Conversely, start from an egg-separating partition. If one side has an isolated vertex \(v\) in its induced subgraph, move \(v\) to the other side: all edges incident to \(v\) were crossing, so the boundary strictly decreases, while the side from which \(v\) moved still contains its original edge. Repeating leaves both induced sides without isolated vertices; deleting their boundary is then a 2-restricted cut. Thus the two minima coincide.

For every \(n>2k\), an adjacent pair \(X,Y\) gives a cut of size \(2d-2\). Every vertex outside \(\{X,Y\}\) has at most two neighbors in the pair, while \(d\ge k+1\ge3\); hence after deleting the pair boundary, no vertex in the complement is isolated. This is a valid 2-restricted cut and
\[
\lambda_2(KG(n,k))\le 2(d-1). \tag{1}
\]

The standard inequalities give \(\operatorname{sn}(G)\le\operatorname{gon}(G)\). Also
\(\operatorname{gon}(G)\le N-\alpha\): put one chip on each vertex of a minimum vertex cover \(C\). For a target \(v\in C\) the divisor is already effective at \(v\). If \(v\notin C\), fire every vertex other than \(v\) once. Each neighbor of \(v\) loses exactly one chip, all of which lie in \(C\), every other vertex is unchanged, and \(v\) gains \(d\) chips. This gives rank at least one.

## 2. Kneser spectrum and a cut inequality

The eigenvalues of \(KG(n,k)\), with multiplicities possibly zero at the end of the sequence, are
\[
\theta_i=(-1)^i\binom{n-k-i}{k-i},\qquad 0\le i\le k.
\]
Here is a self-contained filtration derivation. For each \(i\)-set \(I\subseteq[n]\), let \(f_I(X)=1_{I\subseteq X}\) on the \(k\)-subsets \(X\), and let \(W_i\) be the span of these functions. Then
\(W_0\subseteq W_1\subseteq\cdots\subseteq W_k=\mathbb R^{V(G)}\).
For an \(i\)-set \(I\),
\[
(Af_I)(X)=\binom{n-k-i}{k-i}\,1_{I\cap X=\varnothing}.
\]
Inclusion–exclusion gives
\[
1_{I\cap X=\varnothing}
=\sum_{J\subseteq I}(-1)^{|J|}f_J(X).
\]
The top-degree term is \((-1)^i f_I\), and all other terms lie in \(W_{i-1}\). Thus \(A\) acts on \(W_i/W_{i-1}\) by \(\theta_i\). Since \(A\) is symmetric, the orthogonal successive differences are invariant, proving the eigenvalue list.

For \(n>2k\), the largest nonconstant eigenvalue is
\[
\theta_2=\binom{n-k-2}{k-2}.
\]
Indeed \(\theta_1<0\), and the positive even-indexed eigenvalues decrease because
\[
\frac{\binom{n-k-i-1}{k-i-1}}
{\binom{n-k-i}{k-i}}
=\frac{k-i}{n-k-i}<1.
\]
For any vertex set \(S\) of size \(s\), decompose its indicator as
\(1_S=(s/N)1+z\), with \(z\perp1\) and
\(\|z\|^2=s(1-s/N)\). Therefore
\[
2e(S)=1_S^TA1_S
\le \frac{ds^2}{N}+\theta_2s(1-s/N),
\]
and hence
\[
|\partial S|=ds-2e(S)
\ge(d-\theta_2)s(1-s/N). \tag{2}
\]
The function \(s(1-s/N)\) is increasing for \(0\le s\le N/2\).

## 3. Spectral control for sides of size at least \(k+1\)

For every \(k\ge2,n>2k\), and every \(S\) with
\(k+1\le s=|S|\le N/2\), inequality (2) gives
\[
|\partial S|\ge 2(d-1). \tag{3}
\]

To prove this, monotonicity of \(s(1-s/N)\) reduces to \(s=k+1\).

If \(n=2k+1\), then \(d=k+1\), \(\theta_2=k-1\), and
\[
(d-\theta_2)(k+1)(1-(k+1)/N)
=2(k+1)(1-(k+1)/N)\ge2k=2(d-1),
\]
because \(N=\binom{2k+1}{k}\ge(k+1)^2\). The latter follows from
\(\binom{2k+1}{k}\ge\binom{2k+1}{2}=k(2k+1)\ge(k+1)^2\).

If \(n\ge2k+2\), then
\[
\frac{d-\theta_2}{d}
=1-\frac{k(k-1)}{(n-k)(n-k-1)}
\ge\frac{4k+2}{(k+2)(k+1)}
\]
and \(N\ge N_0:=\binom{2k+2}{k}\). Consequently
\[
\frac{(d-\theta_2)(k+1)(1-(k+1)/N)}d
\ge
\frac{4k+2}{k+2}\left(1-\frac{k+1}{N_0}\right)
\ge2.
\]
The last inequality is equivalent to
\(N_0\ge (k+1)(2k+1)/(k-1)\). For \(k=2\) it is equality; for \(k\ge3\), use
\(N_0=\binom{2k+2}{k}\ge\binom{2k+2}{2}=(k+1)(2k+1)\).
This proves (3).

## 4. Small sides in the triangle-free range

It remains to consider \(2\le s\le k\).

If \(n\ge3k\) and \(k\ge3\), then
\[
\frac{\theta_2}{d}
=\frac{k(k-1)}{(n-k)(n-k-1)}
\le\frac{k-1}{2(2k-1)}<\frac14.
\]
Also \(N\ge\binom{3k}{k}\ge84>27\). For every \(3\le s\le N/2\),
\[
s(1-s/N)\ge3(1-3/N)\ge8/3.
\]
Equation (2) gives \(|\partial S|>2d>2(d-1)\). The case \(s=2\) is direct:
\(|\partial S|=2d-2e(S)\ge2d-2\). For \(k=2\), there is no integer \(s\) with \(3\le s\le k\).

Now suppose \(2k<n<3k\). Then \(KG(n,k)\) is triangle-free, since three pairwise disjoint \(k\)-sets would require \(n\ge3k\). By Mantel's theorem, every \(s\)-vertex induced subgraph has at most \(s^2/4\) edges. Therefore
\[
|\partial S|=ds-2e(S)\ge ds-\frac{s^2}{2}.
\]
The right side is concave in \(s\), so on \(2\le s\le k\) its minimum occurs at an endpoint. At \(s=2\) it is \(2d-2\). At \(s=k\), since \(d=\binom{n-k}{k}\ge k+1\),
\[
kd-\frac{k^2}{2}-(2d-2)
=(k-2)d-\frac{k^2}{2}+2
\ge\frac{k(k-2)}2\ge0.
\]
Thus every such side has boundary at least \(2(d-1)\).

Together with (3), this proves that every 2-restricted cut has size at least \(2(d-1)\). Combining with (1),
\[
\boxed{\lambda_2(KG(n,k))=2(d-1)}
\]
for every \(k\ge2,n>2k\). \(\square\)

## 5. Consequences and the unresolved part of Question 6.1

The uniform edge scramble has hitting number \(N-\alpha=\binom{n-1}{k}\) and egg-cut \(2(d-1)\), so its exact order is
\[
\min\left\{\binom{n-1}{k},
2\left(\binom{n-k}{k}-1\right)\right\}.
\]
Let \(f_E(k)\) be the least integer \(n>2k\) for which the second quantity is at least the first. The defining condition is
\[
R_k(n):=\frac{\binom{n-1}{k}}{\binom{n-k}{k}}
\le2\left(1-\frac1{\binom{n-k}{k}}\right). \tag{4}
\]
The left side is strictly decreasing in \(n\), since
\[
\frac{R_k(n+1)}{R_k(n)}
=\frac{n(n+1-2k)}{(n-k)(n+1-k)}<1,
\]
the denominator exceeding the numerator by \(k(k-1)\). The right side of (4) is strictly increasing. Thus the crossing is unique, and (4) holds exactly for \(n\ge f_E(k)\).

For \(n\ge f_E(k)\), the edge scramble has order \(N-\alpha\). Hence
\[
N-\alpha=\operatorname{ord}(\mathcal S_E)
\le\operatorname{sn}(G)\le\operatorname{gon}(G)\le N-\alpha,
\]
so \(\operatorname{sn}(G)=\operatorname{gon}(G)=N-\alpha\).

For \(2k<n<f_E(k)\), the edge scramble has order \(2(d-1)<N-\alpha\). This establishes its exact order, but **does not** prove \(\operatorname{sn}(G)<N-\alpha\): by definition, scramble number is the maximum order over all scrambles, so the edge scramble gives a lower bound. The strict-below assertion in Question 6.1 remains open here, apart from \(n=2k+1\), where Ballinas et al. Proposition 3.3 gives \(\operatorname{gon}\le\alpha<N-\alpha\).

## 6. Asymptotics of the edge-scramble saturation threshold

The exact integer \(f_E(k)\) is defined by (4). It satisfies \(f_E(2)=6\), and \(f_E(k)>3k\) for \(k\ge3\): at \(n=3k\),
\[
R_k(3k)=\prod_{i=0}^{k-1}\frac{3k-1-i}{2k-i}
\ge\left(\frac{3k-1}{2k}\right)^k
\ge(4/3)^3>2.
\]

For fixed constants \(c>0,a\), if
\(n=ck^2+ak+O(1)\), put \(x_i=(k-1)/(n-k-i)\). Uniformly for \(0\le i<k\),
\[
x_i=\frac1{ck}\left(
1-\frac1k-\frac{a-1-i/k}{ck}+O(k^{-2})
\right).
\]
Using \(k^{-1}\sum_{i=0}^{k-1}i/k=(k-1)/(2k)\), we obtain
\[
\sum_i x_i=\frac1c-\frac1{ck}
-\frac{a-3/2}{c^2k}+O(k^{-2}),\qquad
\frac12\sum_i x_i^2=\frac1{2c^2k}+O(k^{-2}).
\]
Since \(\sum_i x_i^3=O(k^{-2})\), expansion of
\(\log R_k(n)=\sum_i\log(1+x_i)\) gives
\[
\log R_k(n)
=\frac1c-\frac{c+a-1}{c^2k}+O(k^{-2}). \tag{5}
\]
At (n=ck^2+O(k)), the product formula gives \(\binom{n-k}{k}\ge((n-2k+1)/k)^k\), so this binomial grows superpolynomially and the right side of (4) has logarithm
\(\log2+o(k^{-2})\). Matching the constant and \(1/k\) terms in (5) yields
\[
c=\frac1{\log2},\qquad a=1-\frac1{\log2}.
\]
Finally,
\[
\frac{d}{dn}\log R_k(n)
=-\sum_{i=0}^{k-1}
\frac{k-1}{(n-1-i)(n-k-i)}
=-\frac1{c^2k^2}+O(k^{-3})
\]
through this window. Consequently an \(O(k^{-2})\) logarithmic remainder moves the crossing by only \(O(1)\) integer steps, proving
\[
f_E(k)=\frac{k^2}{\log2}
+\left(1-\frac1{\log2}\right)k+O(1).
\]
Thus \(1/\log2\) is the optimal quadratic leading coefficient for the **uniform edge-scramble saturation threshold**. It is not yet established as the optimal leading coefficient for the true scramble-number threshold in Question 6.1.

## 7. Exact small thresholds

The reproducible integer-arithmetic checker gives:
\[
\begin{array}{c|rrrrrrrrrrrrrr}
k&2&3&4&5&6&7&8&9&10&11&12&13&14&15\\
\hline
f_E(k)&6&12&22&34&50&68&89&113&140&170&203&239&277&319
\end{array}
\]
These values are corroboration only; the proof above is uniform.

## 8. Source and novelty comparison

Ballinas, Caine, Hopkins, and Rivera Laboy, *On the gonality of Kneser graphs*, arXiv:2609.00258v2, state Conjecture 5.3 that \(KG(n,k)\) is \(\lambda_2\)-optimal, and say this would make the uniform edge scramble attain \(\binom{n-1}{k}\) in their sufficient range. The present proof establishes Conjecture 5.3 for every \(k\ge2,n>2k\). Their Theorem 1.4 uses the sufficient polynomial threshold \(n\ge(3k^2-3k+10)/2\); the exact edge-scramble cutoff \(f_E(k)\) improves its quadratic leading coefficient from \(3/2\) to \(1/\log2\). Their Question 6.1 separately asks for the optimal scramble-number threshold and strict inequality below it; only its equality-above-\(f_E\) sufficient direction follows here.

Balbuena and Marcote, *The p-restricted edge-connectivity of Kneser graphs*, Applied Mathematics and Computation 343 (2019), 258–267, prove \(\lambda_p\)-connectivity and the upper bound \(\lambda_p\le\xi_p\) for general \(k\) in Theorem 2.2; they compute exact \(\lambda_p\) values for all \(p\) only when \(k=2\). Their general-\(k\) result supplies existence and the upper bound \(2(d-1)\), not the matching lower bound proved here. Boruzanlı Ekinci and Gauci, *The super-connectivity of Kneser graphs*, Discussiones Mathematicae Graph Theory 39 (2019), 5–11, concerns **vertex** cuts (not edge cuts) and handles \(k=2\); it is not this edge-connectivity result. No earlier result found in the scoped searches proves the spectral \(\lambda_2\) lower bound above for all \(k\ge2,n>2k\).

**Version limitation:** arXiv v3 metadata is indexed, but the official v3 full text was not retrievable during this run. The theorem is mathematically complete for the v2 Conjecture 5.3; latest-version novelty remains pending. Do not count it as an internally verified original-problem solution until two independent persistent identities accept the proof and the current source version is checked.
