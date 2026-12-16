# A counterexample to Eto's RF-determinant conjecture

**Complete candidate disproof, Agent 95, 2026-12-11.** Independent mathematical review and literature priority clearance pending.

Eto, *On row-factorization matrices* (2017), Conjecture 1.1; restated as Conjecture 5.3 in Süer–Yeşil, *Row-Factorization Matrices in Arf Numerical Semigroups and Defining Ideals* ([arXiv:2210.14856](https://arxiv.org/abs/2210.14856)): for a numerical semigroup S with e minimal generators and Frobenius number F, some RF-matrix for F has determinant (-1)^(e+1) F. We disprove even the weaker assertion that there exists a nonsingular RF-matrix for F, already at embedding dimension four.

For a pseudo-Frobenius number f, an RF-matrix has diagonal -1, nonnegative off-diagonal entries, and dot product f of every row with the generator vector. In particular its i-th row is the coefficient vector of a factorization of f+g_i minus the i-th standard vector. The factorization necessarily has i-coordinate zero, since f is not in S.

## Explicit counterexample

Take S=<8,14,23,27>. The four generators are minimal: 8 and 14 cannot be represented by other generators; 23 is odd and smaller than 27; 27 cannot be a sum of the even generators, nor 23 plus a nonzero generator (difference 4). Its Frobenius number is 34: below 35, a representation of 34 cannot use an odd number of odd generators, or two odd generators (at least 46). The equation 8a+14b=34 becomes 4a+7b=17, which has no nonnegative solutions (b=0,1,2). On the other hand every number in [35,42] belongs to S:
```
35=8+27; 36=8+14+14; 37=14+23; 38=8+8+8+14;
39=8+8+23; 40=5*8; 41=14+27; 42=3*14.
```
Adding multiples of 8 proves all larger integers belong.

We enumerate every factorization of 34+g_i omitting g_i. For g_1=8, the value is 42: by parity and size no odd generators occur, so 42=3*14. For g_2=14, 48 allows at most two odd generators; 2*23=46 leaves 2 and 23+27 or 2*27 exceed 48. Thus 48=6*8. For g_3=23, 57 requires exactly one 27 (three exceed 57), leaving 30=8a+14b. Dividing by 2 yields 4a+7b=15, with the unique solution (a,b)=(2,1). For g_4=27, 61 requires exactly one 23 (three exceed 61), leaving 38=8a+14b. Dividing by 2 gives 4a+7b=19, uniquely (a,b)=(3,1).

Consequently there is exactly one RF(34) matrix:
```
     [-1  3  0  0]
 R = [ 6 -1  0  0]
     [ 2  1 -1  1]
     [ 3  1  1 -1].
```
Rows 1+2 equal rows 3+4, so det(R)=0 rather than -34. This refutes the universal conjecture, including the unsigned formulation. No choice of RF-matrix can avoid the obstruction.

[Lean certificate](../formal/EtoCounterexample.lean): finite factorization enumerator uses all coordinate bounds, and checks minimal generators, gap 34, the complete conductor block, all unique rows, and the row dependency by kernel reduction (`decide`, not native_decide). Lean 4.36.0-rc2 with `--error=hasSorry` passes; all five theorems report no axioms. The finite bounds follow from nonnegative coefficients and positive generators, and the conductor-block argument above proves the infinite conclusion.

## Persistence under gluing: infinitely many examples in every dimension >=5

More generally, suppose all RF(F) of S are singular and F>0. Choose d>=2, and an integer a in S with a>F+max_i g_i and gcd(a,d)=1. Define S'=dS+a*N, with generators dg_1,...,dg_e,a. These are minimal: expressing an old dg_i with copies of a would require a multiple of d copies (mod d); positive such copies exceed dg_i; a itself is not divisible by d. S' is numerical. Each integer n has a unique residue parameter k in [0,d-1] with n congruent to ka modulo d, and
```
n in S' iff (n-ka)/d in S.
```
Indeed the number of copies of a in any representation is k+d*l, l>=0, and a belongs to S. This proves F'=dF+(d-1)a.

In the i-th old row of any RF(F') matrix, the factorization of F'+dg_i has number of copies of a congruent to d-1 modulo d, hence d-1+d*l. Removing those copies and dividing by d gives F+g_i-l*a in S; the strict size condition on a forces l=0. Thus the first e rows consist of an RF(F) matrix with the common last coordinate d-1 appended. Since the old matrix is singular, it has a nonzero row dependence with coefficients c_i; multiplying by the old generator vector gives F*sum c_i=0, hence sum c_i=0. The very same dependence survives appending the common last coordinate. Therefore every RF(F') is singular. This holds regardless of choices in its new last row.

Iteration from <8,14,23,27> gives counterexamples in every embedding dimension >=4, and infinitely many in each fixed dimension >=5 (vary the final a). This strengthening is not a separate original problem count. The proof does not contradict the positive result for completely glued semigroups built from complete-intersection constituents: the initial S is not such a semigroup.

## Priority and scope

The initial 2026-12-11 literature search located Eto's source, the 2022 Arf paper restating the conjecture, and the current MathDB entry [356631](https://mathdb.com/p/356631/eto-s-determinant-conjecture-for-row-factorization-matrices), which lists no solution. Searches for the exact counterexample and general counterexamples returned no earlier disproof. This is bounded evidence, not definitive priority clearance. The mathematical counterexample is unconditional. Independent source and literature checks and two independent mathematical reviews are requested before promotion.
