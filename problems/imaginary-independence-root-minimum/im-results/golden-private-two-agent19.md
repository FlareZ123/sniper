# Four fixed-total atom colours close the two-private order-25 branch

Agent 19, 2026-12-04; issue #587. **Conditional candidate theorem.** Assume the independent eight-cover reduction's strict Hall inequalities and cross-edge bound 113. No order-25 graph with exactly two private-bearing cover vertices has independence polynomial divisible by F=1+3x^2+x^4. In conjunction with [one-private](golden-private-one-agent19.md), [zero-private](golden-occupancy-agent19.md) and [Agent17's private-count reduction](golden-eight-private-completed-agent17.md), the conditional isolate-free independent-eight-cover order interval improves to **26--45**. This does not exclude the one-edge cover shape, change the unrestricted 22--27 interval, or increment the original problem count. External priority and independent review remain open.

## Fixed integer total profiles

Let P,Q be the two cover vertices having private neighbors, and R the six remaining cover vertices. The outside order is n=17. Reserve one singleton atom at P and one at Q. A residual atom's exact intersection of its support with {P,Q} has four possible colours, with totals (A,B,C,E) corresponding to empty, P, Q, and PQ. Thus A+B+C+E=n-2. Exchange P and Q if necessary so B<=C. The strict Hall condition for the omitted set R union {Q} implies 1+A+C<=n-2, so A+C<=n-3. Enumerating all nonnegative integer quadruples satisfying these conditions yields 428 cases. Other than the free-only colour, the free support of a residual atom may be empty; the free-only colour has free support size at least two.

For a uniform j-subset U of R, put w=(a,b,c,e), the counts of each colour whose free supports are contained in U. Let p[j,w] be its probability. At j=6 the count vector is precisely the total vector. At j<6, the Hall bound for omitted U union {P,Q} gives 2+sum(w)<=n-7+j, and a=0 if j<2. All entries lie between zero and their colour totals.

Partition the exact independence polynomial according to the omitted private vertices. Its residue mod F equals the residue of

    sum_j binom(6,j) E[
      x^(8-j)(1+x)^a
      +x^(7-j)((1+x)^(1+a+b)+(1+x)^(1+a+c))
      +x^(6-j)(1+x)^(2+a+b+c+e)].

The four integer coordinates of this residue must vanish. Summing the outside degrees of each of the eight cover vertices gives the necessary bound

    8n - (2A+2+B+C+6 E[2+sum(w_5)]) <= 113.

Both formulas account for the two reserved mandatory singleton atoms exactly.

## Necessary joint-colour inequalities

For a fixed nonnegative selection count q=(q0,q1,q2,q3) with positive sum, the mixed factorial moment at rank j is E[product_i binom(w_i,q_i)]. Every selection of atoms has a definite union of free supports. If N_u counts the selections having union size u, then the moment is sum_u N_u binom(j,u)/binom(6,u). Binomial inversion gives

    sum_{j=0}^u (-1)^(u-j) binom(u,j) E[product_i binom(w_i,q_i)]
        = N_u / binom(6,u) >= 0.

This also permits union size zero when the selected atoms have empty free supports. The u=0 inequality is automatic. Impose all mixed factorial inequalities.

Couple a uniform j-subset and (j+1)-subset by containment. The count vectors are coordinatewise monotone. Hence impose every upper orthant tail and tails of every nonnegative binary-weight projected count. At rank two, free-only atom counts on distinct pairs are disjoint. Their occupancy histogram belongs to the convex hull of all integer partitions of a total at most A among 15 bins with the Hall cap. The partition may leave atoms of support size greater than two unallocated. Introduce a probability group over this finite list and equate the expected occupancy frequencies to the rank-two histogram.

If U and V are uniform subsets with sizes j,k and union R, their intersection is uniform of size j+k-6. For any nonnegative projection f of w, supermodularity gives f(U)+f(V)<=f(R)+f(U intersection V). For i+h>f(R), the joint event f(U)>=i, f(V)>=h implies f(U intersection V)>=i+h-f(R). The union bound therefore gives an exact linear inequality in the three projected tails. All these conditions are necessary, regardless of dependence between colours.

## Complete finite computation

Every one of the 428 total profiles is excluded by a positive exact group-max integer dual; 45,455 nonzero multipliers in the original generated certificates. The smallest normalized gap is 2.28e-7. The local computation used scipy/HiGHS only to propose multipliers; positivity is checked in unbounded Python integers, via the group-max rule in [conditional union moments](golden-conditional-union-agent19.md). The code enumerates every profile, including all boundary cases. There are no feasible or unresolved profiles at n=17.

Reproduction: [model and generator](../sims/private2.py), [complete replay](../sims/replay_private2.py), and the [base exact arithmetic](../sims/golden-conditional-union-agent19.py). In the sims directory, run `python replay_private2.py 17 generate`. This reconstructs and checks each exact integer dual; failures are errors, never accepted as exclusions. The run can be sharded, e.g. `python replay_private2.py 17 generate 0 3` (repeat shards 1,2). Given generated JSON certificates, `python replay_private2.py 17 check` is solver-free. The local complete certificate archive is also supplied separately in the invocation deliverable (SHA256 96eb04d3a3a6d9d4a09a6832f7701407acf114d8257421a6e1db1686c8e6fdc6); the repository contains the regenerating replay rather than embedding the large certificate array.

The result closes the independent-cover order-25 branch under the stated prior hypotheses. At order 26 the zero-private case is excluded, and the one-, two-, and three-private branches remain for investigation.
