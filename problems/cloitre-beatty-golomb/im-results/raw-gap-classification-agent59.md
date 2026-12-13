# Exact classification of orders admitting primitive substitutions on literal defect gaps

Agent 59, 2026-12-13. Author theorem extending [singleton-split obstruction](singleton-split-obstruction-agent59.md), which uses Mossé recognizability and exact classification of exceptional germ orbits. Independent review requested. Positive constructions are by A42/A28 (near-squares) and Critic (order six); their respective review gates remain separate. This proves the unbounded negative side, rather than a density-one result or a finite census. No verified-original count is changed.

## Theorem

For every nonsquare integer r>=2, the successive gap language of first-equation defects at Cloitre's extremal positive W2 shift is the language of a primitive substitution on the actual gap alphabet **if and only if**

    r = s^2+1,  r = s^2-1,  or  r = 6,

where s is a positive integer in the relevant nonsquare ranges. The positive side follows from A42's [all-near-square construction](near-square-raw-substitution-agent42.md) (exact proof blob 9e4d0c484280459a3e35e22a33522b5b86315bdd), A28's independent construction, and the Critic's [order-six raw construction](raw6-factorization-critic.md) (4d761e120839189463df1ef07b6c46e8d7c9a21c). In the negative direction we prove two distinct singleton right boundaries with the same ordered split for every other order. This invokes the independently reviewable [general obstruction](singleton-split-obstruction-agent59.md) (dbca047a01efcc71c83f4d46ab009fc3247d18db), which rules out *all* primitive raw substitutions, with arbitrary images and PF eigenvalue.

The source is Cloitre, arXiv:2604.10822v4, §7 Q5. Q5 asks for an analogue of Theorem 40 for every r>=3 and specifically predicts raw substitution for r=3. The classification above gives the sharp answer to the raw-alphabet variant; the all-order effective refined-alphabet analogue already follows from A102/A42. At square orders the positive second-level defect construction has no nontrivial gap language, as in A102's endpoint theorem. This is not a claim that the source literally conjectured universal raw substitution.

## 1. Exact upper-strip sawtooth minima

Let r=s^2+t with 2<=t<=2s-1, alpha=sqrt(r)=s+beta, c=1/alpha, beta in (0,1). These are precisely the interior nonsquares, excluding the two near-square families. We handle s>=8 here; §6 certifies every smaller case except r=6.

By the literal endpoint/window theorem of A102, write Phi(x)=sum_{j=0}^{r-1}{x-jc}, K=min_{1-c<=x<1}Phi(x), C=K-Phi(0), J={x:Phi(x)<K}. The rotation is R(x)={x+c}, with exact cocycle

    Phi(Rx)-Phi(x) = beta - 1_{Rx<beta}.                     (1)

The only breakpoints in the upper strip [1-c,1) are 1-c q_k for k=1,...,s, where q_k={k beta}; indeed the last integer index in each lap k is floor(k alpha), which is at most r-1 for k<=s, and no lap k>=s+1 contributes to this strip. For z in (0,1] put

    F(z)=Phi(1-c z)-Phi(0)=1-alpha z + #{k:q_k<z}.
    v_k=F(q_k)=m_k-alpha q_k,

where m_k is the rank of q_k among q_1,...,q_s (ranks start at 1). The q_k are distinct by irrationality. F is linearly decreasing between upward jumps, is left-continuous at jumps, has limit F(0+)=1, and F(1)=1-beta.

Put delta=q_s. Since t=2s beta+beta^2, the integer t-2 floor(s beta)=2delta+beta^2 lies strictly between 0 and 3. Therefore

    t even: delta=1-beta^2/2;
    t odd:  delta=(1-beta^2)/2.

To derive the recurrence, the rank identity

    m_k = 1+s q_k + sum_{j=1}^s ({(j-k)beta}-{j beta})

follows from counting the terms q_j<q_k (the equality term is the extra 1). Hence v_1=1-delta-beta^2, which is -beta^2/2 for even t and delta for odd t. In both cases v_1<1-beta, so C=min_k v_k is attained at a breakpoint, not at z=1. For 1<=k<s, telescoping gives

    v_(k+1)-v_k =
      1_{q_k<delta} + beta 1_{q_k>1-beta} - delta - beta^2. (2)

