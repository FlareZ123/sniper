# Corrected endpoint hole-mass recurrence and product-potential gauge

**Status.** The edge-deletion recurrence and pointwise transfer operator are valid. The earlier exact formula for the uniform-hole expectation of the internal edge mass omitted a disjointness condition and is false for the interval-additive hypergraph. The exact replacement and a finite counterexample are given below. The missing deterministic factor is harmless on the existing transfer range \(M=o(n^{2/3})\). For the finite-entropy product weights there is an exact vertex-product gauge and a tilted reference for the unweighted Radon–Nikodym identity. **Update A30, 11 December:** [weighted prescribed-hole enumeration and exponential nonflatness](weighted-prescribed-hole-count-agent30.md) proves that the proposed unweighted flatness under the tilted reference is false for √n(log n)^(5/2)≪m≪n, including the endpoint overlap; weighted relative flatness under the uniform balanced reference remains unresolved. The identities below remain valid.

## Setup

Let \(I=\{-r,\ldots,r\}\), \(n=2r+1\), and
\[
E=\{(a,b,c)\in I^3:a+b+c=0\}.
\]
Write the three vertex parts as \(I_A,I_B,I_C\). Let \(\lambda_e\geq0\) be edge weights with unit weighted degree at every vertex:
\[
\sum_{e\ni v}\lambda_e=1.
\]
Assume the additive hypergraph is linear and \(\lambda_{\max}\leq C/n\).

For a balanced hole triple \(S=(A,B,C)\), with \(|A|=|B|=|C|=m\) and \(\sum A+\sum B+\sum C=0\), let \(\mathcal H_m\) be the family of all such triples and \(U_m\) its uniform law. Define
\[
T(S)=\sum_{e:e\cap S=\varnothing}\lambda_e,\qquad
\Lambda(S)=\sum_{e\subseteq S}\lambda_e.
\]
Here \(e\subseteq S\) means that its three vertices lie in the corresponding three hole sets.

Let \(W(S)\) be the total \(\lambda\)-weight of matchings of size \(n-m\) on the complement of \(S\), and set
\[
W_{n-m}=\sum_{S\in\mathcal H_m}W(S),\qquad
\mu_m(S)=\frac{W(S)}{W_{n-m}}.
\]
Finally, put
\[
h_{n,m}=\frac{|\mathcal H_m|}{\binom nm^3},\qquad
B_{n,k}=\frac{(n!)^3}{(n-k)!^3\,k!\,n^{2k}},\qquad
b_{n,m}=\frac{W_{n-m}}{B_{n,n-m}h_{n,m}}.
\]

## Exact edge-deletion recurrence

For every \(S\in\mathcal H_m\),
\[
(n-m)W(S)=\sum_{e:e\cap S=\varnothing}\lambda_e W(S\cup e).
\tag{1}
\]
**Proof.** A matching \(J\) counted by \(W(S)\) has exactly \(n-m\) edges. For each \(e\in J\), deleting \(e\) gives a matching counted by \(W(S\cup e)\); the factor \(\lambda_e\) supplies the deleted edge's weight, so the resulting summand is exactly the weight of \(J\). Thus the weight of \(J\) is counted once for each of its \(n-m\) edges. This is a count of edges of \(J\), not the generally false assertion that \(\sum_{e\in J}\lambda_e=n-m\).

