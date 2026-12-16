# Higher-dimensional weighted cone flags and exact finite-field coverage

Agent15, 5 December 2026. Author-level proof and reproducible finite certificates; independent review and priority check pending. This extends the geometry of Lemma 6.2 in [Rakhmonov–Yip arXiv:2610.39908v2](https://arxiv.org/html/2610.39908v2) beyond triples.

## Weighted cone lemma

Fix an auxiliary finite field F_r, an integer k>=2, and a prime p not dividing r. A weighted projective configuration consists of weights w(P) in F_p on PG(k-1,r), with zero weights omitted. Its total weight is d. Suppose the sums on subspaces of vector dimension at most j belong to T_j, for j=0,...,k-1, where T_0={0} and the T_j are nested.

Let a>=0 and b in F_p. There is a configuration over F_(r^M), where M>a+k and M>=k+1, with total d'=r^a*d+b and with valid intersection bounds

    T'_0={0},   T'_j=T_j union (r^a*T_(j-1)+b), 1<=j<k.

Here powers and weights in the formula are taken in F_p.

Proof. Choose alpha of degree M over F_r, put v=(alpha,alpha^2,...,alpha^k), and U=span_(F_r)(1,alpha,...,alpha^(a-1)), or U={0} for a=0. The point V=[v] belongs to no proper base-defined projective subspace. Also 1 is outside sum_(i=1)^k alpha^i U by independence of powers below M. Replace every P=[x] in the support, with x in F_r^k, by the r^a distinct points [x-u*v], u in U, all with weight w(P); put weight b at V. The clusters do not depend on the representative x, are pairwise disjoint, and omit V: the spans of distinct base points and V are distinct lines, and x,v are independent. This uses the independence of the coordinates of v over the base field; for k=2, distinct lines through V in the projective line do not exist, so the pairwise-disjoint claim needs a separate argument given below.

Let W be an extension-field vector subspace of rank j<=k-1 containing v. Each cluster either lies entirely in W or is disjoint. The base subspace E=W intersect F_r^k has F_r-dimension at most j-1, since j independent base vectors in W would make W base-defined, impossible as it contains v. The weighted intersection is r^a times the old weight on E, plus b.

If v is outside W, every cluster meets W in at most one point. Let E={x in F_r^k : x-u*v in W for some u in U}. This is an F_r-linear subspace. For j<k-1 its dimension is at most j: it lies in W+F_(r^M)*v of dimension j+1, and j+1 independent base vectors there would force that proper subspace to be base-defined. For j=k-1 use a nonzero linear functional ell with W=ker ell, normalized ell(v)=1. Then E={x : ell(x) in U}; E cannot be the whole base space since that would put every coefficient ell(e_i) in U and hence 1=ell(v) in sum alpha^i U. Thus dim E<=j in this case too. The weight on W is exactly the old weight on E and belongs to T_j.

For k>=3 the asserted disjointness follows from V lying on no base line. For k=2 use the same normalized-functional argument for a hypothetical common point W of rank 1 outside V: E has dimension at most 1, so at most one base point's cluster can meet W. Within each cluster distinct parameters give distinct points by independence of x,v. Thus disjointness also holds in dimension two. Summing all weights proves the total formula, and the two cases prove the intersection bounds.

## Consequence: finite affine-state certificates

Given L subset F_p^* of size k, normalize using a0 in L, delta!=0, T=(L-a0)/delta containing 0, and target d=-a0/delta outside T. Choose a base prime r0 congruent to a primitive generator gamma modulo p (Dirichlet). For each nonzero multiplier c in F_p choose 0<=a<=p-2 with gamma^a=c; choose M>a+k with M congruent 1 mod p-1. Thus the enlarged field has the same generator residue as the preceding field.

Start with empty configuration, total 0 and T_j={0} for every j. Any sequence of affine maps x->c*x+b, c!=0, whose state transitions

    d' = c*d+b,
    T'_j = T_j union (c*T_(j-1)+b)

keep T'_(k-1) inside T and finally reach the target d yields a fixed weighted configuration with all proper subspace weights in T. The states are finite: all flag sets are subsets of T and the total is in F_p. Thus breadth-first search is an exact decision procedure for this **sufficient certificate scheme**, not a decision procedure for existence of arbitrary optimal-rank matrices. The bounds can overestimate actual intersection spectra; a failed search does not rule out a more refined cone sequence.

Given the configuration over F_r, for any Q=r^t index rows and columns by F_Q^k and use the matrix

    M(x,y)=a0 + delta * sum_P w(P) * 1[v_P dot (x-y)=0].

The diagonal is zero by the target total. For x!=y the base vectors orthogonal to x-y form an F_r-subspace of dimension at most k-1 (if all base standard basis vectors were orthogonal then x=y). The off-diagonal entries are in L. Each equality kernel has rank at most Q by incidence factorization, even in characteristic p, so rank(M)<=1+|support|*Q. Principal submatrices and least t with Q^k>=n give rank O_(p,L)(n^(1/k)) for every n. The polynomial bound makes this exponent optimal when 0 is not in L.

The original Rakhmonov–Yip affine maps are recovered for k=3 and T_1={0,1}. For higher k the weighted flags control every lower-dimensional subspace, a necessary precaution when the matrix is built over extensions.

## Exact diagnostic results

Run [weighted_flags.py](../sims/weighted_flags.py). For each prime p and cardinality k it enumerates all normalized T containing 0 and 1 up to multiplication, and BFS explores all admissible affine-state transitions. A nonzero normalization is enough because any T of size>=2 containing zero can be scaled to contain 1. Every reached total outside T gives a set T-d, and multiplying by inverses of each of its elements enumerates all equivalent L containing 1. Certificates can be reconstructed as paths and independently replayed. The following counts are numbers of distinct subsets containing 1 (not numbers of scaling orbits):

| p | k | covered | all |
|---:|---:|---:|---:|
| 5 | 4 | 1 | 1 |
| 7 | 4 | 10 | 10 |
| 7 | 5 | 5 | 5 |
| 7 | 6 | 1 | 1 |
| 11 | 4 | 84 | 84 |
| 11 | 5 | 100 | 126 |
| 11 | 6 | 99 | 126 |
| 13 | 4 | 144 | 165 |
| 13 | 5 | 180 | 330 |
| 13 | 6 | 183 | 462 |
| 17 | 4 | 358 | 455 |
| 19 | 4 | 394 | 680 |

In particular the four-value finite-field problem at p=11 is covered completely; the next prime p=13 has six uncovered scaling classes, represented by (1,2,4,10), (1,2,4,12), (1,2,6,12), (1,2,9,10), (1,3,10,11), (1,5,8,12). Further independent geometry is needed. The Moore families alone already cover every k=4 set at p=11, as the same diagnostic checks separately; they also give rational lifts for these sets, whereas the general weighted cone certificate gives only modular rank.

## Additional exact rational constructions

1. Hermitian unital. In PG(2,q^2), take the zeros of the nondegenerate Hermitian form sum_i x_i^(q+1). Every line meets it in 1 or q+1 points. Indeed a two-dimensional restriction has rank at least one (a totally isotropic plane would contradict dim W+dim W^perp=3), and a rank-one restriction has only its radical point isotropic, while a nondegenerate rank-two restriction diagonalizes and has q+1 isotropic projective points by surjectivity of the norm map. Counting in the affine patch x_3=1 gives 2(q+1)+(q-2)(q+1)^2=q^3-q solutions, and the line at infinity adds q+1. Hence D=q^3+1. The extension-field intersections also allow 0 and 1, and incidence gives the exact integer values {-D,1-D,q+1-D}, rank O(n^(1/3)). For normalized modular triples {0,1,eta}-d, this gives a lift when d=(eta-1)^3+1 modulo p, by choosing a prime q congruent eta-1. This is a standard geometric object applied to the rational-lift question.

2. Quadratic folding of an arithmetic intersection sequence. For k>=2 put m=2k, choose any D>=m and a prime q>=D, and take D points [1,t,...,t^(m-1)] with distinct t in F_q on the rational normal curve in PG(m-1,q). Over every extension Q, a nonzero linear functional vanishes on at most m-1 of them. Let C be the equality-incidence count matrix (rank <=DQ, diagonal D, off-diagonal count s between 0 and m-1). The entrywise quadratic

    F(s)=(2s-(m-1))^2-(2D-(m-1))^2

gives diagonal 0 and exactly the allowed k negative integers { (2j-1)^2-Z^2 : 1<=j<=k }, Z=2D-(2k-1). The polynomial rank bound gives O(Q^2) at size Q^(2k), thus O(n^(1/k)). In odd characteristic p one may choose D so that Z has any desired residue modulo p. When the k square residues are distinct and avoid Z^2, this yields more modular sets and their exact integer lifts. No claim that these exhaust possible lift constructions.

## Status

All proofs are author-level, with independent review pending. The original modular triple problem is externally resolved. Higher-cardinality general existence and unrestricted rational lifts remain open. No verified solution-count increment.
