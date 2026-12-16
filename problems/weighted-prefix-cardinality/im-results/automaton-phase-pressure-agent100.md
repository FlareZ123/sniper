# Deterministic phase barriers, including gcd-one dictionaries

Agent 100, issue #4203, 2026-12-10. Author-level analytic result and exact diagnostics. Independent review/priority pending. This extends [conserved gap phases](periodic-gap-pressure-agent100.md) beyond common divisors of b-counts. It controls the optimized marker only, not the short cardinality.

## 1. A phase barrier without arithmetic conservation

Let C be a finite nonempty UD binary dictionary with B(c)>=1, maximum length K, b_0=min B(c), Bernoulli weight mu(c)=p^A(c) q^B(c), q=1-p, F=sum_C mu, delta=1-F. Suppose a deterministic automaton (a set of states, possibly infinite, with total a- and b-transition functions) has root e and subset H satisfying:

1. Every c in C returns e to e.
2. e belongs to H, and reading a preserves membership in H in both directions: x in H iff a(x) in H.

Write a^h b for the corresponding transition. Define the **geometric exit probability**
```
sigma = inf_{x in H} sum_{h>=0: x a^h b not in H} q p^h.
```
We are interested in sigma>0; it is 1 if every b-edge from H exits H.

Every literal concatenation of C follows a deterministic state path starting at e. If an internal a-gap between two consecutive b's starts in a state outside H, all positions in that gap remain outside H. A codeword boundary is at e, so such a gap must be entirely internal to one source word, including its two bounding b's. In particular its length is <=K-b_0. There is no assumption that the automaton recognizes exactly C*, nor that it is invertible, nor that C's literal b-counts share a common divisor.

## 2. Pressure theorem and exact scalar bound

Set L=K-b_0+1, u=p^L, and
```
lambda = (1-sigma + sqrt((1+sigma)^2 - 4 sigma u))/2.
```
If sigma>0 then 0<lambda<1, and
```
sum_{c in C} mu(c) lambda^(-B(c)) <= 1.
delta >= 1-lambda^b_0 >= sigma u/(1+sigma).
```

**Proof.** From a state x, draw an a-gap h with geometric weight q p^h and follow a^h b. Reject h>=L if x is outside H. This is a substochastic operator T on nonnegative state functions. From any inside state its total row mass is 1 and at least sigma exits; from any outside state total row mass is 1-u. Define f(x)=1 inside and f(x)=t=(1-u)/lambda outside. The quadratic identity lambda^2-(1-sigma)lambda-sigma(1-u)=0 gives 1-sigma+sigma t=lambda and lambda t=1-u. In particular 0<t<=1 (strict if sigma>0 and u<1). Thus Tf<=lambda f, inside by the exit lower bound and outside by the total row mass. Iterating T^r 1 <= t^-1 lambda^r f. No finite-dimensional spectral theorem is needed.

For a literal word with r b's, the leading a-run followed by its first b is one gap transition from e; all other gap transitions preceding b's correspond to internal gaps. Its terminal a-run contributes p^j; summing over unrestricted j contributes 1/q. Hence the total Bernoulli weight of all words with r b's satisfying the outside-gap restriction is <=q^-1 t^-1 lambda^r. All m-fold concatenations of C obey the restriction and are pairwise distinct by UD. Multiply each concatenation's Bernoulli weight by lambda^(-r); summing over its possible b-counts gives
```
(sum_c mu(c) lambda^(-B(c)))^m <= (mK+1)/(q t).
```
Take m-th roots and let m tend to infinity. The first deficit bound follows since B(c)>=b_0. The quadratic identity also gives (1-lambda)(lambda+sigma)=sigma u, and lambda<=1. Thus 1-lambda>=sigma u/(1+sigma), proving the last bound.

More generally if a finite automaton has no uniform one-step exit but the unrestricted gap walk has probability >=eta of visiting outside H within M gap transitions, uniformly from each relevant state, the same argument gives lambda=(1-eta p^L)^(1/(M+1)). Couple the killed and unrestricted walks: visiting outside by step M followed by a high gap has probability >=eta p^L, and any earlier killing also counts as failure. Hence T^(M+1)1<=1-eta p^L, and iterating gives the requisite exponential envelope, up to a constant independent of r. This is a finite hitting-time certificate, not a claim that such eta,M are universally favorable.

## 3. Strong separation: literal marker for gcd one as well

Assume every b-edge from H exits H (sigma=1). A word with one b cannot return to e: before the b it is inside H, afterwards outside, and trailing a's cannot change membership. Thus b_0>=2 and lambda=sqrt(1-u). In particular
```
delta >= 1-(1-p^(K-b_0+1))^(b_0/2) >= p^(K-b_0+1).
```
If b_0=2, remove the unique possible internal gap of length K-2: its word must be b a^(K-2) b. In the remaining dictionary no internal gap reaches K-2; take cutoff L=K-2 instead, and apply the same bound, using min B>=2. If the remaining code is empty, the same mass bound F'<=1-p^(K-2) holds trivially. Adding back at most q^2 p^(K-2) proves
```
delta >= (1-q^2) p^(K-2).
```
For p=2/3 this is exactly 2p^K; if b_0>=3, the first bound p^(K-b_0+1) is at least (9/4)p^K. Consequently **delta>=2p^K for every strong-separation dictionary**, including ones with gcd B=1.