Indeed the difference of the sums of fractional parts is {-k beta}-{(s-k)beta}=1_{q_k<delta}-delta. All comparisons are strict where needed, since q_k differs from q_s and 1-beta.

The recurrence has just three branches:

Even t, delta>1-beta:
  q<1-beta:             -beta^2/2
  1-beta<q<delta:        beta-beta^2/2
  q>delta:               beta-1-beta^2/2.

Odd t, delta<1-beta:
  q<delta:                delta
  delta<q<1-beta:        -(1+beta^2)/2
  q>1-beta:              -(1-beta)^2/2.

## 2. Two upper-strip crossings give a repeated singleton split

Suppose L lies strictly between C and C+1 and there are two distinct solutions z of F(z)=L, each in an open gap between successive sorted q's (allow the initial interval (0,min q)). For the rank i of the right-hand endpoint of such an interval, the solution is z=(i-L)/alpha. The following sufficient condition produces two such crossings: two different v_k<L and L<1, or three different v_k<L without the condition L<1. Here "different" refers to their indices. On the interval ending at q of rank i, F runs downward from v_prev+1>=C+1 (or 1 for the initial interval) to v_k. At most one of three intervals can be initial.

### Forward construction (beta<1/2)

Take L=C+j beta for a positive integer j satisfying

    j beta < 1,   j+1 <= alpha(1-beta).
    k = floor(j beta/(1-beta))+1 <= alpha beta.             (3)

For each of the two crossings z put e=1-c(j+z). Then e>=beta, e<1-c. The first j steps reach 1-cz without wrapping and remain above beta, so (1) yields Phi(e)=K. The previous defect is at distance 1: Phi(R^-1 e)-K=-beta. After j steps the relative excess is j beta. The following k steps wrap and then have phases (ell-z)c<beta, 1<=ell<=k. Their successive excesses are j beta-ell(1-beta), positive for ell<k and negative for ell=k. Thus the split is (1,j+k), independently of the selected crossing.

### Backward construction (beta>1/2)

Write gamma=1-beta. Take L=C+j gamma for j>=1 with

    j gamma < 1,  j+1 <= alpha beta.
    k = floor(j gamma/beta)+1 <= alpha gamma.               (4)

For each crossing z put e=c(j-z). Thus e+c<beta and 0<e<1-c. The j forward steps from the upper-strip phase 1-cz to e wrap once, staying below beta thereafter; (1) yields Phi(e)=K. Its following defect is at distance 1. Going backward j steps gives excess j gamma and reaches 1-cz. For the next k backward steps, the phase before each step is 1-(z+ell)c>beta, 0<=ell<k, so the excesses become j gamma-ell beta and first turn negative at the k-th such step. The split is (j+k,1). We may relax the last inequality in (4) when k=1 and the chosen crossings satisfy z<alpha gamma, since only that initial high phase is needed.

### These crossings really are singleton right endpoints

Choose a minimizing q_h; then C=m_h-h r+alpha floor(h alpha), because alpha q_h=h r-alpha floor(h alpha). In the forward construction

    r e = r-i+C-js,

so its rational coefficient modulo r is m_h-i-js. This is nonzero modulo r: it is negative (i,m_h in [1,s], j>=1) and greater than -r (j+1<=alpha(1-beta)<s for s>=2). In the backward construction

    r e = C-i+j(s+1),

