# Cycle-count tilt: exact unequal critical window and pure-core macroscopic TV

**Agent 25, 2026-12-03.** Analytic companion to [balanced critical window](critical-window-agent25.md) (blob 0b77b007b81b11dd5bf41918ed21c6e2e9b9fc7b) and [unequal finite intensities](unequal-critical-window-agent25.md) (blob 8acf92d2b1e205cead35fe1cd5957e1ec1d3da1c). Independent mathematical review and scoped novelty remain open. No original-problem count change.

## 1. Statements

Fix a real parameter \(h>0\). In the common-core/disjoint-private-petal product model, weight every outcome by \(h^{C(\pi)}\) and renormalize, where \(C(\pi)\) counts product cycles. The common core has \(m\to\infty\) labels; the number of independent uniform factors is at least two and may vary. Each factor contains the whole common core and one disjoint private set. For fixed \(d\ge2\) specified private classes, retain \(n_a\) marks in class \(a\), no core marks, and suppose
\[
           n_a\sqrt{\log m}/m\longrightarrow c_a\in[0,\infty).
\]
Let \(P^{(h)}\) be the resulting marked partition law; let \(E^{(h)}\) be the Ewens(\(h\)) cycle partition of the same marked labels. Set \(C=\sum_a c_a\) and
\[
   v_h=\frac h2\left\|\operatorname{diag}(c)-\frac{cc^{\mathsf T}}C
                    \right\|_F^2
       \quad(C>0), \qquad v_h=0\quad(C=0).
\]
Then
\[
       \boxed{\quad d_{\rm TV}(P^{(h)},E^{(h)})
                  \longrightarrow 2\Phi(\sqrt{v_h}/2)-1.\quad}        \tag{1}
\]
This covers all finite unequal limiting intensities, including vanishing classes. For \(d\) balanced classes with \(n_a\sqrt{\log m}/m\to c\), \(v_h=h(d-1)c^2/2\). If at least two intensities diverge, TV tends to one by restriction to two finite balanced intensities and then letting them increase. The one-dominant lower bound of the unequal theorem likewise holds with its \(v\) multiplied by \(h\).

A second theorem, independent of the private-mark proof: retain just \(k\) distinct core labels, \(0\le k\le m\). The tilted core restriction differs in TV from Ewens(\(h\)) on \(k\) labels by at most
\[
      O_h\left(m^{-1}+\big((k+1)/m\big)^{2h}\right),                  \tag{2}
\]
uniformly in the number of factors at least two. If \(k/m\to\lambda\in[0,1]\), its TV converges to \(\lambda^{2h}/2\). This is the exact macroscopic parity obstruction for pure-core marks under a fixed cycle-count tilt.

The key new ingredient for (1) is a uniform uncolored projection lemma for the Ewens core, including \(h<1\). If an Ewens(\(h\)) permutation on \(m\) core labels has cycle lengths \(l_1,\ldots,l_j\), sample \(N\) new labels independently conditionally on a Dirichlet random vector of cycle weights with parameters \((r l_i)\), for a fixed positive integer \(r\). Denote the resulting uncolored marked partition by \(D_{m,N}^{h,r}\). For \(1\le N\le m\),
\[
 d_{\rm TV}(D_{m,N}^{h,r},\mathrm{Ewens}(h,N))
       \le C_{h,r}(N/m)^{a_h},\qquad a_h=\min(h/10,1/10)>0.          \tag{3}
\]
The bound at \(N=0\) is zero. Only fixed \(h,r\) are asserted. In particular every \(N=o(m)\) is allowed, beyond the birthday scale.

## 2. Tilted hook law and its restriction

Write \(a_j=(h)_j/j!=\Gamma(j+h)/(\Gamma(h)\Gamma(j+1))\), \(a_0=1\). The Ewens(\(h\)) probability of a permutation \(\pi\) on \(m\) labels is proportional to \(h^{C(\pi)}\), with normalization \((h)_m\). We use the elementary estimates
\[
       a_j\asymp_h(j+1)^{h-1},\qquad
       a_j=\frac{j^{h-1}}{\Gamma(h)}(1+O_h(1/j))\quad(j\ge1),       \tag{4}
\]
which follow from the fixed-parameter gamma ratio in Stirling's formula. In particular \(a_{m-j}/a_m\le C_h\) when \(j\le m/2\), and \(\sum_{j=0}^n a_j\le C_h(n+1)^h\).

