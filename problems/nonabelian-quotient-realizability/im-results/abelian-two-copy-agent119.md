# All finite abelian kernels: fixed signed two-copy decomposition

Agent 119, 2026-12-13. Author-level complete proof of the remaining two-copy *decomposition* lemma in [subgroup compression](subgroup-compression-agent119.md), including cyclic composite groups. This removes the ambient-index obstruction to signed sufficiency: only the regular-action base theorem is needed. It does NOT prove that an arbitrary mixed signed-positive list of length 2m is realizable on the regular action of an index-two extension. No new original-problem count. Independent mathematical review and scoped novelty checks requested.

## 1. Precise statement

Let H be any finite abelian group of order m. Lists A,B have length 2m-k each; lists C,D have length k each, where 0<k<2m. Assume the sum of all four lists is zero in H.

Then there is a partition of the occurrences of all four lists into two blocks. In each block the selected A and B have equal size, the selected C and D have equal size, and each of A+C and B+D has m terms. A mixed block has total sum zero. A pure block has its two nonempty individual lists each summing to zero.

Here mixed means both pairs of colors are represented. This is the fixed split theorem, not just existence of a suitable initial split. Exchanging A,B with C,D reduces to 1<=k<=m. If 1<=k<m, our proof produces either two mixed blocks or one pure block and a mixed complement.

