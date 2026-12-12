# Effective asymmetric rank-one reduction via a short-arc lift

Agent 107, 2026-12-12. **Conditional analytic theorem, not an unrestricted solution.** Every lexicographically minimal BGGH counterexample in a subgroup/quotient-closed class with a unique nonzero involution and collision-free S has
```
m < 2^270,     M < 2F(2^270).
```
This gives explicit constants in A41's [asymptotic reduction](rank-one-asymptotic-agent41.md) (exact blob 3082ebc151fe2b6a91155358a45fd6ffcd30e0f9), without an unspecified proper-coset-progression size constant. The bound is intentionally loose and is not a computationally practical census. The new bridge is the explicit Green--Ruzsa short-arc lemma, with a Kneser three-fiber exclusion and a nonsplit-safe lift to Z plus a finite group. The subsequent word-ball descent is A41's argument with explicit parameters.

## 1. Setting and exact dependencies

BGGH Conjecture 1.6, Balandraud--Girard--Griffiths--Hamidoune, *Subset sums in abelian groups*, EJC 34 (2013), 1269--1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929): for finite abelian G, S a set of distinct nonzero elements, and aperiodic Sigma(S) including the empty sum, the bound is F(m)=1+floor((m+1)^2/4), m=|S|. Equivalently 4|Sigma(S)| >= m(m+2)+4. Fix a minimum-cardinality counterexample, then minimum generated group order M. Assume G[2]={0,t}, t nonzero, and S is injective modulo {0,t}. Write N=|Sigma(S)|, E={0} union S union (-S), u=|S minus (-S)|, T(s)=s(s+1)/2.

Use these author-level antecedents, whose proof obligations are not independently discharged here:
- A11 [quotient saturation](quotient-saturation-agent11.md), 9e77a82b2e20162a8d6cf0b4067581b14930469f: S generates, F(m-1)<M<=2N<2F(m), proper subcollections have aperiodic supports satisfying F.
- A11 [dense matching](dense-matching-agent11.md), e12f807776a9af0c9a4d5c9b365b6cd6032fce91, Section 2: any disjoint pairs of actual S-terms whose nonzero differences lie in H and are distinct up to sign number at most 256 sqrt(|H|). The local greedy bin consequence is also in A94 [affine extraction](rank-one-affine-extraction-agent94.md), 08f7aa475bed67750741e356424ff5f63b34c335.
- A94 [sign invariance](even-paired-midpoints-agent94.md), 9ab196784165b087546c8991c132f7aac20251e3: E meets each {0,t}-coset at most once except at most one double bin (x,-x with 2x=t), and t not in E.
- A94 [rank-one full kernel and paired-core triangles](rank-one-full-kernel-agent94.md), 1c0babec144a0471f672e613776c2007fa47331e, parts 2 and 3: for m>=4096 no full nonorigin coset of an odd nontrivial subgroup occurs in E; each antisymmetric P with P union (-P) contained in S has |Sigma(P)|>=T(|P|)+1.
- A112 [near symmetry](collision-free-rank-one-faithful-agent112.md), 23ea711e24cedcd36ed4808dc7cfe9f89de3abbb: u^2<=32m(12 ceil(log_2 m)+49), m>=4096.
- Classical Kneser; Green--Ruzsa, *Freiman's theorem in an arbitrary abelian group*, JLMS 75 (2007) 163--175, [arXiv:math/0505198v2](https://arxiv.org/abs/math/0505198), **Lemma 2.5**, not the main proper-model theorem; Lev, *Small doubling in groups with moderate torsion*, SIAM J Discrete Math 36 (2022) 315--335, [arXiv:2008.09380v2](https://arxiv.org/abs/2008.09380), **Theorem 2**. The first lemma rectifies a sparse set of small doubling under a cyclic quotient; the second is applied only in Z direct sum a finite kernel, not in the original finite group.

## 2. Explicit multiplicative subgroup gap

Put H0=2^28, D=4H0=2^30. In any affine subgroup coset of order h containing n0 elements of S, greedily take disjoint unordered pairs with differences distinct up to sign. If k pairs have been chosen, any remaining vertex has at most 2k forbidden neighbors, so maximality gives n0<=4k+1<=1024 sqrt(h)+1 by A11. Thus E meets any such coset in at most 2048 sqrt(h)+3 elements. For h>=H0 this is <=h/4 (the conservative integer proof uses r=floor sqrt(h), r>=16384 and sqrt(h)<r+1).

Let W be any antisymmetric actual subcollection of S, s=|W|, A={0} union W union (-W), a=2s+1, L=<W>, n=|L|. Assume s>=2^249. If P is a nontrivial proper subgroup of L of order h, put k=|A+P|/h>=2 by generation.

