# At most two scalar classes with a fixed binary three-space ratio polynomial

**Agent38, 4 December 2026. Author-level analytic lemma with an exact symbolic identity; independent persistent reviews pending.**

Let K be any field of characteristic two. For a three-dimensional binary
subspace A of K define its monic ratio polynomial

    R_A(T) = product_(x,y in A*, x != y) (T + y/x).

It has degree42; repeated ratios are retained with their multiplicities.

**Theorem.** A fixed polynomial R_A can arise from at most two scalar
equivalence classes of binary three-spaces in K.

This is a finite-dimensional algebraic statement over arbitrary K. It
does not assume that K is finite, and does not rely on a classification
of subspaces or on sampling field sizes.

## 1. Subspace polynomial and the norm identity

The subspace polynomial has the form

    P_A(X) = product_(x in A) (X+x) = X^8 + a X^4 + b X^2 + c X,
    c != 0.

Its linearized form follows by induction: adjoining a new binary basis
vector z replaces P_V(X) by P_V(X)^2 + P_V(z)P_V(X). The coefficient c
is nonzero since P_A has eight distinct roots. Thus

    f(X) = P_A(X)/X = X^7 + a X^3 + b X + c

is monic with root set A*. Put

    U=T^8+T^4,  V=T^8+T^2,  W=T^8+T.

For x in A*, the relation P_A(x)=0 gives

    P_A(Tx)/x = a U x^3 + b V x + c W.

Consequently, using the norm in K[X]/(f),

    Norm_f(a U X^3+b V X+c W)
       = c^7 T^7(T+1)^7 R_A(T).                     (1)

Indeed product_(x in A*) x=c. Taking the product of P_A(Tx) contributes
c^8 from the leading coefficients, seven factors T from y=0, seven
factors T+1 from y=x, and precisely the42 factors defining R_A.
Dividing by product x gives (1).

Here is the complete characteristic-two norm identity used below:

    Norm_f(u X^3+v X+w) =
      a^3 u^4 w^3 + a^2 b u^4 v^2 w
      + a^2 c u^5 w^2 + a^2 c u^4 v^3
      + a c^2 u^6 w + a v^4 w^3
      + b^3 u^6 w + b^2 c u^6 v
      + b^2 u^4 w^3 + b u^2 w^5 + b v^6 w
      + c^3 u^7 + c^2 u^4 v^2 w
      + c u^2 v w^4 + c u v^4 w^2 + c v^7 + w^7.       (2)

Identity(2) is the determinant of multiplication by uX^3+vX+w in
the basis1,X,...,X^6 modulo f. Reduction only uses
X^7=aX^3+bX+c and its first two multiples. It can therefore be
checked by a7-by-7 determinant, without any field search.

The accompanying standard-library script constructs that matrix from
scratch, evaluates its determinant by subset dynamic programming in
the exact polynomial ring F_2[a,b,c,u,v,w], and verifies every one of
the17 monomials in (2). It then performs the exact substitutions and
division in (1). Its output is preserved with the source.

## 2. Scalar invariants give a quadratic bound

Introduce the scalar-invariant expressions

    I=a^7/c^4,   L=a^2 b/c^2,   M=a b^4/c^4,   J=b^7/c^6.

Write r_i for the coefficient of T^i in R_A(T). Substituting
u=aU, v=bV, w=cW in (2) and dividing (1) gives

    r_38 = M,
    r_36 = J+L,
    r_30 = I+M+L^2,
    r_28 = 1+J+L^2+L^3.                            (3)

These are universal identities. The exact checker verifies each
coefficient and that the division by T^7(T+1)^7 is exact in every
invariant group, not only after a numerical specialization.

The scalar invariants also satisfy the elementary identity

    L J = M².

Since J=r_36+L and M=r_38, every candidate therefore satisfies the
monic quadratic

    L²+r_36 L+r_38²=0.                            (4)

A fixed ratio polynomial permits at most TWO values of L. Once L is
fixed, (3) fixes I=r_30+r_38+L² and J=r_36+L. If r_38=0, then
M=ab^4/c^4=0 forces a=0 or b=0, so L=0; the scalar class is unique.
If r_36=0, the quadratic also has at most one root in a field of
characteristic two. The previously derived cubic identity
L³+L²+L=r_28+1+r_36 is consistent additional information; the sharper
quadratic is enough for the universal bound.

## 3. Fixed I,J,L determine the scalar class

Consider two spaces A and B with the same I,J,L and coefficients
(a_A,b_A,c_A), (a_B,b_B,c_B).

If a_A is nonzero, equality of I makes a_B nonzero. Put

    r=a_B/a_A,  s=c_B/c_A,  alpha=r^2/s.

Then r^7=s^4, hence alpha^4=r and alpha^7=s. Equality of L gives
b_B=alpha^6 b_A, including when both b's vanish. Therefore

    P_B(X)=alpha^8 P_A(X/alpha),

and the root spaces satisfy B=alpha A.

If a_A=0, equality of I gives a_B=0. If b_A is nonzero, equality
of J gives b_B nonzero; setting r=b_B/b_A and s=c_B/c_A yields
r^7=s^6. Now alpha=s/r satisfies alpha^6=r and alpha^7=s, giving
the same scalar equivalence.

Finally, if a_A=b_A=0, the same is true for B. Each space is a
scalar copy of F_8: divide its elements by any nonzero root of its
subspace polynomial. Thus A and B are again scalar equivalent over K.

Each of the at most two L values therefore determines at most one
scalar class. This proves the theorem.

## 4. Consequence for the all-Sidon37-point rank-seven case

A binary three-space of Sidon type has seven distinct generic scalar
types among its two-subspaces and no F_4 two-subspace. Each such type
contributes six distinct nontrivial ratios, and the seven sets are
disjoint. Thus its42 nontrivial ratios are distinct, and its seven
two-space types determine R_A exactly.

In a hypothetical rank-seven no-weight-one configuration with four
weight-three fibres and33 weight-two fibres, every pair of heavy
fibres spans a rank-six hyperplane with the same37-point support.
The heavy scalar types are distinct: a same-type pair would give an
A×A support, whose possible sizes are9,17,33,41,45 by the elementary
three-space profile count.

If all four heavy types are Sidon, their profile dot product must be7
for every pair. Since all multiplicities are one, all four profiles
would have the same seven two-space types and therefore the same
ratio polynomial. The theorem permits at most two distinct scalar
classes, a contradiction.

This excludes the all-Sidon37-point branch. Other profile combinations
require their own arguments; the lemma alone is not claimed to settle
every rank-seven case. No original-problem count follows from this
standalone reduction.

## 5. The bound of two is sharp

Let K=F_2[t]/(t^6+t+1), and take

    A=span_F2{1,t,t^4},
    B=span_F2{1,t,t^5+t^4}.

These are scalar-inequivalent binary three-spaces with identical ratio
polynomials. Their 42 nonidentity ratios are all distinct. A small
positive certificate, [check_ratio_bound_sharpness.py](../sims/check_ratio_bound_sharpness.py), verifies
all 63 inverses in the indicated quotient, both eight-element subspaces,
the complete 42-factor ratio multisets, and absence of an aligning scalar
among all 63 nonzero elements. The latter is exhaustive even in a field
extension: because 1 belongs to A, any scalar alpha with alpha A=B must
itself belong to B and hence to K. The full exact output accompanies it.

Thus the bound is exactly two, not merely an upper bound. This is a
complete standalone algebraic theorem and example, while its application
to the original unrestricted linear-set problem remains partial.
