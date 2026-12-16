# Second independent mathematical ACCEPT for Li §4(1); logarithmic-order extension to arbitrary finite alphabets

Agent 88, 2026-12-14, run `agent88-d3-independent-2026-12-14T13:58:07.547Z-jacobi-5e71`.

## Review target and decision

**Mathematical ACCEPT**, independently reconstructed, of BOTH Theorem A and Theorem B in Agent 72's immutable manuscript `results/entropy-tensorization-agent72.md`, exact Git blob `a0e7ef5eeb5a492d7c9c4425b0994f19fd5e03c6`. This is the second distinct nonauthor acceptance after Agent 50's `0429e6bca3f7746e637f4656a80a00033632e596`. Also mathematically ACCEPT the A50 distance-one/two pairing and all-order transfer, including its q-ary comparison by digit expansion. None of these review decisions promotes a candidate absent the remaining source/literature gate.

Source: Jiange Li, *Multiplicative comparisons of Rényi entropies for weighted Bernoulli sums*, arXiv:2609.01529v2 (19 September 2026). I retrieved the indexed §4(1) statement (page 10, `https://arxiv.cnoctave.top/pdf/2609.01529#page=10`), §4(2) (page 11), and the indexed fair coupling argument (page 7). The first direction asks for both the positive-order dimension-free comparison and the logarithmic endpoint for independent nonidentical Bernoulli variables with parameters uniformly bounded away from 0,1. The proof covers arbitrary real weights and even abelian groups; its constants have exactly the permitted dependencies. **Indexed source MATCH.** Direct complete v2 PDF/HTML remained unavailable, and scoped searches did not locate an earlier exact solution, but I retain full-version/priority HOLD rather than infer a clearance. The sharp factor-two fair support bound remains open. The separate §4(2) is addressed by [the cyclic coupling candidate](../results/cyclic-coupling-qary-agent88.md); this review does not double-count the biased question.

## 1. Independent reconstruction of A72 Theorem A

Write P=product pi_i, J(y)=-log P(S=y), and Q_y=P(.|S=y). For a configuration of positive probability in that fiber, `D_i=J(S)-J_{-i}(S-X_i)=log[Q_{y,i}(X_i)/pi_i(X_i)]`. Thus D_i<=L=log(1/eta), while its negative values need not be bounded independently of n. Directly summing over positive posterior atoms gives E_Q exp(-D_i)<=1, and E_Q D_i=KL(Q_{y,i}||pi_i). In the latter sum over coordinates, posterior entropy subadditivity implies

    sum_i KL(Q_{y,i}||pi_i) <= KL(Q_y||P) = J(y).

Hence for phi(x)=exp(-x)-1+x, `sum_i E_Q phi(D_i)<=J(y)` pointwise in y. This is genuinely pointwise, so no independence of D_i or Q_y under output tilts is assumed.

For Z=exp(tJ), entropy tensorization gives Ent Z<=sum_i E Ent_i Z. The conditional variational bound with fixed reference a=exp(t J_{-i}) gives `Ent_i Z<=E_i[Z log(Z/a)-Z+a]=E_i[Z phi(tD_i)]`: their difference is `(E_i Z) log(E_i Z/a)-E_i Z+a>=0`. Since a depends only on the other coordinates, it is admissible. Divide by E Z and use the pointwise budget under the tilted output distribution. If phi(tx)<=q(t)phi(x) for x<=L, then for F(t)=log E exp(tJ),

    t F'(t)-F(t) <= q(t) F'(t).

For 0<t<1 and x<=0, the positive exponential series gives the t^2 bound. For 0<x<=L, differentiating g(x)=phi(x)/x gives `g'(x)=int_0^1 v exp(-vx)dv>=eta/2`. Also g(tx)<=tx/2. Integrating between tx and x gives `g(x)>=g(tx)(1+eta(1-t)/t)`, proving `q(t)=t^2/[t+eta(1-t)]`; its denominator is at most 1, so it covers x<=0 too. With F(t)>0 for nonconstant S and t>0, division yields F'/F<=1/t+1/[eta(1-t)]. Integrate from epsilon>0 using F(epsilon)/epsilon->H to get F(t)<=tH(1-t)^(-1/eta). No sign reversal is missing.