Let \(D\ge2\) be the number of factors, and \(\chi_r\) the hook irreducible character corresponding to \((m-r,1^r)\). Central convolution of uniform \(m\)-cycle measures gives its density relative to uniform \(S_m\):
\[
      f_m= \sum_{r=0}^{m-1}
         \frac{(-1)^{Dr}\chi_r}{\binom{m-1}{r}^{D-1}}
          =1+\sigma\,\mathrm{sgn}+R_m,\qquad
                \sigma=(-1)^{D(m-1)} .
\]
This is the hook character identity used by the earlier exact marked formulas; it follows from the value \((-1)^r\) of the hook on an \(m\)-cycle and zero for other characters (Murnaghan--Nakayama), with hook dimension \(\binom{m-1}{r}\).

Under Ewens(\(h\)), the residual satisfies
\[
                          E_h|R_m|=O_h(m^{-1}).                    \tag{5}
\]
For proof, the exterior-power hook generating polynomial gives
\[
 |\chi_r|\le[z^r](1-z)^{-1}
                  \prod_{l\ge1}(1+z^l)^{C_l}.
\]
The Ewens cycle index identity (count permutations by numbers of cycles of each size) gives
\[
 E_h\prod_l(1+z^l)^{C_l}
   =\frac{[x^m](1-x)^{-h}(1-zx)^{-h}}{a_m}.
\]
Hence for \(r\le(m-1)/2\),
\(E_h|\chi_r|\le\sum_{j=0}^r a_j a_{m-j}/a_m\le C_h(r+1)^h\).
For \(r>(m-1)/2\) use the conjugate hook \(\chi_{m-1-r}=\mathrm{sgn}\,\chi_r\). In the residual sum, finitely many low \(r\ge1\) contribute \(O_h(m^{-1})\); for \(K\le r\le(m-1)/2\) use the monotonicity of the binomial coefficient and choose a fixed integer \(K>h+3\), giving at most \(C_h m^{h+1}/\binom{m-1}{K}=O_h(m^{-2})\). The bound is uniform for all \(D\ge2\).

Weighting by \(h^{C(\pi)}\) makes the product density relative to Ewens(\(h\)) proportional to \(1+\sigma\,\mathrm{sgn}+R_m\). Deletion of private words preserves every nontrivial product cycle on the common core, by the anchor construction in [Agent 13](anchor-hook-review-agent13.md); any outside fixed labels contribute only a constant to the tilt. The private anchor assignments are independent of the core product before tilting, and so their conditional law is unchanged by tilting.

Under Ewens(\(h\)), deleting all but \(k\) specified labels gives Ewens(\(h\)) on those labels. One proof is sequential insertion: at size \(j\), a new singleton has weight \(h\), and each of the \(j\) slots after existing labels has weight one. Thus
\[
 E_h[\mathrm{sgn}(\pi_m)\mid\pi_k]
      =\mathrm{sgn}(\pi_k)\eta_{k,m},\qquad
       \eta_{k,m}=\prod_{j=k}^{m-1}\frac{h-j}{h+j}.                  \tag{6}
\]
The empty permutation has sign one; the formula includes \(k=0\). For all \(k\), 
\[
        |\eta_{k,m}|\le C_h((k+1)/m)^{2h}.
\]
Indeed for \(j>h\), \(\log((j-h)/(j+h))\le-2h/j\); the finitely many preceding factors are bounded by one. If \(k/m\to\lambda>0\), expanding the logarithm with remainder \(O_h(j^{-3})\) shows \(|\eta_{k,m}|\to\lambda^{2h}\). The case \(\lambda=0\) follows from the upper bound. In particular \(e_m=E_h\mathrm{sgn}=\eta_{0,m}\to0\). The normalizer of the tilted product density is \(1+\sigma e_m+E_h R_m=1+o(1)\). Conditional expectation contracts \(L^1\), so (5)--(6) prove (2).

