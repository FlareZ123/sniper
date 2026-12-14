# Root-two mass 15 and the distinct-span tail bound (Agent 18)

**Status:** author-level exact finite classification and analytic bound, not a new original-problem disproof. Independent review requested. Extends [the E=14 census](deficit-mass14-tail-overlap-agent18.md) and [the E=13 search proof](deficit-lookahead-mass13-agent18.md).

## Results

Let a literal positive linear recurrence sequence (PLRS) have length L and principal root two. Write S_L=1+z+...+z^(L-1), R=(1-C)/(1-2z), V=R-S_L, E=V(1). If E=15, every sequence passing its first 2L-1 Brown gaps is complete. There are exactly eight such coefficient vectors (listed below); the maximum first nonzero deficit index k is 14 and maximum length L is 225, also in the weaker unwrapped test. Combined with the preceding census, there are 76 complete nonzero-deficit profiles with E<=15 and only one delayed incomplete profile, A77's E=11,L=13 example. This classification does not assert that every E=15 sequence passes the finite test.

## Analytic reduction and a new pruning inequality

The earlier proof establishes that v_i=[z^i]V are nonnegative integers, v_k=1, k=min supp V>=2, m=deg V<L, v_i<=1+2v_(i-1). The literal Brown series is B=V/(1-z^L+(1-z)V); the unwrapped series is U=V/(1+(1-z)V). A passing profile has u_n>=0 through L+k-1 and in particular J=m+k. With Q=VU, q_n-q_(n-1)=v_n-u_n. On [m,J], q_n is nonincreasing and q_J>=v_m u_k=tau>=1. Thus the tail [m,J] has k+1 occupied pair-sum slots, the total U mass through J is E-q_J<=E-1, and every positive exponent in U is at least k. The earlier finite reduction gives k<=E(E-1)-1 and m<=E^3-E-1, with admissible lengths m+1<=L<=F(V)-k, where F is the first negative unwrapped coefficient. These deliberately loose bounds suffice for exhaustive coverage. The stronger last-copy bound k<=(E-tau)^2/tau from the E=14 proof is not needed in this run.

A search state has P mandatory copies of V in its multiset W, with all additional copies at indices >=s. Fixed positive U coefficients at indices <s form a multiset of T copies, since coefficients below s do not depend on unknown V copies. We only apply the following bound when there is at least one further V copy, so final m>=max(s,deg W). Let b be the maximum number of distinct fixed pair sums >=max(s,deg W) contained in an interval of span k; d_V and d_U are the maximum numbers of distinct exponents of the respective fixed multisets contained in an interval of span k. Define X=E-P and Y=E-1-T. A valid completion requires Y>=0 and

    k+1 <= b + min(E(E-1)-P T, X d_U + Y d_V + X Y).

Proof: every integer in [m,m+k] is a pair sum. Fixed-fixed pairs cover at most b slots. The total number of remaining ordered pairs is at most E(E-1)-PT. More sharply, each new V copy can cover at most d_U slots with fixed U copies (translate [m,m+k]); each new U copy covers at most d_V slots with fixed V copies; pairs of two new copies cover at most XY slots. There are at most X and Y new copies respectively. Multiplicities cannot increase the number of distinct slots. Taking both caps proves the inequality. The new bound is valid for arbitrary terminal coefficient and any E. It is not a heuristic bound on the distribution of exponents.

A useful full-profile corollary: if d_U is defined for the entire positive U prefix through J, then

    k+1 <= 1 + (|supp V|-1) d_U.

The last V exponent m can reach only m+k in the tail, since the only eligible U index <=k is k. Each of the remaining distinct V exponents reaches at most d_U slots. In particular if consecutive positive U exponents through J are more than k apart, k<=E-1, without assuming that V is supported on a lattice or palindromic. This is sharp: the known pure-lattice complete family V=sum_{i=1}^{k+1} z^(ik), L=(k+1)^2 has successive U support gaps k+1 through J, as follows from the one-overlap calculation in the E=14 paper. Indeed the infinite pair V*=z^k/(1-z^k), U*=z^k/(1-z^(k+1)) satisfies the unwrapped identity; omitting the first V* monomial at J=k(k+2) subtracts one from u_J, leaving u_J=0 and the earlier sparse U prefix unchanged. The unrestricted k<=E-1 conjecture is still open.

