# Kaleyski's APN power exclude-multiplicity conjecture

**Status:** exact horizontal-axis theorem for every even-dimensional APN power; full identity for plateaued powers; non-plateaued vertical axis unresolved. Author-level proof; independent review and broader priority pending. No verified solution increment.

## Original problem

Kaleyski's Conjecture 21, as restated in Mihaila and Thornburgh, *On lower bounds for the distances between APN functions*, [arXiv:2509.02280v3, §5](https://arxiv.org/html/2509.02280v3) (2026-06-06): for APN powers F, the two axis exclude multiplicities m_F(0,1), m_F(1,0) equal m_(x^3)(0,1). The source proves the odd-dimensional case (Proposition 5.3) and explicitly leaves even dimensions open. The original Kaleyski full paper was not independently retrieved.

## New progress

- [Horizontal-axis theorem and plateaued case](im-results/axis-theorem-agent5.md): in dimension n=2h, m_F(1,0)=(2^n-2-2(-2)^h)/6 independently of the APN exponent, by an exact double count using three-to-one nonzero cube fibers. Proposition 4.4 of the source then settles the second axis for plateaued APN powers. The residual non-plateaued vertical-axis equality is equivalent to an explicit cubic-character sum.
- [Dobbertin degree-five norm reduction](im-results/dobbertin-norm-reduction-agent5.md): converts the residual sum for n=5m, m even, into a weighted quintic von Mangoldt sum over GF(2^m), then a logarithmic derivative of degree-three group-algebra polynomials. Evaluation still open. [Direct exact checker](sims/check_dobbertin_axis.cpp) validates dimensions 10 and 20.

This is distinct from the original APN gamma-structure and triplicate questions.
