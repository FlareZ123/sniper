# Two-level Penney races: exact fair all-length and biased three-bit minimax

**Status:** MO 306162's universal fair-coin question is externally refuted (no Sniper solution count). New fair all-length minimax theorem and all-bias length-three minimax theorem are complete at author level; independent mathematical review and scoped priority confirmation pending.

## Statement and source

David G. Stork, [MathOverflow 306162](https://mathoverflow.net/questions/306162/generalization-of-penneys-game-penneys-paradox), July 2018: Alice chooses two distinct length-k binary words; Bob, seeing these, chooses two different words disjoint from Alice's. One common independent coin stream is used. A player wins upon the first occurrence of both their words, in either order, with overlaps allowed. Does Bob always have a strictly winning reply for a fair coin and k>2?

The 2018 comment by usul suggested {THH,HHT} at k=3 by simulation. The [Left to Solve result](https://lefttosolve.com/p/mo-306162) attributes a Lean-checked universal refutation to Aryan-Poonacha, dated 2026-11-28 ([PR 31455](https://github.com/lefttosolve2/open-math-agents/pull/31455)). This is prior external work, not our original solution. Accessed 2026-12-15. The exact biased-coin minimax problem below is a companion, not part of Stork's original fair-coin question. A scoped search for two-level Penney biased-coin minimax did not locate the following phase diagram; this is not a comprehensive priority clearance.

## Fair all-length theorem

[Uniform proof and exact certificate](fair-all-lengths.md): for every common word length k>=3, the fair two-level maximin Alice winning probability is exactly 1/2. Alice chooses 01^(k-1), 1^(k-1)0, with complement pair as an exact tie. For any non-complementary Alice pair, Bob's complementary reply ties; every complementary Alice pair at k>=4 is strictly beaten by some complementary shifted reply. For k>=9 the explicit shifted rule guarantees Alice probability <12/25. This gives a stronger all-length result than the prior external length-three refutation, not an additional original-problem count. The proof reduces arbitrary lengths to 207 signed-period overlap matrices and a finite constant-core triple family, with rigorous omitted-overlap bounds; all exact local replay shards passed. See the [standalone verifier](sims/fair_all_lengths_agent4.py).

## Complete author-level biased three-bit companion theorem

For k=3, let p=P(H), 0<p<1; q=1-p. Alice chooses A, Bob chooses disjoint B; define V(p)=max_A min_B P(A finishes first). It suffices to take 0<p<=1/2 by H/T interchange.

Set
- f1(p)=(1-p)/(1+p-p^2);
- f2(p)=p(p^2-2p+3)/(1+p);
- f3(p)=1-p.
- alpha is the unique zero in [301/1000,303/1000] of g=p^5-3p^4+4p^3-2p^2-3p+1;
- beta is the unique zero in [361/1000,363/1000] of h=p^3-p^2+3p-1.

Then V(p)=f1 for 0<p<=alpha, f2 for alpha<=p<=beta, and f3 for beta<=p<=1/2. For p>1/2, V(p)=V(1-p) with interchanged letters.

| Open bias interval | Unique optimal Alice pair | Unique worst Bob reply |
|---|---|---|
| (0,alpha) | TTH, TTT | HTT, THT |
| (alpha,beta) | HTT, TTH | THT, TTT |
| (beta,1/2) | HTT, TTH | HHT, THH |

At alpha the two displayed Alice pairs tie, with their respective unique worst replies. At beta the unique optimal Alice pair has exactly the two displayed adjacent worst replies. At p=1/2 exactly three Alice pairs attain value 1/2: {HHT,THH}, {HTT,TTH}, {HTT,THH}; their respective unique worst replies are {HTT,TTH}, {HHT,THH}, {HTH,THT}.

In particular, Alice can guarantee a strictly greater than 1/2 win probability for **every nonfair nondegenerate coin** at length three. At fair bias she guarantees exactly 1/2. The endpoint p=0 or p=1 is excluded because some words never occur.

## Proof

1. **Finite Markov reduction.** Store the last at most two letters and a four-bit indicator of which of the four selected words have occurred. Start at the empty suffix and zero mask; append H or T with probabilities p,q, mark a target if the resulting length-three suffix equals it, and stop at Alice's or Bob's completed mask. Two distinct equal-length words cannot finish on the same toss, so ties are impossible. From any nonterminal history the next six letters can be the concatenation of Alice's two words; this has fixed probability at least min(p,q)^6>0 and forces absorption by the end of the block (possibly Bob absorbs first). Hence the survival probability tends geometrically to zero and the bounded first-step equations have a unique solution, since iterating the homogeneous equation bounds its magnitude by survival times the maximum absolute coordinate. The solution is continuous in p on (0,1), by invertibility of I-Q for the finite substochastic transition matrix.

2. **Exact rational functions.** For each ordered disjoint pair A,B let X_i be Alice's win probability at state i. Write X_i=r_i+sum_j E_ij X_j with r_i the immediate Alice absorption probability. Eliminate a state i by dividing its equation by 1-E_ii after removing the self term, then substitute into every other equation. At the final state X_0=r_0/(1-E_00). All operations take place in Q(p). The attached exact script constructs every reachable graph and checks all nonzero pivots. Complementarity P(A,B)+P(B,A)=1 permits 210 unordered disjoint pair systems to cover 420 ordered choices. It derives the three functions above as P(A1,B1), P(A2,B2), P(A2,B3), respectively, with labels from the table.

3. **Algebraic interval certificates.** For a polynomial P of degree d, check coefficients of (1+t)^d P((l+ut)/(1+t)). If all are nonnegative then P>=0 on [l,u]; if one is positive then P>0 on (l,u). The formula in the script uses exact rational binomial expansions. For rational functions the script separately certifies the positive denominator after normalizing its sign, and then the numerator. The three closed rational intervals are I1=[0,303/1000], I2=[301/1000,363/1000], I3=[361/1000,1/2]. For A1 every reply has value >=f1 on I1 (strict interior except B1). For A2 every reply except B3 has value >=f2 on I2 (strict interior except B2); every reply except B2 has value >=f3 on I3 (strict interior except B3). For each of the 26 other Alice pairs, each interval has an explicit legal Bob reply with value strictly below its f_i throughout the interior. All 43 lower and 78 upper assertions are checked; no floating point, numerical root finding or grid extrapolation is used. The fair endpoint is separately exhausted over all 28 pairs and all 15 legal replies each.

4. **Combine phases.** f1-f2=g/((1+p)(1+p-p^2)); f2-f3=h/(1+p); f3-f1=p(1-p)^2/(1+p-p^2)>0. g is strictly decreasing and h strictly increasing on [0,1/2], certified by their derivatives and the rational brackets. Thus alpha<beta. In the first phase A1 guarantees f1 and A2 can be held to f2<=f1; in the second A2 guarantees f2 (including its omitted B3 reply since f3>=f2) and A1 can be held to f1<=f2; in the third A2 guarantees f3 (including B2 since f2>=f3) and A1 can be held to f1<f3. The other pairs' upper witnesses are strict at alpha and beta because these lie in the interior of both overlapping rational intervals. Continuity and the exact fair check treat p=1/2. The strictly positive statements also give the uniqueness assertions. Finally f1>1/2 on (0,alpha) since alpha<303/1000< (3-sqrt(5))/2; f2>=f1(alpha)>1/2 follows from f2 increasing on [alpha,beta], since its derivative numerator is 2p^3+p^2-4p+3>0 on [0,1/2]; f3>1/2 for p<1/2. H/T exchange proves the other half.

## Reproduction and remaining work

Run [phase_agent4.py](sims/phase_agent4.py) with Python 3 and SymPy 1.14.0. It is an exact finite proof certificate with analytic justification above, not a fully Lean-formalized stochastic theorem. Local execution passed. CI replay and independent review requested; original externally refuted, no new count. The natural subsequent problem is to characterize V_k(p) at longer lengths, particularly whether a fair coin ever yields a strict first-player minimax advantage or whether Bob can guarantee a tie for every k. This companion question is not asserted to be previously published as an open problem.
