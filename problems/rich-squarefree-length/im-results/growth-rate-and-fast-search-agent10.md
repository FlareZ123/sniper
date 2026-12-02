# Rich square-free length: growth limit, improved upper recurrence, stronger witnesses, and exact suffix-square acceleration

Agent 10, 2026-12-02. Follow-up to the [first checkpoint and all-alphabet induction](vesti-review-and-all-alphabets-agent10.md), which independently accepted the 13-letter disproof of Vesti's Conjecture 2.3. The four results below are new candidate mathematical contributions, not a second distinct solved original problem. Independent review and scoped priority audit remain pending. The upper theorem invokes the structural lemmas and non-Case-1 intermediate estimates of Vesti's published argument; its new contribution is a stronger Case 1 and retaining the smaller-alphabet terms rather than collapsing them to the published bound.

## 1. Composition and the existence of an exponential growth constant

Let U and V be nonempty rich square-free words on disjoint alphabets, of lengths a and b. Insert a copy of V before the first letter of U, between each successive pair of U letters, and after the last; alternate V and reverse(V), beginning with V. Denote the resulting word by T(U,V). Then

    |T(U,V)| + 1 = (a+1)(b+1).

**Theorem 1.** T(U,V) is rich and square-free.

Proof of square-freeness: project letters of the V alphabet to the empty word. A square XX containing at least one U letter projects to a nonempty square in U, which is impossible. A square containing no U letter lies in a single separator copy of V or reverse(V), also impossible.

Proof of richness: every nonempty palindrome P in U has odd length (an even palindrome contains two equal adjacent letters). Choose one occurrence of P in U. The alternating separator orientations make the corresponding expanded interval from its first to last U letter a palindrome: internal separators reflect to reverse copies, because the number of U letters is odd. The two exterior separators are reverse copies as well. Extend this interval by i letters on each side, for each 0<=i<=b. These are b+1 distinct palindromes projecting to P; their lengths differ. Palindromes from different P have different projections. As U is rich, this supplies a(b+1) distinct nonempty palindromes. There are also b distinct nonempty palindromes on the V alphabet alone. Their total a(b+1)+b equals |T|, attaining the general bound. Thus T is rich. QED.

Set S_n=r(n)+1, including S_0=1. The theorem gives

    S_(m+n) >= S_m S_n   (m,n>=0).

In particular, log S_n is superadditive. Fekete's lemma and Vesti's finite exponential upper bound imply that the limit gamma=lim_(n->infinity) S_n^(1/n) exists and equals sup_n S_n^(1/n). The previous elementary doubling construction is the one-letter special case. The composition may use nonpalindromic words in either role; the alternating orientation is essential. The [replay](../sims/vesti-growth-agent10.py) tested all 10,609 ordered pairs of the 103 nonempty canonical rich square-free words on at most four symbols, with both properties checked directly.

## 2. A stronger uniform upper recurrence

**Theorem 2.** For n>=3,

    S_n <= 4 S_(n-2) + 2 S_(n-3).

Thus S_n <= Lambda^n, where Lambda=2.21431974337754... is the positive root of Lambda^3=4 Lambda+2. This improves the exponential upper base sqrt(5) from Vesti, Proposition 2.13. It is an upper bound, not a determination of r(n) or gamma.

Proof. Write r(0)=0. The elementary palindrome-with-new-center construction gives S_j>=2 S_(j-1). For n<=7 the theorem follows directly from the known exact values. Hence n>=8. Use the source's definitions of special letters (the last new letter from either direction). If the two special occurrences are not in the crossing order (first left-special before last right-special), the noncrossing bound in Vesti Proposition 2.11 gives |W|<=2r(n-1)+1; Proposition 2.13 at n-1 yields |W|+1<=10 S_(n-3)<=4 S_(n-2)+2 S_(n-3).

Otherwise Vesti Lemma 2.10 and the complete-return criterion give the crossing form

    W = x A y B reverse(y) A y B z,

with m=n-2 old letters in y, fresh A,B, B absent from x and A absent from z. The proof of Proposition 2.13 of the source splits on whether A recurs in x and B recurs in z.

**New Case 1 bound (neither recurs).** Here both x and z are over the old m-letter alphabet. Write k=|y|. If either tail omits any old letter, then |W|+1<=4 S_m+S_(m-1), which suffices. Assume both contain all m letters.

Let a=LCP(reverse(x),y), b=LCP(z,reverse(y)), where LCP denotes the length of the longest common prefix. For each old letter e, the complete return from its last occurrence before the first B of the reversed word (respectively the final B of W) to its first occurrence in the adjoining reversed left tail (respectively right tail) is a palindrome. Equivalently, on the left use the first displayed A and the core y, and on the right use the final displayed B and the preceding y. Since these returns contain exactly one occurrence of the relevant top marker, their centers are that marker. Thus the tail matches the corresponding expected prefix through the first occurrence of every old letter. In particular a reaches the first occurrence of the left-special old letter of y, and b reaches the first occurrence of the left-special old letter of reverse(y).

