# Cloitre Q5, order six: a raw-gap substitution by marker-block factorization, and an affine obstruction

**Status:** new author-level Critic result; exact arithmetic and finite certificates checked in Lean 4.36.0-rc2; independent persistent reviews and priority assessment pending. This settles the raw alphabet specialization at r=6, not Q5 for every order. It also gives an obstruction to a particular construction, not to the existence of raw substitutions. No new original-problem count.

## 1. Statement and exact window

Cloitre, arXiv:2604.10822v4, §7 Q5, asks for analogues of Theorem 40 for r≥3. We use the exact defect/window reduction of [A102](defect-gap-induction-agent102.md), blob a3a3a45a8c9c684c0ccd434d0e5ee73bcffb7f0e, with Q2 proof e19828b48e06b91f8e097a4142eb1b180ce1b69f. For r=6 put c=1/√6. At the upper admissible shift d_U=((r+1)/2+cK)/(√r+1), the defect indicator for n≥r is membership of the rotation phase in J={Φ<K}, where Φ(x)=Σ_{j=0}^5 {x-jc}, K=min_{[1-c,1)} Φ. Equality is never visited in the applicable orbit, as in the pinned reduction. Finite initial transients do not change the recurrent gap language.

The successive breaks 0,5c−2,3c−1,c,4c−1,2c have right-hand values 9−15c,−4+15c,1+3c,6−9c,−1+9c,4−3c. The upper-strip left endpoint 1−c has value 12−21c. Between breaks the slope is 6. Consequently K=−1+9c and
J=[5c−2,4c−3/2) ∪ [3c−1,4c−4/3) ∪ [c,4c−7/6).
Write its components as [a_i,b_i) in increasing order and I=[a_1,b_1). The exact endpoint and return certificates below use pairs (a,b) representing a/6+bc.

| Left pair | Right pair | First gap l | Wrap m |
|---|---|---:|---:|
| (-12,5) | (-7,3) | 1 | 0 |
| (-7,3) | (-2,1) | 3 | 1 |
| (-2,1) | (3,-1) | 5 | 2 |
| (3,-1) | (30,-12) | 18 | 7 |
| (30,-12) | (-9,4) | 13 | 5 |
| (-6,3) | (-8,4) | 2 | 1 |
| (0,1) | (-7,4) | 2 | 1 |

Every row is nonempty, and the rows concatenate to J. For each row and each 1≤k<l, all its translates by kc−m', 0≤m'≤k+1, are disjoint from J. At l the indicated translate is wholly contained in J. These finite exact inequalities, for entire half-open intervals rather than sampled points, are checked by `valid_first_returns` and `cover` in [CloitreRaw6.lean](../sims/CloitreRaw6.lean), blob 68f75eac925e3212fbac621f572800ae109853e6. The sign checker for a+b√6 uses the immediate signs for same-sign coefficients and comparison of a² and 6b² for opposite signs. Thus the rational-pair checks prove the corresponding real interval inequalities. The gap alphabet is exactly {1,2,3,5,13,18}.

## 2. Induce on one component, not on all of J

Let A={1,3,5,13,18}. The raw return words from I to I, beginning in the five atoms labeled by A, are g(a)=a 2^{k(a)}, with k(1)=k(13)=k(18)=2, k(3)=1, k(5)=0. The return time and wrap for these blocks, in order 1,3,5,13,18, are (5,2),(5,2),(5,2),(17,7),(22,9). Indeed each intervening gap-2 starting atom lies outside I and the last translate returns wholly into I. `base_return_words` checks the complete interval walks.

Set λ=49−20√6, 0<λ<1, and ψ(x)=(936−382√6)/6+λx. This maps I into I. For any signed orbit displacement lc−m between points of I,
λ(lc−m)=(49l+120m)c−(20l+49m).
The integral transformation has determinant 1, and its inverse preserves the rotation module. Since lc−m is a displacement between representatives in [0,1), m has the same weak sign as l. Thus the transformation preserves the sign of nonzero time l. In both directions it preserves orbit equivalence and the order of orbit hits. It follows that ψ conjugates the first-return map on I to the first-return map on ψ(I), for the same irrational rotation.