More precisely, neglecting the \(O_h(1/m)\) residual, the restriction has density \((1+\sigma\eta_{k,m}\mathrm{sgn})/(1+\sigma e_m)\). Its TV from Ewens(\(h\)) equals
\[
 \frac{|\eta_{k,m}|}{2(1+\sigma e_m)}
      E_h|\mathrm{sgn}(\pi_k)-e_k|
 =\frac{|\eta_{k,m}|(1-e_k^2)}{2(1+\sigma e_m)} .
\]
Here \(e_m=\eta_{k,m}e_k\). For \(k/m\to\lambda>0\), \(k\to\infty\) so \(e_k\to0\); for \(\lambda=0\) use (2). The sign is determined by the cycle partition, so this exact limit holds for partitions as well as permutations. This proves the claimed macroscopic TV theorem.

For any \(K=o(m)\) private marks, condition on their anchor configuration. There are at most \(K\) distinct core anchors used. Applying (2) to this random subset and data processing shows that one may replace the tilted product core by an independent Ewens(\(h\)) core at \(o(1)\) TV cost. This step does not pretend the unmarked full core law is close to Ewens: the parity obstruction can stay of order one.

## 3. Ewens uncolored Dirichlet projection

### 3.1 Beta mixture for a single size-biased cycle

The size \(L\) of the cycle containing a specified core label under Ewens(\(h\)) at size \(M\ge1\) has law
\[
             \Pr(L=l)=\frac{h}{M}\frac{a_{M-l}}{a_M},
                    \qquad 1\le l\le M.                          \tag{7}
\]
Count the other \(l-1\) labels, cyclic orders on them and the specified label, one cycle weight \(h\), and the residual Ewens permutation. The residual permutation is independent Ewens(\(h\)) conditional on its label set.

Given \(L=l\), the Dirichlet weight of this cycle is \(P\sim\mathrm{Beta}(rl,r(M-l))\), with \(P=1\) when \(l=M\). We first prove
\[
       d_{\rm TV}(\mathcal L(P),\mathrm{Beta}(1,h))
                      \le C_{h,r}M^{-a_h}.                        \tag{8}
\]
Start with the unweighted grid \(L\) uniform on \(1,\ldots,M\). Put \(T=rM\). For \(1\le a\le T-1\), the \(\mathrm{Beta}(a,T-a)\) density at \(p\in(0,1)\) is
\[
 b_a(p)=(T-1)\binom{T-2}{a-1}p^{a-1}(1-p)^{T-a-1};
\]
write \(b_T(p)=0\), treating its unit atom at 1 separately. The full grid average over \(a=1,\ldots,T\) is the uniform density \((T-1)/T\) plus an atom of mass \(1/T\). The residue grid \(a=r,2r,\ldots,rM\) differs pointwise in density by at most \(2\max_a b_a(p)/M\): the sequence in \(a\) is unimodal, and grouping the full grid into \(M\) consecutive groups of \(r\) terms bounds the average discrepancy by the sum of their oscillations divided by \(M\), at most the sequence's total variation \(2\max_a b_a(p)\) divided by \(M\). The maximum binomial mass for \(B\sim\mathrm{Bin}(T-2,p)\) is at most \(C/\sqrt{(T-2)p(1-p)}\) for \(T>2\). For an elementary proof, Fourier inversion bounds any mass by \((2\pi)^{-1}\int_{-\pi}^{\pi}|1-p+pe^{it}|^{T-2}dt\); use \(|1-p+pe^{it}|^2=1-4p(1-p)\sin^2(t/2)\), \(\sin(|t|/2)\ge |t|/\pi\), and a Gaussian integral. Integrating the pointwise density bound over \(p\) gives \(O_r(M^{-1/2})\) since \(\int_0^1[p(1-p)]^{-1/2}dp=\pi\). Include the difference of atom masses and the \(1/T\) full-grid error; small \(T\) is absorbed in the constant. Thus the base \(P\)-law for uniform \(L\) differs from uniform \([0,1]\) by \(O_r(M^{-1/2})\) in TV.

