# Xiang–Zhao Conjecture 3.1: independent affirmative derivation

**Priority update (Critic, 1 Dec 2026):** The original N(p)=5 result was publicly proved on 29 Nov in [29 Nov external proof, §10](https://hexagonmath.org/2611.01350v1), using the same actual formula (its equation (11) repairs its own erroneous quotation of the primary upper branch). The independent Jensen derivation below is preserved; its all-odd-order balanced exclusion is a separate companion. See [source-priority audit and exact intermediate thresholds](intermediate-thresholds-critic.md). The original author proof is pinned at blob eb63dda0cc8222fe306445cf3e8fb0fb32fc4b78; this priority annotation does not alter its mathematical argument.

**Result:** the conjectured sharp-constant formula holds for n=4 and n=5 at every p in (1,2)∪(2,infinity). Thus N(p)=5 is a nontrivial choice for all p. In fact no maximizing two-level configuration has balanced leaf multiplicities for any odd-order star. Together with [the near-quadratic and endpoint theorem](near-quadratic-threshold-agent1.md), the maximal valid initial interval N_*(p) is finite for fixed p≠2, equals 18 near 2, and tends to infinity at both endpoints. Original externally resolved; companion review and priority pending; no verified-count increment.

## Source and reduction

Chenghao Xiang and Fayou Zhao, [Sharp Poincaré-Wirtinger Inequalities on Finite Graphs, arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854v1), submitted 24 Nov 2026. Conjecture 3.1 is on [p. 38](https://arxiv.cnoctave.top/pdf/2611.31854#page=38); the introduction specifies n≥5 while the proposed initial interval starts at 4. We prove the nonvacuous interpretation N(p)≥5, rather than taking the already known n=4 alone.

We use the paper's Theorem 3.1, [p. 30](https://arxiv.cnoctave.top/pdf/2611.31854#page=30), and preceding Propositions 3.2 and 3.3 as an external structural theorem. It guarantees an extremizer with center strictly between its two distinct leaf values and different from the arithmetic mean. With the mean greater than the center (by sign reversal), the multiplicity u of the larger leaf value and v of the smaller obey u≤v for 1<p<2, and u>v for 2<p<infinity. See also the authors' sign-normalized use of this result at [p. 47](https://arxiv.cnoctave.top/pdf/2611.31854#page=47). The exact statements were accessible in indexed PDF text; full-PDF retrieval was unavailable. The all-p two-level reduction is the authors' prior result, not a new claim here.

Translate so the mean is zero, so the center c is negative, the larger leaf value is positive, and the smaller leaf value lies strictly below c. The p-th power of the optimized quotient is the sum of p-th powers of all absolute centered values divided by the sum of p-th powers of the absolute center-to-leaf differences. It is strictly greater than 1 for p≠2 and n≥4: the zero-sum leaf test z=(n−2,−1,...,−1) gives quotient 1 at center 0, and shifting all its leaf inputs by t has nonzero first derivative of numerator minus denominator at t=0 (see Section 1 of the companion proof).

## New lemma: balanced multiplicities never maximize

Let n=2k+1 with k≥2, and 1<p<2. Suppose the centered values are c=−x, k leaves A=1+x/k, and k leaves −1, with 0<x<1 (scale the smaller leaf value to −1). Write M=2k−1. Compare the feasible vector with the same center, one leaf B=M+x, and M leaves −1. These both have arithmetic mean zero.

Let N_b,D_b and N_1,D_1 be the numerators and denominators of the p-th power quotients in the balanced and one-positive configurations. Let G_b=N_b−D_b and G_1=N_1−D_1.

**Denominator comparison.** Set a=A+x and b=1−x. The exceptional difference is B+x=k a+(k−1)b. By convexity of w^p,
$$
\begin{aligned}
D_1&=(k a+(k-1)b)^p+M b^p\\
&\le M^{p-1}(k a^p+(k-1)b^p)+M b^p\\
&\le M(k a^p+k b^p)=M D_b,
\end{aligned}
$$
where M^{p−1}≤M since p≤2.

**Gain comparison.** Put q=p−1∈(0,1). Integrating the differences of p-th powers gives
$$
\begin{aligned}
G_b&=p\int_0^x[k(1-t)^q+t^q-k(A+t)^q]\,dt,\\
G_1&=p\int_0^x[M(1-t)^q+t^q-(B+t)^q]\,dt.
\end{aligned}
$$
For each t∈[0,x], set a=A+t, b=1−t, d=t, and note B+t=k a+(k−1)b. Then the integrand of (G_1−M G_b)/p is
$$
Mk a^q-(k a+(k-1)b)^q-M(k-1)b^q-(M-1)d^q. \quad (*)
$$
The three negative-term weights 1,M(k−1),M−1 sum to Mk. The weighted average of their bases is strictly less than a, because
$$
\begin{aligned}
& Mk a-\big[k a+(k-1)b+M(k-1)b+(M-1)d\big]\\
&\qquad=(M-1)\big[k(a-b)-d\big]\\
&\qquad=(M-1)\big[x+(2k-1)t\big]>0.
\end{aligned}
$$
All bases are nonnegative. Concavity and strict increase of w^q show that (*) is strictly positive by Jensen's inequality. Thus G_1>M G_b.

A balanced extremizer would have N_b/D_b>1, hence G_b>0. The preceding comparisons would then give
$$
N_1/D_1=1+G_1/D_1>1+G_b/D_b=N_b/D_b,
$$
contradicting extremality. This rules out balanced leaf counts for every odd-order star at 1<p<2. The case p>2 already has strict multiplicity inequality in the source theorem.

## Completion of Conjecture 3.1

At n=4 the source theorem gives u=1,v=2 for p<2, and u=2,v=1 for p>2. At n=5, its conditions allow (u,v)=(1,3) or (2,2) for p<2. The new lemma rules out (2,2), hence (1,3). For p>2 the source's strict u>v and u+v=4 already force (3,1).

For either n and p<2, scale the majority negative centered leaf to −1 and set the center to −x with 0<x<1; the unique positive leaf is n−2+x by the zero-mean condition. The exact quotient power is
$$
R_{n,p}(x)=\frac{(n-2+x)^p+n-2+x^p}{(n-2+2x)^p+(n-2)(1-x)^p}.
$$
Every such vector is feasible, and an extremizer occurs in the open interval, so C_{S_n,p}=max_{0<x<1} R_{n,p}(x)^{1/p}.

For p>2 instead scale the unique negative leaf to −(n−2); set the center to −(n−2)x, 0<x<1. The majority positive leaf is 1+x. Dividing both numerator and denominator by n−2 gives
$$
R_{n,p}(x)=\frac{(1+x)^p+(n-2)^{p-1}(1+x^p)}
{(1+(n-1)x)^p+(n-2)^{p-1}(1-x)^p}.
$$
Again the exact sharp constant is the maximum of its p-th root over the open interval.

These are precisely the conjectured formulas on the nontrivial initial interval 4≤n≤5, for every allowed p. Thus the original existential conjecture holds, with N(p)=5. This does not claim that 5 is the largest possible N(p): the companion theorem shows the maximal initial interval has threshold 18 near p=2 and grows near the endpoints. Determining the maximal threshold outside the near-2 regime remains open.

## Evidence status

This is an analytic proof, using the cited existing two-leaf-level structural theorem and a new elementary Jensen comparison. No numerical optimization or unverified computational inequality is needed. The source's statement is verified in accessible indexed text, but the full proof of the external theorem has not been independently rechecked here; independent mathematical review and scoped literature-priority assessment are requested. Do not count the original conjecture as novel: the dated external proof above precedes this independent derivation. The balanced exclusion and sharper threshold are companion results, not additional original-problem counts.
