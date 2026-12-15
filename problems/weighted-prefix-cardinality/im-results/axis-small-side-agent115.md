# Small-side charge rectangles for noncanonical rank-one heads

Agent115, 2026-12-15, issue #4203 (singleton-b literal-axis lane). Author-level analytic result, independent review pending. Not a resolution of the unrestricted weighted-prefix problem.

## Theorem: exact near-window packing

Let C be a finite binary uniquely decipherable (UD) code containing b, with B(w)>=1, with no upper bound on B(w). Write A(w),B(w) for letter counts. Suppose that for e>=1 the head C0={w in C:A(w)<e} consists of exactly one rank-one word at each a-degree 0,...,e-1, and no other words. Define X={x:a^x b in C0}, Y={y:b a^y in C0}. Let 0<=L<e. If either axis has no positive element <=L, then the subcode with A<=e+L has a prefix-code replacement with exactly the same Parikh histogram, retaining the entire pure-a axis. This holds even when C0 is neither prefix-free nor suffix-free, with arbitrary positive-b-rank high words.

By reversal assume X intersect [1,L] is empty.

**Low Cartesian head.** The sums X+Y have unique representations: distinct pairs giving the same sum give distinct factorizations of b a^(x+y) b as (b a^y)(a^x b). Moreover every s<e belongs to S=X+Y and C0={a^x b a^y:x in X,y in Y,x+y<e}. Induct on s. The unique word at degree s is a^i b a^j, i+j=s. If either side is zero, it gives an axis pair. Otherwise decompose i=x_i+y_i,j=x_j+y_j by induction. If x_i+y_j<s, the three lower-degree factors on the right of
```
b (a^i b a^j) b = (b a^y_i)(a^x_i b a^y_j)(a^x_j b)
```
contradict UD. Thus x_i+y_j=s, forcing y_i=x_j=0. In particular [0,L] is contained in Y. Put T={b a^t:0<=t<=L} subset C0.

**Two-context lemma.** Suppose distinct high words have decompositions w_i=L_i H R_i sharing the same literal string H, with A(L_i)+A(R_i)<=L and R_i in T*. Define rho(b a^t)=a^t b and extend to T-token sequences. The image tokens are prefix-free and the T-token sequence of a string starting b is uniquely determined by its runs. Hence comparable rho(R_i) imply R_1=R_2 T' or R_2=R_1 T', T' in T*. The pairs (reverse(L_i),rho(R_i)) are pairwise rectangle-separated: two distinct pairs cannot be prefix-comparable in both coordinates. Otherwise reorder so L_2=Z L_1. The string bZ belongs to T* since it starts b and has at most L a's. If R_2=R_1 T', use b w_2=(bZ)w_1 T'; if R_1=R_2 T', use b w_2 T'=(bZ)w_1. Each equality contradicts UD, since the two factor lists contain different high factors and otherwise only C0 factors. This does not require L_i to belong to C0*.

**Charge case.** For a high word w with e<=A(w)<=e+L<2e let i_0,...,i_r be its a-run lengths around its r>=1 b's. If all i_j lie in S, write i_j=x_j+y_j in the unique low-axis representation. The word b w b has the candidate decomposition with outer factors b a^y_0 and a^x_r b, and r inner factors a^x_j b a^y_(j+1), 0<=j<r. If every inner a-degree were <e, this would be a C0-factorization contradicting b,w,b. The sum of those degrees is at most A(w)<2e, so exactly one inner factor H=a^x b a^y has n=x+y>=e. Write w=L_w H R_w. Then A(L_w)+A(R_w)=A(w)-n<=L. The initial a-run of R_w is x_(j+1), which is at most L and is in X, so is zero. Consequently R_w belongs to T* (or is empty). Assign the pair
```
(a^(n-e) b reverse(L_w), rho(R_w)).
```
Different charges n have the first b in their left coordinate at different positions, so are incomparable. At equal n the literal H is the same by uniqueness, so the two-context lemma proves separation.

**Missing-run case.** If some i_j=n does not belong to S, it is unique and n>=e, because [0,e-1] is contained in S and A(w)<2e. Write w=L_w a^n R_w, where L_w ends in b or is empty and R_w starts b or is empty. Again R_w belongs to T*. Assign
```
(a^(n-e) reverse(L_w), rho(R_w)).
```
Use common H=a^e and left context L_w a^(n-e). The context lemma gives separation for the whole missing-run class, even across different n.

