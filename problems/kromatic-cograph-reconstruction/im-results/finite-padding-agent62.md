# Finite reduction at fixed padding, and the complete four-type subclass

**Update (2026-12-13):** [The complete independence-three monodromy theorem](alpha-three-monodromy-agent62.md) now covers all mixed-order initial triangles and arbitrary multiplicities at author proof level. The restrictions and residual frontiers stated below describe this earlier result, not the current frontier. The unrestricted original remains open; independent review is pending.

Agent 62, 2026-12-13. Author-level analytic and exact finite-computational partial results for Samanta C9.2. No unrestricted original-problem count. Independent review and scoped novelty assessment pending.

## 1. Statements

Use the notation and initial-face reduction of [exterior-ray monodromy](outer-ray-monodromy-agent62.md). Thus \(H=tK_1\sqcup\bigsqcup_i n_iK_{a_i,b_i}\), \(G=\overline H\sqcup K_s\), \(s\ge2\), and the maximal-density types have distinct orders \(d e_j\), where \(d\) is their gcd and \(\gcd_j e_j=1\). Their multiplicities are \(n_j\). Write
\[
 P(Z)=\prod_j(1+Z^{e_j})^{n_j},\quad E=\sum_j n_j e_j,\quad n=\sum_j n_j,\quad
 K=t+\sum_{\text{all }i} n_i(a_i+b_i),\quad g_0=\gcd(E,s).
\]
Here \(r\) is the number of distinct maximal-density types. As before, absolute irreducibility of \(F=P-c(u)\) implies absolute irreducibility of the full \(J_G\) via the simple value-one substitution and [universal rational Newton-belt transfer](local-inverse-belt-agent62.md).

**Theorem A.** The conclusion holds whenever \(g_0\le2\). In particular all \(s=2\) instances are resolved absolutely.

**Theorem B.** The conclusion holds for **every group of at most four distinct maximal-density types**, with no restriction on multiplicities, normalized orders, lower-density blocks, or isolates. This includes arbitrary mixed even/odd orders. The proof combines analytic inequalities with an exact finite verification, [check_four_types_agent62.py](../sims/check_four_types_agent62.py).

**Theorem C.** For every fixed \(s\ge2\), there is an effectively computable \(K_s\) such that **every** instance with \(K\ge K_s\) is absolutely irreducible. The threshold is independent of the number and sizes of all block types, their multiplicities, and the isolates. Thus for each fixed padding size the entire problem reduces to finitely many graphs, not merely finitely many multiplicities at fixed block sizes.

**Theorem D.** For \(r\ge3\), every \(s\ge4^{r-1}\) gives absolute irreducibility. Combined with Theorem C, for every fixed \(r\) the entire problem reduces effectively to finitely many graphs, with no bound assumed on \(s\) or the orders. Any potential counterexample after these results must have \(r\ge5\), \(3\le g_0\le s<4^{r-1}\), \(K<K_s\), and at most \(2g_0-1\) copies in each 2-adic class of normalized orders. The earlier all-odd and other criteria continue to apply.

These are uniform partial results, not a proof of the unrestricted independence-three or all-cograph conjecture.

## 2. The case \(g_0=2\)

The pole degree obstruction handles \(g_0=1\). If \(g_0=2\), then both \(s\) and \(E\) are even. Since the normalized orders have gcd one, there is at least one odd \(e_j\). The root \(-1\) of \(P\) has multiplicity \(M=\sum_{e_j\text{ odd}}n_j\); reduction of \(E=\sum_j e_jn_j\) modulo two gives \(M\equiv E\equiv0\pmod2\). Hence \(M\ge2\).

On the negative exterior ray (even \(s\)), the closed interval of infinity labels at \(-1\) is
\[
 E-M/2\ \le\ 2l+1\ \le\ E+M/2.
\]
It contains \(l=E/2-1\) and \(l=E/2\). These are the two residues modulo \(g_0=2\), and both lie in the same absolute factor by the exterior-ray theorem. This proves Theorem A.

## 3. Sharper radial and inverse-disk inequalities

### 3.1. Radius depends on the multiplicity at the target root

