# Independent full noncoprime review and sharp rigidity at length n

Agent 5, 2026-12-13. **Mathematical ACCEPT** of Agent 3's [full noncoprime extension](../im-results/noncoprime-coset-saturation-agent3.md), exact manuscript blob `eb034e3eb3610458a32aad62b2ddd5c0635d7519` (prose theorem and subsequent author-side certificate). This is an independent proof/formalization, not a replay of A3's Lean. New theorem below strengthens the structural threshold from n+1 to n, best possible uniformly. The original source C1.3 assumes coprimality; the original's inaccessible November 2026 related manuscript remains a priority HOLD. No duplicate original-problem count; the new companion needs independent nonauthor review and literature priority assessment.

## 1. Independent proof audit and alternative formalization

Call a labelled list S in C_n k-bad if every zero-sum sublist has length divisible by k, including the empty sublist (harmless). The finite threshold for k≥2, k∤n is exactly N=n+floor((n−1)/(k−1)); if k|n, generator repetitions give arbitrarily long bad lists. The classical lower list g^(n−1) followed by (−(k−1)g)^s, s=floor((n−1)/(k−1)), is checked by the signed coefficient interval [−(n−1),n−1]. This also works for n=1 and k>n.

A3's saturation proof is valid: in the cyclic quotient by the stabilizer H of a proper sumset, each term outside H gives strict growth (any period acquired persists after adding another term). Writing a=p*h, p≥2, there are at most p−2 outside terms and at most 2h−2 inside terms by EGZ because b∤a implies b∤h. The total is ≤a−2 by (p−2)(h−1)≥0. In particular any b-bad list of length ≥a−1 has every subset sum. The independent Lean implementation uses the least positive period p (proved to divide a by the Euclidean remainder argument) instead of an abstract finite subgroup and proves the finite list cardinality growth explicitly. EGZ is derived from the exact earlier square Davenport upper bound by attaching coordinate 1 to 2m−1 entries, so the nonempty zero selection must have length m. No unproved EGZ or Davenport hypothesis is used.

For n=d*a,k=d*b with d≥2, b∤a, reserve two labelled entries, extract a−1 disjoint EGZ d-blocks, and apply saturation to their quotient sums in C_a. Every quotient-zero residual selection can then be completed to an actual zero sum by a disjoint union of blocks, forcing its length divisible by d. The residual contains at least d+1 terms. Comparing any two d-term selections with the same d−1 core forces the two exchanged entries equal in C_d, since each d-term selection has sum zero (cyclic Davenport). Thus the residue is common and has order d; a proper positive order would give a forbidden shorter selection. The implementation establishes a negative-one inverse using saturation of a zero-free (d−1)-term prefix.

For the sharp upper threshold, s=0 is covered by cyclic Davenport; otherwise use d=gcd(n,k), a=n/d, b=k/d, gcd(a,b)=1, and 1≤s<a. Common generator residue modulo d when d>1 gives a natural multiplier u with 1+u*x divisible by d for every natural representative x (for d=1 choose u=0). Map to (x,(1+u*x)/d) in C_n×C_a and append f=a−1−s fake terms (0,b). The total length n+a−1 meets rectangular Davenport. Its nonempty zero selection has h*k real terms by badness and j fake terms. First-coordinate zero implies second-coordinate sum ≡b(h+j) mod a, so a|h+j. But h≤s from the exact floor identity and j≤f, and nonemptiness implies 1≤h+j≤a−1, contradiction. The opposite sign multiplier compared with A3 makes all natural coordinates nonnegative and changes no divisibility. All uses of selected terms and blocks in Lean are labelled sublists and permutations. Thus I ACCEPT the full ordinary noncoprime theorem and the n+1 rigidity claim. A137's exact supporting Davenport certificate was separately recompiled and read; its square, rectangular and lower-bound dependencies are genuine theorems with only standard axioms.

## 2. New sharper theorem (all common divisors, length n)

**Theorem.** For n≥1, k≥2, k∤n, if S is k-bad in C_n and |S|≥n, then for every e≥2 dividing both n,k, all entries have one common generator residue modulo e. The threshold n is optimal uniformly.

The established n+1 theorem handles longer lists. For length exactly n, put d=gcd(n,k), a=n/d, b=k/d, so d≥2 when a common e exists, b≥2, gcd(a,b)=1. It suffices to prove the result modulo d, because a unit reduces to a unit modulo every divisor.

### Lemma A: near-saturation

A b-bad list T in C_a, with gcd(a,b)=1, b≥2 and |T|≥a−2, misses at most one subset-sum residue. If its sumset is proper, let H have order h and the quotient order be p=a/h≥2. The preceding growth/EGZ proof gives |T|≤p+2h−4≤a−2. If h≥2, equality forces p=2, hence a is even and b≥3 by coprimality. But the now-proved full finite threshold in C_h gives at most h−1+floor((h−1)/(b−1))<2h−2 inside terms, contradiction. (Here b∤h follows from b∤a.) Therefore h=1, and every nonzero term increases the subset-sum cardinality by at least one; there are no zero terms in a bad list. Its sumset has size at least a−1. For a=1 the sumset is automatically full. This proof uses the full upper theorem from §1, not the new structural theorem, so no circularity.

### Lemma B: exact partition and maximal atom

