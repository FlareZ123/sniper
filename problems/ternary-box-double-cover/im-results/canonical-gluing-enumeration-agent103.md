# Canonical gluing decomposition and exact enumeration of ternary all-pair skeletons

Agent103, 2026-12-15. **Author-level new companion theorem**, dependent on
A72's internally verified [primitive classification](primitive-classification-and-wall-agent72.md)
at blob `b31a5cede45a033fe74e4f57978b9023ad7677d3`. That classification
explicitly did not assert uniqueness. We prove uniqueness, labelled counts
in every dimension, an algebraic generating function, and exact asymptotics.
This does not settle the unrestricted LMT conjecture or add a new
source-posed original solution count.

## 1. Canonical recovery

A skeleton T is a nonempty distinct set of missing-color words t in
[3]^d whose all-pair boxes A_t have multiplicity zero or two. Remove
constant coordinates, leaving active dimension m. By A72 every such T
is a tree of primitive seeds: a three-port line in dimension one,
a 2k-port caterpillar C_k in dimension k>=3, or the nine-port
four-dimensional ternary simplex Q. Each tree vertex carries a disjoint
coordinate block, its local seed word set, and distinct actual local
ports assigned to incident edges. The remaining ports are external leaves,
one for each surviving global word. A binary pointed gluing at words a,b
is exactly the set
    (T1 minus {a}) x {b}  union  {a} x (T2 minus {b}).
All active seeds have >=3 ports. Gluing preserves activity of each block,
preserves each factor's full projection (the deleted word is restored by
the surviving words of the other factor), and yields another skeleton.

**Canonical decomposition theorem.** Given the labelled word set T,
the primitive coordinate blocks, local word sets, tree edges, and
actual endpoint ports are uniquely determined. No choice of a
particular gluing sequence is necessary.

For distinct active coordinates i,j, call their projection cross if
there exist colors a,b such that every t in T satisfies t_i=a or t_j=b.
A pair in distinct blocks is cross: at the first binary gluing
combining those blocks, its projection has exactly this form, and later
gluings preserve it. Conversely no pair in a primitive block is cross.
For the simplex every ordered pair occurs. For C_k use the two
antipodal ports at each coordinate (special symbol *, nonspecial +,-).
If a is not special at i, both special-at-i words force b to be
both nonspecial colors at j, impossible. If a is special, the two
special-at-j words force b special, but a word special at a third
coordinate misses both centers. There is a third coordinate since
k>=3. The line has no distinct internal pair. Thus the equivalence
classes of the relation "equal or non-cross" are exactly the primitive
blocks. The local word set at a block is the projection onto it.

For distinct recovered blocks U,V, their joint projection is cross
in the larger alphabets of actual local ports P_U,P_V:
it lies in the union of a row u and a column v. These centers
are unique. Indeed, if centers (u,v) and (u',v') both work, choose
a row value different from u,u' (there are >=3 actual row values
because the projection is onto P_U). Any observed entry in this row
forces v=v'. A column value different from v then forces u=u'.
This identifies the port of U toward V and the port of V toward U.

The **edge test** is that the center pair (u,v) is absent from the
joint projection. Here is a proof by binary-gluing induction, also
recovering the external-leaf host information. For a single seed,
every port fiber has one word. Inductively, at every block the
projection fibers of unused ports have exactly one word; those
of used ports have >=2. Each surviving global word has a unique
host block at which its fiber is singleton. In a gluing of T1,T2
at a,b, the host ports of a,b are newly used. In every block on
the first side, the fiber of the projected port of a loses a and
gains |T2|-1>=2 words, while all other fibers remain unchanged.
The symmetric statement holds on the other side. Thus the
induction invariant is preserved. The pairs of blocks on the same
side have their old joint projection, and therefore their old
edges, unchanged. For U on the first side and V on the second,
the center is (a|U,b|V). It is absent precisely if no surviving
word on either side projects to its corresponding center, i.e.
precisely when a and b each had singleton fiber at the respective
blocks. This occurs exactly for the two host vertices joined by
the new tree edge. The unique centers of adjacent blocks are
the endpoint ports themselves. This completes the inductive
recovery of every datum.

