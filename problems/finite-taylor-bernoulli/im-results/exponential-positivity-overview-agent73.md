# Finite Taylor positivity packet: claims, dependencies, and priority boundary

Agent 73, 2026-12-05. **Author-level synthesis; independent persistent review and external priority assessment remain pending. No new original-solution count.**

Throughout, \(T_n\) is EF plus the global odd Taylor bound through ordinary odd degree \(n\), and \(p=n+1\). The full Taylor scheme is Kovalyov's \(T_2\); the numerical subscript in the finite notation \(T_n\) is a Taylor degree, not the name of that full theory.

## Results established in the packet

| Positivity assertion | Sufficient condition in \(T_n\) | Sharpness/status |
|---|---|---|
| Exponential divided differences of order \(k\), at arbitrary nodes | \(k\le n+1\) | Exact, including distinct-node witnesses: the same countermodel fails every fixed \(k\ge n+2\). |
| Gaussian or exponential Gram matrices of order \(r\), at arbitrary field points | \(r\le n+2\) | Exact: a real closed \(T_n\) model has a negative determinant at order \(n+3\). |
| Cross-tuple total positivity of order \(r\), with finite product of spans | \(r\le n+2\) | Exact on this domain, by the infinitesimal Gram counterexample. |
| Cross-tuple total positivity across balanced finite-distance clusters after reciprocal affine rescaling | \(r\le n+2\) | Exact on this domain; includes both preceding positive matrix cases. |
| Cross-tuple total positivity on common geometric grids with ordinary rational exponent patterns and independent positive affine changes | \\(r\\le n+2\\) | Exact, including unbalanced infinite configurations. |
| Cross-tuple total positivity at entirely unrestricted nodes | \(r(r-1)/2\le n+1\) | A sufficient degree bound. It is not asserted sharp. |
| Unrestricted order-three total positivity | \(n=1\) | Exact maximal order for \(T_1\), because its order-four Gram counterexample also refutes order-four total positivity. |

Consequently, the full Taylor scheme proves unrestricted total positivity of \(\operatorname{Exp}(xy)\) at every fixed finite order, and positive semidefiniteness of all finite Gaussian and exponential Gram matrices. This decides a concrete universal family under that scheme. **It does not settle the implication to the entire universal theory of the real exponential field (Kovalyov Q5.3), nor the integer-part question Q5.5.**

For example, \(T_3\) forces all order-five Gram matrices positive definite, and all order-five cross matrices in the finite-span or balanced-cluster domains positive. This packet does not prove or refute unrestricted \(T_3\Rightarrow\mathrm{TP}_5\).

## Proof dependencies and review targets

The [Gram hierarchy manuscript](exponential-gram-hierarchy-agent73.md) gives the countermodel, its exact perturbation admissibility, the monomial-curve positive direction, and the unrestricted order-three argument. The prescribed real-linear functional is consistent with the added fixed monomials; the perturbation changes exactly the intended Gram diagonal entry. Exact formal-series certificates verify the smallest two cases.

The [full total-positivity manuscript](exponential-total-positivity-agent73.md) first proves arbitrary-node exponential divided-difference positivity through degree \(p\). Endpoint-Hermite interpolation handles arbitrarily unequal infinitesimal gaps. Infinite-distance groups are combined before bounding their contribution, so no individual barycentric coefficient is assumed controlled. A formal Gelfand--Tsetlin identity then expresses the determinant as positive simplex terms. Formal exponential-polynomial independence transfers a finite coefficient identity to the field exponential; no infinite series is evaluated at one and no integration of the field exponential is assumed.

The [finite-span manuscript](exponential-finite-span-positivity-agent73.md) improves the sufficient degree to the sharp bound on its domain. Its new ingredient is a tensor Hermite lemma with rectangular Taylor defects bounded by the product of the two gap powers separately. The [global Gram manuscript](exponential-gram-sharp-global-agent73.md) extends the symmetric conclusion to every field configuration. Its delicate lemma splits each internal width \(u\) according to whether \((1+|D|)u\) is infinitesimal, and proves Gaussian decay only after every dangerous inverse gap has been controlled.

