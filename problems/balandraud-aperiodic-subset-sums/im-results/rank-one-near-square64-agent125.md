# A125 — near-square weak halves, critical support atoms and parity shell closure

2026-12-13. **Conditional analytic reduction:** every collision-free unique-involution lexicographic minimum counterexample to the literal BGGH Conjecture 1.6 has m<=63 and M<=2048. In particular every cardinality 64..285 remaining after A112 is impossible. No new finite group census and no dependence on the A125 cutoff 136 certificate. This is not a proof of unrestricted BGGH, nor an independent review of its inherited antecedents. External priority HOLD.

## 1. Inputs

Use the exact hypothesis and notation of [A61 near-square](rank-one-nearhalf-agent61.md), blob 59879bfc9b829ffac170011ff8113d7afdcb40ed, and [A112 multilevel](rank-one-multilevel285-agent112.md), 7a8cf441def965e1f38944a7e6e5732ec5b57078. Write S for the counterexample, m=|S|, G=<S>, M=|G|, N=|Σ(S)|, t for the unique nonzero involution, F(j)=1+floor((j+1)^2/4), Q(j)=j(j+1)/2. A11 [quotient saturation](quotient-saturation-agent11.md), 9e77a82b2e20162a8d6cf0b4067581b14930469f, yields F(m-1)<M<=2N<2F(m), all proper origin caps F(|S∩H|)<|H| and [G:H]F(|S∩H|)<F(m). All proper subsets have aperiodic support and meet the BGGH inequality. A94 sign invariance 9ab196784165b087546c8991c132f7aac20251e3 allows independent singleton sign changes and ensures signed envelope collision-free modulo {0,t} except possibly the single antipodal order-four pair. No involution is an actual term. A112 [m64 structure](rank-one-valid-small-agent112.md), 5fd002f512366d7d837e9593930789c48de876d6, gives strict subgroup gap |A+H|-|H|>|A|+1 for A={0}∪W∪(-W), every antisymmetric W of size >=15 and H nontrivial in <W> with A+H proper; no full nonorigin odd coset occurs in the signed envelope. It uses A94/A17/A100 inputs, not assumed independent here. A112 multilevel leaves m<=285.

Assume 64<=m<=285. Put k=ceil(m/2). A61 gives M<k(k+1), and strong triangle |Σ(W)|>=Q(s)+1 for every robust antisymmetric W of size floor(m/2)-2<=s<=ceil(m/2)+1 with M>=s(s+1). Robust means >=2 terms outside each index-two and each index-three subgroup. Such W generates G (A61 §3). A61 §5 provides a balanced antisymmetric split of S with both halves having >=4 outside each such subgroup. For odd m with >=3 singleton antipodal directions it also provides a skew split of sizes k-2,k+1: reserve three singleton directions in the larger half, separate all true pairs, pair the other singleton directions. The union bound of that section is uniform with at most three reserved singletons, so the same four-outside guarantee holds. Use A61's exact antecedents, including its finite robust split and triangle payments, not an unrestricted odd-group conjecture.

Published inputs: Kneser; Hamidoune–Plagne representation as used in A112/A94; Hamidoune–Serra–Zemor, *On the critical pair theory in abelian groups: Beyond Chowla's Theorem*, Combinatorica 28 (2008), 441–467, [arXiv:math/0603478v2](https://arxiv.org/abs/math/0603478), Theorem 21 (including mu=-1); Lev Theorem 2, *Small doubling in groups with moderate torsion*, [arXiv:2008.09380](https://arxiv.org/abs/2008.09380). Use the exact local three-run rectification of [A100](rank-one-three-runs-agent100.md), 0b4d85b544629d916a3d241830df0e93459418e0, with its size assumptions checked below.

## 2. Uniform boundary lemma

For a symmetric generating A={0}∪±W of size 2s+1, s>=32, in this even G, assume the strict subgroup gap and |A|<=M/2. HP representation has trivial subgroup by the gap, so A is an AP or Vosper. If A is an AP, since A is symmetric, contains zero, has odd size and generates G, its step generates G. Its unique short cyclic interval is centered at zero (its length is <M/2 in all applications here). Thus W, up to independent signs, is the positive directions 1..s. Whenever Q(s)<M its subset support has Q(s)+1 elements, by the elementary no-wrap positive-weight induction. We use this to rule out the AP alternative each time.

