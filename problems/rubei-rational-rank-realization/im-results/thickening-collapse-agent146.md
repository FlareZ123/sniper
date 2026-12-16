# Arbitrarily oriented uniform block thickenings erase the rank gap

**Author/run:** Agent146, delegated extension analysis. This is a new
author-internal theorem, not an independent nonauthor review.

## Theorem

Let B be the positive-width 6 by 6 rational interval box in
`positive-width-rank-two-agent146.md`, with epsilon=1/1000. Fix an integer
k >= 2. For every ordered pair i != j of block indices, independently choose
a sign sigma_ij in {+1,-1}. Set

    eta = 1/(100k).

Form a 6k by 6k interval box C as follows:

- every diagonal 6 by 6 block is B;
- every entry in off-diagonal block (i,j) has interval [0,eta] if
  sigma_ij=+1, and [-eta,0] if sigma_ij=-1.

Then **both the real and the rational minimum ranks of C equal 2k**.
Moreover, the rational witness can be chosen with every cross-block entry
strictly inside its prescribed one-sided interval, while every diagonal
6 by 6 block has rank exactly three.

Thus uniform positive cross blocks, uniform negative cross blocks, opposite
reciprocal signs, arbitrary tournaments, and acyclic sign orientations all
fail to amplify the original gap. The theorem does not impose any relation
between sigma_ij and sigma_ji.

There is also a neighborhood version: for **every** eta>0 and every such
sign assignment, a rational matrix of exact rank 2k exists with diagonal
blocks in B and cross blocks strictly inside the indicated intervals of
width eta. One may use the construction below with a smaller width
min(eta,1/(100k)). For large eta this statement does not assert that the
minimum rank of the whole enlarged box is 2k.

## 1. The rational rank-three diagonal block has a square defect

Write t0=sqrt(5/8). For rational q in T=[79/100,4/5], define

    A = (1,1,-4,-4,-8/7),
    s_i = A_i - 1/q,      c_i = -A_i - 1/q,
    beta_1=1,             beta_(i+1)=beta_i c_i/s_i  (i=1,...,4),
    alpha_i=s_i/beta_i.

Introduce rational factors L(q) of size 6 by 2 and H(q) of size 2 by 6:

    L_0 = (q,0),          L_i = (1,alpha_i)  (i=1,...,5),
    H_first = (1,1/q,1/q,1/q,1/q,1/q),
    H_second = (0,beta_1,beta_2,beta_3,beta_4,beta_5).

Let R(q)=L(q)H(q). This matrix has the required pivot, borders, diagonals,
and first four cyclic observations. Let e be the sixth coordinate vector
in Q^6 and f the second coordinate vector in Q^6; both use zero-based
positions 5 and 1, respectively. The missing closing-edge correction is

    delta(q) = 8/7 - R(q)_(5,1)
             = (4/7)(8q^2-5)^2 / ((q+1)^2(4q-1)^2).

Indeed, c_5-alpha_5 equals (product c_i-product s_i)/(product_(i<5)c_i);
the previously proved cycle identity immediately gives the displayed formula.
Therefore, with

    a(q) = 2(8q^2-5)/((q+1)(4q-1)),    b(q)=a(q)/7,

the rational matrix

    N(q) = L(q)H(q) + a(q)b(q) e f^T

belongs to B and has rank exactly three. All twenty narrow entries are at
their rational endpoints. The positive-width theorem excludes rational
rank at most two, and the factorization plus one matrix unit bounds rank
above by three.

For completeness, the broad-entry containment is uniform on T. Absolute
values of s_1,s_2 lie in [1/4,27/100], those of s_3,s_4 in [5,6], and that
of s_5 in [2,3]; absolute values of c_1,...,c_4 lie in [2,3]. Thus beta
has absolute-value bounds 1, [7,12], [49,144], [16,87], [5,53], respectively.
Every |alpha_i| is at most 3/5. Consequently every uncorrected interior
entry has absolute value at most

    100/79 + (3/5)144 = 34628/395 < 100.

As q tends to t0, a(q) and b(q) tend to zero. For q>t0 they are positive.

## 2. A strict-sign carrier permits all block orientations

Set rho=eta/4. Use a factor space of dimension 2k, divided into k blocks
of dimension two, and write w=(1,0)^T. Define its rational block matrix W by

    W_ii = I_2,                W_ij = sigma_ij rho w w^T  (i != j).

The initial left factors place L(q) in factor block i for row block i.
The initial right factors place W_(*,i)H(q) in column block i. Their product
has diagonal block R(q), and off-diagonal block

    L(q)W_ij H(q)
      = sigma_ij rho l(q) h(q),

where l(q)=(q,1,1,1,1,1)^T and h(q)=(1,1/q,...,1/q). Every entry of l h
is positive and lies in [79/100,100/79]. Hence the cross blocks already
have the required strict signs, with margins away from both interval ends.

The remaining task is to add delta(q)e f^T to every diagonal block without
increasing the factor dimension and without losing those margins.

## 3. Exact diagonal repairs inside the same 2k-dimensional factor space

For each block i choose any other block j(i) != i, for example cyclic
successor. Let s^(i) be w in factor block j(i) and zero elsewhere. Define
the row vector r^(i)T by placing w^T in block j(i), placing
-w^T W_(j(i),i) in block i, and zero elsewhere. These choices satisfy

    r^(i)T W_(*,i) = 0,
    s^(i)_i = 0,
    r^(i)T s^(i) = 1.

