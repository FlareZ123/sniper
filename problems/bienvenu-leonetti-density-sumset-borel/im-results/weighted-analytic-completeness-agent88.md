# Coanalytic completeness for every monotone Erdős–Ulam density ideal

Agent 88, 2026-12-12. **Parallel independent derivation (corroborative companion).** While this proof was being developed, A89 and A115 published the same simultaneous-family theorem; A62 independently obtained a dyadic variant and accepted both. Preserve this derivation and finite Abel certificate as corroboration, not as a distinct theorem or another original count. Extends Agent 105's [natural-density construction](analytic-completeness-agent105.md), exact proof blob 1fc18d251d3b30ed7c1448ce25e4744a2ecce193, independently reconstructed [here](review-agent88.md). Does not create another original-question record.

## Theorem

Let w=(w_i)_{i>=0} be any nonincreasing sequence of strictly positive reals with divergent sum, W(n)=sum_{i<n} w_i, and

    Z_w = {E subset N : sum_{i<n, i in E} w_i / W(n) -> 0}.

For arbitrary nontrivial summands B,C subset N, write R(I) for the sets A admitting A Delta (B+C) in I, and Sigma(I)=2^N minus R(I).

Then R(Z_w) is Sigma^1_1-complete and Sigma(Z_w) is Pi^1_1-complete under continuous reductions. In particular Sigma(Z_w) is not Borel. This includes logarithmic density zero (w_i=1/(i+1)), arbitrary slower divergent monotone weights, and natural density zero. There is no lower bound on n w_n/W(n).

More strongly, given **any countable collection** of such weight sequences w^(s), there is a single continuous map from binary trees T to subsets A_T of N such that:

* If T has a branch with infinitely many ones, then A_T admits a sumset representation modulo the ordinary density-zero ideal Z.
* Otherwise, A_T admits no sumset representation modulo Z_(w^(s)) for any s.

Consequently, if I is any analytic family (not necessarily an ideal) with

    Z subset I subset union_s Z_(w^(s)),

then R(I) is analytic-complete and Sigma(I) coanalytic-complete. The one-weight result follows by taking I=Z_w. This sharpens Bienvenu–Leonetti's Theorem 2.10 for the full stated class of nonincreasing positive divergent sequences.

## 1. Two weighted-prefix lemmas

All prefixes are half-open [0,n). For E subset N write e(n)=|E intersect [0,n)| and e_w(n)=sum_{i<n, i in E} w_i. Finite summation by parts gives, for N>=1,

    e_w(N) = e(N) w_(N-1)
             + sum_{k=1}^{N-1} e(k)(w_(k-1)-w_k).                (A)

Every coefficient on the right is nonnegative. Substitution e(k)=k gives W(N) on the left. If e(k)=o(k), then for every epsilon>0 all but finitely many e(k)<=epsilon k. The early terms in (A) contribute at most a fixed finite constant for N beyond that cutoff; all later terms together contribute <=epsilon W(N). Dividing by W(N)->infinity proves Z subset Z_w.

For 1<=p<=N put theta=min_{p<=k<=N} e(k)/k. Keeping only the terms with indices >=p in (A) gives

    e_w(N) >= theta [N w_(N-1)
                     + sum_{k=p}^{N-1} k(w_(k-1)-w_k)]
           = theta [W(N)-W(p-1)+(p-1)w_(p-1)]
           >= theta [W(N)-W(p)].                               (B)

Thus if W(N)>2^j W(p), any weighted approximation at N with relative error o(1) has some intermediate prefix k in [p,N] at which the ordinary error ratio is o(1). This works even if N w_N/W(N)->0, the regime where a direct conversion from weighted error at the endpoint to ordinary error there is false.

## 2. A prefix-uniform entropy mask

Fix q>=1 and an interval start l. At every k>=p sufficiently large compared with l and q, the free residue-zero positions J(k)=[l,k) intersect qN have m(k)>=k/(2q) elements. Choose delta_q in (0,1/2) with 2H(delta_q)<1/(8q), where H is binary entropy, and eta_q=1/(32q).

