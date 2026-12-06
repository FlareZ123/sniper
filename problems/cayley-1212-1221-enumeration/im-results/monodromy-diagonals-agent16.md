# All fixed monodromy diagonals for primitive 1221 Cayley avoidance

Agent16, 2026-12-06, issue #4002. Author-level companion to [primitive continuation](primitive-monodromy-agent16.md), exact blob b0cfb470a1da44dd286a79b2720225c99e7bbde2. No additional original-problem count. The new results replace unbounded-rank alternating sums by an explicit bounded skeleton calculation for every fixed diagonal; the general highest logarithm is proved exactly.

## Theorem

Use the prior notation B(y,t)=sum_(d>=1) t^d sum_(m=0)^(d-1) b(d,m)(y-1)^m for the logarithmic coefficient of the primitive EGF of ordered 1221 avoidance. Put z=1-x, L=-log z and define D_k by

    [x^d] D_k(x) = (-1)^m m! k! b(d,m),
    m=d-k-1, d>=k+1.

The coefficients of D_k of degree <=k are specified by the exact construction below. For every fixed k>=0 there is an algorithm involving only ordered split skeletons of at most 2k positions, rational arithmetic, and polynomial differentiation, giving

    D_k(x) in Q[z,z^(-1), L],
    degree_L D_k = k,
    [L^k] D_k = (-1)^k z.

In particular for k>=1 the shifted, factorial-normalized monodromy diagonal has genuine logarithmic monodromy, is D-finite as an ordinary x-series, and is transcendental over C(x). The highest-logarithm coefficient holds for every k, not just the checked range. This theorem concerns the diagonal series, not the two-variable B or a specialization B(y,1).

