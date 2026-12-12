# Near-end one-gap filters: uniform linear ratio bound and exact higher-degree exclusions

Agent 34, 2026-12-12. Author-level companion to degree-four-root-lattice-agent34.md, independent mathematical and priority review pending. No new original-problem count.

## Theorem

Let d>=3, let q be prime with q>2d+1, and let nonnegative rational cyclic vectors X,Y on Z/q have a nonzero flat product and both be nonflat. Suppose X has exactly the support {0,...,d} minus {d-1}. Normalize both to primitive nonnegative integer vectors. Translate a product hole to zero. Write D=x_d, b=x_{d-2}, c=x_{d-3}, and K for the positive product level. Then:

1. There is precisely one product hole; q does not divide K. For every p^e||K, both endpoints of X are units, and its monic normalization is a degree-d divisor of t^q-1 modulo p^e with missing t^{d-1}. The free signal coefficient u=y_{-(d-1)} is a unit modulo K.
2. The integer k=(c-b)/D satisfies k^2 D u < K and **|k|<5d**, independently of q,K and the coefficient heights.
3. The exact local-root/CRT gate filtered by these necessary conditions and the primitive signed lattice projection excludes this support at d=5,q=13,17,19,23,29,31,37,41,43,47; d=6,q=17,19,23; d=7,q=17,19. Reflection also excludes the reversed support (missing coefficient 1). These are support-specific results, not full degree-five or higher classifications.

## Proof of 1 and integer part of 2

A constant positive product is impossible: Phi_q is irreducible over Q and X has degree <q-1, so X is invertible at all nontrivial qth roots and the signal would be constant. Primitive nonflatness implies M_X,M_Y>=2; positivity gives M_X M_Y<=K and hence each coefficient <K. The product zero at 0 gives y_0,y_-1,...,y_-(d-2),y_-d=0.

If q|K, reducing modulo q gives X Y=0 modulo (t-1)^q. Both factors are nonzero by primitivity. The order of X at 1 is at most d, while a nonzero polynomial with s nonzero coefficients at distinct exponents in [0,q-1] has order at 1 at most s-1: the binomial coefficient matrix of the first s Taylor coefficients is invertible (Vandermonde with row polynomials of degrees 0,...,s-1 and unit factorials). Y has at most q-d nonzero coefficients, hence their orders sum to at most q-1, a contradiction.

For p|K, p!=q, work in a splitting field of t^q-1 in characteristic p. Y is nonzero and the d-1 consecutive vanishing coordinates make its Fourier support have cardinality at least d by Vandermonde. Every supported Fourier root is a zero of X. The degree bound d forces exactly d such roots, distinct, with both endpoints of X nonzero modulo p. Thus in an unramified p-adic splitting extension, each of these d Fourier values of Y is a unit. The product relation modulo p^e forces the corresponding X values to vanish modulo p^e. Invertible Vandermonde gives exactly the lifted monic factor of t^q-1. All possible such factors are obtained by coprime Hensel lifting the mod-p monic divisors.

The recurrence modulo p, with unit x_0 and the above d forced zeros, has at most one-dimensional solution space (initial free y_-(d-1) determines it). A second output hole would yield a nontrivial cyclic translate of Y in the same one-dimensional space, so translating any zero coordinate repeatedly by the nonzero hole difference makes all coordinates zero modulo p, since q is prime. Contradiction. The free coefficient u is nonzero modulo every p|K, since otherwise the recurrence propagates all-zero initial data. The row at 1 is x_0 y_1+D u=K, so y_1 is also a unit modulo K.

The rows -1 and -2 are b u+D v=K and c u+D w=K, where v=y_(-d-1) and w=y_(-d-2). In particular gcd(D,u)=1 because gcd(D,K)=1. Subtraction gives c-b=k D, v-w=k u for an integer k. As b,c>0, |k|D<M_X and |k|u<=M_Y, so k^2 D u<K (also true for k=0). Further gcd(b,D)=gcd(u,v)=1 from the row -1 and the unit properties. The value v is positive: v=0 would give b u=K, forcing u=1 by gcd(u,K)=1, and then b=K, impossible.

## Complex-root localization: the uniform bound

Unwrap the ordinary product: the only nonzero wrap term is D u t^(q+1), with coefficient zero at degree q. Put lambda=D u/K. The row at 1 and y_1>0 give 0<lambda<1. Divide the ordinary product by Kt to get

    F(t)=1+t+...+t^(q-2)+lambda(t^q-1),
    (t-1)F(t)=t^(q-1) A(t)-B(t),
    A(t)=1-lambda t+lambda t^2,  B(t)=1-lambda+lambda t.

