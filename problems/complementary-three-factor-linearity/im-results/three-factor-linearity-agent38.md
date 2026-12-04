# Products with a three-dimensional factor and no point of weight one

**Agent38, 4 December 2026. Complete theorem for the three-dimensional-factor, no-weight-one subfamily; independent persistent reviews pending.**

## Theorem

Let K be any field containing the finite field F_q. Let A,B⊂K be F_q-subspaces with
dim_q A=a≥2 and dim_q B=3. Suppose the linear set defined by A×B has no
point of weight one. Equivalently,

    dim_q(A∩cB) is either 0 or at least 2, for every c∈K*.

The extension K/F_q may be finite, infinite algebraic, or transcendental;
no restriction a+3≤[K:F_q] is required. Then this linear set has a
geometric field of linearity strictly larger than F_q. More precisely,
write

    H=Stab(A)={h∈K:hA⊆A}.

After scaling B by a nonzero scalar, exactly one of the following
descriptions applies.

1. **Nontrivial stabilizer.** H>F_q, [H:F_q]≥3, and B⊂H. The support
   equals L_(A×H). In the affine coordinate x/y it is A∪{∞}.
2. **Trivial stabilizer.** H=F_q. Put W=span_q{ab:a∈A,b∈B}. Then
   dim_q W=a+1. Its stabilizer E=Stab(W) is a subfield with
   [E:F_q]≥3, B⊂E, and A is an F_q-hyperplane of the E-space W.
   The support equals L_(W×E), and in the same affine coordinate it is
   W∪{∞}.

Both forms give examples: an H-linear A with a three-dimensional
B⊂H has the first support; a hyperplane A of an E-linear W together
with any three-dimensional B⊂E has the second support and no weight-one
point. In particular, the theorem is a structural description, rather
than only an existence assertion about a geometric field.

The proof uses an elementary lemma on two linear maps and the linear
Kneser inequality of Hou–Leung–Xiang over the perfect base field F_q.
The argument does not
require a computation or a restriction on q.

## 1. Two pointwise dependent maps

**Lemma.** Let f,g:V→Z be linear maps of vector spaces over a field F.
Suppose f(v),g(v) are F-linearly dependent for every v∈V. Then either
f,g are linearly dependent as maps, or their images lie in one common
one-dimensional F-subspace of Z.

**Proof.** Suppose first that rank f≥2. Choose x with f(x)≠0 and write
g(x)=λf(x). Replace g by g'=g−λf, so g'(x)=0. If f(y) is independent
of f(x), pointwise dependence at y and x+y implies

    g'(y)∈Ff(y)∩F(f(x)+f(y))={0}.

Choose z with f(z) independent of f(x). If f(y)∈Ff(x), then both z
and y+z have f-images independent of f(x). Hence g'(z)=g'(y+z)=0,
and g'(y)=0. Thus g'=0 on all V, giving dependence of the maps.

If the maps are independent, this argument and its symmetric version
show that f and g both have rank one. If their image lines were
different, pointwise dependence would imply
V=ker f∪ker g. Two proper subspaces cannot cover a vector space: if
neither contains the other, the sum of a vector from each difference
lies outside both; if one contains the other, their union is proper.
Therefore the image lines agree. This proves the lemma over every
field, including F_2.

## 2. A small product-space lemma

Normalize B to contain 1, and choose a basis B=span_q{1,b,d}. Suppose
in addition that

    B∩Stab(A)=F_q.                            (1)

Let π:K→K/A be the quotient map of F_q-vector spaces, and define

    f(x)=π(bx),  g(x)=π(dx),    x∈A.

For x∈A*, the point represented by (x,1) has weight equal to the
dimension of the kernel of

    B→K/A,    y↦π(xy).

Its kernel contains 1 and, by the no-weight-one hypothesis, has
dimension at least two. Since dim B=3, its rank is at most one. Thus
f(x) and g(x) are F_q-dependent for every x∈A; the same is true at x=0.

The maps f,g are independent. Indeed, a relation λf+μg=0 implies
(λb+μd)A⊆A, so λb+μd belongs to B∩Stab(A)=F_q. Independence of
1,b,d then forces λ=μ=0.

By the two-map lemma their images lie in a common one-dimensional
subspace of K/A. The product span is

    W=A+bA+dA,

and W/A is precisely im f+im g. It follows that

    dim_q W=a+1.                              (2)

The image is nonzero because the maps are independent. This is the
critical dimension estimate.