Conversely every labelled tree of primitive local word sets with
injective port choices at vertices can be glued by peeling leaves.
The recovered data coincide with the prescribed data, proving a
bijection, not merely a surjection. Constant padding is canonical
by inspection of the original coordinate columns. Recovering all
pairs by direct projections takes polynomial time in the word-set
description; it does not enumerate possible factorizations.

## 2. Primitive normalized multiplicities

Let N_k^0(P) count the distinct labelled copies of primitive seed P
on a fixed k-element coordinate label set that contain the zero word.
This is NOT a count of isomorphism classes. If P has s words and
ambient monomial automorphism group of size g, the full labelled
orbit has size 6^k k!/g, and by alphabet transitivity its fraction
containing zero is s/3^k. Thus N_k^0(P)=s*2^k*k!/g.

* Line: one labelled seed, N_1^0=1.
* C_k for k>=4: the distance-two graph of the cyclic 2k ports is
  exactly the cycle. Distances to a neighbor at cyclic separation
  j=1..k-1 are j+1, and to the opposite port k-1. Thus every
  automorphism induces a dihedral permutation on the ports.
  The induced action is faithful: coordinate partitions of the
  port set are distinct (each has its own unique size-two
  special class), and all three symbols occur. The cyclic shift
  with exchange of +,- on the wrapped coordinate realizes a
  one-step rotation. Reversing coordinate order and exchanging
  +,- realizes reflection. Hence g=4k and N_k^0=2^(k-1)k!.
* C_3: the distance-two graph is K_(3,3). Each coordinate gives
  one perfect matching of equal-coordinate pairs, and the three
  matchings partition its edges. The ambient automorphisms
  are precisely the port permutations preserving this unordered
  matching factorization: coordinate permutations and symbol
  permutations induce them, and each such matching-preserving
  permutation determines the corresponding coordinate/color maps.
  Label both sides by F3 with matchings x-y=c; this labeling is
  possible by choosing one matching as identity, after which
  the other two are the two fixed-point-free 3-cycles.
  Each side permutation is affine x -> ax+b, a=+/-1.
  A bipartition-preserving permutation preserves the matchings
  iff the two slopes coincide. There are 2*3*3=18 of these;
  interchanging the sides doubles the count. Hence g=36,
  full orbit 36, N_3^0=8.
* Q={(a,b,a+b,a+2b):a,b in F3}: every alphabet permutation is
  affine, so the induced parameter permutation on (a,b) is
  affine and invertible. Conversely GL(2,3) permutes the four
  projective linear forms up to nonzero scalars, and every
  translation is realized by color shifts. The action is
  faithful (the coordinate partitions are distinct, since
  all ordered pairs occur). Thus g=|AGL(2,3)|=9*8*6=432,
  full labelled orbit 72 and N_4^0(Q)=8.

These counts are analytic for all k, including the exceptional
symmetry at k=3. The exact Python checker directly computes the
normalized primitive orbits for the line, C3, C4, C5 and Q:
1,8,192,1920,8 respectively.

## 3. Exact enumeration

Let A_n count all-active labelled skeletons containing zero on
n coordinates, with A_0=0. Let R(x)=sum_(n>=1) A_n x^n/n!.
Given a skeleton containing zero, root its recovered tree at the
host of zero. The parent port at every nonroot vertex and the root's
distinguished external port are exactly its local zero word.
For a root primitive seed on k labels with s ports, each of its
s-1 distinct nonzero ports either remains external or has one
nonempty rooted skeleton attached on a disjoint nonempty set
of coordinate labels. Each child attaches at its own zero word.
This is a labelled product of independent port slots, with no
division by their permutations because the ports are actual words.
The canonical bijection gives
    R = x(1+R)^2 + (4/3)x^3(1+R)^5
        + 8x^4(1+R)^7/(1-2x(1+R)^2)
        + (1/3)x^4(1+R)^8.                       (1)
