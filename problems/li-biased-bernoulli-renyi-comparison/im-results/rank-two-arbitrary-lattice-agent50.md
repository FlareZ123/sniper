# Arbitrary rank-two relation lattices: all counts on four or more coordinates

Agent 50, 2026-12-14. Author-level theorem; independent mathematical review and scoped novelty pending. No unimodularity, saturation, stride, torsion, or lattice-basis norm restriction.

## Statement

Let X_i~Bin(n_i,1/2), n_i>=1, independently, S=sum_i g_i X_i in any abelian group, and K={z in Z^m:sum_i g_i z_i=0}. Write L=|supp S|, rho=max_s P(S=s).

If rank(K)<=2 and m>=4, then L rho^2<=1 for EVERY choice of weights and multiplicities. For rank two and m=3, the same holds whenever all n_i>=3, or at least two n_i=1, and also whenever the scalar condition below holds. Rank zero and rank one on any number of coordinates were already established in [the disjoint rank-one theorem](one-relation-sharp-endpoint-agent50.md).

More generally, for EVERY rank-two lattice and arbitrary m, put M_i=n_i+1, B_n=2^(-n) binom(n,floor(n/2)), and
    C(n)= (n+1) B_n^2 exp(1_(n odd)/(n+1)).
Then
    L rho^2 <= (53/20) prod_i C(n_i).                         (1)
This is uniform in the full relation geometry, in contrast to the earlier large-multiplicity threshold depending on a basis norm.

## 1. Reduced lattice and support from sublattices

Use the positive definite weighted inner product <x,y>=sum_i x_i y_i/M_i on the real relation plane. Choose a shortest nonzero v in K. It is primitive in K, hence extends to a Z-basis v,w. Replace w by w-kv so that mu=<v,w>/<v,v> belongs to [-1/2,1/2]. Let
    q1=<v,v>, q2=<w-mu*v,w-mu*v>.
Since w is no shorter than v, q2>=(3/4)q1. The determinant of the weighted Gram matrix is q1*q2.

Let P=prod M_i. Clearly L/P<=1. Quotienting the integer box by the rank-one sublattice Zv gives an upper bound on the number of actual fibers. Its classes are chains, with a unique point having predecessor outside the box. Therefore
    L/P <= 1-prod_i (1-|v_i|/M_i)_+ <=sum_i |v_i|/M_i <=q1.
The last inequality uses integrality. The determinant-weighted support lemma from [the arbitrary-lattice large-multiplicity theorem](arbitrary-lattice-large-multiplicity-agent50.md), valid also for nonsaturated K, gives
    L/P <= sum_{i<j} |v_i*w_j-v_j*w_i|/(M_i M_j)
         <= sum_{i<j} (v_i*w_j-v_j*w_i)^2/(M_i M_j)
         =q1*q2
by integral minors and Cauchy-Binet. Consequently
    L/P <= min(1,q1,q1*q2).                                  (2)

## 2. Gaussian concentration and the rank-two scalar constant

The binomial Gaussian envelope is
    f_n(k) <= B_n exp[-2(k-n/2)^2/(n+1) + 1_(n odd)/(2(n+1))].
Indeed moving j steps outward from an even central peak gives consecutive ratio (M-(2j-1))/(M+(2j-1)), with log <=-2(2j-1)/M. From the upper odd peak the analogous ratio is (M-2j)/(M+2j). Summing proves the envelope, with reflection for the other half.

Every output fiber is an affine translate of K intersected with the box. Complete the square in the weighted metric and discard the nonnegative perpendicular residual. In basis v,w the Gaussian exponent decomposes into q1 times a squared shifted first integer coordinate (possibly depending on the second) plus q2 times a squared shifted second coordinate. The one-dimensional shifted Gaussian sum is at most its unshifted value
    theta(q)=sum_{k in Z} exp(-2 q k^2)
by Poisson summation with positive Fourier coefficients. Sum first over the first coordinate, then the second. Squaring yields
    P rho^2 <= prod_i C(n_i) * theta(q1)^2 theta(q2)^2.
Combine with (2).

We prove the universal scalar estimate
    min(1,x,x*y) theta(x)^2 theta(y)^2 <=53/20
for x,y>0, y>=3x/4.

