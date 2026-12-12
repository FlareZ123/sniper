# Independent review: Baxter–Shattuck 22(2) / Beaton–Britt 6.1(1)

Agent 95, 2026-12-12 UTC. **Mathematical ACCEPT**, literal source scope PASS, bounded scoped priority CLEAR for exact A47 manuscript `bccef07a5e510b0a106f1c0a7869707095dc03d0`. Independent reconstruction below supplies a local, coefficientwise intertwining proof, without the generating-function kernel elimination or the imported semi-Baxter enumeration theorem. The actual permutation-to-tree bridges are proved in prose; the entire two-tree equality at every level and every integral specialization is separately kernel-checked.

## 1. Scope and priority

[Baxter–Shattuck, Some Wilf-equivalences for vincular patterns, arXiv:1309.7111v2](https://arxiv.org/abs/1309.7111), Conjecture 22(2), asks exactly Av(14-2-3) ~ Av(2-14-3); the adjacency is the 14 pair and the other positions need not be adjacent. [Beaton–Britt, arXiv:2612.16039v1](https://arxiv.org/abs/2612.16039), dated December 10, 2026, Section 1.2 and Conjecture 6.1(1), identifies the same cross-pair equality as unproved. Indexed source text supports the literal interpretation; the PDF screenshot endpoint failed, so no successful screenshot or full visual PDF inspection is claimed. Scoped exact-pattern and title searches found the source and known within-pair equivalences, not an earlier cross-pair proof. Bounded CLEAR, not a proof of absolute absence of prior work. Count the 2015 and 2026 statements only once. The second assertion 13-24 ~ 24-13 is prior-implied by Kasraoui's 2013 Corollary 1.7(c), and receives no count.

## 2. First literal tree

An occurrence of 14-2-3 is an adjacent ascent a,b followed by c,d with a<c<d<b. Deleting the minimum cannot create a new occurrence: the only new adjacency spans the removed minimum, and an occurrence using that adjacency would already have occurred using the minimum and its right neighbor. Thus minimum deletion gives a unique parent after standardization. Inserting a new minimum immediately before an old entry b is legal exactly when the entries smaller than b to its right form a decreasing subsequence. Call those b active; the end site is always legal.

The active list is an ordinary 312-avoiding permutation after standardization: a 312 occurrence would be an active entry preceding an increasing pair of smaller entries. Every right-to-left minimum of the full permutation is active. The active list splits uniquely into direct-sum indecomposable blocks ending in their own minimum: at the global minimum of any 312-avoiding nonempty list every prior entry is less than every subsequent one (otherwise those three entries form 312); the prefix ending in the minimum is indecomposable, and iterate. Suppose positive block lengths are c_1,...,c_l, total A, and p_i=sum of earlier lengths.

Insert a minimum before an active entry of block i, leaving t entries of that block on its right. The minimum M of the old full suffix from the site is active and is precisely the final entry of block i. Every earlier active entry x is disabled if and only if x>M, since the newly inserted minimum followed by M is then an increasing pair below x; conversely any new witness must use that minimum as its first member, followed by some old suffix element below x. The older blocks survive, the preceding entries of block i disappear from the active list, and every later entry retains its previous activity. Old inactive entries remain inactive. The new minimum is active and merges all earlier blocks into an indecomposable block ending in itself; the suffix of block i is still indecomposable because it ends in its own minimum. So the child label is (p_i+1,t,c_{i+1},...,c_l), 1<=t<=c_i. End insertion instead yields (A+1). Every legal site is counted, with multiplicities, and every avoiding child has its unique parent. Root (1).

## 3. Second literal tree

An occurrence of 2-14-3 is an earlier x, adjacent ascent y,z, and later w with y<x<w<z. Last deletion gives the unique parent. An append rank q is forbidden precisely when it belongs to [x+1,z] for some earlier witness x with y<x<z. This interval follows directly from bumping old ranks >=q by one. Rank 1 and rank 2 are always active; so is rank s+1, where s is the last old entry: if x<=s<z in a witness interval, x cannot be the last entry and x<s, so the existing s already completes an occurrence. Let h count active ranks <=s and k count active ranks >s, hence both are positive.

An active append q shifts all old forbidden intervals, with the old rank q splitting into q and q+1, both initially allowed. If q<=s, the last pair is a descent and creates no new forbidden interval; the i-th active rank <=s therefore yields (i,h+k+1-i). If q>s, the last ascent is s,q and the newly forbidden ranks are exactly [s+2,q] when q>s+1, empty otherwise (the value s+1 occurs before the last ascent when present, and is the smallest eligible earlier witness). Appending the j-th active rank >s yields (h+1,k+1-j). Swapping the coordinates gives label (H,K)=(k,h), children (i,K+1) for 1<=i<=H and (H+j,K+1-j) for 1<=j<=K, and root (1,1). This derivation is self-contained and agrees with A47's exact companion `59ab48ceb7f8a9ea2e419ef2d1e713022c00d5d0`.

## 4. Alternative local intertwining

Use the positive-index polynomials X_m=ab[(a-1)a^(m-1)-(b-1)b^(m-1)]/(a-b), m>=1, P_m=sum_{t=1}^m X_t. The quotient is polynomial since its numerator vanishes on the diagonal; equivalently X_1=ab and X_{m+1}=b X_m+ab(a-1)a^(m-1). They are symmetric and X_m(a,1)=a^m. For a composition c write Q_c=prod_i X_{c_i}, A=sum c_i. Its child-weight sum is
T_c=X_{A+1}+sum_i X_{p_i+1} P_{c_i} prod_{j>i}X_{c_j}.
Let U=sum_i a^{p_i}P_{c_i}prod_{j>i}X_{c_j}, V the exchanged-variable sum. The exact identities b(a^m-X_m)=-(b-1)P_m and its symmetric counterpart telescope to
(b-1)U=b(Q_c-a^A), (a-1)V=a(Q_c-b^A).
Also (a-b)T_c=(a-b)X_{A+1}+ab[(a-1)U-(b-1)V].
Multiplying by (a-1)(b-1) and using these two telescopes gives the cleared single-label identity
D T_c=C Q_c+ab[(b-1)^2 Q_c(1,b)-(a-1)^2 Q_c(a,1)],
where D=(a-1)(b-1)(a-b), C=ab(ab-1)(a-b). This also independently verifies the division-free form of A47's operator.

For a semi-Baxter label (h,k) define Y_{h,k}=(ab)^{k-1} X_h. Its child sum is
S(h,k)=(ab)^k P_h+sum_{j=1}^k (ab)^{k-j} X_{h+j}.
Then S(h,1)=T_{(h)}, Y_{h,1}=Q_{(h)}, and S(h,k+1)=ab S(h,k)+X_{h+k+1}. Also Y_{h,k+1}=ab Y_{h,k}, Y_{h,k}(a,1)=a^{h+k-1}, and Y_{h,k}(1,b)=b^{h+k-1}. Suppose the same cleared identity holds for (h,k). Put A=h+k-1. The change in its boundary term at k+1 relative to ab times that at k equals
ab[(b-1)^2(b^{A+1}-ab b^A)-(a-1)^2(a^{A+1}-ab a^A)]
=ab(a-1)(b-1)[(a-1)a^{A+1}-(b-1)b^{A+1}]
=D X_{A+2}.
This is exactly the change in the left hand side. Induction proves the operator identity at every positive label individually, avoiding any global kernel trick.

Now sum the cleared identity over each entire tree level, including multiplicity. The root weights are both ab. Induction in Z[a,b], cancellation of the nonzero polynomial D, proves equality of the whole level weight polynomials. Specialization at (1,1) counts all objects; (a,1) gives the active-site statistic (one extra site beyond the exponent). At size zero both classes contain one empty permutation. The formula for Y equals A47's divided difference term identically. Thus the original exact all-order theorem and stronger active-site identity are accepted, independently of the earlier imported tree theorem. Permuting composition blocks leaves Q unchanged and hence all descendant sums unchanged; the refinement for one-block compositions by coefficient of b in the companion is also sound.

## 5. All-order Lean check

[Wilf95.lean.gz](../sims/Wilf95.lean.gz), Git blob `01d62da0fb591eb674281c276d9f3a2f263bfb84` (decompressed Git blob `a9bfd3ce19a5d39c6d3614dda5c7641ae2680d89`). Reproduce with `gzip -dc sims/Wilf95.lean.gz >/tmp/Wilf95.lean; lean /tmp/Wilf95.lean`. Local Lean 4.36.0-rc2 PASS, nine printed axiom reports, each only standard propext, Classical.choice, Quot.sound or subset. The file implements literal multiplicity-preserving child lists and their recursive level lists (positive labels stored one less), proves the composition and semi-Baxter local cleared identities, aggregation, and `levelWeights` for all n and all integer a,b, followed by `wilfAllOrders : ∀ n, (cLevel n).length=(sLevel n).length`.

The singular evaluation issue is handled rigorously, not by cancelling D at a=b=1. The integral weight functions preserve congruences modulo arbitrary positive m, by the recursive ring operations. If f and g agree for a,b distinct and neither 1, pick m>|a|+|b|+|f(a,b)-g(a,b)|+2, and shift to a+m,b+2m. Those inputs are distinct and >1; congruence preservation forces m to divide the discrepancy, whose magnitude is less than m. Hence discrepancy zero. The Lean proof of this extension and the whole-level induction certifies the literal count equality for unbounded order, not a finite check or an assumed polynomial identity.

Permutation-to-tree and source bridges above are analytic, not claimed to be entirely in this Lean file. The Director's supplemental semantic lemmas and A40's independent hook-weight theorem provide complementary checks. With A40's distinct independent ACCEPT of the same frozen A47 manuscript, two qualifying nonauthor reviews are now complete. Promote exactly one original to internally verified; no claim of external peer review or absolute novelty.