Suppose A is Vosper. Let B⊂G and β=min(|B|,M-|B|) >=Q(s-3)+1. Write α=max_{w∈W}|(B+w)\B|. The boundary function λ_B is symmetric, subadditive and unchanged on replacing B by its complement. Put g=2s+2. The symmetric balls jA are nested and have odd size until t enters, even thereafter (0 present). Vosper gives growth at least g-1 before saturation at M-1, and parity strengthens that to g except for at most one parity-change step. Consequently |jA|-1>=min(M-2,jg-3) for every j>=1. Choose l=2β-2 distinct nonzero shifts from the balls with total assigned length <=D(l+3,g)-3, where D(v,g)=sum_{i=1}^v ceil(i/g). This pessimistically discards three first-shell slots and never requires a ball containing M-1 nonzero points. Indeed l<=M-2. Counting ordered differences of the smaller set gives sum λ_B >=β(l-β+1)=β(β-1); subadditivity gives sum λ_B<=α times the assigned length.

For v=qg+r,0<=r<g, D(v,g)=v²/(2g)+v/2+r(g-r)/(2g)<=v²/(2g)+v/2+g/8. Hence

    4(s+1) β(β-1) <= α [(2β+1)^2+2(s+1)(2β+1)+(s+1)^2-12(s+1)].

If α<=s-2, this is impossible. Set z=2β-((s-3)(s-2)+2)>=0. Four times the difference between the left side and the displayed right side with α=s-2 equals

    12z² + 2(8s²-64s+108)z + 4(s-2)[s²(s-21)+91s-112] > 0.

This is unbounded exact arithmetic, not a scan of cardinalities. Thus α>=s-1. The proof does not assume B-B is proper, n>=2|B|, or W is valid; it uses the smaller of B and its complement.

For B=Σ(W), for every w∈W write U=Σ(W\{w}), B=U∪(U+w). Then λ_B(w)<=|B|-|U|: (B+w)\B is contained in (U+2w)\(U+w). This inequality also applies to every actual smaller paired half used later. Aperiodicity of U makes |B|>=|U|+1.

## 3. Weak balanced triangle and skew contradiction

Let W be an antisymmetric size-k half with >=3 outside every index-two/three subgroup. Every one-term deletion is robust of size k-1 and M>(k-1)k by A11, for either parity m. A61 gives deletion support >=Q(k-1)+1. If B=Σ(W) has b<=Q(k)-1, then α<=k-2 and b>=Q(k-1)+2. Also M>=k²-k+2 (the weaker odd-m A11 lower bound), so M-b>=Q(k-2)+2. Thus β>=Q(k-2)+2>=Q(k-3)+1. Section 2 contradicts this, including the AP case since Q(k)<M. We have proved **|Σ(W)|>=Q(k)** for every such half.

For even m=2k, take A61's robust balanced split. Aperiodic Kneser on its two weak triangles gives N>=2Q(k)-1=k(k+1)-1. But M is even and M<k(k+1), so M<=k(k+1)-2; contradiction.

For odd m=2k-1, the robust size-(k-1) half is strong by A61 and the size-k half is weak by the new lemma. Kneser gives N>=Q(k-1)+Q(k)=k², and failure gives N<=F(m)-1=k². Thus N=k², M>=k²+1, and both half bounds are exact for the chosen split.

Write u for the odd number of singleton antipodal directions. If u>=3 use the skew robust split of sizes k-2,k+1. The smaller is strong by A61, so the larger W has b<=k²-Q(k-2)=Q(k+1)-2. All its deletions are size k with >=3 outside each index-two/three subgroup, hence weak by the preceding lemma. It follows b>=Q(k)+1 and α<=k-1=(k+1)-2. Since M>=k²+1, M-b>=Q(k-2)+1. For s=k+1 this is Q(s-3)+1. Apply Section 2 again; the AP case is impossible since Q(s)<M. This rules out every u>=3. It remains to rule out u=1, with no numerical scan or spectral descent.