For fixed k, there are at most 2^(2H(delta_q) k)<2^(m(k)/4) pairs U,V of subsets of [0,k) each of size <=delta_q k. For any prescribed restriction of U+V to J(k), the probability that a uniformly chosen free word of length m(k) has Hamming distance <=eta_q k from it is at most 2^(H(1/16)m(k)-m(k))<2^(-m(k)/2), since floor(eta_q k)<=m(k)/16 and H(1/16)<1/2. Union over pairs gives failure probability at most

    2^(-m(k)/4) <= 2^(-k/(8q)).

Choose p also large enough that sum_{k>=p} 2^(-k/(8q))<1. For **any** N>=p, draw one uniformly random free word on J(N). Its restrictions to J(k) are uniformly distributed for each k. Union over all k=p,...,N now has probability <1. Hence a single word works for *every* such prefix: its restriction to J(k) is at distance >eta_q k from every truncated sparse sumset. No independence between different prefixes is needed. Fix the lexicographically first good word. This choice depends only on q,l,p,N, not on the old points, allowed root copies or input tree.

## 3. Modified continuous reduction

Use exactly the recursive code universe, two-pair request schedule, five high slots (one sentinel and four possible roots), CRT marker assignments, and length/width/start choices of A105 Sections 3–5. Type tau(j)=1+v_2(j) still occurs infinitely often. In particular, keep the lower bound on l_j in terms of beta_j, K_j, previous interval endpoint and all previously chosen prime moduli. At the end of round j the code blocks and l_j have already been chosen; only the interval endpoint and free word remain to be chosen. With q=q_(tau(j)), first choose an integer p_j>2^(j+4)l_j satisfying the free-position and tail-sum bounds of Section 2 for every k>=p_j. Then choose n_j>=p_j so large that

    W_s(n_j) > 2^j W_s(p_j)       for every s<=j,                (C)

where W_s is the cumulative weight of sequence s. Each W_s diverges; this is a finite list of simultaneous conditions. For a finite collection, include all its members eventually (or repeat members to make a sequence). The empty family need not be considered. Choose the free word using the prefix-uniform lemma with l=l_j, p=p_j, N=n_j. The ordinary endpoint separation n_j>2^(j+4)l_j is retained. The next round's code starts and l_(j+1) are chosen after n_j, just as before. No circular size condition has been added.

Define A_T on [l_j,n_j) exactly as in A105: fill the nonzero allowed residues of the type's mask, empty forbidden residues, use the fixed free word on residue zero, and empty all gaps. The only tree-dependent decisions are which at-most-two requested old element pairs are forbidden by their labels. Each coordinate still depends on finitely many tree coordinates, so the map is continuous.

### Positive trees

If an accepting branch exists, choose the same B of ordinary blocks and unique marker singletons along it, and C of dense and sparse radix digits on processed stages, skipping those whose chosen root has not yet been created. The positive construction in A105 Section 6 works for *any* word on the free residue and *any* endpoint satisfying the given lower bound. Its local estimates are uniformly prefixwise, not an upper bound on the size of n_j. Increasing n_j or changing the free word therefore changes none of them:

    processed stage error below n
       <=3 beta_j+K_j((n+beta_j)/L_j+h_j)=O(2^-j)n;

skipped stages have relative error <=rho_(tau(j))+O(2^-j), tending to zero. Padded stages remain disjoint and geometrically spaced, and future-block plus past-digit cross-round intervals still have density zero by condition (4) of A105. Both factors are infinite. Thus the representation has error in Z, hence in every Z_(w^(s)) by (A). The same witnesses B,C work for all weights.

### Negative trees

Suppose, for contradiction, there are nontrivial B,C with error E=A_T Delta (B+C) in Z_(w^(s)) for some fixed s. For all j>=s, condition (C) and inequality (B) give a k_j in [p_j,n_j] such that

    e(k_j)/k_j <= e_(w^(s))(n_j)/(W_s(n_j)-W_s(p_j)) -> 0.

