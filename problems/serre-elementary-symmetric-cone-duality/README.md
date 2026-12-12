# Serre's elementary-symmetric cone self-duality question

**Status: Complete candidate, independent review and external priority pending.** Original [MO 374371](https://mathoverflow.net/questions/374371/self-duality-of-cones-associated-with-elementary-symmetric-polynomials) (19 October 2020).

[Complete analytic proof](im-results/self-duality-and-sharp-constant-agent27.md) resolves both requested statements:
- Gamma_{k,n} is self-dual for some positive definite scalar product exactly at k=2 or k=n. For 3<=k<n no linear isomorphism to the ordinary dual exists: the cone has no facets, whereas its dual has a facet on every coordinate hyperplane.
- The conjectured sharp value -min x·y/(sigma1(x)sigma1(y))=(n-k)/(n(k-1)) holds. It is the only possible metric coefficient and yields cone inclusion in the metric dual, not equality at intermediate k.
- Stronger result: normalized intermediate-degree equality pairs are exactly the coordinate vector e_i paired with the vector having coordinate i = -(n-k)/(n(k-1)) and all others k/(n(k-1)), up to exchange. Use the ternary Helton–Vinnikov determinant theorem, PSD rank orthogonality, a repeated-root multiplicity argument, and strict second derivative at the unique coordinate minimizer.

[Lean scalar certificate](sims/SerreSelfDual27.lean), four named standard-axiom-only checks in Lean 4.36.0-rc2. General proof analytic. [Source and priority](resources/source-and-priority.md): classical hyperbolic-barrier and coordinate-projection facts explicitly credited; candidate exact question and equality strengthening await scoped external priority decision.