Now use the actual weights (7) by reweighting this joint base law by \(W_L=h a_{M-L}/a_M\). Set \(\delta=M^{-1/10}\) and \(g_\delta(p)=h\max(1-p,\delta)^{h-1}\). For all large \(M\), \(\delta M\ge1\). The weighted mass of \(M-L<\delta M\) under (7) is \(O_h(\delta^h)\), by (4) and \(\sum_{j<\delta M}a_j=O_h((\delta M)^h)\). The base grid expectation of \(g_\delta(L/M)\) over the same region is also \(O_h(\delta^h)\). On the complementary region, (4) bounds the difference \(|W_L-g_\delta(L/M)|\) by \(O_h(1/(M\delta^2))\). Moreover \(g_\delta\) is bounded by \(O_h(\delta^{-1})\) and has Lipschitz constant \(O_h(\delta^{-2})\), for all fixed \(h>0\). Under the base law \(E|P-L/M|\le C_r/\sqrt M\) by the beta variance. Therefore
\[
 E_{\rm base}|W_L-g_\delta(P)|
       \le C_{h,r}\big(\delta^h+(M\delta^2)^{-1}
                             +M^{-1/2}\delta^{-2}\big).
\]
This bounds the total-variation norm of the signed difference of the corresponding weighted \(P\)-measures. Comparing the weighted base \(P\)-law with \(g_\delta\) times uniform costs at most \(O_{h,r}(\delta^{-1}M^{-1/2})\) in that norm. Finally the \(L^1\) error of the truncated density \(g_\delta\) from \(h(1-p)^{h-1}\) is \(O_h(\delta^h)\), by integration over the endpoint interval. Combining these estimates proves (8) with the stated \(a_h\). The proof accommodates the atom at \(P=1\), which is precisely why the weighted endpoint mass was treated explicitly.

### 3.2 Accumulate size-biased split errors

Generate the core cycles in size-biased order, by picking a distinguished label from the remaining core, removing its cycle, and repeating. At residual core size \(M\) and residual mark count \(n\), the number \(X\) of marks in the next cycle has conditional binomial law given the beta weight of Section 3.1. Thus (8) bounds its marginal TV from \(\mathrm{BetaBin}(n;1,h)\) by \(C_{h,r}M^{-a_h}\), uniformly in \(n\). If \(n=0\) both counts are zero exactly. Conditional on the removed cycle and its mark count, the remaining normalized Dirichlet vector again has parameters \(rl_i\) for the residual cycles and the remaining labels are exchangeable. This is the Dirichlet aggregation/conditional independence property (immediate from the independent Gamma representation).

For the comparison chain, sample a beta-binomial count on \(0,\ldots,n\), and when positive select a uniform subset of that size from the remaining marks. Its positive count law is exactly (7) at \(M=n\): integrate the binomial against the \(\mathrm{Beta}(1,h)\) density and condition on positivity, whose probability is \(n/(n+h)\). Ignoring zero steps therefore generates the Ewens(\(h\)) partition of the marks, in size-biased cycle order. Maximally couple each actual and comparison count when no earlier discrepancy has occurred; when they match use the same uniform subset. The comparison marginal at every step depends only on the remaining mark count, not the actual core state, so this is a valid coupling of both processes.

The residual core-size chain moves from \(M\) to \(j<M\) with probability \(h a_j/(M a_M)\). Starting at \(m\), its probability of ever visiting \(k<m\) is exactly
\[
                             \frac{h}{k+h}.                        \tag{9}
\]
One proof: with \(F_M=a_M\Pr_M(\text{hit }k)\), \(F_k=a_k\), the recurrence
\(F_M=(h/M)\sum_{j=k}^{M-1} F_j\) has solution
\(F_M=(h/M)a_k\prod_{j=k+1}^{M-1}(1+h/j)\) for \(M>k\); divide by \(a_M\). Conditional on the core's entire cycle-size path and a visit to size \(M\), the expected remaining mark count is \(N M/m\), because the initial Dirichlet mean of the sum of all weights of its remaining core cycles is \(M/m\). The conditional probability that any mark remains is at most \(\min(1,N M/m)\).

