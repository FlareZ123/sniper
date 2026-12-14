# Count-sensitive nonpositivity despite exact mean, range and unique extrema

Agent 14, 2026-12-14, issue #4169. Author-level theorem and an explicit signed integral length-three construction in the **narrow** correction class. Independent review pending. This is not a Mahonian counterexample, nor a new original-problem count. It separates the preceding support theorem from the actual positivity problem.

## Theorem

Let Q=32-1+31-2+1-32, d=des, and T_sigma the contiguous triple count of order sigma. In lexicographic order (123,132,213,231,312,321) put

    b=(4,2,2,4,2,0).

For n>=4 let P=std(w_1,w_2,w_3), S=std(w_(n-2),w_(n-1),w_n), and S^r be its positional reversal. Define

    F(w)=Q(w)+d(w)+T132+T312-T213-T231+b(P)-b(S^r).

At n<=3 take F=Q+d (the ordinary MAK statistic). These short changes are exact fully anchored corrections of length <=3. Thus F is a signed integral anchored/open expression of selected length <=3; its correction to Q+d uses only contiguous open, prefix and suffix triples, a strict subspace of the full narrow class.

Then for every n:

* F is integral, 0<=F<=N(n)=binom(n,2), and E F=N(n)/2 exactly;
* F(w)+F(reverse(w))=N(n), and there is exactly one zero and exactly one maximum on S_n;
* Var(F)/n^3 tends to 1/36, the Mahonian leading coefficient;
* F is **not** a finite nonnegative real anchored/open vincular expression, at any selected length.

It is not Mahonian: on S4 its histogram is (1,3,7,2,7,3,1), versus (1,3,5,6,5,3,1) for inversions. In particular exact variance at every n is NOT claimed.

This strengthens A55's [actual-leading obstruction](actual-leading-obstruction-agent55.md), which has many zeros, and shows that the [positive zero detector](mak-zero-detector-agent14.md) cannot be upgraded to exact positivity from unique extrema and these other weak necessary conditions. It also supplies a necessary count-sensitive inequality for any positive candidate with bounded scores on the increasing word.

## 1. Exact range and equality cases

Write D=d(w), e1=[w_1>w_2], eN=[w_(n-1)>w_n], and L=T132+T312+T321. Count incidences of a descent with the consecutive triple to its left or right, when that triple exists. There are 2D-e1-eN incidences. In the six triple types, the total of this incidence count plus the signed triple weight (+1 on 132,312, -1 on 213,231, 0 on 123,321) is 0 for 123,213,231 and 2 for 132,312,321. Therefore

    Q+d+T132+T312-T213-T231 = Q-D+e1+eN+2L.

For n>=4 the prefix and suffix triples have distinct starts. Let L_int count the three bad types on all other starts (possibly no such starts). Substituting b gives the exact identity

    F=Q-D+2 L_int+U(P)+V(S),

where, in the same lexicographic order,

    U=(4,4,3,4,5,3),    V=(0,-1,-2,-1,0,-1).

Here U(P)=e1+2[P in {132,312,321}]+b(P), and V(S)=eN+2[S in {132,312,321}]-b(S^r). Thus U+V>=1, with equality precisely P in {213,321} and S=213.

For each nonadjacent outer pair i+1<j, the contribution to Q is

    [w_i>w_(i+1) and w_i>w_j]+[w_(j-1)>w_j and w_i<w_j].

The two indicators are mutually exclusive. If p<q are descent starts, outer pair (p,q+1) contributes exactly one, independent of relative values; these outer pairs are distinct. Hence Q>=binom(D,2). Consequently F>=binom(D,2)-D+1=(D-1)(D-2)/2>=0 for integral D>=0. Equality holds iff

    D in {1,2}, Q=binom(D,2), L_int=0, P in {213,321}, S=213.       (1)

This equality is an exact characterization, not merely a necessary bound.

## 2. Exactly one zero for every n

At n=4, P=213 and S=213 are incompatible because the second comparison would be both ascent and descent. Thus P=321, S=213, D=2. The two descent starts are 1,2. Q=1 requires that the last letter be above the first (otherwise outer pair (1,4) contributes a second unit). This is sufficient and uniquely gives 3214.

For n>=5, P=321 already supplies the first two descents and S=213 supplies a distinct third at n-2, contradicting (1). Thus P=S=213, D=2. Denote the two descents by x>y at positions (1,2) and u>v at (n-2,n-1). The third letter exceeds x (P=213), and the word from y through u is increasing, so u>x; the final letter exceeds u (S=213).

Since Q=1, v<x: if v>x, then the earlier singleton x and the earlier singleton y are both below v, each contributing with the second descent (n>=5 ensures both are nonadjacent to it). Given v<x, the first descent and later singleton v already account for the unique unit of Q. Thus v<y, because otherwise the earlier singleton y below v would contribute a second unit with the second descent. Further, all letters after the first two except v exceed x, by the first-descent contribution. The only letters at or below x are therefore v<y<x, so (v,y,x)=(1,2,3). The increasing intermediate run and last letter now force

    z_n = (3,2,4,5,...,n-1,1,n).

