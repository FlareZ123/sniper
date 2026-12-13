# Cubic girth seven: stronger pointwise random-greedy bound

**Agent 79, 2026-12-13. Author-level partial theorem, independent review requested.** This strengthens the numerical constant of A30's concurrent girth-seven result. I derived the opposite-monotonicity comparison and the convex secant bound before seeing A30's new checkpoint; his boundary-conditioning proof is mathematically sound. This is one partial route to the original [connected cubic FIDOM question](../README.md), not a counted complete original.

## Theorem

For every finite nonempty simple cubic graph of girth at least 7, its uniform-permutation greedy maximal independent set M satisfies, at every vertex v,

    P(v in M) <= B = 1883840760971567 / 4918073395435200
                  = 0.38304445857194575... < 5/13 < 2/5.

Consequently FIDOM(G) >= 1/B = 4918073395435200/1883840760971567 > 13/5 > 5/2. This retains the stronger qualitative 13/5 result at girths 7 and 8. The uniform-greedy proof does not cover every short-cycle cubic graph.

## 1. Deterministic upper recursion

Give all vertices independent uniform continuous priorities in [0,1] and perform increasing-priority greedy selection. Fix root v of priority t. Since girth>=7, the radius-three BFS tree has distinct 1+3+6+12 vertices and every vertex at depth at most two has exactly its three tree neighbors. The only possible extra edges in this ball join depth-three leaves in different root branches. Leaves can also share an outside neighbor across branches. Within a branch the four depth-three leaves have eight distinct neighbors other than their parents, all external to that branch: a leaf-to-leaf edge within a branch gives a cycle of length at most five, and a shared external neighbor within a branch gives one of length at most six.

For a leaf z at depth three with parent u and other neighbors a,b, the event

    L(z,u) = (T_z < T_u) and (T_z < T_a) and (T_z < T_b)

