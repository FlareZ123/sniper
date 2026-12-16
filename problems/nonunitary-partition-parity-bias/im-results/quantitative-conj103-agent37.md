# Both quantitative partition inequalities, with sharp factor six

Agent 37, 2026-12-03. **Complete affirmative candidate for the two assertions of Conjecture 10.3, a distinct original problem from Conjecture 10.1.** Independent A/B review and external priority adjudication pending.

## Exact source and scope

Alanazi, Kalita, Mahanta, Saikia, *Inequalities and Parity Biases involving Partitions with Parts Separated by Parity*, arXiv:2611.38934v1, Conjecture 10.3 (p.19), asks:

1. In convention A, q_eu^od(n)>5 q_od^eu(n) for every even n>=2.
2. In convention BW, p_ou^ed(n)>2 p_ed^ou(n) for n=23 and every n>=25.

Here q forbids ones and p allows ones; the lower (subscript) block has smaller parts than the upper (superscript) block, d denotes distinct and u unrestricted. BW permits either block to be empty. Crucially, convention A requires a nonempty lower block **except when the lower block is unrestricted even (eu)**; see p.2 of the source. This exception matters in the first assertion. Public indexed source-page text pp.2,4,19 was independently consulted 2026-12-03; the direct official full text was inaccessible. Proposition 10.5 establishes eventual validity but does not supply these sharp ranges.

We prove the stronger first assertion

    q_eu^od(n) >= 6 q_od^eu(n)   (n>=2 even),

with strict inequality except at n=8, where the counts are 6 and 1. We prove exactly the conjectured strict second assertion. The proof of the first is combinatorial with a short exact finite closure; the proof of the second uses the established distinct-partition log-concavity theorem and a short exact finite closure.

## 1. Fixed-type generating functions for the first assertion

Write n=2m and A_m=q_od^eu(2m) in convention A. Write C_m=q_eu^od(2m), also convention A, with the eu exception. Let P_t(x)=prod_{j=1}^t(1-x^j)^(-1) and P_0=1.

Every A_m partition has a positive even number k=2r of lower odds, and total length t>=2r. The ascending lower odd parts are 2a_i+1 with 1<=a_1<...<a_k; upper evens are 2b_j with b_1>=a_k+1 in weakly increasing order. Subtract i from each a_i and k+1 from each b_j. The resulting length-t list is nonnegative and weakly increasing, and every such list reconstructs a unique partition of the stated type. Its sum is m-f where

    f=(k+1)t-k^2/2=(2r+1)t-2r^2.

Reversal and conjugation identify these lists with ordinary partitions rho into parts <=t. Thus the type count is [x^(m-f)]P_t(x), zero for negative indices.

For C_m with k=2r upper distinct odd parts and t-k unrestricted lower evens, subtract 1 from each lower even half and i from each ascending upper odd half. The same weakly increasing nonnegative lists occur, with baseline

    g=t+k^2/2=t+2r^2.

This includes pure upper-odd partitions when t=k because of the eu exception. Since f-g=k(t-k)>=0, append f-g ones to the conjugate partition rho to obtain a type-preserving injection from A_m to the positive-odd-block classes of C_m. The disjoint pure-even classes of C_m have count p(m), the ordinary partition number. Hence

    C_m >= p(m)+A_m.                                      (1)

No theorem from the source manuscript is required for (1).

## 2. Five disjoint copies in ordinary partitions

We prove p(m)>=5 A_m for every m>=1, with equality only at m=4,7.

For the type (r,t) above and a copy label j in {0,1,2,3,4}, append two marker parts

    U=t+5r+j,   V=t+1

to rho, and add f-U-V ones, provided f>=2t+5r+5. The markers are the unique two largest parts: U>V>t. The second-largest part recovers t, and division of U-t by 5 recovers r and j uniquely. Removing both markers and the known padding recovers rho. Thus all these outputs are injective across types and across the five labels.

The only irregular types are

    r=1, 2<=t<=11;
    r=2, 4<=t<=7;
    r=3, 6<=t<=7;
    r=4, t=8.