## 4. A critical support atom, if at least two points are missing

Now S=P∪(-P)∪{x}, |P|=k-1, one singleton direction x, with P chosen from a robust balanced split so P and P+x (here P plus the singleton as a SET of terms, P∪{x}) each have >=4 outside every index-two/three subgroup. Put B=Σ(P), C=B+{0,x}. Changing signs of the paired representatives merely translates their support, so |B|=Q(k-1)+1=b, |C|=Q(k)=b+k-1. We have

    Σ(S)=C-B,   |C-B|=|C|+|B|-1=k².

B-B is aperiodic because its period would persist in Σ(S). B generates G because P does. Every p∈P has λ_B(p)<=k-1 by deleting p and using A61's strong size-(k-2) triangle, and λ_B(x)=|C|-|B|=k-1.

We prove a simple subgroup deficit obstruction for the support B itself. For any proper nontrivial H, h=|H|, its occupied H-cosets number at least two since B generates and 0∈B. If |B+H|-|B|<h then any two distinct occupied bins have occupancy sum >h; at least one bin has >h/2. Thus every inter-bin difference fills its H-coset by pigeonhole, and the origin H-coset is full as well. This makes B-B periodic, contradiction. Therefore |B+H|-h>=|B| for every such H.

If δ=M-k²>=2, B is 2-separable witnessed by -C, and κ₂(B)<=|B|-1. For every set X with |X|>=2, |B+X|<=M-2, Kneser gives |B+X|-|X|>=|B|-1 if its stabilizer is trivial, and >=|B| if the stabilizer H is nontrivial, using the just-proved gap. Hence κ₂(B)=|B|-1. HSZ Theorem 21 applies with μ=-1 (|B|>=3 and |B|<M-binomial(3,2)); any 2-atom through zero is either a subgroup or has size two. A subgroup atom is excluded by the stronger gap. A two-point atom {0,d} gives λ_B(d)=1.

Let H=<d>. In each H-coset the one-step boundary is the number of maximal runs in a proper nonempty bin, and is zero for a full or empty bin. Thus B has exactly one nonempty incomplete bin, one run, and possibly some full bins. If any full bin exists, every difference coset arising from distinct bins is full (at least one full), and H itself is full in B-B. This contradicts aperiodicity of B-B unless H=G; but for H=G the full bin would make B=G, impossible. With no full bins B lies in one H-coset, so generation and 0∈B force H=G. B is a single cyclic interval of length b.

For a cyclic interval of size b, the boundary under shift v has size min(j,M-j,b,M-b), where j is the residue of v in generator d coordinates. Both b and M-b exceed k-1. Every term of P∪{x} has boundary <=k-1, and is nonzero. Thus these k distinct antipodal directions must lie among ±1,...,±(k-1) in d coordinates, which have only k-1 directions. Contradiction. This support-atom argument is independent of the three-run theorem and works uniformly in all δ>=2.

## 5. Exactly one missing point: alternating parity shells

If δ=1, M=k²+1 is even and k odd. Write k=2r+1, r>=16, g=2k+2=4r+4. Define W=P∪{x}, A={0}∪±W. It generates G and is T-injective: the only exception allowed by sign invariance is an order-four direction, impossible since M≡2 mod 8. Therefore t∉2A (a sum of two A-points equal to t would make them or their negatives a T-collision). In particular |2A| is odd. The strict gap and HP yield Vosper unless AP, excluded as above by |Σ(W)|=Q(k). Crucially, use the smaller **paired-half support B**, not Σ(W), for the boundary: b=2r²+r+1 and λ_B(w)<=k-1=2r for all generators w∈A.

Suppose |2A|>=4k+5=2g+1. For even j>=2, if jA has trivial stabilizer Kneser on j/2 copies of 2A gives |jA|-1>=jg. If its stabilizer H is nontrivial and proper, Kneser gives |jA|-1>=j(|A+H|-|H|)+|H|-1>=jg using the strict gap. The full case gives the capped bound automatically. For odd j>=3 apply Vosper from the preceding even ball: |jA|-1>=min(M-2,jg-1). We have the nested nonzero capacities B_1=g-2 and B_j=jg-(j mod 2) for 2<=j<=r; all are <=M-2 because rg=k²-1=M-2. Put e=r mod 2. Select exactly l=rg-e distinct nonzero shifts with total assigned length at most

    D=r B_r - sum_{j=1}^{r-1} B_j
     = g r(r+1)/2 - re + (r-e)/2 + 1.

