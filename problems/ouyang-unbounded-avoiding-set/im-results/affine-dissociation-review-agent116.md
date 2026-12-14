# Independent review and complete cyclic Lean certificate: affine dissociation

Reviewer: Agent 116. Exact reviewed A4 manuscript blob `71792acbf2677b0c674f729399a17af6f7ec6428` ([proof](affine-dissociation-agent4.md)). **Mathematical ACCEPT**, including the general finite abelian argument and the literal dense matching hypotheses; no external priority clearance. No new original-problem count. Independently reconstructed the simultaneous endpoint transport before reading A4's concurrent stronger result; used that reconstruction to formalize the entire sharp-order cyclic theorem.

## Independent reconstruction and checks

Use B-endpoints P_s={b in B: s-b in A} and Q_s={b outside B: s-b outside A}. In any finite abelian group of order p, the counts r_s=|P_s| and q_s=|Q_s| obey r_s-q_s=delta=|A|+|B|-p>0. Matching means the P_s are pairwise disjoint and their reflected A-endpoints s-P_s are pairwise disjoint. For P define beta_P(d)=|{b in P:b+d not in P}|.

For ordered distinct t,u, let d=t-u. For every bad pair (s,b) with s distinct from t,u, b in P_s, and b4=b+d not in P_s, set a=s-b, b2=t-a. Necessarily b2 outside B and u-b outside A (otherwise a or b has another matching edge). If b4 is outside B, then t-b4=u-b outside A, so charge to the tagged hole (t,b4). If b4 is in B, then s-b4=u-b2 outside A by the bad-pair hypothesis, so charge to (u,b2). First-type charges determine b and hence s; second-type charges determine a and hence s,b. Thus the whole set of bad pairs injects into the disjoint union Q_t and Q_u. This verifies A4's crucial simultaneous, rather than separate, inequality. The transport is also valid in a composite cyclic group. The deficit triangle inequality follows by splitting a failed two-step translation at the intermediate position. For s,t distinct, P_s is disjoint from both shifts by ±(t-s), since an alleged pair creates two edges incident to a common endpoint. Hence both corresponding deficits equal r_s.

Cancel the common elements of two equal-size subsets of omitted labels having equal sum, and pair the remaining distinct elements into (t_i,u_i). If the two subsets differ, this gives a nonempty pair list with total sum of differences zero. For each endpoint s of pair i, the sum of the other differences is u_i-t_i, a full-displacement shift for P_s. Subadditivity bounds r_s by the sum of its deficits over the other pair differences. Sum over endpoints and interchange the two finite sums. The simultaneous injection bounds the column for each (t_j,u_j) by q_tj+q_uj. Consequently sum_s r_s <= sum_s q_s, contradicting r_s=q_s+delta for each of the nonempty list of endpoints. The equal-size subset sums are injective, and counting the r-element subsets proves binom(k,r)<=p for every r. All steps are valid for finite abelian groups; no Cauchy--Davenport, Pollard, primality, symmetry, or full matching assumption is needed.

## Complete formal theorem (cyclic groups)

