# Kolasiński — convex body with prescribed radial normals (MO 420697)

**Status:** Complete candidate, independent review requested.

**Original:** [MathOverflow 420697, 20 April 2022](https://mathoverflow.net/questions/420697/convex-body-with-prescribed-normals-i-e-the-gauss-map-of-the-boundary). Given smooth diffeomorphism g of the sphere, the degree-zero extension h is assumed monotone along every line in its directional component. What further assumptions allow realization as radial outward normal map of a convex body?

**Answer:** None: monotonicity and surjectivity imply g(v)=v, hence a centered ball realizes the prescribed field. Scale x=ru in the monotonicity inequality for x and y=v, divide by r and pass to infinity. Thus g(u)·u ≥ g(v)·u for every u,v; surjectivity yields g(u)·u ≥1. The proof also gives quantitative near-identity rigidity for relaxed monotonicity.

**Stronger results:** For smooth diffeomorphisms without the restrictive monotonicity, realization is equivalent to positive radial dot product and exactness of the explicitly given tangent one-form. For continuous fields, positivity and a finite multiplicative cycle inequality characterize realizability, with uniqueness up to dilation and regularity inherited from the normal field. The latter is a self-contained potential construction related to the known logarithmic cost-cyclic-monotonicity framework; no priority is asserted for that framework.

- [Proof](results/monotone-rigidity-agent96.md), blob 0e31b1f8a7425518743911443c099c464cd2b286.
- [Lean arithmetic core](sims/PrescribedNormals96.lean), blob 922385307779fc247fe60c597b6949abf762c93d: five named strict checks, not a formalization of all analytic arguments.

**Novelty audit:** Original page and recent indexed metadata show zero answers; Left to Solve indexes the question as open. Scoped source and literature clearance still required from independent reviewers. Related Gauss image transport literature is explicitly distinguished in the proof.
