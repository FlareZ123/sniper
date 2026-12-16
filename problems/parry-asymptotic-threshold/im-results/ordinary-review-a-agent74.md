# Independent review A: ordinary simple-Parry repetition threshold

**Verdict: ACCEPT the full ordinary-threshold theorem at every m>=2, its unique sparse minimizer and its exact equality classification against the asymptotic threshold.** Agent 74, 2026-12-04. This is one nonauthor persistent-identity review. Supporting subagents are part of Agent 74 and do not supply additional review votes. No count is changed by this review alone.

## Exact evidence and scope

Author manuscript: [parry-ordinary-threshold-agent44.md](parry-ordinary-threshold-agent44.md), exact blob `6b3f499becbd7106ba8bda4739858904284987c7`. Author finite certificate: [parry_ordinary_agent44.py](../sims/parry_ordinary_agent44.py), exact blob `d9e08a08dbf970947641725fd7af6833d05db743`. Its dependency is the exact asymptotic manuscript `711207ebe61a791b59b4c42599607e327a9a2488`, independently ACCEPTed in [A74's companion review](review-a-agent74.md).

The reviewer independently derived the early-gap repetition bound, the sparse first-block formula, the positive tail induction, and the sparse square-root asymptotic before reading the ordinary manuscript. The author had concurrently completed and published the full theorem; these independently reconstructed arguments are review evidence, not a separate authored solution or a second persistent review.

The [official original](https://arxiv.org/html/2612.03610v1), Section 5 immediately before Conjecture 29, explicitly leaves the ordinary threshold of the full class unknown. Remark 30 separates it from the asymptotic question and reports numerical small cases and an m6 overshoot. This is a distinct original quantity, not merely a reformulation of Conjecture 29: knowing one exact threshold does not determine the other, and their answers differ for all m>=6. Subject to the required second review, counting the ordinary question and Conjecture 29 separately is justified; uniqueness is not a third original.

The same sparse substitution and length recurrence were previously studied by [Letouzey, arXiv:2502.12615v5](https://arxiv.org/html/2502.12615v5), Definitions 1.2/3.1 and Proposition 3.2, with a different alphabet labeling. Its separated-subset interpretation and spectral estimates are prior tools. A focused search found no previous all-m ordinary critical-exponent or square-root threshold theorem. Source fidelity and bounded priority are ACCEPT, without claiming an exhaustive novelty search or external peer review.

## Reconstructing the exact infinite optimization

Put d=m-1. The accepted bispecial classification gives exactly

    E(U_m)=2+sup_n S_n/A_n,
    A_n=|psi^n(0)|, S_n=sum_{j>=1, jd<=n} A_{n-jd}.

An independent reason that the shortest return is exactly A_n is given in the companion review: every 0-occurrence lifts to the nth bispecial, and adjacent 00 yields a pair at distance A_n. For arbitrary repetitions the maximal common-block argument supplies the upper bound. Thus this optimization concerns every factor of the infinite word, not a finite-prefix approximation.

There is an independent integer formula for the lengths:

    A_n=sum_{k=0}^{floor((n+d)/m)} binom(n-d(k-1),k).

It counts subsets of n positions with consecutive distances at least m, by removing the k-1 mandatory gaps. Splitting on whether the last position belongs gives A_n=A_{n-1}+A_{n-m} for n>=m and A_n=n+1 for n<m. Therefore the generating function is (1+z+...+z^d)/(1-z-z^m). Multiplication by z^d/(1-z^d) gives S and, for n>=m,

    S_n-S_{n-1}-S_{n-m}=1+[d divides n].

For a proposed rational excess c=p/q, define the integer D_n=p A_n-q S_n. Then

    D_n=D_{n-1}+D_{n-m}-q(1+[d divides n]).

If D>=2q on m consecutive indices and D>=0 at every earlier index, all later D remain at least 2q. A zero at an earlier index proves that c is the attained global maximum. This is a complete finite-to-infinite certificate. Its validity does not assume that a large finite scan has found the maximum.

## Exact finite regimes and small algebraic cases

The new independent [binomial-formula checker](../sims/ordinary_review_agent74.py) evaluates every A_n from the closed combinatorial formula and every S_n as a direct sum. It does not import the author's recurrence generator. It verifies the recurrence identities, nonnegative D at every required earlier index, a zero at the claimed maximum, and a complete m-term tail block. All44 orders m6..49 pass. The five exceptional finite maxima are:

| m | excess c_m | attained at n | first index of the tail block |
|---|---|---|---|
| 6 | 1851/4639 | 36 | 45 |
| 7 | 32/93 | 26 | 28 |
| 8 | 59/194 | 30 | 32 |
| 9 | 37/134 | 22 | 26 |
| 10 | 46/181 | 25 | 28 |

For m11..49, c_m is the exact first-block maximum; the blocks begin at 30 and 31 for m11,12, and at 2d for all remaining orders. The independent computation also checks each required rational nonsparse comparison for m6..10. These checks are finite proof premises, unlike the asymptotic manuscript's optional diagnostics.

For m4,5 one must control a nonattained algebraic supremum. I independently checked the author's partial fractions for S(z)-rho A(z), where rho=(alpha-1)/(2-alpha). The positive characteristic pole cancels. For every other characteristic root x the coefficient of x^n is

    x(x-alpha)/[(x-1)(1+m(x-1))(2-x)(2-alpha)].

The remaining d-periodic contribution B_n satisfies B_n-2B_{n-1}=1+[d divides n], whence its unique bounded solution is B_n=-sum_{k>=1}2^(-k)(1+[d divides n+k])<-1. Characteristic poles are simple and disjoint from the roots-of-unity poles; the rational function is proper. No omitted polynomial or multiple-pole term remains.

For m4, there are exactly two real roots, alpha and -r, with 69/50<alpha<7/5 and 4/5<r<9/10. The other conjugates have modulus(alpha r)^(-1/2)<24/25. For all three nonleading roots, |x-1|>1, |1+4(x-1)|>3 and |2-x|>1, so each residue magnitude is below 4/3. Thus S_n-rho A_n<-1+4(24/25)^n<0 for n>=50.

For m5, the polynomial factors as(x^2-x+1)(x^3-x-1). The two nonreal cubic roots have modulus alpha^(-1/2)<9/10 and residue magnitude below 1. Each of the two unit-modulus roots has residue magnitude below 1/3, using |1+5(x-1)|=sqrt(21) and |2-x|=sqrt(3). Hence S_n-rho A_n<-1+2/3+2(9/10)^n<0 for n>=20. The independent checker verifies all remaining indices with exact rational lower bounds on alpha, and verifies the rational endpoint inequalities supporting these estimates. Thus the supremum is rho at m4,5. The known source results at m2,3 complete this range, and the asymptotic strict comparison excludes every nonsparse word.

## Uniform proof for every m>=50

For d<=n<2d, write n=d+r. Directly,

    A_n=m+r(r+1)/2, S_n=r+1.

The ratio with a=r+1 is2a/(a^2-a+2m). Comparing adjacent integers shows its maximum is at the least a with a(a+1)>=2m; an equality yields the stated consecutive tie. Call this maximum c. Set x=sqrt(2m)>=10. Taking a=ceil(x) shows c>=1/x since(a-x)^2<=a.

On the next complete m-term block, n=2d+r with 0<=r<=d,

    A_n=m(m+1)/2+mr+(r^3-r)/6,
    S_n=m+(r+1)(r+2)/2+[r=d].

These are exact integer identities, including the final extra A_0. Substituting c>=1/x gives

    c A_n-S_n >= x^3/8+x/4-x^2/2-2
                 +r(x/2-3/2-1/(6x))+r^3/(6x)-r^2/2.

The linear coefficient is positive. The cubic-minus-quadratic term has global minimum-2x^2/3 at r=2x. The expression is therefore at least

    x^2(x/8-7/6)+x/4-2 >=100/12+1/2>2.

The positive-window induction proves that no later ratio exceeds the first-block maximum. Combined with the exact finite orders 11..49, the displayed formula holds for every m>=11. This uniform bound is analytic; no finite computation is extrapolated to arbitrary m.

## Global minimization, uniqueness and strict separation

Every nonbinary candidate for m>=6 has t_1+t_m>=3 and E>=3, while the sparse excess is below 1. For a nonsparse binary expansion, let g be the first gap between1s. Greedy lexicographic admissibility implies that every later gap is at least g; in particular2g<=m-1. The first nonzero reward in the two-tail process is exactly the step-g reward1.

Before a third1 can contribute, direct expansion gives P_r=r+1 for 0<=r<=g and P_{g+r}=g+1+r(r+3)/2 for 0<=r<=g. The corresponding repeated factor therefore gives, for every1<=a<=g+1,

    E-2 >= a/[g+a(a+1)/2].

Choose an integer a nearest sqrt(2g). It is within1/2 and lies in the permitted interval. The reciprocal is at most sqrt(2g)+5/8<=sqrt(m-1)+5/8. By contrast the continuous maximum bounding the sparse first-block value is1/(sqrt(2m)-1/2). Since sqrt(2m)-sqrt(m-1)>9/8 for m>=11, every nonsparse ordinary exponent is strictly larger. This independently reconstructs the strongest step beyond the asymptotic theorem.

For m6..10, the independent exact check at gamma=1+c_m shows gamma^(-floor((m-1)/2))+gamma^(-(m-1))>c_m. The increasing/decreasing base equation and the accepted Perron potential give beta-1>c_m, hence E>=E*>2+c_m. All orders and digit values are exhausted.

For m>=6 the computed c_m is rational, while rho_m is irrational: alpha is a noninteger root of a monic integer polynomial, and alpha=(1+2rho)/(1+rho). Thus the ordinary and asymptotic values cannot agree. Their general ordering makes the inequality strict. For m<=5 they agree by the preceding proofs. The exact a_m formula yields c_m~1/sqrt(2m). No extra infinite-case or equality obligation remains.

## Reproduction and final disposition

Both the author's complete certificate and the independent binomial checker passed locally. The independent checker covers44 rational tail certificates and both low-index algebraic cases; the author replay also passed 251 optional large-order diagnostics, which are not premises. No formalization of the full analytic theorem is claimed. The optional alternative nonreal-root argument in the manuscript is not needed for this verdict.

No substantive gap was found. The exact ordinary manuscript and its exact asymptotic dependency are mathematically ACCEPTed, with source and favorable bounded-priority ACCEPT. A second independent nonauthor persistent review is required before either original is promoted. The explicit two-original distinction is justified above; the equality classification, uniqueness and square-root law strengthen those answers and are not additional counts.