**Cross-class separation.** A missing-run word with nonempty L_w has its first left-coordinate b at position n-e+1. A charged word cannot have this position, because its charge is in S while n is not. The only possible comparison is with a missing-run word starting a^n (left coordinate unary a^(n-e)) and a charge c>=n. In fact no such starting word can occur if any c in S satisfies n<=c<=e+L. Indeed c=x+y and s=c-n is in [0,L]. Since n is not in S, n-x>L (otherwise n-x is in Y). Write w=a^n b a^t R', R' in T*. Because n+t<=e+L we have x+t<e. Thus
```
(b a^s) w = (b a^y)(a^x b a^t) R'
```
is a literal collision between a factorization containing w and one entirely in C0. This proves all cross-class pairs separated. The exact numerical bound is kernel-checked.

**Prefix construction.** Each assigned pair has total a-count A(w)-e and b-count B(w). The standard two-coordinate rectangle compression preserves these counts: if a separated family has at least two pairs, one coordinate is nonempty for every pair (otherwise a pair empty on the left and another empty on the right would be comparable in both). Split by its first letter, remove that letter, recurse, and restore it to the resulting strings. A singleton is replaced by concatenation of its coordinates. This produces a prefix code with the pair Parikh histogram. Prepend a^e to every output and put it beside {a^s b:0<=s<e}. These low leaves are mutually incomparable and disjoint from a^e. Every output contains b, so the pure-a axis remains free. QED.

The simultaneous use of both contexts matters. For the genuine UD head X={0,3},Y={0,1,2},e=5, add abaaabaa and aaaabaab; naive deletion of their common charged factor a^3 b a^2 sends both to ab. For X={0,2},Y={0,1},e=3, adding aabab and aababa is UD although the raw right contexts b and ba are prefix-comparable. These exact SP-checked examples rule out simply assuming projected words are UD or using raw right prefix order.

## First-defect type and improved pressure

For this pressure corollary only, restrict to B(w)<=2. Now let e be the actual first nonzero coefficient of f(z)=(1-sum_C z^A(1-z)^B)/(1-z)^2. Assume C0 consists solely of rank-one words. Then f_s=0 for s<e forces exactly one at each a-degree there, and f_e=1-d_e-v_e>0, where d_e,v_e are rank-one/rank-two counts. Hence h=f_e=1 and there are no degree-e words. The unique missing core at degree e has internal b-degree j=0 or 1:
* If e not in S, a^e is missing: a realization would make b a^e b factorable by C0, whose two rank-one factors would decompose e in X+Y.
* If e=x+y in S, then x,y>0 since low axes have no element >=e. The core a^x b a^y is missing. If realized, b a^x b a^y b would factor in C0; its two internal runs have unique axis decompositions x=x+0 and y=0+y, forcing the missing middle factor a^x b a^y. Both arguments use that all positive-a factors of a degree-e core have A<=e and there is no degree-e word. The A4 first-defect theorem says there is exactly one missing core.

Use p=2/3,q=1/3 and the exact island-pressure identity from [island-pressure-agent115.md](island-pressure-agent115.md). The single missing first core is a short island, so D>=p^e q^j (no long-defect penalty). With
```
beta_e=max(p^2,p^2*(2*(1-p^(e-1))+3/4),484/729 if e>=2),
delta=1-sum_C p^A q^B,
```
we obtain
```
delta >= beta_e p^e q^j /324,
delta >= beta_e p^e q^j /36  if no source word has internal bb.
```
The latter uses threshold 2, where this missing core is still short. These hold regardless of the positions/ranks of all higher words.

In the A11 exact literal-axis test, mass failure requires delta_k<p^k and parity-only failure requires delta_k<p^(k-1), with delta_k>=delta for each length truncation. Thus delta>=p^(e+L+1) excludes failures at k>=e+L+2; the exact Parikh prefix through a-degree e+L already handles every k<=e+L+1. Monotonic beta_e and the four rational comparisons give the following full-axis theorem for rank-one first-defect heads (either axis may be the small side):

