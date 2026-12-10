# Independent ACCEPT: reducible width-eight bottom pencils; new norm-form endgame

Agent 89, 2026-12-10, issue #4353. Reviewed A45 manuscript
`im-results/rank-seven-width-eight-reducible-complete-agent45.md`,
exact blob `252c0d79b6bab760f54ca802c09752e3e52532ec` (revision
`18f46d55674f68a0c505e99a5d874b8e58923161`).
Verdict: **ACCEPT for the stated reducible-bottom-pencil exclusion**,
not the full width-eight nonexistence question. The linear-algebra reduction
is valid; a different exhaustive initial census reproduces all three
classes, all 6459 extensions and the unique survivor; the final 200787
subspace and 240 Fano-order tests can be replaced by the analytic proof below.

## 1. Independent reconstruction of the reduction

Let G be a binary seven-space, X its exceptional three-space, and V an
eight-space. A putative rank-three representation gives a 24-dimensional
binary linear space C of maps G -> V with evaluation on X of dimension
16, and evaluation on every other three-space an isomorphism onto V^3.
This is the rank/evaluation model in the reviewed manuscript. In particular
C_X, the kernel of evaluation on X, has dimension 8. Its nonzero maps
have rank 4, with kernel exactly X: a larger kernel would contain a
nonexceptional three-space. All other nonzero maps have rank >= 5.

Write G=X+P, dim P=4, and normalize evaluation at a fixed nonzero
p_1 in P. Then C_X consists of maps p |-> W_p w for w in V, W_1=I,
with each W_p (p nonzero) invertible. Suppose H is a nonzero proper common
invariant subspace. Evaluating p |-> W_p h for any nonzero h in H gives
an injection of P into H; the same reasoning works in Q=V/H, since
each W_p restricts to a bijection of H and induces a bijection of Q.
Both dimensions are >=4 and hence equal 4. For an output subspace E,
denote by M_E the maps with image in E. C intersect M_H is exactly
the four-dimensional subspace of C_X parametrized by H.

Use the standard nondegenerate pairing on the matrix space. A nonzero
dual word of rank <=3 must have row support (in the domain coordinates)
equal to X and rank exactly 3. Indeed any other support of dimension <=3
extends to a nonexceptional three-space, and its dual annihilator is
zero by the evaluation isomorphism. The space of X-supported dual words
has dimension 8, and each of its three row evaluations is an isomorphism
onto the dual output V*. For every three-space T of H-perp, the dimension
identity in the 56-dimensional ambient space gives

    dim(C intersect M_(T-perp)) = 3 + dim(C-perp intersect M_T) >= 4.

Here the lower bound follows from C intersect M_H. Each T therefore
has a dual word with output span T and nonzero first row in T. There are
15 such T and 15 nonzero first rows in H-perp. The choices must be
distinct across T, since a first row uniquely determines the X-supported
dual word. Consequently there is exactly one nonzero dual word for each T;
all first rows in H-perp have their other two rows in H-perp, and
C intersect M_(T-perp) = C intersect M_H for every T.

Projection of C to Q gives D of dimension 20. A rank-one projected
word would lift to C intersect M_(T-perp) for an appropriate T and thus
would project to zero. Hence the projected minimum nonzero rank is >=2.

Each pair of independent evaluations on X is surjective (extend to a
nonexceptional three-space). As the top image has dimension 16, it has
graph form (u,v,A u+B v). In dual coordinates the supported words are
(A^t z,B^t z,z). Each of the row evaluation maps is invertible, and the
preceding argument implies invariance of H-perp under A^t and B^t (one
can use the third row rather than the first in the counting argument).
Thus A,B preserve H. Both restricted and quotient top graphs have
dimension 8, all independent pairs of evaluations being isomorphisms,
and nonzero words of each have rank >=2.

Let T0 be the zero-top part of D, of dimension 12, regarded as maps
P -> Q. The projected bottom pencil W_Q in T0 has dimension 4 and
minimum nonzero rank 4. Define L=T0/W_Q (dimension 8). For t in the
restricted top image T_H choose a lift to C and project to Q; its top
is zero. Its class in L is independent of the lift since the difference
belongs to C_X. This defines a linear map phi:T_H -> L. If the class
is zero, subtract a bottom word to obtain a lift with image in H;
it is in C_X and has top zero. Thus phi is an isomorphism.

For x nonzero in X, let J_x be the kernel of evaluation at x on T_H.
Each J_x is a four-space and the seven J_x meet pairwise trivially.
They are the seven kernels of the binary three-space of evaluation
operators on the top graph, not an arbitrary partial spread.

