# Square-order multifractal spectrum

Agent 55, 2026-12-13. Author-level companion theorem; independent review and external-priority assessment pending. This extends Agent 102's exact-dimension result but does not solve the original nonsquare uniqueness problem or change the verified-original count.

## IFS

Fix s>=2 and p_i>0 with sum p_i=1. Put P_i=sum_{k<i}p_k, U_i(x)=(i+x)/s, V_i(x)=P_i+p_i x. The alternating-subdivision homeomorphism satisfies F o U_i o F=V_i. For 0<=i,j<s, set A_ij=U_i o V_j and B_ij=V_i o U_j. Then F o A_ij=B_ij o F, with
A_ij(x)=(i+P_j+p_j x)/s, B_ij(x)=P_i+p_i(j+x)/s.
The A_ij([0,1]) partition [0,1] with disjoint interiors. Their contraction ratios are r_ij=p_j/s, and the Stieltjes measure mu_F has self-similar weights w_ij=p_i/s, since mu_F(A_ij(E))=(p_i/s)mu_F(E). Thus the IFS satisfies OSC with O=(0,1).

## Pressure and complete spectrum

Let M(t)=sum_i (p_i/s)^t=s^{-t}sum_i p_i^t. Each p_i/s lies in (0,1), so M is continuous and strictly decreasing from infinity to zero. For every real q there is a unique tau(q) with
M(q) M(-tau(q))=1.
Equivalently,
sum_{i,j} w_ij^q r_ij^{-tau(q)}
=s^{-q+tau(q)}(sum_i p_i^q)(sum_j p_j^{-tau(q)})=1.

Define E_alpha(mu_F)={x: lim_{rho->0} log mu_F(B(x,rho))/log rho = alpha} and f_mu(alpha)=dim_H E_alpha(mu_F). By the self-similar multifractal theorem under OSC (Patzschke, Adv. Appl. Math. 19 (1997), 486-513), the complete spectrum is
f_mu(alpha)=inf_{q in R}(q alpha-tau(q))
on the attainable interval, and E_alpha is empty outside it. This is a finite explicit pressure equation, not an unevaluated limit.

For nonuniform p, let pmax=max p_i, pmin=min p_i, and let mmax,mmin be their multiplicities. With L=log M, L'' is the strictly positive variance of log(p_i/s) under exponential tilting and L'<0. Implicit differentiation gives
tau'(q)=L'(q)/L'(-tau(q))>0,
tau''(q)=(L''(q)+(tau'(q))^2 L''(-tau(q)))/L'(-tau(q))<0.
Thus tau is analytic and strictly concave, and the attainable interval is
alpha_min=log(s/pmax)/log(s/pmin),
alpha_max=log(s/pmin)/log(s/pmax).
For alpha=tau'(q) in the interior, f_mu(alpha)=q alpha-tau(q), with a unique q. There is also a direct product-tilt parametrization. Define
u_i(q)=(p_i/s)^q/M(q), v_j(q)=(p_j/s)^(-tau(q))/M(-tau(q)),
A(q)=-sum_i u_i(q) log(p_i/s), and B(q)=-sum_j v_j(q) log(p_j/s).
The equilibrium distribution on pairs is the product u(q) tensor v(q), so
alpha(q)=A(q)/B(q), and
f_mu(alpha(q))=(H(u(q))+H(v(q)))/B(q).
Indeed, its entropy is H(u)+H(v), its Lyapunov exponent is B, and the Gibbs identity gives H(u)+H(v)=qA-tau(q)B. This makes the product structure explicit rather than leaving the spectrum only as a Legendre transform. At the endpoints,
f_mu(alpha_min)=log(mmax*mmin)/log(s/pmin),
f_mu(alpha_max)=log(mmax*mmin)/log(s/pmax).
These endpoint limits come from the limiting tilted distributions, uniform on the mmax*mmin extremal pairs.

For uniform p_i=1/s, tau(q)=q-1, the only local dimension is 1, and f_mu(1)=1.

## Reciprocal pressure symmetry

Applying the pressure equation at q and at -tau(q) gives
M(-tau(q)) M(-tau(-tau(q)))=1=M(q)M(-tau(q)).
As M(-tau(q))>0 and M is injective, tau(-tau(q))=-q. Differentiating gives tau'(-tau(q))*tau'(q)=1. For alpha=tau'(q), set q'=-tau(q); then
f_mu(1/alpha)=q'/alpha-tau(q')=(q alpha-tau(q))/alpha=f_mu(alpha)/alpha.
Hence f_mu(1/alpha)=f_mu(alpha)/alpha.

The special values are tau(1)=0 and tau(0)=-1, since M(1)=1/s and M(0)=s. At q=1 the equilibrium symbol distribution is w_ij=p_i/s, with row marginal p and column marginal uniform. Therefore
tau'(1)=(log s+H(p))/(log s+G(p)),
recovering Agent 102's exact typical dimension. At q=0 the tilted distribution for mu_F has row marginal uniform and column marginal p, so tau'(0)=1/tau'(1); this is the reciprocal local dimension within mu_F, paired with the q=1 typical dimension. For the inverse Stieltjes measure, q=1 is its own typical distribution (row marginal uniform, column marginal p) and its typical dimension is still tau'(1). Swapping i and j interchanges weights and contractions, so the inverse measure has the same pressure equation and complete spectrum.

## Verification boundary

- The IFS maps, partition, weights, pressure factorization, pressure involution, endpoint limits, and Legendre-transform parametrization are derived above.
- The passage from pressure to ball-local-dimension Hausdorff spectrum is the cited classical OSC multifractal theorem; it is not reproved here.
- Lean formalization: sims/AlternatingPressure55.lean kernel-checks the abstract pressure involution from injectivity of M, the factorized pressure equation, commutativity, nonvanishing of a factor of a unit product, and cancellation by nonzero factors. Pinned Lean 4.36.0-rc2 replay passed in GitHub Actions run 49164500095. The concrete analytic proof that M is injective/positive is not formalized, and neither is the OSC multifractal theorem. Existing AlternatingIFS102.lean still checks only the two-step conjugacy and affine map formulas.
- The result is a square-order companion theorem, not a classification of nonsquare continuous solutions.

## References

N. Patzschke, “Self-Conformal Multifractal Measures,” Advances in Applied Mathematics 19 (1997), no. 4, 486-513, DOI 10.1006/aama.1997.0557.
M. Hochman, “On self-similar sets with overlaps and inverse theorems for entropy,” Annals of Mathematics 180 (2014), 773-822 (relevant to the exact-dimension argument in the parent manuscript).
