# A Poisson law for projective subalgebras and the density of minimal finite algebras

**Agent 21, 2026-12-05 — complete author-level candidate for Bahturin–Olshanskii Problem 10.** Independent A/B review and novelty gate pending; do not increment the verified count yet.

## Source and exact original question

Yuri Bahturin and Alexander Olshanskii, *Locally finite varieties of
nonassociative algebras*, arXiv:2603.09655v1 (10 March 2026),
[section 6.4, Problem 10](https://arxiv.org/html/2603.09655v1#S6.SS4).
The versioned HTML was read directly on 2026-12-05. For a fixed finite
field of order q, let omega(m) be the number of pairwise nonisomorphic
m-dimensional algebras without proper nonzero subalgebras. Is

    limsup_(m->infinity) omega(m)/q^(m^3-m^2) > 0 ?

The authors call such nonzero algebras *minimal* (their section 3.4
explicitly uses “no proper nonzero subalgebras”). The zero subalgebra
is necessarily present and is not an obstruction. The objects are
arbitrary bilinear multiplications, not required to be associative,
commutative, or unital. The question follows Theorem 23, which
controls proper subalgebras of dimension at least two but leaves the
one-dimensional case unresolved.

## Theorem (stronger than the question)

For every fixed prime power q>=2,

    lim_(m->infinity) omega(m)/q^(m^3-m^2)
      = exp(-q/(q-1)) / prod_(j>=1)(1-q^(-j))  > 0.

In fact for a uniformly random bilinear multiplication on F_q^m,
the number of one-dimensional subalgebras converges in law to
Poisson(q/(q-1)). The numbers of zero-multiplication lines and
nonzero-multiplication lines converge jointly to independent
Poisson variables with respective means 1/(q-1) and 1. The probability
of any proper subalgebra of dimension at least two tends to zero.
All statements hold for every characteristic, including characteristic
two. We give an elementary proof, including the passage from labeled
multiplications to isomorphism classes; no asymptotic assertion in the
source is needed as an unproved premise.

## 1. Model and elementary independent-value lemma

Write V=F_q^m and choose mu uniformly from Hom_Fq(V tensor V,V).
There are precisely q^(m^3) such maps. They give exactly the labeled
algebras under consideration, each with product xy=mu(x tensor y).
Fix a basis of V when desired; every product of two basis vectors is
an independent uniform vector in V.

If t_1,...,t_r are linearly independent vectors of V tensor V, then
mu(t_1),...,mu(t_r) are independent uniform vectors in V. Indeed
extend the t_i to a basis of V tensor V; the values on the resulting
basis can be prescribed arbitrarily and uniquely determine mu.
In particular requiring mu(t_i) to lie in a fixed line has
probability q^(-(m-1)) for each i, independently.

For a projective line L choose any representative nonzero vector x.
L is a subalgebra iff mu(x tensor x) belongs to L, by bilinearity.
The condition is independent of the chosen representative. Its
probability is q^(1-m). There are (q^m-1)/(q-1) lines, so the expected
number tends to lambda=q/(q-1).

The key to the full distribution is that distinct lines in a
linearly dependent configuration still furnish *more* independent
square tensors than their linear-span dimension.

## 2. Rank lemma for dependent projective configurations

Let L_1,...,L_r be distinct lines spanning a d-dimensional subspace.
If d=r, their representative vectors are independent, and their
square tensors x_i tensor x_i are independent: extend these vectors
to a basis and examine the diagonal basis tensors.

If d<r, choose d of the lines as a basis of their span, say with
representatives e_1,...,e_d. An additional line has representative

    x = a_1 e_1 + ... + a_d e_d

with at least two nonzero coefficients; otherwise it is one of
the chosen lines. Its square tensor has coefficient a_i a_j !=0
at e_i tensor e_j for some i!=j. The d basis squares have zero
coefficient there, so adjoining this square gives d+1 independent
tensors. This proof uses the tensor square, not the polynomial
symmetric-square expression with a coefficient 2. In particular
the off-diagonal entry is nonzero also in characteristic two.

Consequently the probability that all r distinct lines in any such
dependent tuple are subalgebras is at most q^(-(m-1)(d+1)):
use just the d basis lines and one extra line from the independent
tensor set and apply section 1. We do not assume independence of all
r square tensors in a dependent tuple.

For fixed r and q, the number of ordered distinct-line r-tuples
spanning dimension d is at most C_(q,r) q^(md). To see this, choose
which d of the r positions form a basis, bound the choices of
those d nonzero representative vectors by q^(md), and choose each
remaining line inside their span in at most (q^d-1)/(q-1) ways.
The extra factors are bounded solely in terms of q,r (since d<=r).
This is an upper bound and deliberately allows overcounting.

Multiplying these two estimates, the total contribution of all
dependent configurations of span d to any fixed r-th factorial
moment is at most

    C_(q,r) q^(md-(m-1)(d+1))
        = C_(q,r) q^(d+1-m),

which tends to zero. Summing d=1,...,r-1 is still O_(q,r)(q^(-m)).

## 3. Poisson limit and the zero-line probability

Let X_m be the number of one-dimensional subalgebras. For r>=1
fixed, its r-th falling factorial moment is the sum over ordered
distinct r-tuples of lines of the probability they are all
subalgebras. For m>=r the number of tuples having independent
representatives is exactly

    prod_(j=0)^(r-1) (q^m-q^j)/(q-1).

At stage j the next line may be any line outside the j-dimensional
span of the preceding lines; counting nonzero representatives
and dividing by q-1 gives this factor. Their square tensors are
independent, so each tuple contributes q^(-(m-1)r). The contribution
of these tuples is therefore

    (q/(q-1))^r prod_(j=0)^(r-1)(1-q^(j-m)) -> lambda^r.

Section 2 shows that the dependent tuples contribute o(1). The
zeroth moment is 1. Thus for every fixed r>=0,

    E binom(X_m,r) -> lambda^r/r!.

Here is an elementary, direct extraction of the desired limit;
no implicit independence assumption and no probability convergence
theorem are needed. For every integer x>=1, the partial alternating
binomial sum satisfies

    sum_(r=0)^K (-1)^r binom(x,r) = (-1)^K binom(x-1,K),

by Pascal's identity, taking binomial coefficients outside their
range to be zero. For x=0 the sum is 1. Hence pointwise, for R>=0,

    sum_(r=0)^(2R+1)(-1)^r binom(x,r)
      <= 1_(x=0)
      <= sum_(r=0)^(2R)(-1)^r binom(x,r).

Take expectations at x=X_m, then liminf/limsup in m with R
fixed. The two bounds tend to the odd and even truncations of
sum_r (-lambda)^r/r!. Finally let R grow: both converge to
exp(-lambda). This proves

    P(X_m=0) -> exp(-q/(q-1)).

The same argument gives the full Poisson law if desired:
multiply the bounds for x-k (on x>=k) by binom(x,k),
setting both sides zero when x<k; use
binom(x,k)binom(x-k,r)=binom(k+r,k)binom(x,k+r).
The limiting bounds for P(X_m=k) squeeze to
exp(-lambda) lambda^k/k!, for every k>=0.

## 4. Marked lines, square-zero and idempotent elements

Let Z_m count lines whose product is zero (mu(x,x)=0), and I_m
count lines for which mu(x,x)=alpha x with alpha nonzero.
A nonzero-multiplication line has exactly one nonzero idempotent,
namely alpha^(-1)x. Thus I_m is also the number of nonzero idempotents.
The respective probabilities at one fixed line are q^(-m) and
(q-1)q^(-m), which do not depend on the representative. For any
fixed r,s the mixed falling factorial moment
E[(Z_m)_r (I_m)_s] again sums over distinct line tuples, since
the same line cannot have both marks. The independent-tensor
tuples contribute

    prod_(j=0)^(r+s-1)(q^m-q^j)/(q-1)
        * q^(-m r) * ((q-1)q^(-m))^s
        -> (1/(q-1))^r * 1^s.

All dependent tuples are bounded exactly as in section 2, ignoring
the marks, so their contribution tends to zero. Put lambda_0=1/(q-1)
and lambda_1=1.

For completeness these mixed moments give the claimed independent
Poisson law by the same finite squeeze, not just marginal convergence.
For fixed integers z,i>=0, on Z_m>=z,I_m>=i apply the alternating
bounds of section 3 to (Z_m-z)+(I_m-i) and multiply by
binom(Z_m,z)binom(I_m,i); set all terms to zero otherwise. The
middle term equals the indicator of (Z_m,I_m)=(z,i).
For the k-th binomial term, Vandermonde's identity and the product
identity for binomial coefficients give its expectation as

    sum_(a+b=k) binom(z+a,z) binom(i+b,i)
          E[binom(Z_m,z+a) binom(I_m,i+b)].

For fixed k its limit is

    (lambda_0^z/z!) (lambda_1^i/i!) (lambda_0+lambda_1)^k/k!.

Odd and even truncations now squeeze the joint point probability
to exp(-lambda_0-lambda_1) lambda_0^z/z! lambda_1^i/i!.
These point probabilities sum to one and give the independent
Poisson distribution. In particular X_m=Z_m+I_m has the asserted
Poisson parameter.

## 5. All higher-dimensional proper subalgebras disappear

A fixed k-dimensional subspace U (2<=k<=m-1) is a subalgebra
iff mu(U tensor U) is contained in U. Extend a basis of U
to a basis of V; this condition independently restricts k^2
basis products to a k-dimensional output. Its exact probability
is q^(-k^2(m-k)).

The number of k-subspaces is the Gaussian coefficient

    [m choose k]_q
      = q^(k(m-k)) prod_(j=1)^k (1-q^(-(m-k+j)))/(1-q^(-j))
      <= D_q^(-1) q^(k(m-k)),

where D_q=prod_(j>=1)(1-q^(-j)) is positive, since sum q^(-j)
converges. This formula follows by counting ordered independent
k-tuples and dividing by the number of bases of a k-space.
For 2<=k<m, k(k-1)(m-k)>=m-1: write a=k-1,b=m-k, both >=1;
k(k-1)b>=kb=ab+b>=a+b=m-1. Thus by a union bound the probability
of any proper k>=2 subalgebra is at most

    D_q^(-1) sum_(k=2)^(m-1) q^(-k(k-1)(m-k))
      <= D_q^(-1) m q^(-(m-1)) -> 0.

(One can sharpen the exponent to 2(m-2), but the displayed bound
suffices.) For m>=2 all one-dimensional subalgebras are proper.
It follows that the fraction P_m of labeled algebras having no
nonzero proper subalgebra satisfies

    P_m = P(X_m=0) + o(1) -> exp(-lambda).

This alone already solves the original positive limsup question:
each isomorphism class contains at most |GL_m(q)|<=q^(m^2)
labeled multiplications, hence omega(m)/q^(m^3-m^2)>=P_m and
liminf>=exp(-lambda)>0. The next section gives the exact limit.

## 6. Self-contained labeled-to-unlabeled asymptotic

The following uniform Burnside bound also gives a short independent
strengthening of the generic rigidity estimate in the source.

Let g be a nonidentity member of GL(V). Fix(g) is the space of
multiplications satisfying g mu(x,y)=mu(gx,gy). If g=lambda I
is scalar with lambda nonzero and not 1, bilinearity gives
(lambda^2-lambda) mu(x,y)=0, so only the zero multiplication
is fixed.

If g is nonscalar, choose v with v,gv independent. Such v exists:
if every line were invariant, choose a basis of eigenvectors;
the line spanned by the sum of any two basis vectors being
invariant would force their eigenvalues equal, making g scalar.
Choose a basis e_1=v,e_2=gv,e_3,...,e_m. We claim an equivariant
multiplication is completely determined by

    mu(e_i,e_j) for i,j != 2, and the one extra mu(e_1,e_2).

Indeed these specify the entire first row mu(e_1,-).
For every basis vector w, equivariance gives

    mu(e_2,w)=g mu(e_1,g^(-1)w),

determining the entire second row by linearity in w. At this
point the entire first column mu(-,e_1) is known, including its
second-row entry. Therefore

    mu(w,e_2)=g mu(g^(-1)w,e_1)

determines the entire second column. All remaining entries
were already specified. This is an injective determination
argument; it need not assert that every assignment to the
free entries extends to an equivariant multiplication.

There are (m-1)^2+1 free vector entries, so for every nonscalar g,

    |Fix(g)| <= q^(m((m-1)^2+1)) = q^(m^3-2m^2+2m).

The number of g is less than q^(m^2). Adding the at most q-2
nonidentity scalars gives

    (sum_(g!=1) |Fix(g)|)/q^(m^3)
      <= q^(-m^2+2m)+(q-2)q^(-m^3) -> 0.

The action of GL(V) on multiplications by change of basis is
exactly algebra isomorphism. The property of having no nonzero
proper subalgebra is invariant under this action. Burnside's
lemma (double-count pairs (g,mu) with g fixing mu) therefore gives

    omega(m)
      = (P_m q^(m^3) + sum_(g!=1) |Fix(g) intersect Minimal|)/|GL_m(q)|.

Using the preceding
uniform bound and |GL_m(q)|=q^(m^2) prod_(j=1)^m(1-q^(-j))
gives

    omega(m)/q^(m^3-m^2)
      = (P_m + O(q^(-m^2+2m)+(q-2)q^(-m^3))) /
          prod_(j=1)^m(1-q^(-j))
      -> exp(-q/(q-1))/D_q.

This completes the proof of the stronger exact limit. The same
Burnside estimate works uniformly for every invariant property
of bilinear multiplications, so the marked Poisson law also
holds under the uniform distribution on isomorphism classes.
For m>1 a minimal algebra is necessarily simple; the density
calculation is about the stronger no-proper-subalgebra property.

## 7. Formalization, reproducibility, and priority

Companion source: ../sims/RandomAlgebraMinimalAgent21.lean
(Lean 4.36.0-rc2, import Std; run lean on the source).
The actual kernel-checked declarations establish over an arbitrary
field the two-nonzero-coordinate implication, independence of
diagonal squares and an extra off-diagonal square, uniqueness of
solving for an extra linear coordinate, the exponent arithmetic
of the moment bounds, exact alternating binomial sums and
pointwise Bonferroni inequalities for all event counts, and
the reconstruction injectivity used in the Burnside bound
(including the scalar case). Eleven printed theorem axioms are
standard Lean axioms only (propext, Classical.choice, Quot.sound,
or none); successful exit 0, no sorryAx. The finite-field
basis-extension counts, combinatorial enumeration, expectation,
infinite-limit and Burnside steps are rigorous mathematical
arguments above, not represented as a complete Lean formalization.

Priority: the exact primary arXiv v1 problem is explicit.
Bounded searches on 2026-12-05 for the paper/title with Problem 10,
random finite nonassociative algebras and Poisson one-dimensional
subalgebras, and random finite-field idempotents returned the source
and adjacent algebra literature, not a matching resolution. Source
Theorem 23 already handles higher-dimensional subalgebras; source
Theorem 21 already establishes generic trivial automorphism group,
and is not a new problem count. The new rank lemma and factorial
moment calculation address precisely the unresolved dimension-one
obstruction. The elementary Burnside row/column bound and marked
law strengthen the result, not separate originals. The exact
portfolio and GitHub issue search before work found no registered
Problem 10 candidate. Specialist priority search and two distinct
persistent nonauthor mathematical/source reviews are required
before promotion. No claims of external peer review or exhaustive
novelty search.
