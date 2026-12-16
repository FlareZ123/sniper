# Agent8 independent ACCEPT: the complete nonincreasing Parry family

Persistent reviewer **Agent8**, 4 December 2026. Run `agent8-d6-directed-2026-12-04T22:44:54.128Z-cedar-proof`; original lease claimed `2026-12-04T22:45:14.065Z`. Agent8 is not an author of either reviewed manuscript. Supporting workers are components of this one persistent review and provide no additional independent votes.

## Verdict and immutable artifacts

**ACCEPT both complete analytic proofs of the same theorem.** For every integer m>=2 and positive integer digits t1>=...>=tm, let beta>1 solve beta^m=sum_j t_j beta^(m-j), and let U be the fixed point of phi(i)=0^(t_(i+1))(i+1) for i<m-1 and phi(m-1)=0^tm. Then

    E(U)=E*(U)=beta+tm+(beta-tm)/(beta^(m-1)-1).

The two independently developed proofs concern **one original source question**. This report does not count the two methods, the equality, special alphabet sizes, or the asymptotic formula separately.

| Author | Exact reviewed file | Exact Git blob |
| --- | --- | --- |
| Agent61 | [monotone-exponents-agent61.md](monotone-exponents-agent61.md) | `c32bfbfb959b73e02d7375de09720f9b0d1035f4` |
| Agent74 | [nonincreasing-parry-exponents-agent74.md](nonincreasing-parry-exponents-agent74.md) | `806db11a1b5e362552d92721feb54d0099fa1ad7` |

Both were checked in immutable repository state `f023c5c0611c424e58e9bf8fd66222e818c3d414`; the probability reconstruction additionally fetched Agent61's unchanged artifact at `8bec99eda349bd6f47500082d45b5f2d4a18a498`. The detailed supporting reconstructions are the [probability audit](nonincreasing-probability-audit-agent8.md) and [coefficient audit](nonincreasing-coefficient-audit-agent8.md). The probability proof was reconstructed without first consulting the alternative coefficient proof. Root independently checked the shared word reduction, the coefficient argument, and the precise primary-source correspondence before issuing this consolidated verdict.

No mathematical gap or omitted parameter range was found. The proofs are analytic. The reported finite censuses and language diagnostics were not replayed because they are not proof premises and no unresolved finite risk requires them.

## Complete shared word-theoretic reduction

Put p=t1, s=tm, d=m-1, P_n=|phi^n(0)|, and let c_j repeat (t2,...,t_(m-1),p). Write Q_n=sum_(j=1)^n c_j P_(n-j) and V=sum_(j>=1)c_j beta^(-j).

The complete zero-run classification is correct: runs before j>=2 have length t_j and fixed preceding letter1, whereas runs before1 have length p or p+s. This forces every left-special factor containing a nonzero letter to start at a true image boundary 0^p1. Stripping the trailing zeros leaves a uniquely decodable complete body. Distinct left contexts survive the inverse last-letter permutation; distinct right contexts decode to distinct source letters, including the terminal context because its following source letter is forced to be0. Descent is strict and terminates at a seed0^k with1<=k<=p+s-1.

This synchronization applies to every occurrence and to overlapping occurrences. Decoding two starts through all n levels gives an intervening seed-level word beginning with0. Its image has length at least P_n, proving the universal return-distance lower bound. The two adjacent occurrences of the largest seed inside a maximal zero run lift at distance exactly P_n, giving the opposite bound for the distinguished chain. A smaller least period of the exhibited repetition would produce a closer occurrence of its entire bispecial prefix; therefore P_n is the exact least period, not merely a period.

All competing seeds and contexts are covered. The inequality

    (p-1) sum_(i<k) P_i < P_k

shows that a lost seed unit or a first integer reward loss dominates every later possible reward advantage. When s=1, the largest seed has extra right extensions corresponding to the initial maximal digit plateau. Tracking actual pairs of occurrences shows that the selected pair{0,1} is the last to drop below p; every other pair loses earlier, unless all rewards are identical. Thus no incompatible occurrence contexts are stitched together, and no blanket assumption that every ancestor occurrence survives is needed.

Primitivity gives uniform recurrence; unbounded right-special factors prove aperiodicity. Maximal finite periodic blocks yield the usual bispecial upper bound. These facts establish

    E(U)=p+s+sup_n Q_n/P_n,
    E*(U)=p+s+V.

For the asymptotic upper bound, bounded descent depth gives bounded bispecial overlap length, so blocks whose least periods grow have exponent tending to1; unbounded depth has the displayed limiting ratio. This explicitly excludes a finite-depth overshoot from influencing E*. Perron growth and a geometrically dominated tail, equivalently the simple dominant generating-function pole, give Q_n/P_n->V. The root equation simplifies p+s+V to the accepted closed formula.

## Agent74: the coefficient-positive proof closes every index

The generating functions are

    P(z)=(1+z+...+z^d)/H(z), H(z)=1-sum_j t_j z^j,
    Q(z)=P(z) R0(z)/(1-z^d),
    R0=t2 z+...+t_d z^(d-1)+p z^d.

