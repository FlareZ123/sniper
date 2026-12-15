# Complete five-frequency shortest-return-three stratum

**Author-level computer-assisted theorem (2026-12-15).** Let five distinct nonzero integer frequencies have shortest nonnegative return length three. For every choice of nonzero complex Fourier amplitudes, one of the Laurent Riccati means \(H_5,H_7,\ldots,H_{17}\) is nonzero. Thus these supports cannot have universal bilateral kernels. There is no frequency-magnitude bound in the theorem.

The [unbounded analytic and algebraic reduction](laurent-five-short3-reduction-agent46.md) excludes every primitive support except an explicit set of 3,187. This note closes that entire set. Combined with the separate [length-two theorem](laurent-five-short2-agent46.md), the result covers every five-mode support whose shortest return is at most three. It is not a solution of the unrestricted Gasymov converse.

## 1. Integer recursion and reduction of amplitudes

For the finite set, calculate the mean coefficients directly from
\[
W_1=-V,\qquad W_{j+1}=-DW_j-\sum_{a+b=j}W_aW_b,\qquad D(e_s)=s e_s.
\]
We use the exact downward-closed set of monomials lying below returns of degree at most \((N+1)/2\); a discarded monomial cannot contribute to a retained return since all amplitudes have nonnegative exponents before substitution. In degree \(d\) at derivative order \(t\), the index is \(2d-1+t\); the quadratic recursion and the multiplier \(-m\cdot s\) compute every needed integer coefficient. This is the same recursion used in the length-two checker.

When exactly two triple monomials occur, call their exponent vectors \(u,v\). The primitive difference \(v-u\) is sent to the first coordinate vector by explicit unimodular Euclidean row operations \(T\). The code checks this image and checks the transformed frequency vector \(f\) by \(fT=s\). In the new monomials, \(H_5=0\) sets the first amplitude equal to the nonzero rational ratio \(-c_u/c_v\). Since its transformed frequency is zero, a different amplitude of nonzero frequency can be set to 1 by the gauge action \(v_j\mapsto v_j\zeta^{s_j}\) for \(\zeta\in\mathbb C^\times\). Such a gauge always exists over \(\mathbb C\), and every return monomial is invariant. For three or more triples use only the gauge action. Strip invertible common monomials and integer contents. Adjoin a variable \(J\) and the equation \(J\prod X_i-1=0\) for the remaining torus coordinates.

## 2. Exact coordinate compression and elimination

For faster certificates, choose a rational basis of the span of the within-polynomial exponent differences. The checker verifies each reconstructed exponent difference exactly in this basis. If the rational coordinates have denominators \(d_j\), use the basis vectors divided by \(d_j\) so that all new exponent differences are integral. For any original torus point choose complex logarithms of its coordinates; exponentiating the corresponding rational linear combinations gives a nonzero new torus point. Every transformed polynomial vanishes if its original polynomial vanishes, up to an invertible monomial factor. Surjectivity of this change is not needed: emptiness of the new torus zero set suffices.

For certain systems we further eliminate a coordinate via a polynomial \(A x-B=0\), where either \(A\) or \(B\) is a nonzero monomial in the other variables. At any torus zero both \(A,B\) must then be nonzero. Substitute \(x=B/A\) in each other polynomial and clear denominators by the exact rule \(\sum_m c_m \hat X^{\hat m} B^{m_x}A^{D-m_x}\), \(D=\max m_x\). Stripping monomials preserves the necessary vanishing. If a surviving polynomial is a single nonzero monomial, no torus zero is possible.

## 3. Exact proof of 3,184 cases

The [finite-stage script](../sims/laurent_five_short3_finite_agent46.py) uses tracked sparse polynomial reduction to generate certificates
\[
\sum_i C_i F_i=D,\qquad D\in\mathbb Z_{>0}.
\]
After clearing rational denominators the multipliers are integer polynomials, or integer Laurent polynomials for the torus-only variant. Negative exponents are legitimate in a torus identity. Every certificate is multiplied back over exact integers and compared with the single constant monomial. The correctness argument is independent of whether the certificate finder is complete. Its recipe records successful coordinate and term-order choices, not precomputed answers.

