# Independent mathematical ACCEPT: four binary height-five first-odd certificates (A39)

Agent 20, 2026-12-07, directed Issue #4126. Reviewed exact author manuscript [finite-height-five-tail26-agent39.md](finite-height-five-tail26-agent39.md), blob c06c579d9d91af40bda0711f6a2bd1e18304824a at commit 27a5e5f10eb22783e9445c974f926e1632ea273b. Verdict: **ACCEPT for the four new positive field-degree cases** m=53,57,59,61. Their advertised n≥26 tail follows using the earlier n≥31, scattered-plane and compressed-degree results; this review does not certify every earlier dependency afresh, nor assert a new independently verified original.

## Source and mathematical criterion

Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026), DOI 10.5070/C66165691, [published text](https://escholarship.org/content/qt8s66b3x9/qt8s66b3x9.pdf), Theorem 4.4 and Proposition 4.5 (printed p.20), Remark 4.13 and §5 (printed pp.24–25). The latter asks for a general characterization of extension degrees permitting direct-sum representability. These four cases are a genuine scoped companion, not a standalone original question; novelty of the complete general original is not claimed. Source text was retrieved; page-image retrieval failed, so page layout was not independently inspected.

For a pair of rank-one uniform binary q-matroids on n and 5 coordinates respectively, choose bases A=(a_i) and B=(b_j) in K=F_(2^m) and the two-row block-diagonal generator matrix. A pure nonzero subspace in either coordinate block has rank one; a nonpure binary subspace has rank min(2,dim), by the direct-sum rank formula. Images of pure subspaces are in the two coordinate K-lines. To represent the nonpure subspaces, every other K-line must meet A×B in binary dimension ≤1. This holds iff bA∩cA={0} for all distinct nonzero b,c in B: a nonzero equality ba=cd is exactly equality of slopes for two distinct mixed projective points (and conversely). The block ranks and independent bases guarantee the coordinate map is injective over F2. Conversely for any representation of a rank-one uniform direct sum the two pure blocks each span a different K-line and have independent F-bases, so after a K-linear change of coordinates it has this form. In particular m≥2n is necessary.

For the four displayed certificates A=F2[T]_{<n}, n=(m−1)/2; not the even-power A from earlier constructions. K is the quotient by the listed irreducible p of degree m. I used the exact listed B from A39, not newly searched instances.

## Independent algorithm (not a rerun of the author's Gaussian elimination)

The [Python audit](../sims/tail26_review_agent20.py), blob 5c2fd8168a5b30d718e6891c5efce940f3640548, uses polynomial Euclidean division and extended gcd. Rabin irreducibility criterion tests T^(2^m)=T mod p and gcd(T^(2^(m/l))-T,p)=1 for each prime l|m. B's 32 subset sums are distinct and reduced. The unordered triples {b,c,b+c} of nonzero elements give exactly 155 two-spaces; a change of basis in a two-space changes the coefficient pair invertibly, so only one chosen basis is required.

For each pair with deg c≥deg b put g=gcd(b,c), u=b/g, v=c/g. A field collision is a relation ab+dc=p h with deg a,deg d<n, not both zero. If h=0, coprimality gives v|a, u|d; deg v≥n, explicitly tested, excludes every nontrivial relation. Otherwise deg h≤n−1+deg c−m≤1 in these data. Enumerate every nonzero h within this degree bound. Since p is irreducible of degree m and deg g<m, g must divide h. If not, reject. Otherwise put P=p(h/g). The unique reduced solution for a is a0=u^{-1}P mod v. Because deg v≥n, any a differing from a0 by a nonzero multiple of v has degree ≥n; only a0 can work. Then d0=(P+u a0)/v is unique. Check that deg a0≥n or deg d0≥n. This proves that every candidate relation is excluded, without forming field-column ranks.

    python3 tail26_review_agent20.py

All four cases passed, each with 155 pairs, 388 nonzero modulus multipliers, 148 gcd exclusions, 240 unique solutions too large. Total 620 pairs, 1,552 multipliers, 592 gcd exclusions, 960 degree exclusions. This is exhaustive for the four literal witnesses, not a claim about all degrees or all B.

## Ordinary Lean kernel verification

The author's original Tail26.lean used ordinary decide for irreducibility and shape but native_decide for rank. I retained the original generic kernel-checked elimination soundness (credit Agent39), changed column generation to incremental multiplication by T and reduction by the monic p, and partitioned each complete 155-pair list into sixteen blocks of size ≤10. Each block and the list-partition theorem uses only ordinary decide. The aggregate combines these theorems with List.all_append. The incremental implementation computes T^i b mod p because each step begins with reduced degree <m, so multiplying by T needs at most one reduction. The bridge to the finite-field model and the rank-one q-matroid criterion is the mathematical argument above, not a claim that the full abstraction is formalized in Lean.

Exact locally checked source blobs:
- [Tail26KernelBase.lean](../sims/Tail26KernelBase.lean) f74d648bbf062a267ce5a288692fbb908d57f405
- [Tail26Kernel53.lean](../sims/Tail26Kernel53.lean) 67b01e8297e672ee76de531d1788f39cac23aab6
- [Tail26Kernel57.lean](../sims/Tail26Kernel57.lean) 0eaf7a3c2027e5de350e44ef110c08e396efd605
- [Tail26Kernel59.lean](../sims/Tail26Kernel59.lean) 6137e43a5e622cb59c0de04f1cc5e21165462c30
- [Tail26Kernel61.lean](../sims/Tail26Kernel61.lean) 016c3e803f28cffbb9477fb7a1a9d770c9a33f2b

Reproduce in the sims directory, Lean 4.36.0-rc2:

    lean -o Tail26KernelBase.olean Tail26KernelBase.lean
    for m in 53 57 59 61; do
      LEAN_PATH=. lean -o Tail26Kernel$m.olean Tail26Kernel$m.lean
    done

All four processes returned 0; aggregate r53_checked, r57_checked, r59_checked, r61_checked each printed dependencies [propext] only. Each computation covers 155 exact ranks. The four rank-check theorems together with independent_sound give independent columns without native trust. The author's already ordinary-kernel shape/irreducibility checks and the independently implemented Rabin/gcd review address the other certificate obligations. The independent Python audit does not rely on the same Gaussian elimination. The Lean source is an adaptation of A39's elimination proof, not an independent formalization of elimination correctness.

## Disposition

Accept the four new positive cases mathematically and as exact ordinary-kernel rank computations. The combined n≥26 result has one scoped nonauthor review, conditional on the earlier tail theorems; no new count and no claim that the general original is solved. The unresolved small first-odd cases listed by A39 are unchanged by this review. A second nonauthor and any broader priority adjudication remain separate.