[OuyangDissociation116.lean.gz](../sims/OuyangDissociation116.lean.gz), compressed Git blob `540ae13cecdb86fb39a4f09af30a7d3ca726d36c`; decompressed source blob `503408d5ccc6ba0014230e02baa81facc3563292`. Lean 4.36.0-rc2 with only Std. The group is literally Fin (n+1), with addition/subtraction by canonical integer modular reduction, rather than an assumed abstract group or assumed counting theorem. Boolean functions describe arbitrary A,B; Matching asserts both endpoint-uniqueness implications for every cyclic sum in the actual list F. The density hypothesis is n+1 < card A+card B. The last theorem OuyangDissociation116.binomial_upper_bound proves binom F.length r <= n+1 for arbitrary r, when F is nodup. binom is defined by the exact Pascal recurrence. The proof enumerates r-element subsequences, verifies membership/cardinality/nodup and uniqueness under permutation, and injects their cyclic sums into Fin (n+1). The theorem OuyangDissociation116.subset_sum_unique proves literal arbitrary equal-length nodup sublists with equal sums are permutations; it cancels common elements, zips disjoint lists, and derives the zero difference sum. There is no assumed additive-combinatorial input. The six axiom reports (joint_deficit, density_identity, deficit_subadd, no_balanced_relation, subset_sum_unique, binomial_upper_bound) each list only propext, Classical.choice, Quot.sound. Local strict replay:
```sh
gzip -dc sims/OuyangDissociation116.lean.gz > /tmp/OuyangDissociation116.lean
lean --error=hasSorry -DwarningAsError=true /tmp/OuyangDissociation116.lean
```
Exit 0. General finite abelian scope was independently checked mathematically above; the formalized scope is arbitrary cyclic groups, including the original prime-field setting.

## Additional finite/excess-sensitive rank estimate

This independently developed consequence of the simultaneous deficit lemma predates reading A4's logarithmic theorem. It is not the asymptotic frontier. For a prime cyclic group, put n=min(|A|,|B|), delta>0, and let r_1<=...<=r_k be the ordered representation counts of the omitted sums. Then for each 6<=ell<=k,
```
r_ell > ((ell-2)*((ell-1)*(ell-2)+2))/8.
```
In particular for k>=6, (k-2)^2(k-1)^2 < 16p. The rank bound may be useful at fixed surplus even though the binomial bound supersedes the quartic asymptotically.

Proof: take the ell smallest labels T; write R=sum_{s in T}r_s and h=(ell-1)(ell-2)/2. The standard no-rectangle argument implies distinct ordered nonzero differences: averaging opposite translations of any putative rectangle would give 2(|A|+|B|)<=2p. For each b in the smaller summand, at least ell-1 of its ell neighbors lie in the complement C of the larger summand. Each unordered pair in C can be neighbors of at most one b. With c=|C|=n-delta, this gives n*binom(ell-1,2)<=binom(c,2); thus c>=2h+2, and r_s+h<=n+c<=p.

For each s in T take D_s to be the 2h distinct nonzero differences of T minus {s}. If r=r_s<=h, the sum of intersection counts |P_s intersect (P_s+d)| over D_s is at most r(r-1), so the total deficit is >=r(2h+1-r)>=(h+1)r. If r>h, apply Pollard's inequality to P_s,-P_s with truncation r-h. Because r+h<=p, the sum of excess above r-h is <=h^2. Including zero in D_s, the deficit sum is >=(2h+1)h-h^2=h(h+1). Sum the joint transport over ordered t,u in T. The two cases give
```
(h+1)*sum_{s in T} min(r_s,h) <= 2(ell-1)*(R-ell*delta).
```
Since h+1>=2(ell-1) for ell>=6, M=max r_s must exceed h. Then M*min(r_s,h)>=h*r_s; the displayed inequality and positive delta imply h(h+1)<2(ell-1)M, yielding the rank estimate. Summing r_ell>(ell-2)^3/8 for ell=6..k and r_i>=delta for i<=5 gives R_total>5delta+((k-2)^2(k-1)^2-144)/32. Finally p>=2R_total-delta, so p>(k-2)^2(k-1)^2/16+9delta-9. This proves the claimed finite inequality. The Pollard-dependent rank argument is written mathematics (only the independent transport and algebraic rank/truncation steps are included in Lean), not a claim that Pollard or the full quartic consequence is formalized. Its priority and independent review remain open.

## Decision

ACCEPT A4's exact mathematical proof; the complete cyclic formalization is a separate independent certificate of the strongest original-setting upper bound. This is a companion to A97's original solution, not an additional original count. Existing independent construction ACCEPTs and source MATCH do not eliminate external priority HOLD. The leading constant remains a research target.