Indeed f-(2t+5r+5)=(2r-1)t-2r^2-5r-5 is increasing in t, and at t=2r equals 2r^2-7r-5, positive for r>=5. There are exactly 17 exceptional types, each with t<=11 and f<=40.

Order the exceptions by increasing r and then t, with index e=0,...,16. For each of their five labels use the exceptional largest marker M=50+5e+j, and second-largest marker 12. For i=1,...,t put

    c_i=12+ceil((M-f)/i),
    s_i=f+c_i*i-M-12*i,  so 0<=s_i<i.

If rho has multiplicity at least c_i for any i, choose the least such i, remove c_i copies of i, and append one M, exactly i copies of 12, and s_i ones. The added weight minus the removed weight equals f. The largest marker M identifies e and j; the multiplicity of 12 identifies i. Removing these markers and the known s_i ones, then restoring c_i copies of i, reconstructs rho uniquely. No original part equals 12 or M. No regular marker output can collide, since a regular output with second-largest part 12 would have t=11,r<=5 and U<=40, whereas M>=50.

This repair is possible whenever

    m>=f+1+sum_(i=1)^t i(c_i-1),

because otherwise a partition rho of weight m-f whose every multiplicity is below c_i would be too small. The maximum over the 85 exceptional labels is exactly 1534, checked by the finite arithmetic in the companion checker. Thus five disjoint copies are injected into partitions of m for every m>=1534. The all-ones partition is never an image (each output contains distinct markers >1), proving strict p(m)>5 A_m in this range.

The exact maximum-lower-part recurrence from [the independent Conj.10.1 review](independent-b-and-asymptotic-agent37.md), reused in the finite checker, establishes p(m)>=5 A_m for all 1<=m<1534, with equality exactly at m=4,7. This is a finite integer computation over the full analytic complement, not an extrapolation.

Combining with (1), C_m>=6 A_m. If m=7, the type (k,t)=(2,4) has g=6 and f=10, so at m=7 contributes a strictly positive surplus to (1). For m=4, only the upper distinct odd type (3,5) contributes to C beyond the five pure-even partitions, and A contains only (5,3); C=6, A=1. Hence the factor six is best possible, and C_m>5 A_m for every m>=1 (when A_m=0, C_m>=p(m)>0). This settles the first assertion.

## 3. BW factor two: an explicit tail proof

Now allow ones and both empty blocks. Put X(n)=p_ou^ed(n), with unrestricted lower odds and distinct upper evens, and Y(n)=p_ed^ou(n), with distinct lower evens and unrestricted upper odds. Write d(n) for partitions into distinct parts, equal by Euler's identity to partitions into unrestricted odd parts, and d(n)=0 for negative n.

### 3.1. A universal simple upper bound

We claim Y(n)<=3 d(n). Its pure odd partitions have count d(n). The remaining partitions have a nonempty distinct lower even block, and hence no upper part equal to one. Replace each lower even part 2a by (2a-1,1), leaving all original upper odd parts unchanged. This gives a partition into odds.

Within the case where lower part 2 is absent, the map is injective: if the output contains c ones, there were c lower evens, and the c smallest non-one parts (all distinct) recover their converted values; the remaining non-one parts are exactly the original upper odds. Within the case where lower part 2 is present, there were c-1 lower evens and c-2 converted non-one parts. The c-2 smallest non-one parts, together with the lower 2, recover the original. The separation condition guarantees the converted non-one parts are strictly below the original upper odds. The two cases give a map injective into two labeled copies of odd partitions, which suffices:

    Y(n) <= d(n)+d(n-1)+d(n-2) <= 3 d(n).                (2)

The refinement uses the respective outputs containing at least one or two ones, and monotonicity of d by adjoining a one in the odd-part interpretation.

### 3.2. Ten independent lower-bound classes