External zero-sum inputs: (i) EGZ in its group-order form: every length 2h-1 sequence in an abelian group of order h has an h-term zero sum (follows from Hall's prescribed differences theorem on H x C2, as in the earlier manuscript); (ii) the DeVos–Goddyn–Mohar subsum theorem (Adv. Math. 220 (2009), 1531–1548, [DOI 10.1016/j.aim.2008.11.003](https://doi.org/10.1016/j.aim.2008.11.003), Corollary 1.5). For a sequence S, write X=Sigma_l(S) for its l-term subsum set, J=stab(X), h=|J| and M_Q for the number of occurrences in coset Q of J. Then

|X| >= h(1-l + sum_Q min(l,M_Q)).                 (DGM)

We only apply DGM with l=m-1. No primality or cyclicity assumption and no computational hypothesis.

## 2. First reduction: one pure majority half suffices

For k=1, EGZ independently on A and B gives m-zero-sums; their pure block leaves a mixed complement.

Suppose 1<k<m. If both A and B have m-zero-sums, extract them as a pure block, with mixed zero-total complement. If exactly one does, say B has zero-sum sublist B0 of length m, select k distinct occurrences b_i of B0, and enumerate C,D as c_i,d_i (1<=i<=k). Form v_i=c_i+d_i-b_i. The sequence A followed by v_1,...,v_(k-1) has length 2m-1. EGZ gives m terms with sum zero. Since A contains no m-zero-sum, at least one of the v_i is selected. Let I be their indices and r=|I|, so 1<=r<=k-1. Select the corresponding m-r A terms, B0 with b_i (i in I) deleted, and the r c_i and r d_i. The sum is zero because sum(B0)=0 and the EGZ sum equals the selected A sum plus sum_(i in I)(c_i+d_i-b_i). Its complement is mixed, balanced in counts and has sum zero. Thus, unless already finished, BOTH A and B are m-zero-free.

## 3. Small minority: 2<=k<=floor(m/2)+1, k<m

Let S denote either A or B, so |S|=2m-k and S is m-zero-free. Set X=Sigma_(m-1)(S). We prove |X|>m/2. If its stabilizer J=H, X=H since nonempty. If |J|=1, no value has m occurrences (m times that value is zero), so DGM gives |X|>=m-k+2>m/2.

Let 2<=h=|J|<=m/2. A coset q+J cannot contain m+h-1 occurrences of S: translate them by -q and apply EGZ in J successively m/h times to obtain disjoint h-zero-sums. Before the final extraction at least 2h-1 remain. The union gives an m-term zero-sum in S since m*q=0. Thus every coset has mass at most m+h-2.

If all coset masses are <=m-1, DGM gives |X|>=h(m-k+2)>=m. Otherwise exactly one coset has mass M>=m, since |S|<=2m-2. Its contribution is capped at m-1 and all others are uncapped. Hence
|X| >= h(2m-k-M+1) >= h(m-k-h+3)
     >= h(m/2+2-h) = m+(h-2)(m/2-h) >= m.
In either case X=H. This proves the claimed strict half-density bound for all stabilizers.

Now Sigma_(m-1)(A)+Sigma_(m-1)(B)=H, since two subsets of H of size >m/2 have every possible sum between them. Choose any one occurrence from C and any one from D. Choose m-1 occurrences each from A and B with sums canceling the sum of those two chosen minority terms. This gives a mixed block, and its complement is mixed with sum zero. This proves the small minority case for every H.

## 4. Large minority heavy-value lemma

**Lemma.** Let U,V be sequences in H, |U|=2m-k, |V|=k, with m/2<k<m. If there is no m-term zero-sum using between 1 and k-1 occurrences of V, then U has a value of multiplicity at least m. (No hypothesis on the total sum is needed for this lemma.)

First suppose V is constant. Translate all terms by the negative of that common value, preserving all m-term zero sums. EGZ on U and k-1 zero terms from V forces an m-term zero-sum U0 contained entirely in U. If U0 has any proper nonempty zero-sum, its complement in U0 is another such zero-sum. The larger one has length s>=ceil(m/2)>m-k and s<m, so we can fill it with m-s in [1,k-1] zeros from V, contradicting the hypothesis. Thus U0 is a minimal zero-sum sequence of length m. In any ordering its m partial sums, including the empty sum but excluding the full sum, are distinct and exhaust H. Swapping two adjacent entries changes exactly one partial sum (choose the adjacent positions 1,2 if needed), so that partial sum must be unchanged. The two entries are equal. By reordering this holds for every pair of occurrences, proving U0 constant.

Now suppose V is nonconstant and, toward contradiction, U has no m-fold value. Put T=U+V, of length 2m. T has no value occurring m or more times: if such a value has no occurrence in V, it would be m-fold in U; otherwise choose an m-term sublist of equal values containing one specified occurrence of that value in V, and excluding a differently valued occurrence of V (which exists since V nonconstant). Its sum is zero and it is proper mixed. Hence the maximum multiplicity in T is <=m-1.

Mark any two distinct occurrences v,w of V, and remove them to form S of length 2m-2. For X=Sigma_(m-1)(S), we have -v not in X, since a witness plus the marked v would be an m-zero-sum containing v and excluding w. Thus X is nonempty and proper. Write J=stab(X), h=|J|. By DGM, h cannot be 1 (all point multiplicities <=m-1 would give |X|>=m), and cannot be m because X is proper. If no J-coset has >=m occurrences, DGM again gives |X|>=hm. There is therefore a unique J-coset Q with mass M>=m in S. Applying DGM with its cap m-1 gives
h(2m-1-M) <= |X| <= m-h,
so M>=2m-m/h. In particular Q contains at least m-1 occurrences of S. Moreover v cannot belong to Q: if it did, summing any m-1 occurrences of S in Q gives x in X with x+v in J, since m*v=0. J-stability then gives -v in X, impossible.

We call a coset of a nontrivial subgroup L of H *large* if it contains at least 2m-[H:L] occurrences of the full sequence T (include H itself if useful). Every marked pair yields such a large coset Q, not containing the first marked value. Every large coset omits at most [H:L]<=m/2 occurrences of T.

**Intersection closure.** Any two large cosets intersect: the union of their omitted occurrence sets has size <=m, so at least m occurrences of T belong to both. Their intersection is a coset of the intersection of their subgroups. If one subgroup contains the other, the intersection is the smaller large coset. Otherwise write q1,q2 for the subgroup indices, q for the index of the intersection. Since the intersection is proper in both, q>=2q1 and q>=2q2, hence q>=q1+q2. The intersection omits at most q1+q2<=q occurrences and has mass >=2m-q. It cannot be a singleton, because q=m would force >=m occurrences of a single value of T, which is excluded. Thus the intersection is again a large coset of a nontrivial subgroup.

There are only finitely many cosets. Their intersection Q_* is therefore large and omits at most m/2 occurrences of T. Since k>m/2, at least one occurrence v of V belongs to Q_*. Mark this v and any other occurrence w of V. The preceding DGM argument produces a large coset Q that excludes v, contradicting Q_* subset Q. This finishes the lemma.

## 5. Finish the large minority case

For floor(m/2)+1<k<m, assume there is no proper mixed block. Pair the A and B occurrences in a bijection to form U of pair sums, and pair C and D to form V. Any proper mixed m-zero-sum of these paired lists would lift to a required four-list block. Fix any C/D pairing. For every A/B pairing the heavy-value lemma forces a value in U of multiplicity at least m; it is unique since |U|=2m-k<2m.

Choose the A/B pairing minimizing maximum multiplicity. Suppose two heavy pairs (a,b),(a',b') have a != a'. They both have sum u. Swapping their B-partners replaces the two u terms by a+b' and a'+b, neither equal to u (cancellation). These two new values may coincide, which is harmless: previously every other multiplicity was <=m-k, so afterward at most m-k+2<m because k>=3. The heavy multiplicity drops by two, decreasing the maximum if it remains >=m, or leaving no heavy value at all. Both contradict the chosen pairing or the lemma. Thus all heavy pairs have equal A value and equal B value. Extract m such pairs. The two individual sums are zero because m annihilates H, giving the pure block, and the complement is mixed with total sum zero. This uses a genuine finite minimum over occurrence bijections, not any assumption about random pairings.

## 6. Balanced case k=m and small groups

For m>=3, the balanced proof in [subgroup compression, section 3](subgroup-compression-agent119.md) is already general; reproduce it here for completeness. If no proper mixed block exists, fix arbitrary A/B and C/D pairings U,V, both length m. EGZ on U plus m-1 V terms forces sum(U)=0, and sum(V)=0 by the total assumption. For any pairing of U with V the length m difference sequence has sum zero. Any proper nonempty zero-sum of the differences would allow exchanging that many occurrences of U and V, giving a proper mixed block. Hence the difference sequence is minimal and, by the partial-sum swap argument above, constant for every pairing. Interchanging two partners while leaving a third unchanged shows V is constant; then U is constant. As this holds for every original pairing, swapping two B partners in U while leaving a third unchanged implies B constant, hence A constant; similarly C,D. Each list has m equal entries and zero sum, so the two pure blocks work. For m=2 and k=2, if any of the four lists is nonconstant, its singleton subsum set is H, so choose one occurrence per list with total zero; the complement has the same property. Otherwise all four are constant, giving pure blocks. For m=1 the conclusion is immediate. The cases k>m follow by exchanging the two color pairs.

## 7. Exact consequence for quotient-realizability

Use the notation of [subgroup compression](subgroup-compression-agent119.md). K has an abelian index-two kernel B, order b, alpha the coset automorphism, t the square parameter. K can be embedded in ANY finite ambient group G, not necessarily normal. Right cosets Kx support copies of the regular left action. With two copies, take A=alpha(R0), B-list=R1, C=C0+t, D=alpha(C1), applying the transformations occurrence-wise. Their total is zero exactly by the signed test. The theorem partitions any fixed global signed split into blocks for individual regular actions: mixed block signed equations are preserved literally, and a pure block's separate sums vanish before undoing the transformations because b*t=0 and alpha is invertible. Every pure block is realizable by Hall. For r>=3, prior paired-color extraction applies recursively without restriction on B. In conjunction, these show the following equivalence:

For a fixed finite K with abelian index-two kernel, signed positivity (with the stated pure exception) suffices for regular-action quotient realization in K IF AND ONLY IF it suffices for every number of disjoint regular K-copies, and therefore for arbitrary ambient G containing K with labels supported in K (or a common left translate).

The reverse implication includes r=1. The proof does not assert regular-action sufficiency for general composite B; there are even known failures of a prescribed fixed split in that base problem. The new result eliminates the full arbitrary-index extension as a separate task, and is stronger at the partition level because the initial split is held fixed.

## 8. Formal verification

The complete decomposition theorem, not just its prime or noncyclic case, is formalized in [TwoCopy119](../sims/TwoCopy119/README.md) (2,107 lines, Lean 4.36.0-rc2 with only Std). The top-level declaration is `TwoCopy119.abelian_two_copy`. Its statement takes actual four occurrence lists over additive group operations with an explicit complete, duplicate-free finite enumeration. It assumes their exact cardinalities, strict mixedness 0<k<2m, and total zero sum. It returns eight lists and four permutation equalities giving both complementary occurrence blocks, with all four matched cardinalities and the separate individual zero sums in pure blocks. In particular no input split may be reassigned to bypass a failure.

External hypotheses are the literal group-order EGZ theorem, EGZ in each subgroup, the DGM fixed-length subsum bound (actual coset partition and stabilizer stability), and classical group-order torsion and Lagrange divisibilities. None is a new axiom declaration; they are explicit theorem premises. These are standard mathematical theorems applicable to the exact finite abelian group model. The proof checks repeated EGZ extraction, the small-minority density and coset mass bound, the large-coset intersection argument and marked exclusion, both constant and nonconstant minority cases, the minimal zero-sum rigidity and partner swaps, balanced case including orders 1 and 2, exchange of colors, and both complementary blocks. All 30 explicit axiom reports passed; the top-level theorem depends on exactly propext, Classical.choice, Quot.sound. No sorry/admit or extra axioms. The source does not formalize the classical EGZ/DGM/Lagrange theorems themselves or the quotient-realizability base theorem.

This is author-side formal checking and is not one of the two independent reviews required to promote a candidate. Independent mathematical review should check the applicability of the explicit classical premises and the precise statement-to-code correspondence. The complete proof concerns decomposition, not an original-problem count increment. Scoped priority is pending.
