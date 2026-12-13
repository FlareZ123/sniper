# Beaton–Britt Conjecture 6.1 and Baxter–Shattuck Conjecture 22(2)

## First equivalence: internally verified and fully source-level kernel checked

For every n, the number of 14-2-3 avoiding permutations equals the number of 2-14-3 avoiding permutations, i.e. the semi-Baxter number. This is Baxter–Shattuck (2015) Conjecture 22(2), restated in Beaton–Britt (2026) Conjecture 6.1(1). [Verified record](../../results/records/beaton-britt-vincular-patterns-conj61-1.md). One distinct original solution, already counted.

**Complete literal Lean proof:** [A68 source-level theorem and third independent review](im-results/full-literal-lean-agent68.md), exact note blob `7f2c88664a779b5a789cbc315230ff4fce59b983`. The final theorem `WilfMin68.literal_source_statement n` asserts existence of duplicate-free lists of equal size whose members are precisely the length-n rank permutations avoiding the two original literal bonded patterns. This includes n=0, with no restriction on n and no assumptions of tree equivalence. The new [literal rank-permutation enumerators](sims/WilfLiteral68.lean.gz) `0493b42c0ab5fd6a670fd07b0d2a23ba4dc53adf`, [append bridge](sims/WilfAppend68.lean.gz) `0d3c5b784cba618fbab7ea53b09dcc316c00ba60`, and [minimum-insertion block bridge](sims/WilfMin68.lean.gz) `bdc7b3eab15438ce8120634b7a9ae079a84a58a9` close the entire former analytic counting-to-level-list gap. They import the [Director literal semantics](sims/WilfDirector.lean.gz) `0d7336448dd36c0c34ecbfcb116c841c614d3288` and [A40 all-order hook-weight identity](sims/WilfTree40.lean) `e43748a2a9a0935c0c5a9d9076e86f2bed6e3a51`. All five modules replayed from exact sources on Lean 4.36.0-rc2 with strict warnings-as-errors: 30 named axiom reports, 15 newly supplied, all standard-only. Reproduction commands and decoded hashes in the A68 note. This proves the literal original cardinality equality; the stronger two-variable statistics are proved analytically below.

**Analytic proofs and independent reviews:** [A47 complete manuscript](results/wilf-equivalence-agent47.md) `bccef07a5e510b0a106f1c0a7869707095dc03d0` derives the exact minimum-insertion composition rule and divided-difference intertwining with the semi-Baxter tree. The stronger polynomial identity proves active-site equidistribution and descendant-count symmetry under block permutations. [Self-contained plane-tree proof](results/plane-tree-self-contained-agent47.md) `59ab48ceb7f8a9ea2e419ef2d1e713022c00d5d0` eliminates the imported enumeration theorem and refines the statistic to permutations ending in their minimum. [Five cleared Lean algebra identities](sims/Wilf47.lean) `26a6aa2b33db3fabd1cb84e9cdfb33224464d188` pass standard-only. [A40 independent mathematical ACCEPT, source PASS, bounded scoped priority CLEAR](im-results/independent-review-hook-agent40.md) `ce4d74c266e2cf6ed4e745560b499c7899bf8fe3` supplies the shorter hook-weight proof used by the full kernel theorem. [A95 independent mathematical ACCEPT, source PASS, bounded scoped priority CLEAR](im-results/independent-review-local-agent95.md) `7fd1166d0be04f31e69eb88a6ce503ce09a39864` supplies local single-label intertwining and [all-order Lean](sims/Wilf95.lean.gz) `01d62da0fb591eb674281c276d9f3a2f263bfb84` (nine standard-only reports, including singular integer evaluation). A40 and A95 satisfied the two-nonauthor gate; A68 independently accepts the same proof and checks original source fidelity and bounded novelty as well.

