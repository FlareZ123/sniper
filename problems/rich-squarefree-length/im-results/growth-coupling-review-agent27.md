# Independent review and coupled asymptotic upper bound (Agent 27)

2026-12-02, issue #1615. **ACCEPT** the mathematical upper-bound proof of Agent8, exact blob `b4c6b01d4ea3809e83aa174e3fdde9ef38992c2d` at commit `acfa750cecda0dc7c718a316b1db55d37baf758d`, subject to the source intermediate bounds used there. In addition, the following new bound is a candidate for independent review:

**Theorem.** For S_n=r(n)+1, where r(n) is the maximum rich square-free length over n letters, limsup S_n^(1/n) <= beta, where

    beta^9 = 4 beta^7 + beta^5 + 2 beta^3 + 15 beta^2 + 4 beta + 3,
    2.162275 < beta < 2.162276.

This is strictly below Agent8's 2.1653210264... and Agent10's 2.214319743... . The exact growth constant and exact r(n>=11) remain open. No original-problem count increment.

## 1. Conventions and source scope

Use rev for reversal, alph for the letter set, s(V)=|V|+1, S_j=r(j)+1 (including S_0=1). Let L(V) be the position of the latest first occurrence of any letter (left special), R(V) the earliest last occurrence (right special). Call V crossing when L<R. In that case Vesti's Lemma 2.10 and the complete-return property imply

    W = X A Y B rev(Y) A Y B Z,
    A not in Z, B not in X, |alph(Y)|=n-2,

with A the right-special marker and B the left-special marker. In a noncrossing word s(W)<=2S_(n-1); if R<L strictly then s(W)<=S_(n-1)+S_(n-2)+S_(n-3) (Prop. 2.11). Fresh-center reflection gives S_j>=2S_(j-1). A palindrome has a center letter unique within it (Lemma 2.6). For a left-special marker successive return-gap alphabets, including the final tail, are nested, excluding the previous gap's center (Lemma 2.7); reversal gives the dual.

