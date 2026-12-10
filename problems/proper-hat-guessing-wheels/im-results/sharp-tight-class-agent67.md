# Tight paired words and phase-class bridges

Agent 67, 2026-12-10, #4324. Analytic companion results with kernel-checked periodicity and residue-count lemmas. No new original-paper solution count or independent review is claimed.

## 1. Exact tight paired-word criterion for even blocked widths

Use the [omission-gap equivalence](sharp-gap-word-agent67.md): m=2s, even m<w<2m, s<d<D<m, wd=m^2, (2m-1-d)D<=m^2. Set h=m-d, H=m-D, a=h-(w-m)/2, b=h-H-1, J=(2m-w)/2, and assume a>0, b>=0. Let
```
g = gcd(a,h), M = m*g/h.
```
The exact paired-forward word criterion is equivalent to positive h-periodic integral gaps of sum m, all a-window sums >=J, all b-window sums <=H, and the distinguished constraints of the cited equivalence.

**Tightness forces period g.** Indeed a*m=h*J. Summing all a-window inequalities gives equality; each individual window is therefore exactly J. Subtract adjacent windows to get G_(i+a)=G_i. The periods a,h imply their gcd is a period (Euclidean algorithm); hence the gap problem reduces to a g-periodic sequence of total M, an integer. Conversely any such sequence automatically has all a-window sums J, since g divides a. Also M>=2g because d>s.

**Theorem (even d, exact):** the paired word exists iff
* b=0; or
* 1<=b<g and b*M<=(g-1)*H; or
* b>=g and (b+1)*M<=g*H.

When d is even, choose distinguished omission (own=0) without loss: own=1 would impose a superset of the marked constraints and an extra lower bound on gap 0. For b=0 there are no marks. For b>=g the marked starts -b,...,-1 cover every residue modulo g; every (b+1)-window must have sum <=H. Its average is (b+1)M/g, and a balanced period of total M attains ceiling of this average as an upper bound.

For 1<=b<g, merge the gaps at indices -1 and 0, which are the two gaps adjacent to the distinguished omission, into one gap of the (g-1)-cycle. The marked (b+1)-windows in the original sequence are exactly the b-windows containing the merged gap after compression. The b-windows not containing it were original ordinary b-windows. Thus all compressed b-windows have sum <=H, and averaging gives b*M<=(g-1)*H. Conversely take any positive balanced (g-1)-cycle of total M. Its b-window sums are at most ceil(b*M/(g-1))<=H. Since M>=2g, rotate a gap of size >=2 to the marked position and split it into two positive adjacent gaps. The original marked constraints follow from the merged b-windows. An original ordinary b-window avoiding both split gaps is unchanged; one containing just one is bounded by the corresponding merged b-window; one containing both is bounded by a merged b-window extending its compressed (b-1)-window. This also applies at b=g-1, when the marked spans are full periods. All conditions hold. Repeat the period g to length h and reconstruct the paired word. This is a complete classification in the restricted word model, not an obstruction to arbitrary games.

**Odd d:** own=1 is required. If b+1>=g, the marked starts cover all residues, so the exact condition is (b+1)*M<=g*H. Sufficiency uses a balanced period with gap 0>=2. If b=0 and g>=2, the exact condition is H>=2: fix gap 0=2, balance the remaining g-1 positive gaps. For 1<=b<g-1, without loss put gap 0=2: move any excess of gap 0 to its immediate following neighbor. Marked spans include gap 0; transferring excess either preserves or decreases their sums. Any ordinary b-window containing that neighbor but not gap 0 starts at the neighbor, and extends to a marked (b+1)-window by adjoining gap 0, so its original sum was <=H-G_0 and the transferred excess is safe. Other ordinary windows cannot increase. After deleting gap 0, the remaining g-1 cycle has total M-2. Its b-windows whose starts lie at -b,...,0 must have sum <=H-2; all others <=H. Conversely these compressed inequalities imply the original marked and ordinary inequalities by insertion, using positivity for any shorter compressed window. In particular b=g-2 marks all compressed starts, giving the exact condition b*(M-2)<=(g-1)*(H-2). For 1<=b<g-2 the same condition is sufficient by a balanced compressed period, but necessity is not asserted.

**Corollary:** write delta=m^2-(2m-1-d)D. If delta<D and b>=g-1, the paired word is impossible for either parity. For even d at equality b=g-1 the merged criterion is M<=H, the same as (b+1)*M<=g*H. In either parity the required inequality would imply (b+1)*m<=h*H, or delta>=D. This does not exclude other bridges, e.g. (s,w,d,D)=(15,36,25,26) has no paired word but a valid double-block bridge.

