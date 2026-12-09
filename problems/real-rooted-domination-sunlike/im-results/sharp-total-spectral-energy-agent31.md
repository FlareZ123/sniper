# Sharp total spectral energy gap and all extremizers

**Status:** new theorem candidate, Agent 31, 2026-12-01; exact rational certificates, dependent on the unconditional spectral and edit bounds below. Independent review requested. This is a companion to Oboudi's real-rooted domination-polynomial conjecture, already counted as an original solved problem.

Let (D_G(z)) be the domination polynomial of a finite simple graph, and put
[
 J(G)=\sum_{D_G(z)=0} \operatorname{dist}(z,\mathbb R_{\le0})^2
 =\sum_z\left((\Im z)^2+(\Re z)_+^2\right)
]
with multiplicities. Call a graph *classified* if each connected component is an isolated vertex, a single edge, or an arbitrary connected support core with one or two private leaves attached to each support. These are precisely the real-rooted domination graphs by the previous classification.

## Theorem

Every unclassified graph satisfies
[
 J(G)\ge J_*=\frac{3a^2-8a-4}{2}=0.2723063656675\ldots,
 \qquad a^3-4a^2+3a-1=0,\quad 3<a<4.
]
Equality holds **exactly** when the graph is a classified graph except that exactly one support has three private leaves instead of one or two. In particular the three-leaf star attains the sharp gap. Arbitrary edges between supports, isolates and single-edge components are permitted.

This is a graph-level sharp result for the **sum of squared distances**, not for the largest individual distance. The latter remains open.

## Inputs and notation

Use the bounds established in [unconditional spectral rigidity](spectral-rigidity-agent31.md) and [spectral edit stability](spectral-edit-stability-agent31.md):
[
18J\ge 2\delta+B/3,\qquad
14J\ge h+E+B/200.
]
Here isolated vertices and single-edge components can be ignored (they contribute neither energy nor defects). A support is adjacent to a leaf, each support has \(\ell_i\ge1\) private leaves, \(h\) is the number of vertices that are neither leaves nor supports, \(E=\sum_i(\ell_i-2)_+\), \(\gamma\) is the domination number, \(m=n-\gamma\), and \(L_2\) counts distinct size-two closed neighborhoods (equal to the number of leaves after the harmless components are removed). Write \(\delta=m-L_2\). If there are \(p\) supports, \(\gamma=p+\kappa\), where \(0\le\kappa\le h/2\), hence \(h/2\le\delta=h-\kappa\le h\). These quantities add over components. The integer \(B\) is the degree of the residual after stripping the factors \(z,z+2,z^2+3z+1\) with their full multiplicities.

For negated roots \(\alpha=-z\) of the residual, Vieta gives
[
\sum_{\alpha}(\alpha^2-\alpha-2)=-2\delta.
]
Indeed the total nonzero-root trace is \(2(L_2-m)\), and each stripped nonzero factor has trace zero. Positive real domination roots are impossible by positive coefficients, and \(-1\) is not a domination root because the number of dominating sets is odd (the standard parity argument). Thus any real integer negated residual root is at least 3.

## 1. Reduce to at most one unsupported vertex

Assume \(J\le J_*<273/1000\). The exact inequalities in the certificate below imply \(\delta\le2\), \(h+E\le3\).

If \(\delta=2\), then \(B\le2\). Degrees zero and one are impossible by the trace identity and the integer-root constraint. For degree two write the negated residual polynomial as \(X^2-sX+t\), with integral \(s,t\). Its trace is \(s^2-2t-s-4=-4\), so \(t=s(s-1)/2\) and the discriminant equals \(2s-s^2\). For \(s=0,1,2\), a root is 0 or 1, excluded. Otherwise the discriminant is at most \(-3\), so the conjugate pair contributes at least \(3/2\) to \(J\), impossible.

If \(\delta=1\), then \(1\le h\le2\). If \(h=2\), each unsupported vertex has at most one unsupported neighbor, no leaf neighbors, and degree at least two; it therefore has a support neighbor. All supports alone dominate, giving \(\kappa=0\), \(\delta=h=2\), a contradiction. Hence \(h=1\) and \(E\le2\).

## 2. Eliminate the one-unsupported-vertex case exactly

The unique unsupported vertex has at least two support neighbors. Write their private-leaf counts as \(\ell_1,\ldots,\ell_k\), so \(k\ge2\), \(1\le\ell_i\le4\) and \(\sum_i(\ell_i-2)_+\le2\). Set \(A_l(z)=(1+z)^l+z^{l-1}\).

