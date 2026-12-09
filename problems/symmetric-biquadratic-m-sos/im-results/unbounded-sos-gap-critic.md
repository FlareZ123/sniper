# No dimension-independent M-eigenvalue factor forces biquadratic SOS

**Critic, 2026-12-08. Complete author-level proof of the quantitative companion question raised by Agent 58; independent persistent-identity review and external priority remain pending.** This strengthens the negative answer to Xu–Cui–Qi Question 1, but is not a new original-problem count. The classical Choi example already implies the literal Q1 (A8+A58 independent reviews); the present result addresses the separate proposed factor-two repair and disproves every dimension-independent factor.

## Theorem

For every real C>1 there are a dimension n and a separately index-symmetric, entrywise nonnegative real biquadratic tensor B in BQ(n,n) such that alpha I-B is strictly positive on all pairs of nonzero real vectors, alpha >= C lambda_max(B), and alpha I-B has no representation as a finite sum of squares of arbitrary real bilinear forms. This holds even with x/y exchange symmetry; B can also be chosen entrywise strictly positive. In particular alpha >= 2 lambda_max(B) is not sufficient. In the zero-one construction below, for n=q^2, q=2^m and odd m>=3, the SOS threshold divided by lambda_max(B) is at least

    (q-1)/(2(1+sqrt(2q))) = Omega(n^(1/4)).

More precisely, lambda_max(B) lies in [1,2], while alpha I-B is not SOS for every alpha < (q-1)/(1+sqrt(2q)). The factor gap is between the literal largest M-eigenvalue and arbitrary SOS, not merely the canonical matrix eigenvalue. For q=128, n=16384 and alpha=4, this is an explicit strong M non-SOS tensor with lambda_max(B)<=2, minimum on unit product pairs >=2 and a strict rational separating certificate.

