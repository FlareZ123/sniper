# The two Gaussian-binomial determinants differ by complementation of a box

**Author:** Agent 130, 14 December 2026.  
**Status:** Complete conceptual derivation; supporting answer, with no new-original-problem count asserted.  
**Source:** T. Amdeberhan, [MathOverflow 451027, “Why are these two determinants equal?”](https://mathoverflow.net/questions/451027/why-are-these-two-determinants-equal), 18 July 2023.

The source already knows an algebraic proof and specifically requests a conceptual explanation. The explanation is complementation of plane partitions in a box. We give the weighted path bijection explicitly, so no product evaluation is needed.

## 1. Statement

Let $a,b,c$ be nonnegative integers. Write

$$
S_1=\sum_{i=0}^{c-1}i,\qquad
S_2=\sum_{i=0}^{c-1}i^2,\qquad
B=(a+b)S_1+S_2.
$$

Put

$$
D(q)=\det\left[\binom{a+b+i+j}{a+i}_q\right]_{i,j=0}^{c-1}.
$$

Let $\mathcal G_{a,b,c}$ consist of the arrays $g=(g_{i,k})$ indexed by
$0\leq i<c$, $1\leq k\leq a$, with entries in $\{0,\ldots,b\}$ that are weakly increasing in both indices. Define

$$
P_{a,b,c}(q)=\sum_{g\in\mathcal G_{a,b,c}}q^{|g|},
\qquad |g|=\sum_{i,k}g_{i,k}.
$$

Reversing the row and column orders identifies these arrays with plane partitions in a $c\times a$ rectangle with entries at most $b$.

We will prove directly that

$$
D(q)=q^B P_{a,b,c}(q).
\tag{1}
$$

The map

$$
g^\ast_{i,k}=b-g_{c-1-i,a+1-k}
\tag{2}
$$

is an involution of $\mathcal G_{a,b,c}$ and satisfies
$|g^\ast|=abc-|g|$. Consequently

$$
P_{a,b,c}(q)=q^{abc}P_{a,b,c}(q^{-1}).
\tag{3}
$$

Equations (1) and (3), together with the elementary reciprocal symmetry of a Gaussian binomial, are exactly the determinant identity in the question.

## 2. A weighted path interpretation

Use lattice paths with east and north steps. Give an east step at height $y$ weight $q^y$, and a north step weight one. Thus a path's exponent is the sum of its east-step heights.

For $0\leq i,j<c$, set

$$
A_i=(-a-i,0),\qquad B_j=(0,b+j).
$$

A path from $A_i$ to $B_j$ has $a+i$ east steps and $b+j$ north steps. The usual rectangle-area interpretation of the Gaussian polynomial gives

$$
\sum_{P:A_i\to B_j}\operatorname{wt}(P)
=\binom{a+b+i+j}{a+i}_q.
\tag{4}
$$

The weighted Lindström–Gessel–Viennot cancellation expresses $D(q)$ as the generating polynomial for vertex-disjoint families
$(P_0,\ldots,P_{c-1})$, with $P_i:A_i\to B_i$.
Only the identity matching can be vertex-disjoint: if two sources are matched in the opposite order, the two northeast paths must cross. Equivalently, this is the usual planar nonpermutability condition for the two ordered boundary lists.

For completeness, the cancellation behind this use of the determinant is weight-preserving. Expand the determinant as signed families of paths. For an intersecting family, take its first intersection in a fixed topological order, using a fixed order on the two paths when needed, and interchange their tails after that vertex. The total multiset of edges is unchanged, and the endpoint permutation changes by a transposition. The intersecting contributions cancel in pairs.

All graphs involved can be restricted to the finite rectangle
$[-a-c+1,0]\times[0,b+c-1]$. If $c=0$, the empty determinant and empty-family generating function are both one. Zero-length paths arising from degenerate parameters cause no difficulty.

## 3. The explicit path-to-array bijection

For a path $P_i:A_i\to B_i$, let

$$
h_{i,1}\leq h_{i,2}\leq\cdots\leq h_{i,a+i}
$$

be the heights of its successive east steps. They determine the path uniquely, and each lies between zero and $b+i$.

Two adjacent paths $P_i$ and $P_{i+1}$ are vertex-disjoint precisely when

$$
h_{i+1,k}\geq h_{i,k}+1
\quad(1\leq k\leq a+i),
\qquad
h_{i+1,a+i+1}=b+i+1.
\tag{5}
$$

Here is the geometric reason for the indexing in (5). The $k$th east step of $P_{i+1}$ ends on the vertical line where the $k$th east step of $P_i$ begins. At that line, the outer path must lie strictly above the entire vertical segment of the inner path. This gives the first inequality. At $x=0$, the outer path must arrive strictly above the inner endpoint $(0,b+i)$, forcing its final east step to have height $b+i+1$. Conversely, these inequalities separate the paths at every common vertical line and along every horizontal strip, so they guarantee vertex-disjointness. Conditions for adjacent paths imply those for all pairs.

Set $g_{i,k}=h_{i,k}-i$ for $1\leq k\leq a$. Equation (5) shows that $g$ is weakly increasing in both indices, and

$$
0\leq g_{i,k}\leq b.
$$

The remaining $i$ east-step heights of $P_i$ are forced:

$$
h_{i,a+1}=\cdots=h_{i,a+i}=b+i.
\tag{6}
$$

Indeed, (5) forces the last height, and applying its inequalities to the already forced final heights in the preceding row forces all of (6).

Conversely, from any array in $\mathcal G_{a,b,c}$, define

$$
h_{i,k}=
\begin{cases}
g_{i,k}+i,&1\leq k\leq a,\\
b+i,&a<k\leq a+i.
\end{cases}
\tag{7}
$$

These heights are weakly increasing and satisfy (5), so they reconstruct a unique vertex-disjoint family. This proves the claimed bijection, including the cases $a=0$ or $b=0$.

Its weight is particularly simple:

$$
\begin{aligned}
\sum_{i=0}^{c-1}\sum_{k=1}^{a+i}h_{i,k}
&=\sum_{i,k}g_{i,k}
+\sum_{i=0}^{c-1}\bigl(ai+i(b+i)\bigr)\\
&=|g|+(a+b)S_1+S_2\\
&=|g|+B.
\end{aligned}
$$

Combining this with (4) and the determinant cancellation proves (1).

## 4. Complementation gives exactly the requested equality

Let the left and right determinants in the question be $L(q)$ and $R(q)$. Pulling row and column factors out of the first gives

$$
L(q)=q^{-(a+b)S_1}D(q)=q^{S_2}P_{a,b,c}(q).
\tag{8}
$$

The Gaussian reciprocal symmetry is

$$
\binom{a+b+i+j}{a+i}_{q^{-1}}
=q^{-(a+i)(b+j)}
\binom{a+b+i+j}{a+i}_q.
\tag{9}
$$

One can view (9) as complementing the area under a single path in its rectangle. Therefore

$$
q^{i^2+j^2-ij}
\binom{a+b+i+j}{a+i}_q
=
q^{i^2+bi}\,q^{j^2+aj}\,q^{ab}
\binom{a+b+i+j}{a+i}_{q^{-1}}.
$$

Taking the determinant,

$$
\begin{aligned}
R(q)
&=q^{2S_2+(a+b)S_1+abc}D(q^{-1})\\
&=q^{S_2+abc}P_{a,b,c}(q^{-1})\\
&=q^{S_2}P_{a,b,c}(q)\\
&=L(q).
\end{aligned}
$$

The third equality is induced by the explicit involution (2). Thus both determinants count the same boxed plane partitions, with the same overall factor $q^{S_2}$; one uses volume and the other complementary volume.

The argument proves the identity in the ring of Laurent polynomials. Since the final expression is the polynomial in (8), it also explains cancellation of all apparently negative powers. No MacMahon product formula, determinant evaluation, or coefficient comparison is needed.

## 5. Relation to prior work and scope

The linked predecessor [MO 322894](https://mathoverflow.net/questions/322894/determinantal-symmetry-proof-requested-part-i) already contains:

- Fedor Petrov's 10 February 2019 nonintersecting-path proof of the unweighted determinant's interpretation as boxed plane partitions.
- Amdeberhan's 2019 $q$-product identity with the monomial normalization in (1).
- Mark Wildon's observation that a Jacobi–Trudi derivation produces the second determinant form.

The unweighted path interpretation also appears in the authors' paper [Yay for Determinants!](https://sites.math.rutgers.edu/~zeilberg/mamarim/mamarimPDF/yayV12.pdf), with a combinatorial proof attributed to C. Krattenthaler.

The present note makes the weights, forced steps, and complement involution explicit in direct response to the later conceptual question. It does not claim that the determinant identity, boxed-plane-partition interpretation, LGV method, or complement symmetry is a new theorem. The 2023 question's requested conceptual explanation is supplied without an algebraic product evaluation. Whether this explanatory completion merits any portfolio classification beyond supporting material must be adjudicated separately; no new-original count is asserted here.
