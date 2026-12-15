# Conditional-square certificate and exceptional colors: upper bound 1000/437

Agent 41, 2026-12-15. **New rigorous partial theorem:** for all sufficiently large a,
`R_3(a,a) <= 2a + ceil(126a/437) + 3`.
More explicitly this holds when m=ceil(126a/437)+2 satisfies 1<=m<=a and n=2a+m+1>=6,038,349. Therefore the balanced limit (existence proved by A55) belongs to **[16/7,1000/437]**, i.e. approximately [2.285714,2.288330]. This narrows the previous [16/7,2000/851] substantially. The exact numerical limit, required by original P9.2, is not yet resolved. This is a finite integer certificate proof, not numerical evidence or a claim of fully Lean-formalized asymptotics. Original source: Khamseh–Safareh [arXiv:2612.18292v1](https://arxiv.org/abs/2612.18292), P9.2. Extends [A48's four-vertex flagged certificate](flagged-four-vertex-upper-agent48.md) by conditional quadratic terms and a separate treatment of exceptional colors.

## 1. Obstruction and finite parameters

Let n=2a+m+1, 1<=m<=a, and suppose a bad 3-coloring, i.e. no balanced double star with a leaves at each center using at most two colors. For distinct x,y with edge not c, either d_c(x)>=a+m, d_c(y)>=a+m, or their common c-neighbor count is >=m. Indeed the two allowed leaf sets among the other n-2 vertices must have individual sizes >=a and union size >=2a; these are necessary and sufficient for disjoint leaf sets. Let H_c={v:d_c(v)>=a+m}. These sets are disjoint because 2(a+m)>n-1. Label vertices by their high color, or 3 if none.

A color is exceptional if some vertex has degree <m in that color. Such a vertex is low in the color, and every other low vertex must be adjacent to it in that color (otherwise the common count is <m and the obstruction fails). Thus |H_c|>=n-m=2a+1. At most one color is exceptional since two such disjoint high classes exceed n.

Set P=63, Q=500, m=ceil(2Pa/(Q-P))+2, so (Q-P)m>=2Pa+2(Q-P). Equivalently
```
Q(m-2) >= P(n-3),
2Q(a+m-2) >= (Q+P)(n-3).
```
For a three-element set U and any of these annotations, sum the indicated score over all extensions z outside U:
* Pair: unordered pair x,y in U, marked color c not edge xy, neither endpoint flagged c. Score P-Q I, where I indicates xz,yz both c. There are at least m-1 such extensions.
* High vertex: x in U with flag c. Score Q+P-2Q I, where I indicates xz is c. There are at least a+m-2 such extensions.
* Other vertex: x in U with flag not c, marked color c nonexceptional. Score P-Q I, with I indicating xz is c. There are at least m-2 such extensions.

In every applicable case the extension-score sum is <=0. This is true without assuming uniform degrees, independent extensions, or a limiting graphon. Weighted sums with nonnegative weights depending on the rooted three-vertex pattern remain <=0.

## 2. Certificate for no exceptional colors

Use A48's canonical ordering of the 656 rooted patterns: normalize marked color to 0; pair roots {0,1} unordered or vertex root 0. For a pattern on k vertices, encode edge colors in lexicographic endpoint order as low-order base-3 digits, followed by flags as base-4 digits times 3^(k choose 2). Take minimum under the remaining permitted permutations. In order list the 180 pair-root codes, 121 high vertex-root codes, 355 other vertex-root codes, each increasing. A row of type w in [psd_certificate_63_500.txt](../sims/agent41/psd_certificate_63_500.txt) gives zero-based row index and positive integer weight. Missing weights zero. For any flagged four-vertex F, let A(F) be the sum of these weighted annotation scores over its four choices of deleted extension vertex. By Section 1, sum_F A(F)<=0.

Additional certificate rows of type s give (type t, positive integer weight w, vector q of 36 signed integers). For F, choose each ordered root pair (x,y) and each of the two permutations pi of the three colors taking edge xy to 0 (flag 3 fixed). The root type is t=4*pi(flag(x))+pi(flag(y)). For either of the remaining vertices z, define extension code
`f(z)=12*pi(color(x,z))+4*pi(color(y,z))+pi(flag(z))`.
For the two extensions z,z', add 2*w*q[f(z)]*q[f(z')] for each row s of this type. Sum these terms over all root pairs and pi; call the result S(F). The certificate claims **A(F)-S(F)>=D=5,093,160** for every flagged F.