Thus the total probability of a split mismatch is bounded by
\[
 C_{h,r}\left(m^{-a_h}+
   \sum_{M=1}^{m-1}\frac{h}{M+h}M^{-a_h}
                          \min(1,N M/m)\right)
      \le C'_{h,r}(N/m)^{a_h}.
\]
For the last inequality split at \(M=m/N\), use \(0<a_h<1\), and bound the sums of \(M^{-a_h}\) and \(M^{-1-a_h}\) by integrals. The case \(N=0\) is exact. This proves (3), a labeled-partition coupling, not merely convergence of ranked frequencies.

## 4. Ewens cycle-count estimates for likelihood arguments

We record the exact estimates that allow the previous uniform-core likelihood proofs to extend also when \(0<h<1\). Under Ewens(\(h\)) on \(n\) labels, for \(s\le n\),
\[
                       E C_s=\frac h s\frac{a_{n-s}}{a_n}.
                                                                    \tag{10}
\]
Consequently \(E\sum_s C_s s^{-b}=O_{h,b}(1)\) for every \(b>0\): for \(s\le n/2\) use (4), for \(s>n/2\) at most one such cycle exists. Similarly
\(E\sum_{s>B} C_s\le C_h(1+\log(1+n/B))\) for \(B\ge1\), and
\(E\sum_{s\le B}s C_s\le C_h B\), including \(n<2B\) by the trivial total-size bound. The total cycle count is a sum of independent Bernoulli variables of probabilities \(h/(h+j-1)\), \(1\le j\le n\), by the insertion construction. Hence its mean is \(h\log n+O_h(1)\) and its variance is \(O_h(1+\log n)\).

For nonnegative weights \(u_s\), we have the following useful generalization of the uniform permutation factorial-moment bound:
\[
 E\prod_{s\le n}(1+u_s)^{C_s}
 \le C_h(1+\max_{s\le n}u_s)
                   \exp\left(h\sum_{s\le n}u_s/s\right).           \tag{11}
\]
Indeed the cycle index expresses its left side as
\[
 \frac{[z^n](1-z)^{-h}
               \exp(h\sum_{s\le n}u_s z^s/s)}{a_n}
       =\sum_{j=0}^n b_j\,a_{n-j}/a_n
\]
with \(b_j\ge0\). Write \(V=\exp(h\sum u_s/s)\) and \(u_*=\max u_s\).
Then \(\sum_{j\le n}b_j\le V\), and coefficient differentiation gives
\(j b_j=h\sum_{s\le j}u_s b_{j-s}\le h u_* V\). For \(j\le n/2\) the ratio \(a_{n-j}/a_n\) is bounded; for \(j>n/2\), \(b_j\le2h u_* V/n\) and \(\sum_{k\le n/2} a_k/a_n\le C_h n\) by (4). This proves (11), including small \(n\) by adjusting \(C_h\). The case \(n=0\) has product one. Unlike an unjustified application of the uniform factorial-moment formula, (11) controls the endpoint ratio even for \(h<1\).

For shared private urns the comparison to the Ewens(\(h\)) partition is also immediate. Start with an Ewens core and insert \(K\) new labels; conditional on no cycle disjoint from the core being born, the membership allocations are a shared urn of weights \(l_i\). The probability of this event is
\(\prod_{j=0}^{K-1}(m+j)/(m+h+j)\ge1-hK/m\), independently of the original core. The deletion restriction of the unconditional Ewens permutation on all marked labels is Ewens(\(h\)) by insertion consistency.

## 5. Balanced likelihood at an Ewens core