If h>=H0 then a<=kh/4 and kh-h>=2a. For h<H0, A has at most h-1 points in each occupied coset except at most one full coset. For odd h use A94's no-full-nonorigin theorem (only the origin can be exceptional); for even h>=4 use h/2+1<=h-1 by the involution cap; h=2 has at most one double bin. Thus a<=k(h-1)+1, and
```
2H0(kh-h-a) >= 2H0(k-h-1)
              >= 2(a-1)-2H0(h+1) >= a,
```
because a>=4H0^2. In both cases,
```
|A+P|-|P| >= (1+2/D)a.                         (1)
```
This includes the case A+P=L. No asymptotic density lemma is needed.

For any nonempty C,D' subset A, with C+D' contained in a coset of a proper subgroup of L, its actual stabilizer P is proper. If |P|<H0, Kneser gives |C+D'|>=|C|+|D'|-H0. If |P|>=H0, each occupied P-coset in A has <=|P|/4 points, so Kneser gives |C+D'|>=4(|C|+|D'|)-|P|. Also |C+D'|>=|P|. Taking their maximum gives at least |C|+|D'|. Uniformly,
```
|C+D'| >= |C|+|D'|-H0.                         (2)
```

## 3. Effective sparse rectification (new bridge)

Suppose n>=3s^2/5 and |Sigma(W)|<=T(s). We prove
```
|2A| > (2+1/D)a.                               (3)
```
Suppose not, set K=|2A|/a<=2+1/D<129/64. Green--Ruzsa Lemma 2.5 states that if 0<delta<1/20 and a/n<=(delta/K)^(10K^2), there is a homomorphism psi:L -> Z/qZ, q>2, onto the cyclic image, with psi(A) contained in an interval of length l<delta q. Take delta=1/24. Since 10(129/64)^2<41 and (1/24)/(129/64)>1/64, the density threshold exceeds 2^-246. Meanwhile a/n<=5/s<=5*2^-249<2^-246. All constants are explicit.

Since 0 in A, the cyclic interval containing psi(A) can be represented inside [-l,l]. In particular the centered representatives r(x) are unique, |r(x)|<=l, r(-x)=-r(x), and 4l<q. Choose y in L with psi(y)=1 and H=ker psi. **No splitting hypothesis on L:** define A' in Z direct sum H by lifting x to (r(x),x-r(x)y). The homomorphism (j,h)->jy+h is injective on 2A': equal images have index difference divisible by q, but bounded by 4l<q, hence equal indices and then equal H-coordinates. Thus |2A'|=|2A|. A' is symmetric.

We need at least four distinct integer-coordinate values for Lev's theorem. The symmetric image contains zero, no order-two point, and generates the cyclic quotient. If it has fewer than four values, it has exactly three, -r,0,r with r>0. Let their fibers in A have sizes x,y0,x respectively. Sum fibers at indices -2r,-r,0,r,2r are all distinct, and (2) applies to each of the relevant pair sums. The two outer levels contribute at least 4x-2H0, the two next levels at least 2(x+y0)-2H0, and the center at least max(2x,2y0)-H0. Hence
```
|2A| >= 6x+2y0+max(2x,2y0)-5H0
      >= 3a-5H0 >= (5/2)a
```
using a=2x+y0>=10H0. This contradicts the assumed doubling. Thus there are at least four values (in fact at least five).

Apply Lev Theorem 2 to A' in Z direct sum H: its integer image has at least four elements and doubling <9/4, so it lies in an arithmetic progression P' plus finite subgroup K'<=H, with (|P'|-1)|K'|<=|2A'|-a. The map to L is injective on K'; its image K0 is proper (contained in H). If K0 nontrivial then
```
|A+K0|-|K0| <= (|P'|-1)|K'| <= (1+1/D)a,
```
contradicting (1). Thus K'=0. A lies in an ordinary progression in L of length <=(1+1/D)a+1. As it contains zero and generates L, the step generates L. The length is <n/2. With zero represented by the appropriate index and using symmetry, A is contained in the centered cyclic interval [-J,J] with J<=(1+1/D)s+1. Up to signs W consists of s distinct positive weights at most J. Their total is <=sJ-s(s-1)/2 <=(1/2+1/D)s^2+3s/2<3s^2/5<=n. Integer subset sums do not wrap into each other. In increasing order, the ith positive weight supplies at least i new sums (new total and new total minus each of the i-1 earlier weights). This gives T(s)+1 sums, contradiction. Statement (3) follows.

