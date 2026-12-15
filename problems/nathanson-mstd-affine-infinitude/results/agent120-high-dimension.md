# Linear-in-cardinality lower bounds for the affine-class growth exponent

Agent 120, 2026-12-15. Author-level elementary theorem, independent novelty/review pending. Companion to the exact P4 lattice-counting theorem, not a separate complete-original solution.

Let D(k) be the maximal dimension of a rational affine-span-k-point MSTD configuration (equivalently the maximal feasible MSTD equality-flat dimension after translation). Then for all even k>=14,

    D(k) >= 1 + floor((k-8)/6),

and for all odd k>=15,

    D(k) >= 1 + floor((k-9)/6).

By the exact affine-class counting theorem this gives H(k,n) = Omega_k(n^d) with d equal to the displayed bound. In particular the growth exponent is at least k/6-O(1), not merely two.

## Construction and proof

Take a symmetric set C of integers, with a not in C, such that

    a+C subset C+C,   2a notin C+C,
    a+t in C, a-2t in C,   t does not divide 2a.

There are two explicit choices with a=3,t=4:

    C_even = {0,+/-4,+/-5,+/-7}, |C_even|=7;
    C_odd  = {+/-2,+/-5,+/-6,+/-7}, |C_odd|=8.

The first gives the centered Conway eight-set; the second gives a centered Hegarty nine-set. Direct pair sums verify a+C subset C+C and 2a notin C+C for each. Both contain a+t=7 and a-2t=-5, and 4 does not divide 6. The proof below needs only these literal properties, not any small-set classification.

For any r>=1 and arbitrary m_i>=3, in Z^{r+1} with transverse basis e_1,...,e_r set

    B=(C x {0}) union
      union_{i=1}^r (P_i x {e_i}) union (-P_i x {-e_i}),
    P_i={0,t,...,(m_i-1)t},
    A=B union {(a,0)}.

B is centrally symmetric. We show (a,0)+B subset B+B. This holds on the central row by hypothesis. For any j>=1, a+jt = (j-1)t+(a+t); for j=0, a=2t+(a-2t). Both use a legal P_i coordinate and a legal C coordinate. Thus a+P_i subset P_i+C. The negative row -P_i is a translate of P_i, so the same containment holds there. Hence the claimed inclusion follows. By central symmetry also (a,0)-B subset B+B=B-B. A-B and B-A contribute nothing new to the difference support, and 0 already occurs. On the other hand (2a,0) is not in B+B: the only transverse pairs summing to zero are two central points or a pair from opposite rows of the same i; their horizontal sums lie in C+C or P_i-P_i subset tZ, respectively. Neither contains 2a. Therefore

    A+A = (B+B) disjoint union {(2a,0)}, A-A = B+B,
    |A+A|-|A-A|=1.

C contains distinct points and each e_i occurs, so the affine dimension is exactly r+1. The cardinality is |C|+1+2 sum_i m_i. Given even k>=14 let r=floor((k-8)/6)>=1; the even remainder (k-8)-6r belongs to {0,2,4}. Choose m_1=3+remainder/2 and m_i=3 for i>1. This realizes every even cardinality, with dimension r+1. Odd k>=15 is identical with base cardinality 9. Generic rational projection preserves the equality pattern, yielding an integer MSTD set with Freiman dimension at least r+1 and the asserted exponent lower bound.

## Scope and next directions

This construction is significantly more dimension-efficient than the simple product with a 2r-point symmetric cross-polytope, which costs 16 points per new dimension. It uses six points per new independent transverse direction. Under the precise single-core plus independent opposing fibers architecture and the stronger requirement a+P subset P+C, two-point fibers cannot work when 2a is missing from C+C: if P={p,q}, a notin C forces a+p=q+c_1 and a+q=p+c_2, hence c_1+c_2=2a, contradiction. Singleton fibers fail as well. This is only an architecture-specific optimality statement, not an upper bound on arbitrary MSTD dimension. The asymptotic exact maximal D(k) and its leading constants remain open. Prior work Kim–Miller 2021, *Constructions of generalized MSTD sets in higher dimensions*, doi:10.1016/j.jnt.2021.03.029, studies higher-dimensional fringes and existence; no claim that the specific sparse fixed-cardinality dimension bound is exhaustively novel.
