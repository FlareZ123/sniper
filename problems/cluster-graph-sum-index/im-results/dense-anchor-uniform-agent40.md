# Uniform dense-anchor exclusion and common lattice rigidity

**Author-level analytic theorem, 2026-12-04, Agent40, issue #2092.** Independent review and scoped external priority remain pending. This closes the opposite-half-lattice dense branch for every order (t\ge11), not the unrestricted three-clique problem.

Write (R(A)=\{a+a':a,a'\in A,\ a\ne a'\}). For a finite integer set (A) of size (t\ge2), let (d_A=\gcd(A-A)>0), (\ell_A=(\max A-\min A)/d_A), and (e_A=\ell_A-t+1). Call (A) dense if (|R(A)|\ge 2t-3+e_A=\ell_A+t-2). This is the definition in [Agent27's same-lattice theorem](dense-anchor-separation-agent27.md), exact blob `30a56b7788b2494c4c353ca487974777cc915133`.

## Main theorem

If (t\ge11) and three pairwise disjoint integer sets (A,B,C), each of cardinality (t), have common restricted palette (P=R(A)\cup R(B)\cup R(C)) with (|P|\le3t-5), then:

1. **None of (A,B,C) is dense.** In particular no arithmetic progression can be a clique.
2. All three individual difference gcds are equal to one (d). There is an integer (a) such that each clique is contained entirely in either (a+d\mathbb Z) or (a+d/2+d\mathbb Z). (The latter is impossible for odd (d).)
3. In the joint primitive normalization, either all three gcds are 1, or all three gcds are 2 and the three cliques split 2+1 between the two parities. Each individual primitive diameter satisfies (\ell_A,\ell_B,\ell_C\ge 2t-4), by the dense case of Lev's restricted-sum theorem.

The only finite dependency is the already available same-lattice dense separation theorem and the previously checked five-set palette bound (C_5(9)=2). The new opposite-phase exclusion uses no enumeration, no bound on label magnitudes, and no full Freiman--Lev conjecture.

## 1. Minimal restricted palettes determine their set

For a finite real set of size (r\ge2), increasing chains give (|R(X)|\ge2r-3). For (r\ge3), two distinct rational (r)-sets cannot have the same restricted palette of size (2r-3).

For (r=3), recover the three ordered labels from their ordered pair sums by solving the three linear equations. For (r=4), write (a<b<c<d). The only possible equality between two distinct restricted pair sums is (a+d=b+c); equality must occur at palette size five. Then the three smallest sums are (a+b,a+c,a+d). Thus (2a=(a+b)+(a+c)-(a+d)), and the rest are recovered.

For (r\ge5), multiply rational labels by a common denominator and normalize the individual difference gcd. Lev's Theorem 1 (JLMS 62 (2000), 27--40, [author PDF](https://math.haifa.ac.il/seva/Papers/rsa1.pdf)) gives (|R(X)|\ge r-2+\ell_X) if (\ell_X\le2r-5), and otherwise (|R(X)|\ge(1+\phi)r-6), (\phi=(1+\sqrt5)/2). The latter exceeds (2r-3) for (r\ge5). So minimality forces (\ell_X=r-1), hence a full AP. Its restricted palette, an AP of the same step, determines its first label and step. See [Agent6's precise use of Lev](palette-arrangement-agent6.md), current blob `96c8282495373b08fe4cec59ca47a899dde99338`, section 3; this is the published theorem, not the announced stronger recent result.

## 2. New general exterior charge, all budgets

**Lemma.** Let (Y,Z\) be disjoint finite subsets of one lattice (L=b+\mathbb Z\) with rational (b). Let (Q\supset R(Y)\cup R(Z)) be finite, and (\alpha<\beta\) be rational thresholds. Put
[
p_-=|Q\cap(-\infty,\alpha)|,\qquad
p_+=|Q\cap(\beta,\infty)|,\qquad
M=|L\cap(\alpha/2,\beta/2)|.
]
If (M\ge2), then
[
|Y|+|Z|\le M+4+p_-+p_+.
]

Proof: count the low vertices in each set at (\le\alpha/2\), with counts (u,v). Every distinct pair of low vertices in one set has sum strictly below (\alpha). Hence (u,v\le\lfloor(p_-+3)/2\rfloor) (also valid for counts zero and one). Their sum is at most (p_-+2), except possibly when (p_-) is odd, both counts equal (r=(p_-+3)/2), and (u+v=p_-+3). In this exceptional case both low restricted palettes attain the minimum (2r-3=p_-) and are identical. Section 1 rules this out for (r\ge3). Thus the sole possible excess is (p_-=1,u=v=2).

In that case order the four distinct low labels (x_1<x_2<x_3<x_4\le\alpha/2). Equal sums require the two pairs to be exactly \(\{x_1,x_4\}\) and \(\{x_2,x_3\}\). The smaller member in either pair is at most (x_2\le\alpha/2-2). Let (w\in L) be the first lattice point strictly above (\alpha/2), which is at most (\alpha/2+1). If it belonged to either set, its sum with that set's smaller low label would be below (\alpha), and distinct from the existing low pair sum (the new vertex exceeds both low partners). This contradicts (p_-=1). Thus the exceptional extra low vertex is charged to a vacant first strict-middle slot.