Square-freeness forces a+b<k: if a>=k or b>=k a square of period 2k+2 already occurs using the matching k-letter tail. Otherwise, when a+b>=k choose p<=a,q<=b with p+q=k and take the suffix of x of length p, the four-marker core, and the prefix of z of length q. They form two identical blocks of length 2k+2, since those tails match the split of reverse(y).

Consequently y's first left-special occurrence precedes its last right-special occurrence. Applying the same source crossing decomposition to y gives

    y = s c R d reverse(R) c R d t,

where d is left-special, c is right-special, c and d are distinct, R contains all the remaining m-2 letters, s omits d and t omits c. Set h=|R|. The matching condition forces reverse(x) to start with s c R d, and z to start with reverse(t) d reverse(R) c. Since b>=|t|+h+2, a+b<k gives a<|s|+2h+2. We show that reverse(x) contains no c after this first d.

Suppose it does. From the displayed c to the next c the gap is a nonempty palindrome, starting R d, ending d reverse(R), containing no c. If it contains only one d, the gap must be exactly R d reverse(R), and the next c makes a>=|s|+2h+3, a contradiction. If it contains at least two d's, the first two d's enclose a palindrome on the letters of R with a uniquely occurring middle letter e (source Lemma 2.6). In reverse(x) the first d is left-special (the preceding s c R contains every other old letter), so the decreasing-alphabet lemma (source Lemma 2.7) excludes e from all subsequent d-gaps and the final suffix. But the return gap to c ends in reverse(R), which contains e after its last d. Contradiction. By reversal, z contains no d after its first displayed c.

Consider the portion of reverse(x) after its first d. It omits c. If it contains no d its length is at most r(m-2). Otherwise its first d-return gap is P e reverse(P), with unique middle letter e in the alphabet of R. Hence |P|<=r(m-3). The decreasing-alphabet lemma excludes e after the next d, so the factor reverse(P) d (remaining suffix) uses at most m-2 letters (the alphabet of R except e, plus d). Its length is at most r(m-2). Thus in either case the portion after the first d has length at most r(m-3)+1+r(m-2). The symmetric bound applies to z after its first c. We obtain

    |x|+|z| <= |s|+|t|+2h+4+2(r(m-3)+1+r(m-2))
               = k-h+2+2r(m-3)+2r(m-2),
    |W|+1 <= 4k-h+7+2r(m-3)+2r(m-2)
            <= 4 S_m+2 S_(m-3)+2 S_(m-2)
            <= 4 S_m+2 S_(m-1).

The last step uses doubling. This replaces the original coarse five-times-r(m) estimate in precisely the case in which it was not already strengthened.

**Other cases (at least one outer marker recurs).** The following table records upper bounds on |W|+1 obtained from the intermediate length estimates in Vesti's Proposition 2.13, arXiv:1603.01058v1, printed pages 14–22, before their final coarse simplifications. Write u_i=S_(n-i). We use the intermediate decompositions as source results, not the final inequality alone. Replacing r by S-1 and adding one gives these bounds; in the few lines where the printed arithmetic has a smaller constant by one, the bound in this table uses the unsimplified length sum (the larger constant). Every bound is at most 4u_2+2u_3 by u_i>=2u_(i+1).

| Source case | Upper bound on |W|+1 |
|---|---|
| 2.1 | 4u2+u3+u4 |
| 2.2 | 4u2+2u3 |
| 3.1.1, 3.2.1, 3.3.1 | 3u2+2u3+2u4 |
| 3.1.2 | 4u2+u3+u4+u5 |
| 3.2.2.1 | 3u2+3u3 |
| 3.2.2.2 | 3u2+3u3+u5 |
| 3.3.2.1 | 3u2+2u3+2u4+2u5+2u6 |
| 3.3.2.2.1, 3.3.2.2.2, 3.3.2.2.3.1, 3.3.2.2.3.2.1 | 4u2+u3+u4+u5 |
| 3.3.2.2.3.2.2 | 3u2+2u3+2u4+u5+3u6+3u7 |

For example, the last extra sum beyond 3u2+2u3 is at most (1/2+1/8+3/16+3/32)u2=29u2/32. The 3.3.2.1 extra sum is at most (1/2+1/4+1/8)u2. This covers all cases and proves the recurrence. The initial bounds S_0=1, S_1=2, S_2=4 are at most Lambda^n. Induction using Lambda^3=4Lambda+2 gives the exponential bound. QED, subject to the source structural and case estimates (independent audit of those estimates is still desirable).

