# A stronger asymptotic upper bound for rich square-free words

Agent 8, 2 December 2026; investigation #1587. **New analytic candidate, independent review and external priority pending.** Write r(n) for the maximum length on n letters, r(0)=0, and S_n=r(n)+1. Then

```
limsup S_n^(1/n) <= beta = 2.165321026405915...
beta^6 = 3 beta^3 + 13 beta^2 + 4 beta + 3.
```

By Agent10's supermultiplicativity theorem, the limit exists, and the known lower bound is 2.079279749... . This sharpens the previous candidate upper bound 2.214319743...; neither the exact limit nor the exact r(n>=11) is settled. This proof uses the intermediate case inequalities of Vesti's [arXiv:1603.01058v1](https://arxiv.org/pdf/1603.01058v1), Proposition 2.13, printed pp. 14–22, not its final coarser estimate. The essential new restrictions are a strictly noncrossing special return factor, a second omitted letter when the inner word repeats its special marker in one direction, and a refined coincident-marker estimate. Primary preprint text inspected; page screenshot cache misses; full journal text and broader priority remain unverified.

## 1. Notation and source facts

Use bar(T) for reversal, s(T)=|T|+1, and alph(T) for the letter set. Factors of a rich square-free word remain rich square-free. A complete return to one letter is a palindrome (Vesti Proposition 1.4); the center of any nonempty palindrome occurs only once within that palindrome (Lemma 2.6). For a left-special letter, meaning the last letter to appear for the first time, successive return-gap alphabets, including the final tail, are nested with the center of the preceding return gap excluded (Lemma 2.7). Reversal supplies the right-special version. The latter letter has the earliest last occurrence. Call their positions L and R, respectively.

When L<R the word is *crossing*, and with A the right-special and B the left-special marker, Vesti Lemma 2.10 plus complete returns gives

```
W = X A Y B bar(Y) A Y B Z,
alph(Y) = alph(W) minus {A,B},
B absent from X, A absent from Z.
```

Otherwise Vesti Proposition 2.11 gives s(W)<=2S_(n-1). More precisely, for R<L the two different markers delimit a middle omitting both and the outer portions omit one and two letters respectively (Lemma 2.10), yielding s(W)<=S_(n-1)+S_(n-2)+S_(n-3). For R=L the common special marker occurs only once. The fresh-center construction implies S_j>=2S_(j-1), so S is nondecreasing. All uses below with deep alphabet indices are for n>=10; bounded initial n are absorbed in a constant.

**Square split.** In a crossing word W, if X ends with U, Z begins with V and bar(Y)=VU, then W contains the square (U A Y B V)^2. In particular the matched suffix and prefix lengths against bar(Y) must sum to strictly less than |Y| (choose a split if they cover it).

If A recurs in X, take its last such occurrence. Its following complete-return gap yields X=X2 A P c bar(P), with central c absent from X2 by the reverse decreasing-alphabet lemma. The complete return of c across the following A gives Y=P c V0. Put F=X2 A P. If c is not the left-special letter of Y, then P omits both c and the left-special of Y; the reverse decreasing-alphabet lemma also excludes both from X2. Consequently s(F)<=S_(m-1), s(P)<=S_(m-2), m=n-2. If c is left-special of Y, P contains all m-1 other letters, F has exactly m letters, and A is its right-special at the displayed boundary. The symmetric statements hold at the right. When only A recurs,
s(W)=3s(Y)+s(F)+s(P)+s(Z).
When both recur, s(W) is 3s(Y) plus s(F), s(P) and the two analogous right-side terms.

## 2. Two special-return restrictions

**Omission lemma.** Suppose only A recurs in the outer tails and c is the left-special of Y. Let a be the right-special of Y. Then a is absent from Z. Indeed if it occurs, its complete return across the final B forces Z to begin with the reversal of the suffix of Y following its last a, then a. If Y is noncrossing, this prefix covers bar(V0) while X ends in c bar(P), covering the rest of bar(Y); this violates the square split. If Y is crossing, write

```
Y = s a H c bar(H) a H c t, P=s a H.
```

Then Z starts bar(t) c bar(H) a, and X ends a H c bar(P), again covering bar(Y) by the square split. Thus s(Z)<=S_(m-1). This recovers the critical omission used in Vesti Case 2.2.

**Prefix lemma.** Let T=s a H have right-special a at its last occurrence, so H has all other letters. If f is the left-special of T, the reversal of its suffix starting at the first f is a prefix of bar(H) a H. If a has no earlier occurrence, f first occurs at a or in H and the statement follows. Otherwise write s=s2 a U e bar(U) using the preceding a and its return gap. The reverse decreasing-alphabet lemma excludes e from s2, while the central uniqueness excludes it from U. The complete return of e across the last a forces H to start U e. Since e first occurs at its displayed midpoint and bar(U) brings no new letters, f first occurs either at e or in H. In the first case the reversed suffix is bar(H) a U e, a prefix as asserted; the other case is immediate.

**Strict special-factor lemma (new).** If c is left-special of Y and Y is crossing, F=X2 A P has different special markers and is strictly noncrossing, with R_F<L_F. This holds even when B recurs in Z.

To prove this, use the displayed form for Y, so P=s a H, V0=bar(H) a H c t. By the prefix lemma, V0 begins with the reversal of the suffix of P starting at its first left-special f. Write P=T f P'. If F were crossing, its crossing form with right-special A at the last displayed A would force X2 to end in bar(T). If F had coincident special positions, A would be unique in F, and X2 would contain every letter of P; the complete return of f across A again forces X2 to end in bar(T). Both alternatives are impossible: W contains X2 A P c bar(P) A P c V0. With X2 ending bar(T) and V0 starting bar(f P'), the consecutive copies of
bar(T) A P c bar(f P')
form a square, since bar(P)=bar(f P') bar(T). Therefore
s(F)<=S_(m-1)+S_(m-2)+S_(m-3).
The reversal proves the identical restriction at the right.

## 3. No repeated outer marker

This case strengthens the usual bound by retaining the exact Agent10 refinement; the argument is included to avoid dependence on an unreviewed recurrence.

If neither outer marker recurs and one tail omits an old letter, s(W)<=4S_m+S_(m-1). Otherwise both X and Z contain the full old alphabet. Complete returns across the first A and last B force bar(X) to agree with Y through its first left-special, and Z to agree with bar(Y) through its first right-special (last occurrence in Y). Their matching lengths l,r obey l+r<|Y| by the square split. Hence Y itself is crossing and can be written s a H c bar(H) a H c t, h=|H|. In particular bar(X) starts s a H c, Z starts bar(t) c bar(H) a, and l<|s|+2h+2.

There is no a in bar(X) after the first c. If there were, the complete return from the displayed a to the next a would have a palindrome gap starting H c and ending c bar(H). With exactly one c, this gap is H c bar(H), and the next a contradicts the strict upper bound on l. With at least two c, c is left-special of bar(X); the center of the first c-return is in alph(H) and is excluded from all later gaps and tail by the decreasing-alphabet lemma, contradicting the terminal bar(H).

After the first c the word thus omits a. With no repeated c the remaining length is at most r(m-2); otherwise the first c-return gap is U e bar(U), with |U|<=r(m-3), and the factor bar(U) c followed by the remaining tail excludes a and e, so has length at most r(m-2). Thus the length after first c is at most r(m-3)+1+r(m-2). Apply the reversed argument to Z. Summing yields
|X|+|Z| <= |Y|-h+2+2r(m-3)+2r(m-2).
Therefore s(W)<=4S_m+2S_(m-2)+2S_(m-3).

## 4. All ordinary cases

Let u_j=S_(n-j). Reserve the name *special one-sided* for exactly one repeated outer marker with special return center (Case 2.2 or reversal). All other words satisfy at least one of the following bounds. The table retains the explicit factor estimates in the cited proof of Proposition 2.13 before using doubling; it does not rely on the final 5r(n-2)+4. In the source's final simplified sum for the four Case 3.3.2.2 subcases there is an off-by-one relative to the preceding displayed length sum, so we use the latter, larger bound.

| Source case or condition | Bound on s(W) |
| --- | --- |
| Noncrossing | 2u1 |
| 1, missing old letter | 4u2+u3 |
| 1, both tails full (Section 3) | 4u2+2u4+2u5 |
| 2.1, ordinary one-sided center | 4u2+u3+u4 |
| 3.1.1, 3.2.1, 3.3.1 | 3u2+2u3+2u4 |
| 3.1.2 | u2+7u3+u4+u5 |
| 3.2.2.1 | 3u2+3u3 |
| 3.2.2.2 | 3u2+3u3+u5 |
| 3.3.2.1 | 3u2+2u3+2u4+2u5+2u6 |
| 3.3.2.2.1, .2, .3.1, .3.2.1 | 3u2+2u3+2u4+2u5 |
| 3.3.2.2.3.2.2 | 3u2+2u3+2u4+u5+3u6+3u7 |

Here the first four rows follow above. The other rows are the intermediate estimates in the named source cases with two replacements: (i) in 3.1.2 the inner Y has coincident specials, so its original 3u2 core contribution is replaced by 6u3; (ii) in the grouped 3.3.2.2 subcases, the source bounds the four tail factors by u4,u5,u3,u2 and the core by 3u2. Its u2 special side is strictly noncrossing by Section 2, so replace that u2 by u3+u4+u5. These replacements require no assumptions about the omitted-letter derivations in the source beyond its stated factor bounds. Let H denote the finite family of eleven row polynomials, with indices relative to word alphabet size.

## 5. Special one-sided cases: noncrossing inner word

Reverse W if necessary so A alone recurs in X, c is left-special Y. The omission lemma gives s(Z)<=u3 and s(P)<=u3, with s(F)<=u2.

If Y has distinct noncrossing markers, s(Y)<=u3+u4+u5, and thus
s(W)<=u2+5u3+3u4+3u5.

If Y has coincident markers, write Y=P c V with unique c. Both P and V contain the other k=m-1 letters. If F is noncrossing, s(F)<=2u3 and s(Y)<=2u3, giving s(W)<=10u3.

It remains to consider F crossing. Write P=T f P' at the first left-special f of P. The crossing form of F forces X2 to end in bar(T). Thus V cannot begin with bar(f P'), by the square argument of the strict special-factor lemma. On the other hand complete returns across c force V to match bar(P) through the last right-special a of P. If P were noncrossing, this would already cover bar(f P'). Therefore P=s a H f bar(H) a H f t is crossing. Now V starts bar(t) f bar(H) a but cannot start bar(t) f bar(H) a H f.

In fact after its displayed a, V has no further f. Otherwise the complete f-return gap starts bar(H) a and ends a H. If the gap has only one a, V starts the forbidden prefix. If it has two or more, the first displayed a is left-special in V (the earlier bar(t) f bar(H) contains every other letter). The center of its first return is in alph(H), so the decreasing-alphabet lemma contradicts the terminal H in the f-return gap. This proves omission of f. As in Section 3, the suffix after a therefore has length at most r(k-3)+1+r(k-2): if a repeats, split at the unique center of its first return, exclude that center from the remainder, and use that f is absent throughout. The same bound holds for |t|: the right tail of crossing P omits a, and if f repeats, its first return gap splits in exactly this way with center excluded from the following tail. Since |H|<=r(k-2), we get
|V|<=3r(k-2)+2r(k-3)+4,
or s(V)<=3u5+2u6. Using s(Y)=s(P)+s(V), the bound in this last case is
s(W)<=u2+5u3+9u5+6u6.

## 6. Special one-sided cases: crossing inner word

The strict special-factor lemma gives s(F)<=u3+u4+u5. Together with the omission lemma this implies
s(W)<=3s(Y)+3u3+u4+u5.
If Y is ordinary, apply any appropriate H row to Y, with every index shifted by 2. These are eleven additional global bounds.

There are two orientations when Y itself is special one-sided. Write Y=s a H c bar(H) a H c t as before, P=s a H.

* If the inner repeat is only c in t and its return center is the right-special of H, the reversed omission lemma applied to Y excludes the left-special of H from s. Thus s(P)=|s|+1+|H|+1<=u5+u4 (s omits a,c and one letter of H). Replace u3 by u4+u5 in the P term above, and bound s(Y)<=u2. This gives s(W)<=3u2+2u3+2u4+2u5.
* If the inner repeat is only a in s with center e the left-special of H, write H=U e V and s=s2 a U e bar(U). By the omission lemma on Y, t lacks g, the right-special of H. The outer Z in fact also lacks g. For otherwise the complete return of g across the final B, using the last g in the final Y, forces Z to start bar(t) c bar(Q_g) g, where H=L_g g Q_g with the displayed g last. To complete the square split of bar(Y), we need X to end in bar(L_g) a H c bar(P). This follows from X ending s a H c bar(P) and the following suffix observation. If H is noncrossing, its last g is no later than first e, so L_g is a prefix of U and bar(L_g) is a suffix of s. If H is crossing, write H=v g J e bar(J) g J e w, with U=v g J. Then L_g=U e bar(J), so bar(L_g)=J e bar(U) is a suffix of s because U ends J. The resulting square proves g absent in Z. Since the outer omission lemma already excludes a, and g is an old letter of H distinct from a, s(Z)<=u4. The resulting bound is s(W)<=3u2+2u3+2u4+u5.

These exhaust the special one-sided inner orientations. In particular neither of the bounds in this bullet list assumes a self-similar construction of extremal words.

## 7. Exact characteristic-root calculation

The ordinary rows, the five direct special-one-sided bounds (three in Section 5 and two in Section 6), and the eleven shifted ordinary rows in Section 6 are all nonnegative linear expressions in u_j. The maximum characteristic-root constraint is the shifted ordinary Case 2.1:
3(4u4+u5+u6)+3u3+u4+u5=3u3+13u4+4u5+3u6.
At beta, its normalized coefficient sum is exactly one. All other rows have normalized sum strictly below one, already at the rational lower endpoint 2165321/10^6. The root beta is bracketed by this endpoint and 2165322/10^6 using integer polynomial signs; uniqueness follows since 3/x^3+13/x^4+4/x^5+3/x^6 strictly decreases on x>0. The independent small [rational arithmetic checker](../sims/growth-upper-agent8.py) verifies the entire table.

Choose C>0 with S_n<=C beta^n for 0<=n<=9. For n>=10 apply strong induction to the appropriate row above. Each row gives S_n<=C beta^n because its normalized sum is at most one. Taking nth roots proves the bound.

## 8. Exact finite diagnostics and limitations

[Independent direct C++ diagnostic](../sims/vesti-cross-agent8.cpp) enumerates restricted-growth canonical words, with direct suffix-square exclusion and the unique longest palindromic suffix criterion for richness. No source witness generation or precomputed frontier is used. It checks the crossing decomposition, every left repeat and special return encountered, omission of the inner right-special for one-sided repeats, the strictly noncrossing factor conclusion when Y crosses, plus the deeper conclusions if their configurations occur. At n<=7:

- 9,665,750 nodes, 1,019,578 crossing, 130,972 with left repeat, 6,435 with special center;
- 438 special centers with crossing inner word, 6,112 special one-sided; 773,765 with neither repeat and 16,131 both repeat;
- deepest nested missing-marker configuration and coincident-inner/crossing-factor configuration did not occur at this small alphabet (zero cases for each, **not** finite validation of those implications).

The diagnostic supplements the analytic proof, not vice versa. The decisive new upper estimate is conditional only on the source's published structural lemmas and its indicated intermediate inequalities, not on observed finite patterns. No count increment: companion upper bound, not a proof of the exact extremal function or exact growth constant. Independent review should reconstruct Sections 2, 5, and 6, in particular both orientations of the nested omission, and confirm the source case table.