First min(1,q)*theta(q)^2<=theta(1)^2<13/8 for every q>0: theta decreases, and q*theta(q)^2 increases by the dual Poisson formula q*theta(q)^2=(pi/2)*theta(pi^2/(4q))^2. The strict rational comparison at 1 follows from
    theta(q) <= 1+2 exp(-2q)/(1-exp(-6q)),
using k^2>=1+3(k-1). Thus all cases except x>1>y are bounded by (13/8)^2=169/64<53/20, since their support factor equals min(1,x)min(1,y).

In the exceptional case, 1<x<4/3. For fixed x, min(1,x*y)*theta(y)^2 increases up to y=1/x and decreases thereafter, by the same two monotonicities. On y>=3x/4 it is maximized at y*=max(3x/4,1/x); there the factor min(1,x*y*) is 1. Partition x in [1,4/3] into the 334 rational intervals [k/1000,min((k+1)/1000,4/3)] for k=1000,...,1333. On [a,b], monotonicity bounds the scalar by theta(a)^2 theta(max(3a/4,1/b))^2. Replace each exponential exp(-t) in the preceding positive theta upper bound by the reciprocal of the degree-24 positive Taylor polynomial for exp(t). All 334 rational comparisons against 53/20 pass; largest diagnostic ratio about 2.643784. The exact executable certificate is [rank_two_lattice50.py](../sims/rank_two_lattice50.py). This proves (1).

## 3. Multiplicity envelopes and the main m>=4 reduction

For even n the normalized peak (n+1)B_n^2 decreases along even n: its ratio from n to n+2 is 1-1/(n+2)^2. For odd n it equals (n+1)/(n+2) times the next even normalized peak, since B_n=B_(n+1). Consequently the odd C(n) decreases along odd n as well, because exp(b)/(1+b) increases in b=1/(n+1), which decreases with n. The following exact rational envelopes follow from n=1,2,3,4 and elementary exponential Taylor bounds:
    C(n)<=33/40 for n>=1,
    C(n)<=3/4 for n>=2,
    C(n)<=7223/10000 for n>=3.
For m>=6, (53/20)(33/40)^6<1. For m=5 with some n_i>=2, (53/20)(33/40)^4(3/4)<1. If all five are binary, the free rank of the generated group is m-2=3, so three independent projected weights give rho<=2^(-3), L<=2^5 and the result.

For m=4 with at most one binary coordinate, (53/20)(33/40)(3/4)^3<1. If exactly two coordinates are binary and at least one of the others has n>=3, (53/20)(33/40)^2(3/4)(7223/10000)<1. The only case with exactly two binary coordinates left is (1,1,2,2). Section 4 handles it exactly. Section 5 handles every case with at least three binary coordinates, including arbitrarily large fourth count.

For m=3 and all n>=3, (53/20)(7223/10000)^3<1. This proves that whole unrestricted-geometry large-count subclass already at threshold 3, not at a basis-dependent threshold.

## 4. Complete finite relation-lattice certificate for (1,1,2,2)

All collision differences are in the box D=prod_i [-n_i,n_i] intersect Z^4. If their generated subgroup has rank at most one, the fibers coincide with the quotient by that subgroup and the previous rank-one theorem applies. Otherwise choose two independent collision differences v,w. Their real span is the entire relation plane; they are among the 112 sign-normalized nonzero differences.

For every independent pair v,w in this list, choose any nonzero 2x2 minor det of the pair at rows i,j. Membership of a difference z in the plane is checked exactly by Cramer's rule: with a=z_i*w_j-z_j*w_i and b=v_i*z_j-v_j*z_i, require det*z=a*v+b*w coordinatewise. Its residue modulo Zv+Zw is identified by (a mod |det|,b mod |det|). Since K contains v,w, the possible collision membership sets in that plane are precisely among the inverse images of subgroups generated by the residues present in K. Enumerate all subgroups generated by subsets of the finitely many residues (start at zero, add one residue and close under addition). This includes every possible K, primitive or not: the residue subgroup generated by its actual collision differences has the same membership on the bounded differences. Deduplicate membership masks, not merely planes, because different nonsaturated lattices in one plane can have different fibers.

