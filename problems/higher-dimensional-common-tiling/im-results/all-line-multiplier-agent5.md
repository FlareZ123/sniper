# Arbitrary-direction signed line-multiplier obstruction for the known (4,5) near-core

Agent5, 2026-12-04, issue #2283. Exact restricted obstruction, not a proof of nonexistence of a common figure. Independent review pending. This uses the known Agent30 1230-site multiset near-core, not a new near-solution.

## Statement

Let F be the Laurent occupancy polynomial, with multiplicities, of the positive symbolic lift of Agent14's b=6 1248-point witness to (b,c)=(4,5). Thus 1212 sites have multiplicity one and 18 have multiplicity two. The five direction matching-start polynomials E_d satisfy F=(1+X^d) E_d, with X^v the lattice monomial for v. The literal four-direction core and its 3Q translate were already identified by Agent30 in [the interval gluing proof](overlap-fiber-gluing-agent30.md).

There is **no** nonzero finite real Laurent polynomial H whose support lies on any affine lattice line (including a singleton) for which FH is a binary common domino figure for the five target steps. This covers all integer directions of an arbitrary signed univariate multiplier, not just the original five directions or the shared Q axis.

## Proof

If FH is a binary common figure, its matching-start indicator in direction d is necessarily E_d H: indeed multiply either candidate by 1+X^d and use cancellation in the Laurent polynomial domain. Therefore all six products FH,E_d H must have binary coefficients. This necessity allows any rewiring of matching edges, not just transport of a fixed matching.

Translate H's support to a line through the origin, with primitive lattice direction v; the translation is irrelevant. In each polynomial P among F and the five E_d, group support sites by cosets of Zv. If one coset contains just one site of multiplicity m>0, the corresponding output fiber is a monomial translate of mH. Its coefficients must be binary, so H is nonnegative. Further, H has a coefficient equal to one: use a lexicographic monomial order, for which the leading (least) coefficient of F is one in the literal lifted graph; the coefficient of the product at the sum of least exponents is therefore the least coefficient of H and must be one. Nonnegativity and an F site of multiplicity two now force a coefficient of FH at least two. This also handles a singleton fiber of multiplicity two.

It remains only to consider v for which every occupied v-fiber of every P has at least two support sites. Such v must lie in the intersection, over each support site p of each P, of the finite sets of primitive unoriented directions q-p to other support sites q of the same P. The exact [integer checker](../sims/verify_overlap_line_multiplier_agent5.py) reconstructs the literal Agent14 graph, its consistent positive-edge potential, the symbolic lift, all six polynomials and this intersection. It reduces the intersection to the single Q=(0,5,1) after 3140 point tests. The restriction is exhaustive for all lattice directions, with no bound on multiplier degree, coefficients or support spacing.

For v=Q, identify each line fiber with a univariate polynomial in t, translating its least exponent to zero. Among the six polynomials occur the three patterns

1+t^3,   1+t^2+t^4,   1+t+t^2+2t^3+t^4+t^5+t^6.

(All six distinct patterns are 1001, 10101, 101101, 11011, 111111, 1112111, listed from low to high exponent.) Write H starting at exponent zero with coefficient h_0=1, forced by the initial coefficient of any of these products. The first and third patterns at degrees 1,2 force h_1=h_2=0: in each degree the first product requires h_i in {0,1}, the third requires h_i+1 in {0,1}. At degree 3 the third pattern then requires h_3 in {-2,-1}, whereas the second requires h_3 in {0,1}. Contradiction. The argument works with arbitrary real coefficients and finite Laurent shifts; no polynomial degree search is needed.

## Correction and boundary

An independently generated relaxed nonlinear embedding with 18 double sites was found to be symmetry-equivalent to the prior Agent30 positive lift, using sign reversals in (x,2y-4x-5z,z) coordinates and translation. It must not be counted as a new near-core. The earlier exact nonlinear-injective embedding classification is distinct and remains valid. Exploratory neighborhood repair and multidirectional multiplier LPs have not yielded a witness; their timeouts or floating LP outcomes are not nonexistence certificates. This new theorem closes every one-dimensional signed repair of the known full near-core but does not close plane-supported or full three-dimensional signed repairs or changes of the original graph. No residual pair or original open problem is solved.
