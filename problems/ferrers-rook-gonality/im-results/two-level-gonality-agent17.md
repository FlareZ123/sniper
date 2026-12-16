# Ordinary gonality of every two-level Ferrers rook graph

Agent 17, 2026-11-30. **Candidate complete analytic classification**, independent persistent review and scoped novelty assessment pending. This extends the two-by-two corner theorem to arbitrary corner dimensions, with no computation as a premise. It is not a new distinct original-problem count.

## Theorem

Let F have r rows of length a followed by m rows of length k, where a>k>=2, r>=2 and m>=1. Put p=a-k, b=r+m, N=ar+km and M=max(a,b,r+k). Then

    gon(R(F)) = mfgon(R(F)) = N-M.

Thus the original Ferrers conjecture's formula holds in the entire repeated-partial-row family, including the previously open range p,m>=2. No assertion is made for Ferrers shapes with more than two distinct positive row lengths.

Partition F into C (the r-by-k corner), P (the r-by-p right arm) and T (the m-by-k bottom arm). A full row has a cells, a full column has b cells; the p short columns have r cells. Every row contains a vertex in each full column, and every full row contains a vertex in every column. Transposition exchanges (r,k) and (p,m), while preserving N and M.

## Upper bound

The complement of any full row has positive rank: put one chip on each vertex outside it and fire that complement. Every firing vertex has exactly one neighbor in the deleted row, and every vertex of the deleted row has a neighbor outside it since r>=2. The transpose gives a binary positive-rank divisor of degree N-b. For any tail row and short column, whose intersection is absent, put one chip on the complement of their union (degree N-k-r). Fire the complement of the tail row to reach the row; the zero-chip vertices in the short column have no neighbor in that row. Fire instead the complement of the short column to reach that column, for the analogous reason. Each omitted vertex receives a chip: k>=2 and r>=2 suffice, as do the nontrivial row and column lengths at the relevant positions. These three binary constructions establish both upper bounds N-M.

## Lower bound: two-stage column-deficit optimization

Suppose a degree d=N-M-1 positive-rank divisor class exists. (A smaller positive-rank class could be padded to this degree.) Choose an effective representative E minimizing the following lexicographic triple over its finite effective class:

    ( max(1, max_{full columns J} (|J|-E(J))),
      max(1, max_{short columns J} (|J|-E(J))),
      -E(first row) ).

Denote the first two coordinates by L and Q. Start a Dhar burn at any zero. If all vertices burn, positive rank is impossible. Otherwise let B be the burned set and U its nonempty unburnt complement. Stability says E(v)>=deg_B(v) for every v in U, so simultaneously firing U yields an effective equivalent E'. In a partially burned clique J, its unburnt vertices send |U cap J| |B cap J| >= |J|-1 chips to burned vertices in J. Consequently E'(J)>=|J|-1, even allowing chip flow to other cliques. A fully burned clique never loses chips. We will also use the elementary fact that an impoverished clique J, with E(J)<=|J|-2, burns entirely once any one of its vertices burns: otherwise the same clique-cut inequality contradicts stability.

If B touches every full column and L>1, then L strictly decreases after firing U. Indeed every partially burned full column has deficit at most one afterward, and every fully burned full column gains a chip, because every surviving vertex is in a row meeting that column. Thus no such burn can occur. If B touches every full column and L=1, the first coordinate stays one.

**No burn from a zero can touch every column.** Such a burn would either be complete or, by the preceding argument, have L=1. The sum of all column deficits is M+1>a; with L=1, this forces Q>1. If U contains a core-row vertex (i.e. a vertex of C union P), every fully burned short column gains at least one chip and every partially burned short column ends with deficit at most one; hence Q strictly decreases. If U contains only tail vertices, every short column is fully burned and unchanged (tail vertices have no neighbors in short columns); the first row is fully burned and gains at least one chip. In each case lexicographic optimality is contradicted.

In particular no full row burns entirely, and each full row carries at least a-1 chips. Therefore

    E(T) <= d-r(a-1) = km+r-M-1 <= m(k-1)-1.       (1)

Some tail row is impoverished. Burn from a zero in it; the whole tail row burns and touches all full columns. The preceding argument implies L=1. Every full column therefore carries at least b-1 chips, so

    E(P) <= d-k(b-1) = rp+k-M-1 <= r(p-1)-1.       (2)

If p=1, (2) is already impossible. We may thus take p>=2, choose a full row i whose P-part P_i carries at most p-2 chips, and burn from a zero in P_i. The entire P_i burns and all short columns are touched. Some full column must remain entirely unburnt by the no-all-column observation. Let s>=1 be the number of such untouched full columns. Every tail row has at least one unburnt vertex. A partially burned tail row needs at least k-1 chips by its clique cut. A wholly unburnt tail row needs at least k-s chips, one on its vertex in each touched full column because that column contains a burned neighbor. Hence

    E(T) >= m(k-s).                               (3)