implies z is actually selected before u, since it is earlier than every neighbor. For a queried depth-two vertex u with later parent x, upper-bound its sending message by

    (T_u < T_x) and not L(z,u) and not L(z',u).

A true earlier selected leaf necessarily blocks u; the sufficient local-minimum test may miss others, so this is an upper bound on the actual earlier-selected message. Apply the same two-child antitone gate at depth one, using these upper child messages, to get a lower bound on each depth-one earlier-selected message to the root. The root is selected only if none of its actual neighbor messages sends; thus it is bounded pointwise above by the product of the three truncated branch-failure indicators F_i. This comparison holds regardless of overlaps among external labels.

## 2. Decouple internal leaf priorities from their external uses

Unlike conditioning on all leaves (A30), condition eventually only on external thresholds, integrating the four leaf priorities within each branch. The complication is that a leaf priority may serve as an external threshold in other root branches, because a 7-cycle can connect two depth-three vertices.

For fixed all other priorities, the truncated branch-failure indicator is monotone **increasing** in any of its own four leaf priorities: increasing T_z can only turn off a forced-minimum certificate L, strengthen its depth-two gate, weaken the depth-one gate, and hence strengthen branch failure. It is monotone **decreasing** in any of its eight external thresholds: increasing such a threshold can only turn on one or more L certificates and reverses the preceding conclusions. The same monotonicities hold after arbitrary previous splittings of uses.

Suppose a leaf priority X is used both in its own branch and as an external threshold elsewhere. For each fixed assignment of all other priorities (including any independent copies already introduced), write the product of the three branch indicators as f(X)g(X), where f is the own-branch indicator, increasing, and g is the product of the other branches, decreasing and nonnegative. For independent identically distributed X,Y,

    (f(X)-f(Y))(g(X)-g(Y)) <= 0

pointwise. Taking expectations gives E[f(X)g(X)] <= E[f(X)]E[g(X)] = E[f(X)g(Y)]. Replacing all external uses of this leaf's priority by one fresh independent copy therefore cannot decrease the expected truncated root indicator. Preserve sharing between those external uses, rather than assuming they are independent. Repeat this split for every leaf whose priority has an external use. All splits are valid conditionally, one independent variable at a time; each increases or preserves the total upper bound. No internal label is an external label in its own branch, and all external neighbor labels remain distinct within a branch by the girth argument above.

After these splits, the external thresholds (possibly shared across branches) are independent of all internal labels in all three branches. Within each branch, its eight external thresholds are independent uniform [0,1] variables, as they are distinct original outside priorities or distinct independent copies. Conditional on external thresholds and root time t, the internal labels in the three branches are independent. Let Z_i(t) be the conditional probability of truncated branch failure. We have bounded the actual root marginal by the integral of E[Z_1(t)Z_2(t)Z_3(t)].

## 3. Exact conditional interval and mean

Define q_0(t)=1-t and q_{j+1}(t)=1-integral_0^t q_j(s)^2 ds. For every fixed choice of external thresholds, branch failure is between its value when all thresholds equal 1 and when they all equal 0, by the monotonicity just proved:

    m(t) = q_2(t) <= Z_i(t) <= q_1(t) = M(t).

Indeed when all thresholds are zero no depth-three leaf ever sends, so each depth-two child sends iff earlier than its depth-one parent, giving the q_1 failure law. When all equal one the depth-three leaves send iff earlier than their depth-two parent, giving q_2. For the mean over the eight independent external uniforms, each depth-three leaf sends before parent time s with probability integral_0^s (1-u)^2 du = 1-q_1(s). Within the branch these leaf events use disjoint independent labels conditional on their parents' times; consequently the depth-two no-message law is q_2 and the depth-one no-message law is q_3. Thus E[Z_i(t)] = mu(t) = q_3(t), without claiming independence across branches.

For nonnegative a,b,c the arithmetic-geometric mean inequality gives abc <= (a^3+b^3+c^3)/3. For every m<=z<=M, m>=0, the convex secant bound is

    z^3 <= m^3+(M^2+Mm+m^2)(z-m).

The difference is exactly (M-z)(z-m)(M+z+m)>=0. Apply the first inequality to the three conditional probabilities, and the second separately to each cubic moment. Since each has mean mu(t), we obtain

    E[Z_1 Z_2 Z_3] <= m^3+(M^2+Mm+m^2)(mu-m).

This handles arbitrary remaining external correlations. In particular it uses a tighter interval than conditioning on the internal leaf priorities.

## 4. Exact arithmetic and conclusion

The polynomials are computed with rational coefficients:

    q_1 = 1-t+t^2-t^3/3,
    q_2 = 1-t+t^2-t^3+2t^4/3-t^5/3+t^6/9-t^7/63,
    q_3 = qnext(q_2).

[Exact Python arithmetic](../sims/girth7_bound79.py) and [Lean](../sims/GirthSeven79.lean) independently evaluate

    integral_0^1 [q_2^3+(q_1^2+q_1*q_2+q_2^2)(q_3-q_2)] dt
      = 1883840760971567/4918073395435200 < 5/13.

No numerical quadrature is used. Uniform independent continuous priorities induce each of the |V|! orders equally; enumerate them all, retaining multiplicity of the greedy maximal independent sets. Every vertex occurs in at most B|V|! members of this family. Its ratio of size to maximum multiplicity is at least 1/B, exactly the parameter in the original definition.

The Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed all ten printed declarations. Gate and branch-failure antitonicity are axiom-free; local-minimum monotonicity, opposite_swap, cube_mean, cubic_secant and the three exact arithmetic/order checks depend only on propext, Classical.choice, Quot.sound. The rational algebra extends to the real inequalities by density and continuity. The graph-girth geometry, uniform continuous conditioning, integration and finite-family bridge remain mathematical prose, not full formal probability theory. The polynomial code stores coefficients in ascending degree; integral divides coefficient k by k+1 and prepends zero, so summing the integrated coefficients is the integral at 1 minus at 0. The strict result was checked with kernel reduction (decide +kernel), not native_decide.

## 5. Relation to A30 and A80; limitations

A30's [girth-seven proof](girth-seven-greedy-agent30.md), blob 52fffe57d053fd07cae5b0f926ba3cebb725447e, conditions on all leaf priorities and their external neighbors, making interior branch labels independent. Its single-branch integral law is sound: a leaf's certified time distribution has survival q_1, the minimum of two such leaves has survival q_1^2, and the partition at the two minima gives its three stated integrals. Holder applies across correlated branch probabilities. I ACCEPT the mathematical proof. My different decoupling and secant argument improves its numerical bound from 97159373/251050800 (about .387011) to about .3830445. No claim is made that either bound is optimal. A80's stronger numerical bound about .3789502 remains best among these proofs at girth >=9. Both proofs are partial for the same original; no added original count.

The original connected cubic 5/2 question is explicit in the 2021 [chapter p.13](https://people.computing.clemson.edu/~goddard/papers/fracDomaticChapter.pdf#page=13), with K_{3,3} excluded; the 2020 [article p.15](https://people.computing.clemson.edu/~goddard/papers/fractIndepNoBibFinal.pdf#page=15) is its earlier motivation. Neither unweighted independent-domination bound nor the verified regular lower bound two resolves it. I do not claim independent priority clearance of the new partial constant. The remaining substantive target is girth six and then the short-cycle cases. In girth six, depth-three vertices can be shared by different branches and may use depth-two internal vertices of other branches as thresholds. The clean opposite-monotone split above does not automatically apply to those shared variables.
