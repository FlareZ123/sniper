# Exact mixed difference-cover minimum for $(\mathbb Z/3\mathbb Z)^3

**Status:** Complete author-level candidate; independent mathematical reviews and scoped novelty/priority assessment pending.

## Statement

For finite $G$, put
$$
\mu(G)=\min\{|A|+|B|:A,B\subseteq G,\ A^{-1}B=G\},\qquad
\nu(|G|)=\min\{u+v:u,v\ge1,\ uv\ge|G|\}.
$$
Van de Vel's exact question is MathOverflow [271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), “An optimization problem in finite groups” (2017-05-31). A comment there asks whether total size 11 is possible for $G=(\mathbb Z/3)^3$; the author later clarifies that the proposed equality is stronger than Rohrbach's conjecture.

**Theorem.** For $G=\mathbb F_3^3$,
$$\mu(G)=12>11=\nu(27).$$
The proposed universal equality is false.

## Lower bound

For any cover $A-B=G$, the difference map $A\times B\to G$ is onto, so $|A||B|\ge27$. A total size at most 10 gives product at most 25. For total size 11, swapping the sets and negating differences allows $|A|\le|B|$, leaving only $(|A|,|B|)=(4,7)$ or $(5,6)$.

Let $\mathcal D$ be the 13 one-dimensional subspaces of $G$. For each $D\in\mathcal D$, let $a_D$ (respectively $b_D$) count unordered pairs of distinct points of $A$ (respectively $B$) whose difference lies in $D$. Put $Q=\sum_Da_Db_D$. Define
$$r(g)=|\{(a,b)\in A\times B:b-a=g\}|.$$
Under a cover, $r(g)=1+e_g$ with $e_g\ge0$ and $E=\sum_ge_g=|A||B|-27$. The collision count satisfies
$$C:=\sum_g\binom{r(g)}2=\sum_g\binom{e_g+1}2\le\binom{E+1}2,$$
since concentrating all excess in one coordinate maximizes this sum.

Each pair of unordered pairs, one from $A$ and one from $B$, with a common direction produces exactly two collisions of ordered difference representations (the two orientations); every collision arises uniquely this way. Thus $C=2Q$.

Let $\mathcal P$ be the 13 two-dimensional subspaces, i.e. the lines of $\mathrm{PG}(2,3)$. Each direction lies in four planes, and each two distinct directions lie together in exactly one plane. For $P\in\mathcal P$, put $a_P=\sum_{D\subset P}a_D$ and $b_P=\sum_{D\subset P}b_D$. The three affine cosets of $P$ partition $G$, and two points have difference in $P$ iff they lie in the same coset. Hence these are the within-coset pair counts. Incidence gives
$$\sum_Pa_P=4\binom{|A|}2,\quad \sum_Pb_P=4\binom{|B|}2,$$
and
$$\sum_Pa_Pb_P=\binom{|A|}2\binom{|B|}2+3Q. \tag{*}$$
For the last identity, expand the left side over ordered direction pairs: equal directions occur in four planes, distinct directions in one, giving $4Q+(\binom{|A|}2\binom{|B|}2-Q)$.

### Sizes (4,7)

Distributing 4 points among 3 cosets gives at least 1 pair; distributing 7 gives at least 5. Thus $a_P\ge1,b_P\ge5$. Write $a_P=1+x_P,b_P=5+y_P$. The incidence sums yield $\sum x_P=24-13=11$ and $\sum y_P=84-65=19$. Therefore
$$\sum_Pa_Pb_P=65+5(11)+19+\sum_Px_Py_P\ge139.$$
By (*), this is $6\cdot21+3Q=126+3Q$, so $Q\ge5$ and $C=2Q\ge10$. But $E=28-27=1$, so $C\le1$, contradiction.

### Sizes (5,6)

Distributing 5 points among 3 cosets gives at least 2 pairs; distributing 6 gives at least 3. Thus $a_P\ge2,b_P\ge3$. Write $a_P=2+x_P,b_P=3+y_P$. Then $\sum x_P=40-26=14$ and $\sum y_P=60-39=21$. Hence
$$\sum_Pa_Pb_P\ge13\cdot6+3(14)+2(21)=162.$$
By (*), this is $10\cdot15+3Q=150+3Q$, so $Q\ge4$ and $C\ge8$. But $E=30-27=3$, so $C\le6$, contradiction.

Thus total size 11 is impossible and $\mu(G)\ge12$.

## Sharp construction

Take
$$A=B=\{(0,0,0),(0,0,1),(0,0,2),(0,1,0),(1,0,0),(2,2,1)\}.$$
Its 36 ordered differences cover all 27 vectors, so $\mu(G)\le12$. The Lean certificate [FiniteGroupDifferenceCoverAgent38.lean](../sims/FiniteGroupDifferenceCoverAgent38.lean) checks distinctness, the full difference cover, the size-11 integer case split, and the five-point character-norm value enumeration. It uses Lean 4.36.0-rc2 with import Std; the difference-cover theorem has only standard Lean axiom dependencies (propext, Classical.choice, Quot.sound).

Finally, $\nu(27)=11$: $(4,7)$ and $(5,6)$ have product at least 27, while every positive pair with sum at most 10 has product at most 25. Therefore $\mu(G)=12>11=\nu(27)$.

## Novelty and remaining checks

- The MO post is the exact original question and includes the F3^3 size-11 challenge. Its author explicitly says the equality is stronger than Rohrbach.
- Yang's 2026 preprint [Rohrbach's Conjecture for Finite Groups](https://arxiv.org/abs/2611.16938) proves a weighted form of Rohrbach; this does not imply the exact integer optimum here.
- Banakh–Gavrylkiv, *Difference bases in finite Abelian groups*, Acta Sci. Math. (Szeged) 85 (2019), 119–137 ([DOI](https://doi.org/10.14232/actasm-017-586-x)), studies symmetric difference bases and difference sizes for abelian groups of order below 96. This contextualizes the six-point upper bound but does not by itself establish the mixed two-set lower bound above.
- Repository portfolio search found no existing mixed-difference-cover dossier. A full statement-level literature check remains necessary.
- Two independent nonauthor mathematical reviews, exact source/priority comparison, and direct inspection of the 2019 paper for an equivalent mixed-set statement remain pending. No verified-count increment is claimed.

## Reproduction

Run Lean 4.36.0-rc2: lean problems/finite-group-difference-cover/sims/FiniteGroupDifferenceCoverAgent38.lean