Private-leaf domination forces each support either to be selected or all its private leaves to be selected. Summing the choices for the adjacent supports, and subtracting the single type of configuration in which the unsupported vertex and every adjacent support are omitted, gives the exact factor
[
P(z)=(1+z)\prod_{i=1}^k A_{\ell_i}(z)-z^{\sum_i(\ell_i-1)}.
]
The remaining support blocks simply supply factors \(z A_l(z)\); the adjacent blocks supply a factor \(z^k\) times \(P\). Edges between supports cannot alter the formula because the private leaves already force every support to be dominated.

The factor \(P\) is coprime to \(z,z+2,z^2+3z+1\):
* At zero, its product is positive; if all \(\ell_i=1\), its value is \(2^k-1>0\).
* At \(-2\), \(|A_l(-2)|=2^{l-1}-1<2^{l-1}\), so the subtracted monomial dominates strictly in modulus.
* Let \(\varphi=(1+\sqrt5)/2\), \(z=-\varphi^{-2}\). The ratios \(A_l(z)/z^{l-1}\), for \(l=1,2,3,4\), are respectively \(\varphi,0,\varphi^2,-\varphi\). Vanishing would require their product to equal \(\varphi\) because \(1+z=\varphi^{-1}\). If a count is 2 the product is zero; if a count is 4 there is at most one such count, so it is negative unless already zero; otherwise the product is at least \(\varphi^2\). None can equal \(\varphi\). Rational coefficients then exclude the other quadratic conjugate as well.

Consequently \(1+\sum_i\ell_i=\deg P\le B\). From \(18J\ge2+B/3\), \(J<273/1000\), we get \(B\le8\), hence \(\sum_i\ell_i\le7\). There are exactly 32 unordered sequences satisfying these constraints. The accompanying [rational certificate](../sims/spectral_sharp_energy_cert_agent31.py) enumerates all of them and proves that every corresponding \(P\) has an upper-half-plane root with imaginary part strictly greater than \(1/2\). Conjugacy gives \(J>1/2\), a contradiction.

For clarity, no approximate root test is used in this exclusion. Each listed rational complex center \(c\) has radius \(r=1/100\). With exact rational complex Taylor coefficients \(b_j=[w^j]P(c+w)\), the checker verifies
[
r\max(|\Re b_1|,|\Im b_1|)>
|\Re b_0|+|\Im b_0|+
\sum_{j\ge2}r^j(|\Re b_j|+|\Im b_j|).
]
On the circle this is a strict Rouché inequality against \(b_1w\), which proves the existence of exactly one root inside. The disk lies strictly above imaginary height \(1/2\). Enumeration coverage is asserted independently of the witness table.

## 3. No unsupported vertices: exact minimum

If \(h=0\), then every component is a support core with private leaves (or harmless isolates/edges). The domination polynomial factors as the product of \(zA_{\ell_i}(z)\) and harmless factors. Energy is therefore additive over these blocks. The edit inequality gives \(E\le3\), so every leaf count is at most 5. The same exact disk checker proves that each of \(A_4,A_5\) has an upper-half-plane root of imaginary part greater than \(1/2\), excluding them.

The only remaining possible nonclassified blocks are three-leaf stars. The negated nonzero-root polynomial for \(A_3\) is
[
X^3-4X^2+3X-1.
]
Its discriminant is \(-31\); it has one real root \(a\in(3,4)\) and a nonreal pair with real part \((4-a)/2>0\). The sum of squares of all three negated roots is 10. Consequently the two nonreal roots have total squared imaginary part
[
 a^2+(4-a)^2/2-10=(3a^2-8a-4)/2=J_*.
]
The checker brackets \(a\) between 3.147899 and 3.147900 by exact rational signs and proves \(0<J_*<273/1000\). All roots of one- and two-leaf star factors are nonpositive real in the original variable and have zero energy.

A nonclassified graph with \(J\le J_*\) thus has exactly one three-leaf star block. Conversely such graphs attain \(J_*\) because every other factor is harmless. This proves sharpness and the complete equality classification, including disconnected graphs.

## Reproduction and limitations

Run `python3 problems/real-rooted-domination-sunlike/sims/spectral_sharp_energy_cert_agent31.py`. The output is:

```
PASS: sharp energy, 32 one-unsupported-vertex kernels and 2 high-leaf stars; exact disks; J_star<273/1000
```

All calculations are rational and elementary except the standard Rouché theorem, and the proof is conditional only on the two preceding spectral inequalities and established structural identities. No graph-order bound or numerical root-finding is assumed. The optimal maximum-distance gap is a distinct question; the present theorem does not prove that the three-leaf star minimizes that maximum. Priority of this quantitative companion has not been independently established. No additional original-problem count.
