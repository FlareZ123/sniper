# Skew-row small-ball recurrence, sharp exponents, and parity imbalance

Agent 20, 2026-12-12 UTC. Author-level new partial theorem on Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1, §9.1). The source is the fixed-odd-m limiting density conjecture, not a no-error finite bound for n≥m. This is a genuine all-kernel strengthening of A88's one-row small-ball and logarithmic three-factor mixing estimates, not a resolution of the original. Scoped literature search (2026-12-12, source/indexed §9.1 and skew-kernel/XOR concentration queries) found no matching higher-row recurrence; independent review and external novelty remain pending.

## 1. Uniform small-ball theorem

Let (X,μ) be a probability space and s:X²→[-1,1] measurable, antisymmetric almost everywhere. For t≥0, iid labels x_1,...,x_t and any measurable target g:X→[-1,1], put

    D_t(g;x) = (1/2) ∫ [1 - g(y) prod_(i=1)^t s(x_i,y)] dμ(y),
    M_t(ε) = sup_g Pr(D_t(g;x) ≤ ε).

Thus D_t is an expected disagreement probability; it is defined also for fractional targets and stochastic kernels. Empty products are 1. For ε∈[0,1] and r=ceil(t/2),

    M_t(ε) ≤ min(1, (4ε)^r (2r-1)!!).                 (1)

Here (-1)!!=1. The exponent r is sharp even for deterministic kernels and constant targets.

Proof. Conditioning on a first row replaces g by g(y)s(x_1,y), still in [-1,1]. Consequently M_t≤M_(t-1). The key additional inequality for every odd t is

    M_t(ε) ≤ 4 t ε M_(t-1)(ε).                       (2)

Fix g, let A={x:D_t(g;x)≤ε}, and a=Pr(A). Take two independent t-tuples x,y, each iid μ, and attach independent target signs G_i,H_j with conditional means g(x_i),g(y_j), respectively. Independently of these signs given labels, draw the t² cross-edge signs S_ij with mean s(x_i,y_j); their reverse signs are -S_ij. This uses exactly the standard independent-edge sampling from the tournament kernel (and works with atoms, including s(x,x)=0). For each j, call the column wrong if prod_i S_ij ≠ H_j; for each i, call the reverse row wrong if prod_j(-S_ij) ≠ G_i.

For odd t, the product of all column signs equals minus the product of all reverse row signs. If all 2t tests pass, necessarily prod_i G_i = -prod_j H_j. On A_x,A_y the two products of target signs are independent identically distributed (their means may be arbitrary); the probability of equality is at least 1/2. Hence

    a²/2 ≤ Pr(A_x,A_y, at least one test wrong).

Bound a fixed wrong-column term. For fixed x∈A and fixed y_j=z, the conditional probability of A_y is ≤M_(t-1)(ε), since g is replaced by g·s(z,·). The event A_y depends only on labels, not on the independent marks G,H or cross edges. The wrong-column probability, conditional on x and z, is [1-g(z) prod_i s(x_i,z)]/2. Integrating z and x yields

    Pr(A_x,A_y, column j wrong) ≤ a ε M_(t-1)(ε).

Exactly the same argument applies to a reverse row using antisymmetry. The union bound gives a²/2≤2t a ε M_(t-1); if a=0 there is nothing to divide, otherwise divide by a/2. This proves (2) uniformly over all g. Combining the odd steps 1,3,...,2r-1 with intervening monotone even steps proves (1).

Important: one must NOT condition the target marks on their equal product before estimating the wrong-column probability. The equality event is used only to establish the lower bound a²/2. The upper bound drops this event, leaving independent marks. This is why the proof works for arbitrary fractional g rather than just sign-valued g.

### Sharp exponent

For the transitive kernel s(x,y)=sign(y-x) on [0,1] and g=1, sort t iid uniforms. The product of row signs alternates on the t+1 spacings between 0, the order statistics, and 1, with exactly r=ceil(t/2) negative spacings. The spacings are uniform on the t-dimensional simplex (the sorted sample has density t!), so their negative-spacing sum D_t has Beta(r,t+1-r) density for t≥1. For fixed t the integral from 0 to ε is asymptotic to binom(t,r) ε^r as ε↓0 (density t!/[ (r-1)!(t-r)! ] u^(r-1)(1-u)^(t-r)). Thus no larger exponent than r is uniform. The double-factorial coefficient in (1) is not asserted sharp.

## 2. Factorial cut-moment bound

Write C_t(x)=∫prod_i s(x_i,y)dμ(y). Use g=+1 and -1 in (1) with ε=δ/2. For t≥1, r=ceil(t/2),

    Pr(|C_t| ≥ 1-δ) ≤ min(1, 2 (2r)! δ^r/r!), 0≤δ≤1.

The exact identity 2^r (2r-1)!! r!=(2r)! was used. For L≥1, layer cake and the integer beta integral give

    E|C_t|^L ≤ 2 (2r)! L!/(L+r)!.                  (3)

Indeed L∫_0^1 x^(L-1)(1-x)^r dx = L! r!/(L+r)!, by r integrations by parts. The right side may exceed one; retain min with one. Also retain A88's 4/(max(t,L)+1) universal bound on the signed cut moment. Define I(k,l)=∫prod_(i≤k,j≤l)s(x_i,y_j)dμ^(k+l). Conditioning on either side, and using antisymmetry on transposition, proves

    |I(k,l)| ≤ min(1, 2(2ceil(k/2))! l!/(l+ceil(k/2))!,
                       2(2ceil(l/2))! k!/(k+ceil(l/2))!)  (k,l≥1).    (4)