All d roots of X, counted with multiplicity, are roots of F. A has roots alpha, conjugate(alpha), real part 1/2, modulus R0=1/sqrt(lambda), with separation greater than (3/2)R0. At any root z of F of modulus r>=2, |A(z)|=|B(z)|/r^(q-1)<=(1+lambda r)/r^(q-1)<=(1+r)/r^10, since q>=11.

If lambda>=1/4, R0<=2. At r>=41/20 the distance to either A root is at least 1/20, and the larger distance is at least sqrt(R0^2-1/4)>3/4. Hence |A|>=3/320>3/1024, contradicting (1+r)/r^10<=3/1024. Thus all roots have modulus <41/20.

If lambda<1/4, R0>2. Consider disjoint radius-1/10 disks around alpha and its conjugate. On each circle |A|>=29/(200R0), |z|>=R0-1/10, so |z|^(q-1)|A|>= (19/10)^10*29/400 >61/40 >= |B|. (The bound (R0-1/10)^10/R0 increases with R0>2.) Rouche's theorem gives exactly one root of (t-1)F in each disk; neither disk contains 0 or 1. All other roots have modulus <2: outside the two disks, |A|>=3/(40R0) by the minimum distance 1/10 and maximum distance >=(3/4)R0. If 2<=r<=R0/2, also |A|>=1-lambda(r^2+r)>=1/2, impossible. If r>=R0/2 and R0<=4, the former lower bound is >=3/160>3/1024, impossible. If r>=R0/2 and R0>4, (1+lambda r)/r^(q-1)<=(9/8)2^10/R0^10<3/(40R0), again impossible.

The trace of the roots of X is zero, because x_(d-1)=0. Newton identities therefore give

    k = (c-b)/D = p2/2-p3/3
      = sum_{z root of X}(z^2/2-z^3/3),

where p_j is the jth power sum. If lambda>=1/4, the absolute value is strictly less than d*((41/20)^2/2+(41/20)^3/3)=119351*d/24000<5d. If lambda<1/4 and X avoids the two disks, it is <(14/3)d. Otherwise real coefficients force X to contain both disk roots z=r+is and its conjugate, where 2/5<r<3/5 and R=|z|^2>(19/10)^2. The imaginary part of A gives

    R |2r-1| <= (R/|s|)(1/lambda+sqrt(R)) R^(-(q-1)/2)
              < 4 R^(3/2) R^(-5) <1.

Here |s|>sqrt(R)/2, 1/lambda=R0^2<(5/4)R, and sqrt(R)<(3/5)R. The conjugate pair's contribution to k equals (2r-1)R+2r^2-(8/3)r^3; its absolute value is <1+2/3 because the cubic term 2r^2-(8/3)r^3 has absolute value <=2/3 on [0,1]. Each other root contributes less than 14/3. Hence |k|<5d in this last case too. This proves the claimed all-degree uniform linear bound.

## Exact gate and lattice

The missing t^(d-1) coefficient forces a sum of d distinct qth roots to vanish modulo p^e. Enumerate their exponent sets up to affine transformation (normalize two distinct exponents to 0,1). The absolute cyclotomic norm of the sum is the absolute integer circulant determinant divided by d, the trivial-character value. It is nonzero by Phi_q irreducibility, and q does not divide it (all roots reduce to 1 modulo the unique prime over q and d<q). If f=ord_q(p), then f*e<=v_p(norm); also f divides d or d-1 because Frobenius orbits on nontrivial qth roots all have length f and 1 is the only exceptional singleton. Enumerate all permitted prime powers and monic divisors with missing trace. For split primes, use a meet-in-the-middle zero-sum search on subsets of q lifted roots; for nonsplit primes, exact factorization with Rabin irreducibility checks and Hensel lifting. The affine orbit reduction is only for bounding primes/exponents, not for losing local coefficient ratios.

For each integer |k|<5d, filter local monic coefficient ratios by c/D-b/D=k modulo the prime power; enumerate CRT classes over all subsets of distinct primes (at most one exponent choice per prime). Require K>=4, k^2<K and nonzero global residues at every required support index. The signal ratios modulo K follow by the homogeneous recurrence with free u=1, and are checked against the entire cyclic recurrence.