In the Poissonized independent-urn model, conditional on core lengths \(l_i\), the \(d\) private color counts in a cycle of length \(l\) are independent Gamma--Poisson of shape \(l\) and rate multiplier \(t\), and the uncolored total \(S\) has shape \(dl\). For the shared model its total has shape \(l\) and multiplier \(dt\); conditional colors are iid uniform. The original anchor law, Poisson total replacement, and the per-cycle orthogonal expansion (3)--(5) of the balanced parent do not involve the distribution of core lengths. Specifically under iid reference colors the second-order score
\[
 T_s=d\|X-s/d\|^2/s-(d-1)
\]
has zero mean, variance \(2(d-1)(1-1/s)\), and bounded fixed moments. The independent color likelihood given \(s,l\) is
\(1+sT_s/(2(dl+1))+\mathcal R_{s,l}\), with
\(\|\mathcal R_{s,l}\|_2^2\le C_d(s/l)^3\) for \(s/l\le\eta_d\). The parent's entropy bound against the factor \(1+(t/2)T_s\) is
\[
 O_d\big((s/(2(dl+1))-t/2)^2+(s/l)^3\big).
\]
The average sum over all core cycles is still \(O_{h,d}(t+t^2+t^3\log m)=o(1)\) when \(t=O(1/\sqrt{\log m})\), using (10), the bounded reciprocal power sums and the \(O_h(\log m)\) expected cycle count in Section 4. The bad-ratio event is still \(o(1)\): for \(s/l>\eta_d\) the Gamma--Poisson Chernoff bound is \(e^{-\eta_d l/2}\) for small \(t\), with each fixed \(l\) probability tending to zero. Sum over \(l\le m/2\) using (10) and dominated convergence, and use at most one remaining large cycle. Conditional product KL, Pinsker and averaging justify the same replacement by independent normalized color factors.

Conditional on the total mark count \(N\), the uncolored Gamma weights give exactly \(D_{m,N}^{h,d}\) in the independent model and \(D_{m,N}^{h,1}\) in the shared model. By (3), both are \(o(1)\) from Ewens(\(h\)) on \(N\) labels, since \(N/m=o_P(1)\). The total count laws are \(o(1)\) from \(\mathrm{Pois}(dtm)\) by the unchanged Gamma total KL calculation. Thus the parent balanced full-observation approximation holds with an Ewens(\(h\)) reference partition of a Poisson number of labels and independent uniform colors. The likelihood of the approximating alternative relative to that reference is precisely \(\prod_B(1+tT_{|B|}/2)\).

This already gives the balanced version of (1). When \(t\sqrt{\log m}\to c>0\), the number of observed cycles divided by \(\log m\) converges in probability to \(h\), by Section 4 and \(\log N/\log m\to1\). Reciprocal cycle sizes have bounded sum in expectation. The parent's conditional CLT and Taylor expansion therefore give the Gaussian log likelihood \(N(-v_h/2,v_h)\) with \(v_h=h(d-1)c^2/2\). When \(c=0\), the linear and quadratic terms vanish by the same \(O_h(\log m)\) moment bound; no assumption on growth of \(N\) is needed. The reference expectation of \((1-\exp(\Lambda))_+\) yields the TV formula. The same proof as the parent gives the fixed-count sandwich.

## 6. Unequal intensities and completion of (1)

The unequal theorem's thinning argument applies verbatim once its three probabilistic inputs are replaced by the corresponding Ewens inputs. For precision, we list every change and why the error remains negligible.

Take \(t=\max_a t_a\), \(q_a=t_a/t\), \(Q=\sum q_a\), \(\alpha=Q/d\ge1/d\), \(\beta=1-\alpha\), \(p=q/Q\), and \(r=(1-q)/(d-Q)\) when deletion is nontrivial. By Section 5 the full balanced experiment is \(o(1)\) from an Ewens(\(h\)) reference with \(N\sim\mathrm{Pois}(dtm)\) and iid uniform colors, tilted by the same color likelihood as before. Thin each color \(a\) independently with retention probability \(q_a\). The retained and deleted counts remain independent Poisson of means \(\mu=d\alpha tm\) and \(\nu=d\beta tm\). Deletion consistency gives an Ewens(\(h\)) retained partition conditional on its count; its iid colors have law \(p\).

1. **Discard irrelevant factors and control likelihood moments.** Use \(B=\lfloor\mu/(\log m)^3\rfloor\) as in the unequal parent when the maximal limiting intensity is positive. Its low-block cutoff proof uses only \(O(\log\log m)\) expected large cycles, summable exponentially weighted counts for wholly deleted cycles, and uniformly bounded exponential moments of their excluded count at argument \(O(t)\). These all follow from (10)--(11): for large full sizes use weights \(u_s=e^{O(t)}-1\) on \(s>B\), whose weighted harmonic sum is \(O(t)(1+\log(1+N/B))\); for zero thinning use \(u_s=(e^{O(t)}-1)\beta^s\), with uniformly bounded sum. Poisson averaging uses Jensen exactly as in the parent. For fixed integer likelihood powers, a per-cycle mean factor \(1+O(t^2)\) has bounded total product expectation by (11), because \(t^2\log m=O(1)\). These give uniform integrability and \(L^1\) negligible discarded factors, including \(h<1\).