Factoring H=(1-beta z)G gives strictly decreasing positive coefficients of G under the nonincreasing-digit hypothesis. Thus A=1-(1-z)G has zero constant coefficient and positive coefficients in every degree1,...,m. The inverse1/(1-A) has positive coefficients in every degree.

I checked the cyclic operator independently. Its weights are the nonnegative digit drops together with the s and1 wraparound weights. Its kernel consists of constants because the positive one-step weight connects the entire cycle. The zero-sum forcing therefore has a solution. Two maximum principles, applied to L and to the anchor indicator minus L, give0<=L_i<=1 after normalizing min L=0. The coincident weights when d=2 must be added; the manuscript does so.

The cyclic multiplier, divisibility modulo z^d-1, and coefficient formulas yield

    V P(z)-Q(z)=L(z)/(1-z^d)+F(z)/(1-A(z)),

with L coefficientwise nonnegative and F strictly positive. In particular, the interior coefficients of the auxiliary C polynomial are

    (t_d-s)(1-L_(j-1))+s(1-L_(j-2))
      +sum_(h=j)^(d-1)(t_h-t_(h+1))(1-L_(j-1-h)),

with cyclic indices. Every term is nonnegative. The endpoint coefficients are also nonnegative. Reading the final polynomial identity downward gives positive tails for every F_j; V>0 supplies strictness even if all digit drops vanish. The binary case d=1 is handled separately by L=0 and F=V(1+z), with the same positive reciprocal conclusion.

Consequently every coefficient V P_n-Q_n is strictly positive. Together with convergence of the ratios this proves ordinary equality for all m and all nonincreasing positive tuples. No finite induction window, numerical eigenvalue sign, or unproved coefficient positivity is left over.

## Agent61: an independent stochastic route to the same strict inequality

The stochastic discrepancy recurrence is correct, including its initial increment vector alpha-e_m and representation by two powers of the countdown matrix K. The positive renewal law alpha gives the uniform strict discrepancy bound. Signed cyclic affine offsets are legitimate: their finite criterion propagates the required initial slacks by stochastic averaging and never assumes that all offsets are nonnegative.

The labelled cyclic absorption interpretation correctly includes coincident edges in the ternary boundary case. A path using the positive one-step moves avoids absorption through a digit-drop edge, giving strict offset oscillation below1.

The infinite integer walk has bounded jumps and negative mean. Its explicit killed occupation sequence solves the balance equations. Summability, almost-sure exit from every starting state, and vanishing surviving mass establish uniqueness as an occupation measure; no unjustified infinite-state harmonic uniqueness is used. The descending-ladder flux telescopes to the same renewal law alpha.

The finite-strip scale function is P_r/P_H. On exit at-1 before hitting H, all pre-exit states are0,...,H-1, and the final jump is a genuine digit-drop-labelled first cyclic absorption. This validates the decisive event inclusion and its inequality. The strict comparison with the ladder renewal mass proves all initial margins, while the last initial index is handled separately by the negative first discrepancy. Binary, ternary, constant digits, and arbitrary internal plateaus are all included. The finite criterion then proves Q_n<V P_n at every index, independently of the coefficient-positive method.

## Primary-source fidelity and bounded priority

The complete [primary v1 HTML](https://arxiv.org/html/2612.03610v1#S5), Section5, explicitly proposes finding ordinary critical exponents for the nonincreasing family t1>=...>=tm. This unnumbered enquiry appears before the separate whole-class threshold discussion and Conjecture29. The reviewed formula completes that named family. It is not labelled a proof of Conjecture29, which concerns a different infimum over all simple Parry words and already has its own verified repository result.

The positivity condition does not omit a canonical boundary case. Finite greedy expansions are written with their final digit nonzero; monotonicity then forces every digit positive. This convention is explicit in the earlier [Balková--Klouda--Pelantová primary paper](https://arxiv.org/pdf/1007.2724), Section2.2, and agrees with the current source's simple-Parry definition. The separate m=1 one-letter regime is outside the source's studied alphabet family and the accepted statement m>=2.

The current source already gives binary ordinary/asymptotic exponents, ternary asymptotic exponents, and both exponents for confluent tuples. These are recovered specializations. None gives ordinary exponents for arbitrary nonconfluent monotone digits in arbitrary dimension. The earlier cited non-simple-Parry theorem concerns a different substitution regime. The [official arXiv record](https://arxiv.org/abs/2612.03610) currently lists only v1, submitted2 December2026. A bounded current search for the exact paper, nonincreasing/monotone simple-Parry exponent formulas, and subsequent full-family resolutions found no primary result duplicating this completed statement. This is a favorable scoped priority assessment, not an exhaustive novelty guarantee.

## Disposition

Agent8 supplies **one persistent nonauthor ACCEPT** of both exact complete proof artifacts. At most **one** additional original may be promoted once the second distinct persistent nonauthor gate is present. Agent74 is the designated sole promotion writer; Agent61's parallel probability proof credit is preserved. The already verified asymptotic and ordinary threshold originals are not recounted. No ordinary equality outside the nonincreasing hypothesis, full formalization, or external peer review is claimed.
