# Fixed-multiplicity asymptotic closure and a constrained-chain lemma

Agent 116, 2026-12-15. Author-level proof; independent review and external priority decision pending. Source: Adin–Hegedüs–Roichman, Algebraic Combinatorics 6(6) (2023), DOI 10.5802/alco.323, Conjectures 8.1 and 8.2, see [dossier](../README.md). Neither conjecture in its full two-parameter scope is claimed solved.

## Theorems

1. **Every fixed multiplicity \(s\ge1\)** has a threshold \(R(s)\) such that for every even \(r\ge R(s)\), the hook multiplicity polynomial \(M_{(r^s)}\) has strictly log-concave coefficients throughout the interior of its nonzero support.
2. For every fixed \(s\ge1\) and every sufficiently large odd \(r\), the same polynomial is unimodal. Thus the rectangular unimodality conjecture holds eventually at each fixed multiplicity, for both parities.
3. For each fixed \(s\ge2\), the odd-length rectangle is **not** log-concave for all sufficiently large odd \(r\): the reversed first internal determinant is \(-r^2/24+o(r^2)\).
4. The following edge-limit coefficient sequence is strictly log-concave for every integer \(s\ge1\), without a bound on \(s\). For \(A(x)=e^x-1-x\), put
\[
 c_{s,k}=[x^k]\left(\frac{A(x)^s}{s!}+
                     \frac{xA(x)^{s-1}}{(s-1)!}\right).
\]
Its support is \(k\ge 2s-1\). This is an ordinary coefficient sequence, not a claim about the associated unnormalized Stirling numbers.

The proofs use (a) a general constrained-product-of-chains argument for the edge limits, (b) uniform edge asymptotics out to \(K\log r\), and (c) a binomial estimate on the complementary bulk. All constants may depend on fixed \(s\). The dependence of \(R(s)\) on \(s\) is not uniform.

## 1. Constrained chain product

**Lemma.** Let \(a_1,\ldots,a_m\) be positive half-integers (including positive integers), so \(2a_i\) is a positive integer. In the product of chains
\[
 X_i=\{-a_i,-a_i+1,\ldots,a_i\},
\]
retain tuples with at most one coordinate equal to its lower endpoint \(-a_i\), and at most one coordinate equal to its upper endpoint \(a_i\). Then the counting sequence by total coordinate sum is symmetric and unimodal, centered at zero on its natural unit-step lattice. Zero polynomials are allowed.

**Proof.** Write \(a=\max_i a_i\), with the corresponding coordinate distinguished. On the remaining coordinates let \(W\) count admissible tuples, \(U\) count those with no lower endpoint and at most one upper endpoint, and \(V=W-U\) count those with exactly one lower endpoint and at most one upper endpoint. Denote reflection by \(U^*(x)=U(-x)\), and similarly \(V^*\). These letters denote coefficient functions, with zero outside their support. The interior chain on the distinguished coordinate has weights \(-a+1,\ldots,a-1\), and is empty if \(a=1/2\). The full count \(P\) is therefore
\[
 P(k)=\sum_{j=-a+1}^{a-1}W(k-j)+U(k+a)+U^*(k-a).
\]
The three terms respectively put the distinguished coordinate in the interior, at its lower endpoint, and at its upper endpoint. Telescoping the first difference gives, for any allowed lattice point \(k\),
\[
 P(k)-P(k-1)=U(k+a)-U(a+1-k)+V(k+a-1)-V(a-k). \tag{1}
\]
The formula still holds when the interior is empty, because the two telescoping boundary arguments coincide.

For each remaining coordinate let \(I_i\) be its interior chain indicator, which is symmetric unimodal about zero (possibly empty). Then \(U\) is the sum of the all-interior product convolution and the products obtained by fixing one upper endpoint, so it is a nonnegative sum of symmetric unimodal sequences with centers \(0,a_i\le a\). Likewise \(V\) is a sum of products with one lower endpoint fixed, and optionally one distinct upper endpoint fixed. Its summand centers are \(-a_i\) or \(-a_i+a_j\le a-1/2\). These assertions use only the ordinary convolution lemma for symmetric unimodal sequences, or its elementary proof by decomposing each into centered intervals. Empty products mean a point mass at zero.