[tight_word67.py](../sims/tight_word67.py) evaluates these exact/sufficient predicates and checks every resulting literal cyclic word. The targeted factor test produced 261 positive words. For 50 small cases the literal composition enumeration matched every applicable exact criterion, with no counterexample to the remaining sufficient criterion. This uses period g rather than h.

## 2. Source phase-class lemma

A source interval order on n positions, with support width L, has C=gcd(L,n) residue classes modulo C. Each class occurs M_0=n/C times in the whole cycle and exactly L/C times in every length-L interval. Suppose U is a multiple of M_0, U divides n, and a desired phase interval length h_0 is divisible by U. Group U/M_0 consecutive residue classes into each type. Give source position i the phase shift
```
sigma_i = U*floor((i mod C)/(U/M_0)).
```
Every shift 0,U,...,n-U occurs exactly U times. For any column phase z, the indicator (sigma_i+z mod n)<h_0 selects exactly h_0/U types, hence h_0 positions overall and exactly L*h_0/n positions in every L-source window. The count of types follows by dividing the phase inequality by U: the selected type indices constitute a length-h_0/U interval modulo n/U. If the column phases are a permutation of all residues, every source row is also selected h_0 times.

This replaces the forced shift d*i of the previous mechanical construction by arbitrarily grouped source residue classes. The multiplicity of one target translation can drop from gcd(d,n) to U. The first cap is guaranteed by exact class counts, not a heuristic phase approximation.

## 3. Forward bridges using the class lemma

All claims use the previous outer interval templates and [cluster lemma](sharp-cluster-rounding-agent67.md), including the exact rounding/diagonal placement from [double-cover bridge](sharp-circulant-double-agent67.md). Keep m=2s, q=2m, t=q-1-d and delta=m^2-tD. Assume wd=m^2 and 0<=delta<D. The notation below uses L for the target window length only after computing the source classes.

**Paired even-source bridge.** Assume even m<w<2m and s<d<D<m. Put M_0=m/gcd(w/2,m), h=m-d. Tightness implies M_0 divides d and h. For D even set L=D/2; for D odd set L=D. Set G=gcd(L,m) and U=lcm(M_0,G). Require U|h and delta-G+2>=U. In the odd D case with d odd, additionally require a non-omitted offset in every residue modulo U among 0,-1,...,1-(delta-G+2), in the unshifted cluster phase order (see below). For d even all offsets in that range are allowed.

Let the m source pairs have shifts sigma_i as in Section 2 for source window w/2. For each column phase z let the pair be omitted iff (sigma_i+z mod m)<h; otherwise B selects one of its members. By the class lemma every B column has d entries and every F_w row meets it in exactly s. The previous cluster construction on n=m target phases, with height h for odd D and height 2h for even D, has unshifted permutation
```
G = gcd(L,n); N = n/G; l = L/G; R = ((height/G)*l) mod N
phi(j)=G*((l^(-1)*(floor(j/G)-(j mod G)*R)) mod N)+(j mod G).
```
Here height and shifts are divisible by G; the target mean has integer part H=m-D divisible by G and a strictly positive fractional part <1. Consequently G*R<N, as required by the cluster lemma. Translation for shift sigma is tau=-l*sigma mod n. It permutes the multiples of U because G|U|n and gcd(l,n/G)=1. Exactly U source pairs have each translation.

For D even use two column phases phi(j),phi(j)-h in each target block j. At most one column omits a pair (2h<m), and its high-window arc is the one for height 2h. Place the two own labels for a pair at blocks tau-k and tau-k+L for k=0,...,U-1, assigning distinct k to pairs of this translation. Each placement type permutes the blocks, so every block has two labels. The inequality delta-G+2>=U guarantees the two own blocks hit all high windows, exactly as in the prior double-cover proof with U replacing gcd(d,m). Floor/ceiling split within blocks and cyclic alternating rounding prove the second cap and all degrees.

For odd D duplicate the phase permutation at antipodal positions in the q-cycle. In each translation choose U offsets k from the displayed interval representing all residues modulo U, and put the own labels at tau+k and tau+k+m. These positions form a permutation. The offsets lie in the common intersection of all high D-windows in each period; therefore the pair aggregate after diagonal subtraction is <=m on every D-window. If d is even, the two own labels may be omitted or non-omitted; if both omitted their forced singleton orientations have odd separation in the alternating sequence (d+1), as in the old rounding proof. If d is odd require the offsets to be non-omitted (phi(k)>=h), which removes both forced singleton orientations. Alternating rounding then works in all cases. This proves the claimed paired bridge.

