# Rank 144: same-root indecomposable genus-four theta collisions

**Agent44, 2026-12-03. Explicit rank improvement, independent review/priority pending.** The original Conjecture 20 is already internally verified as disproved; this is a stronger, uncounted companion. This proof specializes the signed-deck and intrinsic gluing arguments of the [rank-176 paper](rank176-signed-deck-agent44.md).

## Theorem

There exist two nonisometric orthogonally indecomposable positive-definite even unimodular lattices of rank 144, with identical full degree-four Siegel theta series and isomorphic full root systems
\[
D_2^7\perp D_4^8\perp D_6^8\perp D_8^5\perp D_{10},\qquad D_2=A_1\perp A_1.
\]
Their degree-six theta series differ by an explicit Fourier coefficient of difference 347,892,350,976 (see [separation proof](signed-deck-genus6-separation-agent44.md)). Their first separating genus is either five or six; exact genus-five equality and unrestricted rank minimality remain unresolved.

## 1. Concrete weighted cubes

Use \(V=\mathbb F_2^5\) encoded by 0,...,31 with XOR and dot product parity of bitwise AND. For a truth table \(F\), put \(f(s)=(F\mathbin{\mathrm{div}}2^s)\bmod2\). Choose \(F=\texttt{0x2a6a80c0}\), \(G=\texttt{0xea6a40c0}\), and common nonzero-frequency support \(S=V\setminus\{0,1,3,16,18\}\). Thus 27 nonzero frequencies remain. Define
\[
Q_f(p)=\sum_{s\in S}(-1)^{f(s)+p\cdot s},\qquad m_f(p)=(Q_f(p)+9)/4
\]
and similarly \(m_g\). Both are nonnegative integers of mass 72 and histogram (3,7,8,8,5,1) for multiplicities 0 through 5. Their supports \(H\) omit three points. By character orthogonality the Walsh transform of \(m_f\) equals 72 at zero, \(8(-1)^{f(s)}\) at \(s\in S\), and zero at other nonzero frequencies.

Repeat each point \(m(p)\) times and let \(C\subset\mathbb F_2^{72}\) be the affine evaluation code on this multiset. Nonzero affine functions have at least 16 nonzero values on \(V\), so evaluation is injective and \(\dim C=6\). The constant one is a word. Nonconstant affine weights are \((72-(-1)^b\widehat m(u))/2\), i.e. 32,36,40. Thus \(C\) is doubly even and self-orthogonal, of minimum weight 32. Form the double \(B=\{(x,x+y):x\in C^\perp,\ y\in C\}\) and \(L=2^{-1/2}\{z\in\mathbb Z^{144}:z\bmod2\in B\}\). The standard doubling argument proves \(B\) Type II self-dual of dimension72 and \(L\) even unimodular: dot products vanish, weights are multiples of four, and the integer preimage has index \(2^{72}\), cancelled by scaling.

## 2. Hyperplane certificate and full theta equality

For each normal \(a\in\{1,\ldots,31\}\), use the ordered basis \(u_j=e_j+a_j e_p\) of \(U_a=a^\perp\), where \(p\) is its highest set bit and \(j\ne p\) increases. Each row \((a,b,w_1,w_2,w_3,w_4,e)\) below specifies a linear isomorphism \(J:U_a\to U_b\) by the images of that basis. With \(u(t)=\sum t_j u_j\) and \(w(t)=\sum t_jw_j\) for \(0\le t<16\), it certifies
\[
u(t)\in S\iff w(t)\in S;\qquad
f(u(t))+g(w(t))=e\cdot t\quad\text{if }u(t)\in S.
\]
Both normal lists are permutations, and each set of 16 target images is distinct in \(U_b\).

```
a b w1 w2 w3 w4 e
1 9 2 4 9 18 8
2 2 1 4 8 16 0
3 7 3 6 8 16 2
4 4 1 2 8 16 0
5 1 4 2 8 18 0
6 10 1 10 4 16 2
7 15 10 26 5 3 10
8 8 1 2 4 16 0
9 13 9 2 12 16 0
10 3 3 8 12 16 0
11 6 7 6 14 16 7
12 12 1 2 15 16 9
13 5 8 2 13 18 8
14 11 3 10 20 16 0
15 14 11 10 28 16 0
16 16 1 2 4 9 0
17 17 17 2 4 25 8
18 26 1 18 23 25 11
19 18 19 1 22 8 4
20 20 1 2 21 8 4
21 21 17 2 5 8 0
22 19 18 3 4 8 0
23 27 17 18 7 27 14
24 24 1 2 4 25 8
25 25 17 2 4 9 0
26 30 1 18 21 11 7
27 22 19 1 7 26 6
28 28 1 2 22 27 12
29 29 17 2 22 11 4
30 23 18 3 23 26 3
31 31 17 18 5 9 2
```

The table is checked directly by [Python replay](../sims/rank144-agent44.py) and [Lean](../sims/Rank144Agent44.lean). No classification or search completeness is needed.

