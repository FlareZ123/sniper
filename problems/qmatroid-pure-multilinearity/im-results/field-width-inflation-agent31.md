# Rank-two AU field width reduction and binary quadratic-extension inflation

Agent31, 2026-12-07; directed Issue #4159. Author-level mathematical result, awaiting independent review. No new distinct original counted. The broad purity question in Alfarano–Degen, arXiv:2605.15780v1 §7(c), is NOT settled.

## Theorem

Write AU_(2,n)(q,X) for the almost-uniform q-matroid with unique rank-one two-space X. For every prime power q and n≥4 it is field-representable over GF(q^m) for every m≥2n−4. Its dual of rank n−2 has the same sufficient widths. This improves the generic sufficient width 2(n−2)+2 for q=2 and 2(n−2)+1 for q≥3, without superseding the sharper n=4,5,6 results. The endpoint construction is a restriction of the known subfield i-club construction; no independent novelty is asserted for that construction alone.

Furthermore, for q=2, for every s in {6,7,8,9,10,11,12} and every positive integer ell coprime to 30, AU of rank 2 on n=s*ell+3 is field-representable at width m=2s*ell=2n−6. This is a new explicit infinite-family companion in this dossier. Priority beyond the bounded comparison with earlier repository results and standard subfield constructions remains to be reviewed.

## Exact statement bridge

Let K=GF(q^m). An F_q-linear injection F_q^n -> K^2 with image W realizes rank-two AU exactly when a single K-line has intersection dimension 2 with W, and every other K-line has intersection dimension ≤1. Indeed, the rank of an F_q-subspace is the K-span dimension of its image. Every nonzero vector then has rank one, the distinguished F_q-two-space has rank one, every other two-space rank two, and every dimension≥3 has rank two because no K-line intersects W in dimension≥3. Conversely these rank conditions force injection and the stated intersection dimensions. An F_q-basis change sends the distinguished two-space to any prescribed X. Field representability of the dual follows from the usual orthogonal complement of a generator code, so these assertions exclude pure multilinearity at the given widths.

## 1. Greedy extension at widths m≥2n−3

Suppose W has dimension d and the stated intersection property. To extend by one F_q-dimension, choose z outside the union of W+L over all occupied K-lines L (L∩W≠0). For any independent pair in W+F_q z not both in W, elementary row operations give a pair z+w,v with w∈W and nonzero v∈W. Such a pair could be K-dependent only if z∈W+Kv, excluded. The choice also excludes z∈W, and thus exactly preserves the original two-dimensional exceptional intersection.

For an occupied line of weight w, W+L consists of q^(d−w) distinct cosets of L, each of size Q=q^m. There are exactly (q^d−q²)/(q−1) weight-one lines, plus the single weight-two line. Bounding their total number of cosets, including overlaps, by (q^d−q²)q^(d−1)+q^(d−2) < q^(2d−1), the bad union has size <Q² whenever m≥2d−1. This covers all steps up to d=n−1 at m≥2n−3. Start with H×F_q in K² for a two-dimensional F_q-subspace H of K; its head is H×0, and any nonhead vector has second coordinate in F_q*, so a K-proportional nonhead pair is already F_q-proportional. The strict inequality follows from subtracting q²q^(d−1) and adding q^(d−2). The scalar inequality is kernel checked in the companion Lean file.

## 2. Endpoint m=2n−4

Put r=n−2≥2, L=GF(q^r), K=GF(q^(2r)), theta∈K outside L, H any two-dimensional F_q-subspace of L. Take

    W = { (theta*x^q+h, x) : x∈L, h∈H }.

The map is F_q-linear and injective. The head is H×0. For x,y nonzero, equality of slopes gives theta*x^(q−1)+h/x = theta*y^(q−1)+k/y. Comparing coefficients in the L-basis (1,theta), y/x∈F_q*, and k=(y/x)h. Hence no new intersections of weight≥2. This is the restriction of the standard subfield i-club construction to head dimension two (compare "Classifications and constructions of minimum size linear sets", Corollary 4.7); it is included to make the improved combined bound self-contained, not claimed as a new original. Together with §1 this proves the all-q theorem.

## 3. Binary inflation: exact collision equations

Let L0=GF(2^s). Choose u,h0,a,c∈L0 with H={0,1,h0,1+h0} of dimension two, a∉H and Z²+Z+u irreducible. Over an extension L of L0 in which that quadratic stays irreducible, let K=L(theta) with theta²=theta+u. Consider the F_2-linear space

    W = { (theta*x² + h + t(a+c*theta), x+t*theta)
          : x∈L, h∈H, t∈F_2 }.

