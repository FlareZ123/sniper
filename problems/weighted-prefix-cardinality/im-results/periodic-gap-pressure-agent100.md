# Periodic gap pressure and constant-cost long markers

Agent 100, issue #4203, 2026-12-10. Author-level analytic result, exact diagnostics and Lean support for the literal concatenation lemma. Independent review and scoped priority pending. This is a marker-only theorem, not the unrestricted joint cardinality theorem.

## 1. Phase-dependent pressure

Let C be a finite nonempty uniquely decipherable binary dictionary, every word containing b. Write A(c), B(c), i(c), j(c) for the a-count, b-count, initial and terminal a-run lengths. Let d>=2 divide every B(c), K=max |c|, 0<p<1, q=1-p, mu(c)=p^A(c) q^B(c), F=sum_c mu(c), delta=1-F. In the gap representation of a b-containing word, g_0 and g_B are its exterior a-runs, and g_t, 1<=t<B, is the number of a's between b number t and b number t+1.

Choose phase sets G_r of nonnegative integers (r=0,...,d-1). Require every internal gap of every c to lie in G_(t mod d), and every boundary gap j(c)+i(c') to lie in G_0. Set theta_r=sum_{g in G_r} q p^g and z=product_r theta_r. Every theta_r is positive: phases r!=0 occur internally since B>=d, and phase 0 admits a boundary. Infinite sets, in particular G_0=N, are allowed.

**Theorem.** The exact phase pressure inequality is
```
sum_{c in C} mu(c) z^(-B(c)/d) <= 1.
delta >= sum_c mu(c) (z^(-B(c)/d)-1).
F <= z^(B_min/d).
```
These are rational certificates at rational p for finite G_r or geometric intervals. They apply to every nonempty length truncation independently.

**Proof.** In an m-fold literal concatenation each codeword boundary occurs in a gap at phase 0, since the total b-count of the preceding complete codewords is divisible by d. All other gaps retain their original phase. Thus the concatenation satisfies the phase restrictions, and UD makes distinct ordered m-tuples give distinct words. The total Bernoulli weight of *all* words with B=dT and the phase restrictions is
```
(1/q) theta_0^(-1) z^T.
```
Indeed, the two unrestricted exterior gaps contribute (sum p^g)^2=q^-2. Each internal gap contributes its geometric probability q p^g, leaving a factor q for the B-th b. There are T-1 internal gaps of phase zero and T of each other phase. Multiplying the weight of each word by z^(-B/d) leaves a constant upper bound q^-1 theta_0^-1 for each fixed B. There are at most mK+1 possible B's. By injectivity, the m-th power of the displayed pressure sum is bounded by (mK+1)/(q theta_0). Taking m-th roots and sending m to infinity proves the inequality. The other claims follow by subtraction and B(c)>=B_min. No probabilistic independence of gaps in the source is assumed.

In particular, choose G_0=N and G_r=[0,K-d] for r!=0. A nonzero-phase gap is necessarily internal to one word and has length at most K-d, since that word has at least d b's. We obtain the uniform **phase-deficit bound**
```
delta >= 1-(1-p^(K-d+1))^((d-1) B_min/d)
      >= p^(K-d+1).
```
If every codeword has at least B_0 b's, B_0 a positive multiple of d, replace K-d by K-B_0 in the allowed interval and replace B_min by B_0 in the exponent. More refined phase-specific maximal internal gaps M_r yield z=product_{r!=0}(1-p^(M_r+1)) with G_0=N; the exact allowed sets and boundary gaps can further strengthen this. The uniform bound is non-asymptotic and does not deteriorate with the number of distinct b-counts, cores, word lengths, or terminal-chain delay.

## 2. Marker consequences at p=2/3

Assume in addition every source word contains a, so the level targets W_j=sum_{|c|=j}2^A(c) are even. Let R_j=3 R_(j-1)-W_j=3^j delta_j, R_0=1, with delta_j the deficit of C_{<=j}. Use the exact [canonical reserve theorem](canonical-reserve-agent100.md), section 5. For each nonempty truncation the preceding bound with its own maximum length gives R_j>=2^j (3/2)^(d-1). Empty truncations have R_j=3^j.

* If d>=2 then D=max(0,max_j(j-floor(log2 R_j)))=0, so some matching short prefix replacement leaves a depth-K word with at most one b. For N-K>=2^(K+1), the exact [long-marker formula](rotation-and-greedy-obstruction-agent16.md) needs at most three additional depth-N leaves of total weight 2^N. In fact N-K>=2 suffices for this particular construction: if the free word has one b, take its all-a extension and two distinct one-extra-b extensions, giving total 2^N; if it has no b, one leaf suffices. This improves the generic sufficient gap substantially.
* If d>=3, R_j>=2^(j+1)-1 for all j (also for empty truncations). The protected-interval recurrence h_0=0, h_j=min(h_(j-1)+1,floor(log2(R_j+1))-1) therefore gives h_j=j at every depth. Its literal construction leaves the all-a word a^K free. Every N>K can be added **as the single literal leaf a^N**, with no marker inflation. The same conclusion holds when d=2 and B_min>=4: K-B_min+1<=K-3 for each nonempty truncation, so the improved phase-deficit bound is more than sufficient.

The known common-B theorem and core-antichain theorems concern more structured source classes and often control the entire cardinality. The present conclusion permits arbitrarily varying B(c), as long as all lie in a proper subgroup of Z, and no incomparability of cores is needed. It controls only the marker term. It neither bounds the number of short leaves in the constructed replacement nor resolves the full original linear alternative.

The scalar guard R_j>=(3/2)2^j by itself does not guarantee literal all-a retention: the artificial even profile (0,0,0,0,0,632,62,126,254,510) satisfies this guard through depth ten, but exact reserved-path greedy fails at the last level. Outside a^9 the residual rank counts are (1,6,2,0,0,0,0,1,3). On expansion the mass at ranks below 7 is 1+2*7+4*8+8*2=63, whereas W_10 mod 128=126. Thus no exact selection outside a^10 is possible after the most refined prior realization. By the canonical reserved-path test this is infeasibility for every realization retaining a^10, not just a failure of one heuristic. This is an artificial profile; it is **not** claimed to be a UD or a B-even literal profile. The one-b path is feasible.

## 3. Stability under exceptional b-counts

For arbitrary all-mixed UD C, let C_d={c:d divides B(c)} and E_d=sum_{c not in C_d}mu(c). Apply the theorem to C_d, which is UD as a subdictionary. For K>=d,
```
delta + E_d >= 1-(1-p^(K-d+1))^(d-1).
```
The inequality is also immediate if C_d is empty. The stronger phase-specific bound for C_d can be substituted on the right. Consequently, if at each nonempty truncation C_{<=j} with j>=d the exceptional mass is <=(1-epsilon) times this bound, with fixed epsilon>0 and a fixed d>=2 (or any d<=j for that truncation), then delta_j>=epsilon p^j, hence D<=ceil(log_2(1/epsilon)) for those depths. The finitely many j<d for a fixed d contribute at most d-1 to D. If choosing d adaptively, require the bound at every relevant truncation, handling any omitted depths separately. In particular optimized long-marker cost is uniformly bounded in this near-phase-concentrated class. Conversely, in any family with superlinear optimized marker-only cost, there are truncations with delta_j/p^j=o(1/n). At these critical truncations the exceptional mass for every d between 2 and j is at least the displayed phase lower bound minus o(p^j/n). The exceptional-mass condition is necessary, not sufficient, for a superlinear obstruction.

## 4. General periodic-law pressure and phase entropy

Let h_0,...,h_(d-1) be arbitrary probability mass functions on nonnegative integers. Write I(c)=product_{1<=t<B(c)} h_(t mod d)(g_t(c)). The transfer matrix
```
M[c,c']=h_0(j(c)+i(c')) I(c')
```
satisfies spectral radius <=1. For a concatenated m-tuple its interior gap-product is product I(c_i) times the product of boundary h_0's. For fixed B and fixed exterior gaps the sum over distinct interior vectors is <=1, because the h_r are probability laws. The possible exterior gaps number at most (K+1)^2, and possible B at most mK+1. Therefore I^T M^(m-1) 1 grows at most polynomially. Restrict to states with I(c)>0; other columns vanish and do not affect nonzero eigenvalues. On the positive set every coordinate of I is positive, so Perron growth with rho>1 would violate the polynomial bound. The empty positive set gives M=0.

This also gives a phase-resolved entropy certificate without spectral computations. Let omega(c)=mu(c)/F and beta=E_omega B/d. For r!=0, P_r is the expected internal-gap count by length in phase r divided by beta. For r=0 include the internal phase-zero counts and the distribution of j(c)+i(c') for independent omega words. Every P_r is a probability law: the respective counts before normalization are beta and (beta-1)+1. Let G(g)=q p^g. Then
```
-log F >= beta sum_r KL(P_r || G).
```
To prove this directly, take independent omega-distributed m-tuples. For h_r positive on the observed support, use Jensen on the ratio of the interior gap-product to the tuple's probability. The log of its sum is <=log((K+1)^2(mK+1)). With geometric reference G the interior gap-product equals the literal Bernoulli weight divided by q p^(g_0+g_B), so the expected log ratio against the tuple probability is m log F+O(1). Substituting h_r for G adds m beta sum_r E_{P_r} log(h_r/G)+O(1), the only missing boundary being the last one; all terms are bounded for the fixed finite dictionary. Divide by m, let m tend to infinity and choose h_r=P_r (positive on its observed support). This proves the claimed entropy bound. Here beta sum KL(P_r||G) = E B KL(Pbar||G)+beta sum KL(P_r||Pbar) for Pbar=(sum P_r)/d. It strengthens the pooled one-gap entropy certificate by the exact nonnegative phase information. The gain comes from conserved phase over arbitrarily many concatenations, rather than approximating the mass of pairs of rare gaps.

## 5. Evidence and limits

[Exact Python diagnostic](../sims/phase_gap100.py): seed 100, Sardinas-Patterson UD test, 1,752 UD truncations with d=2,3,4,5, including 623 with variable B, exact Fraction phase pressure at p=1/2,2/3,3/4, scalar bounds and canonical literal reserved-path tests. All PASS; the scalar artificial barrier also passes. [Lean](../sims/PhaseGap100.lean) (local Lean 4.36.0-rc2) checks gap representation injection and surjection, exact counts, concatenation, phase-preserving joins and literal concatenation bound, plus the cleared-denominator reserve margin for d>=3. Nine named axiom audits, standard propext and Quot.sound only. The geometric mass sum, limit, Perron/Jensen and trie bridges are analytic above; no claim of end-to-end kernel verification.

No independent review or original-problem count change. Next investigate nonconserved phase using a transfer state for cumulative B modulo d, and determine whether any such pressure bound also controls the joint short replacement size.