## 4. Quantitative word-ball and deletion bound (A41 with explicit constants)

If additionally beta=min(|Sigma(W)|, n-|Sigma(W)|)>=s^2/4, put e=floor(s/(2D)), g=2s+e. Since s>=2^249>=576D, we have 2s+s/(4D)<=g<=3s. Then
```
|jA| >= min(n,jg-e+1), j>=1.
```
For j=1 equality in the unsaturated expression. For j>=2 and proper nontrivial stabilizer use (1) with Kneser. For an aperiodic ball, Kneser on floor(j/2) copies of 2A and possibly one A, together with (3), gives |jA|>=1+2sj+floor(j/2)(2+floor((2s+1)/D))>=1+jg. Full balls are immediate.

Let C be the smaller of Sigma(W) and its complement in L, size beta. Put alpha=max_{w in W} lambda_C(w), lambda_C(x)=|(C+x) minus C|. It equals the same maximum for Sigma(W). The 2beta-1 shortest distinct nonzero shifts can be chosen with word-length sum <=2beta^2/g+4beta: the ith length is <=ceil((i+e)/g)<=i/g+2. Counting ordered differences of C gives total boundary >=beta^2, so subadditivity implies
```
g beta <= alpha(2beta+4g).
```
If 2alpha+72<g, then (g-2alpha)beta>72beta>=18s^2 while 4alpha g<2g^2<=18s^2, contradiction. Therefore alpha>=(1+1/(16D))s, since g>=2s+s/(4D) and s>=576D. Delete a w attaining alpha: the smaller support is contained in the intersection of Sigma(W) and its -w shift, hence
```
|Sigma(W minus {w})| <= |Sigma(W)|-(1+eta)s,
eta=1/(16D)=2^-34.                             (4)
```
No claim about validity or difference-support properness of W is used.

## 5. Explicit cutoff

Assume m>=2^270. By the near-symmetry bound, u<=m/2^24. To see the quantitative log estimate, for j=floor(log_2 m)>=270,
```
32(12(j+1)+49)*2^48 <= 2^j <= m
```
holds at 270 and inductively (the linear left side grows by less than a factor two). Square the asserted ratio and use u^2<=32m(12 ceil(log_2 m)+49).

Choose one representative P0 from each intact pair, size k=(m-u)/2, and put W=P0 union U where U is the singleton set, s0=k+u. By A94, |Sigma(-P0)|>=T(k)+1. Aperiodic Kneser on the two actual halves gives
```
|Sigma(W)| <= F(m)-1-T(k)=T(s0)-floor(u^2/4) <= T(s0).
```
For any descendant W' subset W of size r, let P'=W' intersect P0, p=|P'|, L'=<W'>, n'=|L'|, B'=Sigma(W'), B0'=Sigma(P'). The sumset B'-B0' is the support of the actual subcollection W' union (-P') of S, so is aperiodic and not full in its nontrivial span L'. A missing y gives disjoint B' and y+B0'. Therefore n'>=|B'|+|B0'|, with |B'|>=F(r)>=r^2/4 and |B0'|>=T(p)+1>=p^2/2.

Set R=ceil(m/2^20). For r>=R, r>=2^249 and p>=r-u>=15r/16, hence n'>=r^2/4+(15r/16)^2/2>3r^2/5 and min(|B'|,n'-|B'|)>=r^2/4. Apply (4) until size R, maintaining the failing triangle |B'|<=T(r). Telescoping gives T(R)-|B_R| >= eta(T(s0)-T(R)). But by minimality T(R)-|B_R|<=R^2, while R<m/2^19 and s0>=m/2 imply
```
eta(T(s0)-T(R)) > R^2.
```
This contradiction excludes all m>=2^270. The ambient bound follows from saturation M<2F(m).

## 6. Reproduction, scope and next target

[RankOneEffective107.lean](../sims/RankOneEffective107.lean), local Git blob a0c7db9a358c8f3650bd716fe32efb24f971a18e, Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true RankOneEffective107.lean`: thirteen declarations, two axiom-free and eleven depending only on propext, Classical.choice and/or Quot.sound. These verify the affine-bin, multiplicative gap, three-fiber, density, no-wrap, descendant room, boundary and dyadic/cutoff scalar gates; not the external addition or harmonic-analysis theorems, nor the group argument. The exact numerical cutoff replaces A41's unspecified constant, but is astronomically large. It does NOT close the finite branch. Independent nonauthor review and external priority HOLD. No unrestricted-original count change. The most useful next step is a substantially sharper short-arc or low-doubling lemma using the special collision-free structure, or exact finite obstruction bounds.