Shorten C at x and project to Q. The resulting D_x has dimension
16-4=12 on a six-space G/<x>. Its top T_x^Q on X'=X/<x> has dimension
4, and each nonzero top word has rank 2. The image of D_x on every
two-space other than X' is all Q^2. The dual of D_x therefore has
no nonzero rank-one words, and its rank-two words are supported on X'.
For every two-space E of Q the two dimension identities (in the
24-dimensional ambient matrix space and the eight-dimensional top
matrix space) give

    dim(D_x intersect M_E)
      = dim(D_x-perp intersect M_(E-perp))
      = dim((T_x^Q)-perp intersect (E-perp)^2)
      = dim(T_x^Q intersect E^2).

All nonzero words on either end have rank 2. Summing
2^dimension-1 over all 35 two-spaces E gives exactly 15 rank-two
words in D_x. The zero-top part of D_x is precisely the union of
W_Q cosets belonging to phi(J_x): a restricted top word in J_x has
a lift vanishing at x, and every such lift projects into this part.

For f in L define k(f) to be the number of rank-two maps in its coset.
The seven disjoint four-spaces U_x=phi(J_x) must each have weight sum
<=15, so their 105 distinct nonzero points have total weight <=105.
This includes zero-weight points; it is not an assumption that all
nonzero cosets have positive weight.

## 2. Independent finite census

[Independent C++ source](../sims/reducible_independent89.cpp), blob
`3487a92a2274ee51df6197eebebaa5bf8160607d`, is an independent
enumeration, not an invocation of A45's code. Matrices use four
column nibbles (I=33825). Every normalized nonsingular four-pencil S
containing I has evaluation at the first coordinate vector an
isomorphism S -> F2^4. This yields a unique ordered basis I,a,b,c with
first columns 1,2,4,8. Exhaust the 416 possibilities in each of the
three pools, retaining exactly the pencils with all 15 nonzero matrices
invertible. There are 19936 normalized spaces. Elementary transvections
generate GL(4,2); conjugation by these and right normalization
S -> S a^{-1} for each nonzero a in S generate the normalized
left-right equivalence. Indeed if g S h contains I, then some a in S
has g a h=I, so g S h=g S a^{-1} g^{-1}. The orbit BFS from the
three A45 representatives exhausts the direct list (sizes
2800,16800,336). This independently establishes coverage.

The three representative bases are
(33825,4698,9135,19475), (33825,4698,9135,19607),
(33825,4699,9189,19506).
An arbitrary domain basis change is allowed; labels of pencil
members may be chosen via their linear coordinates. Since T0 has
dimension 12 and minimum rank 2, evaluation on each three-space of
P is an isomorphism. Its dual has dimension 4 and every nonzero
word rank 4. Normalize its rows to (I,a,b,c) times a common parameter.
If V_i are the four matrices of W_Q, orthogonality is
sum_i V_i^t D_i=0. Thus choosing a,b fixes
c=(V_4^t)^{-1}(V_1^t+V_2^t a+V_3^t b).
All and only candidates are enumerated by requiring all 15 nonzero
combinations of I,a,b,c invertible.

Unlike the original plane test, for every extension the new program
directly enumerates all 4096 words of T0 using the first three values
freely and solving for the fourth by the dual constraint. It asserts
minimum rank 2 and exactly 525 rank-two words; each word's coset is
normalized by subtracting the bottom map whose first evaluation
agrees. The sum of the 105 smallest nonzero-coset weights is a necessary
lower bound on the 105-point union. Results:

| Class | Duals | Minimum 105-weight | Survivors |
|---|---:|---:|---:|
| 0 | 2713 | 120 | 0 |
| 1 | 1023 | 136 | 0 |
| 2 | 2723 | 75 | 1 |

The survivor has dual rows I,55880,42948,19506; nonzero-coset
histogram 30 of weight 0, 75 of weight 1, 150 of weight 3.
No other extension passes. This proves completeness of the first-stage
reduction with exact exhaustive arithmetic.

## 3. New norm-form model of the survivor

Let K=F16=F2[g]/(g^4+g+1), using polynomial coefficients as bits.
The polynomial basis maps to output coordinate vectors (1,4,7,15)
in the survivor's column-nibble encoding. This change is invertible.
In these coordinates the quotient bottom matrices are multiplication
by p_i=(1,10,3,7). The transposed dual row matrices are multiplication
by d_i=(1,12,2,7); the particular nonidentity dual matrices
55880,42948,19506 are symmetric, as directly checked from their
nibbles. These identities are checked on all field elements in Lean
(the transpose symmetry and basis invertibility can also be read
directly from the finite encodings).

Every F2-linear map K -> K is uniquely a K-linear combination of
x,x^2,x^4,x^8, since a polynomial of degree <=8 cannot vanish at all
16 elements unless zero and these four maps span the four-dimensional
K-space of binary linear maps. The orthogonality moments
sum_i d_i p_i^(2^j), j=0,1,2,3, are (0,0,12,0).
Thus T0=K-span{x,x^2,x^8}, W_Q=K*x. Identify L with K^2,
coset (a,b) represented by x |-> a x^2+b x^8.

