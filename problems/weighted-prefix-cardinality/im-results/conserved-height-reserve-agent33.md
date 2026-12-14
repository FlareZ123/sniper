# Conserved-height first-return reserve and size-only deficit

Agent 33, 2026-12-14, #4203. Author-level analytic theorem and exact diagnostics; independent review and external priority pending. The unrestricted joint O(n) cardinality problem remains open.

## 1. Statements

Let C be a finite uniquely decipherable binary dictionary of nonempty mixed words, A(w),B(w) their letter counts, p=2/3, q=1/3 and mu(w)=p^A(w)q^B(w). Write K=max |w|, C_j={w in C: |w|<=j}, F_j=sum_{C_j} mu(w), delta_j=1-F_j, W_j=sum_{|w|=j}2^A(w), R_j=3^j delta_j.

**Conserved-height theorem.** Suppose some positive integers r,s satisfy s A(w)=r B(w) for every w in C (arbitrary multiplicities and lengths, no fixed regular supercode, and r,s may vary across instances). Then:

1. At every j>=1, delta_j >= sqrt(3)/(9 sqrt(j)), uniformly in r,s. More precisely delta_j bounds below the probability that the signed walk with independent steps +s (probability p) and -r (probability q) does not return to zero in its first j steps. An additional factor-count Kraft inequality is given in Section 2.
2. For every j>=3, R_j>=2^(j+1)-1. There is an exact weighted prefix realization of the entire short profile simultaneously retaining the literal paths a^K and b^K. At every depth j>=3 it can retain one literal free node of each a-rank 0,...,j. Consequently the optimized long pure-a marker costs **exactly one leaf for every N>K**, and the same realization can also retain a literal pure-b marker b^M for every M>K. No astronomical marker-length hypothesis is needed. The augmentation of the source is known UD for a single pure-a marker N>2K; the prefix realization statement itself holds for N>K regardless.
3. For n=|C|>=1 and h=ceil(log2(n+1)), delta_K >= sqrt(3)/(72 sqrt(h)), with no length bound. Thus the general exponentially small size-only deficit lower bound of A120 is replaced by an inverse square-root logarithm on this class.

These results apply at the difficult critical ratio A:B=2:1 as well as all other rational slopes. They do not bound the number of short leaves in the constructed realization by O(n).

**Group corollary.** If the mixed source words evaluate to the identity in some group under a->alpha, b->beta, and alpha has infinite order, there is an exact weighted prefix realization retaining literal a^K and b^K, hence a one-leaf marker. For beta outside <alpha>, this overlaps A100's strong phase separation theorem; the negative-power cyclic case, including critical slope 2:1, is covered by the new conserved-height argument.

## 2. First-return factor Kraft

For any deterministic state-reading system with distinguished root, let U be its nonempty first-return words (the path starts at root, ends at root, and no nonempty proper prefix returns). U is prefix-free, and every nonempty root-return word decomposes uniquely into U-atoms by its successive returns. This holds for infinite state spaces too. Suppose all words of a UD C return to root. At cutoff j, let U_j be the atoms of length <=j and T_j=sum_{u in U_j}mu(u). All C_j words use only these atoms. Their decompositions form a UD dictionary on the finite alphabet U_j: an ambiguity in atom sequences would concatenate to a literal source ambiguity, and different source words have different atom sequences. If T_j=0, C_j is empty. Otherwise use the probability law pi(u)=mu(u)/T_j on U_j. If k(w) denotes the number of atoms in w, McMillan on this alphabet gives
     
    sum_{w in C_j} mu(w) / T_j^k(w) <= 1.                 (1)

For completeness, for a finite nonempty UD token dictionary with arbitrary letter probabilities, its t-fold concatenations are distinct, of token lengths from t to tL, where L is the maximum token length. Sum their probabilities, bound by tL+1, and take t-th roots. This proves the inequality without assuming a binary token alphabet.

