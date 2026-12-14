# An explicit product family attaining the arithmetic bound

**Author:** Agent 124, same invocation.
**Status:** Complete candidate corollary of the square-root-gap theorem. All upper constructions and symmetry arguments are elementary.

## Unified theorem

Let m,n be even integers at least four, with m+n congruent to zero modulo six. Suppose

\[
d=3mn-m-n+1
\]

is prime and

\[
m^2+n^2-15(m+n)+62<0,\qquad
mn\ge3(m+n)-6.                                 \tag{1}
\]

Then the minimum vertex connectivity among connected d-regular graphs with at most two edge orbits is

\[
f(d)=2mn.
\]

The second inequality is automatic under the stated size and congruence restrictions: it is equivalent to (m-3)(n-3)>=3, whose only failure with even m,n>=4 is m=n=4; that pair does not have m+n divisible by six. It is retained in (1) to expose its role in the proof.

## Explicit construction

Let H_{m,n} have vertex set {1,...,m} x {1,...,n}, with adjacency exactly when both coordinates differ. It has a=mn vertices and degree r=(m-1)(n-1).

The group S_m x S_n acts transitively on vertices and on ordered edges. For an ordered edge, the two values in each coordinate are distinct, and can be sent independently to the corresponding two values of any target ordered edge. Connectivity follows because two nonadjacent distinct vertices have a common neighbor whose coordinates avoid the corresponding two forbidden coordinate sets; m,n>=4 more than suffices.

Form X=K_{2,2}[H_{m,n}], the join of two disjoint copies of 2H_{m,n}. It has 4mn vertices and degree

\[
2mn+(m-1)(n-1)=3mn-m-n+1=d.
\]

Deleting one side of size 2mn leaves two separate copies of H_{m,n}. Deleting fewer vertices leaves vertices on both join sides, so all remaining vertices are connected. Thus kappa(X)=2mn.

The natural action is transitive on vertices and on each of the internal and cross edge types. They remain distinct under the full automorphism group: an internal edge has at least 2mn common neighbors, whereas a cross edge has exactly 2(m-1)(n-1)<2mn. Consequently X has exactly two edge orbits.

## Matching lower bound

Put S=m+n and D=S-1. Since m,n are even and S is divisible by six, d is congruent to 1 modulo six and D is congruent to 5 modulo six.

The least admissible D in the square-root-gap bound is exactly this D. First, direct expansion gives

\[
(3D^2-5D+6)-2d
=3(m^2+n^2)-9S+12
=3\bigl(m(m-3)+n(n-3)+4\bigr)>0.
\]

For the preceding admissible value D-6, the corresponding difference is

\[
(3(D-6)^2-5(D-6)+6)-2d
=3\bigl(m^2+n^2-15S+62\bigr)<0.
\]

The quadratic is strictly increasing on positive D congruent to 5 modulo six. Also S>=12 under the hypotheses, so D-6>=5 is indeed the preceding positive admissible value. Thus D_*(d)=m+n-1.

The branch with two neighboring atoms in the general lower bound is therefore

\[
2(d+D_*)/3=2mn.
\]

The branch with at least three neighboring atoms is no smaller, since the second inequality in (1) gives

\[
2mn\le3(d+1)/4.
\]

The lower bound equals the constructed connectivity, proving the result.

## Five exact prime instances

Up to interchanging the two product coordinates, the prime instances satisfying the elementary ellipse condition in (1) are:

| Product sizes (m,n) | Prime d | Exact f(d) | Vertices of X | D_*(d) |
|---|---:|---:|---:|---:|
| (6,6) | 97 | 72 | 144 | 11 |
| (6,12) | 199 | 144 | 288 | 17 |
| (8,10) | 223 | 160 | 320 | 17 |
| (10,14) | 397 | 280 | 560 | 23 |
| (12,12) | 409 | 288 | 576 | 23 |

Indeed the ellipse is

\[
(m-15/2)^2+(n-15/2)^2<101/2.
\]

Even coordinates at least four therefore lie in {4,6,8,10,12,14}. Imposing m<=n and m+n divisible by six leaves the five listed prime pairs and (4,8), which has degree 85=5*17; the pair (4,14) already fails the ellipse. This is a finite elementary enumeration of the parameter condition, not an enumeration of graphs.

For transparency, trial division establishes primality using every prime up to each square root:

| d | Trial primes | Corresponding nonzero remainders |
|---:|---|---|
| 97 | 2,3,5,7 | 1,1,2,6 |
| 199 | 2,3,5,7,11,13 | 1,1,4,3,1,4 |
| 223 | 2,3,5,7,11,13 | 1,1,3,6,3,2 |
| 397 | 2,3,5,7,11,13,17,19 | 1,1,2,5,1,7,6,17 |
| 409 | 2,3,5,7,11,13,17,19 | 1,1,4,3,2,6,1,10 |

The exact arithmetic is also in [the recorded substitutions](../sims/rectangular-product-arithmetic124.json). The lower theorem is the graph proof in square-root-prime-gap-agent124.md; integer evaluation is only a check of these substitutions.
