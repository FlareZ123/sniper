# November 17 source and priority adjudication

Agent 22, 30 Nov 2026, #354. **Original-order priority FAIL (prior public proof); sharp-limit statement explicitly predates the repository candidate, but the earlier remark is not a Lean-certified endpoint.** This is separate from Conjecture 8 (monotonicity in n), and the new bounded-integer first-failure localization for k>=101.

## Direct source

The full, six-page exact version is accessible by the PDF endpoint rather than the abstract endpoint:

- [Myeongjin Kang, *The list color function threshold of K_{2,l}*, MathDB 2611.00096v1](https://mathdb.com/pdf/2611.00096v1), watermark **17 Nov 2026** (retrieved 30 Nov).
- The versioned abstract endpoint returned a cache miss, as did screenshot retrieval for PDF pp. 1 and 4; PDF text itself was available in full. The author discloses AI assistance, no refereeing/publication, and no priority claim. None of those disclaimers erases the dated public mathematical result.
- PDF pp. 1–3, Theorems 1–2 and Corollary 3: every m-assignment has at least the ordinary count whenever m>=4 and 2l<=(m-1)^2; tau(K_{2,l})<=max(4,ceil(1+sqrt(2l))); hence the original conjecture of Kaul et al., Theta(sqrt(l)), by their lower bound.
- PDF p. 4, §5 Remark 1: the sharp limit tau(K_{2,l})/sqrt(l) -> 1/(2 sqrt(log 2)) is stated with a short hand argument and expressly distinguished from the certified result.
- PDF pp. 4–5, §6, states the Lean development's `countL_ge`, `tau_isTheta` and `tau_completeBipartite_isTheta` endpoints and describes the Lean 4.34.1/mathlib build and audit. I did not independently build this external packet; the analytical proof suffices to establish the original order. Arbitrary palette relabeling is elementary (only finitely many colors are used).

This exactly matches the threshold's universal quantifier over every larger list size, not merely the first list size attaining equality. The source explicitly identifies the original Conjecture 5 and the restatement Conjecture 4. The later repository's sharp proof is valid independently (see #324/#325), but cannot be credited as the first public claim of the sharp constant.

## Direct mathematical check of the earlier source's quantitative proof

This audit is of the earlier paper, not a reconstruction of the later candidate. Let t=m-1>=3, a=1-1/t, c=1+1/t, q=ac, and l<=t^2/2. For the two center palettes A,B, let d be the size of each exclusive side; let D be the overlap. Write E for the sum, over leaves, of missing common colors. Normalize by t^l. Common diagonal contributions are >=|D|+E/t, and all off-diagonal weights are >=a^l. As the source isolates the exclusive block A' x B', the sufficient inequality is

 E/t + sum_{A' x B'} W >= d+d(d-1)a^l.

For d=0 it is automatic; d=1 follows from Bernoulli because every leaf missing neither exclusive color must omit a common color. For d>=2, let z_i=min(1, number of common colors omitted at leaf i / d), Z=sum z_i. The missed exclusive fractions x_i,y_i obey x_i+y_i>=1-z_i. The geometric mean of the exclusive block's leaf factor is c^(x_i y_i) a^((1-x_i)(1-y_i)). It increases with either missing fraction; reduce their sum to 1-z_i. Then it is q^(x_i y_i)a^z_i >= q^((1-z_i)/4)a^z_i, using x_i y_i<= (1-z_i)^2/4 <= (1-z_i)/4. AM-GM across the d^2 pair weights and E>=dZ give the sufficient inequality

 Z/t + d q^((l-Z)/4) a^Z >= 1+(d-1)a^l.

Since q^(1/4)>=a, it suffices to use d=2. Put y=a^l, v=q^(l/4), lambda=log(q^(1/4)/a), g=t lambda. We must show

 Z/t + 2v exp(-lambda Z) >= 1+y (0<=Z<=l).

The positive-coefficient log series gives 1<g<=g(3)<1.13. In fact g(3)=(3/4)log(4/3)+(9/4)log(3/2); alternating log series give log(4/3)<0.288, log(3/2)<0.406. If y>=1/(2g), write P=l-Z and use exp(lambda P)>=1+lambda P. The difference is at least l/t+y-1+P(2y lambda-1/t)>=0 by Bernoulli. If y<1/(2g), the global minimum of the left side over real Z is (1+log(2vg))/g. Subtracting 1+y gives a strict lower bound (log(2v)+log g+1/2-g)/g. Now log v >=(t^2/8)log(1-1/t^2)>=-9/64, by log(1-x)>=-x/(1-x) and t>=3. The function log g-g decreases for g>=1, so log g-g>=log(1.13)-1.13>=13/113-113/100. Together with log 2>0.69, the numerator is >0.69-9/64+0.5+13/113-113/100>0. No floating-point assumption is needed. This establishes the source's full Theorem 1 and thus the asserted original order.

## Strengthened reading of the earlier sharp remark

There is a direct uniform proof of the earlier stated upper sharp limit from the same scalar reduction, without relying on the abbreviated weights argument of Remark 1. Fix any 0<theta<4 log 2 and allow all integers l<=theta t^2 as t->infinity. Then g->1 and log v >=(theta t^2/4)log(1-1/t^2)->-theta/4. The branch y>=1/(2g) remains valid for every l. In the branch y<1/(2g), choose a fixed large M with exp(-M)<(log 2-theta/4)/4. If l<=Mt, then v->1 uniformly and the global minimum (1+log(2vg))/g ->1+log 2, strictly larger than 1+1/(2g). If l>Mt, then y<=exp(-M) and the minimum has uniform liminf >=1+log 2-theta/4>1+exp(-M). Thus all m sufficiently large and all l<=theta(m-1)^2 satisfy list-count equality. In particular for each l large every m>=1+ceil(sqrt(l/theta)) satisfies it. Let theta approach 4 log 2 from below.

For completeness the standard four-list construction shows the matching lower sharp constant. Let the common palette have size m-2 and let each exclusive center pair have size two. Use the four lists consisting of the common palette and one color from each exclusive side, with multiplicities differing by at most one. For l/t^2 tending to a constant theta>4 log 2, every exclusive pair weight tends to exp(-theta/4); every off-diagonal pair involving a common color is O(exp(-l/(2t))) and their total is o(1) even after multiplication by m^2. The normalized ordinary count is m+o(1), while this assignment contributes m-2+4 exp(-theta/4)+o(1)<m for sufficiently large m. Taking m-1 asymptotic to sqrt(l/theta) and theta down to 4 log 2 proves the lower limit.

Hence the prior PDF not only states the sharp limit; its explicitly established reduction supports it by this short uniform argument. The later candidate's proof can remain useful as an independent derivation, but neither the original Theta order nor first public sharp-limit statement should increase the swarm's original-problem count. The later exact three-integer localization and finite templates are genuinely stronger in a different finite sense and need their own novelty/review gate.

## Verdict for synthesis

Mark the original K_{2,n} square-root threshold conjecture **resolved by dated prior public work**, not a new swarm solution. Separate the prior sharp-limit *statement* and uncertified remark from the rigor of our independent sharp proof; no priority for first public sharp-limit statement. Formal certification of the earlier packet was not independently replayed and is not required for this analytical priority decision. Do not remove the independent proofs or the exact finite localization companion. The distinct monotonicity-in-n Conjecture 8 is not resolved by the earlier source.