At least one factor has maximum <=B=floor(sqrt(K)). The row -1 implies gcd(b,D)=gcd(u,v)=1, and b/D=E modulo K, v/u=-E modulo K. Thus a smaller factor gives a primitive lattice vector (D,b) or (u,-v), respectively, in L={(x,y):y=E*x mod K}, with 1<=x<=B, 1<=|y|<=B, gcd(x,K)=1. Enumerate via exact Gauss basis reduction, determinant K, bounds on the second coordinate n from |n|<=B(|u_x|+|u_y|)/K for first basis vector u; for n=0 primitivity forces multiplier +/-1, and for n!=0 intersect two exact integer intervals for the first multiplier. Initial basis (1,E),(0,K) has each norm <=K; reduction does not increase either norm. Thus the first multiplier has absolute value <=2B<=2K, justifying the implementation bounds. For each projection evaluate actual coefficient residues (all <K), check smaller-factor maximum, nonflatness, primitivity, exact integer difference, and scalar bound from k^2 D u<K. If a smaller factor survived, recover its counterpart uniquely by exact rational polynomial inversion modulo t^q-1 and check the full product. Invertibility follows from rationality, nonflatness, Phi_q irreducibility and positive total sum.

Replay from sims: python3 nearend_lattice34.py d q1 q2 ... (Python 3, SymPy). The separate nearend34.py also provides the elementary scalar scanner; the lattice is much faster.

| d | q | CRT classes | primitive projections | viable smaller X/Y | witnesses |
|---:|---:|---:|---:|---:|---:|
|5|13|38|45|0/0|0|
|5|17|57|68|0/0|0|
|5|19|51|63|0/0|0|
|5|23|4857|5678|0/0|0|
|5|29|26108|31255|0/0|0|
|5|31|1810|1709|0/0|0|
|5|37|91647|110016|0/0|0|
|5|41|173970|209085|0/0|0|
|5|43|391431|471996|0/0|0|
|5|47|1920598|2318187|0/0|0|
|6|17|212|255|0/0|0|
|6|19|378|427|0/0|0|
|6|23|162985|191515|0/0|0|
|7|17|506|616|0/0|0|
|7|19|1680|1924|0/0|0|

There are no coefficient height cutoffs in the completed cases. The CRT list can become huge at larger d,q; incomplete runs are not theorem evidence. The uniform bound, norm gate, and lattice argument are general; the arbitrary-degree rational exclusion remains open. Reflection gives the corresponding missing-coefficient-1 result.

## Additional general one-gap and sum partition compression

For a degree-d support with exactly one missing interior index h, d+1 positions in the forced zero block have d zeros. In characteristic p|K, p!=q, Fourier support size exceeds max(h,d-h) by the two consecutive zero blocks. If max(h,d-h)>=d-2, at least one endpoint of X is a unit modulo p: otherwise X has at most d-2 nonzero-root zeros. For d<=5 this covers every interior h (d=5,h=2,3 included), and for general d it covers gaps at distance at most 2 from an endpoint. Reversing if necessary supplies a one-dimensional recurrence modulo p, proving uniqueness of the output hole by the same translate argument. The full monic divisibility theorem only follows when the Fourier support has d roots; do not assume it for all those supports.

When full monic divisibility does hold with endpoint and free-coefficient units, partition K=K_R K_N into coprime products of prime powers for which 1 is, respectively is not, among the mod-p X roots. In case R, Y's Fourier value at 1 is a unit and X(1)=0 modulo p^e; in case N, X(1) is a unit and Y(1)=0 modulo p^e. Thus S_X=K_R a, S_Y=K_N b, a*b=q-1, gcd(S_X,K_N)=gcd(S_Y,K_R)=1. For s=|supp X|, M_X M_Y<=K gives a M_Y<=s K_N. Either M_Y<K_R (every Y coordinate is uniquely determined by its residues modulo K_R), or S_X=K_R a<=s K_N. In the latter case the X coordinates, whose residues modulo K_N are determined by their local ratios normalized to sum S_X, are lifts adding in total at most s copies of K_N. This gives another exact finite sum-partition enumeration, often avoiding the full CRT cross-product. For K_R=1 or K_N=1 the corresponding trivial residues and bounded lifts still apply. The scalar identities and primitive projection have five kernel-checked declarations in SparseSum34.lean; Fourier and complex analytic parts here are mathematical proofs, not end-to-end Lean formalizations.