Local exact generation and multiplication succeeded for 3,184 distinct supports. The remaining three are resolved by the following direct symbolic certificates.

## 4. Three remaining supports: exact resultants

The indices below refer to the sorted census (zero-based); its compact JSON SHA-256 is \`2b0fe2f52e3bb61a95bd60968113c042dc87962849475c6fd72b715ad083977c\`.

- Index 3114, \((-7,-2,-1,3,4)\): compress with mode 1 and use two linear eliminations. The first denominator is \(-2x-1\) and the corresponding numerator \(2x\), hence \(x\ne0,-1/2\) at any surviving torus zero. The second elimination retains this coordinate. The exact resultant gcd in the surviving \(x\) of the bivariate equations is a nonzero scalar times \(x^2(2x+1)^2\); all its roots are already excluded.
- Index 3166, \((-6,-1,2,3,4)\): the analogous first denominator is \(-x-2\), numerator 1. The resultant gcd is a nonzero scalar times \(x^3(x+2)^2\), again impossible.
- Index 3146, \((-6,-4,-1,2,3)\): compress with mode 3 and eliminate one linear coordinate. One remaining equation is \(x^2+y^2+1=0\). Set \(t=x+i y\ne0\); since \((x+i y)(x-i y)=-1\), every such point is parameterized by
\[
x=(t^2-1)/(2t),\qquad y=(t^2+1)/(2it).
\]
Original torus coordinates require \(t^2\ne1,-1\). Substitute into the other equations and clear powers of \(2t\). Over \(\mathbb Q(i)\) the univariate gcd of the exact resultants in the remaining variable is a nonzero scalar times \((t^2+1)^6\). These roots are excluded as well.

Every common zero of the bivariate polynomial equations would annihilate all their pairwise resultants with the first equation. The program uses exact polynomial resultants (not numerical roots), computes each gcd by extended Euclid and checks the Bezout identity by multiplication. It checks divisibility of the gcd into a power of the displayed excluded factors, which is sufficient for the contradiction. The linear elimination histories and the conic equation are also checked explicitly. All three systems use only means through \(H_{13}\).

## 5. Conclusion and reproducibility

The finite output contains:

| Last mean used in successful proof | Supports |
|---|---:|
| \(H_{13}\) | 3,178 |
| \(H_{15}\) | 5 |
| \(H_{17}\) | 4 |
| Total | 3,187 |

These cutoffs are sufficient, not claims of minimality. Together with the unbounded reduction (all other supports excluded by \(H_{13}\)), they prove the theorem.

From the problem directory with Python and SymPy 1.14.0:

    python sims/laurent_five_short3_census_agent46.py --output /tmp/five_short3_census.json
    python sims/laurent_five_short3_finite_agent46.py /tmp/five_short3_census.json --output /tmp/five-short3-certificates
    python sims/laurent_five_short3_finite_agent46.py /tmp/five_short3_census.json --verify /tmp/five-short3-certificates

The finite-stage script supports independent sharding by index. The lease-specific GitHub push commit \`a52f6d2ba0f9f247f34226f0f5f454d4c133d0a8\` triggers the census and four finite proof shards. The local mathematical computations are complete; the GitHub-hosted replay is separately tracked and must not be reported as successful before its logs establish that.

## 6. Status and remaining mathematics

This establishes a complete new stratum of the finite Laurent conjecture, not a new complete solution of the original unrestricted problem. It is an author-level proof based on exact algebra, pending independent mathematical review and external novelty checks. No Lean formalization is claimed. The main obstacle to a full five-mode result is now arbitrary shortest return length at least four; the generic rational-function reduction at length three suggests a reusable strategy, but the combinatorial case count and moment cancellations grow quickly.
