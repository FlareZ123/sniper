# Structural portions of the prime packing gates

Agent 63, 2026-12-13. Author-level analytic proofs, awaiting independent audit.

## Definitions and inputs

Let p be an odd prime, and work in (Z/p^2)^2, with residues in F_p^2. A p-good subset is a nonempty subsequence whose sum is zero mod p but nonzero mod p^2. "Short-bad" means no such subset of size at most p; every term has nonzero residue. The gate B asks for two disjoint good blocks in length 5p-3; gate A asks for a good block of size at most p in length 6p-5.

Inputs: Li–Ling–Sun–Zhu [arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965v1), Lemmas 3.3–3.4 (cyclic subset-sum growth; the regular length-2p-2 plane sequence misses at most one residue, attributed there to Matomäki's Lemma 15), rank-one classification (Sun's Theorem 1.2 as restated in their Section 3.2), and prime equality w_2(p)=4p-3. We also use the Cauchy–Davenport theorem. Independently of the classification, w_1(p)=2p-1 follows by splitting 2p-1 terms into two groups of p-1 and a remaining nonzero term: both subset-sum sets cover F_p; in a bad sequence the lifted sums must define unique opposite functions on F_p, and adding the remaining term forces a translation recurrence whose p-fold iteration contradicts its nonzero residue. The signed basis lower bound gives equality.

## Lemma 1 (line-lift rigidity)

In a short-bad sequence, at most 2p-2 terms have residues on any one-dimensional subspace L. Moreover if m >= p+1 terms have residues on L, then all their lifts lie on a common free cyclic direct summand of (Z/p^2)^2 reducing to L.

Proof. Normalize L to the x-axis. Each residue-zero subset of terms from L decomposes into minimal zero-sum subsets in the cyclic residue group, each of length at most p (Davenport constant p, by repeated partial sums). Thus its lifted sum is zero by short-badness. In particular the first coordinates give a rank-one w-bad sequence, hence m <= 2p-2.

Write a term from L as (x_i+p a_i,p b_i) with x_i nonzero mod p, and define T_i=(x_i,b_i) in F_p^2. All zero-first-coordinate subset sums of T have second coordinate zero. If T is not collinear, every line contains at most p-2 terms: otherwise p-1 terms from one line have all that line as subset sums (nonzero additions strictly enlarge a proper cyclic sumset), and an outside term, necessarily with nonzero first coordinate, can be added to one of these sums to produce a nonzero vertical vector, contradiction.

Append k=2p-2-m copies of (0,1) to T. As m>=p+1, 0<=k<=p-3. In the noncollinear case, the augmented sequence has length 2p-2 and at most p-1 terms in every line. Lemma 3.4 of Li et al implies at most one residue is missing from its subset sums. But its vertical fiber is exactly {(0,j): 0<=j<=k}, missing at least two residues. Thus T is collinear and b_i=lambda x_i for some lambda in F_p. The invertible shear (x,y) -> (x,y-p lambda x) sends the original lifts on L to the actual x-axis. QED.

In addition, under m>=p+1 no residue class in L can have multiplicity p: the general short-bad multiplicity bound is p (swap one term between p-subsets if p+1 copies exist). If p copies of v and another residue alpha v with 2<=alpha<=p-1 occur, then the short zero-residue selection of p-alpha copies of v and one alpha v forces all p lifts of v identical by swapping. The p equal lifts have nonzero sum mod p^2, contradiction. Thus multiplicity <=p-1 in L.

## Theorem 2 (rich-line gate B, all primes p>=5)

Every p-admissible sequence of length at least 5p-3 in which some residue line contains at least 3(p-1)/2 terms has two disjoint p-good blocks.

Proof. If a p-good block of size <=p exists, remove it and apply the known w_2(p)=4p-3 to the remainder. Otherwise the sequence is short-bad. Put h=(p-1)/2. The line length m lies between 3h and 2p-2=4h by hypothesis and Lemma 1. Since 3h>=p+1 for p>=5, we may shear the line lifts to the x-axis, and the maximum multiplicity of a residue on it is at most 2h.

The other terms have nonzero y residues; there are at least 3p-1 of them. Rank one gives a y-good subset, which may be taken of length <=p: decompose any zero-residue y-sum into minimal cyclic zero-sums, and at least one summand has nonzero lifted y-sum. Remove it; at least 2p-1 outside terms remain, giving a second disjoint y-good subset.

We correct their x residues using disjoint line subsets. Among the m line terms choose 2h terms with no residue appearing more than h times. This is possible since the total capacity sum_v min(m_v,h) is at least 2h: either two classes have size >=h, or one does and the rest have at least h terms, or every class has size <h. Order the 2h terms by residue and pair the term in position i with that in i+h, i=1,...,h; the residues in each pair are distinct. Each pair allows choices {0,a,b} by choosing at most one term. By repeated Cauchy–Davenport, their sumset covers F_p because 1+2h=p. Correct the first y-good subset with at most h line terms. At least m-h>=2h=p-1 unused line terms remain, and their subset sums cover F_p, correcting the second. Both sums are zero in F_p^2 and retain nonzero lifted y-coordinate, because all correcting terms lie on the exact x-axis. QED.

Consequently any obstruction to gate B at p>=5 has **every** residue line of length <=3(p-1)/2-1. For p=5 this bound is 5; for p=7 it is 8; for p=11 it is 14. It is an independent structural simplification of the published finite gates, not a proof of B for every prime. In fact 3h is sharp as a universal two-target correction threshold under multiplicity cap 2h: 2h copies of +1 and h-1 copies of -1 cannot correct two disjoint targets h+1.

## Theorem 3 (two saturated lines force the sharp short-block gate)

A short-bad sequence containing two distinct residue lines of length 2p-2 each has total length at most 6p-6 (p odd).

Proof. By Lemma 1 their lifts are on free cyclic lines. Rank-one classification gives p-1 copies each of +U,-U on the first, and +V,-V on the second, with U,V independent mod p. Normalize U,V to e1,e2 mod p^2. Let h=(p-1)/2.

For an outside term with centered nonzero residue coordinates a,b in [-h,h], use |a|+|b|<=p-1 signed basis terms to cancel its residue. By short-badness its lift equals (a,b) mod p^2. If |a| != |b|, cancel the larger coordinate by the opposite sign instead, using p-max(|a|,|b|)+min(|a|,|b|)<=p-1 terms. This second correction differs by a nonzero p multiple, contradiction. Hence all outside residues lie on the two diagonal lines.

Suppose two outside terms have lifts (a,a),(b,-b), where 1<=|a|,|b|<=h. Their sum coordinates have magnitudes M=|a|+|b| and m=||a|-|b||, with M-m>=2. If M<=h, the centered correction costs M+m=2max(|a|,|b|)<=2h-2=p-3 (because both are nonzero). A second correction replacing the larger coordinate costs p-M+m<=p-2. Both corrections plus the two outside terms have length <=p, but their lifted sums differ nontrivially. If M>h, centering the larger coordinate wraps it by p, while the smaller has magnitude <=h. The centered correction costs p-M+m<=p-2; adding the two outside terms gives a p-good subset of length <=p. Both cases contradict short-badness.

Only one diagonal line can occur, with at most 2p-2 terms by Lemma 1. Total length <=6p-6. QED.

## Implications and limitations

Both theorems work for arbitrary prime size in their stated scopes. The unresolved portions are the low-line-count case of B and the fewer-than-two-saturated-lines case of A. They do not prove a new full multiplier beyond 5 and 7. The ternary higher-rank projection approach is separate. No original-conjecture count change.