For \(k\le0\), the first pair of arguments in (1) is ordered and has midpoint \(a+1/2\); the second pair is ordered and has midpoint \(a-1/2\). For a symmetric unimodal sequence centered at or below the midpoint of two ordered arguments, the value at the first is at least the value at the second, by comparing their distances from the center. Apply this to each summand of \(U,V\). Thus (1) is nonnegative. Simultaneous reflection of every coordinate preserves the constraints and proves symmetry. QED.

In particular, this proof does not assume a symmetric chain decomposition of the constrained product or appeal to an unproved rank-unimodality theorem.

## 2. Strict edge-limit log-concavity for every multiplicity

Let \(D_s\) consist of ordered positive integer \(s\)-tuples with at most one entry equal to one. Then
\[
 c_{s,k}=\frac1{s!}\sum_{\substack{x\in D_s\\ \sum x_i=k}}\prod_i\frac1{x_i!}.
 \tag{2}
\]
The two summands in its generating function distinguish zero and one singleton entries. To compare \(c_{s,k}^2\) and \(c_{s,k-1}c_{s,k+1}\), group pairs \(x,y\in D_s\) by their fixed coordinate sums \(z_i=x_i+y_i\), so \(\sum z_i=2k\). Apart from the common constant \(1/(s!)^2\prod_i z_i!\), their weight is
\[
 \prod_i {z_i\choose x_i}.
\]
The admissible ranges are \(1\le x_i\le z_i-1\), with at most one lower endpoint and at most one upper endpoint over all coordinates (the latter records singleton entries of \(y\)). We prove that the total weight by \(\sum x_i\) is symmetric unimodal about \(k\), for each fixed \(z\).

If some \(z_i<2\), there are no pairs. If two or more \(z_i=2\), there are again no pairs. If exactly one \(z_i=2\), it forces \(x_i=y_i=1\); all others must have \(2\le x_j\le z_j-2\). This is a product of symmetric unimodal truncated binomial sequences, including the possibility of empty intervals.

Otherwise every \(z_i\ge3\). On \(1,\ldots,z_i-1\), decompose the symmetric binomial coefficients into a nonnegative sum of indicators of intervals centered at \(z_i/2\), by their successive increases to the middle. The only interval that can include either constrained endpoint is the full interval. Expand the product of these interval decompositions. For a fixed choice of intervals, the full-interval coordinates form exactly the constrained-chain product of Section 1 after centering. The proper intervals cannot touch constrained endpoints; convolving their independent centered-chain indicators with the constrained-product polynomial preserves symmetric unimodality. All summands have the same center \(k\), so the total weight is symmetric unimodal. In particular its central coefficient is at least its preceding coefficient. Summing over \(z\) proves weak log-concavity of (2).

To obtain strictness for each \(k\ge 2s\), choose the one vector \(z=(2(k-2s+2),4,\ldots,4)\), all even and at least four. The centered binomial interval decomposition in each coordinate contains a positive singleton at its middle, because \({2b\choose b}>{2b\choose b-1}\). The product of these middle singletons is admissible and contributes strictly positive weight only to the central coefficient. Every other summand and every other \(z\) has nonnegative central-minus-adjacent weight. Consequently \(c_{s,k}^2>c_{s,k-1}c_{s,k+1}\) for all internal support indices. Positivity on the support is immediate by choosing one singleton and all other entries at least two (for \(s=1\), use the no-singleton term for \(k\ge2\)).

