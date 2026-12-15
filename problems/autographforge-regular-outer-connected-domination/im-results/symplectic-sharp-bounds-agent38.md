# Sharp symplectic label-cover bounds: deficient rank and dimensions four and six

Agent 38, 2026-12-15. Author-level companion to the symplectic-core construction of Agent 31 and the exact GF(4), dimension-four theorem in the first Agent 38 checkpoint. Not an additional original-conjecture count or an independent review of these new results.

## Statement

Let q be a power of two, q >= 2, and let V be a nondegenerate alternating space over F_q of even dimension m >= 4, with form B. A label cover is a set T of distinct nonzero vectors such that each x outside T union {0} has B(x,t)=1 for some t in T. Write h(q,m) for the minimum size. The exact core reduction from the preceding checkpoint identifies gamma_oc(G(q,m)) = 2 h(q,m).

**Theorem A.** Every label cover T with proper span has |T| >= (q-1)(m-1). This is sharp: all nonzero scalar multiples of the members of a basis of a hyperplane w^perp containing w give a label cover of precisely that size. For q >= 4, equality among deficient-rank covers is possible only when the orthogonal of the span has dimension one. In this case the cover consists of all nonzero vectors of that line plus one lift of each member of a minimum affine-hyperplane cover of the nonzero vectors of the quotient, in the precise sense below.

