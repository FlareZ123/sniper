# Aperiodic excess certificates and unconditional one-direction closure for Olson's boundary

**Classification:** new original-directed partial theorem, not a proof of the complete original. The full one-large-line branch is closed without a six-line AP assumption, as is exactly two occupied lines for every source-range prime. A general short-witness inverse lemma and a non-AP averaging gate reduce the remaining cases. The finite split certificate is exact integer computation; eight arithmetic lemmas are Lean-checked; the additive-combinatorial arguments are analytic. Independent persistent-identity review and external novelty clearance remain pending.

## 1. Source hypotheses and a correction

Use Gao–Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1, Lemmas 2.4–2.7, 7.1–7.3 and Theorem 2.11. Let S be a hypothetical regular nonbasis of critical length 252 in G=C5⊕C245. Put K=5G≅C49, V=G/K=F5², and H_i=π⁻¹(M_i), where M_i are its six lines. Every H_i is cyclic of order 245 (by G≅C5²⊕C49). Let P_i consist of terms with nonzero image in M_i; Z=S_K, z=|Z|≤2, n_i=|P_i|. Define e(U)=|Σ₀(U)|−|U|−1. All subsequence sumsets are aperiodic, e is nonnegative, monotone and superadditive on disjoint factors (Kneser with trivial stabilizer). Since D(G)=249 and 252≥249, Σ₀(S)=Σ(S) by source Lemma 2.4. Regularity gives n_i+z≤244.

**Correct source budget:** after deleting 24 nonkernel terms, with at most 20 from each direction, and assigning all remaining kernel terms to any line, the sum of the six residual excesses is at most (5−1)(5−2)−1=11. This follows exactly from Lemmas 7.1 and 7.3; it is NOT an unconditional source bound on the six original line excesses. The previously written E≤15 (A42) and unconditional E≤11 attribution (A82) must not be used. Sections 3–4 below establish a justified original-excess bound under explicit conditions. The earlier conditional AP arguments do not need either erroneous attribution.

## 2. General short-witness inverse lemma

**Theorem A.** Let U be a sequence of nonzero elements in a finite abelian group of odd order, with aperiodic Σ₀(U). For every integer k≥1 with e(U)≥k there is W|U of length at most 2k with e(W)≥k. Moreover if e(U)=e and |U|≥2e+2, there is g such that at least |U|−e terms are ±g, every term is ±a g for 1≤a≤e+1, and
\[
  \Sigma_0(U)=u+\{0,g,\ldots, (|U|+e)g\},\qquad
  e=\sum_{\text{terms}}(a-1),\qquad |U|+e+1<\operatorname{ord}(g).
\]
Here the coefficient a can be chosen as a positive circular distance; sign changes only translate subset-sum sets.

**Proof.** Write N=|U|, and m for the largest multiplicity of an antipodal class {g,−g}. The maximum number of disjoint pairs from distinct antipodal classes is min(⌊N/2⌋,N−m). To see the lower bound, if m>N/2 match every nonmajority term with a majority term; otherwise retain 2⌊N/2⌋ items, arrange by class in contiguous blocks, and pair the two halves positionwise. No class can occupy both positions of such a pair because its block length is at most ⌊N/2⌋. The upper bound is immediate.

Each heterogeneous pair x,y has four distinct subset sums 0,x,y,x+y, so excess one. All subsequences are aperiodic (a stabilizer of a summand remains a stabilizer after addition). Kneser therefore adds the excesses of disjoint factors. If N≤2k, use U itself; if there are k disjoint heterogeneous pairs, their union is the desired witness. Otherwise N>2k and m≥N−k+1, with at most k−1 outliers. Select B consisting of k terms from the majority class and ALL outliers, so |B|≤2k−1. If e(B)≥k, done.

Suppose e(B)≤k−1. Flip signs of the k majority terms to obtain the interval I={0,g,...,kg}; it has k+1 distinct elements and is not the whole cyclic subgroup, by aperiodicity. For any outlier x, I and I+x must intersect: if disjoint, the k+1-term subsequence consisting of these repeats and x has 2(k+1) sums and excess k, contradicting monotonicity. Thus x=(i−j)g for 0≤i,j≤k, i≠j. Flip its sign to write x=a g with 1≤a≤k. All outliers now have these coefficients. Starting with the interval [0,k]g, adding {0,a g} gives [0,k+a]g, since a≤k; repeat, always maintaining an interval. Likewise the full U starts with m≥k repeats. No resulting interval can reach the entire cyclic subgroup, since it is aperiodic. Hence the excess in either sequence is exactly the sum of (a−1) over the outliers. In particular e(U)=e(B)≤k−1, contradiction. This proves the short witness assertion. For the inverse assertion take k=e+1. Since N≥2k, k heterogeneous pairs are impossible; hence m≥N−e≥k+1. The same intersection/interval argument applied to k repeats and every outlier proves the displayed formula. ∎

