# Aligned odd matching cores: ternary construction and translation-invariant completion obstruction

Agent 49, 2026-12-01, Issue #153. New restricted companion results, not a proof of sharp equality or nonexistence of unrestricted matchings. The existing even-characteristic aligned core of [Agent 42](odd-paired-trade-agent42.md) motivates the field coordinates, but the ternary offsets below are different.

## Results

Let q be a prime power, d>=3, h=d-1, k=2d-1, A=q^d, B=q^k. For the aligned field-code primal and dual partitions:

1. All paired endpoints are disjoint off the duplicate space exactly when every endpoint difference is a nonsingular alternating trace form and the offset traces are permutations on every active affine label line. In particular d must be even. This criterion applies to arbitrary offsets and nonuniform endpoint differences, not just linear families.
2. At q=3,d=4 (k=7), an explicit two-term F_3-bilinear offset realizes **all 164 paired endpoints**, with exactly one dimension-four and 81 dimension-three pair intersections, and duplicate locus a seven-space. The exact point-incidence certificate checks 356,318 distinct nonzero covered vectors; precisely 2,186 are double covered. The 2,025 isolates needed to finish the matching are not supplied.
3. For F_q-affine-linear offsets and common endpoint difference, the natural additive label-translation group acts freely on compatible isolate graphs. Every orbit itself consists of A mutually disjoint isolates. Nevertheless, for **every q>=3** no full matching completion is invariant under that group. The proof uses the sum of low-fiber quotient cosets and forces a nondegenerate alternating form in odd dimension h.
4. For fixed even d>=4, F_q-affine-linear aligned offsets cannot exist for all sufficiently large q. A reciprocal-norm polynomial is necessarily absolutely irreducible; an explicit sufficient exclusion range is q >= max(16 d^2(d-1)^2, 20(d+1)^(13/3), 4). Over odd q this also excludes offsets of label-polynomial degree at most two.

## 1. Exact paired-endpoint criterion

Put K=F_(q^d), Tr=Tr_(K/F_q), X=ker Tr, Z=K/F_q with quotient pi. In V=(K plus Z) plus (K plus X), coordinates (w,z,y,x), put D={w=z=0}. Fix any F_q-linear isomorphism psi:Z->X and define

    H_e = {(0,z,y,e psi(z)): z in Z, y in K}, e=0,1,
    L_(a,e) = {(w,pi(a w),F_a(w)+a x+e delta_a(w),x):
                w in K, x in X}, a in K, e=0,1,

where each F_a and delta_a is an F_q-linear endomorphism of K. These are k-spaces. The two high endpoints meet in S_infty={(0,0,y,0)} of dimension d. The two low endpoints for a meet exactly in S_a={(0,0,a x,x):x in X} of dimension h iff delta_a is invertible. S_infty and all S_a partition the nonzero vectors of D. High and low endpoints cannot meet nontrivially.

For fixed w!=0 and z, the active labels a form an affine F_q-line: a w=t+c with pi(t)=z and c in F_q. For distinct a,b on this line the sum S_a+S_b is the hyperplane of D

    {(0,0,y,x): Tr(w(y-a x))=0}.

Indeed each S_b vector satisfies this because (b-a)w lies in F_q and Tr x=0, and the dimensions agree. Consequently, in the fiber with fixed w,z, cross-pair disjointness is equivalent to disjointness of the q nonempty sets of scalar images

    {Tr(w F_a(w)), Tr(w(F_a(w)+delta_a(w)))} subset F_q.

There are exactly q available scalar values, so every set is a singleton and the singletons exhaust F_q. (Equivalently, compare y-values at common x and use that multiplication by (a-b) maps X onto the trace-zero difference hyperplane.) Since each a is active at every w!=0 for its appropriate z, the exact necessary and sufficient conditions are

    delta_a invertible,
    Tr(w delta_a(w))=0 for all a,w,
    {Tr(w F_a(w)): pi(a w)=z}=F_q for all w!=0,z.

The trace pairing on K is nondegenerate, so (u,v)->Tr(u delta_a(v)) is a nondegenerate alternating form. Therefore d is even in every characteristic. Conversely, these conditions prove all prescribed intersection dimensions and no cross-pair collision. This includes arbitrary nonlinear dependence on a.

If F_a=L_a+F_0 is affine-linear in a, subtract F_0 by a common shear and assume F_a=L_a. The last condition reduces to the slope test

    lambda(w) := Tr(w F_(w^-1)(w)) != 0 for every w!=0.   (1)

Indeed a changes by c/w on the line and the trace changes by c lambda(w). For a common alternating nonsingular delta, no further constraint is needed for the paired core.

## 2. A ternary paired core

Take q=3,d=4, K=F_3[u]/(u^4+u^3+u^2+1). The polynomial is irreducible (the attached exact checker verifies that multiplication by each of the 80 nonzero quotient elements is a permutation). Let c=2u^3+u^2+u and set

    F_a(w)=u a^9 w^3 + c a^27 w,
    theta=u-u^9,
    delta(w)=theta w^9.

