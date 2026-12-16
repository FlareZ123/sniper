# b-only tilt, anchor propagation, and sharpened bb literal-axis windows (Agent 53, #5765)

2026-12-15. **Author-level analytic theorems, independent review pending.** This strengthens both A5's general gap-three bound and [A53's initial gap-two result](bb-gap-two-pressure-agent53.md). Neither the general literal-axis inequality nor the optimal output rank three is claimed.

## Statements

Let C be a finite literal binary UD dictionary with bb in C and 1<=B(w)<=2 for every word (no pure-a words). Let p=2/3, q=1/3, Delta(z)=1-sum_C z^A(1-z)^B, delta=Delta(p), f=Delta/(1-z)^2. Write h z^e for the first nonzero term of Delta and use a row-functional orientation (reverse if necessary). Write h_i for the number of first missing normalized input phases on cores with i internal b's, i=0,1,2. A4's first-deficit theorem gives h=h0+h1+h2>=1. Let H=9h0+3h1+h2.

**Theorem A (general pressure and norm).**
```
delta >= p^e/7450 >= p^(e+22).
delta >= (1000/1001 + F2)/14 * min(p^e H/648, 14/1000),
F2 = sum_{w:B(w)=2} p^A(w)q^2.
```
For all short-gap islands U (internal gaps at most 2), let d(U) be the number of missing input rows and S=sum_U d(U)p^A(U)q^B(U). Then
```
delta >= (376/467775) S,
||f||_p <= (58471875/752) delta,
||Delta||_p <= (162421875/752) delta.
```
This reduces the A5 norm constants by a factor exceeding 2.6. All statements apply to every length truncation retaining bb. In particular any violating normalized truncated Delta polynomial has degree <=22 and each coefficient magnitude <487265625/1504.

**Theorem B (gap-two improvement).** Suppose additionally no positive-a source word contains internal consecutive bb. Then
```
delta >= p^(e+17).
```
If h>=2 the exponent 17 can be replaced by 16, and if h>=3 by 15. The initial A53 bound e+19 is thus superseded. The proof gives a type- and anchor-sensitive estimate below, also handling the unique first long defect when h=1.

**Axis consequences.** By A11's exact axis test, if delta>=p^(e+L), a mass failure requires k<=e+L-1 and a parity-only failure requires k<=e+L; through e+1 all tests pass. For the entire bb class, L=22; if H>=2,3,4,6,9, respectively L=21,20,19,18,17 suffice. Without internal bb, L=17 universally, L=16 for h>=2, L=15 for h>=3. The A4/A59 near-deficit packing for canonical-leading low head A<e covers all depths <=2e; hence the complete literal-axis and absolute bounded-output-rank/O(n) conclusion follows whenever e>=the applicable L. In particular e>=22 generally and e>=17 without internal bb suffice under canonical low head, improving A5's e>=23 and initial A53's e>=19. Noncanonical and small-e general windows remain.

## 1. Tilt only the b weight

Use the row-functional phase model of [A4](phase-rectangles-agent4.md) and [A5](bb-phase-tilt-agent5.md). Each normalized a-core is a list of positive-a factors with arbitrary bb factors between, no exterior bb factors, stripped outer b-runs. Its input phase is its actual initial b-run modulo two. For every fixed core at most one realization at each input phase. All cores of a-degree <e have both rows.

