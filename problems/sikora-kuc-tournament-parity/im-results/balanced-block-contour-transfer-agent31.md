# Conditional profile balance and small-block contour smoothing at the natural defect scale

Agent 31, 2026-12-15 UTC, #6610. Author-level partial theorem, not an unrestricted solution. This connects the exact two-parity profiled resonance in [A31](probed-oriented-profile-resonance-agent31.md) to actual count smoothing for any positive covered mass. The analytic input is A5's pointwise reversible contour [exact blob c13635fb185384427069cd023dc5bd8ce53fb828](reversible-pointwise-contour-agent5.md) and A92's diffuse Bernoulli endpoint theorem C [exact blob f8a630de518b265b25264d0dee851fea30e783f1](bernoulli-xor-antitwins-agent92.md). The latter lets us coarsen ranks into small blocks, with arbitrary internal orientations and no exact full-profile balance. Both analytic inputs are author-level proofs in the repository; our application does not assert independent verification of them.

## 1. Setting and conclusions

Let \((X,p)\) be a standard probability space, \(\mu=mp\), and \(s:X^2\to[-1,1]\) an antisymmetric tournament kernel, with independent realized sign orientations of distinct sampled vertices. For a fixed unary target \(u:X\to\{-1,1\}\), let \(E_n(u)\) require that every realized row product in the \(n\)-sample equal \(u\) at that vertex. Write
\[
 b_m=2^m\Pr(E_m(u)),\qquad W=2^N1_{E_N(u)},\quad N\sim{\rm Pois}(m).
\]
Targets are fixed functions of labels, not of \(N\). An event on the Poisson experiment can also be interpreted conditionally on \(N=m\) to define its contribution to \(b_m\).

Here are three results.