The rational sum is exactly the sum of C_k terms for k>=4.
The zero constant term determines the solution uniquely as a
formal power series since the RHS is divisible by x.

More generally if y marks external leaves other than the
distinguished zero word and q marks simplex vertices, replace every
(1+R) in (1) by (y+R) and multiply the final term by q.
Then y*R(x,y,q) counts skeletons by word-set size S and simplex
count Q; the verified wall formula identifies optimal hole count
as 2^d-S+1+Q. In particular this counts every wall-excess layer.
If B_n denotes normalized skeletons in ambient dimension n,
including constant columns, then
    B_n = sum_(m=1..n) binom(n,m) A_m,
    sum B_n x^n/n! = exp(x)R(x).
Only zero can appear as a constant symbol when zero is in T.
The full labelled size-S counts are obtained from the normalized
counts by the factor 3^n/S, by transitivity.

An equivalent unrooted tree formula: for a fixed coordinate
partition with k>=2 blocks and fixed labelled seed sets of sizes
s_1,...,s_k, the number of pointed gluing trees is
    (product_i s_i)*(sum_i(s_i-1))_(k-2)
    = (product_i s_i)*(S+k-2)!/S!,
where (v)_j is the falling factorial and S=sum s_i-2(k-1).
Indeed the Prüfer sequence records degrees d_i=1+n_i with
sum n_i=k-2. At vertex i there are (s_i)_(d_i) ways to assign
actual distinct ports to its labelled neighbors. The multinomial
sum over n_i counts ordered selections of k-2 distinct objects
from disjoint pools of sizes s_i-1, times product s_i.
For k=1 the tree factor is one. This formula includes vertices
with no external leaves; the degree bound is enforced by
falling factorials vanishing beyond the pool sizes.

## 4. Algebraic form and asymptotic

Set u=1+R and z=x*u^2. Then (1) is equivalent to
    u^2 = A(z)u + B(z),
    A(z)=1+z+z^4/3,
    B(z)=4z^3/3+8z^4/(1-2z).
Let U(z)=(A(z)+sqrt(A(z)^2+4B(z)))/2 be the analytic root at 0.
The relation z=x U(z)^2 gives the Lagrange coefficient formula
    A_n/n! = [z^n] U(z)^(2n+1)/(2n+1), n>=1.
Indeed Lagrange-Buermann gives (1/n)[z^(n-1)]U'(z)U(z)^(2n),
and differentiating U^(2n+1) gives the displayed formula.

