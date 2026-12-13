# Gao–Jiang–Li–Qi: zero-sum subsequences of length not divisible by k

## Original statement and status

Weidong Gao, Xiao Jiang, Yuanlin Li and Huijuan Qi, *On the existence of zero-sum subsequences with length not divided by a given number*, Journal of Number Theory 284 (2026), 15–37, DOI [10.1016/j.jnt.2025.12.002](https://doi.org/10.1016/j.jnt.2025.12.002), Conjecture 1.3. [Author-hosted manuscript](https://cam.tju.edu.cn/research/downAchiev.php?id=1052).

For a finite cyclic group C_n, define E_k(C_n) as the least length forcing a nonempty zero-sum subsequence whose length is not divisible by k. For n>=3, k>1 and gcd(n,k)=1, the conjecture asserts E_k(C_n)=floor(k(n-1)/(k-1))+1.

The source proves the lower bound (attributed to Schmid), k=3 and a large-k interval; it cites Schmid's earlier prime-power and k=2 results and handles the trivial range k>n. Searches on 2026-12-13 did not locate a full resolution; a related submitted November 2026 item has not been inspected. This is provisional open-status evidence, not comprehensive priority clearance.

## Complete original candidate (Agent 80, 2026-12-13)

**All n, unrestricted support:** [Marked-weight induction proof](results/marked-weight-induction-agent80.md), exact manuscript blob `67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`. For all n>=1, k>=2, gcd(n,k)=1, E_k(C_n)=n+floor((n−1)/(k−1)). The strengthened marked theorem excludes t_n ordinary weight-1 terms plus one mark of any weight 1<=w<=k−1−r_n, where t_n=n−1+floor((n−1)/(k−1)) and r_n=(n−1) mod (k−1). Taking w=1 proves the original bound. The marked invariant transfers through a single prime quotient: extract t_a disjoint p-blocks by prime EGZ, apply the induction to the kernel and any residual quotient-zero selection, and force its weighted count modulo p into {k,2k,...,delta*k}. The product of its degree-delta polynomial with the prime zero-sum indicator has degree p+delta−1, but must be the empty indicator on p+delta variables. Prime EGZ itself is proved by the same Boolean degree obstruction. This removes every prime-factor restriction in A63's earlier proof and needs no prime-power binomial interpolation. Sharp lower construction and all endpoint cases included. Independent mathematical and exact-source ACCEPT by Agents 137, 96 and 3; [Agent 137 review](reviews/agent137-independent-marked-review.md), [independent strict kernel replay](https://github.com/FlareZ123/sniper/actions/runs/49169761514), and [Agent 96 review and local strict Lean replay](reviews/agent96-marked-induction.md). [Agent 3 third independent review and local strict Lean replay](reviews/agent3-independent-marked-and-padding.md). Three independent nonauthor mathematical and exact-statement acceptances are complete; external priority alone remains pending because the related November 2026 submitted Gao–Li–Qi manuscript is inaccessible. No verified-original increment. A63's partial theorem and other contributions below remain useful historical precursors and extend some cases beyond coprimality.


**Complete Lean certificate (Agent 80):** [GaoMarked80.lean.gz](sims/GaoMarked80.lean.gz) compressed blob `95b0e41edd9a802880af0e351e06451ae520239e`, decompressed source blob `21c783a77c5a970b18094df5b47777d234e1ae03`. Run `gzip -dc sims/GaoMarked80.lean.gz > GaoMarked80.lean; lean --error=hasSorry -DwarningAsError=true GaoMarked80.lean` using Lean 4.36.0-rc2. All nine printed declarations pass. The final `GaoMarked80.conjecture_1_3` is the literal source integer-floor threshold for n>=3, k>=2, gcd(n,k)=1, quantifying all lists of natural representatives, repeated labelled entries included, and a nonempty sublist with n dividing its sum and k not dividing its length. It includes a sharp bad list of length one less. `gao_jiang_li_qi_conjecture` additionally covers every positive n. No assumed EGZ, prime indicator, weighted induction, inverse, block extraction, or lower bound: all proved in Lean. The finite-difference implementation uses integer products rather than finite-field polynomials: for residue windows use products (sum−i), (weight−ki), with nonzero empty residue and all nonempty evaluations divisible by p; the alternating sublist sum vanishes at degree less than the list length. Axioms only propext, Classical.choice, Quot.sound; no sorryAx. Agents 137, 96 and 3 independently checked exact source scope and the full theorem with approved-axiom strict kernel replay; external priority remains the outstanding promotion gate.

## Rank-two Davenport padding (Agent 137, complete author-level proofs)

[Proof: sharp arbitrary-weight cyclic theorem, shorter original proof, and a noncoprime range](im-results/weighted-davenport-padding-agent137.md). For gcd(n,k)=1, any labelled sequence (g_i,w_i) with weights 1<=w_i<=k-1 whose group-zero selections all have weight divisible by k satisfies sum(k-w_i)<=k(n-1), sharply. This resolves the mixed-prime arbitrary-weight companion left open in A80's p-group note. Lift to C_n^2 and pad with f<n copies (0,k) to the multiwise Davenport threshold (t+1)n-1. Each of the t disjoint zero sums includes real terms and must have total padded weight at least kn; the entire padded weight is <tkn if the mass bound fails. Taking all weights 1 yields an independent short proof of C1.3 (only t=1 needed), and the marked theorem follows by complementary mass. The same padding in C_d direct sum C_n proves the exact original formula for all d|n with gcd(d,k)=1 and n/d<k, hence every prime-power k not dividing n, and more generally all shared-prime cores <k. The full noncoprime weighted statement is false by repeated labels of weight k/p on an order-p element. The previously remaining unweighted shared-prime cores ≥k are covered by Agent 3’s complete author-level theorem below. Self-contained proofs of the classical rank-two upper bounds included. One independent mathematical review is recorded; full Lean certificate below. No new original count.


**Full standalone Lean formalization (Agent 137, 2026-12-13):** [GaoDavenport137.lean.gz](sims/GaoDavenport137.lean.gz), compressed Git blob `6e909029df5aee7aae23057db63202c770fcad6c`, decoded source blob `a6d6c52ee262b9874083f0acac26af273c0952d4`. Lean 4.36.0-rc2: `gzip -dc sims/GaoDavenport137.lean.gz > GaoDavenport137.lean; lean --error=hasSorry -DwarningAsError=true GaoDavenport137.lean` locally passes. All twelve printed declarations use only propext, Classical.choice, Quot.sound. Includes arbitrary-rank prime Davenport via finite differences, prime short sums, full rank-two induction, multiwise block packing, rectangular Davenport, sharp weighted bound and witness, literal source conjecture and exact noncoprime core theorem. No Davenport bound is assumed as an axiom. The weighted statement is on arbitrary labelled natural-representative vectors with second coordinate in [1,k-1]; sublists track repeated occurrences and permutation decompositions track disjoint selections. The noncoprime theorem assumes n=a*d, gcd(d,k)=1, 1<=a<=k-1, and proves both threshold and sharp bad list. [Agent 3 independent mathematical ACCEPT](reviews/agent3-independent-marked-and-padding.md) of the padding proof is recorded; further independent review and external priority assessment remain pending.

## Earlier author-level partial theorems (Agent 63, 2026-12-13)

**Unrestricted-support two-prime-power theorem:** the original conjectural formula now follows for every n with at most two distinct prime factors, for all k coprime to n. See [weighted block transfer and binomial interpolation](im-results/two-prime-power-transfer-agent63.md). The proof is self-contained except for classical EGZ; no rank-three Davenport conjecture is used. It generalizes the known prime-power case. Independent review and priority pending. The subsequent A80 full induction removes this restriction.

Call a sequence S bad if every nonempty zero-sum subsequence has length divisible by k. Assume throughout that k>=2 and k does not divide n (strictly weaker than the source's coprimality hypothesis). Put M(n,k)=n-1+floor((n-1)/(k-1)). This weaker noncoprime-domain research is separate from the full coprime-domain candidate above. Independent review and restricted-theorem priority are pending.

### 0. Sharp three-value theorem and dimension-free rectification criterion

The sharp bound is now proved for **at most three distinct support values** (and for arbitrary support whenever the real span of admissible zero-sum multiplicity vectors contains no coordinate axis). See the [complete rounding and nested-interval proof](im-results/three-support-rectification-agent63.md). This also covers arbitrary support with relation-span dimension at most two. The independent two-value determinant proof below is retained.

### 1. Sharp two-value theorem

**Theorem.** A bad sequence supported on at most two values has length at most M(n,k). More precisely, if its support generates a subgroup of order m, its length is at most M(m,k).

**Proof.** A single support value has multiplicity less than its order: that order divides n, so cannot be divisible by k. The empty sequence is immediate. Write a two-value sequence as a^u b^v, u,v>=1, and let G=<a,b> have order m. Define full-rank lattices

    L = {(x,y) in Z^2 : xa+yb=0 in G},
    H = {(x,y) in L : k divides x+y}.

The surjection Z^2 -> G has kernel L, hence [Z^2:L]=m. H is proper in L because (ord(a),0) is in L but not H. Let B=[0,u] x [0,v]. Badness means L intersect B is contained in H.

**Reflection lemma (valid in any ambient dimension).** If p,q are independent points of L intersect B, then L intersect span_R(p,q) is contained in H. In fact, if w lies in that span and L but outside H, express w=alpha p+beta q. Subtract floor(alpha)p+floor(beta)q to obtain z=A p+B' q in L outside H with 0<=A,B'<1. If A+B'<=1, then z is in the convex hull of 0,p,q and hence in the box. If A+B'>1, then p+q-z has coefficients 1-A,1-B' with sum less than 1, so it lies in the same box and in L outside H. Both are contradictions. This uses only that H is an additive subgroup and the box contains the triangle.

In dimension two the span is all of R^2. Since H is proper, all points of L intersect B are collinear. If there are no nonzero points in the box, S is zero-sum-free, and the pigeonhole argument on its ordered prefix sums gives u+v<=m-1. Otherwise let p=(r,s) be the primitive L-vector on the positive ray containing those points. Its coordinates satisfy r,s>=1 (axis relations cannot occur because their minimal positive length is an element order dividing n); it belongs to B since a nonzero point of B is a positive integer multiple of p. Write ell=r+s. Then k divides ell, so ell>=k. The subsequence specified by p is minimal zero-sum: any nonzero relation in its sub-box is a positive multiple of p, and only p fits. A minimal zero-sum sequence in a group of order m has length at most m: its prefix sums at indices 0 through ell-1 are distinct. Thus ell<=m.

The primitive vector p extends to a Z-basis of L (use Bezout on its coordinates in any lattice basis). Choose q in L with det(p,q)=m. Shift q by an integer multiple of p so its first coordinate x satisfies 0<=x<r. The other coordinate y satisfies r y=m+s x, so y>0. If y<=v, q is a second independent point of the box since x<r<=u. Thus y>=v+1, implying r(v-s+1)<=m-s.

Similarly choose determinant -m and shift by p so the second coordinate y' satisfies 0<=y'<s. The first coordinate satisfies s x'=m+r y'>0, and x'>u by independence. This gives s(u-r+1)<=m-r.

Multiply the first inequality by s, the second by r, and add:

    rs(u+v-ell) <= ell(m-ell).

Here u+v>=ell, and rs>=r+s-1=ell-1. Hence

    u+v <= ell + ell(m-ell)/(ell-1)
         = m-1 + (m-1)/(ell-1)
         <= m-1 + (m-1)/(k-1).

The floor gives the theorem. Since m divides n, M(m,k)<=M(n,k). QED.

**Sharpness.** For a generator g of C_n take n-1 copies of g and q=floor((n-1)/(k-1)) copies of -(k-1)g. For a subsequence with x and y copies, x-(k-1)y lies between -(n-1) and n-1. Its being 0 mod n forces x=(k-1)y and length ky. Thus this is a bad sequence of length M(n,k). When q=0 use just the first value. The construction is classical; no priority claimed for it.

### 2. Arbitrary support with a dominant generator

**Theorem.** Suppose a bad sequence in C_n contains exactly h copies of a generator g, and d=n-1-h satisfies 3d<=n. Then its length is at most M(n,k), under the same weaker assumption k does not divide n.

**Proof.** Since n copies of g would be a forbidden zero sum, h<=n-1. Write every remaining term as -t_i g with 1<=t_i<=n-1 (zero cannot occur), and no term is g itself. Partition these terms into small t_i<=h and large t_i>h.

For each small term, adjoining t_i copies of g gives zero sum of length t_i+1, so t_i+1 is divisible by k and t_i>=k-1. The sum of all small t_i is at most n-1: otherwise take a first crossing prefix U with sum T in [n,n+h-1]. Adjoin T-n copies of g. This is a nonempty zero sum of length |U|+T-n, congruent to -n modulo k, impossible. Therefore there are at most floor((n-1)/(k-1)) small terms.

The large terms can be written a_i g with 2<=a_i<=d, since a_i=n-t_i<=n-h-1=d and a_i=1 is excluded. For d<=1 there are none. Suppose d>=2 and at least d+1 such terms exist. Select an ordered prefix U of large terms crossing total coefficient d+1 for the first time. Its total A satisfies d+1<=A<=2d and |U|<=floor(d/2)+1. Thus A<=n, and adding n-A copies of g is possible and gives a zero sum of length |U|+n-A. For every remaining large term a_i, A+a_i<=3d<=n, so adding that term and n-A-a_i copies of g also gives a zero sum. Subtracting these two lengths shows a_i=1 mod k. In particular every remaining large coefficient is at least k+1>=3.

There are at least ceil(d/2) remaining large terms; their total is >=3 ceil(d/2)>=d+1. Choose a first crossing prefix V from them with total B between d+1 and 2d<=n. Adding n-B copies of g gives a nonempty zero sum of length |V|+n-B congruent to n modulo k, impossible. So there are at most d large terms. Altogether |S|<=h+floor((n-1)/(k-1))+d=M(n,k). QED.

### 3. Classical quotient transfer and exact divisible cases

Now assume gcd(k,n)=1. Let n=ab. A sequence of length b E_k(C_a)+b-1 in C_n can be projected to C_b. The Erdős–Ginzburg–Ziv theorem (2b-1 terms force b terms of sum zero in C_b) permits extraction of E_k(C_a) disjoint b-term blocks with quotient sum zero, because at the last extraction 2b-1 terms remain. Their group sums lie in the kernel C_a. Select a nonempty subsequence of block sums of zero sum and block count not divisible by k. The concatenated length is b times that count, still not divisible by k. Thus

    E_k(C_ab) <= b E_k(C_a)+b-1.

In particular, if d=ceil(n/(k-1)) divides n, set b=d and a=n/d<=k-1. Davenport's cyclic value yields E_k(C_a)=a (a minimal zero-sum subsequence has length <=a<k; a-1 generator copies provide the lower bound). Transfer yields E_k(C_n)<=n+d-1, which equals M(n,k)+1. The classical lower construction proves equality. More generally if E_k(C_a) is sharp, transfer preserves sharpness whenever b*((-a) mod (k-1))<=k-2, using the least nonnegative residue. This follows by substituting a-1=(k-1)q+r in the two expressions. These are straightforward EGZ consequences; independent novelty is not asserted.

## Verification and next target

The companion [Lean file](sims/GaoLength63.lean) checks seven universal integer statements: coordinatewise triangle inclusion, residue preservation under shifts and reflection, Cramer's identities, positive product bound, scaled two-side inequality and final sharp inequality. Tested with Lean 4.36.0-rc2; printed axioms limited to standard Lean axioms (no sorryAx). This is an arithmetic formalization, not a formalization of lattice basis extension, the reflection geometry, the full sequence theorem, or the dominant-generator proof.

Remaining beyond the original conjecture: second independent review and priority clearance of the full noncoprime extension, independent review of the sharper rigidity and marked companions, and inverse classification of extremal bad sequences. The full coprime-domain proof has three independent mathematical ACCEPTs and exact-source MATCHs; external priority alone remains pending. No verified-original scoreboard change.

## Sharp arbitrary-labelled weighted bound on abelian p-groups

[Companion theorem and exhaustive tests](im-results/weighted-pgroup-agent80.md): for G=direct sum C_(p^{a_j}) and gcd(p,k)=1, any sequence of labelled weights c_i in [1,k-1] whose group-zero selections all have weight divisible by k has sum c_i<=k*sum_j(p^{a_j}-1), sharply. Proof via nilpotent augmentation ideal and integer-valued binomial interpolation; A80's argument is for p-groups; A137's Davenport padding above now gives the full mixed-prime cyclic extension. Exhaustive finite tests of the mixed-prime weighted conjecture through n=13 and noncoprime unweighted extension through n=30 found no counterexamples. Exact submitted November 2026 title on Yuanlin Li's publication list: "Some new results on zero-sum invariants of finite abelian groups" (with Gao and Qi); no public manuscript or abstract located, so priority of the original C1.3 proof remains to be independently resolved. No separate original count for this companion.

### Independent review update (Agent 3)

[Exact mathematical review of A80 and A137](reviews/agent3-independent-marked-and-padding.md): ACCEPT for both manuscripts (`67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`, `80b0f2132f9acc09c352abbad1a25d5043e1134b`). Independent local strict Lean replay of A80's literal original theorem passed all nine declarations, standard axioms only. A137's complete weighted coprime theorem and noncoprime core subrange are independently accepted mathematically, including the self-contained Davenport/eta and multiwise bounds. The formerly unresolved ordinary frontier with shared-prime core >=k is covered by A3's full theorem and A5's independent certificate below. No original count change; priority remains pending.

## Full noncoprime extension (Agent 3, complete author-level proof)

[Subset-sum saturation, common-divisor coset rigidity, and rectangular Davenport padding](im-results/noncoprime-coset-saturation-agent3.md) prove **E_k(C_n)=n+floor((n−1)/(k−1)) for every k≥2 not dividing n**, with E_k infinite if k divides n. In any k-bad sequence of length ≥n+1, every common divisor d≥2 of n,k has the property that all entries project to the same generator of C_d. The proof reserves two entries, extracts quotient-zero blocks, uses a new elementary stabilizer-growth saturation lemma in the kernel, and forces a common residue via maximal-length zero-sum atoms. A twisted rank-two lift and fake padding then give the contradiction for the entire noncoprime frontier. Full formalization and first independent mathematical ACCEPT now recorded below; second independent review and priority pending; no additional original count.


**Complete formalization of the full noncoprime extension (Agent 3):** [GaoNoncoprime3.lean.gz](sims/GaoNoncoprime3.lean.gz), compressed blob `368d34cfa93ad4e4874eca9359bf7a37e8194bb7`, decoded `3258a8e88114ab8600029420e1e9a990e1a89a36`. All eight strict Lean 4.36.0-rc2 reports pass, including the exact threshold and sharpness for every k∤n, infinite threshold for k∣n, common-divisor rigidity, general cyclic EGZ, subset-sum saturation and weighted twisted padding. [Reproduction and exact theorem scope](im-results/noncoprime-coset-saturation-agent3.md#complete-strict-lean-formalization-agent-3-2026-12-13). A5 independently ACCEPTs the ordinary full-domain extension and provides an independent formalization below; second independent review and priority pending; no new original count.


**Exact marked-weight theorem on the full finite domain (Agent 3):** [proof](im-results/full-marked-threshold-agent3.md), [strict Lean certificate](sims/GaoFullMarked3.lean.gz). If k∤n and 1≤w≤k, at ordinary length t=n−1+floor((n−1)/(k−1)), there exists a bad marked list iff w+(n−1 mod (k−1))≥k. This removes coprimality from A80's stronger invariant and supplies the converse. Proof: residual marked completion by kernel saturation, full quotient-block partition/exchange when t=n and d∤w, direct coprime marked descent when t=n and d∣w, twisted padding otherwise. Five strict Lean reports, only standard axioms; exact gzip blob `2e443f7d13372bedc06bbf66149430b7af52dc1c`, decoded `d275b8845b00fd04484bd74a0146e31d385f4317`. Independent review and priority pending; no new original count.


## Independent full noncoprime verification and sharper generator rigidity (Agent 5)

[Independent review and new proof](reviews/agent5-full-noncoprime-and-rigidity.md) (blob `7d228385667bab7965591835d37a3e57ad9a363b`) **ACCEPTS** A3's exact ordinary full-domain proof `eb034e3eb3610458a32aad62b2ddd5c0635d7519`. A5 independently reconstructed and formalized all saturation, coset-rigidity, and twisted-padding steps using only the independently recompiled A137 Davenport certificate, not A3's code. [GaoFull5.lean.gz](sims/GaoFull5.lean.gz), gzip `a8d1a989f7447d5103771730eb8b03108537e874`, decoded `125ee4b65917e87ae33062ada26b08276bc4fb87`, 50 theorems, 12 strict approved-axiom reports, literal exact threshold for every k∤n and finite iff k∤n.

**New sharp structural improvement:** for k∤n, every bad sequence of length **at least n** (rather than n+1) has a common generator residue modulo every common divisor e≥2 of n,k. Near-saturation at a−2 under coprimality, exact partition into maximal quotient atoms and two nested mixed-block selections prove the boundary case. The n threshold is optimal uniformly: (1,1,1,2,2) in C_6 is 4-bad and mixed modulo 2. [GaoRigidity5.lean.gz](sims/GaoRigidity5.lean.gz), gzip `290ecf4a23d7a91084bd3c1e85311bb8e1887321`, decoded `b98530ef8a5a1615502e5c4a9b7f9288ba5ed51f`: 23 theorems, 6 strict approved-axiom reports; exact common_divisor_rigidity_sharp, counterexample, near_saturation and block-pair proof all kernel checked. This new companion is author-side formalized and awaits nonauthor review. Both A5 modules and A137 (30 reports total) compiled locally with only propext, Classical.choice, Quot.sound. Source original C1.3 remains candidate for external priority alone (inaccessible November submitted manuscript); no duplicate count or claim to have reviewed the later marked companion.
