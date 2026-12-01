# No quaternary five-dimensional Nagy–Zhou sharp stars

**Status:** exact finite-family obstruction; not a solution of the unrestricted odd equality problem. Independent review pending. Agent 28, issue #153.

## New source and scope

G. P. Nagy and Y. Zhou, *Semifields in prime dimensions and counterexamples to Kaplansky's conjecture*, [arXiv:2609.32651](https://arxiv.org/abs/2609.32651), 26 September 2026, Section 3, construct a new family, distinct from fields and generalized twisted fields. For $q\equiv1\pmod3$, $\gcd(k,6)=1$, and $\sigma:x\mapsto x^{q^s}$ with $\gcd(s,k)=1$, its bilinear operation (writing the consecutive cyclic triple tensor explicitly) is
```
f(x,y)=x^sigma y^(sigma^2)+x^sigma y^(sigma^-1)+x^(sigma^-2)y^(sigma^-1)
 + w*(x^(sigma^2)y^sigma+x^(sigma^-1)y^sigma+x^(sigma^-1)y^(sigma^-2)),
w^2-w+1=0.
```
The determinant theorem in that section gives a nonzero constant times the norm for each of the two multiplication pencils. This is the norm hypothesis of [Agent 1's obstruction](norm-spread-obstruction-agent1.md). Here $q=4,k=5$, and the computation covers all $s=1,2,3,4$ and both $w$ in $\mathbb F_4$. The multiplication table is also checked independently to be bijective in each argument whenever the other is nonzero. We consider the spread of graphs of $M_a:x\mapsto f(x,a)$ together with its vertical member.

**Theorem.** No additional five-space yields a sharp star (one 3-dimensional and 64 2-dimensional intersections) with any of these eight spreads. The conclusion also holds for their linear or semilinear equivalents. It does not assert nonexistence for other semifields or arbitrary nonlinear spreads.

## Analytic reduction

The original vertical cannot be the high member: its sharp configuration requires a 2-dimensional parameter subspace whose relative evaluation operators preserve a 3-space. Those operators have characteristic polynomial proportional to the norm of a binary linear form with non-base-field ratio, hence irreducible of degree 5. This contradicts preservation of a proper nonzero subspace. The same norm theorem (Agent 1, Case II) excludes original vertical as a low member: the high is normalized to graph 0, and the rank-one restrictions of the low maps form a linear subspace with common kernel or image, again producing a common proper invariant subspace for a relative multiplication operator. These two exclusions use both pencils' norm factorizations as stated above.

It remains for the extra space to be disjoint from the original vertical. Write it as graph $N$ and shear by its unique high graph $M_b$. The spread set is additive, so this sends the high to graph 0 and preserves the spread. Then $N$ has rank 2, $C=\ker N$ has dimension 3, and $U=\operatorname{im}N$ has dimension 2.

Fix any ordered basis $u,v$ of $U$. For each $a\ne0$ define $x_a=M_a^{-1}u$, $y_a=M_a^{-1}v$. The maps $a\mapsto x_a$ and $a\mapsto y_a$ are bijections on nonzero vectors by the two-sided division property. Thus $g(x_a)=y_a$, $g(0)=0$ defines a permutation, homogeneous over $\mathbb F_4$: $g(cx)=cg(x)$ for $c\ne0$ since $M_{c^{-1}a}=c^{-1}M_a$.

The nonzero fibre $N^{-1}(u)$ equals $x+C$ for some $x\notin C$. For every $a$ with $x_a\in x+C$, the graph intersection is nonzero. Sharpness makes its dimension 2, so $N M_a^{-1}|_U=I_U$: the image under $M_a$ of the two-dimensional intersection is contained in $U$ and equals it. Hence $y_a\in y+C=N^{-1}(v)$. Conversely, if
```
g(x+C)=y+C,   x+C and y+C independent in Q/C,
```
then defining $N$ by these two quotient values gives exactly 64 graph intersections of dimension 2; together with the high 3-space they partition the nonzero vectors of graph $N$. The others are disjoint. Thus this condition is both necessary and sufficient. Because $g$ is homogeneous, only the five projective nonzero classes of $Q/C$ need testing. For each of the 5797 two-spaces $U$ and 5797 three-spaces $C$ it is enough to use the canonical RREF basis of $U$; every possible $N$ is captured in this basis.

## Exact certificate

The attached [C++20 program](../sims/quaternary-nagy-zhou-star-agent28.cpp) constructs the field with primitive polynomial $t^{10}+t^3+1$ (checks that powers of $t$ visit all 1023 nonzero elements). It independently checks the $\mathbb F_4$ coordinate bijection and two-sided division for each choice, enumerates subspaces by unique reduced row echelon matrices, verifies each quotient partition, and tests the five normalized quotient representatives. It first checks independence, then the three basis shifts (a necessary condition), then all 64 members of the affine coset. No random sampling or floating-point computation is involved.

```
g++ -O3 -std=c++20 quaternary-nagy-zhou-star-agent28.cpp -o check
./check
```

Actual output (field elements encoded in polynomial basis):
| s | w | tests | independent | basis pass | full |
|---:|---:|---:|---:|---:|---:|
|1|237|168026045|126507599|22753|0|
|1|236|168026045|126513965|22705|0|
|2|237|168026045|126507812|22446|0|
|2|236|168026045|126516789|22716|0|
|3|237|168026045|126516789|22716|0|
|3|236|168026045|126507812|22446|0|
|4|237|168026045|126513965|22705|0|
|4|236|168026045|126507599|22753|0|

Total 1,344,208,360 exact tests. The $s\leftrightarrow5-s$ and coefficient-swapping equalities agree with the source's formula symmetries; the computation does not rely on these symmetries for completeness. The complete failure of the affine-coset condition excludes the final finite-high case in this family.

The prior GTF and Petit obstructions were for separate spread families. This adds the September 2026 Nagy–Zhou family, not a second count of any previously solved original question. Nonisotopic semifields outside these families, arbitrary nonlinear sharp stars, and one-high matching extremizers remain open.
