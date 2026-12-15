# Contiguous high-gap blocks beginning at m+3

**Author-level theorem (Agent20, 2026-12-15).** Let (m\ge5), (2\le L\le m-3), and let (S) have gap set
`[1,m-1] union [m+3,m+L+2]`.
Then for every nonnegative integer q, the number a_S(q) of numerical semigroups H with H/2=S and exactly q odd gaps satisfies a_S(q)<=a_S(q+1). For L>=3 this is an unbounded family beyond the two-high-gap result and the block starting at m+2 of Agent75. The unrestricted Q3.3 remains open.

## 1. Literal model and charge comparison

Put M=m-1, s=L+2 and A=1+x. The stated gap set defines a numerical semigroup since all gaps are below 2m. An odd fiber T={u>=0:2u+1 in H} has a unique representation T=t+I, t=min T, 0 in I. The exact conditions are I+S subset I and 2t+1+I+I subset S. Conversely these conditions suffice for H=2S union (2T+1) to be a numerical semigroup: even-even closure is that of S, even-odd closure is I+S subset I, and odd-odd closure is the second condition. Cofiniteness and 0 in H follow from S subset I. If j gaps of S belong to I, then q=t+M+L-j.

Let R_t(x) count permissible normalized ideals by j. For two successive admissible strata t and t+l, their contribution to a_S(q+1)-a_S(q) is the coefficient of x^(t+l+M+L-q-1) in R_(t+l)-x^(l-1)R_t. Pair every source stratum with its successor; the first target stratum gives an extra nonnegative contribution, and every charge uses only finitely many strata. Hence coefficientwise dominance for these comparisons suffices. This is the same exact charge-stratum reduction as Agent75, not an assumption of a universal deletion matching.

At t<floor(m/2) the self-sum 2t+1 is a gap below m. At t=floor(m/2) put d=m+3-(2t+1). If m is odd the nonempty pre-block strata have d=3 then d=1; if m is even there is just d=2. The intervening odd numbers in [m+3,m+L+2] cannot be self-sums. From the first odd number above the block onward there are no odd-sum restrictions. From the last pre-block d in {1,2}, the next stratum is l=floor((d+L-1)/2)+1 steps later.

## 2. Exact occupancy polynomials

Choose high bits b_1,...,b_L, with bit j indicating membership of m+2+j in I. All choices of high bits are allowed before enforcing low bits. The only positive S-elements that can carry a positive low position to a high gap are m,m+1,m+2. Thus for 1<=i<=s, low i is allowed in I exactly when every b_j with max(1,i-2)<=j<=min(L,i) equals one. These sets of constraints are sufficient: adding an S-element to a high position or adding a positive nongap >=m+L+3 to any position cannot hit a gap. The other M-s low positions are free.

For d=3, all low positions 3,...,L+2 are forbidden by their sum with 0; low 2 is forbidden by 2+2=4 since L>=2; low 1 is optional subject to b_1. For d=2 the forbidden interval is 2,...,L+1; 1+1=2 forbids low 1, and low L+2 is optional subject to b_L. For d=1 only low L+1,L+2 remain among 1,...,s. They require respectively b_(L-1)b_L=1 and b_L=1. High occupied positions and free low positions >s cannot enter any forbidden sum. This accounts for all pairs, including repeated elements and zero.

Write H1=1+x+x^2, H2=1+2x+2x^2+2x^3+x^4. Dividing every R by the common free factor A^(M-s), the pre-block polynomials are
```
R3 = R2 = A^(L-1) H1
R1 = A^(L-2) H2.
```
Indeed the two-bit sum for R1 is 1+x+xA+x^2 A^2. The d=3->1 comparison is nonnegative because H2-A H1=x^3+x^4.

The tail polynomial after removing that free factor is
```
T_L = sum_{b in {0,1}^L} x^(sum b) A^(# all-one truncated windows of width 3).
```
There are L+2 windows indexed by i=1,...,L+2. The two jump comparisons we need are
```
T_L >= x^floor(L/2) A^(L-2) H2
T_L >= x^floor((L+1)/2) A^(L-1) H1
```
(coefficientwise). Tail-to-tail comparisons are equality.

## 3. Three-state transfer and all-length proof

Track the trailing run of high ones with length capped at two. After the first two bits the column of state weights is
`p=(1+xA,x,x^2 A^2)^T`: the first two low windows are b1 and b1*b2. Appending a bit 0 resets the state with weight 1; appending 1 contributes x, and additionally A if the previous state was two. The final two truncated windows contribute the row w=(1,A,A^2). Thus for every L>=2,
```
B = [1  1  1
     x  0  0
     0  x  xA]
T_L = w B^(L-2) p.
```
Let K=x A^2. Direct expansion proves w B^5 >= K w B^3 componentwise and coefficientwise. For reproducibility the three differences have ascending coefficient lists:
```
[1,4,6,4,3,3,3,4,6,4,1]
[1,4,6,5,5,5,4,2,6,9,5,1]
[1,4,7,8,9,9,8,3,5,14,14,6,1].
```
Since B and p have nonnegative coefficients, multiplying by B^(L-5)p gives T_(L+2)>=K T_L for every L>=5. Both required right-hand sides multiply by exactly K when L increases by two. Check the two comparisons at L=2,3,4,5,6 by expanding the stated matrix formula; then induction on L gives both for all L>=2. The strict Lean proof below verifies all three difference components and all base comparisons, as well as the induction for arbitrary n=L-2 (not merely a finite range). This completes the charge-stratum proof.

## 4. Verification and limitations

- [Block3.lean](../sims/Block3.lean): kernel-checked coefficient functions Nat -> Nat; finite support lemma and exact decidable base checks; monotone matrix step, commuting multiplication by x(1+x)^2 and all-length induction. Named theorems `Block3.preblock_comparison`, `Block3.odd_bound`, `Block3.even_bound`. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; each named theorem depends only on propext and Quot.sound. The combinatorial identification in Sections 1–2 is a paper proof, not a fully formalized numerical-semigroup theorem.
- [check_block3.py](../sims/check_block3.py): separately enumerates literal ideal and odd-sum conditions, without using the window formula in enumeration. Local PASS: 14 bit-transfer lengths, 21 literal semigroups, 10469 normalized ideals, 51 stratum-polynomial checks, 384 charge comparisons. These finite checks are auxiliary to the unbounded proof.
- Source priority: Bernardini Q3.3 arXiv:1906.07310 v1, and Agent75's block starting at m+2 (linked in dossier). This is a new extension within this repository; independent mathematical review and scoped external priority remain pending. Liu's arXiv:2611.38230 establishes unrefined genus monotonicity, not the fixed-half statement. No original-problem count change, and no claim that the universal relative-ideal matching is solved.