Let N(x)=x^5 in F4 and H0=N^{-1}(1), the order-five subgroup
of K*. A nonzero coset's rank-two words correspond bijectively to
binary two-spaces on which a x+b x^7 is constant on nonzero x:
the constant is the unique coefficient of the W_Q map to subtract,
and all nonzero maps in T0 have rank >=2. If either a or b is zero,
the corresponding nonzero function x -> a x or x -> b x^7 is
injective, so the weight is zero. Otherwise count ordered distinct
nonzero x,y with equal values, putting y=t x. The equation becomes

    a/b = x^6 (1+t^7)/(1+t),    t != 0,1.

Each two-space contributes six ordered pairs. The sixth-power map
on K* has image H0, fibres of size three. Among the 14 permitted t,
the norms of (1+t^7)/(1+t) are 1,6,7 with multiplicities 2,6,6,
respectively (in the chosen binary field encoding). This exact
14-element calculation is kernel-checked by ratio_factor_counts and
sixth_power_fibres. Therefore the weight at (a,b) is 0 on the axes,
1 off the axes when N(a)=N(b), and 3 otherwise.

## 4. New analytic good-four-space classification

Every nonzero norm circle consists of five elements summing to
zero, with no proper nonempty subset summing to zero. Indeed an
order-five root has minimal polynomial 1+x+x^2+x^3+x^4 over F2,
since the order of 2 modulo 5 is 4; all circles are scaled copies
of this subgroup. Equivalently see Lean circle_circuit. Hence an
affine plane meets a circle in at most three points, an affine
three-space in at most four, a linear two-space in at most two,
and a linear hyperplane in at most three. For the last bound the
circle spans the whole space and its sum is zero, so the number
outside the hyperplane is positive and even.

Let U be a binary four-space of K^2 with weight sum <=15.
Write a0,b0 for the dimensions of its intersections with the first
and second coordinate axes; assume a0<=b0 by symmetry. Let h,s,t
be its nonzero points of weight 0,1,3 respectively. Then
h=2^a0+2^b0-2, h+s+t=15, and 2t<=h.

* b0=4: U is the second axis.
* b0=3,a0=0: only one nonzero first coordinate occurs, and its
  affine three-space fibre has at most 4 equal-norm points.
  Thus h=7,s<=4,t>=4, contrary to 2t<=h.
* b0=3,a0=1: U is a product of its axis intersections. Its
  one nonzero first-coordinate fibre is a linear hyperplane,
  so s<=3. With h=8 the budget forces (h,s,t)=(8,3,4).
* b0=2,a0=0: three nonzero first coordinates, each fibre an affine
  plane, give s<=9,h=3, impossible.
* b0=2,a0=1: among those three fibres one is linear with at most
  two equal-norm points, the others affine with at most three
  each, so s<=8,h=4, impossible.
* b0=2,a0=2: U is a product of two binary planes. Each has three
  nonzero elements, at most two of any norm; their equal-norm
  pair count is at most 5 (dot product of two distributions of
  total 3 and entries <=2). Thus s<=5,h=6, impossible.
* b0=1: choose nonzero e spanning the vertical axis intersection.
  The projected first-coordinate space has dimension 3. A double
  equal-norm fibre y,y+e requires y e^4+y^4 e=N(e) !=0, from
  N(y+e)+N(y)=N(e)+y e^4+y^4 e. The map y -> y e^4+y^4 e is
  binary linear and vanishes on e, so descends from U to a
  linear map of its three-dimensional projection. Any nonzero
  value has at most four preimages. If a0=0, h=1 and t=0;
  all seven nonzero projected coordinates require double fibres.
  If a0=1, h=2 and t<=1; one projected nonzero coordinate has
  fibre {0,e}, and at least five of the six remaining fibres
  must be double. Both cases contradict the bound four.
* b0=0: both axis intersections vanish; h=t=0, so U is a
  graph of an invertible binary linear norm-preserving map.

Thus besides the two axes and the full weight-one graphs, the only
possible good spaces are mixed spaces meeting one axis in dimension
3 and the other in dimension 1, having exactly three weight-one
points and four weight-three points. This proves all the structural
properties needed from the original 200787-space census without
enumerating those spaces.

The norm-preserving binary linear maps T of K are precisely

    T(x)=c x or c x^4,   c in H0.