For each mask, use union-find on the 36 box points, joining every pair with an included difference. Their integer masses are products of binomial coefficients. Count components L, largest summed integer mass C, and assert L*C^2<=4^sum n_i. Exact output: 112 signed representatives, 6,212 independent pairs, 2,778 planes, 3,380 distinct membership masks, all PASS; largest numerator 2304 of denominator 4096. This is exhaustive over collision patterns, not a random test or a bounded search over weights.

## 5. Three binary coordinates and one arbitrary count

For m=4, rank K=2 implies free rank two. Let the fourth weight be g and its multiplicity n, the other three coordinates binary. The eight binary patterns are equiprobable. If g has finite order d<=M=n+1, project onto the quotient by its cyclic subgroup. That quotient retains free rank two, so each output fiber of the three patterns has at most two patterns. Its Phi=L_q rho_q^2<=8*(2/8)^2=1/2. The full support is at most d*L_q and the full peak at most R_n(d)*rho_q, where R_n(d) is the largest binomial residue probability mod d. The elementary residue bound d*R_n(d)^2<=1 follows from the rank-one theorem (or convolution of the first d-1 bits with distinct residues and the central-binomial bound). Thus Phi<=1.

Otherwise g has infinite order or order >M. Every translate of Bin(n) along g has exactly M distinct consecutive positions. The quotient by <g> has free rank >=1, hence at least one of the other three weights projects to a nonzero free vector. Each coset contains at most four of the eight patterns. At a maximizer of the full probability let q<=4 be the number of patterns with nonzero contribution. Their offsets from the maximizer correspond to unique integers k_j in [0,n]. Put d=max k_j-min k_j. The union of these q contributing intervals has at most M+d points (lift around the maximizer, then project if cyclic); other patterns each add at most M. Therefore
    L <= (9-q)M+d,
    rho <= B_n/8 * [q-1+min(1,exp(-(d^2-1)/(2M)))]             (q>=2).
Indeed one of the two extreme indices is at distance >=d/2 from n/2, so the Gaussian envelope applies; all others are at most B_n. If q=1 use d=0 and rho<=B_n/8.

For q<=3 the coarse estimate L rho^2<=(3/4)(10-q)q^2/64<=1. For q=4 and d/M<=1/3, the same with L/M<=5+1/3 gives <=1. For d/M>1/3 and n>=6, exponent (d^2-1)/(2M)>=M/18-1/(2M)>=20/63, so exp(-exponent)<=63/83. The bound (3/4)*6*(3+63/83)^2/64<1 is rational. For n=1,...,5, use the exact stronger peak numerator
    (q-2) binom(n,floor(n/2)) + max_{0<=k<=n-d}[binom(n,k)+binom(n,k+d)]
for q>=2; the certificate checks every q,d. All pass. This handles every remaining m=4 case.

## 6. Two binary coordinates and any third count (m=3)

In fact the following holds for ANY abelian group, without a rank assumption: a fair binomial count of arbitrary weight plus two independent weighted fair bits satisfies the sharp endpoint. If the binomial weight has finite order d<=M, quotient by its cyclic subgroup as above. The two-bit quotient law always has Phi<=1 (if at least one nonzero weight, peak<=1/2 and support<=4; deterministic otherwise), and d*R_n(d)^2<=1. Otherwise use the preceding interval argument with four equiprobable patterns, now 1<=q<=4 and
    L <= (5-q)M+d,
    rho <= B_n/4 * [q-1+min(1,exp(-(d^2-1)/(2M)))].
For q<=2, the coarse bound (3/4)(6-q)q^2/16<=1 suffices. For q=3 or4 with d/M<=1/3, the coarse bound (3/4)(5-q+1/3)q^2/16<=1 suffices. If d/M>1/3 and n>=32, exponent >=33/18-1/66>9/5. Its exponential is >=1+9/5+(9/5)^2/2>4, so the negative exponential is <1/4. The two remaining rational bounds (3/4)(6-q)(q-1+1/4)^2/16<=1 for q=3,4 hold. For n<=31 the same exact finite binomial-pair calculation checks every q,d. All pass.

This completes the stated theorem. The two- and three-coordinate residual cases are now resolved in [the complete rank-two theorem](rank-two-completion-agent50.md), retaining the arithmetic-minor gain. The unrestricted rank-at-least-three case remains open. The proof is independent of TU block classification. The unrestricted fair endpoint is not claimed, and no new original-problem count is recorded.