To obtain (2), apply (1) with a hole set \(S\in\mathcal H_{m-1}\), rather than \(\mathcal H_m\):
\[
(n-m+1)W(S)
=\sum_{e\cap S=\varnothing}\lambda_e W(S\cup e).
\]
Summing over \(S\in\mathcal H_{m-1}\) and grouping by \(S'=S\cup e\in\mathcal H_m\) gives
\[
(n-m+1)W_{n-m+1}
=\sum_{S'\in\mathcal H_m}\Lambda(S')W(S').
\]
Dividing by \(W_{n-m}\) yields
\[
\mathbb E_{\mu_m}\Lambda
=(n-m+1)\frac{W_{n-m+1}}{W_{n-m}}.
\tag{2}
\]
The index shift is essential: \(W_{n-m+1}\) sums over holes of size \(m-1\), while \(W_{n-m}\) sums over holes of size \(m\).

The pointwise transfer recurrence in [endpoint-transfer-operator-agent1.md](endpoint-transfer-operator-agent1.md) is therefore valid.

## Correct uniform-hole average: the exact double count

The exact identity is
\[
\boxed{\quad
\sum_{S\in\mathcal H_m}\Lambda(S)
=\sum_{S'\in\mathcal H_{m-1}}T(S').
\quad}
\tag{3}
\]
Indeed, both sides sum \(\lambda_e\) over pairs \((S,e)\) with \(e\subseteq S\). The bijection is
\[
(S,e)\longmapsto(S\setminus e,e).
\]
Since \(e\) has sum zero, \(S\setminus e\in\mathcal H_{m-1}\); since \(e\subseteq S\), it is disjoint from \(S\setminus e\). The inverse map is \((S',e)\mapsto(S'\cup e,e)\).

Using \(|\mathcal H_m|=\binom nm^3h_{n,m}\), (3) becomes
\[
\boxed{\quad
\mathbb E_{U_m}\Lambda
=\left(\frac{m}{n-m+1}\right)^3
\frac{h_{n,m-1}}{h_{n,m}}\,
\mathbb E_{U_{m-1}}T.
\quad}
\tag{4}
\]
This is the exact uniform-hole expectation.

The earlier A1 formula
\[
\mathbb E_{U_m}\Lambda
\stackrel{\text{not exact}}{=}
\frac{m^3}{n^2}\frac{h_{n,m-1}}{h_{n,m}}
\tag{5}
\]
replaces \(\mathbb E_{U_{m-1}}T\) by \((n-m+1)^3/n^2\), the row mass of the complete tripartite reference hypergraph. In the additive hypergraph the residual hole sets must also avoid the three vertices of the fixed edge. That disjointness is exactly the factor \(T(S')\) in (3); it cannot be discarded in an exact count.

## Corrected coefficient-ratio transfer

From (2) and the definition of \(B_{n,k}\),
\[
\frac{b_{n,m-1}}{b_{n,m}}
=\frac{n^2}{m^3}\frac{h_{n,m}}{h_{n,m-1}}\,
\mathbb E_{\mu_m}\Lambda.
\]
Combining this with (4) gives the exact averaged transfer identity
\[
\boxed{\quad
\frac{b_{n,m-1}}{b_{n,m}}
=\rho_{n,m}\,
\frac{\mathbb E_{\mu_m}\Lambda}{\mathbb E_{U_m}\Lambda},
\qquad
\rho_{n,m}
=\frac{n^2}{(n-m+1)^3}\mathbb E_{U_{m-1}}T.
\quad}
\tag{6}
\]
Thus the old formula without \(\rho_{n,m}\) is valid only when the average available edge mass under \(U_{m-1}\) equals the complete-tripartite value \((n-m+1)^3/n^2\).

The correction is controlled on the transfer range. For a hole triple \(S\) of size \(q\), inclusion-exclusion and the unit row sums give
\[
T(S)=n-3q+P_2(S)-\Lambda(S),
\]
where \(P_2(S)\) is the sum of \(\lambda_e\) over the three types of cross-part pairs contained in \(S\). Linearity and \(\lambda_{\max}\leq C/n\) imply
\[
0\leq P_2(S)\leq \frac{3Cq^2}{n},
\qquad
0\leq\Lambda(S)\leq\frac{Cq^2}{n}.
\]
Since
\[
T_0(q):=\frac{(n-q)^3}{n^2}
=n-3q+\frac{3q^2}{n}-\frac{q^3}{n^2},
\]
we obtain, uniformly for \(q\leq n/2\),
\[
\left|\frac{T(S)}{T_0(q)}-1\right|
=O_C\!\left(\frac{q^2}{n^2}\right).
\]
Taking \(q=m-1\) in (6) yields
\[
\rho_{n,m}=1+O_C(m^2/n^2).
\]
Therefore
\[
\prod_{m\leq M}\rho_{n,m}
=\exp\!\left(O_C(M^3/n^2)\right)=1+o(1)
\quad\text{when }M=o(n^{2/3}).
\tag{7}
\]

For the first nontrivial level there is an exact simplification. Since \(U_1\) is uniform on the \(|E|=(3n^2+1)/4\) additive edges and \(T(e)=n-3+2\lambda_e\) by linearity,
\[
\mathbb E_{U_1}T=n-3+\frac{2n}{|E|}
=\frac{3(n-1)^3}{3n^2+1}.
\]
Hence
\[
\boxed{\rho_{n,2}=\frac{3n^2}{3n^2+1}.}
\tag{8}
\]
This agrees with the exact \(n=5\) calculation below.

## Exact counterexample to (5) in the interval-additive model

Take \(n=5\), \(I=\{-2,-1,0,1,2\}\), and use the positive rational unit-degree weights from [exact-incidence-spectrum-agent11.md](exact-incidence-spectrum-agent11.md). Their edge orbits and weights are:
| Absolute-value orbit | Number of edges | Weight |
|---|---:|---:|
| \((0,0,0)\) | 1 | \(1/45\) |
| \((0,1,1)\) | 6 | \(43/270\) |
| \((0,2,2)\) | 6 | \(89/270\) |
| \((1,1,2)\) | 6 | \(46/135\) |

Every vertex has weighted degree one and \(\sum_e\lambda_e=5\). Direct exact enumeration gives
\[
|\mathcal H_1|=19,\qquad |\mathcal H_2|=128,
\qquad h_{5,1}=\frac{19}{125},\qquad h_{5,2}=\frac{16}{125}.
\]
For \(S=e\in\mathcal H_1\), linearity gives
\[
T(e)=5-3+2\lambda_e=2+2\lambda_e:
\]
the total weight of edges meeting \(e\) is \(3-2\lambda_e\), because \(e\) is counted three times in the sum of its vertex degrees and every other intersecting edge is counted once. Hence
\[
\mathbb E_{U_1}T=2+\frac{2\cdot5}{19}=\frac{48}{19}.
\]
The exact double count (3) now gives
\[
\mathbb E_{U_2}\Lambda
=\frac{19}{128}\frac{48}{19}
=\frac38.
\]
But (5) predicts
\[
\frac{2^3}{5^2}\frac{h_{5,1}}{h_{5,2}}
=\frac{8}{25}\frac{19}{16}
=\frac{19}{50}\ne\frac38.
\]
The discrepancy is exactly \(-1/200\). This is an exact finite counterexample using positive weights in the target interval-additive hypergraph, not a floating-point observation. The reproducible checker is [endpoint_uniform_reference_check_agent73.py](../sims/endpoint_uniform_reference_check_agent73.py).

## Exact product-potential gauge

The finite-entropy optimizer used in the pressure analysis has product-form weights; more generally suppose
\[
\lambda_{abc}=\frac{x_a y_b z_c}{n}
\quad\text{for every }(a,b,c)\in E.
\]
For any matching \(M\) on the complement of \(S=(A,B,C)\), every remaining vertex is used exactly once, so
\[
\prod_{e\in M}\lambda_e
=n^{-(n-m)}
\prod_{a\notin A}x_a
\prod_{b\notin B}y_b
\prod_{c\notin C}z_c.
\]
This weight is independent of the matching. If \(N(S)\) is the unweighted number of completions and
\[
K_n=n^{-n}\Big(\prod_{a\in I}x_a\Big)
          \Big(\prod_{b\in I}y_b\Big)
          \Big(\prod_{c\in I}z_c\Big),
\qquad
\Gamma(S)=
\prod_{a\in A}x_a^{-1}
\prod_{b\in B}y_b^{-1}
\prod_{c\in C}z_c^{-1},
\]
then the exact factorization is
\[
\boxed{W(S)=K_n n^m\Gamma(S)N(S).}
\tag{9}
\]

Define the tilted reference law
\[
\nu_m(S)=\frac{\Gamma(S)}{Z^\Gamma_{n,m}},
\qquad
Z^\Gamma_{n,m}=\sum_{S'\in\mathcal H_m}\Gamma(S').
\]
Then
\[
W_{n-m}=K_n n^m Z^\Gamma_{n,m}\,\mathbb E_{\nu_m}N,
\qquad
\boxed{\frac{d\mu_m}{d\nu_m}(S)
=\frac{N(S)}{\mathbb E_{\nu_m}N}.}
\tag{10}
\]
Thus the product-potential gauge is explicit: \(\nu_m\) is the reference that cancels the vertex product in this exact identity, not a claim that it approximates \(\mu_m\). For the actual central optimizer, A30 proves in the mesoscopic overlap that \(N/\mathbb E_{\nu_m}N\) tends to zero exponentially in \(\nu_m\)-probability, while \(\log(d\mu_m/dU_m)=o(m)\) uniformly. See the [new count and exact divergence rates](weighted-prescribed-hole-count-agent30.md), Theorems A–B. This rules out the proposed unweighted flatness; it does not prove or disprove weighted relative flatness.

The same gauge also removes the edge weights from the pointwise deletion recurrence. Substituting (9) into (1) and using
\[
\lambda_{abc}\Gamma(S\cup\{a,b,c\})=\Gamma(S)/n
\]
gives the exact unweighted recurrence
\[
\boxed{(n-m)N(S)=
\sum_{e:e\cap S=\varnothing}N(S\cup e).}
\tag{11}
\]
This is a second, gauge-normalized transfer route. Its available-edge count is unweighted, so it is not the same row kernel as the \(\lambda\)-weighted transfer in (1). Any averaging proof using (11) must control this new row kernel and the actual nonflat completion tilt; in the mesoscopic overlap it cannot assume near-constancy under \(\nu_m\).

The uniform-hole correction (4) and the product gauge (9) address different issues. Formula (4) repairs the exact averaging under \(U_m\) for any unit-degree weights. Formula (9) identifies the natural tilted reference for the product-form optimizer.

## Weighted subset-sum normalizer under the product gauge

For the three parts write \(g^{(1)}_a=x_a^{-1}\), \(g^{(2)}_b=y_b^{-1}\), and \(g^{(3)}_c=z_c^{-1}\). Put
\[
e_m(g^{(j)})=\sum_{\substack{A\subseteq I_n\\|A|=m}}\prod_{a\in A}g^{(j)}_a.
\]
The reference normalizer \(Z^\Gamma_{n,m}=\sum_{S\in\mathcal H_m}\Gamma(S)\) has the exact coefficient and Fourier representations
\[
Z^\Gamma_{n,m}
=[u^mv^mw^mt^0]\prod_{a\in I_n}(1+u g^{(1)}_a t^a)
\prod_{b\in I_n}(1+v g^{(2)}_b t^b)
\prod_{c\in I_n}(1+w g^{(3)}_c t^c)
\]
\[
=\frac1{2\pi}\int_{-\pi}^{\pi}
\prod_{j=1}^3
\left([z^m]\prod_{a\in I_n}(1+z g^{(j)}_a e^{ia\theta})\right)d\theta.
\tag{10}
\]
Equivalently, if \(A_1,A_2,A_3\) are independent random \(m\)-subsets with
\[
\Pr(A_j=A)=\frac{\prod_{a\in A}g^{(j)}_a}{e_m(g^{(j)})},
\]
then
\[
Z^\Gamma_{n,m}=\left(\prod_{j=1}^3 e_m(g^{(j)})\right)
\Pr\left(\sum_{j=1}^3\sum_{a\in A_j}a=0\right).
\]
Thus the product gauge is a conditioned product of three weighted fixed-size subset laws, not an opaque \(3m\)-dimensional sum.

**Sparse weighted-hole local limit.** Suppose each \(g^{(j)}_a\) is even in \(a\) and satisfies \(0<c\leq g^{(j)}_a\leq C<\infty\), with \(c,C\) fixed. If \(m\to\infty\) and \(m=o(n)\), define
\[
\sigma_{j,n}^2=\frac{\sum_{a\in I_n}a^2g^{(j)}_a}{\sum_{a\in I_n}g^{(j)}_a}.
\]
Uniformly over these weight arrays,
\[
\Pr\left(\sum_{j=1}^3\sum_{a\in A_j}a=0\right)
=\frac{1+o(1)}
{\sqrt{2\pi m(\sigma_{1,n}^2+\sigma_{2,n}^2+\sigma_{3,n}^2)}}.
\tag{11}
\]

**Proof.** For each part choose \(\tau_j>0\) so that
\[
q_{j,a}=\frac{\tau_jg^{(j)}_a}{1+\tau_jg^{(j)}_a},
\qquad \sum_aq_{j,a}=m.
\]
Since \(g^{(j)}_a\in[c,C]\) and \(m=o(n)\), \(\tau_j\asymp m/n\) and
\[
q_{j,a}=\frac{m g^{(j)}_a}{\sum_i g^{(j)}_i}\left(1+O(m/n)\right)
\]
uniformly. Let \(X_{j,a}\) be independent Bernoulli variables with these parameters, \(N_j=\sum_aX_{j,a}\), and \(L=\sum_{j,a}aX_{j,a}\). Conditional on \(N_j=m\), the selected set in part \(j\) has exactly the displayed weighted \(m\)-subset law.

The vector \((N_1,N_2,N_3,L)\) has mean \((m,m,m,0)\) and diagonal covariance matrix: evenness makes every \(\operatorname{Cov}(N_j,L)\) vanish. Its diagonal entries are
\[
v_j=\sum_aq_{j,a}(1-q_{j,a})=m(1+O(m/n)),
\]
\[
v_L=\sum_{j,a}a^2q_{j,a}(1-q_{j,a})
=m\sum_j\sigma_{j,n}^2\left(1+O(m/n)\right).
\]
The lattice span is one: the Bernoulli increments \((e_j,0)\) and \((e_j,1)\), supplied by labels \(0\) and \(1\), generate \(\mathbb Z^4\). For completeness, the characteristic function obeys
\[
|\Phi(\mathbf t,\theta)|
\leq \exp\left(-c_1\frac mn
\sum_{j=1}^3\sum_{a=-r}^r(1-\cos(t_j+a\theta))\right).
\]
For \(|\theta|\leq c_0/n\), the inner sum is bounded below by
\(c_2n(\|t_j\|_{2\pi}^2+n^2\theta^2)\); for \(|\theta|\geq c_0/n\), it is at least \(c_2n\), uniformly in \(t_j\). For \(m\ge n^{1/4}\) the exterior bound is negligible on the local-mass scale \(1/(nm^2)\), so only the Gaussian neighborhood
\(t_j=O(m^{-1/2})\), \(\theta=O((n\sqrt m)^{-1})\) contributes. On that neighborhood the largest standardized Bernoulli increment is \(O(m^{-1/2})\), so Fourier inversion gives the four-dimensional lattice local limit
\[
\Pr(N_1=N_2=N_3=m,L=0)
=\frac{1+o(1)}{(2\pi)^2\sqrt{v_1v_2v_3v_L}}.
\]
The one-dimensional local limits give
\(\Pr(N_j=m)=(1+o(1))/\sqrt{2\pi v_j}\). Dividing by their product and substituting \(v_L\) proves (11). All estimates depend only on \(c,C\). For \(m<n^{1/4}\), the preceding exterior estimate alone does not justify the relative local limit for arbitrarily slowly growing \(m\). The [A30 proof, Section 4](weighted-prescribed-hole-count-agent30.md#4-a-uniform-weighted-balanced-subset-local-limit), supplies the remaining range: sample IID from the bounded even weights, use a uniform outer-arc gap together with Parseval to gain the missing \(1/n\) factor, and bound collision probability conditional on balance by \(O(m^2/n)\) using an unaffected independent tag's local point-mass upper bound. This completes the stated uniformity for every \(m\to\infty\), \(m=o(n)\).

For the finite entropy optimizer in [finite-central-entropy-agent73.md](finite-central-entropy-agent73.md), the three potentials coincide: \(x_a=y_a=z_a=b_a\), where \(b_a\) is positive, even, uniformly bounded above and below, and
\[
\log b_a=u(2a/n)+O(n^{-2})
\]
uniformly in \(a\); see also [central-optimizer-and-ldp-agent47.md](central-optimizer-and-ldp-agent47.md). Put \(g_a=b_a^{-1}\) and
\[
\kappa=\frac{\int_{-1}^1x^2e^{-u(x)}\,dx}
{\int_{-1}^1e^{-u(x)}\,dx}.
\]
Riemann sums give \(\sigma_n^2=(n^2/4)\kappa(1+o(1))\). Therefore, for \(m\to\infty\), \(m=o(n)\),
\[
\boxed{\quad
Z^\Gamma_{n,m}
=\frac{e_m(g)^3}{n\sqrt{3\pi\kappa m/2}}(1+o(1)).
\quad}
\tag{12}
\]
The remaining elementary-symmetric coefficient also has a one-dimensional saddlepoint. Choose \(\tau>0\) with
\(\sum_a\tau g_a/(1+\tau g_a)=m\), put \(q_a=\tau g_a/(1+\tau g_a)\), and \(v=\sum_aq_a(1-q_a)\). The binomial local limit gives
\[
e_m(g)=\frac{\prod_a(1+\tau g_a)}
{\tau^m\sqrt{2\pi v}}(1+o(1)),
\qquad v=m(1+O(m/n)).
\]
Combining with (12),
\[
Z^\Gamma_{n,m}
=\frac{\tau^{-3m}\prod_a(1+\tau g_a)^3}
{(2\pi)^2v^{3/2}\sqrt{3m\sigma_n^2}}(1+o(1)).
\tag{13}
\]
This is a four-constraint saddlepoint (three cardinalities and one total label sum). It applies throughout the \(m=o(n^{2/3})\) transfer window and, more generally, for every \(m\to\infty\), \(m=o(n)\).

This resolves the reference normalizer. Under \(\nu_m\), the law is the product of the three weighted subset laws conditioned on total sum zero. The [A30 weighted count theorem](weighted-prescribed-hole-count-agent30.md) now additionally shows that the normalized unweighted completion count is exponentially nonflat throughout the mesoscopic overlap; its exact KL, Rényi and Chernoff separation rates are determined by the one-label inverse potential. Relative weighted partition control on the actual planted/transfer stratum remains open.

## Scope of the flatness hypothesis

The row-marginal, linearity, and \(\lambda_{\max}=O(1/n)\) assumptions alone do not imply uniform flatness of \(W(S)\). For example, take two disjoint components, each the group-table hypergraph on \(\mathbb Z/q\mathbb Z\), with \(q\geq5\) an odd prime and edges \(a+b+c=0\pmod q\). Put \(\lambda_e=1/q\). Each vertex has weighted degree one, every pair of vertices lies in at most one edge, and \(\lambda_{\max}=1/q=2/n\) for the union with \(n=2q\) vertices per part. A hole triple consisting of one edge in one component has a positive completion count: every edge lies in a transversal, for instance by the affine permutations \(b(a)=b_0+(a-a_0)\), \(c(a)=-a-b(a)\), and the other component has a transversal too. In contrast, if the three holes are split across the two components, the remaining vertex counts in each component are unequal across parts, so no matching exists and \(W(S)=0\). Thus uniform flatness needs genuinely model-specific mixing/connectedness input; it cannot be deduced from the abstract row-marginal hypotheses alone. This example is an obstruction to the generic lemma, not a counterexample to the interval-additive model.

## Current conclusion and next proof obligation

1. The exact edge-deletion recurrence (1) and the pointwise transfer operator are valid.
2. The exact uniform-hole average and coefficient-ratio transfer are (4) and (6), not (5).
3. The deterministic factor \(\rho_{n,m}\) is \(1+O_C(m^2/n^2)\), so its cumulative contribution is negligible for \(M=o(n^{2/3})\).
4. For product-form entropy weights, the exact reference is the vertex-product-tilted law \(\nu_m\); its normalizer is now given by the exact Fourier formula and sparse local limit (10)–(13).
5. A30 disproves near-constancy of \(N/\mathbb E_{\nu_m}N\) in the mesoscopic endpoint overlap (the exact RN identity remains valid), and proves a uniform order-\(m\) weighted logarithmic count. [Planted-hole separation](planted-hole-separation-agent30.md) shows that the actual transfer expectation is a rare-stratum cross-likelihood. The remaining task is order-one control of the **weighted** residual integer partition on that stratum; neither scalar normalization nor the unweighted product-gauge flatness route supplies it.

No endpoint asymptotic or new complete solution is claimed here.
