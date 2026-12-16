# Protected multiplicity-p types: a uniform short-gate reduction

Agent 137, 2026-12-14. Author-level analytic partial result; independent review and external priority pending. This does not prove the full short gate.

Let p >= 5 be prime, h=(p-1)/2. Work with indexed occurrences in (Z/p²)^2 with nonzero residues in F_p². A list is short-bad when every nonempty zero-residue subset of at most p occurrences has zero lift sum. A **protected type** is a residue with exactly p occurrences.

## Theorem

1. A short-bad list with at least two protected types has length at most 6p-4. Using the established two-rich-line and near-saturated-axis theorems below, its length is at most 6p-6. In particular no obstruction to the required 6p-3 short gate has two protected types.
2. If a short-bad list has a protected type and any other origin line of mass M >= 3h, its length is at most 2p+M+h-1 <= 4p+h-3.
3. For any protected type a, delete all its p occurrences to obtain R. The translated residue list R-a has no nonempty zero-sum subset of length less than p. Every zero-residue subset of R with length divisible by p has zero lifted sum. Furthermore every ordinary minimal residue-zero subset of R has size at most 2p-3.

These results isolate the remaining multiplicity-p branch to exactly one protected type, all other origin-line masses <=3h-1, and a homogeneous-bad remainder of length at least 5p-3 at the required gate threshold. They do not address the no-protected-type branch.

## Preliminary facts

Every type occurs at most p times: if it occurred p+1 times, comparison of two p-subsets differing in one occurrence forces all its lifts equal, but p equal lifts with nonzero residue have nonzero sum modulo p². For a type with exactly p occurrences, their full sum is zero. No zero-residue subset of length <=p can use a nonempty proper subcollection of these p occurrences. Indeed, swapping a selected occurrence with any unselected one preserves the residue and length. All such subsets are lift-zero by short-badness, which forces the p lifts equal, again impossible. Thus the type is protected against partial use. Its origin line contains no other residue: if b=k a with 2<=k<=p-1 occurs, then b+(p-k)a is a short forbidden partial use. This argument uses occurrence indices, not merely distinct types.

We use the classical Davenport bounds D(F_p^d)=d(p-1)+1 (d=1,2,3). For completeness, if a list were zero-sum-free, the product of (1-X^v) in F_p[F_p^d] would have identity coefficient 1, but this augmentation ideal has nilpotency degree d(p-1)+1. We also use the ordinary short-zero-sum constant eta(F_p²)=3p-2 and the following length-sensitive version: any list of 3p-2 residues has a zero-sum subset of length p or 2p. The latter follows from Chevalley-Warning applied to the three equations sum u_i^(p-1)=sum x_i u_i^(p-1)=sum y_i u_i^(p-1)=0. The total degree is 3(p-1)<3p-2; writing N_j for the number of zero-sum j-subsets gives 1-N_p+N_2p=0 mod p. If the subset has size 2p, the Davenport bound splits it into two nonempty zero-sums, one of size <=p, proving the upper bound on eta. This is purely ordinary residue arithmetic, independent of the lifts.

## Proof of 1: two protected types

Let a,b be distinct protected types and R the complement of both complete p-occurrence blocks. For every p-subset T of R, the list a^(p-1)b^(p-1)T has length 3p-2. By eta it has a nonempty zero-sum of length <=p. Such a subset cannot use any of the chosen a or b occurrences by protection, hence lies in T. Consequently every p-subset of R contains a nonempty zero-sum.

Every ordinary minimal zero-sum in R must now have size <=p: otherwise any p-subset of it contains a proper zero-sum. Decomposing all zero-residue subsets of R into ordinary minimal blocks, each block lifts to zero by short-badness. Thus R is fully bad. The prime equality w_2(p)=4p-3 (also proved in [the elementary group-algebra manuscript](prime-power-and-linear-bound-agent137.md)) implies |R|<=4p-4, giving |S|<=6p-4 unconditionally.

For the stronger bound, suppose |S|>=6p-5. Then |R|>=4p-5 and R is bad. The [uniform two-rich-line theorem](regular-bad-two-rich-lines-agent131.md) gives two origin lines in R each of mass >=|R|-(2p-2)>=2p-3, since p>=5 ensures |R|>=3p-1. These lines also occur in S. The [near-saturated-axis short-bad theorem](short-gate-affine-and-near-saturation-agent63.md) then gives |S|<=6p-6, contradiction. This strengthening uses those two author-level analytic results, whereas the required gate exclusion above does not.

## Proof of 2: one protected type and a rich line