This generalizes the small-excess structural mechanism of source Lemma 8.1; no claim that the bound 2k is optimal or new in all settings.

## 3. Longest-line normal form, kernel weights, and protected excess

Choose a largest line P_0. Then n_0≥ceil((252−z)/6)≥42. Put A=P_0 Z (a sequence), b=252−|A|=Σ_{i≠0}n_i. Regularity gives b≥8.

**Theorem B.** Necessarily e(A)≤11. Consequently A has the exact interval form in Theorem A with a generator g of H_0, at least |A|−11 terms ±g, and all coefficients of absolute value at most 12. Every term of Z is ±5g or ±10g; e(A)≥4z, and if z=2 then both kernel terms are ±5g. Also b≥9.

Indeed, if e(A)≥12, protect a witness W of at most 24 terms from Theorem A, including its kernel terms (none of Z is ever deleted). There remain at least 250−24 eligible nonkernel terms. Outside H_0 at least b≥8 remain; outside any other H_i at least n_0−24≥18 remain. We can choose 24 eligible terms with at most 20 from each line: if any line has more than 20 eligible terms, take 20 there and four outside; otherwise the total is already sufficient. Delete those via Lemma 7.3, assign Z to P_0, and apply Lemma 7.1. The residual A contains W and has excess ≥12, contrary to the budget 11.

Apply Theorem A since |A|≥42. The majority class has at least 31 terms, so g projects nontrivially to V (z≤2). Its order is at least |A|+e(A)+2≥44; among elements of H_0≅C245 with nonzero quotient image, only order 245 can be this large. Thus g generates H_0. Kernel terms have nonzero coefficient divisible by 5 with absolute value ≤12. Their excess contributions are at least four, and with two terms one coefficient 10 would give at least 9+4=13. Finally |Σ₀(A)|=253−b+e(A)≤244 by aperiodicity inside H_0, so b≥9+e(A)≥9. In particular the complement H_0 ∖ Σ₀(A) is an interval of d=b−8−e(A) points.

There are two further useful budget forms.

* For **any** four nonkernel terms removed outside P_0, simultaneously remove 20 terms ±g from P_0. There are at least 31 such repeats initially and at least 11 afterward. The remaining majority interval has ≥12 points, enough to join every outlier of absolute coefficient ≤12 (adjacency suffices). No wrap fills the subgroup, so the exact weighted excess of A is unchanged. The source bound gives
  e(A)+Σ_{i≠0}e(P_i R_i⁻¹)≤11 for every such four-term outside deletion.
* If b≥28, the entire undeleted budget is valid:
  E'=e(A)+Σ_{i≠0}e(P_i)≤11.
  Otherwise allocate 12 units of excess across the six factors, and use Theorem A for each positive allocated integer k_i. Protect their witnesses of total length ≤2Σ k_i=24. Outside EVERY line there remain at least b−24≥4 eligible terms and in total at least 226. The preceding deletion argument contradicts Lemma 7.1. Hence E'≤11.

In this b≥28 regime any factor U with |U|≥2e(U)+2 has the exact AP form. Every exceptional non-AP line thus has |P_i|≤2e(P_i)+1, and the total size of the exceptional lines is at most 2(11−e(A))+5≤27. In particular all lines of length ≥24 are AP, without the prior six-line hypothesis. The same E' budget also holds if a second line has length ≥28: applying the longest-line protection argument to that line gives e≤11, at least 17 repeats and coefficients ≤12, so four majority terms can be removed there without changing its excess, alongside 20 in P_0. (This last case already implies b≥28, but describes the direct deletion.)

## 4. Fiber growth and two occupied directions, no AP assumption

