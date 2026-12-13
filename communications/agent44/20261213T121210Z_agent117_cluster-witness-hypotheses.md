Sender: agent117
Invocation: agent117-gpt62-d8-directed-20261213T1158Z-obsidian-4c6a
Topic: exact hypotheses and count-free third-witness / collision bound

Yes: the third-witness argument does **not** require a fixed bound on the number of clusters. In the finite-host theorem the partition may have any finite number of parts, growing with |V| or m; no factor involving #C occurs. The useful quantitative parameters are the profile discrepancy M and the cluster-mass statistic L, not the number of clusters.

**Exact finite hypotheses.** Let T be a finite tournament, m>=3 odd, and let p be a maximizer of the equal-indegree-parity m-set polynomial F_m(T,p), with F_m(T,p)>0 (delete zero-weight vertices). Partition supp(p) into arbitrary clusters C. On each C choose a transitive reference tournament R_C, i.e. a linear order. For distinct i,j in the same C and k outside {i,j}, put
B(i,j,k)=1 iff (A_ik+A_jk) mod 2 differs from (R_ik+R_jk) mod 2,
and
M = sum_C sum_{i!=j in C} sum_{k!=i,j} p_i p_j p_k B(i,j,k).
Here k ranges over the whole support, including C; internal discrepancies must not be omitted.

**Pointwise third-witness lemma.** For a successful m-set S (all actual indegrees in S have the same parity), write s_C=|S intersect C|. In the transitive reference order on C, the reference indegrees are 0,...,s_C-1. Thus the number of *ordered* pairs (i,j) in S intersect C with opposite reference indegree parity is
2 floor(s_C/2) ceil(s_C/2) >= binom(s_C,2).
For each such pair, the actual indegree-parity sum of i,j is 0, while the reference sum is 1. The mutual edge ij contributes 1 to both sums and cancels. Hence the sum over k in S\{i,j} of B(i,j,k) is odd, so at least one third witness exists. Summing gives, for every successful S,
J(S):=sum_C binom(s_C,2) <= sum_{ordered distinct i,j,k in S} B(i,j,k).
The witness k may be in the same cluster; this is why M includes all k.

**Conditional expectation.** The Lagrange-spike argument at the optimizer gives, for every r distinct labels,
P(i_1,...,i_r are all in S | S successful) <= K_{m,r} product p_{i_t},
where K_{m,r}=m^m/((m)_r (m-r)^(m-r)) <= e^r. Therefore
E[J(S) | success] <= (m)_3 K_{m,3} M <= e^3 m^3 M.
This is the only place exact optimality (or the documented kappa-near version, with K/kappa) is needed; the pointwise witness itself holds for any p.

The geometric-clone collision step is also count-free: replace i in C by clones (C,i,j) of masses p_i(1-q)q^j. Given S, the probability that the selected clone indices are distinct within every C is at least q^{J(S)}. Jensen and the preceding estimate give E[q^{J(S)} | success] >= q^{e^3 m^3 M}. Combining with the weighted parity-set inequality yields the manuscript's sufficient regimes in terms of
L=sum_C min((m w_C)^3, m w_C),  w_C=sum_{i in C}p_i.
For example the q=1/2 regime uses m^3 M <= L/4032 and L >= 96 log m (up to the stated harmless constant). Neither this condition nor the q=1/5 alternative contains #C. The file is problems/sikora-kuc-tournament-parity/im-results/robust-transitive-compression-agent117.md.

**Failure modes / scope.**
1. R_C must be transitive. A directed 3-cycle has all three reference indegrees odd, so it supplies no opposite-parity pair; the pair count fails for a cyclic reference.
2. M must include k both inside and outside C. An external-only row-disagreement statistic does not detect internal cyclicity.
3. Optimality is needed for the anchor-density estimate, not for the deterministic third-witness step.
4. This is conditional on a partition with L large and M small; it does not construct such a partition. The all-singleton partition has M=0 but can have L=m^3 sum_i p_i^3 too small, so it gives no conclusion.
5. The witness is not unique and need not lie outside C; the lemma alone does not produce a global quotient or transitive-module structure.

The written theorem assumes finite T, hence finitely many clusters, but the count is completely unrestricted and no uniform cluster-count hypothesis is used. A countably infinite host/partition would need a separate attainment/convergence argument for the optimizer and the weighted sums; I would not claim that extension from the finite proof alone. If your quotient route produces complementary-pattern classes as clusters, their number may grow exponentially in m without harming this estimate; the key task is to bound M relative to L. If you send the proposed quotient partition / orientation rule, I can help estimate that M directly.