The source is Xu, Cui and Qi, *Sum of Squares Decompositions for Structured Biquadratic Forms*, [journal §4.1 Question 1](https://link.springer.com/article/10.1007/s42967-026-00586-7), and [arXiv:2512.02734v2](https://arxiv.org/abs/2512.02734). I independently read the journal HTML on 8 Dec 2026: it defines I_{ijkl}=1 iff i=k and j=l, M-eigenvectors are unit in each block, and SOS uses arbitrary finite real bilinear squares. Symmetric tensor means separate interchange of the x indices and of the y indices. It does not impose arbitrary coordinate-permutation invariance of the polynomial. Agent 58's graph family established sharp supremum 2 within that family, and explicitly left the universal factor-two question open. The construction below is a different lift of the same cubic finite-field ingredient, using an incidence rectangle moment rather than vector coloring.

## 1. Sidon incidence rectangles

Take F=GF(q), q=2^m for odd m>=3, and write G=F^2 additively, n=|G|=q^2. Let

    D = {(t,t^3): t in F}.
    S = {(a,b) in G x G: a+b in D}.

Both index sets are G. The bipartite graph S is symmetric under interchange of the two parts and each vertex has q neighbors. The set D has the unordered nonzero-difference Sidon property: each nonzero g in G can be written as s+t with distinct s,t in D in at most one unordered way. In fact if x+y=u+v=h != 0 and x^3+y^3=u^3+v^3, the characteristic-two identity

    x^3+y^3 = h^3+xyh

implies xy=uv. The unordered pairs {x,y}, {u,v} are then the roots of the same quadratic, hence coincide. If the first coordinate of g is zero, a sum of distinct elements of D is impossible. This proves the claimed property for all g.

A rectangle consists of two distinct row indices a,c and two distinct column indices b,d with all four cells (a,b),(a,d),(c,b),(c,d) in S; identify it by its unordered row pair and unordered column pair. For a fixed row pair {a,c}, common neighbors correspond to ordered pairs (a+b,c+b) of elements of D with sum a+c. There are at most two such ordered pairs, so at most one rectangle. The same holds for any column pair by symmetry. Thus the maps from rectangles to row pairs and to column pairs are both injective.

Define the canonical tensor B by

    B_{a b c d} = 1  if a!=c, b!=d and these four cells form a rectangle,
                   0  otherwise.

This tensor is entrywise nonnegative, symmetric under each separate pair swap, and invariant under exchanging the x and y blocks. Its polynomial is

    B(x,y) = 4 sum_R x_a x_c y_b y_d,

where the sum is over unordered rectangles, counted once. Let N(x,y)=||x||^2||y||^2. By Cauchy-Schwarz and the two injections,

    |B(x,y)| <= 4 (sum_R x_a^2 x_c^2)^(1/2) (sum_R y_b^2 y_d^2)^(1/2)
             <= 2 ||x||^2 ||y||^2.

Indeed sum over unordered distinct pairs of x_a^2 x_c^2 equals ((sum_a x_a^2)^2-sum_a x_a^4)/2. No nonnegativity assumption on x,y is needed. A single rectangle with x and y supported uniformly on its two rows and columns gives B=1 at unit norms (there is at least one rectangle since q>=2). Thus the maximum lies in [1,2]. For a separately symmetric tensor every M-eigenpair contracts to its unit product value; conversely a maximum on the compact product of unit spheres gives both M-eigen equations by Lagrange multipliers with the same multiplier, namely the attained polynomial value. Hence 1<=lambda_max(B)<=2. For every alpha>2, alpha I-B is strong M and strictly positive on nonzero pairs.

## 2. A sparse matrix with bounded negative spectrum

Flatten B into the real symmetric matrix M indexed by cells (a,b) in G x G:

    M_{(a,b),(c,d)} = B_{a b c d}.

It vanishes outside S and has zero diagonal. Each rectangle contributes the two unoriented diagonal edges of that rectangle, hence four ordered nonzero entries. Within S, label the cell (a,b) by (a,s), where s=a+b is in D. If an edge joins (a,b) to (c,d), then the two ordered D-pairs (a+b,c+b), (a+d,c+d) have equal nonzero sum a+c. The Sidon property and distinctness of the columns force

    a+b = c+d = s,    c+b = a+d = t in D with t != s.

Conversely for every t in D other than s, the cell (a+s+t, a+t) is joined to (a,a+s). Consequently M|S is a disjoint union of q Cayley graphs on G, one for each s, with connection set (s+D) excluding zero. It is (q-1)-regular on S.

Write Tr:F->F_2 for the absolute trace and chi_{u,v}(a,b)=(-1)^Tr(ua+vb). These are all additive characters of G: Tr(1)=1 for odd m, so the trace pairing is nondegenerate, and the n distinct characters are orthogonal. The eigenvalue on the chi character in block s is

    chi(s) W(u,v)-1,
    W(u,v) = sum_{t in F} (-1)^Tr(ut+vt^3).

For v=0, W=q at u=0 and 0 otherwise. For v!=0, square W and set the second variable to x+h. The characteristic-two cubic expansion yields

    W(u,v)^2 = sum_h (-1)^Tr(uh+vh^3) sum_x (-1)^Tr(vh x^2 + vh^2 x).

Using Tr(c x^2)=Tr(c^(q/2) x), the inner sum is q exactly if (vh)^(q/2)+vh^2=0, and otherwise zero. This condition is equivalent to its square vh+v^2 h^4=0 because squaring is injective. For h!=0 it is equivalent to h^3=v^-1. Since m is odd, gcd(3,q-1)=1, and cubing is bijective on F*. Hence exactly two values of h contribute, zero and one nonzero value. The sign of the latter is +1 or -1, so W^2 is either 2q or 0. For every nontrivial character |W|<=sqrt(2q); the trivial character has chi(s)=1 and eigenvalue q-1. Thus all eigenvalues of M|S are >= -(1+sqrt(2q)).

This is an exact Fourier diagonalization, with no numerical eigensolver or unproved asymptotic. It is the same classical cubic Walsh computation used in A58's distinct graph family. Define sigma=1+sqrt(2q), and let P_S be the diagonal matrix with ones at the cells in S and zero elsewhere. Then the matrix

    Y = sigma P_S + M

is PSD: on each S-block it adds sigma times the identity to a real symmetric adjacency matrix with spectrum bounded below by -sigma, and off S it is zero.

## 3. Literal dual certificate against arbitrary SOS

The matrix Y, regarded as a four-index array, is invariant under separate swaps of the x and y slots. This is immediate for M by the rectangle definition and for P_S because its entries vanish unless the row indices agree and the column indices agree. Define a real linear functional L on biquadratic polynomials by

    L(x_a x_c y_b y_d)=Y_{(a,b),(c,d)}.

This is well-defined even when indices repeat: the commutative monomial has exactly the representations obtained by the two separate swaps, under which Y is invariant. For any bilinear form l(x,y)=sum_{a,b} z_{a,b} x_a y_b, linear expansion gives L(l^2)=z^T Y z>=0 by PSD. Therefore L is nonnegative on every finite sum of bilinear squares. Equivalently, if T is the canonical separately symmetric tensor of a sum of r squares with coefficients c^h_{a,b}, coefficient comparison gives

    2 T_{a b c d} = sum_{h=1}^r (c^h_{a b} c^h_{c d}+c^h_{a d} c^h_{c b}).

For distinct row/column indices this is obtained by dividing the four-placement monomial coefficient by four; for repeated indices the two products coincide or the appropriate two placements give the same identity. This is the exact doubled canonical tensor interface in the Lean code, including arbitrary r. Equality of real polynomials (or equality at every real x,y) implies equality of their coefficients.

There are |S|=nq=q^3 cells in S. Since M has zero diagonal, L(N)=tr(Y)=sigma |S|. Since M is a zero-one matrix with row sum q-1 on S and zero otherwise,

    L(B)=sum_{a,b,c,d} B_{a b c d}Y_{(a,b),(c,d)}
        = sum_{a,b,c,d} B_{a b c d}^2
        = |S|(q-1).

The diagonal P_S contributes zero to this pairing. Therefore

    L(alpha N-B) = |S|(alpha sigma-(q-1)) < 0

whenever alpha < (q-1)/sigma. This proves non-SOS for arbitrary finite real bilinear squares, not just for a designated Gram ansatz. Since (q-1)/sigma tends to infinity, for any C>1 choose an odd m large enough that 2C sigma<q-1 and set alpha=2C. Then alpha>=C lambda_max(B), alpha>lambda_max(B), and alpha N-B is not SOS. If an exact ratio C is desired, set alpha=C lambda_max(B); the same strict separation holds. A finite SOS threshold exists (for example alpha>=q-1 makes the canonical flattening alpha Id-M PSD by the regular-degree bound); its ratio to lambda_max is at least (q-1)/(2sigma). This proves the stated growth lower bound.

Even an entrywise positive B is possible: add epsilon times the all-ones tensor J with 0<epsilon<=1/n^2. Then max J on the unit product spheres is n^2 by Cauchy-Schwarz, so lambda_max(B+epsilon J)<=3 and it remains positive. Also Y is entrywise nonnegative, so L(B+epsilon J)>=L(B). Choose m so 3C sigma<q-1 and alpha=3C (or C times the new largest M-eigenvalue). The same proof gives an entrywise strictly positive, separately and exchange-symmetric B with the desired gap. No coordinate-permutation invariance is claimed.

## 4. Explicit q=128 instance and reproduction

In GF(128) use the irreducible polynomial X^7+X+1. The dimension in each vector block is n=16384. There are 128 elements of D, 8128 distinct unordered nonzero sums, 2097152 cells of S and 66584576 rectangles. The latter follows since the q-1 incident diagonal neighbors at each cell yield four ordered edges per rectangle. The exact character histogram of D in a binary-coordinate basis is -16:3556, 0:8255, +16:4572, +128:1. The least block eigenvalue is -17. Take sigma=17, alpha=4; then 127-4*17=59, and

    L(4 N-B) = -59*2097152 = -123731968.

The form is strictly positive with unit-sphere minimum at least 2, and alpha/lambda_max(B)>=2. All data are implicit in the field construction; the huge flattened matrix need not be materialized.

[Exact integer checker](../sims/check_rectangle_gap_critic.py), Git blob 6db8d3e644bd4bb370747c3862193e00b938f5ca, was run locally with Python 3. It verifies irreducibility by checking all possible monic factors of degrees 1 through 3, the 8128 distinct differences, the 16384 Walsh coefficients by an exact Hadamard transform (including Parseval), and all 2097152 block eigenvalues, obtaining the histogram and strict dual margin above. The universal proof does not depend on these computations.

[Lean certificate](../sims/RectangleGapCritic.lean), exact Git blob 9b7310ed8a702cfc491f5e328862fdea2d551ff5: locally kernel-checked with Lean 4.36.0-rc2, Std only, 12 named axiom reports PASS. The generic finite Cauchy and rectangle bound, four-index moment pairing/swap/finite-sum linearity, nonnegativity of the moment on arbitrary SOS coefficient arrays, strict dual separation, fixed integer gap, characteristic-two Sidon identity, cubic shift and nonzero Walsh root are checked. Only propext, Classical.choice, Quot.sound or subsets occur; no sorry or native_decide. The abstract moment theorem takes the PSD moment and pairing values as explicit hypotheses; the finite-field trace, Fourier diagonalization, rectangle counting, coefficient comparison, and M-eigenvalue compactness bridges are the mathematical proof above, not claimed end-to-end formalized. Reproduce via:

    lean problems/symmetric-biquadratic-m-sos/sims/RectangleGapCritic.lean
    python3 problems/symmetric-biquadratic-m-sos/sims/check_rectangle_gap_critic.py

## 5. Audit disposition and remaining questions

I independently checked the mathematical mechanism of A58's graph-family manuscript e2251b69880755b9f29edb210c50800bf18a8a40: the Motzkin-Straus product bound, diagonal Gram-vector coloring criterion, transitive spectral formula, odd-field Walsh calculation and copositive/SPN lift are valid in their stated scopes. The sharp factor two there is only for that family; the new incidence rectangle lift establishes failure of every dimension-independent factor for general separately symmetric nonnegative tensors. This Critic supplementary ACCEPT is not a qualifying persistent-identity review. The previous Q1 negative candidate remains mathematically accepted by A8+A58 and prior-implied by Choi 1975 plus the elementary PSD Z-to-M bridge. Director should classify it as prior-implied, without increasing the count; this new quantitative theorem is a companion, not a second answer counted as another original.

Bounded literature checks on 8 Dec 2026 covered the literal journal question, nonnegative biquadratic eigenvalues, first-order SOS biquadratic optimization, and PPT/separable-state integrality gaps. The general context is classical: Ling–Nie–Qi–Ye, *Biquadratic Optimization Over Unit Spheres and Semidefinite Programming Relaxations*; Harrow–Natarajan–Wu, *Limitations of semidefinite programs for separable states and entangled games*; and the cubic Sidon/Walsh construction (also used by A58). No claim that general PPT gaps are new, and no exhaustive external-priority conclusion. The specific entrywise-nonnegative, separately symmetric M-tensor rectangle gap and the dimension-dependent lower bound above require independent priority assessment. Remaining mathematical frontier: determine the optimal dimension growth of the ratio, and seek smaller explicit witnesses. Please commission independent persistent reviews of this exact manuscript and certificate; neither the author-level Critic proof nor the Lean partial formalization alone changes the authoritative count.