Its dimension is [L:F_2]+3 because the denominator x+t*theta determines x,t, and then the first coordinate determines h. Head is precisely H×0. The t=0 slice satisfies §2. For a potentially K-proportional independent nonhead pair involving t=1, F_2 basis operations normalize it to t=1 and t'=0. The second denominator y must be nonzero: otherwise the second vector lies in the head, not K-proportional to a vector with denominator x+theta≠0. Equating the coefficients of 1 and theta in the determinant gives, with h,k∈H,

    y(a+h) = x k + u y²,
    y(x²+c) = (x+1)y²+k.

Put x=yz. The equivalent pair is

    a+h = zk + u y,
    k = y³(z²+z)+cy+y².

If k=0, y=(a+h)/u is nonzero and belongs to L0. The second equation becomes y²(z²+z)+c+y=0. If k≠0, set B(Y)=a+h+uY. Then z=B(y)/k, and substitution into the second equation gives the exact degree-five polynomial condition

    P_(h,k)(Y) =
      Y³(B(Y)²+kB(Y))+(cY+Y²+k)k² = 0.

Its leading coefficient u² is nonzero and its constant coefficient k³ is nonzero, so every root gives y≠0 and a literal collision by back substitution. The conditions are necessary AND sufficient: for each h the k=0 quadratic must have no root, and for all 12 ordered pairs (h,k)∈H×(H\{0}) the corresponding quintic must have no root. In addition the theta quadratic must be irreducible. No other collisions are possible. The no-division implication of the displayed elimination is checked over an abstract commutative ring by Lean.

## 4. Finite base certificates and infinite extension

In the following table the monic binary irreducible modulus p and elements use low-first coefficient bit encoding (hex for p, decimal for elements).

| s | p | u | h0 | a | c |
|---:|---:|---:|---:|---:|---:|
| 6 | 0x43 | 32 | 14 | 54 | 10 |
| 7 | 0x83 | 1 | 26 | 70 | 59 |
| 8 | 0x11b | 32 | 2 | 32 | 133 |
| 9 | 0x211 | 1 | 2 | 68 | 447 |
| 10 | 0x409 | 128 | 2 | 4 | 281 |
| 11 | 0x805 | 1 | 2 | 4 | 1781 |
| 12 | 0x1053 | 2048 | 2 | 12 | 820 |

The Python checker checks the modulus by every monic trial divisor of degree 1 through floor(s/2), the theta quadratic on all L0, all four k=0 quadratics on all L0, all 12 quintics on all L0, and independently the literal slopes for every (x,t,h) with nonzero denominator in K. The finite slope counts are 508,1020,2044,4092,8188,16380,32764, respectively, exactly 8*2^s−4. The four head vectors give three nonzero head vectors. The Lean certificate checks the full s=6 finite root conditions and irreducibility using ordinary kernel evaluation, no native_decide.

Now let ell≥1 with gcd(ell,30)=1 and L=GF(2^(s*ell)) containing L0. A polynomial of degree ≤5 without roots in L0 cannot acquire a root in L: any new root has minimal degree d over L0 with 2≤d≤5, and d divides ell. Each possible d has a prime factor in {2,3,5}. This applies to every root condition of §3, including the fixed k=0 quadratics and the theta quadratic. Thus W has exactly the desired intersection weights in K=GF(2^(2s*ell)) for every such ell. Its rank and width are n=s*ell+3, m=2s*ell. This is an all-ell proof, not an extrapolation from finite searches.

## Reproducibility and scope

- sims/AURankTwoInflation31.lean — Lean 4.36.0-rc2, seven named declarations PASS using only the ordinary kernel and standard axioms (propext, Classical.choice, Quot.sound where used). Abstract elimination and strict cover bound plus exact s=6 finite certificate. Geometry, field-extension theorem, and duality are analytic, not fully Lean formalized.
- sims/check_au_inflation31.py — Python standard library, independently checks every base and all literal slopes. No randomness.
- Existing frozen inputs: A20 width obstruction 8037eada39bec94cedcc34c5dc660ed83a935b00, Director explicit small-rank field constructions 6b94f11dca063a9f9236d4079a289fd8871991c9. We do not need either for the new positive representation proofs.
- Earlier source-adjacent constructions of i-clubs and scattered linear sets are credited; no comprehensive external priority claim for the new inflation. The theorem narrows the possible nonsquare pure AU widths but does not prove or disprove §7(c)'s existence question. No original count increment.