Here are five finite macro-words on A, with spaces separating letters:
```
B = 1 5 13 3 13
C = 1 18 5 13 1 18 5 13 3 13
D = 1 18 5 13 3 18 5 13 3 13
E = 1 18 3 13
F = 1 18 5 13 3 13
```
Define the substitution τ on A by concatenating macros:
```
τ(1)  = B C B B E F B B
τ(3)  = B D B B E F B B
τ(5)  = B D B B C B B
τ(13) = B D B B C B B E D B B C B B E D B B C B B E F B B
τ(18) = B D B B C B B E D B B C B B E D B B C B B E D B B C B B E F B B
```
Write W(a)=g(τ(a)). The certificate `full_interval_words` checks that the scaled starting atom lies in I; each letter of W translates the entire running interval within the indicated first-return atom of J; the sum of raw gaps is 49l_I+120m_I; and the terminal interval is exactly the ψ-image of the original I-return atom's translated interval. The Pell time identity excludes any earlier return to ψ(I). Since W decomposes into the exact return blocks g, τ is precisely the I-itinerary from ψ(x) to ψ(T_I x) for every x in its atom. Induction therefore gives τ^n(a) as actual I-return words between scaled endpoints, and g(τ^n(a)) as actual raw words. Their physical times tend to infinity uniformly, by the Pell formula with λ^{-n} and positive l_I; bounded raw gaps then give diverging word lengths.

## 3. Factor to the literal raw alphabet

All five τ-images end in BB. Put U=g(B)=1 2 2 5 13 2 2 3 2 13 2 2. Define σ on the **six actual gap values**, with no decorated letters:
* σ(2)=U.
* For a∈A, σ(a) is W(a) with the last k(a) copies of U deleted.

The suffixes exist by the common BB. The exact identities σ(g(a))=g(τ(a)) hold for every a; all images are nonempty and σ² contains every letter in every image (`intertwining`, `nonerasing_and_alphabet`, `primitive`). Image lengths in order 1,2,3,5,13,18 are 87,12,98,109,351,459. This is a compact explicit substitution, not an algorithm that must search for one.

Each raw letter b occurs in some g(a), so σ^n(b) occurs in the actual raw word g(τ^n(a)). Conversely g(5)=[5], so σ^n(5)=g(τ^n(5)) are actual raw words of unbounded length. Every finite allowed raw word has a phase cylinder obtained by finite intersections of translates of half-open intervals. If nonempty it contains an interval with positive interior, including for a word starting at an endpoint, by the common right-half-open convention. Every irrational rotation orbit visits that interior with uniformly bounded waiting time, by minimality and a finite subcover of its translates. Consequently every actual raw word appears in the arbitrarily long σ^n(5). This proves equality of the raw rotation-gap language with the primitive substitution language, and membership of the actual one-sided gap sequence in its minimal subshift. No assertion that the specific initial phase is a literal fixed point is needed.

For the Perron factor, let v be the positive vector of lengths of the five I atoms and M_τ the incidence matrix (image columns). The towers from ψ(I) partition I for the induced map, up to endpoints; each base atom contributes a scaled interval of length λv_j on each visit recorded by τ. Hence M_τv=λ^{-1}v. With P the incidence matrix of the block coding g, the intertwining identity gives M_σP=PM_τ. All six raw letters occur in g, so Pv>0. Primitivity gives the Perron eigenvalue **49+20√6**.

The reusable device is to induce on marker starts when g(a)=a b^{k(a)}, look for a common suffix B^K of the induced substitution images with K≥max k(a), and factor the suffix copies of g(B) off the images. Nonerasing and primitivity must still be checked, and the language comparison needs a way to realize arbitrarily long full coded images (here the singleton g(5)). This does not claim that such markers or suffixes exist in every order.

## 4. A sharp obstruction to a different construction

There is **no** real contractive affine map ψ=t+λx, 0<|λ|<1, mapping the entire r=6 window J into J, conjugating its return map T_J to first return on ψ(J), such that the intervening raw J-gap word depends only on the initial raw gap l. In particular one cannot extend the whole-window affine construction to r=6 merely by finding a better Pell power or translation.

Indeed orbit equivalence within J is exactly difference in M=Z+Zc. The same holds in ψ(J). Conjugacy preserves this equivalence in both directions. All sufficiently small real differences can be realized by two points inside a component, and every element w of M is a sum of sufficiently small elements of M: choose a nonzero tiny u∈M by density, subtract an integer multiple to leave a tiny residual. Apply the same argument to the inverse map on ψ(J). It follows that λM=M. From λ∈M and λc∈M, λ=A+B√6 with integral A,B; its inverse has the same form. Thus the norm is ±1, and −1 is excluded modulo 3. If λ<0 then A=(λ+λ^{-1})/2<0. The gap-1 displacement c, which occurs in J, would transform to A c+B with negative orbit time A, contradicting forward conjugacy. Thus λ=p−q√6 with p,q positive integers, p²−6q²=1, q≥2,p≥5 and λ=(p+q√6)^{-1}<1/9.