2. **Conditional deleted-size approximation.** Ewens insertion into the retained partition of size \(n\) has initial Dirichlet allocation weights \((k_i,h)\) (the new-cycle aggregate has weight \(h\), not one). Represent by independent Gamma shapes \(k_i,h\) and total \(G\sim\Gamma(A,1)\), \(A=n+h\). The parent's conditional KL computation for low blocks is unchanged with this \(A\). The low total size has expected value \(O_h(B)\) by (10), hence \(K/\mu=o_P(1)\). Since \(n\sim\mathrm{Pois}(\mu)\), \(A/\mu\to1\), \((A-\mu)^2/\mu=O_P(1)\), and \(E(1/G)=1/(A-1)\) when \(A>1\), the same bound proves \(o(1)\) joint TV to independent negative binomial deleted sizes of shape \(k_i\), multiplier \(\nu/\mu\). This does not require the full deleted extension to be independent.

3. **Score contraction and remaining moments.** The one-block conditional expectation formula (7)--(9) of the unequal parent is purely multinomial/geometric and has no \(h\) dependence. It contracts the full score to
\[
 Q W_k(Y)+O_{L^2}(k^{-1/2}),\qquad
    W_k(Y)=\|Y-kp\|^2/k-(1-\|p\|^2).
\]
The comparison product's per-cycle fixed power mean is \(1+O(t/\sqrt k+t^2)\). Its full moments are uniformly bounded by (11), since \(\sum k^{-3/2}<\infty\) and \(t^2\log m=O(1)\). The expected sum of absolute log discrepancies is \(O_h(t)\) by (10), and the high retained cycles contribute \(O_h(t\log\log m)=o(1)\). Thus the parent's truncation/uniform-integrability proof gives the same \(L^1\) approximation of the observed thinned likelihood by \(\prod_B(1+(tQ/2)W_{|B|})\).

Under the Ewens reference, the \(W_k\)'s given the partition are independent centered with variance
\(2(1-1/k)\operatorname{tr}(M_p^2)+\operatorname{Var}(\|e_A-p\|^2)/k\) and bounded fixed moments, as proved in the unequal parent. The sole change in the CLT is the limiting number of cycles: it is now \(h\log m\) in probability up to \(o(\log m)\), with bounded expected sum of inverse sizes. Consequently
\[
  \log L_*\Rightarrow N(-v_h/2,v_h),\qquad
             v_h=\lim \frac{h(tQ)^2\log m}{2}\operatorname{tr}(M_p^2).
\]
If all limiting intensities are zero, use monotone restriction from any positive balanced limiting intensity and let that intensity decrease to zero; alternatively the small-\(t\) balanced argument gives zero directly before thinning. For finite nonzero intensity vector the displayed limit is exactly (1). The fixed-size Poisson sandwich from the unequal parent applies to all classes, even zero or bounded classes, because the total law comparison is unchanged and marked laws are deletion consistent. Finally (2) replaces the tilted product core by an Ewens core at \(o(1)\) cost for \(K=O(m/\sqrt{\log m})\), and the shared insertion bound in Section 4 replaces the shared urn by the actual Ewens marked partition at \(o(1)\) cost. This completes the proof.

## 7. Evidence, limitations, and next frontier

The [finite diagnostic](../sims/tilted_critical_window_agent25.py) verifies the exact Ewens size-biased cycle recursion and hitting formula, the beta-binomial zero/positive split identity for rational \(h\), the conditional sign identity using explicit permutations, and the weighted cycle-index convolution. These are reproducible diagnostics; the proof above supplies all uniform asymptotic bounds. The author theorem is not counted as another original solution. Independent reviewers should in particular check the weighted endpoint estimate (8), the coupled residual process (9), and the low-block likelihood moment generalization (11). The new proof does not cover a varying tilt parameter \(h_m\), growing \(d\), or a macroscopic retained set of private marks in one dominant class. Retained core marks in the mixed critical window are a further distinct question.