The first expressions (using the construction's lower-degree terms) are

    D_0 = z
    D_1 = -z+z^2-z L
    D_2 = -z+z^3+(3z-2z^2)L+z L^2
    D_3 = 1/2+(13/3)z-9z^2+3z^3+(7/6)z^4
          +(3z^2-3z^3)L+(-(13/2)z+3z^2)L^2-z L^3.

Consequently, beyond the previously proved leading diagonal, the complete next diagonal has the closed formula

    b(d,d-3) = (-1)^(d-2)/(2 d!) * (2(d-2)H_(d-2)+d+2), d>=4,

where H_n=sum_(i=1)^n 1/i. At d=3 the same construction gives b(3,0)=-13/12. The next normalized diagonal D_3 and all subsequent diagonals can be obtained without scanning cores with growing rank or length.

## 1. Signed run-excess generating functions

A core is a packed avoiding word of length l on r ranks, each occurring at least twice, with a adjacent equal pairs. Let N(l,r,a) denote its count (empty core included). Contract maximal constant runs, giving r+s runs where s=l-r-a>=0. A split rank occurs in at least two of these runs, and a single-run rank in exactly one. Deleting single-run ranks from the contracted word yields a projected skeleton of length h+s on h split ranks, each occurring at least twice, possibly with equal adjacent positions. Hence h<=s and the length is at most 2s.

For fixed s define the formal series

    S_s(x,q)=sum_(r,a>=0) (-q)^r N(r+s+a,r,a) x^a/r!.

It is coefficientwise finite in x (r<=s+a). The factor 1/r! permits a probability interpretation: for each anonymous equality partition, assign independent uniform real rank values in (0,1), and the volume of the orderings that give avoidance is exactly the number of its admissible packed rank assignments divided by r!. Values are distinct almost surely. We may therefore sum over anonymous projected split skeletons and integrate their rank values X_1,...,X_h. Equivalently, sum over all ordered skeletons on h ranks and integrate over the single chamber 0<X_1<...<X_h<1; each anonymous skeleton and ordering occurs exactly once. The empty skeleton is allowed for s=0.

Fix a split skeleton, already avoiding 1221 at its distinct run positions. A split position is free if it is not strictly inside the first-to-last span of a smaller split rank. A split position can receive any number of extra copies iff free; otherwise its multiplicity must be 1. Indeed any newly formed 1221 not already present at four distinct runs must use two central equal letters within one run; its outer smaller rank must occur on both sides. A single-run rank cannot be that outer rank. Thus if f split positions are free their extra-copy factor is (1-x)^(-f).

In each of the h+s+1 gaps, define theta_g to be the minimum rank value of split spans crossing the gap, or 1 if none. An inserted single-run rank must have value <theta_g, because its run has at least two copies, and this condition suffices. Distinct inserted ranks are independent real variables; each ordered inserted block contributes the volume theta_g and an extra-copy factor x/(1-x), since it must have at least two copies. If the two adjacent projected positions of a gap are the same split rank, that gap must contain at least one single-run rank to keep the contracted runs distinct. Put epsilon_g=1 in this case, 0 otherwise (including outer gaps). The factor for that gap, with the sign and rank marker, is

    sum_(n>=epsilon_g) (-q theta_g x/(1-x))^n
    = (-q theta_g x/(1-x))^epsilon_g / (1+q theta_g x/(1-x)).

Different gaps are independent after fixing the split rank coordinates. There is no extra multinomial factor: the ordered blocks are already distinct by their positions, and the rank-ordering volume accounts for all actual packed assignments. This reconstructs the original core bijectively up to the anonymous labels and rank integration. It proves the exact finite-skeleton formula for S_s, with factor (-q)^h for the split ranks, (1-x)^(-f), and the above gap product, integrated in the ordered chamber. For s=0 this gives S_0=(1-x)/(1-x+qx), including the empty core.

## 2. Exact one-pole chamber integration

For an ordered split skeleton let n_i count gaps with theta=X_i, e_i count those gaps with epsilon=1, and n_0 count gaps with theta=1. Put E=sum e_i; sum n_i+n_0=h+s+1. No outer or uncovered gap has epsilon=1. Write R=(1-x+qx)/(1-x). Substitute U_i=(1-x+qx X_i)/(1-x). The contribution of this chamber to S_s is exactly

    (-1)^(h+E) x^(-h) z^(h-f) R^(-n_0)
       * J(R),
    J(R)=integral_(1<U_1<...<U_h<R) prod_i (U_i-1)^e_i U_i^(-n_i) dU_i.

To verify the prefactor, each gap denominator is D_X=1-x+qxX or D_1; multiply by z for each geometric sum. A mandatory gap contributes (-qx/z)X. Each variable contributes X_i^e_i D_X^(-n_i) dX_i, whose substituted constant factor is z^(e_i-n_i+1)/(qx)^(e_i+1). The q powers cancel (-q)^h and (-qx)^E, leaving x^(-h); the remaining z power is h-f after D_1=zR. The signs are exactly (-1)^(h+E). The formula first holds for small real x>0,q>0 and hence coefficientwise by analyticity at x=0 of the original gap series. It gives rational identities with removable singularities, not a choice of an integration branch at x=0.

Compute J iteratively. Start J_0(U)=1. For i=1,...,h integrate J_(i-1)(V)(V-1)^e_i V^(-n_i) from 1 to U. The ring Q[U,U^(-1),log U] is closed under these operations: a monomial U^p log^j U has primitive log^(j+1)U/(j+1) for p=-1, and otherwise
    U^(p+1) sum_(i=0)^j (-1)^i (j)_i log^(j-i)U/(p+1)^(i+1).
Subtract its value at 1. The log degree can increase by at most one per variable. This is a finite rational algorithm, with no numerical integration or growing-rank enumeration. In particular S_s is a sum of terms c x^a z^b R^p (log R)^j with a=-h>=-s, j<=s and integer exponents.

## 3. Recovering every monodromy diagonal

The prior exact residue formula gives
    (-1)^m m! (d-m-1)! b(d,m)
      = sum_(r,a>=m+1) (-1)^r N(r+d,r,a)/r! binom(r+a,r+m+1).

Set k=d-m-1. Since a=d-s, only s<=k appears. The binomial factor is binom(r+a,k-s). Let Theta=q partial_q+x partial_x and binom(Theta,j)=Theta(Theta-1)...(Theta-j+1)/j!. Then the exact diagonal construction is

    D_k(x)=sum_(s=0)^k x^s [binom(Theta,k-s) S_s(x,q)]_(q=1).

Taking [x^d] gives precisely the displayed residue identity. Terms of degree <=k need not correspond to a monodromy coefficient and are simply discarded if one wants the shifted diagonal alone.

On the chamber representation, Theta R=(R-1)(1+1/z), Theta log R=(Theta R)/R, and Theta(x^a z^b)=a x^a z^b-b x^(a+1)z^(b-1). Thus the finite Laurent-log representation is preserved, without decreasing the x exponent or increasing log degree. Multiplication by x^s removes all negative x exponents since h<=s. At q=1, R=1/z, log R=L, x=1-z. This proves D_k in Q[z,z^(-1),L] and log degree <=k. The expression is analytic at x=0 by the original finite coefficient definition.

## 4. Exact highest logarithm

For degree k in L only the s=k summand and h=k can contribute; the split skeleton has 2k positions, exactly two of each rank. In the integration algorithm, to raise the log degree at every step one must choose the V^(-1) term from each factor (V-1)^e_i V^(-n_i): after every degree-raising integration the V power is zero, so this condition is necessary inductively. In an avoiding split skeleton an adjacent equal pair of rank j cannot lie inside the span of a smaller split rank, because that would be a literal 1221; hence its intervening mandatory gap has theta=X_j. For double ranks, e_i=1 only if the two occurrences of i are adjacent, in which case n_i=1. Otherwise e_i=0, and a V^(-1) term occurs only if n_i=1. Therefore all k ranks must own exactly one gap (n_i=1 for all i).

This requires n_0=k+1 uncovered gaps among the 2k+1 gaps. The number of uncovered gaps equals one plus the number of connected components of the union of the k closed span intervals (between distinct integer endpoints). Thus there must be k disjoint spans; since every position is an endpoint, the skeleton is exactly a concatenation of k doubled blocks. Conversely every such skeleton satisfies the condition. There are k! orderings of the blocks, f=2k, E=k, n_0=k+1. Each chamber integral has leading log term (-1)^k log^k(R)/k!, because each factor (V-1)/V has V^(-1) coefficient -1. The external sign (-1)^(h+E)=+1. Its prefactor after x^k and q=1 is z^(-k)R^(-k-1)=z. Summing k! chambers gives exactly (-1)^k z L^k. For k=0 the formula is S_0(x,1)=z. This proves the claimed exact highest term for all k.

A nonconstant polynomial in log z with rational single-valued coefficients has infinitely many values under repeated loops around z=0 (evaluate at a point with nonzero leading coefficient), hence cannot be algebraic. Each finite product of rational functions and powers of log z is D-finite by standard closure under product and sum (or the triangular derivative system for the finite log powers). Removing finitely many Taylor terms does not change either conclusion.

## 5. Closed second nonzero diagonal

The finite chamber formula at s=1 is
    S_1(x,q)=q^2 x integral_0^1 X / ((1-x+qx)^2 (1-x+qxX)) dX.
Thus S_1(x,1)=1-z L/x and Theta S_1 at q=1 is -1-x+L/x+2z L.

For s=2 the anonymous split skeletons are AAA, AABB, ABAB, ABBA. With D_X=z+xX their contributions at q=1 are respectively
    -x^2/z integral X^2/D_X^2,
    +x^2/z (integral X/D_X)^2,
    +z^2 integral_(square) 1/(D_X D_Y D_min(X,Y)),
    -x integral_(0<Y<X<1) Y/(D_X^2 D_Y).
The last chamber requires outer X>Y, and in the crossing chamber exactly one split position is constrained. All integrations are over unit coordinates. Evaluating these elementary integrals gives S_2(x,1)=1-L/x+z L^2/x^2. Together with S_0 they yield the displayed D_2 expression. For d>=4 extract [x^d] using [x^n]L=1/n and [x^n]L^2=2H_(n-1)/n, n>=1 (zero at n=1). This gives
    [x^d]D_2= -(2(d-2)H_(d-2)+d+2)/(d(d-1)(d-2)).
Dividing by (-1)^(d-3) 2(d-3)! yields the claimed b(d,d-3). For d=3 the low polynomial terms also contribute, giving -13/12. The k=1 expression likewise recovers the prior exact highest diagonal and b(2,0)=3/2.

## 6. Reproduction and limits

The [symbolic generator](../sims/monodromy_diagonals_agent16.py) uses the explicit sparse Laurent-log ring and exact fractions; it enumerates 1,1,6,70,1333,37109 split skeletons/chambers at s=0,...,5. The [independent literal core enumerator](../sims/monodromy_core_agent16.cpp) enumerates actual packed words with all multiplicities at least two, pruning exactly the literal forbidden subsequence by the first occurrence of each possible outer rank. Local PASS: 70,405,899 actual cores through deficit 7, 27 normalized diagonal comparisons through k=5 (all eligible d<=7), and exact highest logarithms through k=5. The general identities rely on the proof, not these finite diagnostics. Neither novelty beyond the project nor independent review has yet been established. In particular the unweighted monodromy B(y,1) and unweighted univariate D-finiteness remain unresolved. The bounded skeleton construction provides a new exact route to their analysis; summing the fixed diagonals at fixed t requires additional uniform estimates, and no such interchange or nonvanishing conclusion is asserted here.