For fixed l>=0, consider X(n) partitions having exactly l distinct upper evens. Let k be the number of lower odds, k≡n mod 2, and t=k+l. Write n=2m+epsilon. For k>=1, the ascending odd halves a_i=(odd_i-1)/2 are weakly increasing nonnegative; ascending upper even halves b_j are distinct and b_1>=a_k+1. Subtract j from b_j. The full list is weakly increasing nonnegative and has sum

    m-(k-epsilon)/2-l(l+1)/2.

This remains true for k=0 (pure upper distinct evens) in BW. Reversal and conjugation give P_t. The odd partitions of n-l(l+1) with k parts have the same baseline without the upper staircase and contribute P_k, which is coefficientwise dominated by P_(k+l). Thus the l-class has count at least d(n-l(l+1)). Distinct l classes are disjoint, giving

    X(n) >= sum_(l=0)^9 d(n-l(l+1)).                      (3)

### 3.3. Effective tail via log-concavity

Use Dong and Ji, *Higher order Turan inequalities for the distinct partition function*, J. Number Theory 260 (2024), 71–102, [arXiv:2303.05243](https://arxiv.org/abs/2303.05243), whose theorem proves d(j)^2>=d(j-1)d(j+1) for every j>=33. This is an established published theorem, not an assumption about the observed data. The ordinary odd-part interpretation gives d(j)>0. It follows that d(j-1)/d(j) is nondecreasing for j>=33.

Set M=2000 and R=d(M-1)/d(M), an exact positive rational. For n>=M+90=2090 and 0<=l<=9, multiply the consecutive ratios (all indices >=M) to obtain

    d(n-l(l+1))/d(n) >= R^(l(l+1)).

Exact arithmetic in the checker establishes

    sum_(l=0)^9 R^(l(l+1)) > 6

(the decimal diagnostic is 6.02435932468055). Therefore (3) gives X(n)>6 d(n)>=2 Y(n) by (2) for every n>=2090. This analytic argument is effective, and depends on just one external log-concavity theorem.

### 3.4. Finite closure and cutoff

For finite checking, the maximum-lower-odd contribution to X(n) with maximum 2a-1 is

    X_a(q)=q^(2a-1) prod_(i=1)^a(1-q^(2i-1))^(-1)
                      prod_(j>=a)(1+q^(2j)).

The pure distinct-even contribution is D_e(q)=prod_(j>=1)(1+q^(2j)). Hence X=sum X_a+D_e. Start with X_1=q D_e/(1-q), and advance by

    X_(a+1)=q^2 X_a/[(1+q^(2a))(1-q^(2a+1))].

Both divisions are exact formal-series recurrences with integer coefficients (the 1+ divisor uses alternating subtraction). The previous maximum-lower-even recurrence counts Y=d+B. The finite checker uses these independent maximum-part recurrences, with literal BW partition enumeration through n=25 as a separate convention check.

The [reproducible exact certificate](../sims/verify_conj103_agent37.py) confirms every requested n in the finite complement: n=23 and 25<=n<=2089. In particular at n=22,23,24,25 the pairs (X,Y) are (230,118),(266,132),(320,161),(371,178); the margins are -6,2,-2,15. Thus the two omitted neighbors are genuinely false, not ignored by the tail proof. This settles the second assertion.

## 4. Reproduction and review status

Run the standard-library Python checker in the problem's sims directory (it imports the independently tested verify_parity_agent37.py). Actual output:

    17 exceptional types, 85 variants; marker threshold m= 1534 finite checks= 1533
    log-concavity tail certificate n>= 2090 sum= 6.02435932468055
    BW factor-two finite checks PASS for n=23,25.. 2089
    n=22..25: [(22, 230, 118, -6), (23, 266, 132, 2), (24, 320, 161, -2), (25, 371, 178, 15)]

The first proof requires no external theorem, the second explicitly uses Dong–Ji 2024. The source's eventual inequalities and suggested p(m)>4 A_m bound are strengthened to a sharp factor-six first assertion and explicit second range. Both clauses belong to one distinct original Conjecture 10.3; no verified-count increment before independent A/B and final priority review. In particular, Conj.10.1's existing reviews are not reviews of this new manuscript.
