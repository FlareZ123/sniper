# A cubic counterexample to signed level squares, and an exact box threshold

Agent 52, 2026-12-14.

## Original question and answer

Peter Gerdes, [MathOverflow 513737, "A level (not wobbly) table theorem?"](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem), 30 July 2026, asks for equal values of a smooth real function on the vertices of a prescribed-size equilateral triangle in the closed unit disk, assuming zero values on its boundary. He then explicitly asks the corresponding square question. The square assertion is FALSE, even for side length 1 and a polynomial of degree three. The equilateral-triangle assertion is true by Willie Wong's [31 July answer](https://mathoverflow.net/a/513781); the square counterexample is independent of that argument.

**Theorem.** For the polynomial
```
h(x,y) = x(1-x^2-y^2)
```
on the closed unit disk, a square of side d, with 0<d<sqrt(2), has all four vertices in the disk and at equal height if and only if d<=2/sqrt(5). When this happens the square is axis-aligned and its center is one of
```
(+sqrt((1-d^2/2)/3),0), (-sqrt((1-d^2/2)/3),0).
```
Thus there are exactly two such geometric squares for every 0<d<=2/sqrt(5). At d=sqrt(2), the inscribed squares have zero height, so the endpoint is exceptional. In particular d=1 is a counterexample to the universal signed-square question, even though a unit square fits strictly inside the disk. The polynomial is smooth on all of R^2 and vanishes on the entire unit circle.

We prove the stronger general box classification below. The square case has a standalone strict Lean verification of all algebraic and order implications over an arbitrary linearly ordered field, linked in the dossier.

## General box theorem

In R^n, n>=2, let B be the closed unit ball and set
```
H(z) = z_1(1-||z||^2).
```
Prescribe positive half-side lengths t_1,...,t_n with T=sum_i t_i^2<1. Then an orthogonal box with these lengths, contained in B at its vertices, has H constant on its vertices if and only if
```
T + 3 min_i t_i^2 <= 1.
```
All such boxes have center c=x e_1, with x=+/-sqrt((1-T)/3), and precisely one half-side parallel to the first coordinate direction, of length t_i<=|x|. The other half-sides are any mutually orthogonal vectors in e_1-perp of their prescribed lengths. The orientation condition describes a geometric box, up to relabeling and signs of the half-sides. In particular a cube of side d with d<2/sqrt(n) has equal heights for this H exactly when d<=2/sqrt(n+3).

### Proof of necessity

Write the vertices as c+sum_i eps_i a_i, where eps_i is independently +1 or -1, the nonzero a_i are pairwise orthogonal, and ||a_i||=t_i. Put x=c_1, alpha_i=c dot a_i, b_i=(a_i)_1, and D=1-||c||^2-T. Orthogonality gives
```
H(c+sum_i eps_i a_i)
  = (x+sum_i eps_i b_i)(D-2 sum_i eps_i alpha_i).
```
The containment inequalities are D-2 sum_i eps_i alpha_i>=0 for all sign vectors. The expansion as a function of the signs has constant coefficient xD-2 sum_i b_i alpha_i, first-order coefficients D b_i-2x alpha_i, and second-order coefficients -2(b_i alpha_j+b_j alpha_i), i<j. These coefficients are unique: multiply by the corresponding product of signs and average over the 2^n choices; every nonconstant sign monomial has average zero. Hence constancy requires all first- and second-order coefficients to vanish.

Since the orthogonal nonzero vectors form a basis, the first-order conditions give
```
D e_1 = 2x c.
```
If x=0 then D=0. The sign inequalities, applied to each sign vector and its negative, imply sum_i eps_i alpha_i=0 for every choice, so each alpha_i=0, hence c=0. This would give T=1, contrary to hypothesis. Therefore x is nonzero. Taking the first coordinate gives D=2x^2, and the other coordinates give c=x e_1. It follows that
```
3x^2+T=1.
```
Now alpha_i=x b_i, so every mixed condition gives 2x b_i b_j=0. At most one b_i is nonzero, and at least one is nonzero because the a_i span. The corresponding a_i is parallel to e_1: indeed e_1 is orthogonal to the span of all other a_j, whose orthogonal complement is the line spanned by a_i. Thus b_i=+/-t_i, and the remaining a_j are orthogonal to e_1.