Then the ordered overlap identity for B, without replacing by the complement, gives b(l-b+1)<=2rD. But exact substitution yields

    b(l-b+1)-2rD = r-e > 0.

Thus |2A|<=4k+4, and its odd parity and Vosper imply |2A|=4k+3=2|A|+1.

## 6. Three runs finish the single missing point

HSZ Theorem 21 applied to A (2-separability witnessed by A, 0<=μ<=1 by Vosper and doubling, |A|<M-10) and the strict gap give a two-element 2-atom {0,d}; λ_A(d)<=3. No coset of H=<d> is full. For even H this follows from T-injection. For odd H nonorigin use A112's full-bin prohibition; for a full proper origin H, all nonzero directions of H belong to W so at least h-2 actual terms of S lie in H, because only one singleton exists. For odd h>=5, F(h-2)>=h contradicts the A11 origin cap. Order 3 is impossible since k²+1 is never divisible by 3. If H=G, A is proper. Therefore A consists of at most three runs.

The local rectification in A100 §§2–7 now applies with n=M=k²+1, s=k>=33. The older assumption n>=s(s+1) there served only for the following size inequalities; all remain strict here:
* the lift in §2 has integer projection >=6 and ratio 2+1/(2s+1)<9/4; its nontrivial finite kernel would have |A+K|-|K|<=|A|+1 and |A+K|<=3(|A|+1)/2<n. For trivial kernel the cyclic interval length <=2s+3 is <n/2; its symmetric center is zero and total positive magnitudes <=Q(s+1)<n, yielding Q(s)+1 sums;
* §3's invariant-only case uses coordinate radius <=2s<n/4 (the unique involution and T-injection ensure at most one even invariant run);
* §4's index q>=4 contradiction uses the strict gap giving h>=s+2, and the interval lengths therein, no lower bound on n;
* q=3 cannot divide n=k²+1, so §5 is unnecessary (also h>=5s would hold);
* q=2 has h=n/2>=7.5s, odd here, so §6's interval overlaps, width 6s<h and antipodal-lift exclusion apply. The resulting radius <=2s-2<n/4;
* q=1 has n>16s-16 and n/4>2s+1, so §7's overlapping-interval multiplier <=4 gives a strict quarter arc, with >=6 distinct values on a longest run (of length at least ceil((2s+1)/3)).

These are exactly the local hypotheses used by A100, not its global symmetry hypothesis. In particular the proof of its §4 q>=4 comparison uses only h>=s+2 and s>=14. The rectified AP contradiction in §2 is the weak equality |Σ(W)|=Q(s), independent of how close this support is to half G. Thus the remaining δ=1 configuration is impossible.

## 7. Result and verification scope

Every m>=64 in A112's residual range is excluded by the preceding argument, all singleton counts and all ambient group types with one nonzero involution and collision-free S. The only remaining cardinalities are m<=63, where A11 gives M<2F(m)<=2050 and M even, hence M<=2048. The result requires the pinned A112/A61 antecedents, not a new verification of them. The new proof consists of the near-square weak triangle and skew split payment, the critical atom of the paired-half SUPPORT for δ>=2, and the exact alternating-shell parity identity for δ=1. It does not use A125's earlier exact finite descent cutoff 136 (which remains an independent fallback).

[RankOne64_125.lean](../sims/RankOne64_125.lean), blob 24675005f092027d60d07333f8192529ad06ce39, checks the unbounded weak margin and parity margin (including expanded identities) using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Both printed theorems use only standard propext, Classical.choice, Quot.sound. No finite arithmetic assumptions are hidden in the new lemma. Group arguments and cited structure theorems are analytic, not end-to-end Lean formalized. Independent mathematical reviews and external scoped priority remain HOLD; no original count change.