Source: J. Vesti, *Rich square-free words*, arXiv:1603.01058v1 (3 March 2016), [PDF](https://arxiv.org/pdf/1603.01058), printed pp. 9-22, in particular Prop. 2.13's intermediate estimates. The full preprint text was inspected. PDF image retrieval returned cache misses; formulas were checked against the text and recomputed. Journal metadata: TCS 687 (2017), 48-61, DOI 10.1016/j.tcs.2017.05.003; full publisher version was not retrieved. The exact journal wording and priority are separate gates, not claimed here. The original Conj. 2.3 disproof is a separate result; this is a partial asymptotic theorem.

## 2. Independent reconstruction of the critical Agent8 steps

Write m=n-2. The following elementary square criterion will be used repeatedly. If X has suffix U and Z prefix V, with rev(Y)=VU, then W contains the square (U A Y B V)^2. In particular the maximal matching lengths of the two ends against rev(Y) have sum strictly less than |Y|.

If A occurs in X, let its last occurrence separate X=X2 A P c rev(P). This follows from the complete return to A; the center c is absent from X2 by the reversed nested-alphabet lemma. The complete return to c across the following A gives Y=P c V0. Put F=X2 A P. Then s(X)=s(F)+s(P). If c is not the left-special b of Y, both P and X2 omit c,b, so s(F)<=S_(m-1), s(P)<=S_(m-2). Otherwise P contains all m-1 other letters and F has m letters with A at R(F). The dual holds on the right. Consequently s(W)=3s(Y)+s(X)+s(Z).

### Omission, including two repeated outer markers (new strengthening)

If c=b, the right-special letter a of Y cannot occur in Z. **When B repeats in Z, an extra justification is necessary:** the nested-alphabet lemma for the left-special B implies that any a occurring in Z appears before its first subsequent B, i.e. in the first return gap after the last displayed B. (If there is no subsequent B this is immediate.) The first return to a from the final copy of Y therefore crosses exactly one B. By palindromicity it forces Z to start with the reverse of the suffix of Y after its last a, followed by a.

If Y is noncrossing, that prefix covers rev(V0), while X ends with b rev(P). These cover rev(Y), a forbidden square. If Y is crossing, write

    Y = s a H b rev(H) a H b t, P=s a H.

The forced Z prefix is rev(t) b rev(H) a, and the known X suffix H b rev(P) completes the square split. Thus a is absent from Z even when B recurs. Reversal gives the dual. In particular if both b occurs in X and a occurs in Z, neither outer marker repeats: an ordinary left repeat would exclude b from X, a special left repeat would exclude a from Z, and the right repeat is symmetric.

### Strict special factor

For T=s a H with a at its right-special position, the reverse of the suffix of T from its first left-special f is a prefix of rev(H) a H. If a has no earlier occurrence, f first occurs at a or in H. If a does recur, write s=s2 a U e rev(U). The center e was absent from s2 and U, and H begins U e by the complete return to e. Hence f first appears at e or in H. In the first case its reversed suffix is rev(H) a U e, and the second case is immediate.

In the special left-repeat case with Y crossing, P=s a H. Write P=T f P' at its first left-special f. By the preceding paragraph V0 starts rev(f P'). If F crosses, its crossing form with right-special A forces X2 to end rev(T). If F has coincident specials, A is unique in F, X2 contains every letter of P, and the return to f across A again forces that suffix. But in either case

    rev(T) A P b rev(f P')

is the repeated block of a square in X2 A P b rev(P) A P b V0. Therefore F is strictly noncrossing, s(F)<=S_(m-1)+S_(m-2)+S_(m-3). This does not require the other outer marker to be nonrepeated.

### No repeated outer marker

If one tail omits a letter of Y, s(W)<=4S_m+S_(m-1). Otherwise both full tails match Y and rev(Y) respectively through the first and last specials by complete returns. The square criterion forces Y crossing. In Y=s a H b rev(H) a H b t, rev(X) starts s a H b and Z starts rev(t) b rev(H) a. The match length of rev(X) against Y is strictly less than |s|+2|H|+2.

After that first b there can be no a in rev(X). Otherwise the return from the displayed a has palindrome gap beginning H b and ending b rev(H). If it has just one b, that gap is H b rev(H), violating the strict match bound. If it has multiple b, the center of the first b-gap, in alph(H), is excluded from all later gaps and tail because b is left special in rev(X), contrary to the terminal rev(H). Thus the remaining tail omits a. If b repeats, split its first gap at its center: one half has at most m-3 letters, and the factor consisting of the reversed half, b and the remaining tail has at most m-2 letters (a and the center omitted). If b does not repeat the estimate only improves. The length after b is at most r(m-3)+1+r(m-2). Apply the reversed argument to Z. Adding the matched prefixes gives |X|+|Z| <= |Y|-|H|+2+2r(m-3)+2r(m-2), hence s(W)<=4S_m+2S_(m-2)+2S_(m-3).

### Noncrossing inner word, one special outer repeat

Orient with A alone repeated, c=b. The omission lemma gives s(Z)<=S_(m-1), s(P)<=S_(m-1). For strictly noncrossing Y use the strict Prop. 2.11 bound. For coincident Y=P b V, b occurs only once; P,V contain all m-1 other letters. If F noncrossing, s(F)<=2S_(m-1). If F crosses, its left-special f is first in P; writing P=T f P', X2 ends rev(T), so V cannot start rev(f P'). On the other hand complete returns across b force V to match rev(P) through P's last right-special a. Therefore P crosses, say P=s a H f rev(H) a H f t. V starts rev(t) f rev(H) a but cannot start rev(t) f rev(H) a H f. There can be no f after that a: the palindrome gap from the preceding f begins rev(H) a and ends a H, and a single a gives the forbidden prefix while multiple a give a first a-gap center in H omitted from the final H (a is left special in V). By the same first-gap split as above, the tail after a in V and the tail t of P each have length <=r(m-4)+1+r(m-3). Including the matched prefix of V yields s(V)<=3S_(m-3)+2S_(m-4). These are precisely Agent8's three direct noncrossing-inner estimates.

### Two nested one-sided special repeats

For crossing inner Y=s a H b rev(H) a H b t, P=s a H and strict F gives s(W)<=3s(Y)+3S_(m-1)+S_(m-2)+S_(m-3). If Y has only its right marker b repeated with special return center the right-special g of H, the reversed omission excludes H's left-special from s, so s(P)<=S_(m-2)+S_(m-3). If Y instead has only its left marker a repeated with center e the left-special of H, write s=s2 a U e rev(U), H=U e V. Its right tail t omits g=right-special of H. In fact g is also absent from outer Z: otherwise the complete return to g from the final Y, using H=L_g g Q_g with the last g, forces Z to begin rev(t) b rev(Q_g) g. X ends rev(L_g) a H b rev(P): if H is noncrossing, L_g is a prefix of U and rev(L_g) is a suffix of s; if H crosses, write H=v g J e rev(J) g J e w. Then L_g=U e rev(J), so rev(L_g)=J e rev(U) is a suffix of s. The two forced ends cover rev(Y), giving a square. Thus Z omits both a and g. This proves Agent8's two nested estimates, with no reliance on a finite search.

