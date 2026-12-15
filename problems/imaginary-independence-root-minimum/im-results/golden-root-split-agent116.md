# Complete ten-common-core exclusion at order 23 by a distinguished Q vertex

Agent 116, 2026-12-15, issue #5366. Author-level exact partial theorem; independent review and external novelty pending.

**Theorem.** Under the hypotheses of [arbitrary marks](golden-arbitrary-marks-agent116.md), for q=8 the common K-neighborhood of all three marks has size B<=9. For q=7 the earlier B<=8 remains. In particular the six previously open B=10 shape/whole-Q states are all impossible. The proof does not assume that either incidence graph has nested neighborhoods, twins, or bounded width.

## Exhaustive residual reduction

Write B for the common K-neighborhood of the marks and O for the induced graph on C=K minus B and the three marks Z. Here |B|=10, |C|=2, |O|=5. B is a clique joined to all of O. By the earlier exact state partition, the only six surviving branches have (C-to-Z row masks, mark edge flag, common outer neighborhood W_* of the whole Q) as follows; the outer vertex bits are C0,C1,Z0,Z1,Z2, and flag 1 means the single mark edge Z1-Z2.

| row masks | flag | W_* |
|---|---:|---:|
| (0,0) | 0 | 0 |
| (0,0) | 0 | {C0} |
| (0,1) | 0 | 0 |
| (0,3) | 0 | 0 |
| (0,0) | 1 | 0 |
| (0,2) | 1 | 0 |

In all six, no vertex of B is adjacent to all Q. This is the actual full-Q state value b=0, not an extra assumption. C0 and C1 are interchangeable in the only branch with nonempty W_*. The new code checks the prior exhaustive state complement and translates each state to the displayed labeled branch.

Put d=max_{v in Q}|N(v) intersect B|. If d<=7, use the unrooted model below; all six cases are excluded. Otherwise d is 8, 9 or 10. Fix q0 attaining d, let Q'=Q minus {q0}, B0=N(q0) intersect B, B1=B minus B0, and M0=N(q0) intersect O. Necessarily W_* subset M0 and 1+d+omega(O[M0])<=12. Enumerate M0 up to permutations preserving the two outer colors, outer adjacency and W_*. The counts for d=8,9,10 by displayed branch are (12,12,8), (8,8,4), (24,24,15), (24,24,14), (18,18,8), (32,32,16), totaling 301. There is no restriction on the other seven Q-to-B or Q-to-O incidence rows.

## Exact coupled rectangle variables

For each S subset Q', let a=|S|, b_i be its common neighborhood size in B_i, and W its common neighborhood in O. Count these states in X(a,b0,b1,W). The group population is binom(7,a). The empty set has (b0,b1,W)=(d,10-d,O); the full Q' has b0=0 and W intersect M0=W_*. All W contain W_*. For nonempty S, b0+b1<=d.

For any outer W define
    cap(W)=min(8-omega(O[W intersect Z]), min_{J outer maximum clique}(8-omega(O[W minus J]))).
The first bound uses H-K; the second uses that B union J is a maximum clique of H. Thus a<=cap(W), a+1<=cap(W intersect M0). Rank gives a+b0+b1+omega(O[W])<=12 and a+1+b0+omega(O[W intersect M0])<=12. Retain all states satisfying these necessary restrictions.

For i,j and a clique U of O (possibly empty, with i+j+|U|>0), Y(i,j,U,v) counts selections of i vertices of B0, j of B1 and U with exactly v common Q' neighbors. Its fixed group population is binom(d,i)binom(10-d,j). The support cap is
    v<=min(7, cap(U)-1_{U subset M0}, 12-i-j-|U|-1_{j=0,U subset M0}).
For i>0 also v<=6, since any B0 vertex already sees q0 and cannot see the whole Q. For j>0 the trivial v<=7 suffices. The exterior cap subtracts q0 when U subset M0 even if j>0, because it is a bound on a clique in the exterior using only the Q neighbors and U, not the selected B vertices.

Double-count (S,T) with |S|=a, T of type (i,j,U), and complete S-to-T incidence:
    sum X(a,b0,b1,W) binom(b0,i)binom(b1,j) 1_{U subset W}
        = sum_v Y(i,j,U,v) binom(v,a).
These equalities hold independently for every labeled clique U, avoiding the loss of information in a coarse outer clique signature. For all componentwise thresholds b0>=i,b1>=j,W containing U, the number of qualifying (a+1)-subsets times a+1 is at most the number of qualifying a-subsets times 7-a, by deletion. On the transpose side, for each v threshold, increasing i by one gives (i+1) times the next tail <= (d-i) times the previous tail; increasing j analogously uses 10-d-j. Adding a specified outer vertex to U gives next tail <= previous tail when the larger U is a clique. All variables are nonnegative.

Most importantly the clique polynomial is the **coupled** expression
    sum X(a,b0,b1,W) [
        x^a (1+x)^(b0+b1) C_{O[W]}(x)
        + x^(a+1) (1+x)^b0 C_{O[W intersect M0]}(x)
    ].
The second term counts precisely those cliques containing q0, reusing the *same* X population. It cannot be relaxed independently of the first term. Reduce this expression modulo f=x^4+3x^2+1 and require all four coefficients to vanish. The recurrence for multiplying a residue (u0,u1,u2,u3) by x is (-u3,u0,u1-3u3,u2), so all arithmetic is integral.

For the d<=7 unrooted branch set Q'=Q, B0=B, B1 empty, discard all constraints and residue terms involving q0, impose b0<=7 for nonempty S, v<=7 whenever i>0, and fix full-Q state (b0,W)=(0,W_*). The same proof of rectangle and deletion identities applies.

## Exact contradiction certificate

For each relaxation let E z=e, U z<=u, z>=0, with fixed group populations. Choose integral equality multipliers alpha and nonpositive integral inequality multipliers beta. Then
    alpha.e + beta.u <= (alpha.E + beta.U).z
    <= sum_groups population_g * max_{j in g}(alpha.E+beta.U)_j.
A strict positive difference of the outer two quantities is impossible. The verifier reconstructs every row, computes both quantities in integers, checks the signs and every variable's fixed-population group, and requires a strictly positive margin. The floating solver is used only to discover candidate multipliers. Generation minimizes the sum of absolute residue defects using slack variables, then rounds multipliers and checks the exact original homogeneous residue system.

Local generation and exact checks: all 301 rooted cases, no empty/failed cases, minimum positive integer margin 661933; all six unrooted low-degree cases likewise pass (minimum margin 962900 in the unified model). The independent replay of the exact multipliers is a finite integer computation. The program regenerates the branch set, checks the earlier residual complement, and rejects incomplete or duplicate certificate lists.

Reproduce from repository root:
    python -m pip install numpy==2.3.5 scipy==1.17.0
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python problems/imaginary-independence-root-minimum/sims/golden-root-split-agent116.py /tmp/root-cert.json --generate
    python problems/imaginary-independence-root-minimum/sims/golden-root-split-agent116.py /tmp/root-cert.json

The second command uses standard-library integer arithmetic only. CI shards use the identical coverage and certificate checks. Together with the 52 previous q=8 certificates, this proves B<=9 for q=8. It does not exclude B=9, the entire r=12 stratum, or order 23. The unrestricted candidate interval is still 23–27.