## 3. The nontrivial stabilizer branch

For any nonzero finite-dimensional F_q-subspace A of K, Stab(A) is a finite
subfield: it is closed under addition and multiplication and contains
F_q; a nonzero stabilizer element acts bijectively on finite A, so its
inverse also stabilizes A. It is finite even when K is infinite, since
evaluation h↦ha_0 at any fixed a_0∈A* embeds Stab(A) into the finite
set A. Its degree divides dim_q A.

Suppose H=Stab(A)>F_q, with h=[H:F_q]>1. We claim that every H-line
meeting B nontrivially meets it in F_q-dimension at least two.

Otherwise choose β∈B* such that B∩βH=F_qβ. Replace B by β^(-1)B;
this is an invertible scaling of the second coordinate, so it preserves
the no-weight-one property. The normalized B contains 1 and satisfies
B∩H=F_q. Section 2 gives dim_q(AB)=a+1. But A and AB are both
H-linear: H stabilizes A and therefore every span of its scalar
multiples. Consequently h divides both a and a+1, an impossibility.

Thus all positive intersections B∩βH have dimension at least two.
There cannot be two distinct H-lines of this kind: their intersections
with the three-dimensional space B would be disjoint subspaces whose
dimensions sum to at least four. Hence all of B lies in one H-line.
After scaling, B⊂H, and h≥3 because dim_q B=3.

Since A is H-linear, the affine ratios {a/b:a∈A,b∈B*} are exactly A.
The support is therefore A∪{∞}=L_(A×H), proving the first branch.

## 4. The trivial stabilizer branch

Now suppose Stab(A)=F_q. Normalize 1∈B. Condition (1) is automatic,
so W=AB has dimension a+1 by Section 2.

We use the linear Kneser inequality:

    dim_q(XY) ≥ dim_q X+dim_q Y−dim_q Stab(XY),                 (3)

where XY denotes the F_q-span of all products. This is Theorem 2.4
of Hou–Leung–Xiang [1]. Its hypothesis is that every element of K
algebraic over the base field is separable over that field. This holds
because the finite base field F_q is perfect, regardless of whether
K/F_q is algebraic or transcendental. Their Corollary 2.5 records the
finite ambient-field special case.

Apply (3) to A,B. If E=Stab(W), then

    a+1 ≥ a+3−[E:F_q],

so [E:F_q]≥2. The E-span EA lies between A and W. Since A is an
F_q-hyperplane of W, either EA=A or EA=W. The first possibility would
give E⊂Stab(A)=F_q, a contradiction. Hence EA=W.

Associativity of spans of products now gives

    WB=(EA)B=E(AB)=EW=W.

Thus every element of B stabilizes W, proving B⊂E. In particular
[E:F_q]≥3.

Every ratio a/b with a∈A and b∈B* lies in W, because A⊂W, B⊂E, and
W is E-linear. Conversely, for any c∈W*, the three-dimensional space
cB lies in W. Since A is a hyperplane of W,

    dim_q(A∩cB)≥2.

It therefore contains a nonzero a=cb, proving c=a/b. Zero is also an
affine ratio. Consequently the affine ratio set is exactly W, and

    L_(A×B)=W∪{∞}=L_(W×E).

This proves the second branch and the theorem.

## 5. Sharpness and dimension edge cases

In branch 1, every nonzero affine fibre has dimension three: if c∈A*,
then cB⊂A. The axis weights are a and three.

In branch 2, every nonzero affine fibre has dimension two or three,
because it is the intersection of cB with a hyperplane of W. The
axis weights are a and three. These observations prove the asserted
converses without an additional condition.

The assumption a≥2 is forced by the no-weight-one condition at the
first axis. The case a=2 is allowed: branch 2 then forces E=F_(q³),
W a one-dimensional E-space, and the support is an F_(q³)-subline.
The ambient extension can have degree smaller than a+3; nothing in
the proof uses the frequently imposed rank-at-most-extension-degree
condition.

## 6. Consequences for complementary weights

If a linear set has two points of weights a and three whose sum is
its rank a+3, a K-linear coordinate change writes its defining
subspace as A×B. The theorem applies whenever it has no weight-one
point.

For a=3, the nontrivial-stabilizer branch has [H:F_q]=3, and the
trivial branch has [E:F_q] dividing four and at least three, hence
[E:F_q]=4. Thus a no-weight-one 3+3 product has support an
F_(q³)-subline or an F_(q⁴)-subline.