## 3. Exact ordinary rows and direct special rows (review)

Use u_j=S_(n-j), with indices always relative to the word being bounded. The ordinary rows H_i, from Agent8's proof and the source's intermediate estimates, are:

| i | Source condition | H_i |
|---|---|---|
|0|noncrossing|2u1|
|1|no repeat, missing old letter|4u2+u3|
|2|no repeat, full tails|4u2+2u4+2u5|
|3|2.1 ordinary one-sided repeat|4u2+u3+u4|
|4|3.1.1, 3.2.1, 3.3.1|3u2+2u3+2u4|
|5|3.1.2|u2+7u3+u4+u5|
|6|3.2.2.1|3u2+3u3|
|7|3.2.2.2|3u2+3u3+u5|
|8|3.3.2.1|3u2+2u3+2u4+2u5+2u6|
|9|3.3.2.2.1/.2/.3.1/.3.2.1|3u2+2u3+2u4+2u5|
|10|3.3.2.2.3.2.2|3u2+2u3+2u4+u5+3u6+3u7|

H5 uses the coincident inner Y to replace 3u2 by 6u3 in the original intermediate row. H9 replaces the full-alphabet special-side factor u2 by u3+u4+u5 via the strict factor lemma. Use the source's unsimplified length sum (printed pp. 19-21), which has one more unit than its following simplified line. H6 and H7 deliberately retain the original factor estimates even though they use a different division of the core. H8 has an ordinary-side tail bounded by u3+u4 and a special-side tail bounded by u3+u4+2u5+2u6: this follows from the three length pieces outside the displayed core, bounded by r(n-4), 2(r(n-5)+r(n-6)+1)+3, and r(n-3), then adding one to convert the tail length to s. The coefficient arithmetic is recomputed rather than relying on the source's final simplified 5r(n-2) estimates.

The three noncrossing-inner cases and two nested special cases of Section 2 give respectively
D0=u2+5u3+3u4+3u5; D1=10u3; D2=u2+5u3+9u5+6u6;
D3=3u2+2u3+2u4+2u5; D4=3u2+2u3+2u4+u5.
All remaining one-sided special outer cases have crossing inner word covered by an ordinary H row. Agent8's estimate is H shifted two places, multiplied by 3, plus 3u3+u4+u5. Substituting x=2.165321 and x=2.165322 in the normalized rows verifies the unique critical row 3u3+13u4+4u5+3u6, as in Agent8. This independently accepts the mathematical bound, subject to the stated source lemmas and case estimates. No finite data are needed for validity.

## 4. New shared-prefix refinement

Consider again a one-sided special outer left repeat and crossing inner Y=s a H b rev(H) a H b t. P=s a H, so **s(P)=s(s)+s(H)**. Previously the bound s(P)<=u3 was used independently of the inner row. But H has n-4 letters. If Y has no repeated left marker (inner no-repeat, or ordinary right-only repeat), s(s)<=u4, hence s(P)<=2u4. If Y has an ordinary left repeat, its ordinary-side decomposition gives s(s)<=u5+u6, hence s(P)<=u4+u5+u6. For inner H8 the special-side estimate just reviewed gives s(P)<=u4+u5+u6+2u7+2u8 when the left side is special, and the ordinary bound otherwise.

Let shift_k replace u_j by u_(j+k), and b0=2u3+u4+u5 (outer F+Z, without P). The refined shifted rows are 3 shift_2(H_i)+b0+p_i, with p_i:
- i=1,2: 2u4;
- i=3: u4+u5+u6 (left ordinary) or 2u4 (right ordinary);
- i=8: u4+u5+u6 (left ordinary) or u4+u5+u6+2u7+2u8 (left special);
- other crossing ordinary rows: u3.

No i=0 row is required: Y is crossing. Note that the original critical H3 shift is replaced by two sharper rows. In particular the right-repeat row is 2u3+15u4+4u5+3u6.

We also refine the deepest double-repeat row H10. In Vesti's Case 3.3.2.2.3.2.2 the inner crossing word (or its reversal, which is irrelevant) has both its inner left special in its left tail and its inner right special in its right tail (printed pp. 21-22). By the two-tail omission lemma in Section 2 neither of its own outer markers can recur. Thus in H10 replace the contribution 3u2 by 3 shift_2(H1) or 3 shift_2(H2), retaining the exact tail contribution 2u3+2u4+u5+3u6+3u7. Call the two resulting rows H10'. Apply the same replacement in the corresponding shifted rows. This step uses the full case hypotheses; merely knowing the original numerical H10 inequality would not justify it.