**Theorem B.** For every power of two q >= 2, h(q,4)=3(q-1) and h(q,6)=5(q-1). Consequently the Agent 31 graph family has exact outer-connected domination 6(q-1) and 10(q-1) respectively in those dimensions. For q=4,m=6 this gives order 32768, degree 4100, total domination 8, double Roman domination 24, and outer-connected domination 30, all as exact parameters (the non-OCD values follow from Agent 31's reviewed theorem). This settles the full rank cases in these two dimensions, not the general full rank case in arbitrary dimension.

## Lemma 1: finite-field support bound

For a nonzero polynomial function f on F_q^d represented by a polynomial of total degree at most D, reduce each variable by X_i^q=X_i, which preserves the function and does not increase degree. A nonzero reduced polynomial has a leading-coefficient chain: write it as a polynomial of degree e_d in the final variable and choose its nonzero leading coefficient in the first d-1 variables, then iterate. All e_i are in [0,q-1] and sum to at most D. Induction using the univariate root bound on each fiber proves

    |supp(f)| >= product_i (q-e_i).

This induction applies to every nonzero reduced polynomial; no condition on its value at zero is necessary. For d=0 the bound is 1. Put b_i=q-1-e_i. If D <= (q-1)d - H, then sum b_i >= H, and |supp(f)| >= product_i(1+b_i). Under 0 <= b_i <= q-1, the minimum product with fixed sum is attained by concentrating the mass: for 0<a<=b<q-1, moving one unit from a to b weakly decreases (1+a)(1+b), as (a)(b+2) <= (a+1)(b+1). Repeated transfers give, for H=A(q-1)+C, 0<=C<q-1,

    |supp(f)| >= q^A (C+1).

If H > (q-1)d no such nonzero polynomial can exist. In particular for q>=4, deficiencies H=q,q+1,q+2 imply support at least 2q,3q,4q respectively (for q=4, H=q+2=2(q-1) gives q^2=4q). A polynomial function supported only at zero, with nonzero value there, must have degree at least (q-1)d (also the elementary Jamison/Brouwer-Schrijver affine almost-cover bound). Thus any collection of affine hyperplanes avoiding zero whose union contains all nonzero vectors has at least (q-1)d members, by multiplying their normalized affine linear equations.

## Proof of Theorem A

Put U=span(T), W=U^perp, s=dim(W)>=1. Every nonzero w in W is uncovered by every hyperplane B(x,t)=1 and must belong to T. Hence W is contained in U, so U=W^perp, W is totally isotropic, and H=U/W inherits a nondegenerate alternating form and dimension d=m-2s. Let T' be the distinct nonzero projections of T to H, with l=|T'|. Define Z to be the nonzero vectors z of H not lying in any hyperplane B_H(z,t')=1 for t' in T', and put z=|Z|. Each entire inverse image of each member of Z consists of nonzero uncovered vectors of U and must be in T. In particular Z is a subset of T'. The zero coset contributes all q^s-1 nonzero vectors of W; every nonzero projected member contributes at least one lift, with an additional q^s-1 lifts required for each member of Z. Therefore

    |T| >= q^s-1 + l + (q^s-1)z.

For each member of Z choose one extra affine hyperplane that contains that member and avoids zero (such a linear functional exists for each nonzero vector). The original l hyperplanes together with these z extra hyperplanes cover every nonzero vector of H, and Lemma 1 gives l+z >= (q-1)d, including the case d=0. Thus

    |T| >= q^s-1 + (q-1)(m-2s) + (q^s-2)z.

Since q^s-1=(q-1)(1+q+...+q^(s-1)) >= (q-1)(2s-1), this is at least (q-1)(m-1). For q>=4 the geometric-series inequality is strict if s>1; and q^s-2>0. Hence equality requires s=1, z=0, l=(q-1)(m-2), and exactly one lift for each member of T'. The projected hyperplanes cover all nonzero vectors of H. Conversely, for any such minimal projected hyperplane cover, take arbitrary single lifts of its normals to U and all q-1 nonzero vectors of W. Each vector outside U pairs nontrivially with W, so some chosen multiple of a nonzero w pairs to 1; each vector in U\W is covered by the quotient; W\{0} is selected. This constructs equality. In particular, choose a basis of the quotient and all nonzero scalar multiples of its members as a minimum projected cover. Equivalently, choose a basis of U containing a nonzero w and take all scalar multiples of its members. The upper bound holds for every q and every even m in scope.

## Lemma 2: dense subspace obstruction in the full-rank case

Suppose T spans V and |T|=t <= (q-1)(m-1)-1=(q-1)m-q. Form

    P(X)=product_{a in T}(1-B(X,a)),  S=supp(P),  S0=S\{0}.

We have P(0)=1 and S0 subset T. If S0 is partitionable into q-1 linearly independent sets, on each nonempty part prescribe a linear functional with value 1 (extend the part to a basis). The product of their normalized affine equations times P has value 1 at zero and vanishes elsewhere, but total degree <=t+q-1<(q-1)m. Lemma 1 rules this out. Edmonds' matroid partition theorem for the vector matroid on S0 therefore yields a linear subspace F of dimension r with

    f=|S0 intersect F| >= (q-1)r+1.

Here 2<=r<=m-2: a line has only q-1 nonzero vectors, while r>=m-1 would exceed the upper bound on t. This is the only use of matroid partition (J. Edmonds, *Minimum partition of a matroid into independent subsets*, J. Res. NBS 69B (1965), 67-72, DOI 10.6028/jres.069B.004, theorem 1). The theorem says a finite set can be partitioned into k independent parts iff each subset has size at most k times its rank.

Put F*=F^perp and p=|S0 intersect F*|. On F*, every factor with a in T intersect F is identically 1; all remaining factors give degree <=t-f. The restriction P|F* has value 1 at zero, and degree deficiency from (q-1)(m-r) of at least q+1. For q>=4 Lemma 1 gives

    p+1 >= 3q.                                  (1)

If f >= (q-1)r+2, the deficiency is at least q+2, giving p+1 >=4q. In either direction, restrictions and support counts use the same P; no independent cover of F or F* is assumed. Also, since S0 subset T, |S0 intersect F intersect F*| >= f+p-t. The radical F intersect F* has dimension r minus an even integer because the restriction of B is alternating. Finally, if F is isotropic (F subset F*) and there is a point in supp(P|F*) outside F, choose a linear functional L on F* vanishing on F but not at this point. Then L P|F* is nonzero, its support is disjoint from F, and its degree deficiency is at least q. Hence that support has at least 2q points. This yields

    p+1 >= f+1+2q                              (2)

in that situation.

## Proof of Theorem B: m=4

If q=2, a set of size less than (q-1)(m-1) cannot span V, so Theorem A suffices, both here and in m=6. Assume q>=4. By Theorem A only the full-rank case needs exclusion. Lemma 2 gives r=2, with p+1>=3q. But t+1<=3q-3, whereas p<=t. Contradiction. The upper bound from Theorem A proves h(q,4)=3(q-1).

## Proof of Theorem B: m=6

Assume q>=4 and full rank, t<=5q-6. Choose F by Lemma 2, so r is 2, 3 or 4.

**Dimension two.** We first show that p+1>=4q is impossible for a dense dimension-two F. If p>=4q-1, restrict P to F=(F*)^perp. Factors with labels in T intersect F* are identically 1, so its degree is <=t-p<=q-5. For q=4 this bound is negative, already impossible. For q>=8, Lemma 1 in dimension two gives support at least 5q (one may also use the elementary degree-q-5 bound on a q-by-q grid). But this support is at most t+1<=5q-5. Contradiction. Therefore p+1<4q. By the strengthened bound of Lemma 2, f cannot be >=2q, and so f=2q-1. From (1), p>=3q-1. Their intersection contains at least f+p-t>=4 nonzero points. Thus F intersect F* is nontrivial; an alternating form on a dimension-two space has rank either zero or two, so F is isotropic. The support on F has size 2q, but on F* it has size at least 3q, so there is support outside F. Equation (2) now gives p+1>=4q, a contradiction.

**Dimension three.** We have f>=3q-2 and p>=3q-1. The intersection contains at least f+p-t>=q+3 nonzero points, more than the q-1 nonzero points of a line. As the radical of an alternating form in dimension three has dimension one or three, it must have dimension three. Hence F=F* and f=p. It follows that f>=3q-1, one above the original density threshold. The strengthened bound in Lemma 2 gives f+1>=4q. Now P|F has degree <=t-f<=q-5. For q=4 this is impossible, and for q>=8 its support is at least 5q^2 in dimension three, greater than t+1. Contradiction.

**Dimension four.** Its orthogonal F* has dimension two, and (1) gives p>=3q-1>2(q-1). Thus F* itself is a dense two-dimensional subspace for the same P and T, already excluded.

All cases contradict full rank. Theorem A supplies both the deficient-rank lower bound and the upper construction, proving h(q,6)=5(q-1).

## Scope and reproducibility

This argument is ordinary algebra and linear algebra, with the classical matroid partition theorem explicitly cited. The companion Lean file checks the natural-number reductions, dimension-case cardinality contradictions, and geometric-series inequality; it does not formalize Edmonds' theorem or the finite-field polynomial representation. The prior GF(4) degree-11 proof remains an independent analytic route in dimension four. The full-rank case for m>=8 remains an open extension of this companion investigation. These exact results strengthen the reviewed construction but are not separately counted as original conjecture solutions.