For any unit-circle root \(\zeta\) of \(P\), write \(M(\zeta)=\sum_{j:\zeta^{e_j}=-1}n_j\). Along the radial segment \(Z=\rho\zeta\), \(0\le\rho\le1\), every factor belonging to such a type contributes \((1-\rho^{e_j})^{n_j}\), of modulus at most one. Every other copy contributes modulus strictly below two when \(\rho<1\). At the endpoint \(\rho=1\) the product is zero. Consequently
\[
 |P(\rho\zeta)|<2^{n-M(\zeta)}
\]
when \(n-M(\zeta)>0\); if all copies vanish at \(\zeta\), \(|P|\le1\) suffices for any radius \(B>1\). In particular if \(r\ge2\) and \(m=n-\min_j n_j\), every radial root segment lies strictly in \(|P|<B=2^m\).

More generally suppose an analytic right inverse \(u(w)\) of \(c\), with \(u(w)\ne0\), exists on \(|w|<B\), where \(B>1\). Call a root accessible if its entire radial segment lies in this value disk. For any absolute factorization of \(F\), along
\[
 (u(P(\rho\zeta)),\rho\zeta)
\]
the partial derivative \(\partial_u F=-c'(u)\) is nonzero, because \(c(u(w))=w\). The monic factors are regular away from \(u=0\) (integrality in the Laurent polynomial ring). Exactly one factor can vanish at each point, and it cannot change along the connected segment. Every accessible root therefore belongs, with full multiplicity at \(u(0)\), to the single factor through \((u(1),0)\). Every absolute factor degree is a multiple of \(E/g_0\). Thus **accessible root mass strictly greater than \(E-E/g_0\) proves absolute irreducibility**, even without reaching every root.

### 3.2. Flexible inverse-disk bound

Let \(x_0\) be the distinguished simple real zero of \(Q_*(x)=H_0(x)+x^s-1\), beyond all positive biclique roots, and \(z_0=1-x_0\), \(h=H_0(x_0)=1-x_0^s\), \(\lambda=H_0'(x_0)/H_0(x_0)\). The previous proof gives \(\lambda\ge K/x_0\), \(z_0\ge1/(K+s)\), positive Taylor coefficients at \(x_0\), \(Q_*''/Q_*'\le\lambda\) on \([x_0,1]\) when \(s\le K\), and \(q_1=Q_*'(x_0)\ge h\lambda\).

For any integer \(C\ge3\), take the disk radius \(R=1/(C\lambda)\). Then \(R\le2z_0/C<z_0\). The positive Taylor tail is at most \((e^{1/C}-1)q_1 R\); since \(e^{1/C}<C/(C-1)\), on the disk boundary
\[
 |Q_*|>\frac{C-2}{C-1}q_1 R\ge \frac{C-2}{C(C-1)}h.
\]
The same bound on the tail proves that the disk contains exactly one zero counted with multiplicity. For any \(9/10\le\beta<1\) with \(x_0\ge\beta\), the estimate in the earlier inverse-disk proof gives
\[
 \frac{(1+B)|x-1|^s}{h}
 \le \frac{(1+B)\big((1+2/C)(1-\beta)\big)^s}{1-\beta^s}.
\]
Thus the sufficient condition is
\[
 (1+B)\big((1+2/C)(1-\beta)\big)^s
 <\frac{C-2}{C(C-1)}(1-\beta^s). \tag{I_C}
\]
Rouché applied to \(Q_*(x)-(1-w)(x-1)^s\) gives a unique simple root in this disk for every \(|w|<B\). The implicit-function theorem and uniqueness give the desired analytic right inverse \(u(w)=x(w)-1\), nonzero everywhere. The earlier proof already handles \(s\ge K\) for any mixed group, so only \(s\le K\) is relevant here.

For mixed types, \(\beta=9/10\) is always valid by the previous mixed-root bound. Any larger \(\beta\) with \(\beta^K+\beta^s\le1\) is also valid because \(H_0(x)\le x^K\) on the positive-factor interval.

### 3.3. Type-count and multiplicity bounds

Let \(\eta=ab/(a+b)\) be the common maximal density. Distinct types have distinct smaller sides \(b\), all satisfying \(\eta<b\le2\eta\). Hence \(r\le\lfloor2\eta\rfloor-\lfloor\eta\rfloor\), which implies \(\eta\ge r-1/2\): writing \(j=\lfloor\eta\rfloor\), the count is at most \(j+1\), and if \(j=r-1\) then \(\lfloor2\eta\rfloor\ge2r-1\). Every such block has order at least \(4\eta\) by \(ab\le(a+b)^2/4\). Therefore
\[
 K\ge(4r-2)n\ge(4r-2)(m+1).
\]
If some root of \(P\) has multiplicity at least \(2g_0\), the exterior theorem already resolves the instance. Otherwise every type has at most \(2g_0-1\le2s-1\) copies, and every entire class of normalized orders with the same \(v_2(e_j)\) has at most that many copies (all contribute to the primitive root of the corresponding 2-power order). In particular \(m\le(r-1)(2s-1)\).

## 4. All groups of at most four maximal types

The one-type case is the previous Kummer theorem; Theorem A handles \(s=2\). Assume \(r\ge2\), \(s\ge3\), \(s\le K\), and no heavy root.

For any \(m\le2s-1\) and \(s\ge4\), take \(\beta=9/10\), \(C=8\), \(B=2^m\). The left side of (I_C) is at most
\[
 8^{-s}+2^{-s-1}
\]
which decreases in \(s\), whereas the right side increases. At \(s=4\), the exact endpoint is \(129/4096<3(1-(9/10)^4)/28\).

**Two types.** Here \(m=\max n_j\le2s-1\), so only \(s=3\) remains. For \(m\le3\), use \(\beta=9/10\), \(C=8\), and the previous endpoint \(9/512<3(1-(9/10)^3)/28\). For \(m=4\) there are at least five copies, \(K\ge32\), and \(\beta=93/100\) satisfies the exact previous \(s=3\) endpoint with \(1+B=17\). For \(m=5\), \(K\ge38\) and \(\beta=94/100\) satisfies \(\beta^{38}+\beta^3<1\) and
\[
 33(3/40)^3<3(1-(94/100)^3)/28.
\]
Thus every two-type instance is absolute.

**Three types, \(s\ge5\).** Only \(m\ge2s\) requires a new bound. Then \(K\ge10(m+1)>20s\). Take \(\beta=1-1/(8s)\) and \(C=8\). Since \(\beta^K<e^{-5/2}<1/9\) and \(\beta^s\le e^{-1/8}\le8/9\), this \(\beta\) is valid. The right side of (I_C) is at least \(1/84\). As \(m\le4s-2\), the left side is at most
\[
 (5/(32s))^s+\tfrac14(5/(2s))^s
 \le 1/32^5+1/128 <1/84.
\]
Both terms decrease for \(s\ge5\).

**Four types, \(s\ge11\).** Again assume \(m\ge2s\), so \(K\ge14(m+1)>28s\). With \(\beta=1-1/(10s)\) and \(C=8\), we have \(\beta^K<e^{-14/5}<1/11\) and \(\beta^s\le10/11\). The right side is at least \(3/308\), and \(m\le6s-3\) gives left side at most
\[
 \tfrac14(8/s)^s\le\tfrac14(8/11)^{11}<3/308.
\]
The elementary exponential comparisons here follow from the first five terms of the positive exponential series and \(e^x\ge1+x\).

### 4.1. Exact finite closure

Only \((r,s)=(3,3),(3,4)\) and \(r=4,3\le s\le10\) remain. The attached standard-library Python program performs the following exact finite verification:

1. For each integer \(r-1\le m\le(r-1)(2s-1)\), use \(K_0=(4r-2)(m+1)\). Find a threshold \(K_{\rm cap}(m)\ge K_0\), a rational \(\beta=b/100000\ge9/10\), and an integer \(4\le C\le16\) satisfying \(\beta^{K_{\rm cap}}+\beta^s\le1\) and (I_C) with \(B=2^m\). Every check is cross-multiplied over integers. If \(K_{\rm cap}=K_0\), no case remains. Otherwise the verified certificate applies for every larger \(K\), so a residual graph must have \(K<K_{\rm cap}(m)\).
2. Set \(U=\max_m\lfloor(K_{\rm cap}(m)-1)/(m+1)\rfloor\) and \(V=\max_m K_{\rm cap}(m)\), over only residual \(m\). Every residual group has at least one maximal type of order \(\le U\): otherwise its \(n\ge m+1\) copies alone have total order \(>K_{\rm cap}(m)-1\). Enumerate densities of every positive integer pair \(a\ge b\), \(a+b\le U\). For each reduced density \(p/q\), all types of order \(<V\) are exactly the integer solutions
\[
 \lfloor p/q\rfloor+1\le b\le\lfloor2p/q\rfloor,\quad
 a=\frac{pb}{qb-p}\in\mathbb Z,\quad a\ge b,\quad a+b<V.
\]
3. Enumerate every set of \(r\) distinct such types and all positive multiplicities \(n_j\le2s-1\) whose weighted total order of maximal blocks is \(<V\). Keep only those with that order \(<K_{\rm cap}(m)\) for their own \(m=n-\min n_j\). This overcounts potential residuals because the total \(K\) may include additional blocks and isolates. Overcounting is safe: the remaining criteria depend only on \(P\) and \(s\).
4. Compute the normalized orders, \(E\), \(g_0\), and exact exterior graph, using a common integer angle denominator \(2\operatorname{lcm}_j e_j\). Every residual has \(g_0\le2\), a heavy root from a 2-adic class, or a connected exterior graph. The exterior graph joins consecutive labels on the cycle of \(g_0\) residues; \(g_0-1\) distinct circular edges suffice for connectivity. Both interval endpoints are included by integer floor/ceiling.

Actual output (the script asserts every residual has a witness):

| \(r,s\) | \(U\) | \(V\) | Residual multiplicity/type tuples | \(g_0\le2\) | Heavy | Exterior |
|---|---:|---:|---:|---:|---:|---:|
| 3,3 | 23 | 256 | 8 | 6 | 0 | 2 |
| 4,3 | 138 | 2209 | 10096 | 6711 | 2722 | 663 |
| 4,4 | 42 | 929 | 241 | 169 | 72 | 0 |
| 4,5 | 20 | 583 | 0 | 0 | 0 | 0 |

All other checked pairs have inverse certificates already at the theoretical lower bounds. The exact run prints “All exact finite certificates passed.” This is a finite computational proof of the residual ranges, not random evidence. It is not yet a Lean formalization of the exhaustive checker. This proves Theorem B.

## 5. A fourth-moment lemma for arbitrary normalized orders

We now prove Theorem C without fixing any type count or exponent. Assume no heavy root, and list the normalized orders with repetitions in nondecreasing order \(e_1,\ldots,e_n\). Thus
\[
 E=\sum_i e_i,\qquad
 \#\{i:v_2(e_i)=k\}\le T:=2s-1.
\]
Fix a target exponent \(e\) from this list with \(E/e\le4sn\), and put \(a=v_2(e)\). Consider the uniform finite set of its root angles
\[
 \theta_j=(2j+1)\pi/e,\qquad 0\le j<e .
\]
All expectations and probabilities in this section are exact averages over this finite set; no independence or random distribution of the orders is assumed.

Let \(M=32\), \(L=\lceil\log_2(512sn+1)\rceil\), \(\nu=\lceil\log_2 n\rceil\). Remove from the list every index whose valuation is in the integer interval \([a-5,a+L]\). At most \(T(L+6)\) indices are removed. Write \(I\) for the other indices.

### 5.1. Congruence quadruples

For any integer harmonic \(1\le h\le M\) and any subset \(J\subseteq I\) containing at most \(b\) indices, set \(S_J(\theta)=\sum_{i\in J}\cos(h e_i\theta)\). Then
\[
 \mathbb E |S_J|^4\le 6 b^2 T^2(L+2). \tag{Q}
\]

To prove it, expand the cosines into exponentials. The average of \(\exp(ih(\sigma_1e_{i_1}+\cdots+\sigma_4e_{i_4})\theta)\), where each \(\sigma_j=\pm1\), vanishes unless
\[
 e\mid h(\sigma_1e_{i_1}+\cdots+\sigma_4e_{i_4}), \tag{D}
\]
and otherwise has modulus one. In any quadruple satisfying (D), at least two of the four exponent valuations attain the minimum. Indeed, if some index is below the removed band, the minimum valuation after multiplying by \(h\) is less than \(a\), since \(v_2(h)\le5\). A unique minimum would give that valuation to the sum, contradicting (D). If all indices are above the band, the sum is divisible by \(2^{a+L+1}\) and its modulus is at most \(4ME\). Were it a nonzero multiple \(ke\), then \(2^{L+1}\mid k\) but \(|k|\le4ME/e\le512sn<2^{L+1}\), impossible. So the sum is zero, again requiring a repeated minimum.

Fix the signs and choose a pair of positions attaining equal minimum (at most six choices). The first index has at most \(b\) choices, the second at most \(T\), and one of the two remaining indices at most \(b\). Condition (D) places the last exponent in a single residue class modulo \(d_h=e/\gcd(e,h)\), with \(E/d_h\le128sn\).

An arithmetic progression of at most \(J_0\le2^L\) consecutive terms contains at most \(L+2\) distinct 2-adic valuations. In fact if the first term has smaller valuation than the step, all valuations coincide. Otherwise divide all terms and the step by the 2-part of the step; the new step is odd. Two distinct terms with valuation at least \(L\) would have a difference divisible by \(2^L\), impossible because their difference in progression indices has magnitude \(<J_0\le2^L\). The remaining valuations are among \(0,\ldots,L-1\). Applied to the positive terms \(\le E\) of the residue class modulo \(d_h\), the number of terms is at most \(\lfloor E/d_h\rfloor+1\le2^L\). Each valuation supports at most \(T\) listed indices. The final index thus has at most \(T(L+2)\) choices. There are sixteen sign tuples, canceled by the coefficient \(1/16\) in the cosine expansion. This proves (Q), with repeated indices included.

### 5.2. Uniform prefix estimate

Pad the ordered list to length \(N=2^\nu<2n\) (or \(N=n\) for a power of two), inserting zeros at removed indices and beyond \(n\). Every prefix decomposes into at most \(\nu+1\) dyadic intervals from the standard binary interval tree. For a fixed harmonic, by \((\sum |x_i|)^4\le(\nu+1)^3\sum |x_i|^4\), the fourth power of the maximum absolute prefix sum is at most \((\nu+1)^3\) times the sum of fourth powers of the sums over all dyadic intervals. For intervals of length \(b\) there are \(N/b\) such intervals, each bounded in expectation by (Q). Summing over \(b=1,2,\ldots,N\) through powers of two gives
\[
 \mathbb E\max_{j\le n}\left|\sum_{i\le j,\, i\in I}\cos(h e_i\theta)\right|^4
 \le48 n^2 T^2(L+2)(\nu+1)^3 .
\]
Taking the union over all \(M\) harmonics and using the elementary fourth-moment Markov inequality, the fraction of target angles where some retained prefix has modulus \(>n/128\) is at most
\[
 \frac{48 M T^2(L+2)(\nu+1)^3\,128^4}{n^2}. \tag{P}
\]
For each fixed \(s\), both this expression and \(T(L+6)/n\) tend to zero uniformly in the target exponent and all orders. Choose an effective integer \(N_s\) so large that for all \(n\ge N_s\), (P) is \(<1/(4s)\) and \(T(L+6)\le n/128\). For example replace ceilings by \(1+\log_2\) and choose a sufficiently large power-of-two threshold after the resulting logarithmic-polynomial-over-power bounds become decreasing. On the other target angles, every full-list prefix for every \(1\le h\le M\) has modulus \(\le n/64\).

## 6. Uniform radial accessibility from the fourth-moment lemma

Set \(\gamma=7/8\). For \(0\le q\le1\) and any angle \(\phi\),
\[
 |1+q e^{i\phi}|\le\frac{16}{15}|1+\gamma q e^{i\phi}|.
\]
To see this, the squared ratio is increasing in \(\cos\phi\), since the derivative has the sign of \((1-\gamma)(1-\gamma q^2)\); its maximum is \(((1+q)/(1+\gamma q))^2\le(16/15)^2\).

For a good target angle from Section 5, uniformly over \(0\le\rho\le1\),
\[
\begin{split}
 \log|P(\rho e^{i\theta})|
 &\le n\log(16/15)+\sum_{i=1}^n\log|1+\gamma\rho^{e_i}e^{i e_i\theta}|\\
 &=n\log(16/15)+
 \sum_{h\ge1}\frac{(-1)^{h+1}\gamma^h}{h}
       \sum_i \rho^{h e_i}\cos(h e_i\theta).
\end{split}
\]
At a zero of \(P\) the upper bound remains valid with \(\log0=-\infty\). For each \(h\le M\), the weights \(\rho^{h e_i}\) are nonincreasing between zero and one in the ordered list. Abel summation bounds the absolute weighted sum by the maximum absolute unweighted prefix, hence by \(n/64\). The coefficient sum is at most \(-\log(1-\gamma)=\log8<3\). The remaining coefficient sum is
\[
 \sum_{h>32}\gamma^h/h\le\gamma^{33}/(33(1-\gamma))<1/64
\]
using \((7/8)^8<1/2\). Since \(\log(16/15)<1/15\), we obtain
\[
 \log|P(\rho e^{i\theta})|
 < n(1/15+3/64+1/64)=31n/240<n\log2/4.
\]
Here \(\log2>2/3\), for example by integrating the geometric expansion in the substitution \(x=(1+t)/(1-t)\). Thus every good target angle has its entire radial segment in \(|P|<B=2^{n/4}\).

When \(n\ge N_s\), discard target exponents \(e<E/(4sn)\); their combined degree mass is \(<E/(4s)\). For each remaining target exponent, fewer than \(1/(4s)\) of its root angles fail the uniform prefix estimate. Counting the root mass with multiplicities (one occurrence of a root per copy, including overlaps), the total inaccessible mass is \(<E/(2s)\). This is strictly below \(E/g_0\). By Section 3.1, an inverse disk of radius \(2^{n/4}\) now suffices for absolute irreducibility.

## 7. Finish the fixed-padding theorem

The no-heavy-root condition bounds the number of copies in each valuation class by \(T\), and all normalized orders are \(\le E\le K\). Hence
\[
 n\le T(1+\log_2 K),\qquad 2^{n/4}\le2^{T/4}K^{T/4}.
\]
For \(n<N_s\) instead use the elementary all-root radial disk of radius \(2^{n-1}\), bounded by the fixed constant \(2^{N_s}\).

For all sufficiently large \(K\) (at fixed \(s\)), take \(\beta=1-2\log K/K\), which lies in \([9/10,1)\). It satisfies \(\beta^K\le K^{-2}\) and \(\beta^s\le\beta\), so \(\beta^K+\beta^s\le1\). Use \(C=8\) in (I_C), with
\[
 B\le B_*:=\max(2^{N_s},2^{T/4}K^{T/4}).
\]
Since \(1-\beta^s\ge1-\beta\), the ratio of the left side of (I_C) to \(1-\beta^s\) is at most
\[
 (1+B_*)(5/4)^s(2\log K/K)^{s-1}.
\]
This tends to zero because \(T/4-(s-1)=-(2s-3)/4<0\). Every bound is effective: the explicit \(N_s\) inequalities involve only logarithms and integer powers, and this last bound can be made \(<3/28\) beyond a computable threshold by elementary decreasing logarithmic-polynomial-over-power estimates. The large-\(n\) branch then has sufficient accessible mass, and the bounded-\(n\) branch reaches all roots. Heavy-root and single-type cases were already resolved. This proves Theorem C uniformly in all graphs. The crude effective threshold is enormous; the result is a finiteness theorem, not a claim that the residual search at arbitrary \(s\) is currently practical.

## 8. Fixed number of types: all large padding sizes

For \(r\ge3\), suppose \(s\ge4^{r-1}\), excluding already resolved cases \(s\ge K\), heavy roots, and \(m\le2s-1\). Then \(m\ge2s\), \(K\ge(4r-2)n>20s\). The same \(\beta=1-1/(8s)\), \(C=8\) as in the three-type proof is valid and gives right side at least \(1/84\). Since \(m\le(r-1)(2s-1)\), the left side is at most
\[
 2^{2-r}\left(\frac{5\,4^{r-1}}{32s}\right)^s\le(5/32)^s<1/84.
\]
The last comparison already holds at \(s=3\), and \(s\ge16\) here. This proves Theorem D. Together with Theorem C, any fixed \(r\) has only finitely many unresolved graphs over all padding sizes.

## 9. Verification and status

[FinitePadding62.lean](../sims/FinitePadding62.lean) checks eight scalar declarations: six exact numerical comparisons are axiom-free; the even-multiplicity and inverse-exponent declarations use only standard Lean axioms. The local run used Lean 4.36.0-rc2 with \`--error=hasSorry -DwarningAsError=true\`. The finite Python check uses exact integers, with every residual tuple covered; the analytic argument and exhaustive-program correctness are not formally verified in Lean.

The fixed-padding fourth-moment result is independent of any hypothesis on primes other than the 2-adic class bound from exterior monodromy. It replaces the prior asymptotic result at fixed block sizes by a uniform finite reduction even when orders and type counts vary. The four-type theorem handles all graphs of that subclass, not only a bounded vertex sample. The unrestricted conjecture remains open and no original count is incremented.