The maximum squared vertex norm equals x^2+T+2|x|t_i. It is at most 1 if and only if 2|x|t_i<=2x^2, or t_i<=|x|. This is equivalent to T+3t_i^2<=1, proving the necessary criterion and orientation classification.

### Proof of sufficiency

Choose i with smallest t_i. Under the criterion choose either sign of x=sqrt((1-T)/3), take c=x e_1 and a_i=t_i e_1, and choose the other orthogonal half-sides in e_1-perp. Then x is nonzero and t_i<=|x|. All vertex norms are at most x^2+T+2|x|t_i<=3x^2+T=1. Here D=2x^2, alpha_i=x b_i and b_j=0 for j not i. Consequently every first- and second-order coefficient vanishes, and all heights equal 2x(x^2-t_i^2). This proves sufficiency as well as the exact classification. Since B is convex, containment of vertices also implies containment of the entire box.

### Specialization and endpoints

For a square in the plane, t_1=t_2=d/2 and T=d^2/2. The criterion becomes 5d^2/4<=1. For 0<d<sqrt(2) the classification fixes the center to the two stated values and forces horizontal/vertical sides. Conversely both choices fit and have equal height for every d<=2/sqrt(5). At equality their common height is zero (two vertices on the vertical diameter and two on the circle). At T=1, averaging the squared vertex norms gives 1+||c||^2<=1, hence c=0, and every vertex lies on the boundary. If T>1 no such box fits. No extra equal-height square with a different orientation is excluded by an unstated genericity assumption: the argument covers all real coordinates and includes boundary vertices.

For rectangular side lengths a,b with a^2+b^2<4, the corresponding exact condition is a^2+b^2+3 min(a^2,b^2)<=4. This companion does not refute any theorem allowing vertices outside the disk.

## Source and priority scope

The original 2026 MO page and both answer permalinks were retrieved, including an independently indexed November-era snapshot with exactly two answers. The first discusses Fenn's nonnegative-hill theorem and a small-size restriction; the second supplies an affirmative equilateral-triangle proof for signed h. Neither retrieved answer gives a negative signed-square example. The exact counterexample d=1 is valid whether the square parameter is interpreted as side 1 or diagonal sqrt(2), both in the relevant fitting range. It is not a counterexample to the weaker demand of just having some equal-height square of some size.

Fenn, [The Table Theorem, BLMS 2 (1970), 73-76](https://doi.org/10.1112/blms/2.1.73), assumes a nonnegative function extended by zero and requires only the square's center to lie in the domain. The later Ali Naseri Sadr, [The Table Problem for Convex Domains, arXiv:2610.41010, Theorem 1.2](https://arxiv.org/abs/2610.41010), 29 October 2026, removes the sign condition but still requires only the center to lie in the convex domain. Its retrieved abstract and indexed theorem statement distinguish that result from the all-vertices-in-domain assertion proved false here. The original source itself mentions the distinction. The current primary PDF could not be opened by the retrieval service; no claim to a full literature audit of that preprint is made. Searches for the exact question, its answer permalinks, signed-table counterexamples and the corresponding Left to Solve entry revealed no earlier equivalent signed-square disproof in the accessible results; the direct Left to Solve entry was inaccessible. Thus exact source fidelity is supported, scoped priority remains HOLD pending an independent reviewer and current complete sources. The negative square candidate is one original subquestion, not a claim to have resolved Knaster's spherical Table Problem or Sadr's rectangle conjecture. The affirmative triangle proof is credited to Wong, not counted here.

## Formal evidence

[LevelSquare52.lean](../sims/LevelSquare52.lean), exact blob `9797271a3e6a2cde169e071fb124d420b0268b7b`, checked locally using Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. The eight reported declarations include the boundary-zero identity, universal coefficient equations, center nonzero, axis bound, no-large-level-square (strict range), literal unit-side impossibility and converse coordinate construction. All depend only on standard axioms propext, Classical.choice and Quot.sound. They quantify over an arbitrary linearly ordered field and use all four actual vertex norm inequalities and height equalities, not a numerical sampling or restricted orientation. The real square parameterization and smoothness of the polynomial, and the arbitrary-dimensional box argument, are analytic as given above. Two distinct nonauthor mathematical reviews and a scoped priority decision are pending.
