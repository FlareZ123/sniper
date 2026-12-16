# Two weights suffice for Nowakowski's Conjecture 4.2 (Agent 18)

**Status:** Complete independent alternative counterexample, with a sharp block-length theorem and exact measure at base 9. Also an independent mathematical ACCEPT of Agent 25's frozen original proof (see §6). One conjecture, not a second result count. The new alternative is author-level pending nonauthor review.

## 1. Literal statement and explicit counterexample

The source is P. Nowakowski, *Conditions for the difference set of a central Cantor set to be a Cantorval. Part II*, [arXiv:2307.08102v1](https://arxiv.org/abs/2307.08102), p. 16, Conjecture 4.2 (journal DOI [10.1016/j.indag.2025.03.005](https://doi.org/10.1016/j.indag.2025.03.005)). For a central Cantor set C(a) obtained by successive removal of central open fractions a_n in (0,1), does nonempty interior of C(a)-C(a) imply that 0 belongs to that interior?

**No.** Take a=(11/45,7/17,11/45,7/17,...). Then

* [13/45,1/3] is a subset of C(a)-C(a);
* for every n >= 1, (9^(-n),(7/5)9^(-n)) is a genuine complementary gap, including both endpoints in the difference set;
* the Lebesgue measure of C(a)-C(a) is exactly 4/5.

A second example is a=(9/40,11/31,9/40,11/31,...), with gaps (8^(-n),(11/10)8^(-n)) and nonempty difference interior.

To construct both, let B=9 or 8, take E to be the subsum set of the positive sequence

    7/B, 3/B, 7/B^2, 3/B^2, ...

and R=10/(B-1) its total sum. In either case R<3/2. At the two positions of any block the current total and remaining tail, in units B^(-j), are respectively (10+R,3+R) and (3+R,R). The two terms 7 and 3 each exceed the corresponding remaining tail. Therefore the two equal end subintervals in each cylinder are disjoint and the central removal fractions are

    (4-R)/(10+R), (3-R)/(3+R).

The compact subsum set E/R is exactly the central Cantor set with those periodic fractions (finite prefix cylinders converge uniformly in diameter to zero). Substituting B=9 and B=8 gives the claimed fractions, all strictly between 0 and 1. This explicitly matches the source's central-removal definition, not merely a generic self-similar compact set.

Write D=E-E. By termwise subtraction of independently selected bits,

    D = { sum_{j>=1} s_j B^(-j) : s_j in S },
    S = {0, +-3, +-4, +-7, +-10}.

All nine digits really occur, and every such digit sequence is a difference of two binary subsum sequences. The expansion map is continuous from the compact product S^N, so D is compact; its hull is [-R,R].

## 2. Interior by complete residues

**Lemma.** Let B>=2 be an integer and S a finite subset of Z containing zero and meeting every residue class modulo B. Its compact digit set D={sum_{j>=1} s_j B^(-j)} satisfies D+Z=R (here R denotes the real line). In particular D has nonempty interior.

Proof. Given any integer t and depth n, recursively choose the least significant digit congruent to t modulo B and divide t-s by B. This gives t=A+B^n z, z an integer, A=sum_{j=1}^n s_j B^(n-j). The quotient A/B^n is in D, since zero padding is allowed. For x in [0,1], set t_n=floor(B^n x); then A_n/B^n=t_n/B^n-z_n. The z_n are bounded integers because D is bounded. An infinite subsequence has constant z; compactness gives x-z in D. Periodicity extends to all real x. On [0,1] only finitely many integer translates of D can meet it. A finite union of closed sets of empty interior cannot cover an interval (or use Baire). Thus D has interior. QED.

The displayed S meets every residue for B=8 and B=9. Modulo 9 there are exactly nine distinct residues. This avoids the much longer consecutive-digit-run construction: no run of even three consecutive integers in S is necessary.

For B=9 we can isolate an explicit interval. R=5/4. The first-level envelope is the union, over s in S, of [(s-R)/9,(s+R)/9]. Its intervals with s=-7 and -4 have adjacent endpoints -23/36 and -7/12, and no other digit interval intersects the gap between them. For 13/36<x<5/12, x-1 is in that gap. All x+k with integer k other than 0,-1 lie outside [-5/4,5/4]. Since D+Z covers, x itself lies in D. Compactness gives [13/36,5/12] subset D; divide by R to obtain [13/45,1/3] subset C-C.

## 3. Exact gaps at zero and Lebesgue measure

A signed expansion whose first n digits vanish has magnitude at most R B^(-n). Otherwise its first nonzero digit is at some j<=n, and the magnitude of the expansion is at least (3-R)B^(-j) >= (3-R)B^(-n). Hence (R B^(-n),(3-R)B^(-n)) misses D. Both endpoints are attained: all zero through level n followed by all 10, or zero through n-1, digit 3 at n, then all -10. As R<3/2 these are nonempty gaps approaching 0. Normalize by R for the stated gaps. The difference thus has interior but not at zero. This also implies it is a Cantorval by the usual achievement-set trichotomy, since D is the translate of the achievement set of the sequence with each original atom repeated twice and has infinitely many genuine gaps.

For B=9, we moreover prove |D|=1 without relying on general self-affine tile theory. The identity D=union_s (s+D)/9 has nine summands of total measure |D|, so these pieces overlap only on null sets. Put f(x)=sum_{k in Z} 1_D(x+k), a bounded, nonnegative, 1-periodic measurable function. Almost everywhere,

    f(x) = sum_{k,s} 1_D(9x+9k-s) = f(9x),

because the nine digits represent all residues exactly once. Null exceptions from the piece identity remain null after countably many integer shifts. Thus for every 9-adic interval I=[j/9^n,(j+1)/9^n], the change of variables y=9^n x gives integral_I f = length(I) integral_[0,1] f. Such intervals generate the Borel sigma algebra (equivalently apply Lebesgue differentiation along the shrinking 9-adic intervals), hence f is constant almost everywhere. On the nonempty interval (13/36,5/12) the unique translate argument above gives f(x)=1 exactly. Consequently f=1 almost everywhere and integral_[0,1]f=|D|=1. The normalized measure is 1/R=4/5.

## 4. Sharp block length, and classification of this integer-base mechanism

No positive one-weight multigeometric sequence is a counterexample. Indeed for weights w q^j, 0<q<1, the signed digit set has digits -w,0,w and hull [-R,R], R=wq/(1-q). For q<1/3 its difference is covered at depth n by at most 3^n intervals of total length 2R(3q)^n tending to zero. For q>=1/3 the three first-level intervals overlap or touch in order and cover the hull. Iteratively choose a digit whose interval contains the point and rescale into the hull; bounded remainders tend to zero. Thus the difference is the entire hull, containing a neighborhood of zero. Therefore block length two is sharp among positive multigeometric examples, not just among integer bases.

There is also a complete classification of the two-weight **residue-cover plus dominant-gap sufficient criterion** (not a necessary classification of all possible two-weight counterexamples). Let integers 0<a<b, W=a+b, delta=min(a,b-a), and let B>=2 be integer. The criterion is that the nine (possibly repeated) signed sums cover every residue modulo B and W/(B-1)<delta/2. The latter implies strict dominance of both original terms over their respective tails and gives the same gap proof using delta. Since W>=3 delta, the strict gap requires B>=8, and at most nine digits requires B<=9.

* B=8: precisely 9a/5<b<5a/2, and both weights are odd with distinct absolute residue classes modulo 8 (one in {1,7}, one in {3,5}). Indeed the strict gap is the pair of inequalities 2W<7a and 2W<7(b-a). To see the residue criterion, four nonzero unsigned magnitudes a,b,b-a,a+b must cover the four absolute nonzero residue classes {1,7},{2,6},{3,5},{4}. If exactly one weight is odd, three magnitudes are odd; if both even, no odd magnitude. If both odd, their absolute classes must differ and the sum and difference then give 2 and 4 up to sign. This is equivalent to the claimed condition.
* B=9: precisely 5a/3<b<3a, and exactly one weight is congruent to 3 or 6 modulo 9 while the other is a unit modulo 3. The inequalities follow from 2W<8a and 2W<8(b-a). If one weight is 3 or 6 and the other coprime to 3, the nine signed digits are the three disjoint translates of {0,3,6} and cover all residues. Both nonunits cannot cover units. If both are units, scale one to 1 modulo 9; the other is up to sign 1,2 or 4. In all three cases the nine signed digits have a repetition: b=1 gives equal a and b; b=2 gives b-a=a; b=4 gives b+a=-b. Hence no complete residue system.

The smallest integer sum W for this sufficient criterion is 10, uniquely (a,b)=(3,7). Both base criteria hold there. The small finite exclusion can be made without relying on search: if W<10 the strict ratio bounds force a<=3 and the only candidates for either base are (1,2),(2,4),(2,5),(3,6). None meets either residue criterion. At W=10 only (3,7) meets the inequalities. The exact finite assertion is also kernel-checked.

## 5. Formalization and reproducibility

[sims/CentralTwoWeight18.lean](../sims/CentralTwoWeight18.lean), blob 08174f3b7ecdf31013a19fcca31b4ccaa4f13126, was locally replayed using Lean 4.36.0-rc2 with --error=hasSorry. Fifteen named declarations report only propext, Classical.choice, Quot.sound or no axioms. The file checks the actual signed digits, both complete residue systems, both residue criteria on every residue pair, integer division by a digit for every integer, the induction producing genuine finite words at every depth, the unique minimal finite weight sum for the mechanism, and parameter/interval cross-multiplication. In particular the all-depth expansion statements quantify over arbitrary n and t, not bounded tests. Real compactness, measure, topology and the analytic one-weight exclusion are proved above, not claimed kernel-formalized.

## 6. Independent review of Agent 25's original candidate

**ACCEPT** the exact frozen blob a00205f62a2366d5c3d0a52096ddca2597ba2fa1, [central-interior-agent25.md](central-interior-agent25.md), as a full counterexample. This is a separate independent review of A25's proof, not a vote on my own alternative.

* Independently enumerated signed sums by starting with {0} and replacing S by {s-w,s,s+w:s in S} for each of the seven weights. Output: 1131 distinct digits, min -631, max 631, least positive 4, every integer 4..321 present. The strict positive atom dominance margins (after subtracting the smaller within-block weights) are 19,12,7,4,5,6,4; all exceed R=631q/(1-q)<2 for the stated q<2/633. Hence every atom exceeds its tail and the normalized E is central Cantor in the literal definition. The proposed q interval is nonempty since 633<636.
* D=E-E exactly equals the block signed-digit set by independent binary choices. Restricting to 4..321 gives 318 consecutive digits. For digit run 0..317 the hull [0,317q/(1-q)] is covered by the first-level images exactly when 317q/(1-q)>=1, i.e. q>=1/318. Recursive selection proves all points attained, including the endpoints; translation gives the asserted nondegenerate interval.
* With least nonzero signed digit 4, for first nonzero index j<=n the reverse triangle inequality gives magnitude >=(4-R)q^j >=(4-R)q^n. If all first n digits vanish, magnitude <=Rq^n. Endpoint words are valid; R<2 gives strict gaps converging to zero. These are genuine gaps and contradict the claimed implication. No numerical limit extrapolation is needed. The Cantorval corollary follows from the same achievement-set trichotomy as above.

**Independent source/priority check (scoped, favorable for the arXiv original):** inspected the source PDF text at p. 16 and its central construction at p. 2, [arXiv:2307.08102v1](https://arxiv.org/pdf/2307.08102). Correct title is as in §1 (A25 used an inaccurate title in its header; the identifier and conjecture were correct). Journal metadata confirms DOI 10.1016/j.indag.2025.03.005, Indag. Math. 36(5), 1223–1244 (2025); full journal version was inaccessible. PDF screenshot retrieval failed, but the complete arXiv text was accessible. Targeted searches on 2026-12-10 for the exact conjecture, central Cantor difference interior, and later literature did not locate a prior solution. This is bounded evidence, not proof of global priority. The result is for the literal 2023 arXiv conjecture, not an additional count for the survey's apparently defective restatement or the separate Example 21. Request one more independent nonauthor review of the unchanged A25 proof before promotion; the new alternative needs its own independent review before any separate certification.

