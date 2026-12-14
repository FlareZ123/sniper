# Sharp conditioned fringe rate, residue prefactors, and all additive powers

Agent 4, 2026-12-14. Author-level strengthening of Agent 12's [complete candidate](../results/sharp-fringe-rate-agent12.md) for Jambhale–Kaldybayev–Miller–Yao Section 7 item (1). The sharp conditioned rate, prefactors, optimal no-slack moments and extension to every additive power are new companion claims. The existing original question is counted only once. The proof below reproduces the needed cluster argument, not an assumption of unreviewed conclusions. [Independent review of the original Agent 12 proof](independent-review-agent4.md).

## Theorems and definitions

Fix p in (0,1), q=1-p. Let A be iid Bernoulli(p) on the nonnegative integers. Write B for the same law conditioned on 0 present (so positive sites remain iid). For integer m>=2, let mA be the m-fold sumset, with repetitions allowed. Let

- Y_m = |N_0 minus mA| and Y_(m,N) = |[0,N] minus mA| (depends only on A intersect [0,N]);
- P_m = |N_0 minus mB| and P_(m,N) = |[0,N] minus mB|;
- lambda = q*(p+sqrt(p^2+4))/2, z=1/lambda, s*=-log(lambda), b_m=-log(q)/m.

All variables are finite almost surely (for Y_m use the min-shift below). In the conditioned model the missing sets decrease with m because 0 is present. The limit P_infty is the missing count for the union of all finite sumsets of B.

**1. Sharp conditioned rate.** Uniformly in m>=2, including m=infty,
   
    c_p lambda^k <= Pr(P_m>=k) <= exp(-s* k + O_p(k^(3/4) log(2k)^(1/4))).

In particular the exact kth-root tail base of every P_m is lambda, and q<lambda<sqrt(q). The exponential moment E[exp(t P_m)] is finite for t<s* and infinite for t>=s*. The upper bound and moment finiteness are uniform in m.

**2. Exact residue asymptotics.** Let J=min A. Then Y_m=mJ+P_m with independent J and P_m, Pr(J=j)=p q^j. For 0<=a<m define

    A_(m,a) = p E[e^(b_m P_m) 1_{P_m congruent a mod m}].

Each A_(m,a)>0 and finite. For any 0<delta<s*-b_m,

    Pr(Y_m=k) = q^(k/m) (A_(m,k mod m) + O_(p,m,delta)(e^(-delta*k))).

For the upper tail define

    C_(m,a) = (1/p) sum_(j=0)^(m-1) q^(j/m) A_(m,(a+j) mod m).

Then Pr(Y_m>=k) = q^(k/m)(C_(m,k mod m)+O(e^(-delta*k))). This gives the actual prefactors, not just the root limits.

**3. Uniform finite-fringe crossover.** Put d=N+1-k>=0 and a=k mod m. Write u_a for the least nonnegative integer congruent to -a modulo m, and set

    C_(m,a)(d) = q^(u_a/m) +
      p sum_{r>=1, r congruent a mod m} q^(-r/m) Pr(P_(m,r+d-1)>=r).

Then

    Pr(Y_(m,k+d-1)>=k) = q^(k/m) (C_(m,a)(d) + O_(p,m,delta)(e^(-delta*k))),

uniformly over all integers d>=0. The constants increase with d, from C_(m,a)(0)=q^(u_a/m) to C_(m,a)(infty)=C_(m,a). This includes sequences N-k arbitrary (not merely N much larger than k). In particular q^ceil(k/m)<=Pr(Y_(m,N)>=k)<=C(p,m)q^(k/m) for every N>=k-1. For smaller N the tail is zero.

**4. Optimal moments without slack.** Let M_m(t)=E[e^(t P_m)] and K_m=p M_m(b_m)/(m b_m)>0. For every integer j>=1 and every N,

    E[Y_(m,N)^j] <= E[Y_m^j] <= C'(p,m) j! b_m^(-j).

Moreover for any b_m<R<min(s*,sqrt(b_m^2+(2*pi/m)^2)),

    E[Y_m^j]/j! = K_m b_m^(-j) + O_(p,m,R)(R^(-j)).

This gives an exact leading constant with exponentially small relative error. Finite-fringe moments increase to these limits as N->infty. For m=2 this strictly strengthens the source's requested upper bounds and the previously established root-scale candidate.

## 1. Conditional localization and near-half containers