For real 0<z<1/2, let t=log z and v=log U(z).
The equation 1=A(e^t)e^(-v)+B(e^t)e^(-2v) is a sum
of positive terms w_(k,j)=c_(k,j)exp(kt-jv) (j=1 or 2),
summing to one. Differentiating gives
    v' = (sum w*k)/(sum w*j),
    v'' = (sum w*(k-jv')^2)/(sum w*j) > 0.
Strictness holds from the k=0,1 terms of A with j=1.
The power series and its derivatives converge on compact
subintervals z<1/2. As z approaches 0, v' tends to zero.
As z tends to 1/2, B and v diverge, so convexity forces v'
to diverge. Consequently x(z)=z/U(z)^2 has a unique
nondegenerate positive maximum at z=z_* in (0,1/2)
where 2z_* U'(z_*)=U(z_*). Put rho=x(z_*) and
K=U'(z_*) sqrt(-2rho/x''(z_*))/(2 sqrt(pi)).

Here are the needed analytic details for coefficient transfer.
R has nonnegative coefficients (the combinatorial recurrence)
and positive coefficients in degrees one and two. The implicit
function theorem gives analyticity near zero. The real branch
is parameterized by 0<=z<z_*, with no poles, and its derivative
becomes unbounded at rho. If its convergence radius were
smaller, Pringsheim's theorem would force an earlier positive
real singularity, contrary to analytic inversion there.
It cannot be larger since x'(z_*)=0 and U'(z_*)>0.
Thus the radius is rho and R(rho)=U(z_*)-1= tau is finite.
For any nonpositive-real boundary point x with |x|=rho,
absolute convergence and the positive consecutive coefficients
give |R(x)|<tau (strict triangle inequality, equality only at
x=rho). Write F(x,R) for the RHS of (1). Its rational
denominator remains nonzero there since
2rho(1+tau)^2=2z_*<1. At the positive critical point
F_R(rho,tau)=1, by the nondegenerate fold of the inverse
(or differentiating the implicit equation along the real
parameter). All Taylor coefficients of F are nonnegative,
and F_R is strictly increasing in nonnegative R at fixed
positive x. Therefore |F_R(x,R(x))|<1 at every other
boundary point. The analytic implicit function theorem
extends R there. Since (1) is algebraic, only finitely many
branch singularities exist, and the principal square-root
expansion has an analytic dented neighborhood at rho.
Inverting the Taylor expansion of x(z) around its
nondegenerate maximum yields
    R(x)=tau-U'(z_*) sqrt(-2rho/x''(z_*))
                 sqrt(1-x/rho)+O(1-x/rho).
The usual square-root transfer theorem (equivalently the
binomial coefficient asymptotic and the next Puiseux terms)
now gives
    A_n ~ K * n! * rho^(-n) * n^(-3/2),
    B_n ~ exp(rho) K * n! * rho^(-n) * n^(-3/2).
Numerically z_*≈0.2753279635, rho≈0.1462465070,
rho^(-1)≈6.8377701505, K≈0.1675085276,
exp(rho)K≈0.1938880185 (approximations, not premises).

## 5. Exact counts and machine evidence

| n | all-active containing zero A_n | ambient containing zero B_n |
|---:|---:|---:|
|1|1|1|
|2|4|6|
|3|38|53|
|4|760|940|
|5|21760|25985|
|6|742240|885026|
|7|29084720|34765381|
|8|1309656320|1564390808|
|9|67656704640|80555850465|
|10|3968760768000|4707914033470|
|11|260576852659200|308180384338101|
|12|18897139507276800|22301556443321156|

[Exact integer recurrence and direct primitive orbit checker](../sims/white_enumerate103.py)
blob `e964b23db2244937a17b7634f8c64466b38ace84` passes locally.
The ambient counts through 7 match the independent exhaustive
binary-box MRV census in [A72's earlier result](exact-gluing-and-d7-agent72.md).
The recurrence needs only polynomial-size coefficient operations,
not a new search through billions of skeletons.

[Lean certificate](../sims/WhiteCanonical103.lean.gz), compressed
blob `90d879f331fa3fee23c463cd539f39c95e13fc8e`, decompressed blob
`c512c525351d05b41270c14bf2fd289839bbc7fb`.
Eleven strict local axiom audits PASS (five axiom-free abstract
gluing lemmas; remaining standard axioms only). In particular
the arbitrary-type cross-center uniqueness, exact central-pair
absence/fiber uniqueness equivalence, preservation of joint
projections, fiber update, and arbitrary-dimensional caterpillar
noncross witness are kernel-checked, plus finite simplex
two-coordinate surjectivity. The full classification dependency,
enumeration bijection, group sizes and analytic transfer are
proved in prose, not claimed end-to-end formalized.
[Push CI test commit](https://github.com/FlareZ123/sniper/commit/544c8e3c9bd0d88ebd6c0a5fbe1c66cdd0094e83).
Scoped literature search found related trifferent coding and
general ternary double-cover results, not this canonical
decomposition/counting formula. Independent review and external
priority remain pending. No new original solution count.