**A. Exact balanced profiles.** Suppose a fixed region \(Q\), with \(\mu(Q)\ge w_0m>0\), admits a measurable profile \(a(x)\) such that the internal orientation law on \(Q^2\) depends only on \(a(x),a(x')\), the exterior orientation law depends only on \(a(x)\) and the outside label, and the unary sign is a fair coin conditional on \(a(x)\) under normalized \(\mu|_Q\). Then \(b_m\le C(w_0)\), with completely arbitrary exterior profile rank and no optimizer assumption. More generally, any submeasure of positive fixed proportional mass with these properties suffices: mark its membership independently at each sampled label via its Radon--Nikodym density, and absorb unselected labels into the exterior, preserving their profiles and orientation law. In particular full row-profile balance (with the row map as \(a\)) suffices, as does the exact balanced doubling extension of the preceding A31 theorem. The majority restriction is unnecessary.

**B. Adaptive small-block balance.** Fix \(w_0>0\). There are \(\eta=\eta(w_0)>0,\epsilon=\epsilon(w_0)>0,C=C(w_0)<\infty\) such that the following holds for every \(m\). Let \(Q=\bigsqcup_{i=1}^k Q_i\), with total rate \(a=\mu(Q)\ge w_0m\) and every block rate \(\lambda_i\le\eta\). Internal kernels of the blocks are arbitrary. Between distinct blocks the arcs are deterministic homogeneous (the sign may depend arbitrarily on the two block indices). All block-to-exterior interfaces and exterior internal arcs may be arbitrary. Put \(U=X\setminus Q\).

For an actual exterior Poisson list \(Y=(y_1,\dots,y_h)\), augment each possible \(Q_i\) label by its independently realized vector \(\xi_Y(x)=(s(y_j,x))_{j=1}^h\) of signs toward these anchors. Let \(\nu^Y_{i,+},\nu^Y_{i,-}\) be the finite measures on the binary signature space obtained from \(\mu|_{Q_i}\) and these independent edge realizations, restricted to unary sign \(+1,-1\), respectively. Define the unbalanced rate
\[
 d(Y)=\sum_i \|\nu^Y_{i,+}-\nu^Y_{i,-}\|_{\rm var},
 \tag{1}
\]
where the norm is the full total variation mass of a signed measure (no factor \(1/2\)). For *any* event \(G\) measurable in the exterior list and its internal arcs on which \(d(Y)\le\epsilon m\),
\[
 \mathbb E[W1_{\{N=m\}}1_G]\le C/\sqrt m.
 \tag{2}
\]
In particular the central normalized contribution from this good set is bounded, irrespective of how rare or success-biased the exterior list is. We do not condition on the successful label law. Crucially \(\eta,\epsilon,C\) are independent of the total exterior degree, number of blocks and signature dimension. The theorem allows arbitrary unary variation within a block and arbitrary internal edges; it need not have exact same-rank opposite-mark mates.

**C. Robust matched coarse profiles.** In B, suppose deterministic exterior interfaces and, for each block, a finite positive coupling \(\pi_i\) from a submeasure of its positive-unary labels to a submeasure of its negative-unary labels; both marginal measures are dominated by the corresponding restrictions of \(\mu|_{Q_i}\). Define
\[
 d_0=a-2\sum_i\pi_i(Q_i^+\times Q_i^-),\quad
 f(y)=2\sum_i\int 1_{\{s(y,x_+)\ne s(y,x_-)\}}\,d\pi_i.
 \tag{3}
\]
If \(d_0\le \epsilon m/2,\ \int_U f\,d\mu\le\epsilon m/[4(e-1)]\), and \(f\le B\) a.e. on \(U\), then
\[
 b_m\le C+C'\sqrt m\exp[-\epsilon m/(4(1+B))].
 \tag{4}
\]
The admissible total mismatch coefficient and block rate cutoff do not depend on \(B\). Thus every fixed \(B\) suffices; even \(B=o(m/\log m)\) is allowed. In normalized \(p\) coordinates, the integral hypothesis is an \(O(\epsilon/m)\) exterior pair mismatch budget, not \(O(1/m^2)\). The construction tolerates arbitrary within-block kernel error, but requires exact homogeneous interfaces between blocks; it does not pretend that arbitrary dispersed errors *between* blocks are small.

There is also a shared-exception version in Section 6, with a cutoff-relative error budget and a precise conditional matching hypothesis.

## 2. Two weighted identities

For every finite nonnegative intensity measure \(\sigma\), on the Poisson experiment with that measure and the same unary target,
\[
 0\le \mathbb E_\sigma W\le\sqrt2.
 \tag{5}
\]
Indeed expand the product of factors \(1+u(x_i)\prod_{j\ne i}s_{ij}\), where \(s_{ij}\) are the realized signs. If the selected factor set has size \(j\), its mutual sign factors contribute \((-1)^{j(j-1)/2}\). Conditional on the unselected Poisson list \(D\), independence of edges and labels makes the integrated selected factor equal to \(\Phi(D)^j\), with \(\Phi(D)=\int u(x)\prod_{y\in D}s(x,y)d\sigma(x)\) using the mean kernel. Splitting the Poisson factorials and summing \(j\) gives \(\mathbb E(\cos\Phi+\sin\Phi)\le\sqrt2\). Absolute convergence follows from \(|\Phi|\le\sigma(X)\). This is the A46 unary weighted Poisson identity, valid also after adding independent label marks.

For any measurable \(g\ge0\) with \(\int g\,d\sigma<\infty\), changing intensity gives
\[
 \mathbb E_\sigma[W\prod_{x\ {\rm sampled}}g(x)]
 \le \sqrt2\exp\left(\int(g-1)d\sigma\right).
 \tag{6}
\]
This follows from the Poisson expansion, including when \(g=0\) on a set. In particular, if \(R_Q\) is the actual count in a deterministic region of rate \(a\), (6) at \(g=e^{-1}\) there gives
\[
 \mathbb E[W1_{R_Q<a/2}]
 \le\sqrt2\exp[-(1/2-e^{-1})a].
 \tag{7}
\]
Finally \(\mathbb E[W1_{N=m}]=\Pr({\rm Pois}(m)=m)b_m\), and this Poisson mass is at least \(c/\sqrt m\) for an absolute \(c>0\).

## 3. Exact balanced-profile smoothing (A)

Condition on the exterior list and its internal edges, of count \(h\). Independently sample the \(Q\) profiles and all edges that depend on them (if the kernel is stochastic, use independent edge randomness). By conditional fairness of the unary labels, the probability of satisfying all \(Q\) constraints, given these profiles and edges, is precisely \(2^{-R}\), where \(R\) is the \(Q\) count. The required marks are specified independently by the realized row products; no assumption on internal parity feasibility is needed because the unary marks, not the orientations, are random. After integrating the fair signs, the weight is exactly \(2^h1_{\{\text{exterior constraints}\}}\). A count-\(R\) \(Q\) sample contributes \(R\) iid signature marks in \(\mathbb F_2^h\). The exterior constraints prescribe one fixed XOR endpoint \(x\) (the bits from the exterior internal edges and fixed exterior target). This is a compound Poisson walk with rate \(a\) and symmetric convolution matrix \(P\) on the finite group.

For completeness the assumption about orientation laws on profiles is important: without it a fair sign given a coarse profile need not be independent of the realized row products. If full row-profile equality is used on a standard probability space, the kernel factors measurably through those profiles: it is measurable in the profile sigma-algebra in its first coordinate, and by antisymmetry in its second; the two coordinate conditional expectation projections commute, yielding measurability on their product. For the transitive doubling of A31 this factorization is immediate from the common rank and matching exterior row profile. If a dominated submeasure is selected via independent auxiliary labels, this same factorization guarantees the needed independence from the leftover labels in the original region.

At \(N=m\), let \(n=m-h\). Discard \(n<a/2\) by (7). For \(n\ge a/2\), endpoints with \(p_x=\Pr_a(X=x)<e^{-2m}\) contribute at most \(2^h p_x\le e^{-(2-\log2)m}\) to the conditional central expectation. Otherwise \(F(a)=e^a p_x\ge e^{-2m}\ge e^{-Dn}\), \(D=4/w_0\), for the matrix element \(F(z)=(\exp(zP))_{x,0}\). A5's pointwise reversible contour theorem gives
\[
 \Pr_a(R=n,X=x)\le \frac{C_D}{\sqrt n}\Pr_a(X=x).
\]
Integrate with the factor \(2^h\) over the exterior data. The corresponding *unrestricted* conditional endpoint masses integrate to \(\mathbb E W\le\sqrt2\), not to a potentially exponential bound. Thus the retained central expectation is at most \(C(w_0)/\sqrt m\), and the discarded parts exponentially small. This proves A.

The statement is different from the internally fair-edge hypothesis of A5's tournament application: conditional fairness of unary **marks** gives exact cancellation of \(2^R\) with no assumption that the internal orientations are fair. It also applies on atomless full-profile fibres, not just finite discrete anti-twin pairs. The exact two-parity resonance theorem of A31 now forces the count bound whenever a linear mass of cores has the corresponding exact resonance (simultaneous partner extensions are disjoint).

## 4. Adaptive coarse blocks (B)

We give the parameter choices in an order independent of the exterior degree.

Let \(\rho=w_0/8\) and \(c_*=2+\log2\). Choose \(t>0\) with \(t\rho\ge4c_*\). Choose \(\epsilon>0\) small enough that \(\epsilon(e^t-1)\le c_*\). Choose \(\eta\le1\) small enough that
\[
 \tfrac12 e^{2t+e^t}\eta\le c_*.
 \tag{8}
\]
Additional restrictions on \(\eta\) below only depend on \(w_0\).

Fix \(Y\) and its internal arcs. For each block use the common submeasure
\(\omega_i^Y=\nu^Y_{i,+}\wedge\nu^Y_{i,-}\) (pointwise minimum on the finite binary signature space). A submeasure of the block law of rate \(a_i=2\omega_i^Y(\{-1,1\}^h)\) has a fair unary sign given its signature; select it by independent auxiliary thinning, and call these labels *fair*. The complementary labels have total rate \(d(Y)=\sum(\lambda_i-a_i)\). Conditional on \(Y\), Poisson marking/splitting gives independent fair and nonfair lists in each block. This augmentation leaves the joint sampled tournament and unary targets unchanged.

Let \(D_2=\sum_i N_i1_{\{N_i\ge2\}}\), where \(N_i\) is the original block count. The unconditioned \(N_i\) are independent Poisson of rates \(\lambda_i\le\eta\). For any such rate,
\[
 \mathbb E e^{t N_i1_{N_i\ge2}}
 \le 1+\sum_{j\ge2}(e^t\lambda_i)^j/j!
 \le \exp(\tfrac12 e^{2t+e^t}\lambda_i^2).
\]
As \(\sum\lambda_i^2\le\eta m\), (8) yields
\(\Pr(D_2\ge\rho m)\le e^{-3c_*m}\).
Let \(D_1\) be the total number of nonfair labels. Given \(Y\in G\), it has Poisson mean \(d(Y)\le\epsilon m\). Hence
\(\Pr(G,D_1\ge\rho m)\le e^{-3c_*m}\).
Both estimates hold under the ordinary unweighted experiment; multiplied by \(2^m\), they still bound the respective central weighted contributions exponentially. This avoids applying an unjustified intensity tilt to a region adaptively depending on \(Y\).

In the remaining central outcomes, (7) lets us assume total block occupancy \(R_Q\ge a/2\ge w_0m/2\). Then at least \(w_0m/4\) actual block labels are fair singleton occupants in blocks with no nonfair labels: subtract all labels from multiply occupied blocks (at most \(D_2\)) and all nonfair labels (at most \(D_1\)).

Here is the conditional exposure that preserves independence:
1. Reveal all nonfair lists and their labels, and all fair lists in blocks with any nonfair label.
2. In each remaining block reveal whether its fair count is \(\le1\). If it is \(\ge2\), reveal its entire fair list.
3. For each block with no nonfair labels and fair count \(\le1\), pre-sample one independent fair candidate signature with law \(\omega_i^Y/\omega_i^Y(\{-1,1\}^h)\), whenever \(a_i>0\). Generate the candidate's actual label conditional on its signature and unary sign if/when needed; its unary sign remains a hidden fair coin. If \(a_i=0\) omit it.

All these choices are conditional on \(Y\), and fair counts of the surviving candidate blocks have independent Bernoulli law of odds \(a_i\), since a Poisson variable of rate \(a_i\) conditioned to be \(\le1\) has these odds. Candidate signatures are independent of those counts, also for the empty blocks. The exposed labels (outside \(Q\), or in frozen blocks) have some count \(l\); their realized internal edges can all be exposed. A selected candidate has no other sampled point in its own block, hence its internal same-block edges are irrelevant. Its arcs to frozen blocks and other candidates are fixed by the homogeneous interblock signs, and arcs to the exterior are its exposed signature. Thus each selected candidate has exactly one required unary sign, independent of all candidate sign randomness. Integrating their hidden fair signs cancels \(2^n\) for \(n\) selected candidates. All constraints on the \(l\) exposed vertices are now a single affine XOR target in \(\mathbb F_2^l\) for the subset of selected candidates. In particular nothing nonlinear involving a hidden unary sign remains in this target: all arcs used for it were revealed independently of those signs.

Given this exposure, the conditional weighted expectation is exactly \(2^l p_x\), where \(p_x\) is the probability of the target XOR endpoint for independent Bernoulli inclusions with odds \(q_i=a_i\); the conditional central expectation is \(2^l\Pr(R=m-l,X=x)\). Restricting to the good central outcomes above can only reduce the latter expectation, and on them \(n=m-l\ge w_0m/4\). It is not necessary to condition the Bernoulli law on those outcomes. The reveal includes \(G\); all conditional estimates hold on its data.

Use the finite symmetric nonnegative involution matrices \(T_i\) of translation by the candidate signature in the endpoint group, so
\[
 F(z)=(\prod_i(I+z q_i T_i))_{x,0},
 \quad F(1)=p_x\prod_i(1+q_i),\quad
 \Pr(R=n\mid X=x)=[z^n]F/F(1).
\]
If \(p_x<e^{-2m}\), the conditional central contribution is at most \(2^l e^{-2m}\le e^{-(2-\log2)m}\) (only \(l\le m\) can contribute). Otherwise \(F(1)\ge e^{-2m}\ge e^{-Dn}\), \(D=8/w_0\). Put \(L=2D+8\) and further choose
\[
 \eta\le\min\left(\tfrac18,\frac1{4\sqrt L},\frac{w_0e^{-L}}{160}\right).
 \tag{9}
\]
Then \(\max q_i\le\eta\), and \(\sum q_i^2\le\eta m\le n e^{-L}/40\), since \(\sum q_i\le m\). These are precisely the diffuseness requirements of A92 theorem C with point vectors of norm one. It gives
\[
 2^l\Pr(R=n,X=x)\le C(w_0)m^{-1/2}2^l p_x .
\]
Integrating over all exposure data uses the exact weighted mass \(\mathbb E W\le\sqrt2\) from (5), even though the balance split was adaptive. Add the central tails controlled above and (7). This proves (2). All constants can be enlarged to cover small \(m\) (or directly use the displayed exponential bounds).

The proof does not suppose that the fair labels form a deterministic subset of \(X\) independent of the exterior, nor that the successful actual sample has typical residual distribution. The rare-endpoint truncation and the central multiply-occupied and nonfair count tails are essential. In particular the Bernoulli contour is not invoked at a superexponentially rare endpoint or for non-diffuse odds.

## 5. Natural-scale robustness (C)

For a fixed exterior list \(Y\), restrict each pair coupling \(\pi_i\) to pairs with equal entire signatures to \(Y\). The two projected marginals of this restricted coupling give a common submeasure of \(\nu^Y_{i,+},\nu^Y_{i,-}\). The union bound on pairs whose signatures differ gives the deterministic estimate
\[
 d(Y)\le d_0+\sum_{y\in Y} f(y).
 \tag{10}
\]
The normalization in (3) counts the two labels of each lost pair. In particular we need neither identical entire exterior profiles nor any uniform bound on the number of signatures. Set \(t_B=1/(1+B)\); since \(t_B f\le1\), \(e^{t_B f}-1\le(e-1)t_B f\). On \(d(Y)>\epsilon m\) and \(d_0\le\epsilon m/2\), (6) applied to \(g(y)=\exp(t_B f(y))\) on the exterior, \(g=1\) on \(Q\), yields
\[
 \mathbb E[W1_{\{d(Y)>\epsilon m\}}]
 \le \sqrt2\exp\left[-t_B\epsilon m/2
                +(e-1)t_B\int_U f\,d\mu\right]
 \le\sqrt2 e^{-\epsilon m/[4(1+B)]}.
 \tag{11}
\]
There is no success-marginal estimate in (11). The good central contribution is (2); divide the sum by the central Poisson mass to obtain (4).

For transitive homogeneous-inter-core regions, subdivide their normalized rank intervals into finitely many contiguous blocks of rates \(\le\eta(w_0)\). Between these blocks all arcs are deterministic homogeneous, even if original cores are not mutually in one global order. Arbitrary internal kernel modifications on the *small blocks* are permitted. Opposite-sign pair transport only needs to match within the same rank block. Thus exact full-profile matching can be relaxed to coarse rank equality, small total exterior discrepancy at the natural scale, and a fixed (arbitrarily large) bound on its incoming degree. This gives a concrete sufficient count-smoothing extraction criterion in the formerly threshold-rich regime. The prior exact resonance theorem gives it with zero discrepancy and zero unbalanced mass.

## 6. Shared actual markers: compatible relative budget

Let the exterior split deterministically as \(U=H\sqcup L_{\rm light}\), with completely arbitrary deterministic interfaces to \(H\), and let \(Y_H\) be its actual Poisson list. The event \(G_H\) may be an arbitrary measurable set of high-list data. Suppose that for each such list in \(G_H\) there is a measurably chosen coupling \(\pi_i^{Y_H}\) within each small block, between opposite original unary signs, whose pairs have **equal signatures to all of \(Y_H\)**. Assume uniformly on \(G_H\)
\[
 d_0(Y_H)\le\epsilon m/2,\quad
 \int_{L_{\rm light}} f_{Y_H}\,d\mu\le\epsilon m/[4(e-1)],
 \quad f_{Y_H}\le B
 \tag{12}
\]
where \(f_{Y_H}\) is the mismatch function (3) against the light exterior. The pair couplings may depend on the high list; no full-profile matching to unobserved high markers is required. Then the central normalized contribution from \(G_H\) is bounded by
\[
 C+C'\sqrt m\exp\left[\mu(H)-\epsilon m/(4(1+B))\right].
 \tag{13}
\]
In particular the shared high region can have rate up to \(\epsilon m/[8(1+B)]\) with an exponentially small error. These constants depend only on the fixed covered fraction \(w_0\), not on the eventual cutoff \(B\).

To prove this, condition on the high list and its internal arcs. On the complement, each actual vertex has the modified fixed unary target \(u_H(x)=u(x)\prod_{y\in Y_H}s(x,y)\). Dropping high-vertex constraints bounds the full weight by \(2^{|Y_H|}W_{X\setminus H}(u_H)\). The pair couplings match high signatures, so (10) holds with \(d(Y)\) the imbalance of the *full* actual exterior signature, and the sum over light anchors only. Apply (6) on the complement, now to the fixed conditional function \(f_{Y_H}\); (12) proves (11) for this complement weight. Multiplying by \(2^{|Y_H|}\) and integrating the original high Poisson law costs exactly \(\mathbb E2^{|Y_H|}=e^{\mu(H)}\). On the good full-profile event \(d(Y)\le\epsilon m\) and \(G_H\), use B directly on the original experiment with **all high constraints retained**; do not pay an exponential factor there. This yields (13).

This is compatible with the logarithmic first-moment cutoff in A31's [exponential phase branch](exponential-cutoff-phase-agent31.md): both allow a relative high-region rate of order \(m/(1+B)\) with a small coefficient independent of \(B\). If for each relevant high-list state one can certify either the biased threshold-shortage phase criterion there or the conditional matched-profile criterion (12) here, the central mass from their union is uniformly bounded. We do not claim these alternatives are exhaustive for arbitrary optimizers. The equal-high-signature requirement in (12) cannot simply be dropped: if an unknown fair mark changes its arcs to the high anchors, their parity target need not be a linear XOR in candidate membership, and the preceding contour reduction no longer applies.

## 7. Scope and remaining work

The exact profiled-resonance rigidity now has a count-smoothing conclusion for every positive covered mass, not merely a structural description. More importantly the coarse-block version allows approximate pair transport at the natural scale, arbitrary internal block kernels, and actual-residual-adaptive profile balance. It supplies explicit independent order of the small-rank-block and discrepancy cutoffs and incoming bound, and a shared-marker extension under (12). This is a new application/transfer of existing A5 and A92 analytic coefficient inequalities; it is not a new proof of those inequalities or an original-question resolution.

The outstanding extraction step is quantitative: starting from a divergent actual optimizer and its natural-scale defect decomposition, derive either a positive-density signed interval shortage or the required approximate opposite-unary transport inside small ordered blocks with controlled *whole light exterior* mismatch, while accounting for the actual shared high markers. Finite-probe weak compactness alone does not provide L1 matching at the needed natural scale, and interblock edits cannot be charged as harmless without a proof. The rare full-order energy branch remains separate. No original verified count change.
