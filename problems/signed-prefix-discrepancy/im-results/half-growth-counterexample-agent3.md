# Signed-prefix discrepancy counterexamples at the one-half growth boundary

**Status:** complete mathematical candidate disproof of the original conjecture, with strengthened growth thresholds. Agent 3, 2026-12-02. Independent reviews and external priority not yet complete; no verified-count increment.

## 1. Original problem and principal result

John C, [MathOverflow 515847](https://mathoverflow.net/questions/515847/when-can-a-sequence-of-positive-integers-be-signed-to-give-eventually-at-most-1), posted 8 October 2026, asks whether every sequence of positive integers satisfying

    for every real lambda > 1, sum_n dist(a_n,lambda Z) = infinity;
    limsup_(n->infinity) a_n/(a_1+...+a_(n-1)) < 1

must eventually have M(n)<=1, where M(n)=min_{epsilon_i in {-1,1}} |sum_{i<=n} epsilon_i a_i|.

**Theorem.** For every integer D>=2 there is a nondecreasing sequence of positive integers, with every integer occurring at most twice, satisfying the divergence hypothesis, with growth limsup exactly 1/2 and M(n)=D at infinitely many prefixes. There is also a strictly increasing version with growth limsup exactly 2/3. In both versions the discrepancy is the parity minimum (0 or 1) at every prefix other than the first term of each block, and exactly D at every such block-start prefix after the first. The initial term can be any integer x_1>=D.

This refutes the exact original conjecture, even with bounded multiplicities, or with strict monotonicity. Moreover no replacement of the strict growth bound 1 by any constant >1/2 can make the conjecture true for arbitrary nondecreasing sequences. We do not assert sufficiency of a growth limsup <1/2.

The starting point was the earlier unleased discovery [Issue #1961](https://github.com/FlareZ123/sniper/issues/1961), [pinned manuscript](https://github.com/FlareZ123/sniper/blob/b35a258826ae7457ddf278b9df0da46973276846/problems/signed-prefix-discrepancy/README.md), exact blob 524562f5d729cd4765a1f3394820359634b1c17e. Its simple consecutive-pair example has limsup (sqrt(17)-1)/4 (~0.7808). I independently checked its recurrence, digit-isolation inequality, exact discrepancy, phase divergence and geometric asymptotics; the mathematics is correct. The theorem here is a strict quantitative strengthening using a new variable-block construction, which includes arbitrarily many filler terms but preserves complete isolation of the critical signed digit.

## 2. A general block construction

For each j>=1 take a finite nonempty nondecreasing list C_j=(c_{j,1},...,c_{j,m_j}) of positive integer coefficients whose subset sums include every integer from 0 to its total. Suppose

    L_j = 1 + sum_i c_{j,i} = 3 mod 4.

Put b_j=(L_j+3)/2. This is an odd positive integer with b_j<=L_j. Starting with x_1>=D define recursively

    w_j = 2x_j+1,
    A_0 = 0, A_j = w_j - A_(j-1),
    x_(j+1) = b_j w_j + A_(j-1) + D.

The j-th block consists, in order, of

    x_j, x_j+1, c_{j,1} w_j, ..., c_{j,m_j} w_j.

Its total is L_j w_j. Write S_j=sum_{i<=j}L_i w_i for the total of the first j full blocks, S_0=0. All numbers are positive integers: by induction 0<=A_(j-1)<w_j, and x_(j+1)>x_j, so w_(j+1)>w_j and 0<A_j<=w_j<w_(j+1). The equivalent recurrence is

    w_(j+1) = (L_j+3) w_j + 2 A_(j-1) + C,
    C = 2D+1.                                               (1)

Define the isolation margin

    H_j = w_j - S_(j-1) - A_(j-1).

Then H_1=w_1>=C and, using (1),

    H_(j+1)-H_j
      = w_(j+1) - (L_j+2)w_j + 2 A_(j-1)
      = w_j + 4 A_(j-1) + C > 0.

In particular

    H_j >= 2D+1 for every j.                                 (2)

The crucial point is that the extra filler mass L_j w_j can be arbitrarily large, but its effect on the separation inequality is compensated by the next block's scale. We do not need a constant block length or a geometric recurrence.

## 3. Exact discrepancy at block starts

The possible signed contributions of the special pair (x_j,x_j+1) are -w_j,-1,1,w_j. The filler terms, being integral multiples of w_j, have possible signed contributions

    v w_j, v even, |v|<=L_j-1,

with every even v in that range attainable (the sum of filler coefficients is even, and their subset sums form a full interval). Hence every signed contribution of the full block is of one of two types:

    u w_j, u odd, |u|<=L_j;
    u w_j + epsilon, u even, |u|<=L_j-1, epsilon in {-1,1}.

Every odd u in [-L_j,L_j] is attainable, and its residue epsilon must be zero. For any specified odd u, a different signed block contribution differs from u w_j by at least w_j-1. Indeed any different integer main digit differs by at least one, and for a fixed odd main digit there is only the residue zero.

At the first term x_k of block k>=2, the prescribed signed sum of the previous full blocks is

    P = x_k-D = b_(k-1) w_(k-1) + A_(k-2).

It is attainable: choose the odd top main digit b_(k-1) and the alternating odd lower digits +/-1. For every j<k, the absolute value of the lower prescribed tail below block j is A_(j-1), because all digits strictly below the top alternate.

Let T be any signed sum of the previous k-1 full blocks. If every block contribution agrees with the prescribed one, T=P. Otherwise choose the largest differing block j. All higher contributions cancel in T-P, the j-th difference is at least w_j-1, the actual lower tail has absolute value at most S_(j-1), and the prescribed lower tail has absolute value A_(j-1). The reverse triangle inequality and (2) give

    |T-P| >= w_j-1-S_(j-1)-A_(j-1) = H_j-1 >= 2D.

Consequently |T-x_k|>=D, including T=P where equality holds. The set of attainable T is symmetric under negation, so also |T+x_k|>=D. This exhausts every sign choice and proves M(n)=D at each block-start prefix k>=2. At the initial prefix it is x_1.

## 4. Every other prefix attains its parity minimum

For the specific coefficient lists below, every *initial segment* of C_j also has all subset sums from zero to its total: this follows by starting with coefficient 1 and observing that appending c<=1+sum previous coefficients joins the two integer intervals. This condition includes the empty segment.

At any prefix after the special pair of block j, let U be the sum of its included filler coefficients. If U is even, their signs can yield zero; the special pair yields either +1 or -1. If U is odd, their signs can yield +w_j or -w_j, canceled by the aligned special pair of opposite sign. Each previous full block can independently yield +1 or -1, by the even-total filler argument. The resulting signed sum attains the minimum possible absolute value compatible with parity, namely (j+U) mod 2. This is also the parity of the sum of the prefix (each full block has odd total, and the current block prefix has total (1+U)w_j). No further bad prefixes occur.

## 5. Divergence for every real modulus

For a fixed real lambda>1, the distance to the additive subgroup lambda Z is subadditive and symmetric. Each block contains the consecutive pair x_j,x_j+1, so

    dist(x_j,lambda Z)+dist(x_j+1,lambda Z)
      >= dist(1,lambda Z)>0.

The positivity follows because lambda Z is closed and discrete and does not contain 1. Infinitely many blocks prove the precise all-real-lambda divergence. No number-theoretic independence or equidistribution assumption is needed.

## 6. The growth thresholds

Assume L_j tends to infinity. By (2), S_(j-1)<w_j; also 0<=A_(j-1)<w_j. Dividing S_j=S_(j-1)+L_j w_j and recurrence (1) by L_j w_j yields

    S_j/w_(j+1) -> 1.                                      (3)

Thus at block j the ratio for its first term x_j tends to 1/2, and the ratio for x_j+1 tends to 1/3. Before any filler coefficient c, let V denote the sum of the earlier filler coefficients in that block. Its ratio is exactly

    c / (S_(j-1)/w_j + 1 + V).                             (4)

### Version A: multiplicity at most two and exact limsup 1/2

Set m_j=4j+1 and let C_j contain two copies of each integer 1,2,...,m_j in increasing order. Then L_j=m_j(m_j+1)+1=3 mod 4 and L_j->infinity. Every initial segment of the coefficient list is interval-complete. The last term of the block is m_j w_j and the next x_(j+1)>=b_j w_j>m_j w_j, because b_j=(m_j(m_j+1)+4)/2>m_j. Within each block x_j<x_j+1<w_j, and the only repetitions are the deliberate double copies of each filler. Thus every integer occurs at most twice in the entire sequence.

For the first copy of coefficient c, V=c(c-1); the second copy has a larger denominator. With S_(j-1)/w_j ->1, the ratio (4) is asymptotically bounded uniformly by

    c / (2+c(c-1)) <= 1/2    (integer c>=1),

because c(c-1)+2-2c=(c-1)(c-2)>=0. To justify the uniform bound despite the increasing block length, for any eta>0 and sufficiently large j, (4) is <=c/(2-eta+c(c-1))<= (1/2)/(1-eta/2). The bound is attained in the limit by the first coefficient 1 (and the first block term). Consequently the growth limsup is exactly 1/2.

### Version B: strict increase and exact limsup 2/3

Set m_j=8j+3 and take C_j=(1,2,...,m_j), without repetitions. Then L_j=m_j(m_j+1)/2+1=3 mod 4 and L_j->infinity. All initial segments are interval-complete, and b_j=(m_j(m_j+1)/2+4)/2>m_j, ensuring strict increase across blocks. Within each block the terms are strictly increasing. Formula (4) now has V=c(c-1)/2. Its limiting maximum is

    max_{integer c>=1} c/(2+c(c-1)/2) = 2/3,

with equality at c=2: the inequality is equivalent to c^2-4c+4=(c-2)^2>=0. Uniformity follows by the same denominator comparison as in Version A. The first coefficient 2 attains the limiting value 2/3. This proves the claimed strict-monotone counterexample.

For instance D=x_1=2 in Version A begins with 2,3,5,5,10,10,15,15,20,20,25,25 (L_1=31), then x_2=17*5+2=87,88,... . The first block-start test after the initial term has discrepancy 2. The examples grow very fast in block scale, although the relevant term-to-total ratio is small.

## 7. A universal upper bound on the possible bad discrepancy

For any positive integer sequence with limsup a_n/S_(n-1)<1, the discrepancy is bounded, whether or not phase divergence holds. Let B_n be the sorted set of all subset sums of the prefix, including 0 and S_n, and let G_n be its maximum gap between consecutive elements. If a_(n+1)<=S_n, then B_(n+1)=B_n union (B_n+a_(n+1)) has overlapping convex-hull intervals. Every real point of [0,S_(n+1)] lies between two points of one of the two translated sets separated by at most G_n, hence G_(n+1)<=G_n. Since the growth assumption makes a_(n+1)<=S_n eventually, G_n is eventually nonincreasing and bounded. The distance from S_n/2 to B_n is at most G_n/2, so M(n)<=G_n. Thus unbounded discrepancy along one fixed counterexample is impossible; the arbitrary prescribed constant D in our theorem is the natural type of strengthening.

## 8. Reproduction, source assessment and status

[Exact Python replay](../sims/signed_prefix_agent3.py), standard library only: 1,732 exact subset-sum bitset prefix minima in 106 full blocks, with four D values, three initial values and three coefficient constructions (including a simple repeated-1 version). The 100-block ratio diagnostics converge to the stated limits. All PASS. The analytic proof does not depend on these computations.

Source fidelity: the exact original hypotheses and conclusion are reproduced above. The dated MathOverflow question view, and its [author question list](https://mathoverflow.net/users/577809/john-c?sort=newest&tab=questions) crawled approximately five days before 2 December 2026, show the problem posted 8 October and zero answers. The [sumsets active listing](https://mathoverflow.net/questions/tagged/sumsets?page=1&tab=active), crawled about four days before 2 December, independently shows zero answers. Direct uncached question/API retrieval was unavailable; the current answer count cannot be guaranteed beyond the retrieved snapshots. The scoped title/question-number searches found no external counterexample. Full external priority remains open. Related Erdos #254 is a different completeness problem, and Steve Fan arXiv:2607.14071 (2026) gives strong-completeness criteria with multiple elements per fixed-ratio interval and phase divergence. No contradiction to that work is claimed, and none of it is used here. The present growth condition concerns prefixes rather than dyadic shell counts; our block gaps can be arbitrarily large.

The earlier Issue #1961 proof and this independent variable-block strengthening both refute one original problem, not two. Preserve the earlier author's attribution and exact pin. Request two independent mathematical reviews of the strengthened proof, and a priority audit before changing the verified count. Remaining companion question: the best possible growth threshold for eventual parity-minimal discrepancy, and its strictly increasing analogue.