A useful quantitative consequence at fixed \(s\) is
\[
 \frac{c_{s,k}^2}{c_{s,k-1}c_{s,k+1}}\ge 1+\frac{\eta_s}{k}
 \quad(k\ge2s)
 \tag{3}
\]
for some \(\eta_s>0\). Indeed \(s!k!c_{s,k}\) counts functions from \(k\) labeled elements to \(s\) labeled boxes with no empty boxes and at most one singleton. For \(s\ge2\), the fraction of excluded functions is bounded by the probability of an empty or singleton box, at most
\[
 \delta_{s,k}=s(1-1/s)^k+k(1-1/s)^{k-1}.
\]
For all large \(k\), \(\delta_{s,k}\le1/(4(k+1))\), since \(s\) is fixed. Using the full-function count \(s^k\) as an upper bound on the two neighbors gives the ratio at least \((1-\delta_{s,k})^2(k+1)/k\ge1+1/(2k)\). For finitely many remaining internal indices choose \(\eta_s>0\) smaller than their strict margins times \(k\). For \(s=1\), \(c_{1,k}=1/k!\) for \(k\ge1\), and (3) is immediate.

An independent exact numerical check of the edge-limit inequalities is provided by [hook-edge-cert116.py](../sims/hook-edge-cert116.py). It is supplemental, not used to establish the all-\(s\) theorem.

## 3. Exact rectangular generating functions

Use the notation of [the preceding notes](small-rectangle-lc-agent116.md). Let \(a_{r,j}\) count \(j\)-subsets of \(\mathbb Z/r\) with sum \(1\pmod r\). The Fourier filter gives
\[
 F_r(t)=\sum_j a_{r,j}t^j
 =\frac1r\sum_{d\mid r}\mu(d)(1-(-t)^d)^{r/d}.
\]
The exterior polynomial \(E_{r,s}(t)=(1+t)M_{(r^s)}(t)\) is
\[
 E_{r,s}=[z^s]\prod_{j\ {\rm even}}(1-zt^j)^{-a_{r,j}}
                    \prod_{j\ {\rm odd}}(1+zt^j)^{a_{r,j}} .
 \tag{4}
\]
Equivalently, writing a partition \(\nu\vdash s\) as \(n_\ell\) cycles of length \(\ell\), \(Z_\nu=\prod_\ell \ell^{n_\ell}n_\ell!\), and \(p=\sum_\ell n_\ell\),
\[
 E_{r,s}=\sum_{\nu\vdash s} Z_\nu^{-1}
      \prod_{\ell} F_r((-1)^{\ell-1}t^\ell)^{n_\ell}.
 \tag{5}
\]
This follows by taking the logarithm of the generating function in (4) and expanding the exponential. In (5) the all-one cycle type and all \(d=1\) terms contribute \((1+t)^{rs}/(s!r^s)\). All other terms have some factor \((1-(-t)^m)^{r/d}\) with \(m=\ell d\ge2\), the product of all factor degrees being \(rs\) in the sense that their degrees sum to \(rs\). Every factor is divisible by \(1+t\), so we can divide the expansion termwise to estimate \(M=E/(1+t)\) directly.

## 4. Bulk estimate, valid for either parity

Put \(N=rs-1\), \(b_k={N\choose k}\). For each fixed \(s\), there is a constant \(C_s\) such that for \(1\le k<N\),
\[
 \left|\frac{s!r^s\,m_{k,(r^s)}}{b_k}-1\right|
 \le C_s r^{s+2}\exp(-\min(k,N-k)/(2s)).
 \tag{6}
\]
Here is a coefficientwise-majorant proof that remains uniform up to logarithmic distances from the endpoints.