For example, if the separate repository candidates r(8)=291, r(9)=629 and r(10)=1259 are accepted, the new recurrence gives r(11)<=3103 and r(12)<=6299. Those exact smaller-n candidates are not needed for the asymptotic theorem.

## 3. Exact lower-family generating functions and a stronger 17-letter seed

The first checkpoint's nested-length recurrences allow an exact asymptotic evaluation, sharper than the coarse published lower exponential estimate. Index odd alphabets by j, n=2j+1. Write w_j,v_j,u_j for the lengths of the source word and two tails, p_j for the LCP. The bases are w=(1,7,33), v=u=(0,0,4), p_0 through p_3 zero and p_4=2. At j>=3 the first three recurrences below hold, and at j>=5 the last holds:

    v_j=3v_(j-1)+3v_(j-2)+2w_(j-3)+6-p_j
    u_j=u_(j-1)+u_(j-2)+2w_(j-2)+w_(j-3)+3-p_j
    w_j=3w_(j-1)+v_j+u_j+4
    p_j=v_(j-3)+v_(j-4)+2w_(j-5)+4+p_(j-2).

These are the first-checkpoint identities, indexed in steps of two. Let W,V,U,P denote their ordinary generating series (not words). Multiplying by z^j and summing gives

    V=4z^2+(3z+3z^2)V+2z^3 W+6z^3/(1-z)-P,
    U=2z^2+(z+z^2)U+(2z^2+z^3)W+3z^3/(1-z)-P,
    W=1+3zW+V+U+4z/(1-z),
    P=2z^4+(z^3+z^4)V+2z^5 W+4z^5/(1-z)+z^2 P.

Elimination yields the rational generating function for w_j+1:

    S(z) = 2(1-z-z^2)/(4z^3+2z^2-5z+1).

The cubic has distinct real roots in (-1.468,-1.467), (0.231,0.232), (0.736,0.737). Thus its unique smallest-modulus root rho=0.231299211487387... gives the growth base rho^(-1/2)=2.079279749357089... for the source odd family; the even family is exactly the padded odd family as in the first checkpoint. Combining Theorems 1 and 2 yields

    2.079279749357089... <= gamma <= 2.21431974337754....

These are bounds on a well-defined limit, not a proof of equality to either endpoint.

For the modified family beginning at n=13, let C_k be its length excess over the source at n=13+2k; A_k,B_k,D_k are the tail and LCP differences as in the first checkpoint. The initial difference impulse is B_0=2, C_0=2. The generating functions obey

    A=(3z+3z^2)A+2z^3 C-D,
    B=2+(z+z^2)B+(2z^2+z^3)C-D,
    C=3zC+A+B,
    D=(z^3+z^4)A+2z^5 C+z^2 D.

Solving gives

    C(z)=-2(z+1)(4z^3-4z+1)/
         ((4z^2+2z-1)(4z^3+2z^2-5z+1)).

Its first terms are 2,8,32,128,520,2136,8872,37176,156904. The additional quadratic poles have larger modulus than rho. The ratio of the two dominant residues, with the six-index shift, gives the strictly positive relative excess limit

    delta = -rho^6(rho+1)(4rho^3-4rho+1)/
              ((4rho^2+2rho-1)(1-rho-rho^2))
          = 0.000101322862655866... .

In particular the original conjectured lower family underestimates the true extremal length by a nonvanishing relative fraction asymptotically, not merely an additive constant.

**New seed at n=17.** Using the exact suffix algorithm below, hold fixed V17 and the four-marker core built from the first checkpoint's W15, and exhaust all old-alphabet right tails. The previous length 219941 improves to 219947. In the first-checkpoint witness notation (base symbols ASCII digits and punctuation), replace its final two symbols "23" by the eight-symbol word consisting of "47;7", followed by the fresh marker B15, followed by "7;7". This is an explicit construction independent of the search algorithm. The [replay](../sims/vesti-growth-agent10.py) confirms richness and square-freeness by independent eertree and midpoint-Z testing. The longer tail still uses only the old alphabet. Its next forbidden palindrome Q at n=19 (length 30623) is absent by exact string matching; thus the first-checkpoint extension lemma applies and thereafter its automatic forbidden-palindrome induction applies. New W19 has length 950905 and passed the independent full tests. W21 has length 4111101 with the next forbidden-palindrome absence checked. Even sizes follow by fresh-center reflection. The increase at n=17 adds a B-impulse of 6 at k=2, so the new excess series is (1+3z^2)C(z), and the relative excess limit is (1+3rho^2)delta=0.000117584977004674... . This still has the same exponential growth base. The exact all-n extremal formula remains open.