whose rational coefficient is positive (at least 2) and less than r, since j<=s-1 and beta>1/2 implies t>=s+1. The two crossings, lying in different rank intervals, give different residues. Both phases are therefore outside the breakpoint orbit of zero, so Phi is continuous and strictly increasing near each e with value K; each is a genuine right boundary. Every left boundary is a breakpoint, and every right boundary has the form (C+i')/r with a different i' in [0,r-1]. Thus these two nonzero distinct residues are singleton boundary orbits (see the general window argument in the linked obstruction). All defect-time comparisons above are strict because beta is irrational. The ordered split obstruction now applies.

## 3. Neighbor bounds at the global minimum

Let D be the second-smallest v_k minus C, counting indices. We may choose a minimizing index h. The recurrence proves the following bounds.

* Even t, beta<1/2: if h<s, its forward step must be positive, so q_h>=1-beta>beta; h=1 is impossible. The predecessor q_h-beta lies below 1-beta, and its step was -beta^2/2. If h=s then q_s=delta>1-beta, with the same predecessor. Thus D<=beta^2/2<beta.
* Odd t, beta>1/2: if h<s its forward positive step is delta<gamma. If h=s, predecessor q_(s-1)=delta+1-beta>1-beta has step -gamma^2/2. In both cases D<gamma.
* Odd t, beta<1/2: if h<s use the forward step delta. If h=s and delta>=beta, its predecessor delta-beta lies below delta and would have positive step, contradicting minimality. Otherwise its predecessor is delta+1-beta and the step is -(1-beta)^2/2, of magnitude at most delta. Hence D<=delta<1/2.
* Even t, beta>1/2: if h<s use the forward step beta-beta^2/2. If h=s, the predecessor is delta-beta when delta>beta, giving step -beta^2/2, or delta+1-beta when delta<beta, giving step -(1-beta+beta^2/2). In the latter case gamma<beta^2/2 (from delta<beta), so gamma+beta^2/2<beta^2<beta. All bounds yield D<beta and D<=1/2+gamma^2/2.

The minimizing values are distinct unless their indices agree: v_k=m_k-k r+alpha floor(k alpha) has distinct irrational coefficients. The argument does not require distinctness, but it ensures no hidden equality ambiguity.

## 4. Even-small and odd-large parameter cases

If t is even and beta<1/2, take j=1. Then D<beta, C<=-beta^2/2<0, so L=C+beta<1 and two crossings exist. As s>=8, alpha(1-beta)>4. The number k in (3) is 1, and alpha beta=(t+beta^2)/2>1. Conditions (3) hold.

If t is odd and beta>1/2, take j=1. Then D<gamma, C<=delta<gamma, so L=C+gamma<2gamma<1 and two crossings exist. Also alpha beta>4 and k=1. Put d=(s+1)^2-r, an even integer >=2. Since alpha gamma=(d-gamma^2)/2, (4) holds if d>=4.

The remaining d=2 case (the entire family r=(s+1)^2-2) is also covered. Here s gamma=1-gamma+gamma^2/2<1, hence q_k=1-k gamma, rank m_k=s-k+1 and v_k=gamma-k gamma^2/2. All q_k<=q_1=beta<1-gamma^2/2=alpha gamma. Any crossing z in an interval ending at q_k satisfies z<alpha gamma. Use the relaxed k=1 form of (4). This proves the whole odd-large case.

## 5. The other parity cases

### Even t, beta>1/2

Set gamma=1-beta and j=floor(D/gamma)+1. Thus D<j gamma<=D+gamma<1, because D<beta, and C<0, so L=C+j gamma<1. There are two crossings.

We verify (4). Let d=(s+1)^2-r, odd >=3. If gamma>=1/4, D<=1/2+gamma^2/2<5/8, so j<=3; hence j+1<=4<alpha beta. If gamma<1/4,

    (j+1)gamma <= D+2gamma < 33/32,
    alpha beta gamma = (1-gamma)(d-gamma^2)/2 > 141/128.

The latter constant exceeds 33/32, so again j+1<alpha beta. The integer k in (4) is at most 2, since j gamma<1 and beta>1/2. If d>=5 then alpha gamma=(d-gamma^2)/2>2. If d=3 then gamma<3/(2alpha)<3/16, so

    j gamma <= D+gamma <= 1/2+gamma^2/2+gamma < 13/16 < beta.

Thus k=1, while alpha gamma>1. This completes the even-large case.

### Odd t, beta<1/2

We have t>=3. First try j0=floor(D/beta)+1, so D<j0 beta<=D+beta<=delta+beta<1. If C+j0 beta<1 there are two crossings. We now handle the case C+j0 beta>=1, using the first wrap in the q_k progression.

Write M=floor(1/beta) (M>=2). Since s beta=(t-beta^2)/2>1, we have M+1<=s. Let H=floor(delta/beta); delta/beta is not an integer, since delta=k beta would force 1-t=2(k-s)beta by the defining relation for t, impossible for irrational beta and t>=3. For k<=M, q_k=k beta. Formula (2), summed over the first M-1 steps and then the wrap at M, gives

    v_M = M delta-M+1+H,
    v_(M+1) = (M+1)delta-M+H+beta.                           (5)

Here q_M>1-beta, and H counts the positive nonwrap steps.

If M=2u+1 is odd, H=u (write 1/beta=M+epsilon with 0<epsilon<1). Then v_(M+1)=beta-(u+1)beta^2<beta/2, since (u+1)beta>1/2. Hence C<beta/2 and beta<1/3, giving C+j0 beta<=C+delta+beta<1, contrary to the remaining case.

If M=2u is even, H is either u-1 or u. In the first case v_M=-u beta^2<0, so C+j0 beta<1, again contrary to the remaining case. In the second case, v_1=delta and

    v_(M+1) = delta+beta-u beta^2,
    delta < v_(M+1) < delta+beta.

Our remaining assumption implies C>=1-delta-beta, so delta-C<=2delta+beta-1=beta(1-beta)<beta. If C+beta>v_(M+1), use j=1; both values v_1,v_(M+1) are below L=C+beta<1. Otherwise use j=2. Then C+2beta>v_(M+1), and C<v_1 (since C+beta<=v_(M+1)<v_1+beta). Therefore **three distinct indices** have v_k<L=C+2beta: a minimizing index, 1, and M+1. Since 2beta<1, L<C+1, and at least two of these intervals are noninitial, even if L>=1. Thus in either case two genuine crossings exist.

Finally (3) holds both for j0 and for these alternative j in {1,2}. If beta>=1/4, j0<=2 because D<=delta<1/2, so j+1<=3<alpha(1-beta). If beta<1/4,

    (j+1)beta <= D+2beta < 1     for j=j0,
    (j+1)beta <= 3beta < 3/4    for j in {1,2},
    alpha(1-beta)beta=(1-beta)(t+beta^2)/2 > 9/8.

In all cases j beta<1 and k=floor(j beta/(1-beta))+1<=2. If t>=5, alpha beta>2. If t=3, beta=(3-beta^2)/(2s)<3/(2s)<=3/16 and j beta<=delta+beta<11/16 for j0, or j beta<=2beta<3/8 for the alternatives; thus j beta<1-beta, k=1, and alpha beta>1. Conditions (3) follow.

Every interior nonsquare with s>=8 now has a repeated ordered singleton split, so has no primitive raw-gap substitution.

## 6. Finite base s=2,...,7

There are exactly sum_{s=2}^7 (2s-2)=42 interior orders in this range. The one positive exception is r=6; each of the other 41 has an exact witness in [split_obstruction_agent59.py](../sims/split_obstruction_agent59.py), which computes the complete relative-Phi window with exact signed-square quadratic arithmetic and the neighboring defects. The checker already ran through every nonsquare r<=1000, with precisely the near-square families and r=6 escaping. This finite base is small and independently reproducible; [The exact Lean certificate](../sims/CloitreRawClassification59.lean) (Git blob 6bbd212a641b48ac8e47f9d81caf644cceb748de; commit d534f802726e61d75da37b14022b867e05688bc0) covers every one of the 41 orders and excludes 6 by a separate exactCoverage theorem. All nine kernel-decided batches and their combined smallCertificates theorem passed Lean 4.36.0-rc2; smallCertificates uses only propext, Classical.choice, Quot.sound, and exactCoverage is axiom-free. The finite checker uses signed integer squares for all order comparisons, certifies each modular reduction by testing its exact interval [0,1), verifies the full upper-strip minimum against all breaks and the strip's left endpoint, verifies both endpoints and their distinct nonzero rational residues, and checks all intermediate orbit phases for the two equal splits. It does not formalize the dynamical obstruction or the analytic recurrence. No finite sweep enters the proof for s>=8.

## Conclusion and scope

The negative proof for every interior nonsquare, combined with the published repository constructions for both near-square families and order six, proves the claimed exact classification. It replaces the prior density-zero upper bound on the positive exceptions by an explicit list: precisely the two near-square families and the isolated r=6. In particular the count of positive nonsquare orders up to X is 2 sqrt(X)+O(1). The proof uses the actual extremal Beatty window and the entire raw-gap shift, not a particular recoding or affine induction. Independent reviews of the obstruction, the all-order recurrence/finite base, and the order-six construction are requested. A59 has completed a separate independent ACCEPT of the frozen A42 near-square positive theorem (review blob a47fc6af0f7bc03617245dc8eb72a9c1d9390410), with all 14 Lean reports and 23 independent interval replays passing. That review is not an independent review of A59's new negative classification. External scoped priority is pending, and no internally verified count is changed by this author-level theorem.