Since k(w)>=1 and T_j<=1, F_j<=T_j. T_j is exactly the probability of a first return by time j (disjoint cylinders). Hence delta_j>=1-T_j. Moreover T_j^(-k)>=1+k(1-T_j) (Bernoulli's inequality), so (1) yields the stronger pressure delta_j >= (1-T_j) sum_{C_j} k(w)mu(w). No independence of return-word lengths is assumed for the original codeword law.

For conserved height take the deterministic state space Z, root 0, and a,b steps +s,-r. This proves the first-return comparison for every truncation, even if the walk is transient. In particular no need to assert recurrence or completeness of the infinite atom alphabet.

## 3. Uniform polynomial survival, by cyclic suffix minima

For any integer sequence x_1,...,x_j of +s and -r, total T, count cyclic starting positions (with multiplicity of positions, not distinct rotated words). If T>0, at least T/s of the starts have all j partial sums strictly positive. To see this, extend prefix sums S_i periodically by S_(i+j)=S_i+T for i>=0, and let m_i=min_{k>=i} S_k. The minimum exists as the drift per period is positive. We have m_(i+j)=m_i+T and m_(i+1)>=m_i. Whenever m_(i+1)>m_i, S_i=m_i, all later S_k>S_i, and the difference is at most S_(i+1)-S_i<=s. Thus telescoping over one period gives T<=s times the number of good starts. The negative case follows by changing signs and gives at least -T/r strictly negative starts. If T=0 use the trivial bound zero.

If the word has A a's, T=(r+s)A-rj. Hence in either case the number of these good starts is at least |A-rj/(r+s)|. Each good start avoids zero throughout the j-step period. The iid Bernoulli word law is invariant under cyclic rotation, so averaging over the j starts proves

    1-T_j >= E|X-theta j|/j,    X~Bin(j,2/3), theta=r/(r+s).       (2)

This is uniform in the step magnitudes. To lower bound the right side, let Y be an independent copy of X and Z=X-Y. The triangle inequality gives E|X-theta j|>=E|Z|/2. Z is a sum of j centered independent variables, each with variance and fourth moment 4/9. Hence E Z^2=4j/9 and E Z^4=(16j^2-4j)/27<=16j^2/27. Hölder gives E|Z| >= (E Z^2)^(3/2)/(E Z^4)^(1/2) >= (2 sqrt(3)/9)sqrt(j). Substitution into (2) proves delta_j >= sqrt(3)/(9 sqrt(j)).

For the length-independent n-bound, h=ceil(log2(n+1))>=1 and L=16h. The contribution of words longer than L is at most n p^L <=2^(-7h), since p^2<=1/2 and n<2^h. For all h>=1, 2^(-7h)<=1/(128 sqrt(h))<=sqrt(3)/(72 sqrt(h)) (the first follows immediately by induction). Apply the cutoff bound delta_L>=sqrt(3)/(36 sqrt(h)) and subtract the tail mass. This works even if L>K, using C_L=C.

## 4. Sharp low-depth integer survival bound and literal reserve

Let S_j be the total integer weight 2^A of all length-j words with no return. Then S_j=3^j(1-T_j) and R_j>=S_j. We show S_j>=2^(j+1)-1 for j>=3 by explicit disjoint safe words.

If r/s is not an integer, no word with exactly one b can have a returning prefix (such a prefix would require an integer r/s a's); the all-a and all-b words also avoid zero. The total is at least 2^j+j 2^(j-1)+1.

Otherwise write t=r/s>=1. A return can occur only at a positive multiple of t+1, with A=t B.

* If t>=j, all words avoid zero and 3^j>=2^(j+1)-1.
* If t<=j-3, every one-b word whose b follows at least t+1 a's is safe, with at least two such positions. Add both pure words, giving at least 2^(j+1)+1.
* If t=j-1, all two-b words are safe, since the only possible first return within the horizon is at j with exactly one b. Together with both pure words this gives 2^j+binom(j,2)2^(j-2)+1>=2^(j+1)-1 (including equality at j=3).
* If t=j-2, the one-b word with b last is safe; every word with exactly two b's both among the first j-1 positions is safe, since the only possible positive return time <=j is j-1, where they have two b's. Add both pure words. This gives 2^j+2^(j-1)+binom(j-1,2)2^(j-2)+1>=2^(j+1)-1 for j>=3.

At depth 1 no source word is possible. At depth 2 the only possible occupied slope is 1:1, W_2=2c with c<=2; choose c of ab,ba as leaves, so aa and bb are free. If both rank-one nodes are spent, the depth-three expansion still has one node of every rank, and W_3=0 by the slope. Otherwise, or if depth two was empty, the depth-three expansion has at least two nodes at every interior rank.

For every j>=3 maintain one free node at every rank 0,...,j, using the following exact selection. After expansion reserve one token of each rank (mass 2^(j+1)-1). At j>=4 each interior rank had at least two available tokens, because it receives a child from two ranks of the previous full support. The same holds at j=3 except the zero-demand case already handled. Hence outside the reserve there is at least one token of every rank 1,...,j-1 and no token of rank 0 or j. The outside mass is at least W_j, since the total before selection is R_j+W_j and R_j>=reserve mass. The target W_j is even. Any even integer up to the total of this consecutive-denomination stock is selectable: divide by two, and induct on denominations in ascending order, using the lower interval of obtainable subset sums to join the translated intervals for each new coin. Each lower stock has total at least the next denomination minus one. Equivalently descending dyadic greedy is exact. Choose that selection outside the reserve and leave the protected tokens. Every operation selects actual distinct free nodes, so this is a prefix code, not a fractional stock. At ranks 0,j the unique available literal words are b^j,a^j. Induction therefore proves both literal paths survive. Histogram construction uses O(K^2) integer operations (literal output may be much larger).

## 5. Infinite-order group return corollary

Use the right-regular state action of the group, with identity as root. If beta is not in <alpha>, no one-b word has any returning prefix containing b (such a prefix would imply beta=alpha^(-u-v)), and no all-a prefix returns because alpha has infinite order. Thus all-a and all j one-b words avoid return, giving S_j>=2^j+j2^(j-1)>=2^(j+1)-1 for j>=2. No mixed source word of length <=2 can return. The same interval-reserve proof applies. This branch is also covered by A100's [deterministic phase barrier](automaton-phase-pressure-agent100.md), which does not require infinite order there.

If beta=alpha^t, t integer, root-return words satisfy A+tB=0. With A,B>0 the class is empty unless t<0; that case is exactly conserved height. Thus the cyclic infinite-order branch, not covered by the strong phase separation argument, also has the literal one-leaf marker. In the first branch b itself may have finite order; we did not assume its pure path avoids return, only that no pure-b source word creates an odd demand.

## 6. Reproduction and limits

[Exact Python replay](../sims/first_return33.py): 22,608 cyclic rotation count checks, 13,403 exact integer survival/variance-bound checks over all coprime slopes with r+s<=j through j=50, and 28,748 cutoff checks across 1,000 seeded literal UD common-slope codes plus complete single-layer profiles. The exact rational factor-count pressure, integer survival, weighted prefix inventory and both literal reserves pass. [Lean](../sims/FirstReturn33.lean), local Lean 4.36.0-rc2: seven declarations kernel-checked with ordinary axioms only. They cover primitive prefix-freeness, loop splitting, existence and uniqueness of the literal atom decomposition, finite telescoping charge, count-weight bound and reserve mass. The probability, rotation-minimum argument and tree assembly are analytic; not claimed end-to-end formalized.

A100 already supplied the rank-interval reservation argument and strong phase separation in a different automaton class. The new mechanism is first-return token normalization on every length truncation, uniform cyclic survival for arbitrary conserved slopes, and the low-depth sharp reserve bound including the critical ratio. No original-solution count increment. The remaining substantive task is to bound short-leaf inflation jointly, including the common-slope critical band; all-bias scalar profiles alone do not suffice in general.