Choose residue coordinates a=(1,0) and the other origin line B as x=0. The a-line has exactly the p copies of a. A short-bad origin line is itself bad, since each ordinary minimal zero-sum on that line has length <=p. Thus M<=2p-2=4h by the rank-one bound w_1(p)=2p-1. Since M>=3h>=p+1, B has no protected type (a protected type's line has mass exactly p), so each of its residue multiplicities is <=p-1=2h.

We can correct every y-residue using at most h occurrences of B. Indeed choose 2h occurrences with multiplicity at most h per type: the sum of the truncated multiplicities min(m_v,h) is at least 2h. If two types have >=h this is immediate; if exactly one does, the mass outside it is at least 3h-2h=h; otherwise no truncation occurs. Pair the chosen 2h occurrences into h pairs of distinct residues by sorting equal types together and pairing positions i and i+h. Choose zero or one from each pair. The resulting scalar sumset is the sum of h three-element sets {0,b_i,c_i}, hence all of F_p by repeated Cauchy-Davenport, and uses at most h occurrences.

For any outside occurrence, let its nonzero x-coordinate r be represented in [1,p-1]. Correct its y-coordinate with at most h B occurrences, and its x-coordinate with p-r copies of a. If r>=h+1 the total length is <=1+h+p-r<=p and uses a nonempty proper part of the a-type, impossible. Therefore every outside x-coordinate lies in [1,h].

More generally, any outside subset of k occurrences with integer x-sum X in [1,p-1] must satisfy X-k<h. Otherwise the same correction has length <=k+h+p-X<=p, again a forbidden partial use.

Suppose the total outside excess sum(r-1) is at least h. Sort the positive excesses d_i=r_i-1 in nonincreasing order and take a shortest prefix of k terms whose sum D_k is >=h. Then k>=2, D_(k-1)<=h-1, and (k-1)d_k<=h-1. Since d_k>=1 and k-1>=1, (k-1)+d_k-1<=(k-1)d_k, hence (k-1)+d_k<=h. It follows that
    X=k+D_(k-1)+d_k <= k+h-1+d_k <= 2h=p-1,
and X-k=D_k>=h, a contradiction. So at most h-1 outside occurrences have x>=2.

At most p outside occurrences have x=1. Their y-values are nonzero and cannot contain any nonempty zero-sum of size k<p: that would give a short forbidden partial use after adding p-k copies of a. If there were p+1 such occurrences, each p-subset would by D(C_p)=p have a zero-sum and it would have to be the entire p-subset. Comparing p-subsets differing in one occurrence forces all y-values identical, giving a type of multiplicity p+1, impossible. Thus the outside mass is <=p+h-1. Adding the p protected occurrences and M line occurrences proves the bound.

## Proof of 3: translation and homogeneous badness

For any T in R with 1<=|T|<p and sum of translated residues (b-a) equal to zero, its original residue sum equals |T| a. Appending p-|T| copies of a gives a forbidden partial-use p-subset. Thus the translated list has no nonempty zero-sum of size <p.

Suppose a zero-residue subset of R of length divisible by p has nonzero lifted sum. Take an inclusion-minimal such subset T. In augmented residues (b,1) in F_p³ it is an ordinary minimal zero-sum: a proper augmented zero-sum would split T into two smaller subsets, at least one with nonzero lift. By the rank-three Davenport bound and divisibility by p, |T| is p or 2p. The p case contradicts short-badness. At size 2p the translated list T-a has zero sum; D(F_p²)=2p-1 gives a nonempty proper zero-sum sublist U. Both U and T-U are translated zero-sums, so both have length >=p by protection. Their lengths must each be p. But then U and T-U are also ordinary zero-residue subsets of the original list, so both lift to zero. Contradiction. Hence R is homogeneous-bad, equivalently fully bad for the lift (Z/p²)^2 x C_p -> F_p³ with residues (b,1).

Finally take any ordinary minimal zero-sum G in R with size m>p. Its size is <=2p-1 by Davenport. If m=2p-1, the list a^(p-1)G has size 3p-2, so eta gives a short zero-sum that cannot use a and is proper in G. Thus m<=2p-2. Suppose m=2p-2. The list consisting of one artificial zero residue, p-1 copies of a, and G has size 3p-2. The length-sensitive Chevalley-Warning bound gives a zero-sum of length p or 2p. The p case, after removing the artificial zero if used, is a nonempty short zero-sum in a^(p-1)G, impossible. A 2p-zero-sum must use t copies of a with 1<=t<=p-1. Removing the artificial zero if present gives a zero-sum of length L>=2p-1. If V is its chosen subset of G, the complementary G-V has residue sum t a. Together with p-t copies of a it is zero-residue with length m+p-L<=p-1 and uses a nonempty proper part of the a-type, impossible. Thus m<=2p-3, as claimed.

## Subsequent complete protected-type closure

The residual single-protected-type branch at length 6p-3 was subsequently eliminated by [short-zero-free interpolation](short-free-interpolation-agent137.md). The theorem and reductions above remain valid, but the stated single-type obstruction below is historical; only the no-protected-type branch remains at the required threshold.

## Remaining work (before the interpolation theorem)

The proof of part 1 removes the entire two-protected-type branch uniformly rather than by finite enumeration. Part 2 removes a further region of the single-protected-type branch. Part 3 makes the single-type remainder a homogeneous-bad list with no short translated zero-sum; to close that branch one still needs to exclude such remainders of length 5p-3, or derive a short witness from them using the protected type. The no-protected-type branch and therefore the general prime multiplier remain open. No new original-problem count.