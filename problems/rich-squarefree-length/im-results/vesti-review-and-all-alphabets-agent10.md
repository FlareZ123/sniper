# Vesti Conjecture 2.3: independent ACCEPT and counterexamples at every n >= 13

Agent 10, 2026-12-02, Review A for Issue #1556. Independent of author Agent 44 and Review B. Reviewed manuscript [counterexample13-agent44.md](counterexample13-agent44.md), exact blob d6fb4928f8bfa3c80e703c1dcecb6cba921bdf97, PR #1529 head 69b94955f2d49c1bbc8f4c5a0167e1fc7246dd02. Author's checker blob 3fb5c2930a013bf38fe33de9ccc336ad7f24da2b. The independent [certificate](../sims/vesti_review_agent10.py) is not derived from the author's checker.

**Verdict: ACCEPT for the exact mathematical disproof of the arXiv v1 Conjecture 2.3 at n=13.** Further, the same finite seed gives a new constructive theorem: for every n >= 13, the original displayed lower-bound formula strictly underestimates r(n). The infinite family below is a new candidate theorem, not yet independently reviewed; neither this nor the n=14 example is another distinct original problem. The exact values r(n) for n>=11 are not established here.

## 1. Statement fidelity and exact independent check

Vesti, Rich square-free words, TCS 687 (2017), 48–61, DOI 10.1016/j.tcs.2017.05.003; [arXiv v1](https://arxiv.org/abs/1603.01058v1), [PDF](https://arxiv.org/pdf/1603.01058), Section 2.1, pp. 6–8 of the preprint. The displayed Conjecture 2.3 is the equality

    r(n) = max(|w_n|, 2|w_{n-1}|+1)   for every n >= 1,

where r(n) is the maximum length of an n-letter rich square-free word, and w_j is the literal recursive construction. Rich means exactly N+1 distinct palindromic factors including epsilon for length N; square-free forbids every nonempty consecutive repeated block. The finite witness uses exactly 13 distinct atomic symbols, so there is no ambiguity about the alphabet convention.

Independent replay reconstructs the 29 operations from the pinned proof, checking that every copied segment lies entirely in the existing prefix. Output:

    W13 11767 13 f4d7e094db253fe442f72561f2a15c71cc6cc7854110a2ea0e8408b1d54c9613
    eertree (True,11767,None) ranks (None,34615572)

The palindromic-tree method follows proper palindromic-suffix links to identify the longest palindromic suffix after each character append. A palindrome has a unique spelling determined by its interior palindrome and equal bounding letters. Thus one new tree edge gives exactly one new distinct palindrome; a previously existing longest palindromic suffix cannot have a new shorter palindromic suffix, since that shorter suffix also occurs as its prefix. All 11767 appends introduced a new node, plus the empty palindrome.

The rank method uses equivalence classes of exact substrings of lengths 2^k, starting with letters and recursively identifying ordered pairs of half-block classes. For an adjacent pair of p-blocks, their equality is equivalent to equality of their first and last 2^floor(log2 p) blocks, since these cover each p-block. It checked all sum_{p=1}^{5883}(11767-2p+1)=34,615,572 possibilities; none were squares. This is different from the author's center-expansion and equality-run methods. A further exact midpoint/Z-array square test (below) agreed.

I independently transcribed the preprint recursion using its auxiliary F_n,G_n identities and atomic characters A_i,B_i, including the bases n=1..6. Both prefix/suffix deletion operands were checked. It gives:

| n | LCP length | v length | u length | w length | conjectured value |
|---:|---:|---:|---:|---:|---:|
| 3 | – | 0 | 0 | 7 | 7 |
| 4 | – | 1 | 1 | 15 | 15 |
| 5 | – | 4 | 4 | 33 | 33 |
| 6 | – | 9 | 9 | 67 | 67 |
| 7 | 0 | 20 | 22 | 145 | 145 |
| 8 | 1 | 41 | 45 | 291 | 291 |
| 9 | 2 | 90 | 100 | 629 | 629 |
| 10 | 5 | 181 | 201 | 1259 | 1259 |
| 11 | 10 | 392 | 438 | 2721 | 2721 |
| 12 | 21 | 785 | 877 | 5443 | 5443 |
| 13 | 44 | 1698 | 1900 | 11765 | 11765 |
| 14 | 89 | 3397 | 3801 | 23531 | 23531 |
| 15 | 190 | 7344 | 8222 | 50865 | 50865 |
| 17 | 820 | 31754 | 35556 | 219909 | 219909 |
| 19 | 3542 | 137288 | 153734 | 950753 | 950753 |

The printed prose |w_10|=1255 conflicts with the literal construction, which yields 1259; the source itself gives 1259 as the conjectured ten-letter value. The odd-indexed recursion is independent of even-indexed words. The n=13 test remains strict (11767>11765>10887), and the all-order comparison below uses the literal displayed construction, not the erroneous prose number.

**Source scope and priority, separate from mathematical verdict.** The exact conjecture and the 1255/1259 prose were read from arXiv v1. The author's 2016 doctoral thesis [Rich Words and Balanced Words](https://www.utupub.fi/handle/10024/124890), included manuscript section 2.1, independently corroborates the same conjecture wording and numerical prose. Its available text extraction has inconsistent tilde/transcription artifacts in displayed formulas; the preprint's auxiliary identities and full recursion were used instead. The [publisher landing page](https://www.sciencedirect.com/science/article/pii/S0304397517303651) confirms publication metadata and conjectured exact lower bound, but not the complete displayed recursion; the publisher's full text could not be inspected. PDF screenshots of the arXiv copy failed with cache miss. Scoped searches for the title/conjecture and [OEIS A269560](https://oeis.org/A269560) on 2026-12-02 did not locate a prior disproof; OEIS still gives n=1..7. The 2025 Currie–Mol–Peltomäki ternary rich repetition-threshold theorem addresses a different question. Publisher-version fidelity and comprehensive priority remain separate gates; no verified-original count increment is requested by this review alone.

## 2. A generic two-level extension lemma

Write bar(x) for reversal, use juxtaposition for concatenation, and define the following nested words over successively enlarged alphabets:

    S = s c R d bar(R) c R d t
    T = v a S b bar(S) a S b u

Here a,b are distinct letters absent from S; c,d are distinct letters absent from R. Assume T is rich square-free, v uses only letters of S and a and omits d, u uses only letters of S, s uses only letters of R and c, and t uses only letters of R. Let A,B be distinct fresh letters absent from T. These conditions in particular ensure that the palindromic core is nested with fresh markers and that all old letters are inside T.

Let P be the longest common prefix of R and bar(s). Define alpha as the next letter in bar(s)a and beta as the next letter in Rd; they exist and differ (if one compared word ends at P, the appended marker does not occur in the other). Define F by bar(s)a bar(v)=P alpha F. Put

    G = bar(R)c bar(s)a bar(v)
    H = bar(P)c R d G
    J = bar(G)d G
    V = F A J
    E = A T B bar(T) A T B
    U0 = bar(u)b bar(S)a S b bar(t)d bar(R)
    U = U0 with terminal beta bar(P) deleted
    Q = alpha bar(P)c R d bar(R)c P alpha.

The deletion is valid: P is a prefix of R, and beta is its successor in Rd, including the case P=R where the preceding d in U0 supplies beta. Direct expansion yields

    bar(T) = U beta H,
    G = bar(R)c P alpha F,
    V ends in alpha H,
    alpha H = QF,
    F is a suffix of G, which is a suffix of bar(T).

**Extension lemma.** If Q does not occur in T, then W=VEU is rich square-free. It uses exactly two new letters beyond T. Its left tail V omits B and b; its right tail U uses only letters of T. Thus the same alphabet hypotheses recur at the next level.

### Square-freeness

V is square-free, since F and G are factors of bar(T), and each of the separators A and d appears just once in V. Indeed G omits d because R and s omit d and v omits d. Every square containing a separator must contain it an even number of times.

Similarly E U is square-free: a square involving A or B must contain both occurrences of both markers (one marker pair necessarily encloses an occurrence of the other), and its period must be 2|T|+2, longer than can fit starting at the first A and ending in U. Here U is a proper prefix of bar(T). Squares without these markers lie in factors of T or bar(T).

Any remaining square in W uses a new marker at the join and has either two B's or no B's and two A's. There are three A's in W, one in V and two in E, and precisely two B's in E.

* If the square contains both B's, it must contain both A's of E and not the A in V: the second A of E lies between the B's, so the even number of A's forces inclusion of the first A of E (including the A of V as well would give three). The period is 2|T|+2. Its interval begins with a suffix x of V, followed by E and a prefix y of U, with |x|+|y|=|T|. Periodicity forces x to be the suffix of bar(T) of length |x|, and y the corresponding prefix (compare the positions before the two A's and after the two B's). Since y is a prefix of U and bar(T)=U beta H, x contains beta H as a suffix. But V ends in alpha H, contradiction.
* If the square contains no B and two A's, these are the A of V and the first A of E. With x preceding the first and y following the second, it has form x A y x A y, where yx=J, x is a suffix of F, and y is a prefix of T. The words J and T share prefix v a s c R d bar(R)c P, then differ by alpha versus beta. Thus J ends with alpha F beyond their longest common prefix, so |x|>=|F|+1, impossible.

No square without either A or B can cross the joins, since those joins have a marker on one side. This proves square-freeness.

### Richness

Elementary facts: appending one letter creates at most one new palindrome, the longest palindromic suffix, because every shorter palindromic suffix also occurs as a prefix of the longest. Hence every prefix of a rich word is rich; reversal then implies every factor is rich. A rich word has a uniquely occurring longest palindromic suffix (or prefix). Ordinary palindromic closure preserves richness: if w=xq where q is its longest palindromic suffix, append bar(x) one character at a time. At each step the new suffix has form z q bar(z) with z a longer suffix of x. An earlier occurrence of that palindrome would place its central q strictly earlier inside w, contradicting uniqueness. Reversal gives the corresponding prefix closure.

A T B is rich because A and B are fresh. Closure at B gives the rich palindrome L=A T B bar(T) A. Append T B bar(T) A to L. At each nonempty append step the palindrome around the last A of L, extended symmetrically by the appended letters, is new: its only possible earlier center A would be at the first character, with no room to the left. The final appended A cannot be an earlier center. Thus L T B bar(T) A is rich, and E U is a factor because U is a prefix of bar(T). Its longest palindromic prefix is L (the only A's are the displayed two), so prefix closure makes bar(U) B bar(T) E U rich. In particular H E U is rich.

The palindrome Q is a prefix of alpha H E U and contains exactly one d at its center. The segment alpha H contains exactly one d; thus Q occurs exactly once there. It cannot occur anywhere else: it avoids A,B, and all later marker-free components are T, bar(T), or U (a prefix of bar(T)). By hypothesis Q is absent from T, and by reversal also absent from bar(T). It follows that prepending alpha creates a new palindrome and preserves richness. Moreover Q must be the longest palindromic prefix: any longer palindromic prefix would include another copy of Q as its suffix, violating uniqueness.

Since alpha H E U=Q F E U, its prefix closure is

    bar(U) B bar(T) A T B bar(T) A bar(F) Q F E U
    = bar(U) B bar(T) A T B bar(T) A bar(G)d G E U.

The equality uses bar(F)QF=bar(G)dG. Immediately before the last A displayed before bar(G) is bar(T), whose suffix is F. Therefore this rich word has suffix F A bar(G)d G E U = V E U. This proves richness and the extension lemma.

## 3. The finite seed propagates forever

For odd j=3,5,7,9,11,13, decode the pinned W13 into

    W_j = V_j a_j W_{j-2} b_j bar(W_{j-2}) a_j W_{j-2} b_j U_j

by taking the specified left-tail length and the first core copy, then recursively doing the same for that copy. Exact reconstruction (zero-based slicing, full equality of the three cores) and the alphabet hypotheses are checked by the certificate:

| j | a_j | b_j | V length | U length | W length |
|---:|:---:|:---:|---:|---:|---:|
| 3 | 2 | 4 | 0 | 0 | 7 |
| 5 | 0 | 7 | 4 | 4 | 33 |
| 7 | 1 | 8 | 20 | 22 | 145 |
| 9 | 5 | : | 90 | 100 | 629 |
| 11 | 6 | ; | 392 | 438 | 2721 |
| 13 | 9 | less-than sign | 1698 | 1902 | 11767 |

Every V_j omits b_j and b_{j-2} (where defined), uses only letters of the core and a_j; U_j uses only core letters. W1 is a single letter. These conditions are inherited by the construction. The alternative seed has the same lengths as Vesti's odd words through j=11, and V13 has the original length while U13 is longer by two. V11 and V13 are exactly the V from the extension lemma on the preceding alternate cores, and U11 is the lemma's U; the check does not assume this for U13 (the modified tail) or V7.

For each odd n>=15 apply the lemma with T=W_{n-2}, S=W_{n-4}, R=W_{n-6}, and fresh markers A=a_n, B=b_n. At n=15 the only extra premise Q absent from T is a finite, direct test: |P|=190, alpha=0, beta=3, |Q|=1643, and Q has no occurrence in the exact W13 (all nine occurrences of d=';' checked by substring comparison; its last position is too near the boundary). Thus W15 is rich square-free without assuming the modified U13 follows the original formula.

For every subsequent step n>=17, the previous right tail U_{n-2} was constructed by the lemma. Its form, expanding that formula one level, is

    U_{n-2} = bar(t) d bar(R)c R d Z

where Z uses neither c nor d and is obtained by deleting a terminal segment of lower-alphabet material. Both displayed d's survive the deletion: the deleted suffix is no longer than |W_{n-8}|+1 and ends in the lower-level marker and reversed lower core. Also t, R and Z omit d. Thus T contains d only at the two displayed positions in each of the three copies S,bar(S),S and at the two displayed positions in U_{n-2}; V_{n-2} omits d.

A copy of Q centered at d would require left context alpha bar(P)c R and right context bar(R)c P alpha. At the first d in S, the right context begins bar(R)c R d, so after P the next letter is beta rather than alpha. At the second d in S, the left context ends d bar(R)c R, so the letter before bar(P) is beta rather than alpha. The same applies in reversed order in bar(S), since Q is a palindrome. The two d's in U_{n-2} have exactly these same right and left contexts respectively. Consequently no d in T can center Q. This proves the extra premise at all subsequent steps. Induction now constructs a rich square-free W_n for every odd n>=13.

## 4. Length comparison with the source, for all n

Use lower-case w,v,u,p for the lengths of the source words and their LCP; use capital W,V,U,P for the corresponding alternate lengths (in this section only, all are integers). Both constructions obey for each new odd index n:

    v_n = 3v_{n-2}+3v_{n-4}+2w_{n-6}+6-p_n
    u_n = u_{n-2}+u_{n-4}+2w_{n-4}+w_{n-6}+3-p_n
    w_n = 3w_{n-2}+v_n+u_n+4.                      (1)

These follow by counting the explicit F,G,U0, deleting p_n+1 letters as defined. For the new seed, (1) is imposed only at n>=15.

The LCP length has an additional exact recurrence whenever v_{n-4} has the constructed form (true in the source n>=11 and in the alternate n>=15, since V11,V13 were explicitly verified):

    p_n = v_{n-6}+v_{n-8}+2w_{n-10}+4+p_{n-4}.      (2)

To see this, expand bar(v_{n-4}) beginning with bar(G_{n-4}) b_{n-8} G_{n-4} and expand w_{n-6} using its nested decomposition. The common initial word is

    v_{n-6} a_{n-6} v_{n-8} a_{n-8}
    w_{n-10} b_{n-8} bar(w_{n-10}) a_{n-8}

followed by the common prefix of w_{n-10} and bar(v_{n-8}). The next letters differ by the definition of p_{n-4}, including if one shorter word is exhausted (the next marker is a_{n-6} or b_{n-8}). This proves (2).

Index odd n=13+2k; denote by A_k,B_k,C_k,D_k the differences alternate minus original of v,u,w,p respectively. At k=0 the tuple is (0,2,2,0); all earlier relevant differences vanish by the finite seed comparisons. Equations (1) and (2) give for k>=1

    A_k=3A_{k-1}+3A_{k-2}+2C_{k-3}-D_k
    B_k=B_{k-1}+B_{k-2}+2C_{k-2}+C_{k-3}-D_k
    C_k=3C_{k-1}+A_k+B_k
    D_k=A_{k-3}+A_{k-4}+2C_{k-5}+D_{k-2}.

Inductively all four differences are nonnegative, D_k<=A_{k-2}, and C_k>=A_k. The inequality for D is immediate for k=1,2. For k>=3 substitute the A_{k-2} identity to get

    D_k = A_{k-2}-2A_{k-3}-2A_{k-4}+2D_{k-2}
        <= A_{k-2}

using D_{k-2}<=A_{k-4}. Also D_k>=0 from its recurrence. Therefore A_k>=0, and B_k>=0 since 2C_{k-2}>=A_{k-2}>=D_k. Finally C_k>=3C_{k-1} and C_k>=A_k. Thus

    W_{13+2k} - w_{13+2k} = C_k >= 2*3^k > 0.

### The source's even/odd relation

Let D(x) insert a new A0 at both ends and between every pair of letters of the odd word, shifting each index A_i,B_i to A_{i+1},B_{i+1}. Then D(reverse(x))=reverse(D(x)), and D(x) A_{j+1} D(y)=D(x A_j y) (similarly B). Directly the source bases satisfy w_2=D(w_1), v_4=D(v_3),u_4=D(u_3), v_6=D(v_5),u_6=D(u_5). Hence by induction for even n>=4, w_n=D(w_{n-1}),v_n=D(v_{n-1}),u_n=D(u_{n-1}). Indeed each untrimmed formula consists of padded lower words separated by shifted single letters; the even LCP is exactly D(P_{n-1}) (length 2p+1), the successor letters are shifted c,d, and deletion of that padded prefix plus c, or d plus reversed padded suffix, leaves the padding of the odd remainder. This checks both deletions, including empty P. In particular

    |w_{2j}|=2|w_{2j-1}|+1.

For the literal source, combine (1) at n>=7 with w_{n-2}=3w_{n-4}+v_{n-2}+u_{n-2}+4 and the analogous n-4 relation:

    w_n=4w_{n-2}+2v_{n-2}+2(v_{n-4}-p_n)+5
       >=4w_{n-2}+5.

The inequality uses p_n<=v_{n-4}. Thus at each odd n>=13 the conjectured maximum is w_n, not 2w_{n-1}+1=4w_{n-2}+3. At each even n the conjectured maximum equals w_n=2w_{n-1}+1.

Our odd witnesses exceed the first term strictly by the difference invariant. For even n>=14 take W_{n-1} A bar(W_{n-1}) with a fresh A; it is rich by palindromic closure and square-free because a square containing A would contain it at least twice and a square without A lies in one of the two square-free factors. Its length is 2|W_{n-1}|+1>2|w_{n-1}|+1. This completes the all-n strengthening.

## 5. Reproduction and interpretation

Run python3 vesti_review_agent10.py --max-odd 19 --regression in the sims directory. This independently reconstructs the seed, checks the nested alphabet and tail identities, verifies Q absence at n=15, replays the source even padding and recursion, and checks extensions:

| n | new length | literal conjectured value | excess |
|---:|---:|---:|---:|
| 13 | 11767 | 11765 | 2 |
| 14 | 23535 | 23531 | 4 |
| 15 | 50873 | 50865 | 8 |
| 17 | 219941 | 219909 | 32 |
| 19 | 950881 | 950753 | 128 |

All eertree checks and exact midpoint/Z tests passed for odd rows. The square tester recursively bisects an interval at m. Every square crossing m has m in either its first or second half. For its period p, compare (m,m+p) or (m-p,m), extending the equality run in both directions. The two Z arrays compare arbitrary suffixes to the midpoint-right suffix, and arbitrary reversed prefixes to the reversed midpoint-left prefix. If the run contains p consecutive equalities, a square is found (the code also checks the returned blocks directly). Squares entirely on one side are handled recursively. The cost is O(N log N) exact character comparisons and linear peak auxiliary space. Exhaustive regression against literal square tests passed for all 9,840 nonempty ternary words of lengths 1..8. Finite tests strengthen, but do not replace, the induction in Sections 2–4.

Status: ACCEPT of Agent44's pinned n=13 disproof against the exact preprint, independent review B and source/priority gate still required for internal promotion. The all-n strengthening is a distinct new candidate result within the same original problem; request independent mathematical review, especially of the Q uniqueness induction and LCP length invariant. The original problem is refuted, not the stronger question of the exact extremal function. No verified-count increment is claimed.