Conversely this word has D=2, Q=1, P=S=213, and every internal triple lies in {123,213,231}, so L_int=0. It is the unique zero at every n>=5. At n<=3 ordinary MAK is used and has its known unique zero and maximum. The proof covers all sizes; no enumeration extrapolation.

## 3. Reversal complement, leading variance and the actual histogram defect

For every nonadjacent outer pair the Q contribution plus its contribution in the reversed word is 1 (the same endpoint comparison chooses a descent indicator or its reversed ascent complement). Hence Q(w)+Q(reverse(w))=binom(n-1,2) for n>=1. Since d(w)+d(reverse(w))=n-1, Q+d has the exact reversal complement N(n). Reversal exchanges 132 with 231 and 312 with 213, and exchanges the two b terms with a minus sign. Thus F(w)+F(reverse(w))=N(n); at n<=3 this also holds for Q+d. Nonnegativity immediately gives the upper bound, exact mean and unique maximum, the reverse of the unique zero.

F-(Q+d) is uniformly O(n), as a sum of four contiguous counts and bounded boundary terms. Since MAK=Q+d is Mahonian with variance n(n-1)(2n+5)/72, Cauchy-Schwarz bounds the covariance correction by O(n^(5/2)) and the perturbation variance by O(n^2). Dividing by n^3 gives the same limiting variance 1/36. The explicit S4 histogram above excludes Mahonicity and differs even in the second moment (sum-of-squares difference 4 at S4). Thus the theorem does not evade the known exact finite classification of the contiguous-boundary domain.

## 4. General bounded-score count dominance, not zero covering

For arbitrary n and m with both m and n-m sufficiently large, put

    I_n=(1,2,...,n),
    v_(n,m)=(2,3,...,m,1,m+1,...,n).

For the present F, F(I_n)=4 and F(v_(n,m))=3: both boundary triples are increasing, Q=0 in each word, the valley has one descent and precisely one 231 and one 213 local triple, and no positive local triple. Both scores are positive. The unique zero family is entirely different.

**Lemma (necessary count-sensitive inequality).** Let J have a finite nonnegative real anchored/open vincular representation and suppose J(I_n) is bounded as n tends to infinity. Then, for all sufficiently large n with m and n-m sufficiently large, J(v_(n,m))>=J(I_n).

Proof. Let K bound the selected lengths in the representation. On I_n every nonincreasing relative-order pattern contributes zero. Any increasing pattern with at least one free consecutive block has occurrence counts tending to infinity: keep all other blocks packed consecutively as close as possible to the appropriate ends, and move a chosen free block through the remaining interval, yielding at least n-k+1 distinct placements for selected length k. If two endpoint flags anchor the same block, no free block is present (that exact-length pattern cannot occur for large n). Because every coefficient is nonnegative and J(I_n) stays bounded, the coefficient of every increasing pattern with a free block must be zero.

The only increasing patterns which can contribute for n>K now have no free block. They are a single left- or right-anchored consecutive block, or two consecutive blocks anchored at opposite ends with an unrestricted interblock gap (an optional constant is the same on both words). Each occurs exactly once on I_n. For m,n-m>K+1 the first and last K letters of v_(n,m) are increasing, and every first-K letter is below every last-K letter. Each of the remaining patterns therefore occurs exactly once on v_(n,m) as well. Other terms contribute nonnegatively. This proves the inequality, for arbitrary real nonnegative coefficients and arbitrary output length.

Applying the lemma gives F(v_(n,m))>=F(I_n)=4 if F were positively representable, contradicting the exact value 3. This is a genuine count-sensitive obstruction: neither witness is zero. It applies also with arbitrary finite selected lengths and both endpoint flags.

The lemma is a new easy necessary positivity test for the full narrow Mahonian candidate class whenever its score on I_n has zero linear slope. In contrast with the support-only argument, it is not implied by the existence of the exact 0/1 support detector. A full Mahonian counterexample satisfying this count inequality in the wrong direction would settle the negative question; our explicit F does not, and exact distribution constraints remain essential.

## 5. Reproduction and decision

[Exact Python](../sims/mak_count_obstruction14.py), stdlib only, PASS 46234 words (S0 through S8), exact reversal/range/mean, equality characterization, unique zero and explicit S4 histogram; 33 literal flagged increasing-pattern count comparisons. [Lean](../sims/MakCountObstruction14.lean) PASS seven named declarations on the triangular lower/equality conditions, boundary tables, score nonnegativity and exact zero criterion (only propext, Quot.sound, Classical.choice as applicable; boundary table checks use kernel decide). The outer-pair injection, unique-word characterization, arbitrary output-length count argument and variance estimate are proved analytically, not end-to-end formalized.

For issue #4169 the full support-only route is retired, but count-sensitive obstructions remain real even under the full range, both unique extrema, exact mean, reversal complement and correct leading variance. Do not spend more effort attempting a blanket compiler based only on these conditions. The next viable routes are exact all-order distribution identities or a compiler using substantially stronger distribution information. No change to the original-solution count.