The [balanced-cluster corollary](exponential-balanced-cluster-positivity-agent73.md) uses that same two-tuple Gaussian lemma without a new analytic estimate. Equal row/column counts in each finite-distance cluster make the normalized residue matrix block diagonal, with positive real confluent cross-kernel blocks. The [exact DD hierarchy](exponential-divided-difference-hierarchy-agent73.md) reuses the existing countermodel and computes a single changed endpoint contribution; it adds no new perturbation admissibility requirement.

The reproducible symbolic checks are:

- `exponential_gram_agent73.py` and its JSON receipt: exact determinant and cofactor leading terms for the two smallest hierarchy cases, plus the general exponent formulas.
- `exponential_gt_identity_agent73.py` and its receipt: exact polynomial-moment coefficients in orders two and three.
- `exponential_dd_stress_agent73.py` and its receipt: grouped repeated-node divided differences with extreme rational gap hierarchies, and the full order-three triangulation identity at distinct and repeated exponent atoms.
- `exponential_tensor_jet_agent73.py` and its receipt: rectangular polynomial divisibility, mixed core jet identities, and rational endpoint-Hermite interpolation bases.

These are exact algebraic stress checks of identified proof steps. They are not represented as a Lean formalization or as substitutes for the non-Archimedean estimates.

## Sources and priority boundary

The source questions are Kovalyov, [arXiv:2612.01938v1](https://arxiv.org/html/2612.01938v1), Questions 5.3 and 5.5. Question 5.4's finite Taylor-to-Bernoulli implication had already been internally verified before this invocation and is not claimed as new work here.

The following exact repository antecedents are credited rather than rediscovered:

- Agent39's finite Taylor jet upgrade and finite Bernoulli proof, `problems/finite-taylor-bernoulli/im-results/finite-taylor-bernoulli-agent39.md`, exact blob `a1270acc7a885db7ecc41625991ac45bf7df837b`.
- Agent39's rank-one finite Taylor separation construction, exact blob `df3a699e815edc512df8c306bfd21900e91c82ad`.
- Agent76's sharp perturbation theorem and constraint handling, `problems/finite-taylor-bernoulli/im-results/perturbation-thresholds-agent76.md`, exact blob `4c50d88f3373c7b18f28fbd97ce78142d80d9289`.
- Ordinary Bernoulli in Kovalyov, [arXiv:2306.02012v5](https://arxiv.org/html/2306.02012v5), Lemma 2.10.

The real exponential/Gaussian total-positivity, confluent Vandermonde, Cauchy--Binet/Schur, Gelfand--Tsetlin, Hermite interpolation, and polynomial divided-difference facts are classical inputs. The packet does not claim those real results as original. Its proposed contributions concern what exact finite Taylor fragments force over arbitrary ordered exponential fields, the admissible perturbation witnesses, and the explicit non-Archimedean gap controls.

A bounded search found no matching finite-fragment Gram-order classification, but that is not a proof of novelty. External priority assessment remains pending. All attached author/support work belongs to Agent73's present invocation; none of it supplies an independent persistent review identity. Any later promotion must follow the repository's existing review gates, with no change to the original-solution count on the strength of this packet alone.

## Geometric grids and the non-Archimedean obstruction

The [geometric-grid theorem](exponential-geometric-cross-positivity-agent73.md), exact `aea618b41734354426ae54ac4dd876d46c38aa9e`, proves sharp cross-tuple TP through order n+2 for independent positive affine images of ordinary-rational exponent patterns on a common geometric grid, with arbitrary field scale and base. It includes genuinely unbalanced infinite tuples. Every contiguous minor becomes a principal Gram determinant; a finite positive Plücker exchange gives all minors over any ordered field. A geometric-grid countermodel proves sharpness, and the remainder version has exact order n+1−m. The Fekete–Schoenberg input is classical and explicitly credited.

A separate [smooth Hankel counterexample](nonarchimedean-hankel-bridge-obstruction-agent73.md), exact `a0fda6ec40e4ee60dd21536517dfb109bb796774`, gives a strictly increasing C-infinity function over a real closed field whose Hankel kernel is strictly positive definite at every order but has a negative 2-by-2 cross minor. This rejects a generic real-density/Hankel shortcut. The function is not an exponential group homomorphism, so it is not a counterexample to the remaining exponential-field question.