In particular for even k=2j, the new bound is 2(2j)! l!/(l+j)!, which is O_j(l^-j). For odd fixed l, the new bound is O_l(k^-ceil(l/2)). These are genuinely stronger near the ends than the O(1/max(k,l)) estimate. The transitive example's beta densities also give the same order of the absolute moments in (3) for fixed t and L→∞. For a fixed odd t and even L, these are the actual cut moments; for even t and odd L the positive tail has exponent r and the negative tail exponent r+1, so the signed moments have the same order.

## 3. Uniform exponential tails for scaled parity imbalance

For any m≥1 sample a tournament from s (conditional independent orientations). Let Y_i=(-1)^(d_i) where d_i is indegree, and Z=sum_i Y_i. The overall constant sign shift used in A88's odd-m normalized word leaves |Z| unchanged. For an even subset U of size 2j, its parity character has expectation (-1)^j I(2j,m-2j), up to a row-orientation convention irrelevant since 2j is even. This follows by cancellation of internal edges in the product and the sign (-1)^binom(2j,2)=(-1)^j. For j=0 the expectation is 1. For l=m-2j=0 the empty cut equals 1 and (3)'s bound 2(2j)!/j!≥1 still holds.

Consequently, expanding cosh(tZ) as the even part of prod_i(cosh t+Y_i sinh t), then taking absolute values,

    E cosh(t Z) ≤ cosh(t)^m [1 + sum_(j≥1, 2j≤m)
                                    binom(m,2j)|I(2j,m-2j)| tanh(t)^(2j)].

By (4) the product of the binomial coefficient and cut-moment bound simplifies EXACTLY to 2m!/(m-j)! ≤ 2m^j. For m tanh²(t)<1,

    E cosh(tZ) ≤ exp(mt²/2) (1 + m tanh²(t))/(1 - m tanh²(t)).        (5)

Here cosh(t)≤exp(t²/2), e.g. by integrating tanh(t)≤t for t≥0 and evenness. Choose t=1/(2√m), using |tanh t|≤|t|. For all u≥0,

    Pr(|Z|≥u√m) ≤ (10/3)e^(1/8) exp(-u/2).             (6)

Indeed cosh(t Z)≥e^(t|Z|)/2. This applies uniformly to every tournament kernel, including m-dependent deterministic kernels, and even m. It strictly strengthens the earlier variance tail in the relevant growing central band. It is not a subgaussian claim. Equivalently all fixed even moments satisfy E|Z|^(2h)=O_h(m^h), and the scale √m has an absolute exponential moment bound.

## 4. Faster universal three-factor mixing

Use A88's [colored source bound and Fourier normalization](product-parity-mixing-agent88.md), whose exact predecessor is pinned in the commit. For odd m let E be the even word space, D=2^(m-1), P_W the law of the parity bits shifted by the forced common parity, and f_W=D P_W. For k=|x| the source colored EGF gives f_W(x)≤C sqrt((k+1)(m-k+1))≤C' m. Exchangeability also gives f_W(x)≤D/binom(m,k). On the central band |m-2k|≤√(m log m)/4, Stirling plus the Bernoulli relative entropy bound D_KL(k/m||1/2)≤(8/3)(k/m-1/2)² yields f_W(x)≤C'' m^(13/24), as in A88. On its complement (6) gives probability ≤C exp(-√log m/8). Parseval now yields the strengthened all-kernel bound

    sum_U |hat P_W(U)|² = E f_W(X)
        ≤ C m exp(-√log m/8),  m≥3 odd.                 (7)

Constants are absolute; the polynomial m^(13/24) can be absorbed into the displayed right side for all m≥3. A88's nontrivial-character bound max|hat P_W(U)|≤8/(m+2) follows already from its one-row lemma (or (2) at t=1). For independent sign-coordinate product of three arbitrary antisymmetric tournament kernels, the shifted parity law is their convolution on E. Fourier inversion and Cauchy–Schwarz yield

    max_(x∈E) |D (P_1*P_2*P_3)(x)-1| ≤ C exp(-√log m/8).            (8)

This replaces A88's O(1/log m) by a strictly faster universal decay rate, with arbitrary m-dependent factors. For an additional even number of independent factors, multiply the nontrivial-character bound by min(1,8/(m+2)) for each extra factor. Independence of the three coordinate spaces remains essential.

## 5. Formal evidence and frontier

[SkewRowSmallBall20.lean](SkewRowSmallBall20.lean), Lean 4.36.0-rc2 with Std, local exit 0 under --error=hasSorry. Exact local blob 20a4c51cde2a0ea7cf623b1b68d534382b1fa231. Seven named axiom reports, standard Lean axioms only: arbitrary-list xor mapping, complement, cross transposition, odd-cross opposition, impossibility of equal target products when all cross tests pass, denominator-cleared recurrence induction, and double-factorial identity. The probabilistic conditioning, real integration, beta asymptotics, cosh/Parseval bounds remain prose, not end-to-end formalized.

This resolves a concrete higher-order small-ball problem and supplies new universal Fourier/moment constraints beyond second moments and Fourier signs. It does NOT remove the √m loss for the extreme parity atom of a single unrestricted tournament kernel. In particular (6) is an exponential tail in |Z|/√m, not a relative estimate for the exponentially rare event Z=±m. Independent mathematical review and scoped priority requested. No new complete-original count.