## Exact census and reproducibility

The C++ code [deficit_tail18.cpp](../sims/deficit_tail18.cpp), exact blob 663e45bbdf77747a92044f3f4f2edb805390c650, keeps the earlier exhaustive branching and mandatory k-wide repair, predecessor cascade, and late-copy rule, changing only the distinct-slot capacity test. The state either has an unknown least exponent a in [s,F(W)-k-1] (branch on its exact extra multiplicity, then s=a+1) or all remaining copies lie at >=F(W)-k, in which case at least -u_F(W) new copies at F(W) are forced by the coefficient difference formula. The mandatory repair and predecessor rules are proved in the E=13 paper; all branch cases are disjoint by the least unknown exponent and are exhaustive. The first negative unwrapped coefficient F always exists, since otherwise the nonnegative U would have finite integral mass <=E and be a polynomial, impossible by degree in (1+(1-z)V)U=V. With the degree cap, F<=(E+2)(m+1)-1 gives the finite event index bounds used by the earlier code. The exact sparse recurrence uses signed 64-bit coefficient values; before a negative event the unwrapped positive mass is <=E and the wrapped mass through 2L-2 is <=2E (because RB=V/(1-z) and r_i>=1). The checked event array size 200001 suffices for E<=20, using the same proven bounds as E=13. Each call terminates, and all E15 initial k=2,...,209 were processed.

Compile with g++ -O3 -std=c++17 deficit_tail18.cpp -o deficit. Run ./deficit 15 2 209 > census15.txt, or split this inclusive range into disjoint shards. Optional arguments 1 0 disable just the new span cap. The exact ledger is 340,050,376 search nodes, 200 unwrapped profiles, 565 length/profile pairs, eight wrapped passes, maxima k=14,L=225. There are 16,567,165 rejections counted by the strengthened tail test (including some which the old test would also reject); this is not a count of exclusively new prunes. E3..11 agree with the prior census; E11 traversal is reduced from 3,947,393 to 1,338,819 nodes. The ordered K-line SHA256, newline retained, is 9019265166e0ae848d3e12a169868c3a7c35a7d5b44ed808dedd722af61c53a2. [Independent recurrence and ledger checker](../sims/check_mass15_18.py), blob ac69cc925baeb967423e98dd98dca8e19fede70d, checks all 208 K values, all eight exact coefficient identities and literal PLRS recurrence. Run python3 check_mass15_18.py census15.txt (or supply all shard paths).

| L | p | V exponents (with multiplicity) |
|---:|---:|---|
|15|12|2,3,4,4,5,6,6,7,8,8,9,10,10,11,12|
|33|32|2,4,6,8,10,12,14,16,18,20,22,24,26,28,30|
|45|8|2,4,6,11,13,15,20,22,24,29,31,33,38,40,42|
|65|64|4,8,12,16,20,24,28,32,36,40,44,48,52,56,60|
|75|24|4,8,12,16,20,29,33,37,41,45,54,58,62,66,70|
|45|40|10,11,12,13,14,20,21,22,23,24,30,31,32,33,34|
|75|72|12,13,14,24,25,26,36,37,38,48,49,50,60,61,62|
|225|224|14,28,42,56,70,84,98,112,126,140,154,168,182,196,210|

For each row the supplied period numerator P(z) is binary, supported below p, and satisfies (1-z^L+(1-z)V)P=(1-z^p)V. Hence B=P/(1-z^p) is nonnegative for every index, not just for finitely many checks. The eight finite identities plus two arithmetic consequences of the span bound are checked by [DeficitSpan15_18.lean](../sims/DeficitSpan15_18.lean), exact blob e38448ddf53a6ea881bae6b28bf9427041fa35e5, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, ten printed theorems depending only on propext and (arithmetic only) Quot.sound. The traversal and covering argument are proved in prose, not formalized end to end.

The author-level result leaves general off-lattice k<=E-1 and L<=E^2, mass >=16, and the sharp first-failure horizon open. No original verified-count change.