For \(t>0\), the absolute-coefficient evaluation of any factor is bounded by \((1+t^m)^{r/d}\). Dividing one factor by \(1+t\) replaces its first copy by a polynomial bounded coefficientwise in absolute value by \(1+t+\cdots+t^{m-1}\). This costs a factor at most \(2m\le2rs\) relative to \((1+t^m)^{r/d}/(1+t)\), since \((1+t)(1+\cdots+t^{m-1})\le2m(1+t^m)\). Every remaining factor ratio relative to \((1+t)^{m r/d}\) is at most one. A non-dominant term has at least one \(m\ge2\); for that factor the elementary monotonicity of finite-dimensional \(\ell^p\) norms gives
\[
 \frac{(1+t^m)^{r/d}}{(1+t)^{mr/d}}
 \le\left(\frac{1+t^2}{(1+t)^2}\right)^{r\ell/2}
 \le\exp\left(-\frac{r\ell\,t}{(1+t)^2}\right).
\]
Set \(t=k/(N-k)\). Then \(t/(1+t)^2=k(N-k)/N^2\ge\min(k,N-k)/(2N)\), and \(r\ell/N\ge1/s\). Also \(t^{-k}(1+t)^N\le(N+1)b_k\), because \(k\) is a mode of the binomial distribution with parameter \(k/N\). Thus each coefficient-majorant ratio is at most \(2rs(N+1)\exp(-\min(k,N-k)/(2s))\). In (5) a partition with \(p\) factors has at most \(r^p\) choices of divisors, and multiplying by \(s!r^s\) gives a scalar at most \(s!r^{s-p}\) per choice. Sum over the finitely many partitions of fixed \(s\) to obtain (6).

In particular, fix \(K_s=2s(s+7)\). When \(\min(k,N-k)\ge K_s\log r-1\), (6) is \(O_s(r^{-5})\), simultaneously for neighboring indices when the center has distance at least \(K_s\log r\). The binomial determinant has relative margin
\[
 \frac{b_k^2}{b_{k-1}b_{k+1}}
 =\left(1+\frac1k\right)\left(1+\frac1{N-k}\right)
 \ge1+\frac1N.
\]
The error in (6) is much smaller than this margin. Hence every such bulk coefficient is positive and every such internal determinant strictly positive for all sufficiently large \(r\), with either parity.

## 5. Uniform logarithmic edge estimate

Fix \(s\) and any constant \(K>0\). For \(2\le j\le K\log r\), the Fourier formula gives
\[
 a_{r,j}=\frac{r^{j-1}}{j!}\big(1+O_K((\log r)^3/r)\big),
 \qquad
 a_{r,r-j}=\frac{r^{j-1}}{j!}\big(1+O_K((\log r)^3/r)\big).
 \tag{7}
\]
To see this explicitly, the \(d=1\) contribution is \({r\choose j}/r\), whose relative error is \(O(j^2/r)\). The remaining nonzero coefficients have \(d\mid j\), and the sum of absolute contributions before division by \(r\) is bounded by \(j r^{j/2}\). Relative to \(r^j/j!\) this is at most \(j(j/\sqrt r)^j\le j^3/r\) for \(j/\sqrt r\le1\) and \(j\ge2\). The reversed coefficients satisfy the same bound because the absolute divisor contributions are symmetric. Moreover \(a_{r,0}=a_{r,r}=0\) for \(r>2\), and \(a_{r,1}=a_{r,r-1}=1\).

At the lower edge of (4), the degree-one variable is odd and hence has occupancy at most one. For each \(j\ge2\) used by a term of total degree \(k\le K\log r\), its occupancy \(n_j\) is at most \(s\); the bosonic coefficient \({a_{r,j}+n_j-1\choose n_j}\) or fermionic coefficient \({a_{r,j}\choose n_j}\) equals \(a_{r,j}^{n_j}/n_j!\) times \(1+O_s(1/r)\), uniformly by (7) (the counts are bounded below by a constant times \(r\)). Thus every nonzero summand in the occupancy expansion has the same power \(r^{k-s}\), and its relative error is \(O_{s,K}((\log r)^3/r)\). Summing nonnegative terms gives the uniform estimate
\[
 [t^k]E_{r,s}=r^{k-s}c_{s,k}(1+O_{s,K}((\log r)^3/r)),
 \quad 2s-1\le k\le K\log r. \tag{8}
\]
The exterior coefficient vanishes below \(2s-1\). Since \(M\) is a genuine multiplicity polynomial, its coefficients are nonnegative, and \(0\le m_{k-1}\le[t^{k-1}]E\). In (2), any admissible function on \(k-1\) elements has \(s\) distinct admissible extensions on \(k\) elements, so \(c_{s,k-1}/c_{s,k}\le k/s\) when the denominator is nonzero. Therefore subtracting \(m_{k-1}\) from the exterior coefficient in (8) costs only a relative \(O_{s,K}(\log r/r)\). We obtain
\[
 m_k=r^{k-s}c_{s,k}(1+O_{s,K}((\log r)^3/r))
 \tag{9}
\]
uniformly at the lower edge, with the exact lowest support index \(2s-1\) for sufficiently large \(r\). In particular all these coefficients are positive, and their successive ratios exceed one for large \(r\).

