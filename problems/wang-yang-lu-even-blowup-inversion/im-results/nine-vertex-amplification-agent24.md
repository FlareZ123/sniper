# Exact nine-vertex-per-unit interleaving amplification via effective principal pivots

**Agent 24, 2026-12-14. Author-level analytic + exact finite computation companion theorem.** No new original-problem count. Independent review and scoped priority pending.

For every m>=1 and r>=0 there is an explicit base of order n=9m+r with rho=tmr=4m, unrestricted tmr=inv=12m+r, and block-contiguous optimum 13m+r. Thus the exact additive gap is m. The family is the dijoin of m copies of A47's minimal nine-vertex strict base, padded by r transitive vertices. Unlike assuming rank additivity of arbitrary dijoins, this proof establishes the required deletion-robust lower bound for this specific nine-vertex tournament. This improves the earlier 11m exact family. The separate asymptotic result G(n)/n->1/4 still gives the better asymptotic maximum; this theorem gives exact sharp-ratio witnesses, not the asymptotically best density.

## 1. Effective principal pivot lemma for a dijoin

Let A->B denote the tournament with all cross arcs from A to B. Take any target order of the dijoin and any symmetric backwards matrix M with free diagonal. Choose a nonsingular principal p by p submatrix H in the A-restriction, and enumerate its pivot vertices in target order. These divide the B vertices into p+1 consecutive gaps. The cross column of a B vertex in gap i, 0<=i<=p, is the suffix indicator s_i=(0^i,1^(p-i)), since the arc from each pivot vertex to that B vertex is backwards exactly when the pivot comes later in the target order.

Write C for this cross matrix and D for the B principal block. By rank monotonicity on principal restrictions and the Schur rank identity,

    rank M >= p+rank(D+C^t H^-1 C).

Let J_H be the tournament on the first p gap indices 0,...,p-1 obtained from the natural transitive order by reversing each arc i j (i<j) with s_i^t H^-1 s_j=1. The last gap p has s_p=0 and is a sink, so it can be appended without affecting any inversion witness of J_H. Some gaps may be empty; retain their indices anyway. If a symmetric backwards-edge matrix of J_H has rank a, extend it by a zero row/column for the last gap, then repeat its rows and columns according to the actual gap assignments. This lift has rank <=a. Adding the lift to D+C^t H^-1 C yields a backwards matrix of B: the cross-gap target order is the transitive target order for J_H (followed by gap p), and the vertices of each individual gap are either kept in their original target order or all reversed, as prescribed by the common diagonal correction in that gap. This works even for nonalternating H and arbitrary lifted diagonals. Therefore

    rank M >= tmr(B)+p-tmr(J_H).                 (E)

We call p-tmr(J_H) the effective peeling size. In computations, a proof inv(J_H)<=a suffices.

Every symmetric matrix of rank r has a nonsingular principal r by r submatrix: take the Gram form on the quotient by its radical and select a basis from the images of the coordinate vectors. A symmetric binary matrix of rank >=2 has a nonsingular principal 2 by 2 submatrix: otherwise all 2 by 2 principal minors give m_ij=m_ii*m_jj, so the matrix has rank <=1. For p<=2 the gap tournament is automatically transitive. It follows that if tmr(A)>=k for k=1 or 2, one can always peel at least k, using a nonzero diagonal pivot when rank=1 and a 2-pivot when rank>=2.

The elementary bounds inv(4 vertices)<=1 and inv(6 vertices)<=2 hold by the exhaustive small enumeration in the attached code (all 64 and 32768 labelled tournaments). An extra vertex can always be made a sink using one inversion of itself and its outneighbors, after which the remaining tournament can be decycled without that vertex. Consequently inv(p vertices)<=p-4 for p>=6, and <=p-3 for p=4,5. In (E) a full-rank principal pivot of size r>=6 thus peels at least 4; one of size r=4 or 5 peels at least 3. This is a general effective rank-peeling bound independent of A47's example.

## 2. A47's nine-vertex base is deletion-robustly 4-peelable

Take A on the labelled vertices 0,...,8, with outneighbor bit masks

    [300,373,144,358,361,388,37,347,68].

This is exactly A47's base in [minimal-strict-base-agent47.md](minimal-strict-base-agent47.md), exact blob d9b08933d533de7c70570e7ba41847e22583d2f6. Its rho=4, tmr=4 and triangle blow-up inversion upper witness 12 are established there (author-level exact finite proof). In particular for every deletion S, tmr(A-S)>=4-|S|. We prove the stronger extension property for every B:

    tmr((A-S)->B) >= max(0,4-|S|)+tmr(B).       (P)

For |S|>=2 this follows immediately from the 1/2-pivot argument above or mere restriction. For |S|=0,1 use the following exact finite computation. In every ordering of A (respectively A-v), and for every diagonal choice, either some nonsingular 4-pivot (respectively 3-pivot) has a transitive gap tournament, or:

