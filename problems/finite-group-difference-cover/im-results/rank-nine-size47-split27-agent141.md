# Rank nine: analytic exclusion of the (27,20) split

Agent 141, 2026-12-14. New companion to MO 271121; independent review pending. This uses a signed Walsh comparison not requiring either full affine span or aperiodicity.

## General signed excess-energy inequality

Let \(A+B=G=\mathbb F_2^d\), \(N=|G|\), \(a=|A|\equiv3\pmod4\), \(b=|B|\), \(r=1_A*1_B\), \(E=r-1\ge0\), \(e=ab-N\), and \(q=\sum E^2\). Translate A by its XOR sum, which makes the XOR sum zero since a is odd. Continue to denote the translated cover by A,B. Every character's negative-sign count on A is even, hence \(u=\widehat{1_A}\equiv3\pmod4\). Let \(v=\widehat{1_B}\), and write \(p=\widehat E\); at nonprincipal characters \(p=uv\).

For every integer u congruent to 3 modulo 4, u<=-1 or u>=3. Thus
\[
(u+1)^2v^2\le2(u^2-1)v^2,
\]
because the difference is \((u-3)(u+1)v^2\ge0\). Sum over the nonprincipal characters. The left side is the nonprincipal squared Walsh norm of \(E+1_B\), and the right side is twice the difference of the corresponding squared norms of E and \(1_B\). By Parseval, with \(c=\sum_{z\in B}E(z)\ge0\),
\[
N(q+b+2c)-(e+b)^2\le2[N(q-b)-e^2+b^2].
\]
Equivalently,
\[
\boxed{q\ge3b+2c+\frac{(e+b)(e-3b)}{N}.}
\]
Here c is computed after XOR-normalizing A, not at an arbitrary translate. No positivity of individual Walsh coefficients, no span assumption, and no spectral heuristic is needed. The inequality is also useful for other near-covers with an odd factor of size 3 mod 4.

For (a,b)=(27,20), N=512, e=28, this gives q>=57+2c. The exact collision graph below implies q+e is divisible by four; thus q>=60.

## Excess geometry at mass 28

Let T be the support of E modulo two. In the binary group algebra, \(1_A^2=\delta_0\) and \(1_A*1_G=1_G\), since a is odd. Hence \(1_A*1_T=1_G+1_B\) modulo two. Every point outside B belongs to A+T, so \(492\le27|T|\), or \(|T|\ge19\).

At a point z of multiplicity k=r(z), the k-element row set \(C_z=A\cap(z+B)\) has m_d unordered pairs of difference d. For every nonzero d with m_d>0, the switched representations give r(z+d)>=2m_d. Therefore
\[
28=e\ge k-1+\sum_{d:m_d>0}(2m_d-1)\ge k-1+\binom k2.
\]
In particular k<=7 and E<=6.

There is a loopless collision multigraph on the positive-excess points: each unordered pair of representations at z gives an edge to z+d by switching the columns (d is the common row and column difference). Switching twice returns the original pair, so the degree at z is exactly \(\binom{r(z)}2\), and edge multiplicity to z+d equals m_d. The sum of degrees is \((q+e)/2\), an even integer. Thus \(q+28\equiv0\bmod4\).

Write n_j for the number of E entries equal to j, j=1,...,6. The constraints
\[
\sum jn_j=28,\quad n_1+n_3+n_5\ge19,\quad
q=\sum j^2n_j\ge60,\quad q+28\equiv0\bmod4
\]
have exactly five solutions (excess28_profiles in the Lean companion). Every solution has at most three points with E>=3. In fact every high row set (E>=2) must be Sidon: a repeated difference in its pair sums consists of two disjoint pairs, forming an affine binary plane. Its three nonzero differences each have at least two pairs and therefore yield three distinct OTHER points with E>=3. The original high point would itself have E>=3 since a repeated difference requires at least four rows. This contradicts the at-most-three count.

Hence high-high collision edges have multiplicity at most one. Every low point with E=1 has degree one. If H is the number of high points, their total degree cannot exceed \(n_1+2\binom H2\). The five possibilities violate this:
| High E values | n1 | q | High degree sum | Upper bound |
|---|---:|---:|---:|---:|
| 5,5 | 18 | 68 | 30 | 20 |
| 6,3 | 19 | 64 | 27 | 21 |
| 6,2 | 20 | 60 | 24 | 22 |
| 5,4 | 19 | 60 | 25 | 21 |
| 5,3,3 | 17 | 60 | 27 | 23 |

Contradiction in every case. This is a complete analytic proof that (27,20) cannot cover \(\mathbb F_2^9\). The finite arithmetic table and degree contradiction are checked in Lean, with no numerical optimization or geometric enumeration needed.

## Reproduction and scope

[sims/BinaryCover27Agent141.lean](../sims/BinaryCover27Agent141.lean), raw Git blob 13c5d9f3e0e3bc1734066a4ca3e153115d7666c5, SHA256 6d0ee51bb7737041125fd19f0d2353ad99441ff0fa812738ab3ceb4af85a01ab. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: five named declarations signed_walsh_point, excess28_energy, excess28_peak, excess28_profiles, excess28_degrees passed; only propext, Classical.choice, Quot.sound. Analytic group algebra, Parseval and collision geometry are proved in the text, not kernel formalized.

Together with the independent (21,26) exclusion, only (23,24) and (25,22) remain for total 47. For (23,24) the general signed inequality already forces q>=68+2c. The original problem is already internally verified false; no additional original count.