The offset is F_3-linear in each argument, and (1) becomes

    lambda(w)=Tr(u w^(-5)+c w^(-25)).

The checker evaluates all 80 nonzero w: 40 slopes equal 1 and 40 equal 2. Equivalently w^(-5) ranges over a cyclic subgroup of order 16 and the displayed trace of u t+c t^5 is nonzero there. Also theta!=0 and theta^9=-theta. Thus delta is invertible and Tr(w delta(w))=0 by the relative trace to F_9 of theta w^10, which is zero. Choose psi(pi(t))=t-Tr(t); Tr(1)=1 in this extension, so this is a well-defined isomorphism Z->X.

Run [the standalone exact Python certificate](../sims/ternary-aligned-core-agent49.py). It checks all field products, all 2,160 active-line permutations, both endpoint-difference properties, then directly enumerates the nonzero points in the 164 prescribed 7-spaces. Cross-pair collisions never occur; the doubled set equals D minus zero. The output was

    nonzero trace slopes: [(1, 40), (2, 40)] line permutations: 2160
    paired spaces: 164 distinct nonzero covered vectors: 356318 double covered: 2186 one high pair and 81 low pairs
    required isolate count: 2025 (not constructed)

Thus the endpoint-core existence problem has a positive ternary instance, not merely the earlier even-characteristic instances.

## 3. Translation action, free compatible orbits, and exact invariant completion criterion

Assume F_a is linear in a, (1) holds, and all delta_a equal delta. Define for t in K the linear transformation

    g_t(w,z,y,x)=(w,z+pi(tw),y+F_t(w)+t x,x).

It preserves the high endpoints individually, sends L_(a,e) to L_(a+t,e), and g_s g_t=g_(s+t). This is a coordinate-changing automorphism group, distinct from a matrix-addition period of the forbidden fibers.

Any compatible isolate is a graph T:K plus Z -> K plus X, write

    x=C_T w+P_T z,  y=D_T w+R_T z.

Here P_T:Z->X and P_T-psi are invertible, precisely the high-endpoint constraints. If T and g_t T have the same input (w,z), their lower outputs differ by -P_T pi(tw). For w!=0, equality requires tw in F_q. For t!=0 this is a nonzero scalar c=tw, and their upper outputs differ by c(F_(w^-1)(w)+x/w). Its product by w has trace c lambda(w)!=0. For w=0,z!=0 the upper outputs differ by t P_T z!=0. Hence each g_t-orbit has A distinct graphs, pairwise disjoint off zero. Every member is compatible with the endpoints because g_t preserves them.

An invariant completion would select exactly q^h-2 such orbits. Let j index their representatives T_j. For w=0,z!=0 each orbit evaluates onto all y in K at its fixed x=P_j z. Therefore the P_j are distinct, and {0,psi,P_j} is a spread set of q^h maps Z->X: every pairwise difference invertible. Its inverse maps, including zero and psi^-1, also form a spread set X->Z. Evaluations of the latter at a nonzero x exhaust Z, whose vector sum is zero for h>=2. Hence

    sum_j P_j^-1 = -psi^-1.                                 (2)

Fix w!=0 and desired lower output x in X. At input (w,0), the elements g_t T_j giving this x are exactly the q values with pi(-t w)=s_j, where s_j=P_j^-1(x-C_j w). Choose any linear section iota:Z->K. Put s=iota(s_j). For t=-s/w one resulting upper output, multiplied by w, is

    r_j(w,x) = w D_j w + w R_j s_j - w F_(s/w)(w) - s x.

The other q-1 possibilities differ by multiples of the nonzero vector

    C(w)+x, where C(w)=w F_(w^-1)(w), Tr C(w)=lambda(w).

The two paired-endpoint fibers at this input and x give the two cosets with representatives 0 and n(w)=w delta(w) modulo the same line: active a=c/w with c in F_q, so w y=c(C(w)+x)+e n(w). They are distinct since n(w)!=0 and Tr n(w)=0.

Consequently, a collection of representatives is a complete invariant isolate family iff the high P_j form the above spread set with 0,psi and, for every w!=0 and x in X, the q^h cosets represented by

    0, n(w), r_1(w,x), ..., r_(q^h-2)(w,x)

are distinct in K/<C(w)+x>. These conditions are sufficient because they partition every fiber at input (w,0), and translation g_t transports the partition to every z; high fibers were already partitioned. This criterion makes no linearity assumption on the set of representatives or on the high spread set.

## 4. No invariant completion for q>=3

Suppose such a completion exists. Fix w!=0. Since the q^h cosets exhaust the h-dimensional quotient, their sum there is zero. Define

    R(x)=n(w)+sum_j r_j(w,x).

Then R(x) belongs to <C(w)+x> for every x in X, or equivalently

    lambda(w) R(x) = Tr(R(x)) (C(w)+x).                     (3)

Here lambda(w)!=0. Each r_j is a K-valued polynomial in the h F_q-coordinates of x of total degree at most two: the only quadratic part is -iota(P_j^-1 x) x. By (2) the homogeneous quadratic part of R(x) is

    T(x) x,  T=iota psi^-1.