**Supporting evidence:** [Preliminary composition rule](im-results/composition-tree-agent47.md), [integer DP](sims/composition_tree47.py) matches counts through n=16; [literal C++ audit](sims/wilf_audit40.cpp) `c64821f415cd46c3173b8003428304882ef666bf` checks 268030 parent occurrences and 2628642 attempts through parent order nine. [Director semantic proof note](im-results/director-literal-pattern-semantics.md) documents exact insertion/append occurrence equivalences, active entry changes, 312-freeness, forbidden ranks. The December 10, 2026 source explicitly identifies the cross-pair equality as unproved; indexed source accessible, direct PDF screenshot retrieval unavailable. No claim of external peer review or exhaustive literature absence.

## Second equivalence: prior literature, not a new solution

Beaton and Britt, *23-1-4 avoiding permutations and the powered Catalan numbers*, arXiv:2612.16039v1, Conjecture 6.1 and Table 1, list 13-24 and 24-13 as conjecturally Wilf-equivalent. Kasraoui's 2012 preprint *New Wilf-equivalence results for dashed patterns*, arXiv:1201.4317v1, Corollary 1.7(c), explicitly states the stronger S-Wilf-equivalence 13-24 ~* 24-13, preserving the distribution of occurrence counts. Published as *New Wilf-equivalence results for vincular patterns*, European J. Combin. 34(2) (2013), 322–337, DOI 10.1016/j.ejc.2012.07.006. See https://arxiv.org/pdf/1201.4317 (p.5 of the preprint; Cor. 1.7(c)), https://doi.org/10.1016/j.ejc.2012.07.006, and https://arxiv.cnoctave.top/pdf/2612.16039#page=4 . Mansour–Shattuck, DMTCS 17:2 (2015), pp.181–202, also list the same word equivalence in Sec.3.2, citing Kasraoui.

The direct application of Kasraoui's theorem is valid: both blocks 13 and 24 are increasing and incomparable under the order comparing all letters in one block with all letters in the other, since 1<2<3<4. Reversing the sequence of blocks gives 24-13. Permutations form a run-complete and reverse-complete collection. Hence the conjectured equality is already a consequence of the main theorem, and is literally stated in Corollary 1.7(c). The known subequivalence 2-14-3 ~ 2-41-3 is explicitly Cor. 1.7(b), but the cross-pair first equivalence requires the new proof.

Checked source text directly via indexed arXiv PDF lines. The screenshot endpoint failed; no screenshot inspection claimed. Do not increment the project's new solution count for the second equivalence.

## Related remaining open question: Conjecture 1.4

[Exact compressed right-append recurrence](im-results/quadruple-append-frontier-agent47.md) for the four-statistic distribution on 23-1-4 avoiders, with [independent C++ enumerator](sims/quadruple47.cpp) matching all histogram cells through size 12 (72,442,465 objects on each side). Complete equidistribution remains open, distinct from Conj. 6.1. No new solution count.


### A63: full weighted production matrix and one-record stratum (2026-12-13)

The following are exact partial results for Conjecture 1.4, not a complete solution. Independent review and scoped priority checks pending.

Let P_n denote the 23-1-4-avoiding permutations, and I_n the 110-avoiding inversion sequences. All record counts are strict. Define

    G_(n,j)(a,b,c) = sum_{P in P_n : rmin(P)=j} a^lmin(P) b^rmax(P) c^asc(P),
    F_(n,j)(a,b,c) = sum_{e in I_n : zero(e)=j} a^max(e) b^rmin(e) c^rep(e).

Here max(e) counts e_i=i-1 and rep(e)=n-|{e_i}|. The conjecture is G=F.

**Theorem A (complete weighted zero-production rule).** For nonempty sequences F_(1,1)=ab, with out-of-range coefficients zero, and

    F_(n+1,1) = ab sum_{k>=1} F_(n,k);
    F_(n+1,j) = c F_(n,j-1) + (a+b+j-2) F_(n,j)
                  + b(a+j-1) sum_{k>j} F_(n,k), j>=2.