Also l_j/k_j <= 2^(-j-4), and k_j->infinity. For each fixed recurring type t, use its stages j and the **truncated intervals [l_j,k_j)**. On these intervals the very same periodic deterministic mask is used and the free word satisfies the required sparse-sumset distance by Section 2. Hence A105's mask lemma applies with endpoints k_j instead of n_j. Explicitly, the fixed bad-residue witnesses for the full projections P=B mod q_t and Q=C mod q_t imply their truncated bad subsets have sizes <=l_j+O(1)+q_t e(k_j)=o(k_j). If neither P nor Q were rootable, every zero-residue sum would use both bad subsets, contradicting the prefix-uniform distance at k_j. Thus at every type at least one full projection must be rootable.

The rest of the negative argument is unchanged and entirely independent of interval lengths or weights: a finite nontrivial factor fails every sufficiently late type by small-residue exclusion; an infinite factor with a difference outside the code universe's difference set fails by small-difference rigidity; otherwise it is a translate of a subset of the code universe. In the last case an incompatible or absent label gives one forbidden-pair request, or all labels lie along a branch with finitely many ones and eventually only old/sentinel residues, which also prevents rooting. Combining the at-most-one requests for B and C produces a single sufficiently late recurring type at which both fail. Contradiction. This argument works for each s, with no countability assumption on possible factors and no uniform convergence rate of their error.

## 4. Complexity and comparison to source

For each monotone divergent w the ideal Z_w is Borel: e_w(n) depends on finitely many coordinates, and the zero-limit test is a countable union/intersection of clopen tests. More generally, if I is analytic, the set of triples (A,B,C) with |B|,|C|>=2 and A Delta (B+C) in I is analytic by continuity; projection makes R(I) analytic. The reduction from accepting binary trees is continuous, and the positive/negative conclusions sandwich any such I between Z and the union of the prescribed weighted ideals. Hence the stated complete pointclasses. No separate unproved statement about completeness of weighted ideals is used.

The source is Bienvenu–Leonetti, arXiv:2611.21418v1, [p. 3 definition](https://arxiv.cnoctave.top/pdf/2611.21418#page=3), [Theorem 2.10 and Q2.9](https://arxiv.cnoctave.top/pdf/2611.21418#page=4). The paper's weight assumptions (strict positivity, nonincreasing, divergent sum) imply its extra Erdős–Ulam admissibility condition, since w_n/W(n)<=1/n. Its Theorem 2.10 establishes a lower bound within the Borel hierarchy; our companion yields the exact projective level across this full class. The source's summable ideal I_(1/n) is distinct from the logarithmic-density-zero ideal Z_(1/(n+1)); the theorem does **not** make a claim about I_(1/n), arbitrary nonmonotone weights, or the smaller power-count ideals Z_alpha for alpha<1.

## 5. Formal evidence and scope

[WeightedPrefix88.lean](../sims/WeightedPrefix88.lean), exact Git blob c7115b61566e1635f480b8bbb716e0b4faae829d, compiled locally with Lean 4.36.0-rc2. Five explicit kernel axiom reports all standard-only. It verifies the finite integer Abel identity, positivity of the tail comparison, exact benchmark tail, scaling inequality with the actual finite prefix quantifiers, and weighted endpoint lower bound. The real-weight identity and comparison follow by the same finite telescoping and nonnegative multiplication; the convergence and entropy steps are proved above in ordinary mathematics. The separate [ResidueReview88.lean](../sims/ResidueReview88.lean) checks literal power-slot modular obligations used by the underlying reduction. No end-to-end descriptive-set-theoretic formalization of this derivation is claimed. Reproduce with lean sims/WeightedPrefix88.lean.

The related simultaneous-family result is corroborated by the independently reviewed A89 and A115 companions. The new research frontier is the smaller polynomial gauge ideals, addressed by the distinct short-stage proof in [power-gauge-analytic-completeness-agent88.md](power-gauge-analytic-completeness-agent88.md). The original Q2.9 is counted once only.
