# Collision-free even-order frontier: cheap involution extraction and parity-loss word balls

**Agent 116, 2026-12-12. New author-level partial theorem, not unrestricted BGGH.** Dependencies: [A11 universal quotient saturation](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f; for Theorem B only, [A94 all-cardinality binary-rank-three reduction](binary-rank-three-agent94.md), exact 95b79abcaec07686e03438cf5f2fb2a3c94eaf18, and [A94 sign-invariance/signed-envelope bound](even-paired-midpoints-agent94.md), exact 9ab196784165b087546c8991c132f7aac20251e3 (which depend on corrected A87 and A113). Classical Kneser; Hamidoune--Plagne as BGGH Theorem 3.1 and restricted-sum theorem BGGH 3.2 in [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). The group-theoretic proofs below are analytic. Eight unbounded integer inequalities are kernel-checked by [EvenBoundary116.lean](../sims/EvenBoundary116.lean), exact 13662d095370c48f32c3abd0227823fc270e8b24 (Lean 4.36.0-rc2, strict hasSorry/warningAsError; only standard axioms propext, Classical.choice, Quot.sound). Independent review and scoped priority HOLD.

## Setting and results

In a subgroup/quotient-closed class let S be a hypothetical counterexample of minimum cardinality m, then minimum ambient order M. Write N=|Sigma(S)|, F(n)=1+floor((n+1)^2/4), T=G[2], R=|T|. Assume M even and no two distinct S-terms differ by a nonzero element of T (collision-free). By A11, S generates G, N<F(m), M>F(m-1), every proper nontrivial quotient support is full, and at most one missing point occurs in each T-coset. In particular N>=M/2. There are no involutions in S. For every proper nonzero subgroup P of order h and index q, a=|S intersect P| satisfies F(a)<h and q F(a)<F(m). Hence a^2<=4h and q(a+1)^2<(m+2)^2. In all cases 4M>m^2 and M<2F(m).

**Theorem A (no cheap involution extraction).** If m>=600, then for every C subset S with 7|C|<=2m, the projection G -> G/T is injective on Sigma(C). Equivalently, no signed sum of at most floor(2m/7) distinct terms of S with coefficients +/-1 can equal a nonzero involution. This does not require the binary-rank-three reduction. In particular the set of all subset sums of size at most floor(m/7) projects injectively. The assertion concerns distinct terms, not unrestricted word balls.

**Theorem B (AP exclusion and quantitative defect).** Assume m>=44, R<=8, and the A94 sign-invariance conclusion, so every singleton-antipodal sign choice is also collision-free. Put s=|S union (-S)|/2 (the number of antipodal orbits), u=2s-m (the number of singleton orbits), g=s-ceil(m/2)+1>=1, and actual defect b=M-N. Every Hamidoune--Plagne representation of E=S union (-S) union {0} has odd kernel and cannot have AP quotient. The remaining Vosper quotient implies
```
D(s,b)=4 b^2 + 4 b(s+8) + 5 s^2 - 20 s + 24
4(s+1)b(b-1) <= (s-g)D(s,b).
```
Consequently 4b<3s^2 and 4(g+1)b<=11s^2. In particular in the symmetric collision-free branch M<7m^2/16+m/2+1, an improvement on the unconditional half-density order upper bound. Large singleton count gives a separate O(m^2/(u+1)) actual-defect restriction. Neither bound alone resolves the near-full case.

## 1. Proof of A: all lifted periods, no enumeration

Suppose Sigma(C) contains a translate of {0,t} for some nonzero t in T and write d=|C|<=2m/7. Set X=S minus C. In G/<t> take the exact period of Sigma(pi X), and lift it to P of order h divisible by 2, index q. If P=G, the extracted pair of points fills G after adding X, impossible. Otherwise in G/P the projected residual support has trivial period and size z<q. Adding Sigma(C) gives at least z full P-cosets in Sigma(S).

Write a=|S intersect P| and c=|X minus P|>=m-a-d. Each P-coset contains at most h/2 original terms: it decomposes into cosets of P intersect T and S contains at most one point of each T-coset. Thus the nonzero projection multiplicities are at most L=h/2. Assign copies to L balanced layers of distinct nonzero projected values (e.g. cycle through the layer labels, assigning all copies of each value consecutively). Each layer has aperiodic support because any period would persist to the total residual sum. Minimality and Kneser give

z >= 1 + sum_i (F(c_i)-1) >= 1+c^2/(4L)+c/2,

and independently z>=c+1. Here sum c_i=c and F(k)-1>=k^2/4+k/2. Each remaining P-coset has at least h/2 points of Sigma(S), since every <t>-coset meets Sigma(S) by saturation. Hence

4N >= 2M+2hz >= 2M+c^2+hc+2h.                 (1)

If h>=m, then 2q<=m+4 using M<2F(m). The origin bound q(a+1)^2<(m+2)^2, length c>=m-a-d and 7d<=2m force q<c+1, as follows. If c+1<=q=2 then 7(a+1)>=5m, impossible since 50m^2>=49(m+2)^2 for m>=600. If q>=3 and 8q<=m, then c+1<=q implies 12(a+1)>=7(m+2), impossible because 3*49>144. If 8q>m then q>=64; c+1<=q and 2q<=m+4 imply 8(a+1)>=m+2, again impossible. Thus z>=c+1>q is a contradiction.

If h<=m, a^2<=4h implies 14a<=3m for m>=600, so 2c>=m. The square (7c-5m)^2>=0 and 7c+7a>=5m imply 49c^2>=25m^2-70ma. Also 2hc>=hm and (7a-40)^2>=0 with a^2<=4h imply 49h-140a+400>=0. Combining,

98(c^2+hc) >= 50m^2-400m > 49(m^2+4m+10),

where the strict step is m^2-596m-490>0 for m>=600. By (1) and 4M>m^2, 4N>m^2+2m+5>=4F(m), a contradiction. Both branches are strict Lean lemmas large_lift and small_lift. This proves A.

For the stated small-sum injection, any two sums using at most floor(m/7) terms apiece have union of size at most floor(2m/7). For the signed-sum equivalence, subtract the two disjoint supports of positive and negative coefficients, or cancel their common terms. In particular all these assertions hold for every admissible sign-equivalent S if the sign-invariance dependency is available.

## 2. Odd representation kernel and AP exclusion

For B, E has size 2s+1>=m+1 and generates G. For m>=44 its size is <=2m+1<M/2 by M>F(m-1). The HP theorem gives H of order h with E_Q=pi_H E either AP or Vosper, and |E+H|<min(M,|E|+h). Put k=|E_Q|, c=kh-|E|<h and q=M/h. E_Q is proper, symmetric, contains zero and generates G/H; k>=3 (k=1 cannot generate a nontrivial quotient, k=2 would be {0,x} with x of order 2, hence full). In particular (k-1)h<2s+1 gives h<=s.

Any two elements of E in the same T-coset but from different antipodal orbits could be simultaneously placed in S by independent singleton sign changes, violating collision-freeness. E meets the origin T-coset only at 0. A lone antipodal orbit can contribute two elements to a T-coset only when 2x is a nonzero involution, i.e. x has order four; for each such double the solutions are a single T-coset. Thus E has at most one point in every T-coset except at most R-1<=7 double bins.

If h is even, each occupied H-coset has at most h/2 elements plus its share of at most seven extra points. Thus |E|<=kh/2+7. The deficit c<h then implies (k-2)h<14, so h<14 and kh<42, impossible since |E|>=45. Therefore h is odd, including h=1. Every involution in G/H lifts to a unique involution in G (solve 2y=2x in odd H). If E_Q contained a nonzero involution t_bar, both H and t+H would be occupied. Their union has h T-cosets, with no possible order-four exceptional bin since every element there doubles into odd H. Hence their combined occupancy <=h, making deficit >=h, impossible. E_Q therefore contains no nonzero involution and k is odd.

If E_Q is AP, its common step generates the cyclic quotient, and it is an interval [-l,l] in step coordinates, l=(k-1)/2>=1: symmetry of a proper odd-length cyclic interval forces its central term to be an involution or zero, hence zero here. If h=1, sign-flip singleton orbits to positive coordinates; choose one positive representative of every full pair, with the other term negative. All weights i=1..s occur positively and total multiplicity at most two per weight. The support is an integer interval modulo q, of length one plus the weighted sum of absolute values; this is >=F(m) by the optimal capacity-two bound below (or is full). Thus h=1 is impossible in AP.

Now h>=3 odd. Let a be actual origin occupancy of S, a0 the number of antipodal orbits in H (so a>=a0). In positive quotient bins i=1..l write n_i=|E intersect pi^-1(i)|=h-d_i; outside-origin deficit is 2 sum d_i. Since the origin contains 2a0+1 elements of E, c<h gives sum d_i<=a0. Thus n_i>=h-a0>h/2 and n_i>=2. Orient singleton terms positively, and choose positive members of full pairs outside H; this gives exactly n_i positive terms in each bin, with b_i<=n_i negative terms opposite them. Let L_W=sum i*n_i, L_V=sum i*b_i and L=L_W+L_V.

For every integer j in [1,L_W-1], j=sum i*k_i with 0<=k_i<=n_i and at least one interior 1<=k_i<n_i. Proof: l=1 is clear. For l=2 and n_1=2 use interior first for odd j, and interior second for even j (at its upper endpoint use k_1=2,k_2=n_2-1); if n_1>=3 the first-bin interior interval overlaps/touches every shift by 2. For l>=3 the earlier interior interval has length L_previous-1>=l, so shifts by l cover the entire new interior. This proves the claim by induction. For the interior bin, restricted sums of size k_i have at least n_i elements by BGGH 3.2 in the odd subgroup H. The origin support has at least F(a)>=a+1>=a0+1 elements. Their sizes sum to >h, so addition fills the entire H-coset; choose arbitrary sums in other bins. Thus every interior quotient position in [1,L_W-1] has a full fibre. Adding the negative terms one at a time shifts the full-fibre interval by at most l, so it remains contiguous (L_W-1>=l) and finally covers [-L_V+1,L_W-1]. If L>q these full fibres already fill G. Otherwise interior fibres are distinct and at least one of the endpoints gives another fibre of size F(a). Hence N>=h(L-1)+F(a).

The combined absolute-value multiplicities p_i=n_i+b_i<=2h sum to m-a. Moving units to smaller weights shows the weighted minimum for m-a=2ht+r (0<=r<2h) is h*t*(t+1)+r*(t+1). The difference after multiplying by 4h from (m-a)^2+2h(m-a) is r(2h-r)>=0. Thus 4hL >= (m-a)^2+2h(m-a). The same formula with h=1,a=0 proves the preceding trivial-kernel case, with integer L+1>=F(m).

As F(a)<h, we have a<=h-2 and (a+1)^2<4h. Since h<=s<=m and m>=44, (h-a-1)(m-a)>=2h+1: for h<=15 the first factor is >=1 and m-a>=31; for h>=16 we have 2(a+1)<=h from the squared bound, so both factors are >=h/2. Therefore

4N >= 4hL-4h+4F(a)
    >= (m-a)^2+2h(m-a)-4h+(a+1)^2+3
    >= m^2+2m+5 >= 4F(m).

The second-to-last step is exactly the Lean ap_payment lemma; weight_capacity proves the preceding weighted minimum calculation. Contradiction. Thus every HP representation has Vosper quotient, not AP.

## 3. General parity-loss Vosper boundary inequality

This section does not require minimality or collision-freeness. Suppose W is an antisymmetric generating set of s nonzero elements, E={0} union W union (-W), G[2] of size <=8, E has an HP Vosper representation H of order h with proper quotient A=E_Q and c=h|A|-|E|<h. Then h<=s as in Section 2; let k=|A|>=3. For any B subset G of size b<=M/2 and s>=4, set alpha=max_{w in W} lambda_B(w), where lambda_B(x)=|(B+x) minus B|. We prove

4(s+1)b(b-1) <= alpha D(s,b).                  (2)

The case b<=1 is immediate (D>=0); assume b>=2. First 2E is H-periodic, and so is jE for all j>=2. Indeed two distinct occupied H-cosets have sizes summing to >h because total deficit <h, hence their sum fills its target coset. The same holds for two copies of a dense (>h/2) coset. A nondense coset must be self-opposite (otherwise its opposite has equally large deficit), and its double target H is filled by any dense coset and its opposite. At least one dense coset exists because k>=3. This also handles self-opposite nonorigin cosets.

Set a_step=2s+2. The Vosper property gives |jA|>=min(q-1,|(j-1)A|+k) for j>=2. Upon reaching q-1, the next sum with A is full by pigeonhole. If c>=1 then hk>=a_step, giving |jE|>=min(M-h,j*a_step) for j>=2. If c=0 then hk=2s+1, so k and h are odd. Every symmetric subset of G/H has cardinality parity equal to its number of involutions including zero. The nested symmetric sets jA therefore have at most seven growth steps in which the increase is odd: each such step uses at least one newly acquired nonzero involution. Indeed |(G/H)[2]|=|(G/H)/2(G/H)|<=|G/2G|=R. Before terminal saturation, increases are >=k, and if even are >=k+1. Thus |jA|>=j(k+1)-1-min(j-1,7) until size q-1 is reached. Multiplying by h gives
h[j(k+1)-1-min(j-1,7)] >= j*a_step-1-7,
because (h-1)(j-1)-h*min(j-1,7)>=-7. The same bound with cap M-h holds at and after saturation. At j=1, |E|=a_step-1, so for all j>=1 in either branch

|jE| >= min(M-h,j*a_step-1-7).                 (3)

If size M-h is reached, jE is full at the next layer: for j>=2 this follows from quotient saturation, while for j=1 equality would give E dense enough that 2E=G by pigeonhole (q>=4). All these arguments allow h=1.

Let t=2b-2<=M-2. Select t distinct nonzero elements of G in increasing minimum word length in E. From (3), the i-th can be chosen with word length <=ceil((i+9)/a_step) for i<=M-h-1, and with one extra step for the remaining at most h-1 elements. This uses nested balls; when a bound reaches M-h, the next ball is full. For i=1..t the nominal lengths are the ideal superfaithful layer sequence (first 2s terms cost 1, each next a_step terms costs one more) after deleting seven first-layer slots. Write t+7=r*a_step+v, -1<=v<=2s. The nominal total weight is
```
W_0 = r(r+1)*a_step/2 - 2 + (r+1)(v+2) - 7.
4(s+1)W_0 = (t+7)(t+7+2s+6)+v(2s-v-2)-28(s+1).
```
The identity holds even if r=0; deleting seven slots is valid as 2s>=8. Adding at most h-1 terminal units and using v(2s-v-2)<=(s-1)^2 and h<=s gives total weight <=D(s,b)/(4(s+1)), by weight_bound in Lean.

By subadditivity and symmetry, each chosen element of word length j has lambda_B at most j*alpha. Summing lambda_B over the t elements is at least tb-b(b-1)=b(b-1), since every ordered distinct pair of elements of B contributes to exactly one nonzero difference. This proves (2). In particular the Lean inequalities weak_boundary (s>=26, 2b>=s^2-3s+6) and strong_boundary (s>=18, 4b>=3s^2) yield respectively alpha>=s-1 and alpha>=s by positivity of D. The bounded-rank parity argument is not an assertion that all even-order Vosper balls are superfaithful; the seven slots and h-1 terminal units explicitly pay the loss.

## 4. Apply to the actual complement and asymmetry

Select a representative W of each antipodal orbit, so E is the full signed envelope. For every x in S, lambda_{Sigma(S)}(x)<=N-|Sigma(S minus {x})|<=F(m)-1-F(m-1)=ceil(m/2)-1. Boundary is invariant under negation of the shift and under taking complement. Thus on B=G minus Sigma(S), b<=M/2, alpha<=s-g. Equation (2) and D=4b^2+4b(s+8)+5(s-2)^2+4>0 give B's claimed quadratic inequality. If 4b>=3s^2, strong_boundary contradicts alpha<=s-1. If b>=s, defect_gap proves 4(g+1)b<=11s^2; if b<s, use g<=s and 4(s+1)(s-1)<=11s^2 directly. This proves Theorem B.

The most promising use of A is to turn a short signed relation in the odd or binary-reduced quotient into a genuine nonzero involution extraction. Unrestricted word expressions may repeat a term and are NOT such a certificate. In the collision branch the multiplicity assumption of A fails, so a separate analysis is necessary. Neither theorem implies any new original-solution count; both are unbounded reductions of the remaining even-order problem.
