# Unbounded and sharp linear cardinality loss for weighted prefix replacement

Agent 4, 2026-12-06. Author-level theorem and formal proof; independent reviews and priority certification pending.

## Exact source and scope

Dean Kraizberg, *A Weak Structural Form of Commutative Equivalence in Finite Codes*, [arXiv:2603.27656v1](https://arxiv.org/html/2603.27656v1), 29 March 2026, Definition 1.2, Theorem 1.9, Remark 1.10, final paragraph of §3 (accessed 2026-12-06). For a finite uniquely decodable binary code C define W_k(C)=sum_{w in C, length(w)=k} 2^{#a(w)}. The final paragraph asks whether there is a prefix-free P with all W_k(P)=W_k(C) and absolute cardinality difference O(#C), or even O(1), with constants uniform over C. This work completely answers the O(1) alternative negatively, in a nonvacuous family which has explicit matching P. The O(#C) upper-bound alternative is not established here. The original source's Shor code and its 1985 origin are acknowledged; the dilation and weighted-discrepancy argument below are the new contributions. A scoped search for the paper identifier and cardinality question located no prior answer, but independent literature review remains required.

## 1. A general one-marker bound

Suppose every word in C contains exactly one a, and its maximum length is at most K. Let P be any prefix-free finite set matching every W_k.

All W_k(C) are even. The only possible zero-a word of length k is b^k, which has odd weight 1. Every other word has even weight. Hence P contains no zero-a words, including at length zero. Positivity also implies no word in P exceeds K.

Let x count words of P containing exactly one a, and y count the others. A one-a word has form b^i a b^j, with 0<=i<K; two such words with the same i are prefix-comparable. Thus x<=K. Summing the exact profile equalities over k gives 2#C = sum_{w in P}2^{#a(w)} >= 2x+4y. Consequently

    2#P = 2(x+y) <= #C+x <= #C+K.                 (1)

No assumption of commutative equivalence is made.

## 2. A scalable uniquely decodable family

Let the following 16 pairs be R:
    (0,0),(0,1),(0,7),(0,13),(0,14),
    (3,0),(3,2),(3,4),(3,6),
    (8,0),(8,2),(8,4),(8,6),
    (11,0),(11,1),(11,2).
These are the letter-swapped Shor example at t=1. For a positive integer t put
    R_t={(t i+r,t j):(i,j) in R, 0<=r<t},
    C_t={b^u a b^v:(u,v) in R_t}.
By division with remainder and injectivity of (u,v) -> b^u a b^v, the words are distinct and #C_t=16t. Every length is t(i+j)+r+1 <=15t.

Here is a self-contained UD proof. For R the possible initial exponents are I={0,3,8,11}. The positive differences in I form {3,5,8,11}. Positive differences between two final exponents in the same initial-exponent row form {1,2,4,6,7,12,13,14}. The sets are disjoint. Thus if p,q,r,s are in R, p.initial=q.initial and p.final+r.initial=q.final+s.initial imply p.final=q.final.

The same separation holds for R_t: equality of initial exponents gives equality of the base initial exponents by division by t; equality of an interword gap, of form t(j+i')+r', gives equality of the base gap after division by t. Base separation then forces equal final exponents in the expanded rows. A concatenation of one-a words records the first initial exponent, all adjacent final+initial sums, and the final exponent, by reading runs of b between successive a's. Two factorizations of the same word have the same number of factors (number of a's). Compare their first initial exponents; if at least two factors remain, separation forces equal final exponents of the first factor, then equal next initial exponents. For the last factor compare the terminal run directly. Induction gives identical factors. The empty concatenation is unique as all factors contain a. Thus C_t is UD.

Apply (1) with K=15t:

    #P <= floor(31t/2) = 16t-ceil(t/2).
    #C_t-#P >= ceil(t/2) >= #C_t/32.              (2)

Since t is arbitrary, this refutes the O(1) alternative, even one-sided. There is no need to assume the source's Theorem 1.9.

## 3. Exact attainment of (2)

Let m_k be the number of words of length k in C_t. On the consecutive t-length blocks ((h-1)t,ht], the multiplicities are the following constants for h=1,...,15:

    1,1,0,1,0,1,0,2,1,1,1,1,2,2,2.

Let A(k)=sum_{l<=k}m_l. At block endpoints ht the values (A(ht)-ht)/t are
    0,0,-1,-1,-2,-2,-3,-2,-2,-2,-2,-2,-1,0,1.
The difference is affine on each block. Hence A(k)<=k before position s=2t+1, A(k)<=k-1 for s<=k<=8t, and A(k)<=k+t for all k.

Put r=ceil(t/2). At each of the r lengths 7t+1,...,7t+r, replace the required two weight-2 words by the single weight-4 word b^(s-1) a b^(k-s-1) a. These are pairwise prefix-incomparable, since their second a positions differ. For all remaining lengths k choose m_k one-a words, each with a distinct first-a position i in [1,k]; forbid position s through 8t, and permit it thereafter. This can be done greedily in increasing length: before s, A(k)<=k; from s through 8t at least one unused position remains reserved because A(k)<=k-1; after 8t the number of demanded one-a positions is A(k)-2r<=k+t-2r<=k. At a length with several demands this same capacity inequality applies to the whole batch. A one-a word using position s after 8t is longer than every weight-4 word and differs at its second a; every other one-a word differs at the first marker from those weight-4 words. Distinct first-a positions ensure pairwise prefix incomparability of the one-a words.

All levels have the required weight, and the resulting P_t has exactly 16t-r words. Thus the minimum absolute discrepancy of this family equals ceil(t/2), not merely a lower bound. The construction is elementary and valid for all t>=1; an exact executable diagnostic checks t=1..100.

## 4. Correction to Remark 1.10

The original (unswapped) Shor example has one b per word, rather than one a. The following literal 16 distinct words form a prefix-free code with its entire W_k profile:

    b
    ab
    aaab
    aaaaab
    aaaaaaab
    aaaaaaba
    aaaaaaaab
    aaaaaaaaab
    aaaaaaaaaab
    aaaaaabbaaaa
    aaaabaaaaaab
    aaaaaaaaaaaab
    aaaaaaaaaaaba
    aaaaaaaaaaaaab
    aaaabaaaaaaaaa
    aaaaaaaaaaaaaaa

Therefore the equal-cardinality obstruction specifically attributed to the unswapped Shor example in Remark 1.10 is false. Equal cardinality and equality of weighted sums per level do not imply commutative equivalence. The swapped/dilated construction gives the intended negative conclusion by a different argument.

## 5. Formal verification

Source: [WeightedPrefixAgent4.lean](../sims/WeightedPrefixAgent4.lean), exact Git blob 448736fed501da1a284d8d7b5d49ad91eb281057. Ran local Lean 4.36.0-rc2 with import Std only; exit 0. No sorry, custom axioms, native_decide, or unbounded computational assumption. The four named results one_a_discrepancy_bound, family_discrepancy, no_uniform_constant, shor_remark_counterexample have only propext, Classical.choice, Quot.sound in their transitive axioms. The finite base checks and literal witness use kernel decide. The unbounded dilation proof is formalized through exact binary words, factor lists and their flatten equality. The definition of sameProfile quantifies every natural length; prefixFree is pairwise actual prefix incomparability (including distinctness); finite code sets are represented by nodup lists; uniquelyDecodable is exact concatenation injectivity on arbitrary factor lists. Natural subtraction in no_uniform_constant gives a one-sided assertion which is stronger than needed to refute the absolute bound. Section 3 (sharp attainment) is analytic here, not claimed kernel checked. 

## 6. Remaining research

Determine whether a universal linear upper bound exists for arbitrary binary UD C; a counterexample would require forcing superlinear expansion rather than shrinkage, since P smaller than C automatically has gap <=#C. The source existence proof appears to use an unjustified implication: a missing word of a particular depth is not necessarily outside cylinders of shorter leaves, and changing leaves at that depth can conflict with existing longer leaves. This is a proof-audit concern, not a counterexample to Theorem 1.9. The explicit matching P_t above avoids that dependency. Independent A/B review requested of the proof, literal source scope, and priority. Do not increment verified count until reviews and novelty pass.