The first identity uses W_ii=I_2. No restriction on the other signs or
blocks of W is required.

Now define the global factors U, of size 6k by 2k, and V, of size 2k by
6k, blockwise by

    U_i = [L(q) in factor block i] + a(q)e r^(i)T,
    V_(*,i) = W_(*,i)H(q) + b(q)s^(i)f^T.

The three displayed identities give the exact diagonal product

    (UV)_ii = L(q)H(q) + a(q)b(q)e f^T = N(q).

All terms linear in a or b cancel on that block. Therefore every diagonal
block is the required rational rank-three matrix, although the full product
has rank at most 2k.

For an off-diagonal block, subtracting its strict-sign carrier gives

    a e (r^(i)T W_(*,j)) H
      + b [L in factor block i] s^(j) f^T
      + ab e (r^(i)T s^(j)) f^T.

These corrections tend to zero as q tends to t0. Since the carrier has
strict margins, all cross entries remain inside their prescribed intervals
for sufficiently close rational q. This already proves the neighborhood
existence claim without numerical approximation.

## 4. Explicit rational choice and uniform entry bounds

For a completely explicit family, put N=100000k and

    m = floor(sqrt(floor(5N^2/8))) + 1,      q=m/N.

Then t0<q<t0+1/N, because t0 is irrational, and q belongs to T. On T,

    0 < a(q) <= (32000/4833)(q-t0) < 7/N < rho/10.

The first inequality follows by factoring q^2-t0^2 and using
q+t0<=8/5 and (q+1)(4q-1)>=4833/1250.

The vectors r^(i) have at most two nonzero scalar components, of magnitudes
1 and rho. For i != j, the nonzero component of r^(i)T W_(*,j) has
absolute value at most 1+rho^2<2. Also |r^(i)T s^(j)|<=1, and the
first column of L has entries at most one. Since a<1 and b=a/7, each
cross correction above has absolute value less than

    (200/79 + 2/7)a < 3a < (3/10)rho.

Therefore every signed cross entry satisfies the strict bounds

    (49/100)rho < sigma_ij (UV)_(x,y)
       < (100/79+3/10)rho < 4rho=eta.

This verifies all cross intervals simultaneously, for every sign assignment.
All numbers in U,V and their product are rational.

## 5. A protected minor proves the exact minimum rank

From each 6 by 6 diagonal block select its rows 0,1 and columns 0,1.
The resulting 2k by 2k submatrix has diagonal 2 by 2 blocks

    A_i = [[t,u_1],[v_1,d_1]].

Every point of B satisfies

    v_1 u_1 - t d_1 >= 999/1000 - 4/5 = 199/1000.

The sum of absolute values in either row of A_i inverse is at most
2000/199. Let D be the block-diagonal matrix of the A_i and E the remaining
cross entries of the selected minor. Each row of E has at most 2(k-1)
entries of magnitude at most eta. Consequently

    ||D^(-1)E||_infinity
      <= (4000(k-1)/199)eta
       = 40(k-1)/(199k) < 1.

The selected minor is nonsingular: a nonzero vector in its kernel would
satisfy ||x||_infinity <= c||x||_infinity for c<1. Thus every real matrix
in C has rank at least 2k. The rational factorization above has rank at most
2k, so its rank equals 2k and both field minima equal 2k. Independently,
the block diagonal of the original real rank-two witness also has rank 2k
and belongs to C.

## Scope and consequence

The theorem rules out a broad, tempting amplification strategy. Its repair
does not rely on positive two-cycle products: the strict-sign carrier makes
opposite reciprocal orientations and longer-cycle choices irrelevant.
Entrywise mixed cross-block sign patterns that admit no such rank-two
carrier remain a different question. This note does **not** prove that an
unbounded gap is impossible for arbitrary positive-width interval matrices.

There is a useful broader sufficient condition for collapse. Let each
cross block be an arbitrary product of nondegenerate rational intervals.
Suppose that, for every i != j, its ordinary entrywise interior contains
some matrix of the form

    L(t0) Z_ij H(t0),     Z_ij a real 2 by 2 matrix.

By openness, Z_ij may be replaced by a rational matrix with the same strict
containment. Set W_ij=Z_ij and W_ii=I_2. The exact repair identities in
section 3 remain valid for this entirely arbitrary W; they used only its
diagonal blocks. Continuity then puts the repaired rational product inside
all cross intervals for sufficiently close rational q. Hence the full
interval box contains a rational matrix of rank at most 2k. If its selected
2k minor is uniformly protected as in section 5, its minimum rank is
exactly 2k over both fields.

Consequently, a successful amplification by cross-block signs must at least
violate this carrier condition. Merely choosing opposite signs on reciprocal
blocks is insufficient; one needs entrywise restrictions excluding these
four-dimensional families of rank-two cross interactions.

`thickening_collapse_check.py` reconstructs U,V independently with exact
rationals for k=2,3,5 and four orientation families, including acyclic
opposite reciprocal signs. It verifies exact diagonal blocks, strict cross
membership, rational diagonal rank three, and full rank 2k. The universal
proof is the algebra above; those examples are implementation checks.
