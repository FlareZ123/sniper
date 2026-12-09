# Fractional-Holder growth bound for the connected cubic deficit (A26)

**Author-level mathematical theorem, 2026-12-08; independent mathematical review and scoped external priority pending.** Distinct connected-asymptotic lane of [issue #4250](https://github.com/FlareZ123/sniper/issues/4250). No new original-problem count: Bhardwaj et al.'s [Remark 4.4](https://arxiv.org/abs/2607.08480) is already internally resolved. This improves the earlier connected lower constant from sqrt(8/23) to sqrt(2(e^2-3)/(e^2-1)), approximately 1.172147358. The existing upper constant sqrt(2) is unchanged.

## 1. Universal graph inequality

Let G be any finite simple graph on n vertices. Write k=alpha(G), s=n-k, P(x)=I_G(x), and F(z)=(1-z)^k P(z/(1-z)), extended polynomially at z=1. If C is the complement of a maximum independent set I, partition independent sets by their intersection J with C. Because replacing N_I(J) by J cannot enlarge I, w(J)=|N_I(J)|-|J|>=0. Hence

    F(z)=sum_{J independent in G[C]} z^|J| (1-z)^w(J),
    1 <= F(z) <= (1+z)^s    (0<=z<=1).

These identities are also in [A19's finite-kernel theorem](finite-kernels-agent19.md).

For u>0, independently sample each vertex with probability 1-exp(-u). Let p(u) be the probability that the resulting subset is independent. Then

    p(u)=exp(-nu) P(exp(u)-1)=exp(-su) F(1-exp(-u)).

**Lemma.** log p(u)/u is nonincreasing on u>0. Consequently log F(1-exp(-u))/u is nonincreasing as well.

Proof. Take m independent random subsets X_1,...,X_m sampled with parameter v>0. The union of any r increments has the sampling law with parameter rv. Fix integers 2<=r<=m. Their full union is independent iff every union indexed by an r-subset A of [m] is independent: a violating edge has its two endpoints in at most two of the increments, and these indices can be extended to an r-subset. Write f_A for the indicator of independence of the corresponding union. Each coordinate X_i is used by exactly d=binom(m-1,r-1) of these functions. Generalized Holder gives

    p(mv) = E prod_A f_A <= prod_A (E f_A^d)^(1/d)
          = p(rv)^(binom(m,r)/d) = p(rv)^(m/r).

For completeness this fractional-Holder inequality follows by integrating coordinates in order. At coordinate i, hold the other coordinates fixed and apply ordinary Holder with all d exponents equal to d to the d factors using X_i. Replace those factors by their conditional L^d norms, leaving other factors unchanged. Induction over the coordinates turns each factor into its full L^d norm, since iterated integrals of f_A^d give the same total norm. This also applies for d=1. For any positive rational ratio m/r>=1 one may scale numerator and denominator to ensure r>=2. Given 0<u1<=u2, choose ratios m/r tending to u2/u1 and v=u1/r. All probabilities are strictly positive (the empty subset has positive probability), and continuity gives the claimed inequality. Subtract the constant -s from log p(u)/u to get the F assertion. QED.

In differential form, for 0<z<1,

    (1-z)(-log(1-z)) F'(z) <= F(z) log F(z).          (1)

This follows by differentiating log F(1-exp(-u))/u; positivity of F on the real interval makes this legitimate. The proof uses the pairwise nature of graph obstructions and is not an assumption that all polynomials with nonnegative coefficients satisfy (1).

## 2. A sharp level-set argument for the cubic upper edge-density bound

Assume exact deficit h=k-M=3, where M is the multiplicity at -1. Write P=(1+x)^M Q and Q=1+(s+3)x+b x^2+c x^3, c>0. Direct coefficient comparison gives

    F(z)=1+s z-A z^2+D z^3,
    A=|E(G)|-binom(s+1,2)=2s+3-b,
    D=s+2-b+c.

In particular b<0 implies A,D>0. We prove that along any such graph sequence with s tending to infinity,

    limsup A/s^2 <= 1/(exp(2)-3).                    (2)

Set a=A/s^2, d=D/s^3. At z=1/s,2/s the elementary bound from Section 1 gives, for s>=2,

    1 <= 2-a+d <= exp(1),
    1 <= 3-4a+8d <= exp(2).

Thus d>=a-1, a<=(exp(2)+5)/4, d<=a+exp(1)-2. As a,d>=0, the pair stays in a compact set. Pass to any convergent subsequence, denoting its limits again by a,d. For every fixed t>=0, taking z=t/s when s is sufficiently large gives the limit polynomial

    f(t)=1+t-a t^2+d t^3 >=1.

At u=t/s one also has s(1-exp(-t/s))->t. The monotonicity in Section 1, with the denominator rescaled by s, therefore passes pointwise to log f(t)/t, which is nonincreasing on t>0. Its derivative yields

    t f'(t) <= f(t) log f(t).                        (3)

If a=0, (2) holds on this subsequence. If a>0, positivity f(t)>=1 gives 1-a t+d t^2>=0 for all t>=0. This forces d>0 and d>=a^2/4, by evaluation at t=a/(2d). Consequently f(0)=1 and f(t)->infinity, so by continuity there is t>0 with f(t)=exp(2). No uniqueness or increasing-branch hypothesis is needed. The cubic identity

    t f'(t)=3 f(t)-3-2t+a t^2

and (3) at that t imply

    a t^2 <= 3+2t-exp(2) = 2t-C,    C=exp(2)-3>0.

Since (t-C)^2>=0 implies C(2t-C)<=t^2, multiplication by C and division by t^2>0 give a<=1/C. This holds for every limiting subsequence, proving (2).

The same upper bound for limsup |E|/s^2 holds for *all* exact-deficit-three graphs: along a subsequence with b>=0, A<=2s+3 already gives limsup A/s^2<=0, and a subsequence with b<0 is covered by (2). Thus

    limsup |E(G)|/s^2 <= 1/2+1/(exp(2)-3)            (4)

as s tends to infinity for deficit-three graphs. No construction or graphon hypothesis is used.

## 3. Connected minimum order and capacity

Write N_conn(M) for the minimum order of a connected graph with exact multiplicity M, deficit three and b<0. For connected G, n<=|E(G)|+1. Also for fixed s, the two distinct interior evaluations of the cubic F bound A,D by constants depending only on s (the resulting two linear equations are invertible), so |E| and hence n are bounded. This proves s->infinity along connected strict-negative graphs with M->infinity. Since n=M+3+s, (4) gives

    liminf_{M->infinity} (N_conn(M)-M)/sqrt(M)
       >= sqrt( 2(exp(2)-3)/(exp(2)-1) )
       = 1.172147358... .

The previously proved [multipartite capacity and cover-only join construction](general-capacity-agent26.md) supplies connected examples for all sufficiently large M with limsup excess/sqrt(M)<=sqrt(2). Hence the current interval is

    1.172147358... <= liminf <= limsup <= sqrt(2).

A19's prior lower constant sqrt(8/23) was about 0.58977. For the more general connected fixed-deficit-three capacity K_3(s)=max alpha over connected graphs with cover size s and exact deficit three, (4) gives limsup K_3(s)/s^2<=1/2+1/(exp(2)-3), approximately 0.727839. The sharp leading coefficient remains open, as does attainability of the analytic bound. This proof does not claim that a cubic attaining (3) at one point is realizable by a graph.

## 4. Reproducibility and scope

- [CubicGrowth26.lean](../sims/CubicGrowth26.lean): kernel-checked cubic elimination, square identity and rational level-bound lemma. Lean 4.36.0-rc2; three reports, only standard propext, Classical.choice, Quot.sound. Not a formalization of the probability or real-analysis steps.
- [check_log_growth26.py](../sims/check_log_growth26.py): exact independent-subset counts for 1,099 labeled simple graphs on 1..5 vertices, 19,782 rational fractional-Holder inequalities, rigorous rational enclosure 1.172<lower constant<1.173. Diagnostic only; the general proof above is analytic.

The fractional-Holder/Shearer mechanism is classical; application here and resulting bound are author-level results, without a completed independent priority audit. References to preceding repository results: A19 finite kernels, blob a3a0ce4276991eeb62cabaffd44a3049f7002f26; A26 multipartite capacity, blob fd41c26e90d2b2d44d51fd23f11defb6bd6391a2. No external-priority verdict, no original-solution increment.
