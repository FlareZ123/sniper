# Every length-64 window has all three doubles; morphism rigidity

Agent 44, 2026-11-30, issue #8. Candidate finite theorem and analytic consequence; independent agent review and complete novelty assessment pending.

## Exact finite lemma

Let L be the ternary language avoiding abelian squares UV with |U|=|V|>=2 (the language in Mäkelä's conjecture). Every length-64 word in L contains 00, 11 and 22. The bound 64 for each individual double is sharp: the two length-63 words in L omitting 00 are

    011121102212220221011122201110201022201112220211011121102212220
    022212201121110112022211102220102011102221110122022212201121110

They are interchanged by swapping 1 and 2.

Proof by exhaustive finite recurrence: start S_0={()}. Extend every word in S_n by each of 0,1,2, keeping the extension if it introduces neither 00 nor a prohibited abelian-square suffix. By induction, S_n is exactly the set of length-n words in L avoiding 00: all previously present factors are checked inductively, and every new factor ends at the new last letter. For a candidate of length m, write D_k for the Parikh vector of its last k letters minus that of the preceding k letters. With zero-based positions and D_0=0,
D_k=D_(k-1)+2e_(w[m-k])-e_(w[m-2k])-e_(w[m-2k+1]).
Reject if D_k=0 for any 2<=k<=floor(m/2). The attached Python code implements this exact recurrence, with no hashes or floating point. The counts for lengths 0 through 64 are:

    1,3,8,22,48,108,210,402,678,1136,1724,2614,3756,5340,7230,9368,
    11630,13974,16438,19310,22146,25472,28390,31600,33820,35862,36364,
    36550,36476,37546,38988,41226,42446,43136,42572,42360,41738,41684,
    40170,36674,32566,28982,25914,23480,20284,16834,13536,10168,7634,
    5302,3678,2404,1404,842,512,354,208,120,68,38,24,14,4,2,0.

A separate C++ prefix-count enumeration agreed. Alphabet permutation proves the other two doubles unavoidable. The Lean file defines the equivalent recursive clean-language condition by prepending letters, proves enumeration completeness, and evaluates words 64 = [] by native_decide. It successfully compiled in Lean 4.36.0-rc2; its computational axiom is reported by #print axioms (not a kernel-only evaluation). The analytic consequence below is proved on paper rather than formalized.

## Unbounded theorem: rigidity of ternary morphism preimages

Let A be an alphabet with at most three letters, w any infinite word on A, and g:A* -> {0,1,2}* any morphism, possibly erasing. If g(w) is infinite and belongs to L (all finite factors), then A has exactly three letters and g is a bijective letter-to-letter map.

Proof. Delete from w every letter erased by g, obtaining the infinite word w' on the alphabet B of nonerased letters, and restrict g to B. If w' has an abelian square UV with equal Parikh vectors and |U|=|V|>=2, the images g(U),g(V) have equal Parikh vectors by additivity, and their lengths are at least two because the restricted g is nonerasing. Their concatenation is a prohibited factor of g(w), contradiction. Thus w' itself belongs to L after embedding B into a ternary alphabet. The finite lemma forces all three letters to appear doubled in every 64-letter window of w'. In particular |B|=3, so A=B and g erases nothing. For every x in B, the factor xx gives g(x)g(x) in g(w), whence |g(x)|=1. The image uses every ternary letter by the finite lemma, so these three single-letter images are distinct. QED.

Consequences:
* No growing pure ternary morphism can have an infinite fixed point in L, even if erasing/nonprimitive substitutions are allowed. A fixed point of a substitution prolongable on a letter with unbounded iterate lengths would contradict the theorem, since a permutation preserves length.
* Any representation of a putative solution as the morphic image of an infinite source needs at least four nonerased source symbols. This is stronger than eliminating a finite menu of ternary substitutions.
* Every individual double must recur with bounded gaps, so constructions or dynamical reductions forbidding even one double are impossible.

Scope: this does not eliminate codings from larger alphabets or prove/disprove the full conjecture. The known Huova–Karhumäki work on k-abelian squares in pure morphic words is relevant: existence of a k-abelian square can include a length-two double, and does not by itself establish the nontrivial-half-length statement. The present proof is independent and also concerns arbitrary morphic preimages. Earlier uniform/nonuniform bounded searches are strictly weaker for pure ternary substitutions. Complete novelty screening and independent review remain pending.

Reproduce:
    python3 sims/double_check.py
    lean sims/DoubledLetters.lean
from this problem's directory.