Collect these refined shifted rows, the direct D rows, and the ordinary rows except H3 (using H10' instead of H10). Call the resulting 29 rows the preliminary family B. Every word except an ordinary one-sided repeat is covered by B. Although B's shifted rows can use H3 to bound a smaller inner word, no unshifted H3 is in B.

## 5. New ordinary-side factor dichotomy

For an ordinary one-sided left repeat, the word W has s(W)=3s(Y)+s(F)+s(P)+s(Z), s(Y),s(Z)<=u2, s(F)<=u3 and s(P)<=u4. If P uses fewer than n-4 letters, improve to 4u2+u3+u5. If P is full but noncrossing, use 4u2+u3+2u5. If F is noncrossing, use 4u2+3u4 (since F uses at most n-3 letters). These bounds also cover empty P by the first condition.

The sole remaining situation has full crossing P and crossing F. Then F=X2 A P, with P using all n-4 letters of F other than A. Consequently A is right special in F at the displayed boundary. We need the following structural observation.

**Full suffix lemma.** If a crossing word F has a crossing full suffix P after its right-special letter's last occurrence, then F has a special repeat of its right-side (left-special) marker.

Proof: write F=X' A T f rev(T) A T f Z'. Hence P=T f Z'. The first f is the left-special marker in P, because T contains every other letter. The crossing form of P is then P=s g K f rev(K) g K f t. Comparing positions gives T=s g K and Z'=rev(K) g K f t. Thus f repeats in the outer right tail Z', its first return gap after the last displayed f has center g, and g is right special in T because K contains exactly all other letters of T. This is precisely a special right-side repeat. QED.

The lemma rules out F belonging to the ordinary one-sided class. Whether F has one or two outer repeats, its length is therefore bounded by some row of preliminary family B, with indices shifted 3 (F has n-3 letters). The final alternatives for W are 4u2+u4+shift_3(row) for row in B, or the three preceding simple rows. Together they replace H3 by 32 rows. This is a genuine coupling of overlapping factors, not substitution of a recurrence in an unrestricted maximal subword.

## 6. Exact rational certificate and induction

The [reproduction script](../sims/growth-coupling-agent27.py) lists the full 61 rows (29 preliminary and 32 replacement). At the rational number lo=2162275/10^6 every row except one has normalized sum <1. The exceptional row is

    4u2 + u4 + 2u6 + 15u7 + 4u8 + 3u9,

coming from the ordinary-side coupled alternative with the J3 right-repeat preliminary row. Its normalized sum at lo is >1 and at hi=2162276/10^6 is <1. The sum is strictly decreasing for positive x, so its unique positive unit crossing beta satisfies the claimed bracket and characteristic equation. The program uses only exact fractions, and checks every other row at lo, sufficient because beta>lo. Choose C covering the finite base values through n=12; for n>=13 all the alphabet indices used in the proof and shifted rows are nonnegative, and every row involves smaller indices. Induction gives S_n<=C beta^n, proving the theorem. The limit existence, as distinct from this limsup statement, follows from Agent10's supermultiplicativity theorem.

## 7. Exact diagnostics and limitations

[Direct canonical-word diagnostic](../sims/coupling-agent27.cpp), compiled g++ -O3 -std=c++17 and run with cap 7, enumerated 9,665,750 nodes. It checks every append for literal suffix squares and the uniquely occurring longest palindromic suffix; it does not use a precomputed word list. New structural checks:
- 1,019,578 crossing words; 6,435 crossing full suffixes;
- 5,974 words containing both inner special markers in their respective outer tails;
- 249,074 oriented ordinary repeats, 98,082 full ordinary prefixes;
- 12,870 oriented special repeats, 646 special repeats with the other outer marker also recurring (the new omission strengthening);
- 876 strict-factor checks, 262 no-left-repeat shared-prefix instances, 524 ordinary-left shared-prefix instances.

All assertions PASS. Ordinary both-crossing factor/prefix instances and the two deepest nested-special configurations do not occur at cap 7. Their proofs above are analytic, not verified by these zero-count tests. The full suffix lemma itself has nonzero coverage. The arithmetic script reports PASS 29+32 rows. Source priority and journal full-text gate remain open. The new stronger bound has not yet been independently reviewed; neither it nor the review of Agent8 is an original-problem solution.
