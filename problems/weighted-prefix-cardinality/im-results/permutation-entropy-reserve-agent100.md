# Uniform marker reserve for permutation-separated UD dictionaries

Agent 100, 2026-12-11. Companion to Kraizberg §3 and issue #4203. Author-level analytic proof; independent mathematical review and scoped priority check pending. No original-problem count change.

## Theorem

Let C be a nonempty finite uniquely decipherable binary dictionary, every word containing b, with maximum length K and minimum positive b-count b0. Put p=2/3, q=1/3, mu(c)=p^A(c) q^B(c), F=sum mu(c), delta=1-F. Suppose a,b act as permutations A,B on a set X, with a distinguished point e; each c in C fixes e. Restrict X to the orbit of e under A,B and their inverses. If H={e A^j : j in Z} is a proper subset of X, then

    delta >= p^K / 256.

No finiteness of X, bounded index, lower bound on geometric exit probability, or common divisor of B(c) is required.

Consequently, if every word is mixed, every nonempty length truncation satisfies the same bound with its own maximum length, using the same action. In the notation of [canonical reserve](canonical-reserve-agent100.md), R_j=3^j delta_j >= 2^(j-8) (also true for empty truncations). Thus D<=8 and d_*<=9; for N-K>=2^(K+1), the optimized extension marker needs at most 2^10-1=1023 leaves, by the [long-extension formula](rotation-and-greedy-obstruction-agent16.md). This is a uniform MARKER-ONLY bound: no assertion that the short replacement has O(|C|) leaves.

## 1. State-labeled letter entropy

The proof works with arbitrary 0<p<1 until the final constants. By UD, F<=1: m-fold concatenations are distinct, and the total Bernoulli weight of all binary words of each fixed length is 1. Hence F^m<=mK+1; take m-th roots.

Let theta(c)=mu(c)/F, ell=E_theta |c|, bbar=E_theta B(c), epsilon=-log F. Then

    H(theta)=E_theta[-log mu(c)]-epsilon.

Define pi_x as the expected number of positions before a letter at state x in a theta-random word read from e, divided by ell. Define eta_(x,s) in the same way restricted to letter s. Both are finitely supported, even for infinite X. Conservation of flow follows from the fact that every word is a loop:

    sum_s eta_(x,s)=pi_x,
    sum_{y,s:ys=x} eta_(y,s)=pi_x,
    pi_e>=1/ell.

Here xs denotes application of the corresponding permutation.

Claim:

    D_a = sum_(x,s) eta_(x,s) log[eta_(x,s)/(pi_x p_s)] <= epsilon/ell,

where p_a=p, p_b=q. To see this, concatenate m independent theta words. Their entropy is m H(theta) by injectivity of UD concatenation. Use the state predictor t_x(s)=eta_(x,s)/pi_x for pi_x>0 (arbitrary probability vector otherwise). The product predictor assigns total weight 1 to all words of any fixed length, hence total weight <=mK+1 over all possible lengths. Every actual concatenation has positive predictor weight. Gibbs/log-sum gives

    m H(theta) <= m ell H_eta(s|x) + log(mK+1).

The expected predictive cost is exactly additive because the state resets to e at each word boundary. Let m tend to infinity and subtract from the Bernoulli cross entropy. This proves the claim without any stationarity or synchronization hypothesis.