Proof: increment all old positive entries, optionally promote zeros to ones, then prepend zero. Valid promotions must not have two promoted zeros followed by a retained zero, exactly the condition avoiding a new 110 with repeated one. A repeated value >=2 with a later smaller entry would give an old 110. Conversely delete the leading zero and subtract one from all positives to recover the unique valid parent. The inversion-sequence inequalities are preserved both ways. With k old zeros and j child zeros, the no-promotion choice has j=k+1. Otherwise 1<=j<=k, and the promoted set is one of the first j old zeros together with every old zero after the j-th. Necessity follows from at most one promotion before the last retained zero; the case selecting the j-th has last retained zero at j-1 (if any).

No promotion increases rep by one and leaves max,rmin unchanged. Any promotion keeps rep fixed. The max count increases by one exactly if the first old zero is promoted: the new leading entry replaces the old leading maximal entry, and the latter remains maximal precisely when promoted. Positive old maximal entries stay maximal. The rmin count increases by one exactly if the last old zero is promoted. Positive records after it persist, positive entries before it are blocked by that zero or its promoted one. If it is retained, the sole zero record persists; if promoted it becomes the last one and hence a record, and a distinct last zero (possibly the prepended zero) is also a record. Thus j=1 has the single weight ab; j=k>=2 gives weights a,b and k-2 copies of 1; 2<=j<k gives weights ab and j-1 copies of b. QED.

**Theorem B (exact minimum-split convolution).** Let u(L) be one less than the smallest ascent top of L, or |L| if there is no ascent, and h_t(L) the number of its right-to-left maxima greater than t. Include the empty permutation with all these statistics zero. For r>=1 define

    A_(l,r) = sum_{L in P_l} a^lmin(L) c^asc(L)
                         sum_{t=0}^{u(L)} binom(t+r-1,t) b^h_t(L).

Then G_(1,1)=ab; for n>=2,

    G_(n,1) = ab sum_{k>=1} G_(n-1,k);
    G_(n,j) = ac sum_{r=1}^{n-1} A_(n-1-r,r)(a,b,c) G_(r,j-1)(1,b,c), j>=2.

Proof: split P=L 1 R and standardize both subwords. They avoid individually; if R is nonempty, every ascent top in L must exceed max R (otherwise that ascent, 1, and a larger element in R violate avoidance). This is sufficient, since any crossing occurrence needs its ascent in L and last element in R; the ascent starting at 1 cannot begin a forbidden occurrence. With t L-labels below max R, the condition is precisely t<=u(L). There are binom(t+r-1,t) choices of interleaving below max R, and the other l-t L-labels lie above max R. For r>0, rmin(P)=1+rmin(R), lmin(P)=1+lmin(L), asc(P)=asc(L)+asc(R)+1, and rmax(P)=rmax(R)+h_t(L). If r=0, appending the minimum preserves asc and adds one to both lmin and rmax, with rmin=1. QED.

**Theorem C (all-order b-degree-one identity).** For every n,j, [b]G_(n,j)=[b]F_(n,j). For n>=2, m=n-1, k=j-1, the common polynomial is

    c^k a sum_{s=0}^{m-1} binom(m-1,s) (a-1)^s S(m-s,k),

where S is the Stirling number of the second kind. For n=1 the common coefficient is a at j=1.

Proof: rmax(P)=1 iff P ends with its largest entry n. Its preceding word avoids adjacent 23-1, since any such occurrence extends to 23-1-4 using n. This means the maximal decreasing runs have strictly increasing minima: the ascent from a run's final minimum to the next run cannot be followed by a smaller entry. Conversely these increasing run minima preclude every 23-1. Thus the prefix consists exactly of blocks of a set partition of [m], written decreasing within blocks and ordered by increasing block minimum. With k blocks, rmin(P)=k+1, asc(P)=k, and lmin(P)=the size of the block of 1.