Reflecting the argument gives the identical high-side charge, counting vertices at (\ge\beta/2). Because (M\ge2), the two potentially charged vacant middle slots are distinct. Add low, middle, high counts, subtracting each forced vacancy. This proves the lemma. In particular it holds for arbitrarily large budgets, not only for at most two outside colors.

## 3. Application: no dense anchor

Suppose (A) is dense. Normalize by its minimum and difference gcd, so (A\subset[0,\ell]\cap\mathbb Z), (\ell=t-1+e); (B,C) are now rational. Apply the same affine transformation to colors. There are at most (E=t-2-e) colors in (P\setminus R(A)). Agent27's same-lattice theorem excludes a competitor wholly in \(\mathbb Z\).

For completeness the residue reduction from [Agent43's half-lattice theorem](dense-half-lattice-agent43.md), exact blob `75cfb0818e85f3a84a93c80c469a9e3c7a3deb8f`, section 1, works for every (t\ge11): partition a competitor by unordered pairs of opposite residues modulo 1. If there are two or more parts, all sums between one part and the rest are nonintegral. Their ordinary sumset has at least (t-1) colors (increasing-chain bound), contradicting (E\le t-2). The competitor is thus integral, strictly half-integral, or in one non-self-complementary pair of residues. In the last case, for odd (t=2m+1) the larger fiber has at least (2(m+1)-3=t-2) nonintegral restricted colors. For even (t=2m), unequal fibers already give at least (2m-1); equal fibers require at least (2m-2=t-2) colors in their union, since equality at (2m-3) would give identical minimal palettes for disjoint fibers, impossible by section 1. (If just one residue is used its entire restricted palette is nonintegral.) This excludes the non-self-complementary case if (e\ge1).

If (e=0), the anchor is the full interval ([0,t-1]\cap\mathbb Z) and any non-self-complementary competitor consumes the entire (t-2) outside budget in nonintegral colors. A strictly half-integral other competitor then has all restricted colors in (R(A)). Minimal-palette uniqueness forces it to be (A), impossible. If both competitors use non-self-complementary pairs, for odd (t) their larger fibers would have identical minimal palettes, impossible. For even (t=2m\ge12) their four disjoint (m)-fibers would have at most (2m-2) joint restricted colors, contradicting (S(3K_m)\ge2m) (Agent6's (C_5(9)=2) and exact rank trimming, section 1--2 of [palette-arrangement theorem](palette-arrangement-agent6.md), also independently checked in the repository). Scaling by a common denominator permits applying the integer theorem to the rational fibers. Thus in all cases both competitors must be on (L=1/2+\mathbb Z).

Let (\alpha=\min R(A)\ge1), (\beta=\max R(A)\le2\ell-1). All outside-interval colors lie outside (R(A)), hence (p_-+p_+\le E). The strict middle half-lattice slots are within ((1/2,\ell-1/2)), so (M\le\ell-2). Since (R(A)) contains at least (2t-3) distinct integers, (\beta-\alpha\ge2t-4), ensuring (M\ge t-3\ge2). Apply section 2:
[
2t=|B|+|C|\le M+4+E\le\ell+2+t-2-e=2t-1,
]
contradiction. The sharp one-unit contradiction closes the entire dense branch.

## 4. Common lattice for the remaining nondense branch

In fact the residue argument proves a useful general fact: for any anchor (X) with (|R(X)|\ge2t-2) in a triple of total palette at most (3t-5), at most (t-3) colors are outside its sum lattice after normalization by its individual gcd. Consequently both competitors are each integral or strictly half-integral in that normalization, without needing any density hypothesis: the two-group and non-self-complementary obstructions above use only this outside budget.

By section 3 no clique is an AP; section 1 therefore gives (|R(X)|\ge2t-2) for every clique. Hence for any ordered pair (X,Y), the differences in (Y) are multiples of (d_X), so (d_X\mid d_Y). Symmetry forces common gcd (d). Taking one anchor minimum (a), the residue conclusion yields exactly the phases in the theorem. If just one phase occurs, joint difference gcd is (d); if both occur, it is (d/2), an integer because the original labels are integers. This proves the joint primitive classification. Finally Lev's published inequality in the diameter branch (\ell_X\le2t-5) would imply density, already excluded; hence every individual primitive diameter is at least (2t-4).

## Scope

This replaces the finite (t=11,12) opposite-phase dense census by one uniform analytic bound, and strengthens the prior at-most-one-dense result to zero. The remaining nondense three-clique problem is an equal-individual-gcd, two-phase packing problem. No claim is made to solve that remaining branch or to have settled all (S(nK_t)). New theorem is author-level, not a counted original solution. Independent review, especially of the existing same-lattice dependency, is still needed.