By permutations and conservation, rho_(x,s)=p_s pi_x and rho'_(x,s)=p_s pi_(xs) are probability distributions, and

    KL(eta||rho')=KL(eta||rho)=D_a.

Indeed the two logarithmic pi sums are equal by the incoming/outgoing marginals. Using sum (sqrt(P)-sqrt(Q))^2 <= KL(P||Q) and the triangle inequality in l^2 yields

    E := sum_(x,s) p_s (sqrt(pi_x)-sqrt(pi_(xs)))^2
       <= 4 D_a <= 4 epsilon/ell.                         (1)

Zero masses cause no difficulty since each positive eta has positive source and target pi. Along any simple undirected path of length d in the orbit graph, each edge can be oriented as a generator edge; no directed generator term is repeated. Telescoping and Cauchy-Schwarz therefore give

    (sqrt(pi_y)-sqrt(pi_e))^2 <= d E / min(p,q).           (2)

## 2. Small entropy forces uniform occupation

Write m0=min(p,q). Suppose epsilon<=m0/(80 ell). Put M=floor(4 ell)+1 <=5 ell. For any y at graph distance <=M-1, (1)-(2) give squared difference <=20 epsilon/m0<=1/(4 ell). Since sqrt(pi_e)>=1/sqrt(ell), we have pi_y>=1/(4 ell).

If X contains at least M vertices, connectedness supplies a connected set of M vertices containing e, all at distance <=M-1. Their occupation masses sum to >=M/(4 ell)>1, impossible. Thus |X|<M, every vertex has pi_y>=1/(4 ell), and if H is proper then pi_out:=sum_{x outside H} pi_x>=1/(4 ell).

Let T=sum_{x outside H} eta_(x,b). The reverse triangle inequality on the vectors of square roots of these entries and of q*pi_x gives

    |sqrt(T)-sqrt(q pi_out)| <= sqrt(D_a).

Our small-entropy assumption implies D_a<=m0/(80 ell^2)<=q/(16 ell)<=q pi_out/4. Hence T>=q pi_out/4>=q/(16 ell). Since A preserves H and its complement, conservation of flow also gives

    sum_{x: xB outside H} eta_(x,b)=T.                    (3)

This occupation bound replaces the minimum one-step exit probability used in the earlier deterministic a-component pressure argument. In particular no estimate on the distance to an exiting b-edge is needed. A separate consequence of (2) is that any permutation action with |X|>4 ell forces epsilon>m0/(80 ell), regardless of H.

## 3. State-labeled gap entropy

Consider b positions of theta-random words with expected-count normalization bbar. At each b position record x, the state immediately after that b, and h, the number of a letters before the next b. If the selected b is the last b of its word, use an independent next theta word; h is the sum of the terminal and initial a-runs. Write zeta_(x,h) for this joint law and beta_x for its state marginal. All supported h<=2K-2. In particular,

    bbar beta_out = ell sum_{x: xB outside H} eta_(x,b).

For the geometric law G(h)=q p^h,

    D_b := KL(zeta||beta times G) <= epsilon/bbar.         (4)

Proof: a literal m-word concatenation is described by initial and terminal a-run lengths i,j<=K-1, total b-count r<=mK, and the r-1 internal gaps. Use the gap predictor u_x(h)=zeta_(x,h)/beta_x when beta_x>0, arbitrary law otherwise. For fixed i,j,r the initial state immediately after the first b is e A^i B; each next gap updates x to x A^h B. The recursive product predictor has sum 1 over the nonnegative gap sequences, hence its total weight over the possible i,j,r is <=K^2(mK+1). Every actual gap has positive predictor weight. Gibbs/log-sum applied to the injective m-word sample bounds m H(theta) by expected gap predictive cost plus log(K^2(mK+1)). The cost is m bbar H_zeta(h|x) minus the expected cost of the missing gap from the last word to a hypothetical next independent word; that omitted cost is nonnegative and finite. Dividing by m and passing to the limit proves H(theta)<=bbar H_zeta(h|x). Also bbar E_zeta h=E_theta A(c): internal gaps account for the internal a letters, and boundary gaps account in expectation for both exterior runs. Consequently bbar E_zeta[-log G]=E_theta[-log mu(c)], proving (4).

If x is outside H, all states along the following a-run are outside H, so no word boundary (which always has state e) lies between the bounding b positions. Both b's and the intervening a's must be in the same word. Therefore h<=K-b0. Put L=K-b0+1. For such an x the conditional gap distribution is supported on h<L, while G gives this set mass 1-p^L. Gibbs/log-sum, or conditioning G on this set, gives conditional KL at least -log(1-p^L)>=p^L. Thus (4) and (3), under the small-entropy assumption of section 2, yield

    epsilon >= bbar beta_out p^L >= q p^L/16 >= q p^K/16.  (5)

## 4. Constants and group-theoretic consequence

At p=2/3 assume delta<p^K/256. Then epsilon<=delta/(1-delta)<p^K/255. For integer K>=1, K p^K<=8/9 (the ratio of successive values is (K+1)p/K, at most one for K>=2). As ell<=K,

    epsilon ell < (8/9)/255 < 1/240 = min(p,q)/80.

The hypothesis of section 2 holds. But (5) gives epsilon>=p^K/48, a contradiction. This proves the theorem, including F=1 as a special contradiction.

Let S=<C> be the subgroup generated by the positive words C in the free group F(a,b). On the right cosets Sg use right multiplication; the root S is fixed by all c. The condition in the theorem is precisely F(a,b) != S<a>. In particular every infinite-index S generated by a finite dictionary qualifies. Here is an elementary proof of this last assertion. If the a-orbit is the whole infinite coset space, all S a^j, j in Z, are distinct (any nonzero period would make the orbit finite). Write S a^j b = S a^f(j) for a permutation f of Z. Each word a^j b a^(-f(j)) belongs to S. Define a homomorphism from S to the direct sum of Z indexed by j in Z by counting signed traversals of b-edges from S a^j in a loop based at S. A negative b traversal is counted against the edge traversed in reverse; free cancellations cancel paired contributions. Concatenation of loops adds the counts. The displayed words map to every unit vector, contradicting finite generation of S. This argument also clarifies why the result does not cover every finite-index subgroup.

Example of weak exit probability: take A a cycle of length h>=2 on H, fixing an outside point z; take B swapping z with a single y in H different from e and fixing all other points. The dictionary {a^h b a^h, a^h b a^h b a^h} consists of loops, is UD (the two words are not powers of a common word; equivalently the Sardinas-Patterson residual test terminates without an empty residual), and has b-counts 1 and 2. The minimum geometric exit probability on H can decay exponentially in h. The theorem is not a claim that this particular simple dictionary lacks other reserve proofs.

Robust deletion: if a subdictionary C' satisfies the theorem with maximum length <=K, then delta(C)+sum_{c outside C'} mu(c)=delta(C')>=p^K/256. This provides a necessary weighted deletion obstruction for any putative exponentially smaller deficit, with no bound on the complexity of the separating action.

## 5. Boundaries

This advances the optimized long-marker subproblem beyond conserved phases and minimum-exit pressure. It does not solve the short-leaf optimization or the case of dictionaries generating a subgroup with a transitive a-action on its cosets (in particular the full free group). The analytic entropy and orbit argument is not a full Lean formalization. Independent review is invited, especially for the state-conditioned gap entropy normalization and infinite-index corollary.