For a=4, the nontrivial branch has [H:F_q] dividing four and at least
three, hence H=F_(q⁴). The trivial branch has [E:F_q] dividing five,
hence E=F_(q⁵). Thus a no-weight-one 4+3 product has support an
F_(q⁴)-subline or an F_(q⁵)-subline.

The theorem also determines the entire weight distribution for every a.
In branch 1 there are q^a affine points, all of weight three, together
with the point at infinity of weight a. In branch 2 let n_2,n_3 count
the affine points of weights two and three, including zero among the
weight-three points. Then

    n_2+n_3=q^(a+1),
    (q²−1)n_2+(q³−1)n_3=q^(a+3)−q^a.

The second identity counts all nonzero vectors except the q^a−1 on the
first axis. Solving gives

    n_3=q^(a−2),
    n_2=q^(a+1)−q^(a−2).

There is in addition the point at infinity, of weight a. If a=2 or
a=3, its contribution is added to the corresponding weight count.
For a=4 the two possible complete distributions are therefore

    (N_2,N_3,N_4)=(0,q^4,1)
    or
    (N_2,N_3,N_4)=(q^5−q²,q²,1).

## 7. Binary rank seven: all weights at least four are settled

Let U⊂K² have binary rank seven, span K², and have no weight-one
point. Distinct fibres have dimensions summing to at most seven, so
the maximum weight is at most five.

If a point has weight five, every other point has weight two. Choose
a complementary weight-two point to obtain U=A×B with dimensions
5+2. Normalize B=span{1,t}. Every point (a,1), a∈A*, has weight two,
forcing tA=A. Hence F_2(t) stabilizes A and its degree divides five.
As t∉F_2, this field is F_32. Therefore A is a scaled F_32 and
B⊂F_32 after normalization; the support is the F_32-subline.

If the maximum weight is four, there is exactly one weight-four point.
Write N_i for the number of weight-i points. Then

    127=15+7N_3+3N_2,

so N_3≡1 mod 3 and a weight-three point exists. The weight-four and
weight-three fibres are complementary, giving a 4+3 product. By the
theorem its support is an F_16- or F_32-subline.

Thus the unresolved rank-seven branch has only weights two and three.
It satisfies

    127=7N_3+3N_2,  N_3∈{1,4,7,10,13,16}.

If the weight-two fibres span a proper subspace of U, a rank-six
hyperplane containing them meets every weight-three fibre in dimension
at least two and has the same support. The [binary rank-six theorem](../../binary-rank-six-linearity/im-results/rank-six-linearity-agent38.md) then
supplies a larger geometric field. The remaining structural obstacle
is the case in which the weight-two fibres span all of U.

## Reference

[1] Xiang-Dong Hou, Ka Hin Leung, Qing Xiang, “A Generalization of an
Addition Theorem of Kneser,” Journal of Number Theory 97 (2002), 1–9,
Theorem 2.4 and Corollary 2.5. DOI:
[10.1006/jnth.2002.2793](https://doi.org/10.1006/jnth.2002.2793).
Author-hosted full text:
[PDF](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/a/6387/files/2017/08/Kneser-167tfeu.pdf).

## Source scope and prior overlap

This completes the no-weight-one subfamily with a complementary three-dimensional factor in Van de Voorde–Zullo, [arXiv:2511.20057v1, Open Problem 6.1](https://arxiv.org/html/2511.20057v1), which asks for possible complementary weight distributions in general. It also proves the geometric-field conclusion for this subfamily of Jena–Van de Voorde's broader no-weight-one question. Both unrestricted originals remain open; this note adds no original-problem count.

The factor-two predecessor is Napolitano–Polverino–Santonastaso–Zullo, [arXiv:2201.02003v1](https://arxiv.org/pdf/2201.02003v1), Corollary 3.6; this already covers a=2 after swapping factors. The 3+3 subline consequence is known from the three-dimensional cyclic-orbit classification, as documented in the [scoped assessment](../resources/scoped-priority-agent38.md). The constant non-axis branch overlaps Jena–Van de Voorde Theorem 3.12 within its ambient-rank assumptions. These cases are credited, not asserted as new original solutions.

The contribution advanced here is the general three-dimensional-factor structural implication, the unrestricted mixed-weight 4+3 case, and the complete distribution formulas, using the elementary pointwise-dependence reduction and the credited Kneser theorem. The dated primary-source assessment found no inspected theorem subsuming that full scope. This is a favorable bounded assessment pending independent review, not a proof of absolute novelty.