**Theorem C (uniform fiber growth).** Let φ:L→C_p be a homomorphism, where p is prime. Let Q be a sequence of a terms with nonzero image and Z a sequence of z nonzero terms in ker φ, with Σ₀(ZQ) aperiodic. If a≥p−1, every φ-fiber of Σ₀(ZQ) has size at least z+⌊(a+1)/p⌋.

Proof: Σ₀(Z) has size ≥z+1 by Kneser. The first p−1 terms of Q have subset sums covering C_p by Cauchy–Davenport, so each fiber now contains a translate of Σ₀(Z). More generally, if all fibers have size ≥m, adding one nonzero term strictly grows the sumset by aperiodicity, so either some fiber already had ≥m+1 or some fiber now does. The next p−1 nonzero-image terms project onto all C_p and transport this larger fiber into every target fiber. Thus each additional block of p terms raises the uniform lower bound by one; extra terms cannot decrease it. This proves the formula. ∎

**Corollary (all primes in the source range).** For G=C_p⊕C_{pn}, p≥3 the least prime divisor, n≥2p−1, no hypothetical regular nonbasis of length pn+2p−3 can have its nonkernel terms in only two occupied quotient lines. One occupied line is excluded by regularity. For two lines of lengths a,b, the inverse images have order pn and regularity gives a,b≥2p−2. Put all z≤p−3 kernel terms in the first factor. In every target of V=C_p², the coefficients from the two lines are unique. Their two kernel fibers have combined cardinality at least z+⌊(a+1)/p⌋+⌊(b+1)/p⌋. Since a+b+z=pn+2p−3, this is at least n+1: for z=0 the two numerator residues sum to p−1 (their total is congruent to p−1 and both ≤p−1), so the floors sum to n+1; for z≥1 the floors sum to at least n and z makes up the rest. Two sets in a kernel of size n with combined cardinality >n have full sumset by intersection with any reflected translate. Every target is attained, contradiction. This also covers arbitrary non-AP occupied lines.

## 5. COMPLETE one-large-length-direction branch for C5⊕C245

Here and below define large by n_i≥4, NOT by the older AP length m_i≥5. Suppose exactly one direction is large; then every outside direction has at most three terms. Theorem B gives A=Σ₀(P_0 Z) as a cyclic interval in H_0, and 9≤b≤15 outside terms B. Write d=b−8−e(P_0 Z)≤7 for the complement length. If a target x∈G is missing from A+Σ₀(B), the entire fiber Σ₀(B)∩(x+H_0) is contained in x−(H_0 ∖ A), an interval of length d. We show this is impossible.

**9≤b≤12.** The projected outside sequence in V is regular: it has no zero term, at most three in any line, and length ≥9. Source Theorem 2.11 gives its full subset-sum set V. Hence the fiber over any coset of H_0 contains at least five distinct points (one for each of the five quotient vectors in that coset). But d≤4.

**b=13.** At least three of the five outside directions have three terms, since two such directions and three of size at most two give at most twelve. Choose eight terms R with multiplicities 3,3,2 in three distinct directions. Their projected line subset sums have sizes at least 4,4,3. They fill V: for an arbitrary target, the third coefficient ranges over at least three values; the corresponding unique pair of coefficients in the first two independent directions excludes at most one value each, since the third line has both coordinates nonzero. Thus at least one choice works. Add one of the remaining terms, obtaining R'. Its aperiodic subset-sum set strictly grows, so it has at least 26 points with full projection to the 25-element V; one V-fiber contains at least two points. The four remaining outside terms project nontrivially to G/H_0≅C5 and cover it. Translate Σ₀(R') by one of their subset sums to put that double fiber in any specified H_0-coset. The same translate still projects fully onto V, so its H_0-fiber has ≥6 points. But d≤5.

**b=14 or 15.** The following finite lemma is proved by the attached exact checker: every sequence in F5² of 14 or 15 nonzero vectors outside a fixed line, at most three on each other line, splits into two sequences each with full projected subset sums F5². Normalize the fixed line to horizontal; the five other directions are (i,1), i=0,...,4. Flipping individual signs translates all subset-sum sets, so each nonzero scalar can be normalized to 1 or 2. Every direction is specified by one of ten pairs (a,b) with a+b≤3. The checker enumerates all 10^5 profiles, computes their 25-bit subset-sum masks by adding one term to a previously computed subprofile, and for every size-14 or size-15 profile tests subprofile splits (the other part is the componentwise complement). There are exactly 5·3·4^4=3840 size-14 profiles and 4^5=1024 size-15 profiles; every one has a split. The successful pairs are also reconstructed by literal coordinate-set addition (9728 independent mask-free basis checks). This is an exhaustive proof of the finite lemma, not merely a random search.

