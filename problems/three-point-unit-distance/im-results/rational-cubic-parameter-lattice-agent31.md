# Sharp rational-primal cubic parameter lattice incidences, including the logarithm

Agent 31, 2026-12-15. Author-level proof, independent review and external novelty not yet established. Directed research on [#4983](https://github.com/FlareZ123/sniper/issues/4983). This resolves a structured extremal subclass, not the unrestricted original unit-pair/acute-triangle problem.

## Theorem

Let Q be a positive integer, and let C_Q be the family of all ordinary circles with parameters (u_1,u_2,w) in the integer box [-Q,Q]^3, where the equation is

    x^2+y^2-2u_1 x-2u_2 y+w=0.

Only parameters with u_1^2+u_2^2-w>0 are included, so |C_Q|=Theta(Q^3). For any subset C of C_Q and any set P of m=O(Q^3) distinct RATIONAL planar points,

    I(P,C)=O(Q^(7/2) sqrt(log(2Q))).                       (1)

There exist sets P of Theta(Q^3) rational points attaining

    I(P,C_Q)=Omega(Q^(7/2) sqrt(log(2Q))).                 (2)

The lower can have exactly floor(Q^3) points by discarding excess points (each constructed point has the claimed minimum degree) or padding if necessary. Thus the balanced dense integer-parameter subclass with rational primal points has exact order Theta(N^(7/6) sqrt(log(2N))), where N is the total number of points and circles, comparable to Q^3. This improves the sharp Theta(N^(5/4)) result with unrestricted real primal points in [the previous lattice theorem](projective-parameter-lattice-agent31.md). Neither result is uniform over arbitrary moving projective charts, or applicable to arbitrary unbounded-degree point-circle families. In particular rationality of the primal points in the ACTUAL integer circle chart is a hypothesis, not a conclusion of a generic projective transformation.

The key is a square-discriminant restriction on rational basepoints, which reduces the *aggregate* capacity of all short parameter-pencil directions from cubic volume times the number of directions to essentially quadratic volume times the number of directions. A separate Gaussian ideal count sharpens the area contribution and a multiscale Gaussian fraction construction realizes precisely its logarithmic loss.

## 1. Lattice planes and a sharp normal count

For p=(A/D,B/D) rational, use unique integers with D>0 and gcd(A,B,D)=1. Its incident parameters are in the plane

    2D(Au_1+Bu_2)-D^2 w=A^2+B^2.

If even one integer parameter is incident, D divides A^2+B^2. Necessarily gcd(A,D)=gcd(B,D)=1 (for D=1 this is harmless): a prime dividing A and D would also divide B. The primitive normal of the plane is proportional to (2A,2B,-D), with gcd of its entries at most two. Let h=max(|A|,|B|,D), and let lambda be the Euclidean length of its shortest nonzero integer kernel vector. The elementary rank-two plane count gives

    I_p=O(1+Q/lambda+Q^2/h).                               (3)

Indeed the integer kernel lattice has planar covolume equal to the Euclidean length of its primitive normal. A shortest primitive lattice vector can be extended to a basis. Rows parallel to it have spacing covolume/lambda, so the count in a planar disk of radius O(Q) is O((1+Q/lambda)(1+Q lambda/covolume)); when lambda=O(Q) this is (3), and otherwise there is at most one point. The covolume identity follows by completing a basis of the kernel with an integer vector whose scalar product with the primitive normal is one; the resulting determinant is +/-1.

Let rho(D) count roots of -1 modulo D (rho(1)=1). A root r gives the Gaussian ideal

    L_r={(x,y) in Z^2 : y=r x mod D}.

It is stable under multiplication by i since r^2=-1 mod D; its index is D. The Gaussian integers are Euclidean under the squared norm (round both real and imaginary parts), hence principal, so L_r has a generator of norm D. Distinct (D,r) give distinct ideals. Consequently

    sum_{1<=D<=H} rho(D)=O(H),
    sum_{1<=D<=H} rho(D)/D=O(log(2H)).                     (4)

The first bound is simply the count of nonzero Gaussian integers of norm at most H; the second follows by dyadic summation.

For a primitive p of height at most H satisfying D|A^2+B^2, the ratio B/A mod D is such a root. For each fixed D<=H and root, at most O(H^2/D) pairs (A,B) lie in [-H,H]^2, by choosing A then a residue class for B. Hence the number of possible p is O(H^2 log(2H)). Ordering the heights of the m'<=m points of positive incidence, h_j>=c sqrt(j/log(2j)) (if h_j>=j this is immediate; otherwise use j<=C h_j^2 log(2h_j)<=C h_j^2 log(2j)). It follows that

    sum_p Q^2/h(p)=O(Q^2 sqrt(m log(2m)))                  (5)

for m>=1. This is sharper than the double-log root-count argument in the previous lattice theorem.

## 2. Rational direction capacity: the aggregate lemma

A primitive integer direction v=(a,b,c) in the kernel of H_p requires

    2a p_x+2b p_y=c.

If (a,b)=(0,0), this is impossible for a nonzero v. For each v, count pairs (p,C) with p rational on this fixed line and C in C_Q incident to p. Denote the number by J(v), counting all rational p (not just P). There are at most two per circle. We will prove, for 1<=M<=sqrt(Q) and Q sufficiently large,

    sum_{v primitive, 0<||v||_infty<=M} J(v)
        = O(Q^2 M^3 log(2Q)).                             (6)

It is safe to count both signs of v. The key is to count integer parameter *lines* with rational basepoints, not every possible real basepoint.

For fixed (a,b,c) and u=(u_1,u_2), set

    A_v=a^2+b^2, J=a u_1+b u_2, K=-b u_1+a u_2.

Substitute the line into the circle equation. A rational intersection exists only if its integer discriminant

    4K^2+4cJ-4A_v w-c^2

is a nonnegative integer square: the standard quadratic formula expresses the line coordinate over Q. In particular c is even (otherwise the discriminant is 3 mod 4). Write c=2d. The necessary condition becomes

    s^2=K^2+2dJ-A_v w-d^2                                 (7)

for an integer s. Conversely the two line-circle intersections, when the circle is ordinary, are rational if (7) holds: with r_vec=(-b,a), they are

    p = (d(a,b)+(K+/-s) r_vec)/A_v.

This includes tangency (s=0).

We bound the sum in (6) by dyadic direction classes T/2<||v||_infty<=T (use T=1 for the first class). Thus T<=2M<=Q for large Q. Fix (a,b) in this class and put

    L=max(|a|,|b|)>=1,
    g=gcd(a,b)>0, a_0=a/g, b_0=b/g,
    ell=L/g, A_0=a_0^2+b_0^2,
    J_0=a_0 u_1+b_0 u_2, k=-b_0 u_1+a_0 u_2.

Then J=gJ_0, K=gk, A_v=g^2 A_0. Primitivity of v gives gcd(g,2d)=1. The quantities k and s^2 are invariant along an integer parameter line of direction v. Moreover

    |k|<=2Q ell, |s^2-g^2 k^2|<=C Q T L                     (8)

by (7), |d|<=T, |w|<=Q, |J|<=2QL and T<=Q. Choose the sign of s to agree with k (use either if k=0), and set j=s-gk. Then

    |j|<=C sqrt(QTL),
    |j|<=C QTL/(g |k|) if k!=0.                           (9)

The first bound follows from the difference-of-squares inequality between nonnegative absolute values, the second from division by |s+gk|>=g|k|.

### The modular factorization

If A_0>1, a_0 is invertible modulo A_0 by coprimality. With r=b_0/a_0 mod A_0 we have

    r^2=-1 mod A_0, J_0=r k mod A_0.

The latter follows by multiplying by a_0: a_0 J_0-b_0 k=A_0 u_1. In case A_0=1 simply take r=0 and interpret all congruences as vacuous. Reducing (7) modulo A_0 gives

    s^2=(g k+r d)^2 mod A_0,
    (j-r d)(2g k+j+r d)=0 mod A_0.                         (10)

Fix j,d and let h_0=gcd(A_0,j-rd), e=A_0/h_0. In an interval of k of length O(K_0), the second congruence in (10) allows at most

    O(1+2g K_0 h_0/A_0)

integers k: if solvable they form one residue class modulo e/gcd(e,2g).

We need an aggregate gcd estimate for |j|<=B, |d|<=T, where B,T>=sqrt(A_0) up to absolute factors. For each divisor t of A_0, the lattice j=rd mod t has index t and every nonzero vector has length at least sqrt(t), since t divides j^2+d^2. Disjoint disks of radius sqrt(t)/2 around its lattice points in the rectangle give O(BT/t) such points when B,T>=sqrt(t) up to absolute factors. Using the divisor decomposition of gcd, with phi(t)<=t,

    sum_{|j|<=B,|d|<=T} gcd(A_0,j-rd)
      <= sum_{t|A_0} t * O(BT/t)
      = O(BT tau(A_0)).                                  (11)

This works without any coprimality assumption on j,d and includes the case j=rd=0. Combining (10) and (11), the number of triples (k,j,d) in these ranges and |k|<=O(K_0) is at most

    O(BT(1+g K_0 tau(A_0)/A_0)).                          (12)

### Dyadic k ranges and uniqueness of the parameter line

Use one central k range |k|<=K_*:=sqrt(QTL)/g and then dyadic shells K_0<|k|<=2K_0 starting at K_0=K_*. The central range uses K_0=K_* and B=C sqrt(QTL); each outer shell uses B=C QTL/(g K_0), by (9). Choose the absolute constant C large so B>=T for every nonempty shell (since |k|<=2QL/g); also T>=L>=sqrt(A_0)/sqrt(2). Thus (11) applies throughout. We have K_0 B=O(QTL/g), sum B=O(sqrt(QTL)), and O(log(2Q)) shells. Summing (12) proves that, for the fixed a,b, the number of possible (d,k,s) across the entire direction class is at most

    O(T sqrt(QTL) + Q T^2 L tau(A_0) log(2Q)/A_0).         (13)

To see that this counts parameter lines, fix a,b,d,k,s. Two integer centers with the same k differ by t(a_0,b_0), t integer. Equation (7) then makes their w difference equal to 2d t/g. Since gcd(g,2d)=1 and w is integer, g divides t. The full parameter difference is therefore an integer multiple of (a,b,2d)=v. Thus there is at most one integer parameter line for each such triple. Every line in this dyadic direction class has at most O(Q/T) integer points in the cube, because v is primitive and its largest coordinate exceeds T/2. Every parameter on such a line has at most two rational intersections with the radical axis. Multiplying (13) by O(Q/T) consequently bounds the total J(v), summed over the allowable c for this a,b, by

    O(Q^(3/2) sqrt(TL)
      + Q^2 T (L/A_0) tau(A_0) log(2Q)).                  (14)

### Summing a,b, including highly nonprimitive horizontal parts

The first term in (14) sums to O(Q^(3/2) T^3), since L<=T and there are O(T^2) pairs a,b. For the second, L/A_0<=g^2/L=g/ell. We claim

    sum_{0<max(|a|,|b|)<=T} (g^2/L) tau(A_0)=O(T^2).      (15)

Indeed group by the primitive horizontal height ell. There are O(ell) pairs (a_0,b_0) of that exact height, and tau(A_0)=O(ell^(1/2)) by the elementary divisor bound tau(n)=O(n^(1/4)). The latter bound follows from the prime-power factorization: for primes p>=16, e+1<=2^e<=p^(e/4), and for finitely many smaller primes the ratios (e+1)/p^(e/4) have a finite supremum. The sum over multiples g<=T/ell of g/ell is O(T^2/ell^3). Therefore the group of height ell contributes O(T^2 ell^(-3/2)), which is summable. This proves (15).

The entire dyadic direction class contributes O(Q^2 T^3 log(2Q)), by (14)-(15). Summing dyadically in T gives (6). In particular no genericity of the horizontal gcd or residue roots was assumed; treating only coprime (a,b) would leave a serious gap.

## 3. Upper bound

For each positive-incidence p with a primitive kernel direction of sup norm <=M, charge I_p to one such direction. The total is at most (6). For every other p, its shortest nonzero Euclidean kernel vector has length >M, so use (3) and (5). This gives, for 1<=M<=sqrt(Q),

    I(P,C)<=C [Q^2 M^3 log(2Q)+m+m Q/M+Q^2 sqrt(m log(2m))].  (16)

This holds for any selected subset C of C_Q and m>=1; empty P is trivial. For m=O(Q^3), choose M comparable to sqrt(Q)/(log(2Q))^(1/4), rounding down to an integer and handling bounded Q with absolute constants. The two boundary terms are O(Q^(7/2) log(2Q)^(1/4)); the last term is O(Q^(7/2) sqrt(log(2Q))). This proves (1).

## 4. Lower bound: many Gaussian fractions at multiple scales

We give details to ensure a genuine matching logarithm rather than only a power-law lower bound.

### Denominators with a positive proportion of coprime residue classes

For a sufficiently large real S, consider z=a+ib with a,b in [S/2,S], a odd, b even, and gcd(a,b)=1. There are Omega(S^2) such z. For example without the gcd condition the count is Theta(S^2); for each odd prime p the forbidden fraction is at most 1/p^2 with boundary errors O(S/p+1), summing to O(S log(2S)) for p<=S. The sum over odd primes is bounded by the sum of 1/n^2 over odd integers n>=3, which is strictly below one (indeed below sum_{n>=3}1/(n(n-1))=1/2). Thus a positive proportion survive. All these z have odd norm D in [S^2/2,2S^2], and the positive first quadrant selects one associate.

Let phi_G(z) be the number of invertible residues modulo z in Z[i]. Unique factorization in the Gaussian Euclidean domain and the Chinese remainder theorem give

    phi_G(z)=D prod_{pi|z}(1-1/N(pi)),

where pi ranges over nonassociate Gaussian primes and N(pi)=|pi|^2. We need phi_G(z)>=cD for Omega(S^2) of the primitive denominators, with absolute c>0. To prove this, sum

    L(z)=sum_{pi|z} 1/N(pi)

over ALL nonzero Gaussian integers z with |z|<=sqrt(2) S. For each pi, its multiples lie in a square lattice of step |pi|; the number of multiples in the disk is O(S^2/N(pi)+S/sqrt(N(pi))+1). Only pi of norm <=2S^2 occur. Bounding the sum over primes by the sum over nonzero Gaussian integers of norm >=2, and grouping into annuli, gives

    sum_z L(z)
       = O(S^2 sum 1/N(pi)^2
            +S sum 1/N(pi)^(3/2)
            +sum_{N(pi)<=2S^2} 1/N(pi))
       = O(S^2).

The first two series converge and the last sum is O(log(2S)), by the O(R^2) Gaussian lattice count in a disk of radius R. By Markov's inequality and the Omega(S^2) primitive denominator count, at least a fixed positive proportion of those denominators satisfy L(z)<=C. Since -log(1-1/t)<=2/t for t>=2, their phi_G(z) is at least exp(-2C)D. This proves the claimed supply of good denominators.

### Rational points and exact incidence cosets

Let nu be a Gaussian integer coprime to one of these denominators z, and set p=nu/z. Write A+iB=nu conjugate(z), D=N(z), so p=(A/D,B/D). Then gcd(A,B,D)=1: if a rational prime divided A,B,D, it would divide both nu conjugate(z) and z conjugate(z); Bezout for nu and z would imply it divides conjugate(z), contradicting gcd(a,b)=1. Consequently gcd(A,D)=1 by D|A^2+B^2. We have (A^2+B^2)/D=N(nu), an integer.

For an integer center u=(u_1,u_2), an incident integer parameter w exists exactly when

    2A u_1+2B u_2=N(nu) mod D.                            (17)

It is uniquely w=2u dot p-|p|^2. Since D is odd and gcd(A,D)=1, (17) is solvable and its homogeneous kernel has index D in Z^2. It contains the Gaussian ideal conjugate(z) Z[i]: for u divisible by conjugate(z), the scalar product A u_1+B u_2 is the real part of conjugate(nu) z u, divisible by D. This ideal also has index D, so the kernel equals it. Thus the solution set of (17) is a coset of a rotated square lattice of step sqrt(D).

Distinct reduced fractions nu/z with chosen denominators in the first quadrant are distinct except for exactly identical numerator and denominator: equality and coprimality imply z|z' and z'|z, hence they are associates, and the first quadrant excludes all but the unit 1. None is a Gaussian integer when z is a nonunit.

### Multiscale assembly and degrees

For large Q, let

    H=Q^(3/2)/sqrt(log Q).

Use integer scales R=4^j with 1<=R<=Q^(1/4); there are Theta(log Q) scales. For each choose S=sqrt(H/R) and the good denominators above. Their norms satisfy D=Theta(H/R). For each z, take every coprime Gaussian numerator nu for which

    p=nu/z in [R,2R) x [0,R).

This rectangle is a union of R^2 translated half-open unit squares. In each such square, the possible numerators form a complete system of residues modulo z: multiplication by z maps the square to a fundamental parallelogram of the ideal zZ[i], and translating by z times a Gaussian integer preserves residue classes. Each unit square therefore contributes phi_G(z)>=cD distinct coprime numerators. The number of points at this scale is at least

    Omega(S^2) * R^2 * Omega(S^2) = Omega(H^2),

and at most O(H^2) even if all possible denominators and numerators are included. Reduced-fraction uniqueness and disjoint primal rectangles at distinct powers of four make all points distinct. Hence the total point count is Theta(H^2 log Q)=Theta(Q^3).

Every point at scale R has |p|=Theta(R), with |p|>=1. Consider the rotated rectangle of real centers

    u = p/2 + xi e + eta f,
    e=p/|p|, f perpendicular unit vector,
    |xi|<=Q/(8|p|), |eta|<=Q/8.

For sufficiently large Q all its centers have coordinates in [-Q,Q], because |p|<=sqrt(5)Q^(1/4), and for each center satisfying (17) its w obeys |w|=|2 xi |p||<=Q/4. The rectangle has area Theta(Q^2/R). Its shorter side has length Theta(Q/R), whereas the solution lattice from (17) has step sqrt(D)=Theta(sqrt(H/R)). Their ratio is Omega(Q/sqrt(HR)), which grows at least as Q^(1/8) for all these scales. The number of points of any translate of the rotated square lattice inside the rectangle is therefore Omega(Q^2/(R D)): tile the plane by its squares of area D, remove a boundary margin sqrt(2D) from the rectangle, and use the cells covering the remaining inner rectangle, whose corresponding lattice points lie in the original rectangle. Since D=Theta(H/R),

    number of incident integer parameters >= c Q^2/H.

All resulting circles are ordinary: their squared radius is |u-p|^2, which cannot vanish since p is not a Gaussian integer and u is one. The circles are distinct for distinct centers (w is uniquely determined), and belong to C_Q. Each of the Theta(Q^3) constructed points thus has degree at least c Q^2/H= c Q^(1/2) sqrt(log Q). This proves (2).

## 5. Scope, implications, and remaining task

The new rational upper bound hinges on the *aggregate* short-direction square test, not on treating rational primal points as generic or merely invoking a divisor bound for an individual circle. The lower logarithm comes from the many radius/denominator scales at fixed normal height H; it is not an artifact of dyadic summation in the upper bound.

Together with the unrestricted-real 5/4 theorem, this establishes a genuine arithmetic separation in the same integer parameter box. It also gives the corresponding incidence bounds whenever the plane/sphere unit-section reduction has rational planar points and actual integer circle parameters, provided the hypotheses of that reduction are met. The prior arbitrary-graph lift only guarantees pointwise quadratic B coordinates, not a common rational field, so this is not a claim about all rational spatial unit pairs.

Next research directions: generalize the rational discriminant-capacity argument to suitable fixed rational projective charts or to bounded-degree field extensions, and investigate whether the arithmetic geometry can control parameters outside dense boxes. The unrestricted original U/A questions, independent theorem review, and external priority remain open.

Exact finite regression: [rational_parameter_lattice31.py](../sims/rational_parameter_lattice31.py), to be pushed to the reusable Agent31 CI branch. Numerical checks do not substitute for the estimates above.