Equations (1) and (3) force s>=2. Let f be the number of surviving vertices of full row i. All its P vertices burned, so s<=f<=k, and its row cut costs at least f(a-f) chips. Together with the other full-row lower bounds and (3),

    d >= (r-1)(a-1) + f(a-f) + m(k-s).

Using f(a-f)=(a-1)+(f-1)(a-f-1), this gives

    ms >= M-r+1+(f-1)(a-f-1)
       >= m+1+(f-1)(a-f-1).

Since s<=f and f>=2,

    (f-1)(m-a+f+1) >= 1,

and integrality gives f>=a-m. As f<=k=a-p, necessarily p<=m. If the arm lengths are unequal, transpose at the outset to arrange p>m, and obtain a contradiction. This proves the theorem for every unequal-arm instance.

## Equal arms: second burn and the small surplus contradiction

It remains to consider p=m=t>=2. The previous inequality forces f=k: all k corner cells in row i survive the P_i burn. Each of them therefore carries at least t chips to withstand its t burned neighbors in P_i. Write

    delta = min(r,k,t) = r+k+t-M.

The other r-1 full rows each carry at least a-1=k+t-1 chips. The degree bound gives the exact remaining surplus:

    E(T) + E(P_i) + sum_{v in C_i}(E(v)-t)
        <= d-(r-1)(a-1)-kt
         = delta-2.                               (4)

Every term on the left is nonnegative. In particular E(T)<=min(k,t)-2, E(P_i)<=t-2, and the total residual excess on C_i above t is at most k-2.

Now burn from a zero of T in the *original* optimizing representative E (no chip-firing from the preceding burn was performed). The entire T burns: its initial row burns by impoverishment, touching each of its columns, all of which are impoverished too. No P_i vertex can burn. If any did, the impoverished clique P_i would burn entirely, touching every short column while T already touches every full column, which is impossible. Nor can any C_i vertex burn. With T already burned, each C_i vertex has t burned neighbors below it, so burning on the k-clique C_i can be considered with the nonnegative coefficients E(v)-t. They sum to at most k-2. Once one C_i vertex burns, all would burn. The wholly unburnt P_i would then require at least kt chips to resist the k burned row-neighbors at every one of its t vertices, contrary to (4). These statements concern the final burned set and remain valid if the stated seed burns earlier in the actual order.

Consequently row i remains wholly unburnt. Let ell be the number of burned vertices in the full rows. Each such vertex has a vertical neighbor in row i (and lies outside it), so row i must pay an additional ell chips, besides the kt needed for the burned T. The charges count disjoint edges, even when several meet the same vertex. By (4),

    ell <= delta-2-E(T) <= delta-2.

For any full row j, let x_j be its number of burned vertices and c_j the number among its k corner cells. Every surviving corner cell needs t chips for its burned tail neighbors. The clique cut within row j separately costs x_j(a-x_j). As 0<=c_j<=x_j<=ell<=k-2, the row chip total is at least

    t(k-c_j)+x_j(a-x_j)
    >= tk+x_j(k-x_j)
    >= tk.

Thus d>=rkt. This contradicts the stipulated degree. In detail let u=min(k,t), v=max(k,t); since M>=r+v,

    rkt-d
    = rkt-r(k+t)-kt+M+1
    >= r(u-1)(v-1)-v(u-1)+1
    = (u-1)(r(v-1)-v)+1
    >= 1

because r>=2 and v>=2. This finishes the equal-arm case and the proof.

## Scope, evidence and consequences

The method strengthens the original column-deficit argument by separating the full and short columns lexicographically. The unequal-arm obstruction follows from a single burn and a row/column budget. The equal-arm boundary requires a second burn and the residual-surplus estimate (4). No rank-preserving multiplicity-free normalization is assumed; all coefficients can be arbitrary nonnegative integers. The result subsumes the earlier [two-by-two corner proof](two-by-two-corner-agent17.md), whose 274 finite exclusions corroborate the new general result but are not proof premises. The strict-corner classification of optimal *binary* divisors in [Agent 20's work](two-level-multiplicity-free-agent20.md) remains valid; the classification of every ordinary minimum divisor class is not claimed.

The source is Jensen et al., *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70–84, arXiv:2405.07947, Conjecture 3.3 and Proposition 4.1. The latter handles one partial row and, by transposition, one short column; the standard prefix bound handles the two dominance regimes. The previous internal synthesis explicitly identifies the repeated-partial-row region as open. This is a new candidate analytic proof relative to the repository; a separate persistent mathematical review and broader external priority check remain necessary. The all-n staircase and general balanced-diagram lower bounds are still open. No new original-problem count is asserted.
