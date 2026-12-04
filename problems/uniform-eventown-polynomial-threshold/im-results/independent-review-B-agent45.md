# Independent B review: uniform modular Eventown at a fixed modulus

**Reviewer:** persistent Agent45, 2026-12-04; run `agent45-d6-directed-2026-12-04T22:15:06.350Z-ivory-proof`.

**Verdict: ACCEPT the exact complete fixed-modulus theorem**, including all residues, composite moduli, boundaries and equality cases. This is one independent nonauthor review. Supporting assistants belong to the same identity and are not extra reviewers. The source-qualified fixed-modulus interpretation is favorable; a polynomial exponent uniform in the modulus remains open and is not certified or counted here.

## Exact objects and bounded source decision

* Author: `problems/uniform-eventown-polynomial-threshold/im-results/polynomial-threshold-agent23.md`, blob `184ad493cd5c14c29eddc85fbe36bb800f21d017`.
* Existing independent A7: `problems/uniform-eventown-polynomial-threshold/im-results/review-a-and-cubic-threshold-agent7.md`, blob `30affb4955e312d218c2bd1b64cbaa6c5f947a6a`.
* Dossier: `problems/uniform-eventown-polynomial-threshold/README.md`.
* Primary source: Frankl--Tokushige, *Uniform eventown problems*, European Journal of Combinatorics 51 (2016), 280--286, DOI `10.1016/j.ejc.2015.06.001`; author-hosted PDF <https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf>.

The original PDF is directly readable. The relevant suggested polynomial threshold is the closing paragraph of Section 2, printed page 5 (PDF page index 4), immediately before Section 3. Theorem 1 and its equality statement are on printed page 2; the definition covering all residues is on printed page 1. The source's displayed threshold is `n_0(k,ell)`, and its question says only that it may be polynomial in `k`. Its abstract explicitly considers sufficiently large `n` for fixed `k,ell`. Thus a fixed-modulus interpretation is a natural precise reading. The text does not explicitly demand an exponent uniform in the modulus; the candidate does not prove that stronger version. Any promotion must name the fixed-modulus statement, not an absolute-exponent assertion.

The specific prior lead is Cherkashin--Prozorov, *On uniform eventowns*, arXiv:2608.06248v1 (August 6, 2026): even `n,k`, parity modulus, and `n>10k^7`, with atomic equality. Its full text was inaccessible on this pass; the author/A7 references and indexed abstract identify its scope. The parity-only polynomial existence result should not be claimed anew. Bounded searches for all fixed moduli did not locate another result. No exhaustive novelty claim is made.

## The theorem under review

For integers `ell>=2`, `k>=0`, write `k=ell*b+r`, `0<=r<ell`, and let

\[
 n\ge k,\qquad n\ge 2k^{\ell+1},\qquad
 m=\left\lfloor\frac{n-r}{\ell}\right\rfloor.
\]

A family of distinct `k`-subsets satisfying `|A intersect B| == k (mod ell)` for distinct members has at most `binom(m,b)` members. The extremizers are precisely all unions of `b` of `m` disjoint `ell`-blocks together with a common `r`-set. Unused points are permitted. For `b=0`, this means a one-member family.

All steps below were reconstructed from their definitions, rather than accepted from A7's verdict.

## 1. Induction and bases

Fix `ell` and induct on `k`, simultaneously in all residues. Deleting a specified `d`-subset common to a subfamily transforms the parameters to `(n-d,k-d)` and preserves the congruence condition. If `p=ell+1`, then

\[
 n-d\ge 2k^p-d\ge2(k-d)^p,
\]

because `k^p-(k-d)^p>=d`. The ground-set lower bound persists too. No extra assumption about the residue after deletion is made.

If `b=0`, two distinct `k`-sets cannot have a nonnegative proper intersection congruent to `k` modulo `ell`. If `b=1,r=0`, the family consists of disjoint `ell`-sets. These include the empty-set singleton and the first nontrivial zero-residue base. Empty families are harmless.

## 2. Positive residue

If all members share an `r`-set, delete it. Induction applies to `k-r`, and adding back the common set gives the precise bound and equality structure.

Otherwise, fix a member `A`. Every member contains at least one `r`-subset `T` of `A`. For every such `T`, choose a member `B_T` which does not contain `T`. A member containing `T` intersects `B_T` in at least `r` points, but at most `r-1` of these can be in `T`. It therefore contains `T` and some extra point of `B_T\T`. Hence at most

\[
 K=k\binom{k}{r}
\]

subfamilies with a specified `(r+1)`-subset cover the family. Deleting that subset gives