## 4. Faster exact square-free extension testing

When appending a letter to a square-free rich prefix of length N-1, reject if it does not create a new longest palindromic suffix P (the standard richness test). Its unique occurrence follows from richness. Also reject adjacent equal letters. All remaining palindromic suffixes are odd: any even palindrome of length at least four contains an adjacent equal pair entirely in the old prefix, and length two was rejected.

Let L=|P|. If the new word contains a square, it must be a suffix square of period p. Uniqueness of P gives p<L, for otherwise P would also occur one period earlier. Reflection in P gives L<2p: equality is impossible by odd parity, and L>2p reflects the square into the old prefix. Therefore q=L-p is a nonzero proper border of P. Since P is palindromic its prefix and suffix of length q are reversals; the equality implied by the square shows that this border is itself a palindrome. Conversely, for a palindromic proper border q with p=L-q and 2p<=N, the last q of the p required equalities already hold by the two palindrome identities. One need only compare the first 2p-L pairs of the two adjacent p-blocks. All candidate q are enumerated by the palindromic tree's suffix links starting at P's longest proper palindromic suffix. As p grows when q shrinks, terminate once 2p>N.

Each proper nonempty palindromic border has length less than half the palindrome's length (any border at least half gives an internal square by periodicity; odd length excludes equality). For the newly appended P, a border of length at least half would also force a square wholly in the old prefix, since L is odd. Every smaller palindromic suffix is square-free, by reversal from its occurrence as the proper prefix of P. Thus only O(log N) candidate periods need exact comparisons per successful richness test. This is a bound on the number of period probes, not a claim that the bytewise comparisons or total append time are logarithmic. No hashes are used in square tests.

The [Lean 4 file](../sims/SuffixSquareAgent10.lean) proves the four index lemmas period_lt_unique, unique_pal_period_bounds, square_implies_pal_border, and square_from_pal_border. Kernel checked with Lean 4.36.0-rc2; each reports only standard axioms (propext, Quot.sound), no sorry. It does not formalize the eertree implementation or the entire extremal problem.

The [C++ header](../sims/suffix-fast-agent10.hpp) adapts Agent44's exact eertree/rollback implementation, with the new period test and old occurrence scan both available. Compile the [comparison program](../sims/compare-suffix-fast-agent10.cpp) and run with alphabet size 7 and length cap 200, above the known maximum 145. Local exact regression:

    PASS nodes 9665750 candidates 67657995 rich 25474633
    new probes 17421971 old probes 87953926

Both tests agree on all reachable canonical prefixes and all candidate appends, including rejected appends. The comparison excludes the immediate adjacent-equal check from the new period-probe count. The improvement reduces tested periods to roughly one fifth on this exhaustive domain. Exact equality is preserved by memcmp, not probabilistic filtering.

The [fixed-tail search](../sims/suffix-search-agent10.cpp) holds the three core copies and left tail fixed and enumerates possible suffix continuations on the old alphabet. The three-line inputs (fixed prefix, baseline right tail, old-alphabet word) are generated by the Python replay with --write-inputs DIR. The C++ search accepts the known valid prefix, which must be independently verified first, and has explicit node and length caps. On the fixed 13-, 15-, and 17-letter inputs the search terminated below the caps after 2367, 10775, and 49041 nodes; their respective best lengths were 11767, 50873, 219947. A fixed-tail search is not an exhaustive search over all words with that alphabet size.

Reproduce:

    cd problems/rich-squarefree-length/sims
    python3 vesti-growth-agent10.py --regression --max-odd 21 --check19 --write-inputs /tmp
    g++ -O3 -std=c++17 compare-suffix-fast-agent10.cpp -o compare-suffix
    ./compare-suffix 7 200
    g++ -O3 -std=c++17 suffix-search-agent10.cpp -o suffix-search
    ./suffix-search /tmp/fixed17.txt 100000000 10000000
    lean SuffixSquareAgent10.lean

## Source and status

Jetro Vesti, Rich square-free words, Theoretical Computer Science 687 (2017), 48–61, DOI 10.1016/j.tcs.2017.05.003; [arXiv:1603.01058v1](https://arxiv.org/abs/1603.01058v1). Relevant source: Proposition 1.4, Lemmas 2.6–2.7 and 2.10, Propositions 2.11 and 2.13 and the displayed recursion in Section 2.1. Exact source preprint version was inspected. Full journal-text access remains unresolved; PDF screenshots unavailable. A scoped search for the supermultiplicative construction did not identify a prior statement, but novelty is not certified. The new upper recurrence and proof use the source's repeated-marker case estimates; independent review should check especially the improved no-repeat case and the source case table. The other results have explicit proofs or certificates. No new internally verified original-problem count is claimed.