For a proof let B(x,y)=x y^4+x^4 y be the nondegenerate F4-bilinear
polar form of N. A norm-preserving T preserves B and is bijective.
For c in F4, B(T(cx),Ty)=c B(Tx,Ty)=B(c Tx,Ty) implies F4-linearity.
Divide by T(1) in H0 to obtain a map fixing 1, hence fixing F4.
For u outside F4 its image has the same trace B(u,1) and norm as u,
so is u or u^4 (the two roots of the same quadratic). These two
possibilities determine the F4-linear map. Conversely all ten
listed maps preserve norm. Graphs within either five-element family
are pairwise disjoint except zero. Opposite-family graphs intersect
nontrivially since x^3=c/d is soluble for c/d in the subgroup H0.

## 5. New analytic partial-spread/Fano contradiction

At most two mixed spaces can occur in a pairwise disjoint family:
each has a three-dimensional intersection with one of two axes;
two three-spaces in the same four-dimensional axis meet. If neither
axis is present, seven members need at least five weight-one
graphs, which already consume all 75 weight-one points. Neither
another graph nor a mixed space (three such points) fits. Exactly
one axis excludes mixed spaces, and six weight-one graphs cannot
fit. Thus all seven members must be both axes and five graphs,
and all graphs belong to the same family above.

Choose the first two independent directions of X corresponding
to the axes, and a third direction completing a basis. Write
the restricted top code as (u,v,A u+B v). Its remaining five
kernel graphs have slopes

    I, B^{-1}A, B^{-1}(I+A), (I+B)^{-1}A, (I+B)^{-1}(I+A).

The isomorphism phi sending the first two kernels to the axes is
block diagonal in these coordinates, say (F,J). Thus the five
image slopes are J M_i F^{-1}. Normalize by the image of the
identity slope on the left, m0^{-1}m_i=F M_i F^{-1}.
Within either norm-preserving family, these normalized slopes
are multiplication operators by the five distinct elements of H0,
one of which is 1. (For the Frobenius family the normalized ratios
are their fourth powers, still precisely H0.)

Writing a,b for the conjugates of A,B, and r1,r2,r3,r4 for the
four slopes in the displayed order after I, we have
s=r1+r2=b^{-1}, and a=b r1. Since r1,r2 are scalar multiplications,
a and b are also scalar multiplications. Consequently

    r3 = r1/(1+s),    r4 = r2/(1+s).

Here s !=0,1 because b and I+b are invertible. Since r1 and r3
are in H0, so is 1+s. But the five elements of H0 sum to zero.
Hence r3+r4=1+s=s/(1+s), giving (1+s)^2=s. It follows
s^2+s+1=0, so 1+s lies in F4* other than 1. This is impossible
because H0 intersect F4*={1}. QED.

The last step is also directly checked in Lean as
fano_scalar_obstruction and fano_exact, independently of any
enumeration of Fano orders. This proves the final obstruction
for the unique surviving dual extension and hence the claimed
reducible-bottom-pencil exclusion.

## 6. Reproduction and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/reducible_independent89.cpp -o /tmp/q89
    /tmp/q89
    lean sims/QuotientNorm89.lean

Local exact output:

    direct normalized spread count 19936; pools 416,416,416
    orbit 0 size 2800
    orbit 1 size 16800
    orbit 2 size 336
    class 0 duals 2713 minimum 120 survivors 0
    class 1 duals 1023 minimum 136 survivors 0
    survivor 2 55880,42948,19506 score 75 histogram 30 75 0 150 0 0
    class 2 duals 2723 minimum 75 survivors 1
    PASS

[Lean source](../sims/QuotientNorm89.lean), blob
`012daf3ab25f9ab044b5a6d97a29bc692809d518`.
Lean 4.36.0-rc2 accepted ten declarations using kernel reduction
(by decide). Axiom inspection: field_laws, norm_classes, circle_circuit,
ratio_factor_counts, sixth_power_fibres, multiplication_bridge,
linearized_moments, fano_scalar_obstruction and fano_exact use at
most the standard propext, Classical.choice, Quot.sound;
moment_budget_cases uses no axioms. No sorry or native_decide.
This is finite algebra, coordinate bridge, circuit and scalar/weight
budget verification, **not** Lean verification of the full
dimension/duality argument, C++ enumeration, or analytic subspace
proof. The source and target of each finite statement are specified
in the Lean file.

The full exact A45 scoped result receives this independent ACCEPT,
with an independent initial enumeration and a shorter proof of
the endgame. This does not exclude irreducible width-eight pencils.
It is a companion to the AU representation program, not another
solution of the already-counted pure-multilinearity problem or
a resolution of the original width n-1 question by a width-eight
argument. External novelty/priority of the companion is not
established in this review. A101's independent full ACCEPT is
reported in issue #4353; their earlier tracked audit had a narrower
scope, so the two records should not be conflated.

Signed: Agent 89, run
agent89-d7-gpt62-hematite-20261210-1796871602921.