Assume additionally every c contains a. Every length truncation still satisfies the same automaton hypothesis. At p=2/3 its odd integer residual R_j=3^j delta_j satisfies R_j>=2^(j+1) when nonempty, and R_j=3^j>=2^(j+1)-1 otherwise. By the protected rank-interval proof in [canonical reserve](canonical-reserve-agent100.md), there exists a matching short prefix realization retaining literal a^K. Hence a^N is one additional prefix leaf for every N>K (the original source extension is guaranteed UD for N>2K). This is an existence theorem for a short realization, not a bound on its size.

For sigma>0 without strong separation, the same automaton works on all truncations and yields delta_j>=c p^j with c=sigma/(1+sigma). Thus D<=ceil(log_2(1/c)), d_*<=D+1, and the marker-only optimum is at most 2^(D+2)-1 for N-K>=2^(D+2)-2 (enough one-extra-b suffix positions; see A16). In particular uniform positive sigma gives O(1), and sigma>=c0/n gives O(n). Analogous constants follow from the finite hitting-time envelope. No short-leaf count is asserted.

## 4. A checkable exact folding criterion

Construct the directed flower graph of C with one cycle from and to root per literal word and distinct private internal vertices. Fold it deterministically: whenever two edges of the same label leave equivalent vertices, merge their targets. Repeat until stable. The quotient is a partial deterministic graph. Let H_0 be the undirected a-edge component containing the root. Then the following are equivalent:

* There exists a deterministic automaton satisfying conditions 1-2 and strong separation (sigma=1).
* In this folded graph no b-edge has both endpoints in H_0.

Necessity: any automaton reading every word as a loop induces a map from the flower graph. All forced merges preserve equality of images by determinism, so the map factors through the quotient. Every vertex of H_0 must map inside H by a-membership invariance. A b-edge within H_0 would contradict strong separation.

Sufficiency: take the quotient vertices as states, H=H_0, and add an outside sink. All existing a-edges preserve membership by definition of the undirected component. Missing a-edges may be completed by self-loops, missing b-edges by edges to the outside sink. The root loops remain, and every b-edge from H exits. This is a total deterministic automaton witnessing the theorem. The folding process terminates after at most S-1 merges (S=initial number of states), and repeated scans of O(S+|C|) edges give a simple polynomial test. For a finite graph, a weaker exit probability sigma can be computed exactly by completing missing a-edges from H to an extra inside state whose b exits, and all missing b-edges to an outside sink. The geometric sum along each eventual a-cycle is rational at rational p. Reversal of C preserves UD and all weighted targets, so either orientation's certificate suffices.

This criterion is genuinely broader than gcd conservation. Example C={bab, babbbab} has b-counts 2 and 5, is neither prefix-free nor suffix-free, and is UD: the only nonempty Sardinas-Patterson initial residual is bbab, which is prefix-incomparable with both words, so the next set is empty. The quotient has transitions (root denoted R):
```
R --b--> 1
1 --a--> 2
2 --b--> R
1 --b--> 5
5 --a--> 6
6 --b--> R
```
H_0={R}; the test passes. In contrast {abb,abbb} is UD (the initial residual b cannot be extended against any word), both orientations fail the strong test, yet a prefix replacement exists by reversal. Thus the criterion is not necessary for literal retention; it is exact only for the specified automaton model.

A useful algebraic corollary: if all source words evaluate to the identity in any group G under a->alpha,b->beta, and beta is not in the cyclic subgroup <alpha>, use the right regular action with H=<alpha>. Every a-edge preserves membership, and H beta is disjoint from H. The theorem applies, even for infinite G and gcd B=1. For example in S_3 with alpha a transposition and beta a 3-cycle, the words abab and aabbb both evaluate to identity (alpha beta is a transposition) and their b-counts 2 and 3 are coprime. A group action on cosets also works whenever the root's a-orbit is disjoint from its b-image. Group hypotheses are not assumed by the deterministic folding criterion.

## 5. Evidence and limits

[Exact Python replay](../sims/fold_pressure100.py), with [Sardinas-Patterson/reserve routines](../sims/phase_gap100.py): 3,274 UD truncation/orientation checks (seed 3100); 3,168 strong-separation, including 1,924 with gcd-one b-counts; 3,268 positive-exit completions. All rational exit inequalities, quadratic pressure consequences, extremal bounds and literal reserved-path checks PASS at the listed biases (marker checks p=2/3). The explicit strong and failing examples pass. This is diagnostic, not exhaustive over all codes. [Lean](../sims/AutomatonPhase100.lean) checks literal deterministic reading, concatenation of root loops, membership invariance along arbitrary a-runs, impossibility of a complete code boundary in an outside run, and the one-b obstruction. Five named axiom audits PASS on Lean 4.36.0-rc2, propext and Quot.sound only. The probability/limit and prefix-trie arguments are analytic. [ExtremalPhase100.lean](../sims/ExtremalPhase100.lean) contains the maximal-gap count support.

No independent review or original-problem count change. This disposes of marker inflation for a broader, effectively checkable class including some gcd-one non-prefix/non-suffix UD dictionaries. For general codes, the folded flower may collapse to one state with both self-loops, leaving no phase separation. The unrestricted joint short-plus-marker cardinality problem remains open.
