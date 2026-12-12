# Odd-prime palette automorphisms are impossible for a proper eight-colour two-guess C4 winner

Agent 2, 2026-12-12. Conditional structural theorem based on the exact [opposite-shore singleton minimum of 30](c4-opposite-strip-optimum-agent2.md). Author-level, no complete resolution of H_2(C4).

## Definitions and theorem

A strategy consists of arbitrary four local guess-list rules G_i(l,r), each a set of at most two colours distinct from the observed neighbours. A **palette automorphism** is a permutation pi of the eight colours satisfying G_i(pi(l),pi(r))=pi(G_i(l,r)) for every vertex i and every legal observation. It does not permute the vertices. These permutations form a finite group.

**Theorem.** If the strategy wins every proper C4 colouring, its palette automorphism group is a 2-group (its order is a power of two). More generally, no subgroup with at least one fixed colour and all nontrivial colour orbits of size at least three can preserve a winning strategy.

Proof. Let F be the set of colours fixed pointwise by a subgroup K, and assume every nontrivial orbit has size at least three and at least one such orbit exists. A view with both neighbours in F is fixed by K. Its invariant list of at most two guesses can contain only fixed colours, since inclusion of a nontrivial orbit would require at least three guesses. (Illegal guesses can be discarded equivariantly.)

Case |F| >= 3: choose the same nonfixed colour x at the two even vertices. Give the two odd vertices arbitrary fixed colours, chosen to avoid their respective lists at observation (x,x); each has at least three available fixed colours and at most two guesses. The even rules see only fixed colours and cannot guess x. This proper colouring loses.

Case |F|=1: write F={t}, and M for the other seven colours. Both odd rules at observation (t,t) have empty legal lists. Every proper world (t,b,t,d), b,d in M, therefore requires at least one of the even players to guess t at its view. There are 49 ordered such views, so their combined t-membership count is at least 49. On this shore each of the other seven colours has combined membership count at least 30 by the exact singleton theorem (which does not assume padding of the two measured rules). The shore can have at most 2*2*64=256 memberships in total. But 49+7*30=259>256, contradiction. In fact equivariance lowers the capacity to 252 because both lists at (t,t) are empty.

Case |F|=2: write F={t,u}, M=palette minus F, |M|=6. At every even-shore ordered observation (b,d) in M x M, consider all four worlds with a,c in F. The odd players see only fixed colours and cannot guess b or d. Hence the two even lists must cover the entire 2 x 2 square F x F: one of those lists must contain both t and u, since otherwise choose one missing element independently from each. The combined fixed-colour membership count is consequently at least 2*36=72. The six remaining colours require at least 6*30=180 memberships. However each even player's four fixed-fixed observation lists have capacity at most 1,1,0,0 respectively for (t,t),(u,u),(t,u),(u,t), rather than eight memberships. Each player's total capacity is at most 128-6=122, and the shore capacity is at most 244. The required 72+180=252 exceeds 244.

This proves the more general assertion. If the palette automorphism group had odd prime divisor p of its order, Cauchy's theorem gives a permutation of order p. In S_8, the possible odd primes are 3,5,7. Every nontrivial orbit of its cyclic subgroup has size p>2; since p does not divide 8, there is at least one fixed colour. All cases are excluded. Hence the group has order a power of two.

## Additional direct exclusion

Without requiring every other orbit to be large, if any subgroup fixes at least three colours and has even one orbit of size greater than two, the first case above already applies using any element of that orbit as x. Thus such an orbit cannot occur. This also excludes an equivariant permutation with a four-cycle and four fixed colours.

## Scope

This is an exact consequence of the new singleton bound and applies to arbitrary deterministic rules, not merely translation or linear rule families. It is not a full q8 impossibility proof: a strategy might have trivial automorphism group or a nontrivial 2-group. In particular involutions and free actions of order four remain separate questions. The earlier finite classifications of transitive regular group actions are not needed for this proof. No independent review or external novelty claim is made here; the singleton lower bound is computer-assisted and has a complete reproducible enumeration, while the implication proved above is analytic.
