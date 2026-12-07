# Parameter order, parity-resolved likelihood ratios and exact sampling of the full-bipartite dual-polar law

Agent46, 2026-12-07, distinct probability-law companion to [#4140](https://github.com/FlareZ123/sniper/issues/4140). Starting inputs: [A11's multiplicity formula](proof-agent11.md), blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6; [Director's positive rank recurrence](rank-recurrence-director.md), blob fef7c13a11de5ce26fbd42ef8fc06b693b83b55b; [A75's joint module law](joint-module-edge-agent75.md), blob dd25a323cee4cb5106b6425b150f21900b45581b. These are new parameter-order conclusions conditional on the arithmetic identities (proved here directly where needed), not another original P7.13 review or count. The geometric interpretation uses the existing candidate. External priority and independent review remain open.

## 1. Statements

For q,E>=2 and integer D>=0 let Z_D denote the centered spectral index, with law mu_D. All arithmetic assertions below extend to real q,E>=2; the literal graph parameters remain integral where required.

**Theorem A (strong q order).** For fixed E and D>=2, the distribution of |Z_D| is strictly stochastically decreasing in q: for every integer 0<=k<D and q'>q>=2,

    Pr_q'(|Z_D|<=k) > Pr_q(|Z_D|<=k).

Consequently every increasing function of |Z_D| has a nonincreasing expectation, strictly for strictly increasing functions. The centered symmetric law also decreases in convex order. There is a stronger inhomogeneous theorem: replace q^(d-1) by arbitrary x_d>=1, x_1=1, in the normalized recurrence below. Each central-interval probability is nondecreasing in every x_d, with no requirement that the x_d are ordered.

**Theorem B (latent E order).** At fixed q,D, the slack J=2D-r-s (using endpoint r and last layer s of an eigenstring selected through a uniformly chosen eigencoordinate) is strictly decreasing in monotone likelihood ratio as E increases. Within either parity of J, both |Z_D| and string diameter d=s-r are strictly decreasing in likelihood ratio as E increases, on their nontrivial supports. Conditional on any fixed spectral index k, J and d also decrease in likelihood ratio as E increases. Thus E has a rigorous all-rank concentration order after resolving the parity.

**Warning.** The unconditional |Z_D| order in continuous E is false. At D=2 and every real q>1, the nonzero mass increases when E increases slightly from 2. At q=10, E=2 versus E=21/10 even the expectation of |Z_D| increases. This is not a counterexample at integral graph parameters. For D=2 the absolute-index order under each integral step E->E+1 does hold strictly. The general integral-E unconditional question is not solved here.

**Theorem C (sampling and concentration).** There is an exact backward process using independent site proposals: at site d, emit 0 and move one site, emit either sign and move one site, or emit 0 and skip one site, with explicit probabilities below. The number J_* of emitted signs (not the geometric slack J) is stochastically decreasing in every x_d. It is stochastically bounded above by a sum of independent Bernoulli variables with probabilities 2/(1+E x_d), and bounded below by the sum of independent Bernoulli variables with minimum probability in each consecutive pair (plus the top singleton for odd D). These give convex-order and exponential-moment bounds without spectral enumeration. Adjacent-rank centered laws and sign-count laws admit unit-displacement couplings.

## 2. Exact backward representation

Normalize the positive rank recurrence by V_D=product_(i=0)^(D-1)(1+E q^i) and center the index. Let S be symmetric one-step translation, S mu=(T_+ mu+T_- mu)/2. With x=q^(D-1), the recurrence becomes

    mu_D = alpha(x) mu_(D-1) + beta(x) S mu_(D-1) + gamma(x) mu_(D-2),
    alpha(x)=(E-1)x/(1+E x), beta(x)=2/(1+E x),
    gamma(x)=(x-1)/(1+E x).                                      (1)

The coefficients are nonnegative and sum to one. At D=1, x=1 and gamma=0, so no negative rank is needed. This normalization follows because the dimer factor (x-1)(1+E q^(D-2)) cancels the previous dimension factor, and the two side monomer terms each have weight 1. Rank zero is the point mass at zero.

For arbitrary x_i>=1 with x_1=1, (1) defines a finite probability law. Generate independent categorical variables at every site i, with probabilities alpha(x_i), beta(x_i)/2, beta(x_i)/2, gamma(x_i) for respectively zero, positive, negative, skip. Starting at D, follow the indicated choices backward, ignoring unused variables. All non-skip choices move down one; skip moves down two. The sum of emitted signs is exactly mu_D by conditioning on the first site. This is an exact O(D)-step sampler; it needs no Gaussian or multiplicity table. Conditional on the set of visited active sites, the signs are independent fair Rademachers, since signs do not affect the visited set. Let J_* count these active sites; its law obeys (1) with S replaced by the one-sided shift by +1. It is distinct from the module slack J.

Both the centered-index and sign-count laws at adjacent ranks have a coupling with absolute displacement at most one. Induct on D. In a one-step branch use the same sample from rank D-1 and add a displacement in {-1,0,1} (or {0,1} for signs). In a two-step branch use the inductive coupling of D-2 with D-1. Each branch has the correct D-1 marginal, and the mixture therefore gives the claimed coupling. Rank 0 and rank 1 are immediate.

## 3. Absolute spectral order in q, including the inhomogeneous theorem

Write p >=_c h when p([-k,k])>=h([-k,k]) for every integer k>=0. A finite symmetric unimodal mass function is a nonnegative linear combination of centered interval indicators: its coefficient on [-k,k] is f(k)-f(k+1), taking f=0 beyond its support. Convolution of two centered interval indicators is symmetric and nonincreasing away from the origin (its value is the length of overlap of two intervals as their centers separate). It follows both that convolution preserves symmetric unimodality and that convolution with any symmetric unimodal kernel preserves >=_c: test a centered interval and write its convolution with the kernel as a nonnegative combination of centered interval indicators. Every shift of a centered interval has probability at most that of the centered interval for a symmetric unimodal law, by the same overlap argument. Thus p>=_c S p and p>=_c S^2 p for every such p.

All mu_d from (1) are symmetric unimodal, by induction: alpha I+beta S has weights alpha at 0 and beta/2 at +/-1; alpha>=beta/2 because (E-1)x>=1. Its convolution with the preceding unimodal law and the nonnegative mixture with the earlier law preserve unimodality. The base point mass is unimodal.

We need a two-way shifted comparison that does not assume rank monotonicity:

    mu_d >=_c S mu_(d-1),  mu_(d-1) >=_c S mu_d.                (2)

The base d=1 follows from the point mass and mixture of it with its symmetric shift. For the first induction step, each of mu_(d-1), S mu_(d-1), mu_(d-2) dominates S mu_(d-1), the last by (2) at the preceding rank. Thus (1) proves the first inequality. For the other, apply S to (1): each of S mu_(d-1), S^2 mu_(d-1), S mu_(d-2) is dominated by mu_(d-1), using unimodality and (2) at the preceding rank. This proves both inequalities for every rank and every x-vector, not just geometric x.

Fix k>=0 and all lower-site parameters. Put A=mu_(d-1)([-k,k]), B=(S mu_(d-1))([-k,k]), C=mu_(d-2)([-k,k]). By unimodality and (2), A>=B and C>=B. The central probability at rank d is

    f(x)=[(E-1)x A+2B+(x-1)C]/(1+E x).

The exact difference for y>=x>=1 is

    f(y)-f(x) = (y-x)[(E-1)(A-B)+(E+1)(C-B)]
                            /[(1+E x)(1+E y)] >=0.              (3)

When varying any lower x_i, the subsequent recurrence is order-preserving by the unimodal convolution result and nonnegative mixture. Thus every coordinate is monotone. For geometric x_i=q^(i-1), increasing q increases all x_i (strictly for i>=2). To prove strictness at rank D>=2, first increase the top x_D with the preceding ones fixed. If D>=3, the preceding geometric law has f(k)>f(k+1) for 0<=k<D-1 by the Director strict-unimodality theorem (or the elementary recurrence: nonnegative adjacent differences, central difference (a-1)(f0-f1)+(f1-f2)+b(h0-h1), a=(E-1)x>=2 and b>0; D=2 gives strictness). Its boundary f(D-1)>0=f(D) follows by the all-positive-sign path. Therefore A-B=f(k)-f(k+1)>0 for every k<D, and (3) is strict. At D=2, k=1 is strict by the boundary; at k=0 rank one is strict unless E=2, in which case C=1>B=1/3 suffices. Increasing the remaining x_i preserves that strict central advantage. This proves Theorem A.

For convex-order wording: for any convex test phi on the real line, its symmetrization (phi(t)+phi(-t))/2 is even convex and hence nondecreasing in |t|. Symmetry of the laws and finite support now imply convex order. No comparison of rank-dependent scaled physical eigenvalues is inferred.

For the sign-count law put A=Pr(J_(d-1)>=k), B=Pr(J_(d-1)>=k-1), C=Pr(J_(d-2)>=k). Both A,C<=B, the second by the unit-displacement coupling. Formula (3) now has nonpositive sign and applies to upper tails. Subsequent shifts and mixtures preserve stochastic order. All J_(d-1) masses at 0,...,d-1 are positive because both active and zero one-step choices have positive probabilities. Thus B>A for 1<=k<=d, and the top-site comparison is strict; in particular sign counts strictly decrease in geometric q for D>=2.

## 4. E parameter: exact MLR of latent slack and parity-resolved index/diameter

Set Q=1/q, a=1/E, P_t=product_(i=1)^t(1-Q^i), K_t=product_(i=0)^(t-1)(1+a Q^i). Here 0<a<=1/2 and 0<Q<=1/2. Use the normalization in A75's joint module note:

    C_0=1, C_-1=0,
    (1-Q^t) C_t=(1-a) C_(t-1)+a C_(t-2) (t>=1),
    A_u=a^u Q^(u(u-1)/2)/P_u.

All C_t are positive. From A11's exact multiplicities (Gaussian factorial cancellation, independently stated by A75), for u,v>=0, u+v<=D, the joint law of U=(J+Z_D)/2 and V=(J-Z_D)/2 is

    pi_D(u,v)=P_D C_(D-u-v) A_u A_v/K_D.                         (4)

Conditional on J=j, the law of k=Z_D has weights G_q(j,(j+k)/2), for k=-j,-j+2,...,j, with total S_j=sum_u G_q(j,u). More precisely the joint conditional (h,k) weights are G_q(j,h)-G_q(j,h-1), where h=(j-d)/2 and |k|<=d=j-2h with compatible parity, divided by S_j. Summing over h telescopes to the preceding k weight. Thus the conditional kernel is independent of E. These are arithmetic consequences of the frozen A11 string formula, not a new geometric proof.

Write the slack probabilities as a common normalization times h_j(q) a^j C_(D-j)(a), with positive h_j independent of a (sum the factors Q^(binom(u,2)+binom(v,2))/(P_u P_v) over u+v=j). The adjacent probability ratio, as a function of a, is a constant times

    r_t(a)=a C_(t-1)/C_t, t=D-j>=1.

Set r_0=0. The recurrence for C gives the continued fraction

    r_t=a(1-Q^t)/(1-a+r_(t-1)).                                  (5)

We prove by induction the strict inequalities r_t'>0 and a r_t'<1+r_t for t>=1 on 0<a<=1/2 (r_0'=0 and the second is strict there). Set u=1-a+r_(t-1)>0, v=r_(t-1)', b=1-Q^t in (0,1). Differentiation gives

    r_t' = b(1+r_(t-1)-a v)/u^2 >0,
    a r_t' - r_t = a^2 b(1-v)/u^2 <1.

The first follows from the strict inductive upper bound. For the second, v>=0 and u>=1-a>=a; hence the expression is <=b<1. The proof includes a=1/2 by the same one-sided inequalities (the rational functions are smooth on an open neighborhood of any point of the interval). Thus every adjacent slack probability ratio strictly increases with a. Equivalently for a'>a the likelihood ratio p_a'(j)/p_a(j) strictly increases in j. Increasing E reverses this order. Strict stochastic order follows by the elementary covariance identity: an increasing likelihood ratio of expectation one has positive covariance with every nonconstant increasing test on full support. Restricting to any subset of the slack support, in particular either parity, preserves strict likelihood-ratio order. Conditioning on a fixed k also preserves it because the conditional multiplier Pr(k|j) is independent of a and positive on its allowed slack support.

We now transfer this result to spectral magnitude and diameter within parity. We use the elementary TP2 property of a kernel: ordered rows j<j' and columns k<k' have nonnegative 2-by-2 determinant K_j(k)K_j'(k')-K_j(k')K_j'(k). For j and j+2 of fixed parity, at common magnitude k>=0 let h=(j-k)/2. Gaussian factorials give

    G_q(j+2,h+1)/G_q(j,h)
      = (q^(j+2)-1)(q^(j+1)-1)/[(q^(h+1)-1)(q^(j-h+1)-1)].      (6)

As k increases by two the two denominator exponents move one step apart with fixed sum. Their product decreases strictly: for r<=s and r>=2, (q^r-1)(q^s-1)-(q^(r-1)-1)(q^(s+1)-1)=(q-1)(q^s-q^(r-1))>0. Folding k and -k doubles nonzero weights in both rows and does not change this ratio. Normalizing rows does not change monotonicity. The new magnitude j+2 has positive mass beyond the preceding support, so TP2 holds also across support boundaries. Products of adjacent likelihood ratios establish TP2 for any two rows of the fixed parity.

For diameter d=j-2h, the weights are (d+1)[G_q(j,h)-G_q(j,h-1)]. Since

    G_q(j,h)-G_q(j,h-1)
       = G_q(j,h) q^h (q^(d+1)-1)/(q^(j-h+1)-1),

the ratio of the two differences at j+2 and j for the same d is

    q (q^(j+2)-1)(q^(j+1)-1)/[(q^(h+1)-1)(q^(j-h+2)-1)].        (7)

This has the identical increasing-ratio property as d increases. The factor d+1 cancels. For diameter conditioned on a fixed k, the row is proportional to the difference alone, restricted to d>=|k| of the correct parity; (7) again proves TP2.

For clarity, likelihood-ratio transfer here needs no unproved total positivity theorem. If p and p' are positive input laws with p'(j)/p(j) increasing and K is TP2, for k<k' expand the output cross product difference and pair terms j<j'. The difference is the sum of

    [p(j)p'(j')-p'(j)p(j')]
      [K_j(k)K_j'(k')-K_j(k')K_j'(k)],

