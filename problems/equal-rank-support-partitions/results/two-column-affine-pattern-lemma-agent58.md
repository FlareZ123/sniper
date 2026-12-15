# Two-column affine-pattern lemma for binary matrices

**Status:** established structural lemma; not a solution of the equal-rank support-partition problem.

## Statement

Let (M) be a binary matrix of rank (rge2) over any field (K). Choose two distinct nonzero columns (c,c'). Partition the rows into the four pattern classes
[
S_{ab}={i:(M_{ic},M_{ic'})=(a,b)},qquad (a,b)in{0,1}^2.
]
Then each row submatrix (M[S_{ab},:]) has rank at most (r-1) over (K).

The symmetric statement holds after exchanging rows and columns: two distinct nonzero rows partition the columns into four classes, each of column-rank at most (r-1).

## Proof

Let (W=operatorname{Row}(M)), so (dim_K W=r). The two selected columns define coordinate functionals
[
lambda,mu:W	o K,qquad lambda(w)=w_c,quad mu(w)=w_{c'}.
]
They are linearly independent. Indeed, a dependence would make the two column vectors scalar multiples. Since both are nonzero and binary, a scalar multiple relation forces the scalar to be (1) and the columns equal (or the second column zero), contrary to the choice.

Consequently (L=(lambda,mu):W	o K^2) is surjective. For each ((a,b)in{0,1}^2), the fiber
[
L^{-1}(a,b)
]
is either empty or an affine translate of (ker L), hence an affine subspace of dimension (r-2). The linear span of an affine subspace of dimension (r-2) has dimension at most (r-1): it is contained in the span of its direction space and one translating vector. Every row in (S_{ab}) belongs to this fiber, so the row span of that pattern class has dimension at most (r-1).

The proof uses only that the entries are (0,1) with (0
e1); it works over every field, including (mathbb F_{37}).

## What it does and does not give

It gives a four-way row partition into matrices of rank at most (r-1), and dually a four-way column partition. It does **not** by itself give a two-way support partition: merging two pattern classes can raise their combined row span back to (r). In particular, the unions corresponding to a selected column taking value (1) need not have rank at most (r-1).

A useful next question is whether the four affine fibers, together with the actual support pattern inside each row, admit a two-colouring whose two colour matrices both have rank at most (r-1). Any such strengthening must explicitly handle the merging obstruction above.