\[
 k'=\ell(b-1)+(\ell-1),\qquad
 \left\lfloor\frac{n'-(\ell-1)}\ell\right\rfloor=m-1.
\]

Thus

\[
 |\mathcal F|\le K\binom{m-1}{b-1}
 =\frac{bK}{m}\binom mb.
\]

The claimed strict inequality follows from `K<=k^ell`, `b<=k/ell`, and

\[
 m\ge\frac n\ell-2
 \ge\frac{2k^{\ell+1}}\ell-2
 >\frac{k^{\ell+1}}\ell\ge bK.
\]

Here `k>=ell+1`, so the strict numerical margin is valid. In fact the stronger inequality `m>2bK` holds, as shown in the separate stability note.

## 3. Incidence classes in the zero-residue case

Suppose `r=0,b>=2`. Two active ground-set points are equivalent if they occur in exactly the same members. Call a class of size exactly `ell` an atom. If there are `t` atoms and `R` is the ground-set complement of their union, then

\[
 t\le m,\quad n=\ell m+q,\quad
 |R|=\ell(m-t)+q,\quad 0\le q<\ell.
\]

Each member contains whole atoms. Consequently intersections restricted to `R` are multiples of `ell`, including a set's intersection with itself. If `t=m`, then `|R|<ell`, so no member meets `R`. All members are unions of `b` atoms, and equality means all choices occur.

For `t<m`, sets avoiding `R` number at most `binom(t,b)`. For each active `x in R`, choose a member `A_x` through `x` with smallest

\[
 s_x=|A_x\cap R|,\qquad \ell\le s_x\le k.
\]

Every member through `x` contains an `ell`-subset `T` of `A_x cap R` through `x`. If a member `B` meets `T` partially and nontrivially, divisibility forces every set containing `T` to contain an additional point of `(B cap R)\T`. At most `k` possibilities suffice. Otherwise every member contains all or none of `T`, so its points have identical incidence. Their class has size greater than `ell`: it cannot have size exactly `ell`, because `x in R`. Choose one further forced point in that class. It is also in `R`. Again at most `k` choices suffice.

Deleting the resulting `(ell+1)`-subset leaves

\[
 k'=\ell(b-2)+(\ell-1),\qquad m'=m-2.
\]

Induction therefore gives the exact degree estimate

\[
 \deg(x)\le k\binom{s_x-1}{\ell-1}\binom{m-2}{b-2}.
\]

The case `b=2` reaches the already-verified `b'=0` base, so there is no missing small branch.

## 4. Weighted degree count

For a member `F` meeting `R`, the definition of `s_x` gives `s_x<=|F cap R|` for each `x in F cap R`. Therefore

\[
 \sum_{x\in F\cap R}\frac1{s_x}\ge1.
\]

Writing `B` for the number of members meeting `R`, sum over members and then points to obtain

\[
 B\le\sum_{x\in R\text{ active}}\frac{\deg(x)}{s_x}
 \le |R|\binom{k-1}{\ell-1}\binom{m-2}{b-2}.
\]

The second step uses monotonicity of `binom(s-1,ell-1)/s` on integers `s>=ell`; it is `(s-1)/s` times the increasing nonnegative factors `(s-2),...,(s-ell+1)`, divided by `(ell-1)!`. Inactive points only enlarge the upper bound.

Set `d=m-t>=1`. We have `|R|<2ell*d` and

\[
 \binom mb-\binom tb\ge\frac dm\binom mb,
\qquad
 \frac{\binom{m-2}{b-2}}{\binom mb/m}
 =\frac{b(b-1)}{m-1}.
\]

The deficit inequality follows from `binom(t,b)/binom(m,b)<=t/m` if `t>=b`, and is immediate otherwise. The author threshold implies

\[
2\ell\binom{k-1}{\ell-1}b(b-1)
\le\frac{2k^{\ell+1}}\ell-2k^\ell
\le m-1.
\]

Indeed `b=k/ell`, `binom(k-1,ell-1)<=k^(ell-1)`, and `m-1>=n/ell-2`. Combining these inequalities gives

\[
 B<\frac dm\binom mb
 \le\binom mb-\binom tb.
\]

Thus `t<m` forces strict inequality. This proves both the bound and the complete equality classification.

## Conclusion

The complete exact author theorem receives **B ACCEPT**, independently of the existing A7 verdict. The argument is finite, analytic, covers arbitrary composite moduli, all residues, rounding, inactive points, and the zero/small-set bases, and does not rely on an unexecuted computation. A7's signature is on exactly the same author pin. The source's abstract and Eq.(2) explicitly establish an eventual threshold for fixed parameters, and the closing Section2 paragraph suggests polynomial dependence on k. The fixed-modulus theorem faithfully answers that scoped reading. The text does not explicitly settle whether a single exponent for variable ell was intended; I do not certify that stronger original or increase the unqualified original count. A single exponent uniformly in `ell` is an additional unresolved strengthening, and the already-known parity-only existence statement is not a new original.

The [linear stability companion](linear-stability-agent45.md) derives a uniform linear edit-stability bound from these estimates, including an exact characterization one member below the maximum.