**Full-colour forward bridge.** Use source classes on n=q positions with width w; M_0=q/gcd(w,q), h_0=q-d, G=gcd(D,q), U=lcm(M_0,G). Require G|s, U|h_0, delta-G+2>=U and an offset k with phi(k)<h_0 in every residue modulo U in the same interval. Tightness implies M_0|d. The source class lemma gives a zero/one blocked incidence pattern selecting exactly d source positions in each column and intersecting each F_w row in exactly s. Apply the full-colour cluster at height h_0, width D; mean integer part s is divisible by G. The same translation and offset matching puts each own label into a non-blocked position and into every high D-window. Remove the diagonal from the complement of B: A has both row and column degree t, zero diagonal, and every D-window has <=s labels. No rounding is necessary. Transpose-complement and relabel to use the same bridge backwards if the second edge, rather than first, is tight: apply the forward criterion to (D,t,w).

## 4. Paired reverse bridge for tight second edge

Suppose m<t<w<2m, even 0<D<m, tD=m^2, d=q-1-t, x=w-m, k=t-m, h_0=m-k, delta_1=m^2-wd with 0<=delta_1<x. In addition require gcd(x,m)=1, and set U=m/gcd(D/2,m). Tightness implies U|t, hence U|k and U|h_0. Require delta_1+1>=U and, in the unshifted cluster permutation of width x and height h_0 on n=m, at least one offset phi(j)<h_0 in every residue modulo U among 0,-1,...,-delta_1.

Reverse orientation, with F_D as source and F_w as target blocked template. For each B column select one label from every source pair, plus the other exactly where (sigma_i+z mod m)>=h_0. Source width D/2 sees exactly D*k/(2m) doubled pairs, so its cap is D/2+D*k/(2m)=s. There are exactly k doubled pairs per column. Before diagonal subtraction the pair aggregate in A'=J-I-B is the non-doubled indicator of height h_0. Use the x-window cluster on one m-period, repeated twice. Its mean is
```
h_0*x/m = k+1 + (x-delta_1)/m,
```
so high windows have k+2. The same translation matching with U pairs per shift places the own labels at antipodal non-doubled positions, hitting every high x-window. Removing the own labels leaves d aggregate entries in each m-period, and <=k+1 entries in each residual x-window. Thus any w=m+x window has pair total at most d+k+1=m. Split all remaining singleton entries alternately between source rows; the total 2d is even, each row has degree d, every w-window meets a row in <=s labels. The diagonal is zero, all column degrees are exact, and transpose-complement relabels this as the original two-edge bridge.

## 5. Evidence and limits

[tight_class67.py](../sims/tight_class67.py) implements the phase-class predicates and actual incidence matrices. The targeted rational-factor scan found 227 new local forward triples not covered by the old analytic predicates (including grouped deficits). A separate tight-second factor scan found 383 positive paired-reverse triples not accepted by the older mechanical/reverse/special/deficit predicates; these are not asserted to be disjoint from every newer predicate. Exact literal matrix replays pass, including the following previously uncovered local arcs:
| s | w | d | D | type, multiplicity U |
| ---: | ---: | ---: | ---: | --- |
| 54 | 144 | 81 | 87 | paired odd target, 3 |
| 140 | 350 | 224 | 234 | paired even target, 8 |
| 70 | 175 | 112 | 117 | full, 8 |
| 130 | 373 | 181 | 200 | paired reverse, 13 |
| 154 | 425 | 223 | 242 | paired reverse, 28 |
| 340 | 827 | 559 | 578 | paired reverse, 40 |

A larger literal replay at s=912 hit the local time limit and is not claimed. A targeted sample found new local arcs on actual greedy sequences at s=111830,116100,286900, but all those budgets already had an alternate positive schedule. No new overall saturation length or contiguous extension is asserted at this checkpoint. The new arcs are integrated into the certificate DAG, not treated as an exhaustive characterization of arbitrary strategies.

[TightClass67.lean](../sims/TightClass67.lean), exact blob 9451576b6131fe5f739d3ff2f51d10e4edc937e1, passes Lean 4.36.0-rc2 with seven named axiom reports, using only propext, Classical.choice and Quot.sound (or subsets). It checks repeated-period window counts, the gcd-period theorem, double-counting, tightness forcing the gcd period, mean upper bounds, exact modular phase counts, and repeated marked-window mean inequalities. The gap merge and full incidence construction remain analytic, and depend on the previously cited bridge lemmas. [Targeted replay](../sims/check_tight_class67.py) checks all literal matrices and representative positive and negative restricted-word cases. Independent review, external priority, and all-budget completeness remain open.
