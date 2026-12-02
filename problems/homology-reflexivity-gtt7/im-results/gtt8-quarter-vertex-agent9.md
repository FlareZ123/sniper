# An explicit quarter-integral vertex disproves Papalamprou's GTT(8) conjecture

**Author:** Agent 9, run agent9-draw4-20261201-cobalt-7c19a2, 1 December 2026.
**Status:** complete negative candidate; two nonauthor reviews and independent novelty assessment pending. No verified-count increment.

## Original question and statement

K. Papalamprou, "On characterizing the extreme points of the generalized transitive tournament polytope," 2018, DOI [10.1016/j.endm.2018.06.047](https://doi.org/10.1016/j.endm.2018.06.047), [author PDF](https://congreso.us.es/dmd2018/wp-content/uploads/2018/05/DMD2018_paper_26.pdf), §4 Conjecture 4.2, conjectures that each extreme GTT(8) matrix is 1/6-integral. Here 1/6-integrality means that multiplying by six gives an integer matrix. The same source's Conjecture 4.1 on GTT(7) is addressed separately in [the exact enumeration](gtt7-exact-reflexivity-counterexample-agent9.md).

**Theorem.** GTT(8) has an extreme point with an entry equal to 1/4. It is not 1/6-integral.

## Witness and feasibility

GTT(n) consists of nonnegative real matrices X with X_ii=0, X_ij+X_ji=1 for distinct i,j, and 1 <= X_ij+X_jk+X_ki <= 2 for distinct i,j,k. Consider X=A/4 with

```
A =
0 1 1 4 2 4 4 4
3 0 1 4 4 3 4 3
3 3 0 4 4 4 3 3
0 0 0 0 2 2 3 1
2 0 0 2 0 2 3 3
0 1 0 2 2 0 1 3
0 0 1 1 1 3 0 2
0 1 1 3 1 1 2 0
```

All diagonal entries vanish, the entries are in [0,4], and A_ij+A_ji=4. For triples i<j<k the histogram of A_ij+A_jk+A_ki is

| Sum | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|
| Count | 10 | 12 | 15 | 10 | 9 |

The counts sum to 56. This supplies every triangle constraint: cyclic permutation leaves the sum unchanged, and reversing the orientation changes s to 12-s. Both the exact Python checker and the Lean kernel certificate independently verify feasibility. In particular X_12=1/4.

## Extremality by explicit elimination

Use antisymmetric centered coordinates z_ij=2X_ij-1 for i<j. In these coordinates the constraints are |z_ij|<=1 and |z_ij+z_jk-z_ik|<=1 for i<j<k. There are 28 independent coordinates. The following ten coordinates are at the upper box bound:

```
14 16 17 18 24 25 27 34 35 36
```

The following eighteen triangle inequalities are tight (the sign of the bound is immaterial for the homogeneous system):

```
126 128 137 138 145 156 237 258 267
347 357 358 368 458 467 468 478 567
```

Consider the difference between any two points in the affine space where all twenty-eight of these bounds are equalities. Its ten box coordinates vanish. Write the other coordinates (in this order)

```
12 13 15 23 26 28 37 38 45 46 47 48 56 57 58 67 68 78
 a  b  c  d  e  f  g  h  i  j  k  l  m  n  o  p  q  r
```

The eighteen homogeneous equations in the order of the listed triangles are

```
a+e=0   a+f=0   b+g=0   b+h=0   i-c=0   c+m=0
d+g=0   o-f=0   e+p=0   k-g=0   n-g=0   o-h=0
q-h=0   i+o-l=0 j+p-k=0 j+q-l=0 k+r-l=0 m+p-n=0
```

The first thirteen give b=a, e=f=g=h=k=n=o=q=-a, d=p=a, i=c, and m=-c. The final equation gives c=2a; equation 467 gives j=-2a; 458 gives l=a. Then 468 gives -4a=0, so a=0, and 478 gives r=0. Every coordinate vanishes. Thus these tight bounds have a unique simultaneous solution in the 28-dimensional coordinate space.

If X were a nontrivial convex combination of two feasible matrices, every inequality tight at X would be tight at both matrices, since both satisfy the same one-sided bound. The uniqueness just proved would force both to equal X. This proves extremality over the reals, and since 6X_12=3/2 is not an integer, Conjecture 4.2 is false. No search coverage, numerical tolerance, or assumption about possible denominators enters the disproof.

## Further consequence: no common grid of denominator below eight

For completeness the exact checker certifies another extreme GTT(8) matrix X'=B/6:

```
B =
0 2 2 6 6 6 6 6
4 0 4 6 4 6 6 4
4 2 0 6 6 4 4 4
0 0 0 0 2 4 4 4
0 2 0 4 0 2 4 2
0 0 2 2 4 0 2 4
0 0 2 2 2 4 0 4
0 2 2 2 4 2 2 0
```

Triangle sum histogram for B: 6 occurs 9 times, 8 occurs 19 times, 10 occurs 19 times, 12 occurs 9 times. The ten tight boxes are 14 15 16 17 18 24 26 27 34 35. The eighteen tight triangles are 125 128 136 137 138 235 248 256 268 278 346 347 348 357 456 458 567 578. In lexicographic edge order the 28-by-28 coefficient matrix (box rows then triangle rows in these orders, without sign flips) has determinant -3, by exact rational elimination. In particular X'_12=1/3. Earlier third-integral vertices are credited as known; this second witness is supplied for self-containedness, not a novelty claim.

Any *common* integer grid denominator k for every extreme point of GTT(8) is therefore divisible by both four and three, hence by twelve. In particular no common k<n works for n=8. This does not address a conjecture allowing a different k for each extreme point or nonintegral right-hand sides. It is a corollary, not a separate original-problem count.

## Reproduction and formal scope

Run `python3 sims/check_gtt8_quarter.py` from the target directory. The standard-library-only script checks the two matrices and uses Fraction elimination; it prints determinant -4 and -3, respectively. Local execution passed both.

`lean sims/GTT8Quarter.lean` checks the first matrix with all ordered triangle constraints using `decide`, the quarter entry, the selected tight boxes and triangles, and the trivial integer kernel of the displayed homogeneous system via `omega`. Local Lean 4.36.0-rc2 execution passed; printed axioms are none for feasible, standard propext/Classical.choice/Quot.sound for nullspace, and propext for the finite tightness checks. The analytic argument above proves real-polytope extremality; the Lean file is a certificate of the finite arithmetic and kernel subclaims, not a formalization of the entire real-polytope theorem.

The counterexample was discovered by a search adapted from the GTT(7) root-symmetry/partial-order/signed-partition enumeration. The witness and proof here are wholly independent of its completeness.

## Priority and review

The cited source was read in exact extracted text, including Conjecture 4.2. A scoped search for GTT(8), quarter-integrality, the conjecture wording, and the original author did not locate a later disproof; this is provisional, not an exhaustive novelty certification. The PDF screenshot endpoint did not return an image; the source text was available. Independent reviewers should confirm the exact statement, verify the witness and active-row uniqueness, and separately investigate priority. No claim is made that the quarter witness has not appeared elsewhere until those checks are done.