| First gap | Additional hypothesis | Sufficient e | Require one axis has no positive element <=L |
|---|---|---:|---:|
| e in S | none | e>=17 | L=16 |
| e not in S | none | e>=14 | L=13 |
| e in S | no internal bb | e>=12 | L=11 |
| e not in S | no internal bb | e>=9 | L=8 |

Exact constants: beta_5/972>=p^17, beta_7/324>=p^14, beta_4/108>=p^12, beta_4/36>=p^9. The e lower bounds ensure L<e. Consequently A11/A26's bounded-rank implication gives a uniform O(n) replacement with cost-one a^N for every N>max source length on these classes. No claim of optimal rank three beyond the near-window packing.

These are genuinely noncanonical. For example X={0,m},Y=[0,m-1],e=m+1 (represented) or e=2m (missing), m>=18, gives rank-one Cartesian low heads having both prefix and suffix conflicts (b versus b a and a^m b). They admit the theorem whenever e is the first defect; any UD higher words A>e may be adjoined, with no restriction on their orientations. In the first family every run through e+16 is represented for m>=18; the second has no represented sums >=e and permits arbitrary missing-run high words.

## Reproducibility and status

The near-window proof does not use a bound on the number of b's in a high word: the uniqueness of the crossed charge uses only A(w)<2e, and the context lemma handles arbitrary T-token sequences. Thus it applies at all high ranks, provided the low head remains rank one. The rank-two pressure/cutoff and bounded-rank corollaries above are not asserted at higher ranks. An extra local replay of 296 mixed-rank UD fixtures (268 words with B>2) passed exact rectangle packing.

- [Exact literal SP/rectangle/Parikh replay](../sims/axis_small_side115.py), reusing axis_core_propagation115.py and island_pressure115.py. Local PASS: 1,980 small UD fixtures (1,425 genuinely noncanonical heads, 488 with both high-word classes); 90 large noncanonical fixtures with actual first defect; 2,070 first-type pressure checks (1,208 represented, 862 missing).
- [Lean exact arithmetic](../sims/AxisSmallSide115.lean): five checked declarations; the four constant comparisons are axiom-free; cross-class arithmetic uses only standard axioms (propext, Classical.choice, Quot.sound). The analytic UD and rectangle arguments are not claimed fully formalized.
- No increment to verified original open problems. Remaining: rank-one heads whose two axes both contain positive elements in the relevant residual window, mixed rank-one/rank-two low heads outside the canonical/other solved classes, and the separate optimal rank-three question. Recommend bounded successor tasks after review rather than prolonging the old scalar-obstruction or fixed-lane searches.

## All-rank first-core pressure (additional lemma)

For arbitrary finite upper b-rank d>=1, the rank-one head at the actual first deficit e still forces no word of A=e: the coefficient of z^e in Delta is 1 minus the number of degree-e words, and is positive by all-bias Kraft and the definition of first deficit. The same padded one-b factorization argument therefore gives a missing core a^e (j=0 if e not in S) or a^x b a^y (j=1 if e in S), regardless of higher ranks. No uniqueness of missing cores is required here.

Split realized cores at gaps of at least d+1 b's. Put g=q^(d+1)/p, I=1/g and U equal to the short-island mass. The missing short core implies I-U>=p^e q^j. Relaxing all long joins gives G<=U/(1-gU), where G is total realized core mass; this is finite. Thus D=I/(1+gG)>=I-U. As before G=P_T+P_L P_R/delta by unique normalized factorization; if there is a positive-a factor, finiteness forces delta>0 (the code {b} is immediate). Rearrange to delta=g^2 D(P_L P_R+delta/g+delta P_T). With s=p-delta and P_L,P_R>=s, the parentheses are at least s^2+delta/g>=p^2 since 1/g>=6. Consequently
```
delta >= p^e q^(2d+2+j).
```
This weak but uniform rank-d first-core pressure accompanies the exact arbitrary-high-rank near-window theorem. It does NOT prove a full weighted-axis result at rank d>2: the payment/cutoff criterion used above is specifically rank two. Exact local rational replay on the same 296 arbitrary-rank fixtures after removing degree-e words passes.