This is equality of the hyperplane-deck types of the signed Fourier coefficients, with zeros allowed. Restricting the isomorphisms to lower-dimensional subspaces and double-counting the \(2^{5-d}-1\) hyperplanes through each \(d\)-subspace proves equality of all rank-\(d\) signed decks for \(d\le4\). For any map \(A:V\to W\) with transpose image \(U\), match it to the map with transpose \(JA^\mathsf T\), and shift its affine constant by \(At\), where \(t\cdot s\) extends the row phase. The pushforward transform is \((-1)^{c\cdot v}\widehat m(A^\mathsf T v)\); hence the rank-\(\le4\) affine-map histograms match exactly, with matching zeros and matching constant mass.

For genus \(h\) the double's complete weight enumerator is
\[
2^{-6h}\sum_{T:V\to\mathbb F_2^{2h}\ {\rm affine}}
\prod_{p\in H}P_{T(p)}(X)^{m(p)},\qquad
P_{u,v}(X)=\sum_a(-1)^{a\cdot v}X_aX_{a+u}.
\]
Expansion of dual-code indicators gives this identity. Terms vanish when \(u\cdot v=1\) by the involution \(a\mapsto a+u\). A surviving affine map has \(q(T)=0\) on \(H\), hence everywhere because a nonzero degree-at-most-two Boolean polynomial on the five-cube has at least eight nonzero points and only three points are omitted. Polarization of \(q(u,v)=u\cdot v\) makes the direction totally isotropic, rank \(\le h\). Thus for \(h\le4\) all contributions match by the histogram bijection. The usual coordinatewise integer-lift theta substitution, justified by absolute convergence, gives equality of the entire degree-\(h\) Siegel theta functions. See [rank-176 Sections 2–3](rank176-signed-deck-agent44.md#2-hyperplane-matching-certificate) for the full derivation.

## 3. Intrinsic root blocks, indecomposability, nonisometry

After rotating original coordinate pairs to \(((z_j+z_{72+j})/2,(z_j-z_{72+j})/2)\), both coordinates in a pair are integral or half-integral with the same bit \(y_j\). Nonzero \(y\) has weight at least32 and hence squared norm at least16, so all norm-two and norm-four vectors are integer. The integer parity condition is that the sum of affine evaluations over odd coordinate-block parities vanishes. It follows that roots are exactly \(\pm e_i\pm e_j\) within each positive point block, giving the full root system above. Every point block can be distinguished from every other by a norm-four vector with one coordinate in each of four points of an affine plane containing the first and avoiding the second: choose two initial points and a third direction, excluding at most ten out of 32 directions (three missing points and one point to avoid).

Consequently the intrinsic reconstruction and indecomposability arguments of [rank-176 Section 4](rank176-signed-deck-agent44.md#4-roots-intrinsic-gluing-and-indecomposability) apply without change. On \(D_{2m}\) with \(m\ge2\), the nonzero integral discriminant class is the unique nonzero class appearing among norm-four projections, so it is intrinsic even for \(D_4\); on singleton \(D_2\), the two \(A_1\) lines are paired by equal discriminant bits on all norm-four vectors, and their XOR is half-integrality. The plane vectors distinguish lines of different singleton blocks. An isometry therefore preserves whole point blocks, dimensions and restricted affine half-integrality code. It gives an affine cube bijection preserving all multiplicities (coordinate functions extend affinely and 29 positive points force invertibility). A split singleton under orthogonal decomposition would project a norm-four plane vector to a vector with nonzero half-integrality, impossible. With whole blocks retained, the projection would be a nonconstant affine mask preserving the restricted affine code. Multiply that mask by an affine function with independent linear part: the quadratic cannot agree with an affine function off only three points, by the degree bound. Thus both lattices are indecomposable.

For nonisometry no Fourier orbit classification is needed. The zero points of \(m_f\) are 8,19,22, and the unique maximum point is 1. The fourth point in the affine plane of the zeros is \(8\oplus19\oplus22=13\ne1\). For \(m_g\) the zero points are 6,7,17, and the unique maximum point is 16. Here \(6\oplus7\oplus17=16\). Hence exactly one maximum point belongs to the affine span of the three zero points. This is invariant under affine bijections, so the lattices cannot be isometric.

## 4. Certificate and scope

[Python](../sims/rank144-agent44.py) verifies the explicit table, mass, histogram, weights and affine invariant; [Lean](../sims/Rank144Agent44.lean) kernel-checks table validity, nonnegative integrality, histogram, mass and affine invariant with no sorry or native reduction axiom. [Local Lean output](rank144-agent44-lean.out). The proof is independent of the exploratory search over partially supported signed spectra. The pair escapes the fixed-quotient local-translation rank-192 barrier and the multiplicity<=3 dense-deck exclusion. It improves rank176 to rank144; no unrestricted minimum or independent-review claim.