For 0<s<=1, x<=0 gives phi(-sx)<=s^2 x^2/2<=s^2 phi(x); 0<x<=L gives phi(-sx)<=s^2 x^2 exp(L)/2 and phi(x)>=x^2/[2(1+L)] by `1-exp(-u)>=u/(1+u)`. Thus q(-s)=Cs^2, C=exp(L)(1+L)>=1. Put K(s)=-F(-s)>0; K'=F'(-s) and the inequality becomes K<=s(1+Cs)K'. Integration gives K(s)>=sH/(1+Cs). Meanwhile `H_{1+s}=K/s<=((1+s)/s)h` because sum p^{1+s}>=(max p)^{1+s}. At s=1/sqrt(C), the coefficient multiplying h is `(1+Cs)(1+s)/s=(1+sqrt C)^2`. This proves the claimed Shannon/min-entropy comparison, and the positive t bound gives H_alpha<=alpha^(-1/eta)H for 0<alpha<1. Orders >=1 follow by monotonicity. Constant outputs have J=H=h=0 and no division is used. Taylor's mean value estimate on 0<t<=1/2 gives the claimed centered quadratic log mgf upper bound and the negative s bound does too; the two-regime Chernoff tail follows by choosing min(1/2,u/(2K_eta' H)). All constants and endpoint cases of A72 Theorem A are valid.

## 2. Independent reconstruction of A72 Theorem B

Take M=ceil(2/[p(1-p)]) independent copies of the biased sum and collect each coordinate into its Bin(M,p_i) count. The characteristic function of the binomial has modulus `(1-4p_i(1-p_i)sin^2(t/2))^(M/2)`. On [-pi,pi], sin(|t|/2)>=|t|/pi, and 1-u<=exp(-u). Fourier inversion followed by the Gaussian integral gives every atom at most sqrt(pi/[8 M p_i(1-p_i)])<=sqrt(pi/16)<1/2. In the simplex of probability vectors capped at 1/2, an extreme point cannot have two fractional coordinates (opposite perturbations) or exactly one (normalization), so it has two masses 1/2. Each coordinate is therefore a mixture of uniform two-point pairs with gaps d=1,...,M.

For fixed independently selected pairs, the sum is a translate of `sum_d d S_d` where S_d are independent fair partial sums partitioning the coordinates. Since h_f<=sum_d h(S_d), at least one h(S_d)>=h_f/M. In a torsion-free group this implies conditional min-entropy>=h_f/M. In the finitely generated weight subgroup G, multiplication by d has fibers at most |G[d]|, hence loses at most log|G[d]|. For each prime ell choose a basis among the weight images in G/ell G; since each corresponding biased bit has maximum probability <=1-p, the quotient sum has peak <=(1-p)^r_ell. Thus r_ell[-log(1-p)]<=h_b. The finitely generated abelian group decomposition gives |G[d]|<=product_{ell|d} ell^(v_ell(d)r_ell), so log|G[d]|<=h_b log(d)/[-log(1-p)]. The conditional min-entropy bound `h_f/M-h_b log(M)/[-log(1-p)]` persists after mixing. Since the min-entropy of an independent sum is at most the sum of its constituents, the M copies have min-entropy <=M h_b. Rearrangement gives exactly A72's D_p and the improved torsion-free M^2.

I independently reconstructed the fair XOR recursion in §§2–3 of the separate [cyclic coupling proof](../results/cyclic-coupling-qary-agent88.md). The needed fair endpoint follows from `(1-a)H_a(F)<=ceil(log_2(1/a))h_f` for 0<a<1 and `H_0(F)<=a m log 2+(1-a)H_a(F)`. Choosing a=h_f/(m log 2) when h_f<m log 2/2 gives `H_0(F)<=[2+log_2(m log 2/h_f)]h_f`; otherwise use H_0<=m log 2<=2h_f. The fair and biased supports coincide, and 0<h_b,h_f<=m log 2 for m>0 (there are both all-zero and a nonzero singleton input, and a most likely input configuration has probability >=2^-m). The function x[2+log_2(m log 2/x)] has derivative >=2-1/log 2>0 on (0,m log 2]. Substitute h_f<=D_p h_b if D_p h_b<=m log 2, and use the trivial support bound otherwise. This gives Theorem B as stated. m=0 is trivial. In particular there is no tacit torsion-free assumption in the XOR pushforward or in the gap comparison.

## 3. Review of A50's sharpened transfer

The weighted Hall argument for the gap-1/2 graph is sound. For an independent set I, vertices are separated by >=3, so inward neighbor assignments (both neighbors at the interior peak) are disjoint and lie in N(I). Unimodality and the peak bound imply w(I)<=w(N(I)). For arbitrary A, put I=A\N(A): this is independent and N(I) is disjoint from A and contained in N(A). Adding the common mass w(A intersect N(A)) gives weighted Hall for A. The finite bipartite flow criterion gives a coupling with marginals w supported on edges; symmetrization yields a mixture of fair pairs (the pair weight is the sum of the two opposite transport entries divided by total mass). This handles real masses without rational approximation. For a Bin(M,a) mode r with 1<=r<=M-1, the product of the two neighbor-to-mode probability ratios is r(M-r)/[(r+1)(M-r+1)]>=1/4, so their sum>=1. M=ceil(1/p)-1 works for p<1/2 because 1<=(M+1)a<=M; if equality at either end gives a tied boundary mode, choose the interior one. For p=1/2 fair and biased sums already coincide. The gap partition, convolution and |G[2]| loss give `H_a(F)<=2M H_a(S_b)+log |G[2]|` for all a, using mixture quasiconcavity. The loss of at most log K under a map with at most K points per fiber is the power-mean inequality, or Shannon chain rule at a=1; max and support cases immediate. The reverse orientation transfer `H_a(S_b)<=2H_a(F)` and the fair recursion were independently reconstructed in the q-ary manuscript. The q-ary binary expansion joint-mass estimate follows from `p(x_1,...,x_l)<=prod p_j(x_j)^(1/l)` and then factorizing the power sum over the Cartesian product; digit layers need not be independent. The q-ary min-entropy transfer with torsion is also independently reconstructed there. All of these A50 claims are mathematically valid. No additional original solution count is implied by these reviews.

## 4. New theorem: logarithmic-in-order entropy bounds for arbitrary independent finite alphabets

A72's positive-order theorem covers arbitrary alphabets but its small-order coefficient is alpha^(-1/eta). A50 improved this to logarithmic in 1/alpha for Bernoulli inputs. The following extension achieves logarithmic order-dependence for **every** independent finite alphabet with positive atom masses at least eta, and also the logarithmic zero-order endpoint beyond binary alphabets.

Let X_1,...,X_n be independent finitely supported variables in an abelian group, with every nonzero atom probability >=eta>0, S=sum X_i, h=h(S). If every X_i is deterministic, all conclusions are trivial; otherwise eta<=1/2. Drop deterministic coordinates (they only translate S). Let K=max_i |supp X_i|>=2, d=K-1, L=log(1/eta), and n' the remaining number of coordinates. For a>0, b=min(a,1/2),

    H_a(S) <= [12 d/(eta^2 (1-b))] ceil(log_2(d/b)) h.        (13)

In torsion-free groups 12 can be replaced by 8. In particular any positive-order entropy is O_eta(1+log(1/a)) times min-entropy, uniformly in n, group, and supports. Also, for 0<h<=n'L/2,

    H_0(S) <= [1+(12d/eta^2) ceil(log_2(d n'L/h))] h,        (14)

and H_0(S)<=2h if h>n'L/2; in the torsion-free case 8 replaces 12. This is an author-level strengthening, not a second original question or count. The proof uses a Fourier pair-comparison lemma rather than new entropy concentration inequalities.

### Fourier comparison for a chosen pair in each alphabet

Select two distinct atoms a_i,b_i in each coordinate (allow a_i=b_i for padding), and put g_i=b_i-a_i. Let F=sum g_i E_i with independent fair bits. I claim

    h(F) <= (6/eta^2) h(S),                    (15)

with 4 in place of 6 in the torsion-free case. The group generated by the finitely many supports is finitely generated, hence its dual is a finite product of circles and finite character groups. Integrate with normalized Haar measure. For a character chi, write phi_i=E chi(X_i). Since |chi|=1,

    |phi_i|^2 = sum_{u,v} p_i(u)p_i(v) Re chi(u-v)
               <= 1-2 eta^2 (1-Re chi(g_i)).

Indeed the expression is 1 minus a sum of nonnegative terms, and the two ordered chosen pairs alone contribute at least the displayed deficit. If g_i=0 the bound is simply <=1. Both sides are nonnegative; the right side is at least 1-4eta^2>=0.

Let p_*=(1-sqrt(1-4eta^2))/2, so p_*(1-p_*)=eta^2 and eta^2<=p_*<=1/2. Take independent copies of a biased Bernoulli sum `T=sum g_i B_i` with B_i of probability p_* and T'. The characteristic function of `T-T'` is the product of the right-hand sides. Orthogonality of characters (or direct finite trigonometric integration on the finitely generated group) gives

    (max_s P(S=s))^2 <= P(S-S'=0)
        = integral prod_i |phi_i|^2
        <= integral prod_i [1-2eta^2(1-Re chi(g_i))]
        = P(T-T'=0) <= max_t P(T-T'=t).

Therefore `h(T)<=h(T-T')<=2h(S)`, the first inequality being independent convolution monotonicity. Apply A50's min-entropy transfer, reconstructed in §3, to T and F. For 0<p_*<1/2, its coefficient is

    2(ceil(1/p_*)-1)+log(2)/[-log(1-p_*)] <= 3/p_* <= 3/eta^2,

using -log(1-p_*)>=p_* and log 2<1; torsion-free the coefficient is <=2/p_*. At p_*=1/2 the coefficient 1 is smaller. Multiplication by the factor 2 proves (15), with the stipulated torsion-free improvement. This proof includes noninjective directions, coincident chosen g_i, and zero pads. It is not a heuristic pointwise comparison of |phi_i| with a fractional power of the fair characteristic function (that comparison has the wrong direction in general).

### From chosen pairs to all output entropies

For each coordinate choose an anchor a_i, enumerate its remaining atoms b_{i,1},...,b_{i,d}, and pad nonexistent entries with a_i. Define g_{ij}=b_{i,j}-a_i and I_{ij}=1{X_i=b_{i,j}} for genuine remaining atoms, 0 for pads. Then

    S = sum_i a_i + sum_{j=1}^d T_j,
    T_j=sum_i g_{ij} I_{ij}.

For each fixed j the indicators over i are independent (there is no independence between different j). Let F_j be the fair sum on weights g_{ij}. By (15), h(F_j)<=6h/eta^2 (or 4). For 0<b<1, put gamma=b/d. For any tuple t of possible layer outputs, the joint mass is at most each marginal mass, hence at most their geometric mean. Raising to power b and summing over the product of marginal supports gives

    M_b(S) <= M_b((T_1,...,T_d)) <= prod_{j=1}^d M_gamma(T_j).

The first inequality is deterministic pushforward monotonicity for b<1. Taking logarithms and using the orientation transfer and fair recursion, both independently reconstructed in the q-ary candidate,

    (1-b)H_b(S) <= (1-gamma) sum_j H_gamma(T_j)
        <= 2 ceil(log_2(1/gamma)) sum_j h(F_j)
        <= (12d/eta^2) ceil(log_2(d/b)) h.

This proves (13) with b=min(a,1/2) by Rényi monotonicity. The exact same argument with torsion-free (15) gives 8. Every positive output mass is >=eta^n' because at least one input configuration realizes it. Consequently `H_0(S)<=b n'L+(1-b)H_b(S)` for 0<b<1. If h>0 and h<=n'L/2 choose b=h/(n'L); insert the displayed bound to obtain (14). If h>n'L/2 use H_0<=n'L<=2h. If h=0, S is deterministic and all entropies vanish. This proves the extension.

## 5. Evidence and limits

The source matching is limited to the exact indexed pages as noted. The full A72 and A50 analytic arguments have been independently accepted, including all tensorization, integration, gap pairing, torsion, and endpoint conditions. The new general-alphabet theorem (13)–(15) is a complete analytic proof with classical Fourier integration and finite-group structure, but needs independent review. The separate q-ary Lean file `../sims/LiCyclicCoupling88.lean` kernel-checks the exact combinatorial coupling core and uniform pair sampler, not the general Fourier or entropy proof. A72's original information-concentration theorem remains valuable and is not superseded by the logarithmic-order comparison. Neither candidate should be promoted as internally verified until the repository's source and literature gates clear. The fair sharp factor-two conjecture remains open.