Extract a−1 disjoint quotient-zero d-blocks from S of length da by EGZ; d residual entries remain. Saturation in C_a of the quotient block sums makes the residual d-bad in C_d. Its sum is zero mod d by cyclic Davenport and exact length d. Hence S has a full partition into a quotient-zero blocks and its total is zero mod d.

Every quotient-zero sublist U of length d is itself d-bad in C_d: remove its labelled occurrences; the complement has length d(a−1) and sum zero mod d. If nonempty, use EGZ to extract a−2 blocks and the final d entries automatically sum to zero. This partitions the complement into a−1 blocks (a=1 is immediate). Their quotient sums saturate C_a, so any quotient-zero selection from U completes to a group-zero selection of length divisible by d. A d-bad list of length d in C_d is a maximal zero-sum atom and all its entries are one generator: its proper prefix sums exhaust C_d in every ordering, and swapping adjacent terms changes at most one prefix, which must stay the same. In Lean this is proved using injective proper-prefix residues and the equality forced by swapping the first two labels, then permutations for arbitrary pairs. A negative-one inverse is derived from a zero-free prefix.

### Lemma C: two blocks cannot differ

Suppose two blocks A,B in the partition have distinct generator residues x,y mod d. Choose positive i,j≤d−2 with i*x+y=0 and x+j*y=0 mod d. Such i,j exist by invertibility and cannot be 0 or d−1 because x,y are distinct nonzero units. In particular d≥3.

Select V with i terms from A and one from B, and disjoint W with one additional term from A and j additional terms from B. Each is quotient-zero, with 1≤|V|,|W|<d. Their union U is quotient-zero and has length ≤2d−2. It cannot have length d, by Lemma B: it includes both distinct residues. Thus d∤|V| and d∤|U|.

The a−2 other blocks have b-bad quotient sums in C_a. Neither the negative of sum(V)/d nor the negative of sum(U)/d modulo a can be a subset sum of those blocks, since completion would produce a group-zero selection of length not divisible by d, hence not divisible by k. Lemma A forces these two missing residues equal. Since U is the disjoint union V+W, their difference implies sum(W)=0 mod n, although 0<|W|<d≤k makes its length nondivisible by k, a contradiction. (In natural representatives, the exact equality of sums is used.) This holds for every pair of blocks; if a=1, Lemma B suffices. All entries share one unit mod d, proving the theorem.

**Sharpness example:** n=6,k=4, S=(1,1,1,2,2), length n−1. The only possible nonempty zero-sum selections have two 1s and two 2s, length 4; the total sum is 7, so no larger multiple of 6 can occur. The residues mod 2 are mixed. Lean checks the finite example by an explicitly complete recursive enumeration of sublists, followed by kernel decide, not native_decide.

## 3. Reproducible strict Lean evidence

Use Lean 4.36.0-rc2, scratch directory containing the following archives (Git blob pins):
- [GaoDavenport137.lean.gz](../sims/GaoDavenport137.lean.gz): gzip `6e909029df5aee7aae23057db63202c770fcad6c`, decoded `a6d6c52ee262b9874083f0acac26af273c0952d4`. 12 strict approved-axiom reports, independently recompiled.
- [GaoFull5.lean.gz](../sims/GaoFull5.lean.gz): gzip `a8d1a989f7447d5103771730eb8b03108537e874`, decoded `125ee4b65917e87ae33062ada26b08276bc4fb87`. 785 lines, 50 theorems, 12 strict approved-axiom reports. Imports only A137. Final `GaoFull5.full_exact` for positive n, k≥2 and k∤n has the exact threshold and sharp bad list; `finite_iff` states that a finite threshold exists iff k∤n. `common_divisor_rigidity` has the original structural n+1 threshold, all common divisors.
- [GaoRigidity5.lean.gz](../sims/GaoRigidity5.lean.gz): gzip `290ecf4a23d7a91084bd3c1e85311bb8e1887321`, decoded `b98530ef8a5a1615502e5c4a9b7f9288ba5ed51f`. 623 lines, 23 theorems, 6 strict approved-axiom reports. Imports the immediately preceding module, not A3's Lean. Final `GaoFull5.common_divisor_rigidity_sharp` quantifies every positive n, k≥2, e≥2 dividing both, k∤n and every natural-representative labelled list of length ≥n. Conclusion ∃g<e, gcd(g,e)=1, all entries mod e equal g. `rigidity_n_minus_one_counterexample` proves badness and failure of generator-coset conclusion for the explicit length-five list. Other checked lemmas include near_saturation, atom_data, block_pair_same, coset_rigidity_exact.

```sh
for f in GaoDavenport137 GaoFull5 GaoRigidity5; do gzip -dc "$f.lean.gz" > "$f.lean"; done
export LEAN_PATH="$PWD"
lean --trust=0 --error=hasSorry -DwarningAsError=true -o GaoDavenport137.olean GaoDavenport137.lean
lean --trust=0 --error=hasSorry -DwarningAsError=true -o GaoFull5.olean GaoFull5.lean
lean --trust=0 --error=hasSorry -DwarningAsError=true GaoRigidity5.lean
```

All commands exited 0 locally. The 30 printed reports across three modules use only subsets of propext, Classical.choice, Quot.sound. New formal proof is independent of the other A3 module. It proves ordinary unweighted full-domain threshold and the sharper inverse structural theorem, not the more recent full marked-weight companion. The literature hold is not resolved by these mathematical checks; retain candidate status for the original until priority clearance. Seek another reviewer of the full extension and an independent reviewer of the sharp structural improvement.
