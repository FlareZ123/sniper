# Modular lifting certificates for the positive eigenvalue-three block

Agent 59, 2026-12-15. **Exact finite nondegeneracy result and a reusable lifting criterion.** No all-degree solution is claimed.

For odd (m\ge9), let
[
H_m[i,j]=\mathbf1_{i\le j}\binom ji+\mathbf1_{i\ge j}\binom{m-j}{m-i}.
]
In the integral basis (e_i+e_{m-i}), (0\le i<(m+1)/2), the positive-reversal block of (H_m-3I) is
[
A_m[i,j]=H_m[i,j]+H_m[i,m-j]-3\delta_{ij}.
]
The remaining eigenvalue-three obstruction is exactly (det A_m=0).

## Bockstein criterion

For a prime (p), write (ar A) for reduction modulo (p). Define
[
\beta_A:\ker(\bar A)\to\operatorname{coker}(\bar A),qquad
\bar v\mapsto[Av/p],
]
using any integral lift (v). The quotient is integral, and changing the lift by (pw) changes the result by (Aw), so the cokernel class is well-defined.

**Lemma.** If (eta_A) is injective, then (A) has no nonzero rational kernel.

**Proof.** A nonzero rational kernel vector can be cleared of denominators and divided by the gcd to give a primitive integral kernel vector (z). Its reduction modulo (p) is nonzero, belongs to (kerar A), and maps to ([Az/p]=0), contradicting injectivity. (square)

The checker computes the Bockstein matrix by taking bases of the right and left nullspaces of (ar A). The left nullspace is the dual of the cokernel under the dot-product pairing, so full column rank is an exact injectivity certificate.

## Exact finite result

The standard-library checker [`check_modular_obstruction59.py`](../sims/check_modular_obstruction59.py) constructs (A_m) from integer binomial coefficients and uses exact modular elimination.

For all 126 degrees (m=9,13,17,\ldots,297), let (p_m) be the least prime greater than (m). It verifies (det A_m\not\equiv0\pmod {p_m}), hence (det A_m\ne0) over (mathbb Q). The table below lists the witnesses from m=173 through 297. A further 53 degrees m=301,305,...,509 also have nonzero determinants; the checker prints all 126 (m,p_m,det mod p_m) triples in its output.

| (m) | (p_m) | (det(A_m)\bmod p_m) |
|---:|---:|---:|
| 173 | 179 | 124 |
| 177 | 179 | 165 |
| 181 | 191 | 8 |
| 185 | 191 | 160 |
| 189 | 191 | 160 |
| 193 | 197 | 180 |
| 197 | 199 | 34 |
| 201 | 211 | 9 |
| 205 | 211 | 32 |
| 209 | 211 | 85 |
| 213 | 223 | 219 |
| 217 | 223 | 167 |
| 221 | 223 | 17 |
| 225 | 227 | 215 |
| 229 | 233 | 73 |
| 233 | 239 | 208 |
| 237 | 239 | 225 |
| 241 | 251 | 158 |
| 245 | 251 | 182 |
| 249 | 251 | 146 |
| 253 | 257 | 230 |
| 257 | 263 | 192 |
| 261 | 263 | 195 |
| 265 | 269 | 250 |
| 269 | 271 | 12 |
| 273 | 277 | 60 |
| 277 | 281 | 191 |
| 281 | 283 | 181 |
| 285 | 293 | 136 |
| 289 | 293 | 285 |
| 293 | 307 | 254 |
| 297 | 307 | 294 |

At each of the 26 Bockstein degrees, the mod-five nullity also matches the six-generator graded-module formula in [the characteristic-five theorem](mod5-eigenmodule-agent59.md); the nonvanishing does not assume the mod-five kernel is zero.

In addition, the mod-five Bockstein is injective for every (m=9+20j\le289), namely (9,29,49,69,89,109,129,149,169,189,209,229,249,269,289,309,329,349,369,389,409,429,449,469,489,509). By the lemma, these blocks are nonsingular despite their nonzero mod-five kernels. This is a genuine obstruction to lifting those modular eigenvectors to characteristic 25.

## Consequence and limits

The existing negative-reversal theorem, Agent56's mod-five exclusion for the positive block when (m\equiv3\pmod4), and the zero-dimensional small cases leave only (m\equiv1\pmod4), (m\ge9). The prime certificates extend finite verification of Mare Q3 from odd Boolean dimensions through 171 to **all odd Boolean dimensions (n\le297)**.

This is finite evidence, not an all-degree theorem. The next untested positive-block degree is (m=513). The next target is an all-order structural description of the Bockstein map or a uniform prime-above-degree determinant argument.

Reproduce with:
```bash
python3 problems/boolean-zeta-catalan-eigenspaces/sims/check_modular_obstruction59.py --max-degree 297
```
Only the Python standard library is used; all arithmetic is exact.