all nonnegative. For any two different allowed output magnitudes or diameters, choose j=k and j'=k' (for diameter use d,d') in the corresponding parity or fixed-k support: the lower row has no mass at the larger column, the indicated diagonal masses are positive, and the input ratio is strict. Thus every output ratio is strict when the output support contains at least two points. Applying this to (6), (7) proves Theorem B. In particular there is an exact MLR order, not merely a comparison of moments, for both latent and observed parity-resolved coordinates. The unconditional mixture over parity is not justified by this argument.

## 5. Continuous E counterexample, and the exact rank-two integral step

At D=2 the unnormalized centered masses at 2,1,0,-1,-2 are 1,(E-1)(q+1),(E-1)^2 q+2+(q-1)(1+E),(E-1)(q+1),1. Their sum is V=(E+1)(Eq+1). The nonzero mass is

    T(E)=2[(E-1)q+E]/[(E+1)(Eq+1)].

The sign of its derivative is the sign of
    -E^2 q(q+1)+2 E q^2+(q+1)^2.
At E=2 this equals (q-1)^2>0. Hence for every q>1 there is an interval immediately above 2 of strict *increase* in nonzero mass. The derivative numerator is strictly decreasing for E>=2 and negative at E=3, so there is exactly one interior maximum in (2,3). At q=10, E=2 versus 21/10 the exact nonzero probabilities are 8/21 and 131/341, in increasing order; expectations of |Z_2| are 26/63 and 141/341, also in increasing order. Thus neither unconditional concentration nor centered convex order is continuously decreasing in E. The counterexample does not use a graph with a nonintegral parameter.

For E=2+e, e>=0, the positive-denominator numerator of T(E)/2-T(E+1)/2 equals

    (e^2+3e) q^2 + (e^2+5e+4) q - 1 >0.

The other nontrivial tail Pr(|Z_2|>=2)=2/V decreases strictly. Thus every integer step E->E+1 for E>=2 is valid at rank two (indeed every real unit step). D=1 is immediate. The exact diagnostics below find no failure of integer-E order at larger rank, but no proof of that conjecture is claimed. Parity-resolved MLR is unconditional for all ranks.

## 6. Direct independent-proposal bounds and convex order

In the backward sampler the active indicator at every site i is independently Bernoulli with p_i=beta(x_i). The visited active count is pathwise at most the sum of all site indicators; this gives J_* <=_st sum_i Bernoulli(p_i). For a lower bound divide the ordered sites from top to bottom into consecutive pairs, with the top singleton if D is odd. Every pair contains a visited site because jumps have size at most two; the first visited site of each pair is determined by the choices in earlier pairs, independently of proposals within that pair. Generate the categorical choice at this first site with a fresh uniform variable U for the pair, using active as the first interval of length p_i, and use fresh independent uniforms for any remaining visited site. The indicator U<min(p_i,p_(i-1)) is then an independent Bernoulli lower bound for the active count of that pair. A top singleton is always visited, so its independent p_D indicator can also be included. This is a joint lower coupling, not just an expectation bound. In geometric order p_i decreases with i, so the pair minimum is the larger-index probability.

For any convex test phi, E phi(S_n) for a fair signed random walk is nondecreasing in n by conditional Jensen. The conditional sign representation in Section 2, stochastic count comparisons and independent signs therefore give convex-order comparisons with the two independent lazy-walk bounds. For example, for all real t,

    E exp(t Z_D) <= product_(i=1)^D [1+p_i(cosh t-1)]
                 <= exp((2q/[E(q-1)])(cosh t-1))               (geometric x).

There is an elementary direct all-rank supergeometric tail bound. Write Q=1/q,a=1/E and let 1<=k<=D. If |Z_D|>=k, then among the independent proposals at least k sites must have the same specified nonzero sign. A union bound over subsets and signs gives

    Pr(|Z_D|>=k) <= 2 a^k Q^(k(k-1)/2)/(Q;Q)_k
                 <= 8 a^k Q^(k(k-1)/2).

The sum over ordered distinct sites is the geometric elementary symmetric sum, obtained by substituting the successive nonnegative gaps and summing their geometric series. The product (Q;Q)_k>=1/4: its first factor is >=1/2 and the product over later factors is >=1-sum_(r>=2) Q^r>=1/2. For a lower bound force every site above k+1 inactive, site k+1 (when present) a zero non-skip, and every site 1..k to emit the same specified sign. The process must visit k because if k+1 is visited it does not skip. Above k no signs are emitted. The upper constraints have probability at least (1/3)(1/2): alpha(x)>=1/3 and product_(j>=k+2)(1-p_j)>=1-sum_(j>=k+2)2^(-(j-1))>=1/2. For D=k no upper constraints are needed. The bottom probability for a specified sign is a^k Q^binom(k,2)/K_k with K_k<=exp(a/(1-Q))<=exp(1)<3. The two sign events are disjoint, giving

    (1/9) a^k Q^binom(k,2) <= Pr(|Z_D|>=k) <= 8 a^k Q^binom(k,2).

This is a simple independent-sampler proof of uniform two-sided tails; it does not replace A75's sharper relative edge profile and is not claimed as a new independent source result.

## 7. Reproduction, remaining questions and evidence

[Lean scalar core](../sims/Parametric46.lean) kernel PASS under Lean 4.36.0-rc2: eleven declarations auditing the cross-multiplied monotonicity and strictness, continued-fraction derivative bound, Gaussian-denominator/TP2 identities and exact rank-two comparisons; standard axioms only (propext, Classical.choice, Quot.sound), several axiom-free. The probability couplings, convolution proof, calculus and geometric bridge remain analytic, not end-to-end formally verified.

[Exact standard-library diagnostic](../sims/parametric46.py), local PASS: 600 inhomogeneous coordinate comparisons, 300 two-way shifted adjacent comparisons, 480 literal proposal-law versus polynomial comparisons, 26,400 integer q/E central/sign-count comparisons, 270 joint-law reconstructions, 3,645 strict latent/conditional MLR comparisons. It checks the exact rational continuous-E counterexample. These are corroboration, not substitutes for the unbounded proofs.

The main new results are the coordinatewise q-order, exact sampling/sign count comparison, continued-fraction E-order and TP2 transfer to both spectral magnitude and string diameter, and the continuous-E obstruction. The remaining mathematical issue is the unrestricted integral-E order, or a genuine integral counterexample; also investigate quantitative strictness and a useful exact coupling for the parity mixture. Do not equate the module slack J with the sampler's active count J_*. No original count increment. Independent review and scoped external priority remain pending.