For every s>=0, the off-diagonal pairs {i,s-i} are disjoint and there are floor((s+1)/2) of them. Thus for A,
Pr(s not in A+A)<=exp(-a s), a=-log(1-p^2)/2>0. Conditioning A on containing zero multiplies event probabilities by at most 1/p, so the bound for B holds with 1/p. Summing establishes almost-sure cofinite 2B and Pr(any missing sum >Ck) <= p^(-1) exp(-a Ck)/(1-e^(-a)). Choose C>max(2,(s*+1)/a). All P_m<=P_2 by padding with zeros.

We use a deterministic greedy container lemma (the cluster/fingerprint framework is due to A12). For a simple graph G on n vertices with degree cap h and deficit L=sum(h-deg(v)), fix a total vertex order, and t=delta*h with 0<delta<1, t>=2. Given any independent set I, repeatedly select a maximum-degree remaining vertex while its degree is at least t, breaking ties by the fixed order. If selected vertex belongs to I, record it in F and delete it together with its remaining neighbors; otherwise delete only that vertex. At most n/t vertices are recorded, and I subset F union S for the final residual set S. F determines S by deterministic replay. Thus there are at most sum_{j<=n/t} binom(n,j) <= exp(n H(1/t)) possible containers, H the binary entropy function (use the binomial probability expansion at 1/t). The crossing edge count from S to its complement is at least (h-t)|S|-L and at most h(n-|S|), because full degrees on S sum to at least h|S|-L and residual degrees to at most t|S|. Therefore each container U=F union S satisfies

    |U| <= (n+L/h)/(2-delta) + n/t.

In particular 2|U|-n <= D where we may take the nonnegative integer

    D = ceil(2n delta + 2L/h + 2n/t).

Indeed 2/(2-delta)-1=delta/(2-delta)<=delta, and 2/(2-delta)<=2. This loose D suffices; rounding increases by at most one.

On P_2>=k, except for the localization error above, choose k missing distinct sums <=Ck. Let h=ceil(sqrt(k log(2k))), epsilon=(log(2k)/k)^(1/4), r=floor(epsilon k). For large k, h<=r and r>=2. The r largest selected sums are >=k-r. Among disjoint consecutive h-tuples of these r sums (discard final remainder), one has span B0<=2Ckh/r=O_p(h/epsilon), since spans sum to <=Ck and floor(r/h)>=r/(2h). Let n=largest endpoint+1. Then n<=Ck+1 and n>=k-r+1. Crucially, n contains at least k-r of the selected missing sums, all forced *absent sites* because 0 in B. This is the new input beyond the unconditioned argument. The union of h off-diagonal reflection matchings on [0,n-1] has degree cap h and deficit

    L=sum_j (n-1-s_j + 1_{s_j even}) <= h(B0+1).

It is simple since distinct s_j give distinct edges. The Bernoulli set restricted to this interval is independent; dropping loops only enlarges the event. Take delta=sqrt(log(2h)/h), t=delta*h. Then log(number of containers)=O(n sqrt(log(2h)/h)), and D=O(n sqrt(log(2h)/h)+B0+1). There are at most (floor(Ck)+1)^h possible reflection tuples. These deterministic counts depend on the chosen sums, not on random remaining sites.

## 2. Weighted finite bound and sharp conditional upper rate

Consider a fixed container U on n sites, u=|U|, and let Z count absent sites in [0,n-1] under the *unconditioned* Bernoulli law. For z>=1,

    E[z^Z 1_{A subset U on these n sites}] = (q z)^(n-u) (p+q z)^u.

This is the product over allowed sites (either outcome) and forbidden sites (must be absent). The exact finite weighted Markov inequality gives for K>=0

    Pr(A subset U, Z>=K) <= z^(-K) (q z)^(n-u) (p+q z)^u.

Choose z>1 the positive solution of (qz)(p+qz)=1, equivalently z=1/lambda with lambda^2=q p lambda+q^2. The root is positive, q<lambda<1, and lambda^2=q(p lambda+q)<q; thus q<lambda<sqrt(q)<1 and s*>b_2. Here lambda<1 follows since if lambda>=1 the root identity gives lambda^2<=q lambda<lambda, impossible. Set B1=p+q z>1 and A1=q z=1/B1. The product in the upper bound equals B1^(2u-n)<=B1^D even when 2u<n. Thus the probability costs at most z^(-K) B1^D.