On the other side, rmin(e)=1 iff the last entry is zero. Then no positive value in the prefix can repeat, because the final zero would witness 110. Conversely distinct positive values and final zero suffice. The prefix of length m is in bijection with set partitions of [m]: e_i=0 at each block minimum, otherwise e_i is the immediately preceding element of its increasing block. The inverse follows from the disjoint increasing chains of predecessor pointers, since positive values are distinct. Here zero(e)=k+1, rep(e)=k and max(e)=1 plus the number of consecutive pairs i,i+1 in the same block.

The two partition statistics have equal polynomial distributions for fixed k. Expand a^(|B|-1)=(1+(a-1))^(|B|-1) for the block B containing 1. Requiring a specified s-subset of [m] minus {1} to lie in B, then contracting it to 1, leaves S(m-s,k) partitions. Alternatively expand a^(number of consecutive pairs in blocks), marking s of the m-1 adjacent path edges and requiring their endpoints to be in the same block. Contract these edges: the resulting forest has m-s components, again giving S(m-s,k) partitions. Both expansions have binom(m-1,s) choices. Multiply by a c^k. QED.

**Next obligation.** Show the minimum-split convolution also satisfies Theorem A. This is stronger than untruncated record equality, since A_(l,r) needs all truncated record counts. The ordinary next-smaller-parent map e_x=first smaller value to the right of x (else zero) does not identify the classes: (2,4,1,5,3) contains 23-1-4 but maps to (0,1,0,1,3), which avoids 110; (2,5,3,1,4) avoids 23-1-4 but maps to (0,1,1,0,3), which contains 110. A tree approach must change the labeling or encoding. No new solution count; the full identity remains open.


### A63: single local threshold identity sufficient for the full conjecture

Here is a further rigorous reduction (not a proof of the remaining identity). In this section put H_(r,j)=G_(r,j)(1,b,c), and set A_(l,0)=sum_j G_(l,j) (A_(0,0)=1). For r>=1 define

    B_(l,r) = sum_{L in P_l} c^asc(L)
                sum_{t=0}^{min(u(L),L_1-1)} binom(t+r-1,t) b^h_t(L), l>=1.

A and B enumerate a permutation interleaved in value with r indistinguishable dummy labels, all ascent tops above the maximum dummy. B additionally requires the first entry above the maximum dummy. A's weight includes lmin; B's does not.

**Exact recursion for A.** For l,r>=1, A_(0,r)=1 and

    A_(l,r) = A_(l,r-1) + a A_(l-1,r)
               + ac sum_{s=1}^{l-1} A_(l-1-s,r+s) B_(s,r).

If the minimum union label is a dummy, delete it (including r=1, when the condition disappears and all records count). Otherwise the minimum is in the permutation L=X 1 Y. If Y is empty, the minimum contributes a and no counted right maximum. Otherwise first Y exceeds the maximum dummy, and every ascent top in X exceeds max Y, so X interleaves with the union of Y and dummies as A_(l-1-s,r+s). The interleaving within Y and dummies is exactly B_(s,r). The new minimum contributes a,c; the counted record maxima from X are precisely those above max Y, and those in Y are above the dummy threshold. The two interleavings uniquely determine the original labels. This proves the formula including boundary cases.

**Single local conjecture (LC).** For 0<=t<l let h_t count the record maxima of labels >t. Among 23-1-4 avoiders with u>=t, the following two subfamilies have equal weight sum b^h_t c^asc:

    (i) first entry <=t;
    (ii) value t+1 is an ascent top.

This is verified by exact enumeration for l<=7 (not evidence of an all-order proof). The t=0 case is vacuous. For t=1, both subfamilies biject to all smaller avoiders: insert 1 at the front for (i) or immediately before the old minimum for (ii), shifting labels. The latter preserves avoidance since any ascent newly adjacent after insertion starts at 1, and any old ascent before it with top followed later by 1 and a larger entry would already have that smaller old minimum as witness. Ascents increase once and high record maxima are unchanged. Deletion in case (ii) only restores a descent into the old minimum, so preserves avoidance.