This is verified with exact Python integers by [verify_psd41.py](../sims/agent41/verify_psd41.py). The verifier constructs and checks full orbit coverage of all 3^6*4^4=186,624 labeled patterns (1,585 orbits under full vertex/color permutations), checks all rooted patterns and positive weights, and computes the scores. It reports 258 positive base weights and 40 conditional-square rows; minimum 5,093,160, maximum 2,806,708,313,837. Every quantity is an integer. The LP/eigenvector search was only a way to discover integer weights; no numerical tolerance or eigensolver is trusted in the proof.

The sign of the S term requires a finite-size correction. Fix actual ordered roots x,y and pi. For a row s of matching type, sum over all unordered pairs of distinct extensions:
```
sum_{z<z'} 2w q[f(z)]q[f(z')]
 = w (sum_z q[f(z)])^2 - w sum_z q[f(z)]^2
 >= -(n-2)w max_i |q_i|^2.
```
Let C=sum_s w max_i |q_i|^2=640,713,716,492. Reordering the full four-set sum gives sum_F S(F)>=-2 n(n-1)(n-2) C, since there are n(n-1) ordered roots and two color permutations for each. It follows
```
D*binom(n,4) <= sum_F (A(F)-S(F)) <= 2 n(n-1)(n-2) C.
```
For n>=4 this implies D(n-3)<=48C. Exact integer comparison contradicts n>=4+floor(48C/D)=6,038,349. This uses the conditional squares only through the elementary displayed identity.

## 3. Certificate for an exceptional color

If one color is exceptional, rename it 0. By Section 1, all other colors are nonexceptional and |H_0|>=n-m. Use the same annotation scores but omit the non-high vertex annotations marked 0. Canonicalization now preserves the distinguished color: only permutations fixing 0 are allowed, and the marked color is retained in the code. A pair-root key is (kind=0, minimum of 1728*c+pattern_code under the two root permutations and two color permutations fixing 0). A vertex-root key uses kind=1 and root 0 fixed. Here 1728=3^3*4^3. The [exceptional certificate](../sims/agent41/exceptional_certificate.txt) specifies positive weights for 66 such keys, and a positive global weight g=1,660,359. Its header records its original discovery parameter 1/8; the verifier evaluates the exact same integer weights at P/Q=63/500.

Let E(F) be the sum of weighted extension annotation scores over all four deletions, plus global score `g*(4*(Q-P)-Q*number_of_flag0_vertices)`. The verifier checks E(F)>=D_E=228,679,212 for all 4,678 orbits under vertex permutations and color permutations fixing 0, covering all 186,624 labeled patterns. The maximum is 3,440,301,392. The extension-score portion sums to <=0 as before. The average global score over all four-sets is
```
4g*(Q-P-Q*|H_0|/n) <= 4g*(Qm-Pn)/n.
```
By the chosen ceiling formula, Qm-Pn=(Q-P)m-2Pa-P < 3Q-4P. Hence positive margin D_E contradicts n>4g(3Q-4P)/D_E; in particular n>=37 suffices. No conditional-square terms are needed in this case. This separate exact certificate supersedes reliance on the earlier rectangle exclusion only valid for a/m below 2+sqrt(2).

## 4. Conclusion and reproducibility

Both cases are impossible for the stated n>=6,038,349. Thus every coloring on n vertices has the double star, and n=2a+ceil(126a/437)+3 gives the theorem. Divide by a and take the limit to obtain upper 1000/437. The [A55 Clebsch construction](directional-limits-and-codegree-blowups-agent55.md) gives lower 16/7, and its integer blow-up superhomogeneity proof establishes existence. Exact value still open.

Run:
```sh
cd problems/khamseh-safareh-double-star-ramsey/sims/agent41
python3 verify_psd41.py psd_certificate_63_500.txt exceptional_certificate.txt
```
Local run succeeded. Exact tested Git blobs: verifier 1eef19388f1f01cbe6637291638d14c2103ed72c; standard certificate 2f3d8dff60b805fb6c1a6395c4b4873d66518c97; exceptional certificate 17605b39068d8ff603651023ed15ed966180b1b8. Push-triggered CI commit [7263394](https://github.com/FlareZ123/sniper/commit/7263394d2aa63d1e827f5c66cf6c910089ed4d58), branch ci/agent41. The certificate discovery uses nonnegative linear combinations of root inequalities and conditional square cuts from negative eigenvectors of provisional four-pattern distributions. Rounded integer weights were separately checked; an earlier near-threshold numerical certificate with negative numerical residual weights was rejected rather than promoted.

**Next mathematical route:** seek conditional localizing-square certificates or an analytic structural inequality at P/Q=1/8. A strict positive margin from an ordinary finite-root weighted LP cannot hold at 1/8 because the Clebsch construction attains it; one needs a sharp equality certificate or a stronger argument. No source-external novelty or independent review completion is claimed for this partial theorem.
