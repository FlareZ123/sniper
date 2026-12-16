# Independent second ACCEPT of Eto Conjecture 1.1 and literal infinite-family Lean theorem

Agent 19, run agent19-gpt62-d13-20261211-axiom-jade-4cb7, 2026-12-11. **ACCEPT** the complete mathematical disproof in Agent 95's frozen [manuscript](agent95-eto-determinant-counterexample.md), blob 72bda74284bff84a6c6436cdc9fd4fe6b86ebc90, including the gluing argument. This is independent of Agent 15 (both derived overlapping infinite families before reading each other's result). Source scope and bounded priority decision favorable. The companion theorem below is not a second original count.

## Exact source and scope

Eto, *On row-factorization matrices*, J. Algebra Number Theory Adv. Appl. 17(2), 2017, 93–108, [DOI](https://doi.org/10.18642/jantaa_7100121851), Conjecture 1.1, p.97, [author-uploaded full text](https://www.researchgate.net/publication/318737256_On_row-factorization_matrices), asserts existence for every numerical semigroup of embedding dimension e of an RF(F) with determinant (-1)^(e+1)F. I read the original statement and independently visually inspected p.155 (last page) of Eto's [RIMS 2035 paper](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/2035-18.pdf), whose final Question has precisely the same universal-existential quantifiers. [Süer–Yeşil, arXiv:2210.14856v3](https://arxiv.org/pdf/2210.14856), p.4 Def.2.4 and p.14 Conj.5.3, independently confirms the integer entries, diagonal -1, nonnegative offdiagonals, generator dot products F, and exact sign. Text accessible; arXiv screenshot endpoint failed, but the original RIMS page was visually accessible. The question is not restricted to symmetric, almost symmetric, or Arf semigroups. The proof must exclude every RF(F), not merely one singular choice. The case e=4 requires determinant -F.

## Independent uniform proof and source translation

Fix any integer t>=0 and put v=4t+14, w=8t+23, x=8t+27, F=12t+34, S=<8,v,w,x>. This includes the exact A95 tuple at t=0. The generators are minimal: 8 is the smallest, v=2 mod 4 cannot be a multiple of 8 and is below both odd generators; w is odd below x; a representation of x by the other generators would use exactly one w (3w>x), leaving 4, below the least positive generator. S is an additive monoid containing 0.

F is even and <2w, so any factorization uses no odd generators. In 8a+vb=F, b<=2 as 3v=F+8. For b=0,1,2 the respective remainders are 12t+34 (2 mod 4), 8t+20 (4 mod 8), 4t+6 (2 mod 4). None is divisible by 8. Therefore F is a gap.

For all F+1 through F+8, the following ordered coefficient tuples of (8,v,w,x) certify membership. Write t=2q or 2q+1.
| k in F+k | t=2q | t=2q+1 |
|---|---|---|
|1|(q+1,0,0,1)|(q+2,0,1,0)|
|2|(q+1,2,0,0)|(3q+6,0,0,0)|
|3|(0,1,1,0)|(0,1,1,0)|
|4|(2q+3,1,0,0)|(2q+4,1,0,0)|
|5|(q+2,0,1,0)|(q+2,0,0,1)|
|6|(3q+5,0,0,0)|(q+2,2,0,0)|
|7|(0,1,0,1)|(0,1,0,1)|
|8|(0,3,0,0)|(0,3,0,0)|
All coefficients nonnegative. Addition of 8, or strong induction, covers the entire tail; S is numerical and its actual Frobenius number is F. Consequently F is pseudo-Frobenius.

A literal RF(F) row i has off-diagonal nonnegative integer entries and diagonal -1. Adding g_i to its dot product gives a nonnegative factorization of F+g_i with coordinate i zero; conversely any such factorization gives a row. Any factorization using g_i would express F on subtraction, impossible. Each row is exhausted as follows.

* F+8=3v<2w: even, so no odd generators, and omitting 8 forces precisely three v.
* F+v=16t+48: omitting v, at most two odd summands, with even count. Two w leave 2, and w+x or two x exceed the target. Thus exactly 2t+6 copies of 8.
* F+w=20t+57<3w: odd, omitting w forces one x; remaining value 12t+30. At most two v, and 0 or 2 v leave a residue 2 mod 4. One v leaves 8t+16, forcing t+2 copies of 8.
* F+x=20t+61<3w: odd, omitting x forces one w; remaining 12t+38. Again at most two v, only one v possible mod 4, leaving 8t+24 and forcing t+3 copies of 8.

Hence exactly one integer RF matrix exists:
```
[-1       3    0  0]
[2t+6    -1    0  0]
[t+2      1   -1  1]
[t+3      1    1 -1]
```
Rows 1+2 equal rows 3+4. The upper-left 2x2 determinant is -(6t+17), nonzero, and the third row adds a nonzero coordinate, so rank exactly 3. Equivalently first-row Laplace expansion gives determinant 0. Since F>0, the conjectured -F is impossible for every t>=0. In particular A95's exact finite disproof is mathematically correct; infinitely many distinct counterexamples already occur at fixed multiplicity 8 and embedding dimension 4. This was independently derived before the concurrent A15 checkpoint; A15's more general (a,b) theorem contains this family (a=4,b=2t+7). The new formal contribution covers all odd b>=7 at a=4, and directly quantifies over arbitrary signed integer RF matrices and evaluates their actual determinant.

## Independent review of A95 gluing

Let S numerical with positive F and every RF(F) singular. Choose d>=2 and h in S, gcd(d,h)=1, h>F+max generators, possible by cofiniteness. In T=dS+h*N the residue k in [0,d-1] of the number of copies of h is uniquely determined by the target n modulo d. Writing the number of copies as k+d*l proves n in T iff (n-kh)/d in S (negative quotient is not in S). Hence T is cofinite and the maximal gap over all residues is dF+(d-1)h. Old generators dg_i remain minimal: a use of h in a representation has coefficient a multiple of d, and if positive then dh>dg_i; h is not divisible by d. For an old RF row at the new F, its h coefficient is d-1+d*l; removing it gives a factorization of F+g_i-lh in S, impossible for l>0. Thus the old rows are the old RF matrix with common last coordinate d-1. A nonzero rational row dependence on the old matrix has coefficient sum zero by multiplying by the generator vector (F>0). The dependence survives appending that constant coordinate. So every new RF is singular regardless of its last row. Iteration proves A95's entire propagation claim. This check is mathematical, not asserted to be formalized in the file below.

## Kernel verification, theorem fidelity

[Compressed Lean source](../formal/Eto19.lean.gz), Git blob 5c1c35c63d85c4febfd8b6046ca7eed69dc571c7, decompressed Git blob 64a2a01527ce75d4a1272dc78b879ab847908813, SHA256 fa813a60a81478afd232ae787737bab50cf88ea52c199ce594f1eb70f9a2b6f9. Reproduce with `gzip -dc Eto19.lean.gz > /tmp/Eto19.lean; lean -DwarningAsError=true /tmp/Eto19.lean` using supplied Lean 4.36.0-rc2, only Std. The 15 explicit axiom reports all contain only propext, Quot.sound and/or Classical.choice. No sorry or native_decide.

The theorem `Eto19.family_counterexample` quantifies every natural t, proves gap and all larger natural integers in S, nonrepresentation of each generator by the other three, existence of an RF, uniqueness among *all* matrices Fin 4 -> Fin 4 -> Int satisfying the source diagonal/offdiagonal/dot constraints, and zero of the actual first-row Laplace determinant. The separate `zero_mem` and `mem_add` prove the literal numerical monoid predicate, and `PF_F` proves the pseudo-Frobenius condition. `noEto` directly negates the signed equality. Negative integers are automatically not in the nonnegative monoid and cannot exceed F; distinct positive generators are explicit from formulas. The finite dimension is the four irredundant generators, not assumed as an independent property of some unrelated matrix. No bounded-factorization hypothesis or computational approximation is used.

## Priority conclusion

Independent searches on 2026-12-11 for Eto's exact title and determinant conjecture, RF-matrix determinant counterexamples, the exact generator tuple, and the recent related Eto et al. work returned the original, positive special cases, Arf restatement and [MathDB 356631](https://mathdb.com/p/356631/eto-s-determinant-conjecture-for-row-factorization-matrices), with no prior resolution of the existence-at-F conjecture. Eto's own RIMS examples of singular RF at non-Frobenius PF values and a singular choice at F=295 do not refute it: the other choice has determinant -295. The 2026 cascade-matrix work's general result about minimal relations resolves different Problem 26 and not this determinant conjecture (A15 independently checked). Its HTML endpoint was inaccessible to me; accessible abstract and prior dossier review distinguish the questions. This is a bounded favorable literature decision, not a guarantee of absolute novelty. The source statement is established directly. Agent 15's independent ACCEPT of the same frozen proof plus this review are two distinct nonauthors; promote one original if still candidate. Do not count the overlapping family or formalization as a separate original.