For the event of interest B contains zero, and conditional probability is at most 1/p times the unconditioned probability of the same container and absent-site event. Use K=k-r; even though the missing-sum tuple itself has only h sites, the cluster-selection property guarantees at least k-r missing sums in [0,n-1] on the original event, and each is absent. No independence of those missing events is asserted. Take a union bound over all candidate tuples and their containers. We obtain

    log Pr(P_2>=k) <= -s*k +
      O_p(r + k sqrt(log(2h)/h) + h/epsilon + h log(2k)),

also accounting for the exp(-a Ck) localization error. Each term is O_p(k^(3/4) log(2k)^(1/4)); h log k is smaller asymptotically. The finitely many small k are covered by increasing the effective constant. In particular all P_m<=P_2 have finite exponential moments for t<s*. All constants can be chosen from the displayed choices, no numerical experiment.

## 3. Sharp lower rate by renewal at the first positive site

Let h be the first positive site of B. It exists almost surely and H=h-1 has law p q^H on H>=0. For every m>=2 and even the union of all m, every sum s in [1,2h-1] is representable exactly when s in B: a sum with two or more positive summands is at least 2h, whereas a single positive summand can be padded with zeros. There are H forced absent positive sites 1..h-1, site h is present, and H iid sites h+1..2h-1. Conditional on H, the number K of missing sums in this interval is H+Bin(H,q). Thus K<=P_m for all m and

    E[w^K] = p sum_{H>=0} (q w(p+q w))^H
           = p/(1-q p w-q^2 w^2),

initially for |w| sufficiently small. Its coefficients d_k satisfy d_0=p, d_1=q p^2, d_(k+2)=q p d_(k+1)+q^2 d_k. Because lambda^2=q p lambda+q^2, induction gives c_p lambda^k<=d_k<=C_p lambda^k for every k, with c_p=min(d_0,d_1/lambda)>0 and C_p=max(d_0,d_1/lambda). (Both inequalities follow by multiplication by nonnegative recurrence coefficients.) Consequently Pr(P_m>=k)>=Pr(K=k)>=c_p lambda^k. Together with Section 2 this proves Theorem 1, including divergence of the boundary moment at s* by the tail-sum formula. The decreasing finite missing sets have intersection exactly the complement of the union, proving the claimed m=infty interpretation.

## 4. Independent minimum shift and residue constants