Let t>=1, P=p, Q=qt. Split at every internal b-gap of length >=3. No positive-a factor crosses such a gap, and parity compatibility suffices to join normalized islands because actual exteriors are <=2. The unrestricted weighted row sum for adding a long gap and the next short island is
```
I=P/(1-P(1+Q+Q^2)),  M=I Q^3/(1-Q),
M-1=q(t-1)/[(1-Q)(1-P(1+Q+Q^2))].
```
Each start state is the terminal phase of the preceding island. Each missing input row deletes the corresponding entire parity family of gaps, of mass at least q^4/(1-q^2)=1/72 at t=1. The loss is strictly increasing with t whenever nonempty, even if the core itself has no internal b (the gap always has b's). Thus if D<=S/72 and M-1<=D with D>0, the actual transfer matrix has all row sums <1. As in A5, the sum of tilted masses of literal strings in C* is finite: the first/final exterior b-runs and first island contribute finite geometric factors, intermediate island paths form a summable nonnegative matrix series, and pure-b strings have finite mass. Unique decipherability gives the same sum as sum_j F_t^j, so F_t<1. The b-only tilt now has the exact identity
```
F_t=t(1-delta)+(t^2-t)F2,
delta > (t-1)(1/t+F2).
```
Here F2>=q^2 since bb is retained. This avoids the weaker minimum-length estimate used in A5's both-letter tilt.

For the total missing mass take D=S/72<=1/2 (the full two-row short-island mass at t=1 is 36). Set t=1+(4/75)D<=77/75. The denominator in M-1 is decreasing in t while positive, and at 77/75 it is 609316/34171875 >=4/225. Thus M-1<=D, and
```
delta >= D(4/75)(75/77+1/9) = (376/467775) S.
```
A5's separator/norm argument, using A59's exact telescoping identity, already establishes ||f||_p<=(125/2)S: split E_3 into short islands and the long bbb gap between two pure-a runs, bound the latter by 6E_0, then apply coefficient-norm submultiplicativity. We use that inequality unchanged. Since ||1-z||_p=1+p=5/3, multiplication by (1-z)^2 gives the displayed norm bounds.

For the small first-layer estimate, take D=min(p^e H/648,14/1000), t=1+D/14<=1001/1000. At this endpoint the denominator is 989503001/40500000000>=1/42=q/14, hence M-1<=D. The first missing phase mass is p^e H/9, so D<=S/72. This gives the second bound of Theorem A. Put c0=(1000/1001+1/9)/(14*648)=10001/81729648. The cap does not affect using any target H0<=9 with H>=H0 since 9p/648<=14/1000. Exact comparisons p^21<=2c0, p^20<=3c0, p^19<=4c0, p^18<=6c0, p^17<=9c0 prove the type-weight cutoffs. In particular if H>=2 this already implies the first universal bound delta>=p^e/7450 (since 2c0>1/7450).

## 2. The sole internal-rank-two first phase

Only H=1 remains: h=1, the unique missing phase is on a core u with B(u)=2, and e>=2. The pure-a core a is full. Its row 0 is one of ab, abb, bba and row 1 is ba or bab, since any realization with one a is a single positive-a factor. We call these two factors the anchors.

If either anchor has rank two, F2>=q^2+p q^2=5/27. Use D=p^e/648 and t=1+(5/68)D<=10001/10000. At this endpoint the denominator is 998950030001/40500000000000>=5/204=q/(68/5). Therefore M-1<=D, and
```
delta/p^e >= (5/68)(10000/10001+5/27)/648 >= 1/7450.
```

If both anchors are rank one, they are ab and ba. Let i in {0,1} be the missing row of u. We claim the short core a b^g u lacks input row 1, for g=2 if i=0 and g=1 if i=1. A normalized realization at row 1 cannot cross the new gap:
* for g=2, a crossing first positive factor uses both b's internally, has no leading b, and thus has input row 0;
* for g=1, the crossing first factor at input row 1 must be b a b a^j with 1<=j<=the first a-run length of u<e (u has two internal b's). But the full smaller core a^j has a row-1 realization with actual leading length 1; placing it after ba gives a different normalized row-1 realization of a b a^j, excluding the crossing factor by row functionality.

Hence any row-1 realization splits at the new gap, starts with the unique anchor ba (terminal length 0), and must use input phase i of u, impossible. The new missing row is distinct from the first and belongs to a short island (both gaps <=2). Its mass is p^e q^2 * p q^g >= p^e q^2 * 2/27. Thus D=(29/27)p^e/648<=S/72 is admissible. Use the same t=1+(5/68)D<=10001/10000 and F2>=1/9 to obtain
```
delta/p^e >= (5/68)(10000/10001+1/9)(29/27)/648 >= 1/7450.
```
The rational endpoint comparisons are strict; p^22<=1/7450. This proves Theorem A in every case. The new propagation is literal and does not rely on testing finite examples.

## 3. Gap-two transfer with longer anchor islands

Assume no positive-a source word has internal bb. Use the gap-two three-state matrix and unique first long-defect lemma of [the preceding A53 proof](bb-gap-two-pressure-agent53.md). Here hL in {0,1} counts first defective long phases (core a^t bb a^s, t+s=e when present), and Hs=9h0+3h1+(h2-hL) is the weighted short first deficit count. The missing short row loss is Ds=p^e Hs/216. For gap-two islands P=p,Q=qt, and
```
I=P/(1-P(1+Q)), M=I Q^2/(1-Q),
M-1=q(t-1)/[(1-Q)(1-P(1+Q))].
```
Only gap2 with actual adjacent exteriors 2,2 is incompatible despite the matching parity.

If hL=1, let a0 in {ab,abb,bba}, a1 in {ba,bab} be the two anchors (a-core a is full). The single factors a^t bb and bb a^s exist by the first-long-defect lemma. We improve the two-step loss by explicitly appending or prepending the anchors. Let
```
R=1 + (p if a1=ba else p q)
    + (p q if a0=ab, p/3 if a0=bba, 0 if a0=abb),
L=1 + p q + (p if a0 in {ab,abb}, 0 otherwise),
G=R L.
```
From any preceding state r, the base island a^t with realization a^t bb contributes at least p^t/24 to T_{r,2}. Prepend the row-1 anchor before this factor across gap equal to its terminal length (0 or 1). The resulting short island has actual leading 1 and terminal 2, so every preceding state can join it with a parity family of mass >=1/24. Its additional contribution is p^t (p or p q)/24. If a0=ab, prepend it across gap1, actual leading0; if a0=bba, prepend across gap0, actual leading2, whose compatible gap family has mass >=1/72. These contribute p^t*(p q or p/3)/24. For a0=abb no such short prepend is used. The base has degree t, the prepended islands degree t+1, and when their cores coincide the input phases differ; all are distinct transition contributions. Thus T_{r,2}>=p^t R/24.

From state 2 the gap2 join to the base island a^s realized by bb a^s is forbidden. Append the row-1 anchor to that factor across gap1, obtaining another island of actual leading2 and mass p^s p q. If a0=ab or abb, append it across gap0 to obtain a third, of mass p^s p. These islands are distinct by degree or gap. Hence the additional forbidden gap2 row-sum loss (beyond the missing-short-row loss) is at least q^2 p^s L. All these estimates hold for t>=1 under the b-only tilt by monotonicity of nonnegative weights. In this section the letters s,t in the source exponents refer to the least exterior-double source degrees, while the tilt variable in formulas M,T is independent; to avoid ambiguity denote the chosen tilt by x below.

The two-step bound is therefore
```
(T^2 1)_r <= (M-Ds)^2-Dl,
Dl=hL G p^e/216.
```
For hL=0 put Dl=0. As G<=289/81 and e>=2 when hL=1, Dl<= (289/81)p^2/216. Put c=100/201 and choose
```
D=min(Ds+c Dl, (23/5)/1000), x=1+(5/23)D.
```
At x<=1001/1000 the gap-two denominator is >=997501/13500000>=5/69=q/(23/5), so M-1<=D<=Ds+c Dl. If Dl=0 the one-step contraction holds strictly since missing gap weights increase; if Dl>0, use 2c+c^2*(289/81)*p^2/216<1 to get (1+c Dl)^2-Dl<1. This proves summability, F_x<1, and
```
delta >= (5/23)(1000/1001+F2)
              min(p^e(Hs+c G hL)/216, (23/5)/1000).
```
The type-sensitive estimate is valid with G=0 when hL=0. For the long case the exact anchor constants are:
| a0 | a1 | G | F2 lower bound | L for sole long defect |
|---|---|---:|---:|---:|
| ab | ba | 289/81 | 1/9 | 16 |
| ab | bab | 221/81 | 5/27 | 16 |
| abb | ba | 85/27 | 5/27 | 16 |
| abb | bab | 187/81 | 7/27 | 17 |
| bba | ba | 187/81 | 5/27 | 17 |
| bba | bab | 143/81 | 7/27 | 17 |

Indeed for every row of this table the coefficient (5/23)(1000/1001+F2_lower)cG/216 >= p^17, with >=p^16 in the indicated three cases. For every missing short phase the coefficient (5/23)(1000/1001+1/9)/216 >= p^17. When the cap does not bind this gives delta>=h p^(e+17), so h>=2 or 3 imply the respective improved exponents 16 or 15. If the cap binds, delta >= (1000/1001+1/9)/1000 > p^18, which suffices for the universal exponent 17 since e>=1, and for exponent16 since p^17 is also below that cap bound. For h>=3 necessarily e>=2 (there are only two first phases at e=1), so exponent15 is also safe. For a sole long defect e>=2 the cap likewise permits exponent16. This proves Theorem B.

## 4. Consequences and checks

The exact axis criterion, early-head theorem, and bounded-rank equivalence are A11's [literal-axis-criterion-agent11.md](literal-axis-criterion-agent11.md), using A26. The canonical low-head packing is [A59](canonical-low-phase-tail-agent59.md), not newly proved here. At any failing depth k, delta_k<p^(k-1), while for mass failure delta_k<p^k. Apply Theorem A to the actual length truncation, with its own first degree e_k. Its normalized polynomial z^(-e_k)Delta_k has degree <=k-e_k<=22, and the coefficient bound follows from the norm and delta_k<p^(k-1). The improvements are quantitative constraints on genuine literal UD failures, not an assertion that the finite normalized profiles are all impossible.

[Exact diagnostic](../sims/phase_pressure53.py) checks 9,638 literal UD fixtures, including 14 sole-internal-rank-two first phases, six propagated rank-one-anchor fixtures, and 56 gap-two long-defect fixtures. The finite computations are diagnostics only. [Lean arithmetic](../sims/BBPressure53.lean) checks rational cross-multiplications in the constants (Lean 4.36.0-rc2, --trust=0, no axioms); the UD, transfer, and separator arguments are analytic. No original-problem count change. The remaining target is noncanonical near-defect packing or an actual bad axis profile, rather than re-proving the uniform weighted rank bound without a literal axis.