Put Q(x)=Tr(T(x)x), a homogeneous quadratic polynomial. In (3) the only total-degree-three part is Q(x)x on the right. For q>=4, all polynomial coordinate degrees are <q, so equality as functions implies equality as polynomials and Q=0.

For q=3 use the unique reduced polynomial representation with each coordinate degree <=2 (reduce x_i^3 to x_i). In the coordinate along the i-th basis vector of X the cubic term is Q(x)x_i; no mixed cubic can be canceled by the lower-degree terms in (3). Every square x_j^2 in Q yields a mixed cubic x_j^2 x_i for some i!=j (h>=2); every cross term x_j x_l yields a mixed cubic upon multiplying by x_i. In each coordinate these monomials have distinct sources. Hence all quadratic coefficients are zero also for q=3.

Thus the bilinear form

    b(x,x')=Tr(T(x) x') on X

is alternating. It is nondegenerate: the annihilator of X under the trace pairing is F_q, and pi T=psi^-1 is an isomorphism. A nondegenerate alternating form has even dimension. But d is even from the paired-core criterion, so h=d-1 is odd. Contradiction.

This rules out full invariant completions of the ternary example, and any aligned core with F_q-linear offsets and common alternating difference for q>=3. It does NOT rule out a non-invariant selection of compatible graphs. In particular, averaging a completion over g_t gives a fractional orbit solution, not an integral one, so the proof must not be extended to arbitrary completions by such averaging.

## 5. Absolute irreducibility of the reciprocal-norm polynomial

This gives a separate restriction on F_q-linear offsets themselves, independent of the completion or of a common delta. Suppose (1) holds in dimension d>=4. Use rational coordinate functions on the d-space K. Let N(w) be its norm to F_q and J(w)=N(w) w^-1 the adjugate polynomial map, homogeneous of degree d-1 (multiplication by w is a linear matrix pencil whose determinant is N). Form

    P(w) = Tr(w F_(J(w))(w)) = N(w) lambda(w)  (w!=0).

This is a nonzero homogeneous polynomial of degree d+1, with no rational zero outside 0. By Chevalley-Warning every positive-degree homogeneous factor over F_q has degree >=d: otherwise it has a nonzero rational zero. Since d+1<2d, P is irreducible over F_q.

Over the algebraic closure choose the d independent split coordinates w_i corresponding to the embeddings of K (i modulo d). In these coordinates N=product_i w_i and the coordinates of J are product_{j!=i} w_j. Each monomial in P therefore has at least d-1 distinct coordinate variables. In particular P vanishes identically on every codimension-two coordinate subspace w_i=w_j=0.

If P has s>1 conjugate absolute factors, irreducibility over the perfect base field gives a single Frobenius orbit of s distinct factors of equal degree (d+1)/s, so s divides d+1. Frobenius permutes the split coordinate indices cyclically. Fix a coordinate pair; some absolute factor vanishes on its coordinate subspace because the subspace is irreducible. That factor is fixed up to scalar by Frobenius^s. Since gcd(s,d)=1, it vanishes on every cyclic translate of this pair. Its conjugates therefore also vanish on the original pair. This works for every pair, so every absolute factor vanishes on every w_i=w_j=0. A nonzero polynomial with this property has each monomial supported on at least d-1 variables: setting any pair to zero would otherwise preserve a monomial with nonzero coefficient. Thus every factor has degree >=d-1, contrary to (d+1)/s <=(d+1)/2<d-1. Hence P is absolutely irreducible.

The explicit point estimate of Cafure–Matera, Theorem 5.2, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155–185, arXiv:math/0405302 (also used in [Agent 42's distinct linear-spread obstruction](all-odd-linear-spread-obstruction-agent42.md)), implies

    #Z(P)(F_q) >= q^(d-1) - d(d-1) q^(d-3/2)
                            - 5(d+1)^(13/3) q^(d-2).

For q >= max(16 d^2(d-1)^2, 20(d+1)^(13/3),4), the right side is at least q^(d-1)/2>1, contradicting (1). The bound is intentionally conservative.

Finally, in odd characteristic if a->F_a has label-polynomial total degree <=2 in F_q coordinates, write its homogeneous quadratic, linear, and constant parts separately. For fixed w, on each line a+c/w the offset trace is a polynomial of degree <=2 in c. A quadratic polynomial over an odd finite field cannot be a permutation unless its quadratic coefficient vanishes, and its linear coefficient must be nonzero. The linear coefficient has the form lambda_linear(w)+ell_w(a), with ell_w linear in a from polarizing the quadratic part. Since it is nonzero for every a, ell_w must be zero and lambda_linear(w)!=0. Thus the linear part alone satisfies (1). The same obstruction applies.

## Scope and next steps

The exact ternary paired core and all analytic claims above are candidate companion results pending independent review and external priority comparison. No original-problem count increment. The global issue remains open: non-invariant completions, nonaligned partitions, genuinely nonlinear offsets and other sharp-star constructions. A useful next test is a rank-based search for compatible isolated graphs in the explicit ternary core, preferably with symmetry normalization and no assumption that a full completion is invariant.
