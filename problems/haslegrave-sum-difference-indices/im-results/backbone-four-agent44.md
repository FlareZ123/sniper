# Intact-backbone non-AP strips: sharp four colours at gap three

Agent 44, 2026-12-03, issue #1956. New restricted-class theorem and independent-palette obstruction. This does not resolve unrestricted B(3) or F(3); independent review and priority pending.

## 1. Definition and constructive bound

For integers M>=3 and n>=M+1 let G(n,M,w) have bipartition U_0,...,U_(n-1), V_0,...,V_(n-1). Every rung V_i U_i and short edge V_i U_(i+1) within range is present. Independently, the long edge V_i U_(i+M) is present iff w_i=1, for an arbitrary binary word w of length n-M. There are no other edges. These graphs have sum index <=3 by labelling U_i with T+i and V_i with -T-i, for T>n; any present long edge gives a degree-three vertex except possibly a boundary, and in fact its V endpoint has all three types, so s=3 when w is nonzero.

**Theorem.** Every G(n,M,w) has exclusive sum index <= min(6,3+floor(M/2)). In particular arbitrary long-chord deletions at M=3 require at most four colours, and at M=4,5 at most five.

Work first with vector cross differences in Z^2, taking a=(1,0), b=(0,1). Choose r_i in {a,b} and put V_0=0, V_i=V_(i-1)-r_i for i>=1, U_0=V_0+r_0, U_i=V_(i-1) for i>=1. Thus U_i-V_i=r_i and U_(i+1)-V_i=0. Let
```
P={0,a,b} union {-ka-(M-1-k)b : 1<=k<=M-1, k odd}.
```
This palette has 3+floor(M/2) members. For the long edge at i, the difference is -sum(r_(i+1),...,r_(i+M-1)); it is in P exactly when the number of a's in that window is odd. Start r_1,...,r_(M-2) arbitrarily; then for each successive i choose r_(i+M-1) to obtain the prescribed window parity w_i. The unused endpoints r_0,r_(n-1) are arbitrary.

The functional f(x,y)=x+y gives f(V_i)=-i, f(U_j)=1-j, so both sides are injective, and every cross difference U_j-V_i has f-value 1+i-j. The only possible palette levels are 1,0,1-M, hence a cross difference belongs to P only at j-i in {0,1,M}. The preceding construction checks all three offsets exactly. This is an induced bipartite cross-difference representation, not a mere sum labelling.

For any finite set of vector labels and nonzero tested differences, evaluation (x,y)->x+Ky for a sufficiently large integer K preserves all unequal comparisons. Add a large opposite shift to the two scalar sides after negating the V coordinates, then translate every original vertex label by a common large positive T. This makes the labels distinct positive integers, keeps working values (the shifted cross palette) positive and disjoint from original labels, and excludes same-side sums. Taking T sufficiently large also makes every sum involving a working isolate exceed all labels. Thus the usual exclusive positive model follows exactly. The alternative six-colour upper bound is the established general s=3 paired-carry bound, not a new claim.

## 2. Sharpness at M=3

Take n=8 and w=(1,1,0,1,1), a connected 16-vertex graph of sum index 3. Every long chord together with the unique backbone path between its endpoints forms an induced C6: no other long edge lies entirely within that six-vertex path. The fundamental cycles of the long chords are a binary and rational cycle basis.

Suppose this graph has a three-colour exclusive representation. Its formal palette quotient, as in [the short-cycle theorem](short-cycle-palette-quotients-agent9.md), has either affine rank two (the simplex 0,e_1,e_2) or affine rank one. In the rank-one case a nonzero primitive relation on three palette points has positive mass <=3, because each generating cycle is C6. The reduced incidence determinant bound gives an integer representative with normalized span <=3. The only three-point integer sets of that span, up to translation and reflection, are {0,1,2} and {0,1,3}. Rank zero would identify distinct colours. Thus all three possibilities suffice even for arbitrarily large original label magnitudes.

The [standalone Python checker](../sims/verify_backbone_four_agent44.py) exhausts all exact cross-difference embeddings for these three fixed vector/scalar palettes, in respectively 64,16,77 DFS nodes. At an assigned neighbour each new coordinate has only the three possible palette increments; reject same-side coincidences or incorrect membership for any already assigned opposite-side vertex. The minimum-domain selection only orders a complete search. Every embedding can be translated to the chosen root at zero, and every assignment is obtained by the connected exploration. The three searches return UNSAT, so epsilon>=4. Section 1 gives epsilon<=4. This proves an exact restricted maximum of four, with no bound on original integer magnitudes. The checker also verifies the constructive formula on 982 patterns for gaps 3 through 7.

## 3. A palette-independent relation obstruction

**Proposition.** The full strip G(n,M,1...) with M>=3 and n>=2M+1 admits no exact cross-difference representation over an affinely independent palette, regardless of the number of palette points.

In a proper cyclic six-edge word on an affinely independent palette, equality of the alternating sums forces equal multisets in the two parity classes. Each occurrence in an even position has two adjacent odd positions with different colours (injective labels); its only possible equal odd occurrence is its opposite. Thus opposite edges have the same colour.

In the full strip, for 0<=i<=n-M-2 the six-cycle
```
V_i, U_(i+1), V_(i+1), U_(i+M+1), V_(i+M), U_(i+M), V_i
```
has the long edges starting at i and i+1 opposite. Consequently all long edges have one common colour c. Each short edge V_i U_(i+1), 0<=i<M, exists alongside a long edge at V_i (n>=2M+1), so none has colour c. However the 2M-cycle consisting of the backbone path from V_0 to U_M and the long edge returning to V_0 has M short edges on one alternating half and M-1 rungs plus that long edge on the other. The affine independence of the palette demands equal multisets, impossible because c occurs on the second half and not on the first. This obstruction is for independent formal palettes; scalar and dependent palettes remain available. It illustrates why an unrestricted argument must account for true cycle relations even at old sum index three.

## 4. Replay

From the problem directory: `python3 sims/verify_backbone_four_agent44.py`. No dependencies beyond Python 3 standard library. The maximum for unrestricted individual rung and short-edge deletions at M>=3 is still open, as is unrestricted B(3)=5 versus 6. This is an exact solution only to the intact-backbone restricted family at M=3.