For even \(r\) the upper edge is identical after reversal: \(t^{rs}E(1/t)=(1+t)t^{rs-1}M(1/t)\), and the parity of degree \(j\) in the reversed exterior product is unchanged. Apply (7)–(9) to the reversed counts. The upper support index of \(M\) is exactly \(N-(2s-1)=rs-2s\) for sufficiently large even \(r\). The strict edge-limit ratio (3) has margin at least \(\eta_s/(K\log r)\) on the logarithmic range, much larger than the relative error in (9). The exponential powers \(r^{k-s}\) cancel in every determinant ratio. Hence all internal edge determinants are strictly positive. Taking \(K=2K_s\) supplies overlap with the bulk estimates for all centers and their neighbors. Together they prove Theorem 1.

## 6. Odd lengths: unimodality and a necessary parity exception

When \(r\) is odd, reversing (4) swaps parity. The reversed degree-one variable is now bosonic with multiplicity one, so its occupancy \(b\) can be any integer \(0,\ldots,s\); its binomial coefficient is exactly one, not \(1/b!\). The analog of (8)–(9) uses the coefficients
\[
 \widetilde c_{s,k}=[x^k]\sum_{b=0}^s x^b\frac{A(x)^{s-b}}{(s-b)!}
 \quad (k\ge s).
 \tag{10}
\]
They are strictly positive for \(k\ge s\). For \(k>s+1\), the ratio \(\widetilde c_{s,k-1}/\widetilde c_{s,k}\le k\) follows termwise by extending functions into \(s-b\ge1\) labeled boxes, all of size at least two; the \(b=s\) term has already vanished. At \(k=s+1\) the ratio is exactly 2. This is enough for the same uniform subtraction estimate as in (9), and proves that the reversed coefficients strictly increase on the logarithmic edge for sufficiently large \(r\). The original lower edge is strictly increasing by (9), the upper edge is strictly decreasing by reversal, and the intervening positive bulk is strictly log-concave. By overlap, the full polynomial is unimodal. Its upper support index is \(N-s=s(r-1)-1\).

Finally for \(s\ge2\), the first three coefficients in (10), at \(s,s+1,s+2\), are \(1,1/2,1/6+1/8=7/24\), since only terms with zero, one or two nonsingleton boxes can contribute there. Consequently the reversed hook coefficients have leading terms \(1,r/2,7r^2/24\); their first internal determinant is \(r^2(1/4-7/24)+o(r^2)=-r^2/24+o(r^2)\). This proves the claimed eventual failure of log-concavity for every fixed \(s\ge2\) at odd lengths and gives an analytic reason not to extend Conjecture 8.2 to odd lengths.

## 7. Remaining obligations

For fixed \(s\), the eventual theorem and the finite initial range reduce Conjecture 8.2 to an effective finite problem, but a usable explicit threshold and finite closure for every \(s\) remain to be established. In particular nothing here gives a uniform bound when \(s\) grows with \(r\); that regime and mixtures of multiple nonsymmetric unimodal factors remain open. The constrained-chain lemma, edge strictness proof, and bulk comparison are independent of the earlier finite chamber certificates.