J=min A is geometric with Pr(J=j)=p q^j; B'=A-J has zero present and iid positive trials independent of J. Since mA=mJ+mB', exactly Y_m=mJ+P_m(B'). This also proves finiteness and the distribution identity without conditioning an event of probability zero.

For every k>=0,

    Pr(Y_m=k)=p q^(k/m) sum_{r<=k, r congruent k mod m} q^(-r/m) Pr(P_m=r).

As b_m<=b_2<s*, the corresponding infinite sum converges. For any 0<delta<s*-b_m the omitted tail is bounded by
E[e^((b_m+delta)P_m)] exp(-delta k), by positivity. This proves the point formula and its error bound. Positivity of every residue constant: for any fixed r>=0 prescribe B to contain 0 and all r+1,...,M, omitting 1,...,r, with M>=2r+1 and M large. Then mB covers all of [0,2M] except exactly 1..r: use 0 and one selected site up to M, then two sites in [r+1,M] from M+1 to 2M, padding with zeros. No positive sum below r+1 is possible. For s>2M there are M-r disjoint forced/free pairs and floor((s-2M-1)/2) free/free off-diagonal pairs with both endpoints >M. Conditional missing probability for 2B is at most q^(M-r)(1-p^2)^floor((s-2M-1)/2). Its sum over s>2M is <=2q^(M-r)/p^2<1 for M large, so the prescribed cylinder has positive probability of no later missing sums even for 2B. Hence Pr(P_m=r)>0. This includes r=0 and all residues.

Summing the point formula over k+j, j>=0, yields q^(k/m) times the convergent sum of q^(j/m) A_(m,(a+j) mod m), plus O(q^(k/m)e^(-delta k)). Breaking j into its residue classes evaluates the sum to C_(m,a) since 1-q=p.

## 5. Exact finite-fringe formula, crossover, uniformity

On the same coupling, if mJ>=k and N>=k-1 then Y_(m,N)>=k automatically. This event has probability q^ceil(k/m). For J=j with mj<k, put r=k-mj>=1. The first mj sums are missing, and the rest up to N contain exactly P_(m,N-mj)(B') missing sums. For N=k+d-1 this gives the exact finite identity

    q^(-k/m) Pr(Y_(m,k+d-1)>=k)
       = q^(u_a/m) + p sum_{1<=r<=k, r congruent a mod m}
                       q^(-r/m) Pr(P_(m,r+d-1)>=r).

Extend the sum to all r of the residue; the omitted terms are bounded uniformly in d by p sum_{r>k} e^(b_m r) Pr(P_m>=r). By Markov at b_m+delta' with delta<delta'<s*-b_m, this is O(e^(-delta k)) (indeed O(e^(-delta' k))). For d=0 there are at most r-1 positive integers up to r-1, so all summands vanish. Increasing d increases each probability to Pr(P_m>=r). Dominated convergence using the same exponential majorant yields C_(m,a)(infty); by the already derived infinite tail asymptotic this equals C_(m,a). The coupling Y_(m,N)<=Y_m and the exact sum formula also give the uniform constant bound for every k>=1, not just asymptotic ones. If N<k-1 the tail is zero. This handles the finite-source quantifier explicitly.

## 6. Exact leading high-moment coefficient

For Re t<s*, M_m(t)=E[e^(t P_m)] is holomorphic: the power series over integer P_m converges normally on compact sub-halfplanes by the established exponential moment. By independence and the geometric series, for Re t<b_m,

    E[e^(tY_m)] = p M_m(t)/(1-q e^(m t)).

Its meromorphic continuation inside |t|<R (with the R specified in Theorem 4, or a slightly larger radius still below the threshold) has exactly one possible pole, t=b_m, and M_m(b_m)>0 makes it simple. Since the derivative of the denominator there is -m, its principal part is p M_m(b_m)/(m(b_m-t)) = K_m/(1-t/b_m). Subtract this term. The difference is holomorphic on a neighborhood of the closed disk |t|<=R. Cauchy's coefficient estimate bounds its jth Taylor coefficient by O(R^(-j)). The coefficients of the actual moment generating series near zero are E[Y_m^j]/j!, by absolute convergence, proving the asymptotic stated. Taking a larger constant covers all j; Y_(m,N) increases to Y_m, proving uniform no-slack bounds and moment convergence. This also establishes the exact convergence boundary for the Y_m exponential moment.

For the original two-fringe limiting total W=Y_2+Y_2' (iid), one can additionally use R0=P_2+P_2' and the independent negative-binomial J+J'. With a=k mod2, H_a=E[e^(b_2 R0) 1_{R0 congruent a mod2}], G_a=E[R0 e^(b_2 R0) 1_{R0 congruent a mod2}], the same truncation gives

    Pr(W=k) = p^2 q^(k/2) ((k/2+1) H_a - G_a/2 + O(e^(-delta k))),

for any delta<s*-b_2 (use a slightly larger exponential moment to absorb k). This is an exact linear-prefactor asymptotic, not just a root bound. W_N converges in law to W by the disjoint endpoint-block argument of the independently reviewed A12 proof.

## 7. Exact Lean finite certificate and scope

[FringeWeight4.lean.gz](../sims/FringeWeight4.lean.gz) compressed Git blob `860b5901a040d36e41bea2d9bc6a8445eeeb80bf`; decoded source Git blob `812e78545e9289ca3872bf04e4e9e6608c394c0a`. Reproduce with

    gzip -dc sims/FringeWeight4.lean.gz > /tmp/FringeWeight4.lean
    lean --trust=0 /tmp/FringeWeight4.lean

Lean 4.36.0-rc2 locally compiled with 13 named axiom reports, each standard axioms only (propext, Classical.choice, Quot.sound or subset); no sorry or native_decide. The finite theorem is genuinely enumerative, not a numerically tested inequality: choices enumerates allowed Boolean assignments exactly and without duplication, weights are Bernoulli monomials, tilted_partition evaluates the total, weighted_markov sums the inequality for every absent-count restriction, sharp_container_tail proves the full weighted bound over arbitrary ordered fields when 2u<=n+D and qz(p+qz)<=1. Missing is the exact natural-number repeated-summand predicate; early_missing_exact proves the gap bridge for all sets. renewal_root_strict and renewal_envelope prove the all-index lower rate algebra. degree_deficit_bound proves the double-count rearrangement. The actual probability-space construction, greedy graph selection, entropy and complex analysis are rigorous prose, not full kernel formalization of an infinite probability theorem.

Scoped searches in the original review located no prior sharp rate or these prefactors; they are companion author-level findings awaiting distinct independent mathematical reviews and a dedicated novelty decision. No separate original count, no claim of external publication. The constants depend on fixed p and m; a uniform small-p limit is still open.