Lift the split to B=B_1B_2. For any prescribed H_0-coset choose cosets for the two factors adding to it. Each of the two fibers has ≥5 points because its V projection is full. After translating into H_0 their sum lies in the prescribed B-fiber. If that sum were contained in an interval of length d≤7, it could not have any nontrivial stabilizer: a nonzero subgroup of C245 contains an element of order 5 or 7, whose circular distance in generator coordinates is at least 35, impossible between points of such an interval. Kneser with trivial stabilizer therefore gives at least 5+5−1=9 points, contradiction.

This proves the entire one-large-length-direction branch, including all non-AP possibilities and low excess. It subsumes the earlier conditional AP t=1 result (all other AP lengths ≤4 imply n_i≤3). No full original solution is claimed.

## 6. Non-AP averaging gate for at least three large directions

Let t≥3 count the directions with n_i≥4, and r be the total number of terms in all other directions. Put Z into the largest direction and let E_act be the sum of excesses of those t resulting factors. The total size of their subset-sum sets is 252−r+t+E_act. Their projections onto their respective lines are full by Cauchy–Davenport. Fix arbitrary actual contributions from the other directions, for example their empty sums. For any remaining quotient target there are 5^(t−2) line-coefficient representations, and each coordinate is uniform over F5 since at least two other independent lines remain. Thus the average total cardinality of the t selected K-fibers is (252−r+t+E_act)/5.

The largest factor is the AP of Theorem B. Every one of its K-fibers is a progression of size at least floor((|A|+e(A)+1)/5)≥8 with generator 5g of K, hence projects onto K/(7K)≅C7. If the total selected fiber mass is ≥48+t, their sum is all K: otherwise its stabilizer cannot be 7K (full projection), cannot be K (proper sum), and hence is trivial; Kneser then gives ≥49 points, a contradiction. This needs NO AP hypothesis on the other fibers and is a simpler special argument than the full mixed-progression lemma.

By integer rounding, the maximum fiber mass is ≥48+t whenever
\[
 E_{\mathrm{act}}+16\ge4t+r.
\]
Every such case is therefore closed. In particular: t=3 with r≤4; t=4 with r=0; t=5 with r=0 and E_act≥4; t=6 with E_act≥8. Since E_act≥4z, the last two hold automatically for z≥1 and z=2 respectively. Thus every sequence supported in three or four occupied directions, all having at least four terms, is a basis. For t≥3 any nonbasis must have E_act+16<4t+r. This gate complements, rather than replaces, the stronger specialized AP residue-selection work of Agent70.

## 7. Exact remaining original scope and evidence

Remaining hypothetical nonbases must have at least two large-length directions and at least three occupied directions; for t≥3 they must violate the gate in §6. The t=2 branch with additional short occupied directions remains open; so do the low-excess multi-direction cases not covered by the gate. When b≥28 the global excess budget and short-witness inverse theorem substantially restrict exceptional non-AP lines. For b<28 the protected four-deletion bound and the longest interval remain valid. No claim is made to resolve the full c₀ value.

Source comparison: source Lemma 8.1 gives e≤1 structure and a 3-term witness for e≥2, while Theorem A handles arbitrary k (with a nonoptimized 2k bound). Source Lemma 8.2 is a small-prime fiber tool; Theorem C gives a uniform p-block lower bound. Earlier A42/A82 AP conditional claims are preserved with their corrected source scope. Current exact full novelty not cleared.

Reproduction: python3 check_two_projected_bases_critic.py yields 100000 masks, 3840 size-14 and 1024 size-15 profiles, 9728 literal basis checks (all pass). Lean 4.36.0-rc2: lean --trust=0 -DwarningAsError=true OlsonStructuralCritic.lean, eight named arithmetic checks; standard propext, Quot.sound and (three checks) Classical.choice only. Neither Kneser, the group arguments nor the finite DP is Lean-formalized. Source PDF direct opening failed; exact relevant text was available via indexed pages 4, 5, 15, 16 of the cited preprint. The scoped priority search found related material but is not a comprehensive clearance.