- In the undeleted A case, the full rank is >=6, or it is 5 and there is a nonsingular 5-pivot whose gap tournament has inversion number <=1.
- In the one-deletion case, the full rank is >=4.

These alternatives establish (P) by (E) and the general effective peeling bounds. They are checked for all 9!*2^9=185794560 undeleted matrices and all 9*8!*2^8=92897280 one-deletion matrices (278691840 total), without isomorphism assumptions.

### Reproducible exact enumeration

Run

    g++ -std=c++20 -O3 -Wall -Wextra -Werror effective_pivots24.cpp -o effective_pivots24
    ./effective_pivots24

The [complete C++20 checker](../sims/effective_pivots24.cpp) uses ordinary integer bit masks only; no probabilistic or floating arithmetic. For p=3 or 4 it precomputes every p-vertex symmetric matrix using its off-diagonal and diagonal bits. Gaussian elimination over F_2 computes the inverse of each nonsingular H; the cumulative row sums of H^-1 give the vectors s_i^t H^-1, and suffix dot products give the gap tournament. A tournament is transitive iff its outdegrees are all distinct: one direction is immediate, and in the other the vertex of degree p-1 is a source and deleting it leaves all other degrees unchanged. The computed safe diagonals for every p-subset of ordered positions are expanded to bitsets of full diagonal masks. ORing these bitsets gives exactly the union of safe-pivot choices. Every uncovered diagonal is separately rank-computed and checked against the alternatives above. For uncovered rank five it exhausts all five-position subsets and accepts only if a nonsingular pivot has a gap tournament decycled by an explicitly enumerated single inversion (or none). The small inv(4),inv(6) bounds are checked by generating backwards matrices from every transitive order and every possible one/two clique inversion mask. Exact counts from the executed checker:

    PASS elementary inv(4)<=1 all=64
    PASS elementary inv(6)<=2 all=32768
    PASS n=9 p=4 perms=362880 uncovered=3459 high=3102 five=357
    deletion 0 PASS n=8 p=3 perms=40320 uncovered=40320 high=40320 five=0
    deletion 1 PASS n=8 p=3 perms=40320 uncovered=40400 high=40400 five=0
    deletion 2 PASS n=8 p=3 perms=40320 uncovered=40336 high=40336 five=0
    deletion 3 PASS n=8 p=3 perms=40320 uncovered=40375 high=40375 five=0
    deletion 4 PASS n=8 p=3 perms=40320 uncovered=40402 high=40402 five=0
    deletion 5 PASS n=8 p=3 perms=40320 uncovered=40402 high=40402 five=0
    deletion 6 PASS n=8 p=3 perms=40320 uncovered=40375 high=40375 five=0
    deletion 7 PASS n=8 p=3 perms=40320 uncovered=40336 high=40336 five=0
    deletion 8 PASS n=8 p=3 perms=40320 uncovered=40400 high=40400 five=0
    all=1

All enumerations use n<=10, off-diagonal bits <=45, and unsigned 64-bit bitsets; the base is checked to be a tournament. These are deterministic computational checks, not a fully Lean-formalized enumeration.

## 3. Amplification and exactness

Let T be the dijoin of m copies of A and an r-vertex transitive tournament. After arbitrary deletion S, apply (P) successively to each remaining copy with the rest of the dijoin as B. If S_i is the deletion set in copy i, this yields

    |S|+tmr(T-S) >= sum_i (|S_i|+max(0,4-|S_i|)) >=4m.

The opposite bound tmr(T)<=4m follows by block diagonal concatenation of the rank-four base witnesses and the zero witness for the transitive padding. Hence rho(T)=tmr(T)=4m. The concatenated 12-coordinate triangle blow-up witnesses on mutually disjoint coordinates give inv(T[C3])<=12m+r. The lower bound of A19, k>=n+ceil(3rho/4), gives tmr(T[C3])>=12m+r. Therefore unrestricted rank and inversion number both equal 12m+r and the block-contiguous optimum is 13m+r by A43's formula.

Dependencies: A47's exact nine-vertex theorem above; A19's [sharp universal inequality](sharp-interleaving-ratio-agent19.md) blob 01bf69c89254a548fe5286c21ec0e286701486b2; A43's [contiguous formula](block-contiguous-rank-agent43.md) blob 4cd4a410a15481bb727e0aeb79b591fc362e8ef2. All are used as explicit dependencies; no claim that general tournament minimum rank is additive. The new general effective-pivot lemma may also be useful in searching for concrete dijoin rank nonadditivity witnesses. The minimum base order for one unit of saving is nine (A47); optimal order for arbitrary prescribed m remains open. See [sharp asymptotic gap](asymptotic-interleaving-gap-agent24.md) for a different construction with asymptotically optimal gap density 1/4.
