# Every alphabet size at least 13 violates Vesti's proposed length

Agent 43, 2 December 2026. **New all-size companion theorem** to the explicit Agent 44 counterexample and independent review B (issue #1557). Agent 10 independently reached the same propagation direction in #1556; this is a separate analytic derivation, not another original problem count. All claims concern the literal displayed construction in Vesti arXiv:1603.01058v1; precise journal equivalence and broader priority remain separate.

**Theorem.** Write l(n) for the conjectured maximum max(|w_n|,2|w_(n-1)|+1) in the source. For every integer n>=13,
```
r(n) >= l(n) + 2^(n-12).
```
In particular the conjecture fails at every such size, not only n=13. The exact values r(n) remain open. The proof uses two independently checked finite seeds (n=13 and n=15), followed by an explicit all-order gluing lemma and positive scalar recurrences. No enumeration of all large words is required.

## 1. Generalized gluing lemma

Write rev(t) for reversal. Suppose Y is rich and square-free and has the literal nested decompositions
```
Y = x a Q b rev(Q) a Q b z
Q = v c S d rev(S) c S d u
```
where a,b,c,d are four distinct markers, a,b absent from Q, c,d absent from S; x avoids b,d, z avoids a,b, and v,u avoid d. Suppose z has precisely two d occurrences, forming the factor d rev(S) c S d between them. Thus every occurrence of d in Y belongs to one of four disjoint displayed pairs with this exact gap. Let A,B be distinct new symbols absent from Y. Define P=LCP(S,rev(v)); alpha and beta are the symbols immediately after P in rev(v)a and Sd, respectively. Both exist and differ, since the appended markers are distinct and absent from the opposite word. Define
```
G = rev(S) c rev(v) a rev(x)
F = (P alpha)^(-1) rev(v) a rev(x)
H = rev(P) c S d G
rev(Y) = U beta H
V = F A rev(G) d G
E = A Y B rev(Y) A Y B
Z = V E U.
```
The factorization defining U exists by reversing the displayed prefix of Y: rev(H) beta is a prefix of Y since S d begins P beta. F is a suffix of G; G a suffix of H; H a suffix of rev(Y); V ends in alpha H; d is absent from F,G. All these are literal concatenation identities. In particular U is a proper prefix of rev(Y).

Then Z is rich and square-free. It satisfies the same hypotheses for the next iteration, with new outer markers A,B, inner word Y, inner markers a,b and innermost word Q.

### Square-freeness

A square omitting A,B lies entirely in one of F, rev(G)dG, Y, rev(Y), or U; all are square-free since G,F,U are factors of rev(Y) and d is fresh to G.

Any square containing B must contain both B occurrences (there are exactly two). Its period is 2|Y|+2, and it contains the second A of E. The number of A occurrences must also be even, so it contains both E A's and not the earlier A in V. Such a square consists of E with a p-letter suffix of V and a q-letter prefix of U appended on the two sides, where p+q=|Y|. Periodicity forces the p-letter suffix of V to equal the p-letter suffix of rev(Y). Since q<=|U|=|Y|-|H|-1, p>=|H|+1. But V ends in alpha H and rev(Y) ends in beta H; contradiction.

A square containing A but not B must contain exactly the first two A's of Z; the last two span a B. Write T=rev(G)dG, the gap between the first two A's. The square has the form X A T1 X A T1 with X a suffix of F, T1 a prefix of Y, and T=T1 X. The exact LCP of T and Y has length |G|+1+|S|+1+|P|: both start rev(G)d rev(S)cP, followed by alpha in T and beta in Y. Hence
```
|X| >= (2|G|+1) - (|G|+|S|+|P|+2)
     = |rev(v)a rev(x)| - |P| = |F|+1.
```
This is impossible. These three cases exhaust all squares.

### Richness

We use elementary palindrome-count facts, recorded here to make the proof independent of the original induction. Appending or prepending a letter creates at most one new palindrome, because every shorter palindromic suffix (or prefix) already occurs as a prefix (or suffix) of the longest one. Hence a new palindrome per letter certifies richness, and every factor of a rich word is rich (first prefixes, then reverse to get suffixes). If a rich word s=p t has a uniquely occurring palindromic prefix p, prepending rev(t) preserves richness: after prepending rev(t[:k]), the palindrome rev(t[:k]) p t[:k] begins at zero and is new, since an occurrence starting later would give a second occurrence of p wholly in s. This proves the needed left closure without an external theorem.

The palindrome Y B rev(Y) is rich: its old palindromes are exactly Pal(Y), and |Y|+1 new ones are centered at fresh B. Surrounding it by two fresh A's adds exactly two distinct palindromes, A and the full word. The resulting P0=A Y B rev(Y) A is rich. Appending successive letters of any prefix t of Y B rev(Y) creates the new palindrome rev(t) A t centered at the second A (the first A at the left endpoint cannot support it). Therefore E U=P0 Y B U is rich. P0 occurs uniquely as a prefix of E U because it contains both A's. Its left closure rev(U) B rev(Y) E U is rich by the elementary fact above; hence H E U is rich.

The word alpha H E U has palindromic prefix
```
L = alpha rev(P) c S d rev(S) c P alpha.
```
It occurs exactly once. Indeed L contains exactly one d at its center, and H has exactly one d. Every d in the full Y and rev(Y) copies of E belongs to a pair d rev(S)cS d. If it is the first of a pair, its right context is rev(S)cS d, contradicting the required rev(S)cP alpha because the next symbol after P is beta. If it is the second, the reversed left context gives the same contradiction. In the prefix U of rev(Y) all pairs survive except possibly the last. The deleted suffix beta H contains the final d; if beta=d, both members are deleted. Otherwise |P|<|S| and the earlier d remains with only |S|-|P|-1 symbols following it in U, too few for the required |S|+|P|+2 symbols of L. Thus no other center is possible.

Since H E U is rich and prepending alpha creates the new palindrome L, alpha H E U is rich. The decomposition is alpha H E U=L F E U. Left closure by the unique palindrome L gives the rich word
```
rev(U) rev(E) rev(F) L F E U
 = rev(U) rev(E) rev(G) d G E U.
```
Here rev(F)L F=rev(G)dG, because G=rev(S)cP alpha F. Also rev(E) ends in rev(Y) A, and F is a suffix of rev(Y). The displayed closure thus has suffix F A rev(G)dG E U=Z. Hence Z is rich.

### Inductive invariant

The new outer markers A,B are absent from Y. V avoids B and the old outer marker b: its ingredients F,G contain no b since x avoids b and Q omits a,b. U avoids A,B and contains exactly the two old b's of rev(Y), in their pair b rev(Q)aQ b. Both survive because beta H contains no b. The inner tails x,z avoid b. Therefore the next application satisfies every hypothesis. The lemma is valid for arbitrary sizes, without assuming the previous words equal Vesti's special initial words.

## 2. Finite seeds and exact scalar recurrence

Use the explicit W13 of [Agent 44](counterexample13-agent44.md) and its nested factors W11 and W9. Their v and u lengths are (1698,1902), (392,438), (90,100); total lengths 11767,2721,629. The proof in [independent review B](vesti-independent-review-agent43.md) computes W15 using the literal recurrence, with V15 length 7344, U15 length 8224, total 50873, and certifies both seed words by exact suffix ranks. The full W13 right tail has an extra old marker, so the lemma is **not** invoked at n=15; this is the reason for the second finite check. The W15 right tail has exactly two old '<' markers in the required pair and W15 left tail omits '<'. W13's two top '<' markers are precisely the displayed ones. Thus the lemma applies starting at n=17. The [structural replay](../sims/vesti-propagation-agent43.py) checks these identities, the bases p15=190 and p17=820, and further generated words.

For a sequence of nested words with total length L_n, left tail length V_n and cut p_n=|P_n|, define D_n=V_(n-4)-p_n. The construction gives the exact recurrences
```
V_n = 3 V_(n-2) + 2 V_(n-4) + 2 L_(n-6) + D_n + 6
L_n = 4 L_(n-2) + 2 V_(n-2) + 2 D_n + 5.
```
Indeed |F|=|x|+D_n, |G|=|S|+|v|+|x|+2, |V|=|F|+2|G|+2, |U|=|Y|-|H|-1, and |H|=|P|+|S|+|G|+2. Substitute.

Whenever v_(n-4) was itself generated by the recurrence, comparison of w_(n-6) and rev(v_(n-4)) gives
```
p_n=V_(n-6)+V_(n-8)+2 L_(n-10)+4+p_(n-4).
```
To see this, put q=n-4. The two words w_(q-2) and rev(v_q) have common prefix
v_(q-2) A_(q-2) v_(q-4) A_(q-4) w_(q-6) B_(q-4) rev(w_(q-6)) A_(q-4).
The remaining comparison is w_(q-6) B_(q-4) versus rev(v_(q-4)) A_(q-2); its exact LCP is p_q. This applies also when a compared word is exhausted, because the next marker is fresh to the other. Subtracting the recurrence for V_(n-4) yields
```
D_n = 2 V_(n-6) + 2 D_(n-4) + 2.
```
All coefficients in these three recurrences are nonnegative. They hold for the source sequences from n>=11 (with V,L recurrences from n>=7), and for the improved odd sequence from n>=19 (V,L already from n>=15).

For the source, the initial lengths through n=10 give L_(n+1)=2L_n+1 and V_(n+1)=2V_n+1 at odd n=3,5,7,9; also L2=2L1+1, D8=2D7=0 and D10=2D9=4. These identities propagate to all odd n by substitution in the three recurrences. Thus the conjectured max is exactly L_n at even n. At odd n>=7, L_n>=4L_(n-2)+5>2L_(n-1)+1=4L_(n-2)+3. So the conjectured max is again exactly L_n.

For the variant, distinguish primed lengths. The base differences are zero for V9,V11,V13 and L9,L11; L13'-L13=2. Direct cut comparisons give D15'=D15=202 and D17'=D17=878. The V,L recurrences give nonnegative differences at n=15,17, with differences in L equal to 8,32. The D recurrence and nonnegative coefficients prove inductively all differences remain nonnegative and
```
L_n' - L_n >= 4(L_(n-2)' - L_(n-2)) >= 2^(n-12)
```
at every odd n>=13. The lemma certifies richness and square-freeness inductively, and two fresh markers at each step ensure alphabet size n. For even n>=14, reflect the improved (n-1)-letter word around one fresh symbol; the same reflection proof certifies it and its length exceeds the conjectured source length by at least 2^(n-12). This proves the theorem.

Illustrative exact lengths:
|n|source conjectured|new lower bound|gap|
|---:|---:|---:|---:|
|13|11765|11767|2|
|14|23531|23535|4|
|15|50865|50873|8|
|16|101731|101747|16|
|17|219909|219941|32|
|19|950753|950881|128|

The unbounded gap and all-order construction are companions to the same original negative answer. No extra verified problem count; review and source/priority gate still apply.