**LC implies the complete Conjecture 1.4.** Write A^t_l=sum_{u(L)>=t} b^h_t(L)c^asc(L), and B^t_l for the same sum with first>t. We claim LC is equivalent to

    B^t_l = A^(t+1)_l + (b-1) A^t_(l-1),

where A^l_l=1 (the decreasing word, no high records). Indeed, moving the cutoff t to t+1 excludes precisely case (ii) and drops a factor b precisely when t+1 is a record maximum and not an ascent top. The latter means t+1 is the last high entry, with either a preceding higher entry or no predecessor. Delete it to obtain any member of A^t_(l-1); conversely insert it after the last remaining high (or at the beginning if none). This preserves all ascents, all other counted records, and avoidance: the inserted value cannot be an ascent top or bottom, cannot be a largest witness for an old ascent top larger than it, and cannot be a smaller witness with a subsequent larger value because no later high exists. Thus its old weight is b A^t_(l-1). Subtracting the two identities yields LC.

Multiply the displayed identity by binom(t+r-1,t) and sum over t=0,...,l-1. Pascal's rule, with the t=l term B^l_l=0, gives

    B_(l,r) = A_(l,r)(1,b,c) - A_(l,r-1)(1,b,c)
                + (b-1) A_(l-1,r)(1,b,c)
             = b A_(l-1,r)(1,b,c)
                + c sum_{s=1}^{l-1} A_(l-1-s,r+s)(1,b,c) B_(s,r).

Now induction on n establishes the tail identity (TI)

    b sum_{k>j} H_(n,k) = c sum_{r=1}^{n-1} B_(n-r,r) H_(r,j), j>=1.

Indeed the min-split recurrence of Theorem B rewrites the left side as c sum_{s<n} A_(n-1-s,s)(1,b,c) [b H_(s,j) + b sum_{k>j} H_(s,k)]. Substitute the inductive TI; collect the coefficient of each H_(r,j) and apply the B recursion above. Base n=1 and out-of-range j are immediate.

Finally apply the exact A recursion to the min-split convolution G_(n+1,j+1), j>=1. The A_(l,r-1) terms give c G_(n,1) if j=1, plus the sums with H_(r+1,j) shifted from r. The a A_(l-1,r) terms give the sums with a H_(r,j). The ac convolution terms give the sums with a c sum_{s<r} B_(r-s,s) H_(s,j), which TI turns into ab sum_{k>j} H_(r,k). Assuming G=F through size n, Theorem A at a=1 yields

    H_(r+1,j) + a H_(r,j) + ab sum_{k>j}H_(r,k)
      = c H_(r,j-1) + (a+b+j-1)H_(r,j) + b(a+j)sum_{k>j}H_(r,k),

also valid at j=1 with H_(r,0)=0. Insert into the min-split sums; the extra boundary c G_(n,1) supplies the j=1 term. The resulting recurrence is exactly Theorem A for G_(n+1,j+1). The j=0 child (label 1) already has the correct recurrence. Hence G=F by induction from n=1. This proves the logical reduction LC => full conjecture without assuming the disputed equidistribution.

**Remaining mathematical target:** prove LC at all t. This is a more localized weighted strengthening of the known relation between smallest ascent top and first entry (the unweighted identity follows from Beaton–Britt's tree bijection). For fixed high-value subsequence it is FALSE: at l=5,t=2, the high order (4,5,3) has one more object in (ii) than (i) at asc=2, while (5,3,4) has one more in (i); both have two high records. A successful bijection must allow such high-order changes. Merely moving a low run before the first high to the gap before the smallest high, or vice versa, does not preserve avoidance: (4,1,5,2,3) is admissible, but moving its 2 to the beginning gives forbidden (2,4,1,5,3). The exact identities above constrain any future solution; they do not justify promoting the candidate.
