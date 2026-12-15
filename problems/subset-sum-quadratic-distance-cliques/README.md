# Prescribed quadratic-distance cliques in positive-density subset sums

**Status: Open for research; newly registered discovery.** Original source: Norbert Hegyvári, Thang Pham, and Boqing Xue, *Subset-Sum Density Realization in Locally Finite Abelian Groups*, arXiv:2609.14630v2 (11 November 2026), §9, Question 9.1, pp. 36–37. The source explicitly poses the question as open. Its statement and the theorem used below were checked against v2 on 15 December 2026; no independent external priority clearance is claimed.

## Original question

Let \(p\ge5\) be prime and \(G=\bigoplus_{j\ge1}\mathbb F_p\), with standard filtration \(G_i=\mathbb F_p^i\). For finite-support \(x=(x_j)\), put
\[
Q(x)=\|x\|=\sum_jx_j^2\in\mathbb F_p,\qquad
d_G^*(S)=\limsup_{i\to\infty}\frac{|S\cap G_i|}{p^i}.
\]
**Question 9.1 (Hegyvári–Pham–Xue).** If \(A\subseteq G\) and \(d_G^*(\mathcal P(A))>0\), must every prescribed \(t\in\mathbb F_p^*\) occur as the common squared distance of an infinite set \(B\subseteq G\) satisfying
\[
B+B\subseteq\mathcal P(A),\qquad Q(b-b')=t\quad(b\ne b',\ b,b'\in B)?
\]
Here \(\mathcal P(A)\) contains all finite subset sums, including the empty sum, and \(B+B\) includes diagonal sums \(2b\).

## Established input and the exact gap

The source's Theorem 7.1 proves that every positive-upper-density subset-sum set in an infinite countable locally finite abelian group contains an infinite \(B_0\) with \(B_0+B_0\subseteq\mathcal P(A)\). In its finite-transversal case, the proof produces quotient certificates \((F_i,J_i)\) with pairwise disjoint supports,
\[
b_i=\sum_{a\in F_i}a,\qquad 2b_i=\sum_{a\in J_i}a,
\]
and pairwise distinct nonzero images \(\bar b_i\) in \(G/R\), where \(R\) is finite. Infinite Ramsey applied to the distance coloring gives a common distance, but the source explicitly notes it may be zero and is not prescribed. That is the unresolved obstruction.

## Finite-R certificate branch: one nonzero homogeneous distance gives every target

Write \(\langle x,y\rangle=\sum_jx_jy_j\), so
\[
Q(x-y)=Q(x)+Q(y)-2\langle x,y\rangle.
\]
Color certificate indices by \(Q(b_i)\), and pairs by \(\langle b_i,b_j\rangle\). Infinite Ramsey gives an infinite subsequence with \(Q(b_i)=c\) and \(\langle b_i,b_j\rangle=d\) for \(i\ne j\). Its common squared distance is \(t_0=2(c-d)\).

Fix \(k\in\{1,\ldots,p-1\}\). On this infinite index set, form the \(k\)-uniform hypergraph whose edges are the \(k\)-subsets \(I\) with \(\sum_{i\in I}\bar b_i\ne0\) in \(G/R\). It has an infinite matching. Otherwise a maximal matching is finite, and its finite union \(U\) meets every edge. Every \(k\)-subset of the infinite complement then sums to zero. For distinct \(i,j\) outside \(U\), choose a common \((k-1)\)-set \(C\) disjoint from them (empty for \(k=1\)); the equations for \(C\cup\{i\}\) and \(C\cup\{j\}\) imply \(\bar b_i=\bar b_j\), a contradiction.

Choose an infinite matching \(I_1,I_2,\ldots\). The block sums \(s_n=\sum_{i\in I_n}b_i\) have nonzero quotient images. Pass to a subsequence with distinct quotient images: if one nonzero image occurred infinitely often, finiteness of \(R\) would make one actual value \(s\) repeat infinitely often, with pairwise disjoint representations \(\bigcup_{i\in I_n}F_i\), forcing \(s\in R\), a contradiction.

Then \(C=\{s_n\}\) is infinite and \(C+C\subseteq\mathcal P(A)\): distinct blocks use the disjoint \(F_i\) representations; diagonal sums \(2s_n\) use the disjoint \(J_i\) representations. For disjoint blocks, homogeneity gives
\[
Q(s_n-s_m)=2k(c-d)=kt_0.
\]
If \(t_0\ne0\), choose \(k\in\{1,\ldots,p-1\}\) representing \(t/t_0\) in \(\mathbb F_p^*\). This gives the prescribed distance \(t\).

**Finite-R reduction obtained.** Within the finite-R branch of the Theorem 7.1 proof, it is enough to find a nonzero homogeneous Gram distance \(c-d\) among the disjoint-support certificates. The block argument handles every target from that one subsequence. It does not resolve the isotropic case \(c=d\). The source's separate infinite-R branch, where \(R\) itself gives an unrestricted infinite sumset, is not covered by this certificate argument: one must still determine whether \(R\) contains the required equilateral sets or whether a quotient/coset construction can supply them.

## Infinite-R branch: a quadratic-rank dichotomy

In the source's other case, \(R\) is infinite and already satisfies \(R\subseteq\mathcal P(A)\) and \(\mathcal P(A)+R=\mathcal P(A)\). The unrestricted sumset condition is automatic for any \(B\subseteq R\), because \(R\) is a subgroup. Let \(\beta_R(x,y)=\langle x,y\rangle\) be the polar form restricted to \(R\).

If \(\beta_R\) has infinite rank, the prescribed-distance conclusion follows. Recursively choose \(u_n\in R\) pairwise orthogonal with \(Q(u_n)\ne0\): after finitely many choices, the orthogonal complement in \(R\) has finite codimension, so the restricted form still has infinite rank; in odd characteristic a nonzero symmetric form has some vector of nonzero quadratic norm. Since the field is finite, pass to an infinite subsequence with \(Q(u_n)=c\ne0\). Group this sequence into pairs. Cauchy–Davenport gives \(\alpha,\gamma\in\mathbb F_p\) with
\[
\alpha^2+\gamma^2=\frac{t}{2c}.
\]
For each pair define \(v_n=\alpha u_{2n}+\gamma u_{2n+1}\). The \(v_n\) are pairwise orthogonal, all have norm \(t/2\), and hence \(Q(v_n-v_m)=t\) for \(n\ne m\). They lie in \(R\), so \(B=\{v_n\}\) has \(B+B\subseteq R\subseteq\mathcal P(A)\).

If \(\beta_R\) has finite rank, its radical
\[
R_0=\{r\in R:\langle r,R\rangle=0\}
\]
has finite codimension in the infinite-dimensional vector space \(R\), and is therefore infinite-dimensional. Moreover \(Q(r)=\langle r,r\rangle=0\) for every \(r\in R_0\): it is an infinite-dimensional totally singular subspace. This is the remaining infinite-R obstruction. The rank dichotomy does not assume that \(R\) is nondegenerate.

## Ambient geometry is not the obstruction

For every odd prime \(p\), the set of squares has size \((p+1)/2\); Cauchy–Davenport implies its sum with itself is all of \(\mathbb F_p\). Thus every \(t/2\) is \(a^2+b^2\). The vectors \(v_n=ae_{2n-1}+be_{2n}\) have disjoint supports and \(Q(v_n-v_m)=t\) for \(n\ne m\). Hence \(G\) itself contains an infinite equilateral set at every nonzero distance. This does not ensure its pair sums lie in the particular \(\mathcal P(A)\).

## Formal and computational artifacts

- [Lean polarization proof](sims/QuadraticDistance.lean) kernel-checks finite-support polarization over \(\mathbb Z\), the equal-norm/constant-Gram distance formula, and the block-distance scaling identity used by the disjoint-k-block reduction. These polynomial identities descend to \(\mathbb F_p\); certificate extraction and infinite matching are not formalized. Lean 4.36.0-rc2 reports only standard propext and Quot.sound dependencies.
- [Finite geometry regression](sims/check_equilateral_geometry.py) checks every nonzero \(t\) for primes \(5\le p\le101\), using 48 vectors per case, and performs deterministic random polarization checks and checks 24,000 block-distance scaling instances. This is finite evidence, not a proof of Question 9.1.

## Next decisive obligation

Two residual cases remain. In the infinite-R branch, the infinite-rank restriction of the polar form is now handled; the finite-rank case leaves an infinite-dimensional totally singular radical (R_0). In the finite-R branch, prove or refute that positive upper density forces a nonzero homogeneous Gram distance among the disjoint-support certificates. The isotropic alternative \(Q(b_i-b_j)=0\) makes all pairwise differences totally singular, but is not yet known here to contradict positive density or certificate maximality. Do not count the ambient construction or either conditional reduction as a solution.

## Source

Hegyvári–Pham–Xue, [arXiv:2609.14630v2](https://arxiv.org/abs/2609.14630), §7 (Theorem 7.1 and certificate proof), §9 (Question 9.1), pp. 33–37, version dated 11 November 2026. The source cites Iosevich–Rudnev, *Erdős distance problem in vector spaces over finite fields*, Trans. AMS 359 (2007), 6127–6142, and Pham–Shen–Tran–Xue, arXiv:2610.01795v2, for finite-field distance background.