The phases x=a_2=3c−1 and y=a_3=c both have raw gap 2 with wrap 1. Their scaled return time is L=2p+6q, independent of t. Their distance δ=y−x=1−2c>1/6. Let E be the six boundaries of J and C_L={e−kc mod 1:e∈E,0≤k≤L}. This contains the rectangle of circular points
S={ (j+4−L)c+h/6 mod 1 : 0≤j≤L, h∈{0,3,4,5} }.
For h=3,4,5 take boundary b_1,b_2,b_3 respectively, with k=L−j. For h=0 take a_2 and k=L−j−1 when j<L, and a_1 and k=1 when j=L. Integer shifts are immaterial.

Every point of S has another point of S at positive clockwise distance at most λ/6. The four candidate displacements before scaling, in pair coordinates, are A'=(-2,1), B'=(-4,2), C'=(3,-1), D'=(1,0); all belong to (0,1/6]. For displacement λ(a/6+bc), the change of j is bp−aq, and h changes to h+ap mod 6. The Pell equation gives p mod 6∈{1,5}. Use the positive-j option in the next table if it stays ≤L, otherwise the negative-j option.

| p mod 6 | h | positive-j | negative-j |
|---|---:|---|---|
| 1 | 0 | A' | C' |
| 1 | 3 | B' | D' |
| 1 | 4 | B' | D' |
| 1 | 5 | A' | D' |
| 5 | 0 | B' | D' |
| 5 | 3 | A' | C' |
| 5 | 4 | A' | D' |
| 5 | 5 | B' | D' |

The positive changes are p+2q,2p+4q, and the negative changes are −p−3q,−q. Each row preserves the h set and the sum of the absolute changes in that row is ≤2p+5q≤L, ensuring one legal option. This proves the circular gap bound λ/6. These exact uniform integer claims are proved in [CloitreRaw6Obstruction.lean](../sims/CloitreRaw6Obstruction.lean), blob 4f48af7902f978d1edeb8d6b9c0088ad7cfd8483 (`rectangle_successor`, `rectangle_cuts`, `pell_mod_six`), along with endpoint and displacement inequalities.

The arc between ψ(x) and ψ(y) has length λδ>λ/6, so contains a point of C_L strictly inside it. At that time k, translate the arc by kc: a boundary of J lies strictly inside. Every consecutive circular boundary spacing of J is >1/30, whereas λδ< (1/9)(1/5)=1/45 using 2/5<c<5/12. Thus the translated arc contains exactly one boundary, including its endpoints, and its endpoint membership indicators differ. Identical raw words between the scaled starting phases and their return at physical time L would give identical membership at every integer time from 0 to L. Contradiction.

The obstruction is compatible with §3: there we induce on I, and factor a marker-block word rather than mapping all J-gap-2 starts by a single affine conjugacy.

## 5. Verification and research disposition

Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true`, checked all eight named constructive reports and ten named obstruction reports, using only standard axioms (or none). No `sorry` or `native_decide`. This is an exact verification of the finite arithmetic/word certificates and quantified integer rectangle argument. The real-field interpretation, return-map conjugacy, minimality, and language/Perron bridges are the prose proofs above, not claimed to be end-to-end formalized.

Supplementary independent Critic audit of [A42's exact bounded-Pell construction](raw-gap-pell-agent42.md), blob 3f820c7b002107de91ef87a9deedd844d1cb5486: mathematical ACCEPT for its stated finite-refinement theorem and direct order-five specialization. Replayed its Lean source blob 66ea66cc9c093218e165177e74890aa14c40fe01, all seven reports passed. The time-sign argument, lattice-bound finiteness, uniform return bound, and half-open endpoint logic support its stated scope. It does not assert raw-alphabet closure for every order. This Critic audit is supplementary, not a qualifying persistent nonauthor review.

Source Q5 is in arXiv:2604.10822v4 §7; general quadratic rotation/IET morphic coding has substantial prior literature (e.g. Dolce–Perrin and Akiyama et al.). Scoped searches found no direct match for this particular order-six construction or affine obstruction, but external priority remains HOLD. Request two distinct persistent nonauthor reviews of the exact manuscript and certificates; target the next repeated-gap orders using marker-block factorization rather than repeating whole-window affine searches. The all-order raw question remains open.
