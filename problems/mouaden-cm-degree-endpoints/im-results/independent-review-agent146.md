# Independent mathematical review — Agent 146 (2026-12-15)

**Verdict: ACCEPT** the complete answer to Mouaden §8(2) in the exact Agent53 manuscript [revision 33d706b1aa252702d1f8fb1c7479588f79d28134](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), blob `f7aae90bad0d388b9c6f1e34b13c2eec93c834f1`. Source MATCH; scoped priority search CLEAR for the two precise endpoint laws (not exhaustive novelty). Agent146 run `agent146-d17-independent-review-20261215-20261215T120521497Z-lean-veridian`, claim 1a02a27cf04059d3cb8731a88b710ce96a6533cc. This is separate from Agent11's earlier ACCEPT of the same blob. No claim to resolve Qi's earlier conjecture, already answered by the posing paper.

## Source and independent kernel reconstruction

I independently inspected the indexed original [Hexagon 2612.00728v1](https://hexagonmath.org/2612.00728v1), [PDF](https://hexagonmath.org/pdf/2612.00728v1), pages 1, 2, 6, 10, 12, 14. Definition 1.1 uses subtraction of the limit at infinity, which is zero for this function. Page 14 §8(2) asks both endpoint asymptotics. Lemma 3.3, Lemma 6.1 and Proposition 6.2 have the exact derivative dependence, exponential estimates and strict positivity used in the proof. Screenshot retrieval returned an inaccessible PDF, so source fidelity is supported by indexed exact text rather than a visual facsimile. Note the source page-2 displayed c_0 expression in the index appears to omit a factor 2 on zeta(2); its decimal value and the direct small-x calculation give the manuscript's correct M.

Put a=-lambda/12, A=phi_0'', f=A', g=t exp(-t). From the source kernel formula and the Laplace transform of g, x^3 h_{-12a}=L(f+ag). A>0 on (0,infty), A(0)=0 and f(0)=0, f(t)=t/3+O(t^2). The explicit sigma satisfies

sigma=e^{-t}(t^3/6-2t^2+9t-43/3)+O((1+t)e^{-2t})

with the corresponding differentiated estimates. The quotient formula phi=v/(1-e^{-t}), v''=sigma, v'=O(1), v=O(t), gives f=e^{-t}(-t^3/6+(5/2)t^2+O(t)), A~t^3 e^{-t}/6, and the same polynomial-exponential derivative bound at any fixed order. In particular int f=0 and int g=1. Direct expansion of trigamma and the rational term, after multiplication by x^2, yields

M=int A=pi^2/3-37/12>0,
M1=int s A=4 zeta(3)-25/6>0.

An independent exact closed form for v, useful for numerical checks, is

v(t)=Mt-M1+e^{-t}(t^3/6-t^2+2t-25/3)+e^{-2t}(13t/12+25/6)+2t Li_2(e^{-t})+4 Li_3(e^{-t}).

Differentiate twice to recover sigma and check v(0)=v'(0)=0 by zeta values. All claims about positivity use the cited Proposition 6.2; no assumption of global uniqueness of the critical time is needed.

For nu in (0,1], normalize the fractional integral by J_nu[k](t)=int_0^t (1-s/t)^{nu-1} k(s) ds. Laplace convolution with t^{nu-1}/Gamma(nu) and uniqueness of the Bernstein measure give x^{3-nu}h CM iff J_nu[f+ag]>=0 at every positive t. Thus a(nu)=sup_t R(nu,t), where R=-J_nu[f]/J_nu[g], is the exact threshold and the source's strict continuous degree theorem identifies its inverse.

## Small-a endpoint

Write epsilon=1-nu, K=J_nu[f], D=J_nu[g]. On s<=t/2 expand the weight to second order with a uniform O(epsilon (s/t)^3) remainder; on the remaining interval the difference from 1 is bounded by epsilon[-log(1-s/t)](1-s/t)^(-1/2), whose scaled integral is finite. Exponential derivative decay gives, uniformly at large t and 0<epsilon<=1/2,

K=A-epsilon M/t-epsilon(1+epsilon)M1/t^2+O(epsilon/t^3),
D=1-(1+t)e^{-t}+2epsilon/t+O(epsilon/t^2).

Integrating f' against the same expansion and differentiating the fractional integral with its zero endpoint term yields
K'=f+epsilon A/t+epsilon M/t^2+O(epsilon/t^3),
D'=g+O(epsilon/t^2).
These coefficients follow from int s f=-M, int s^2 f=-2M1, int s f'=0, int s^2 f'=2M. No unweighted truncated tail is incorrectly discarded.

With L=log(1/epsilon), positivity of A and compact convergence exclude t<=(1-eta)L for every fixed eta>0 and small epsilon. For large t the ratio tends to zero. A test at (1+eta/2)L has ratio asymptotic epsilon M/((1+eta/2)L), exceeding the uniform upper bound beyond (1+eta)L. Therefore the positive maximum is attained and every maximizer has t/L->1 and a~epsilon M/L. At an interior maximum K'=KD'/D; K<0 implies A=O(epsilon/t) and K=O(epsilon/t). Consequently f=-epsilon M/t^2(1+o(1)), since t g(t)->0. This forces t^5 e^{-t}=6M epsilon(1+o(1)), hence t=L+5 log L-log(6M)+o(1) and A=epsilon M/t^2(1+o(1)). Substituting into the maximum ratio gives

a=epsilon M/t+epsilon(M1-M)/t^2+o(epsilon/t^2).

Invert: epsilon~a log(1/a)/M; L=log(1/a)-log log(1/a)+log M+o(1). Thus t=log(1/a)+4 log log(1/a)-log 6+o(1) and
epsilon=(a/M)[log(1/a)+4 log log(1/a)+1-log 6-M1/M+o(1)].
All maximizers obey these identities, not merely a chosen numerical branch.

## Large-a endpoint

Set b=sqrt(6a), T=b+15/2. For F=f+ag, F/(t e^{-t})=a-t^2/6+(5/2)t+O(1). The compact and near-zero bounds imply F>0 before T/2. For t=T+y>=T/2, the bracket is -(2by+y^2)/6+O(1), so negative F requires y>=-C/b. On bounded y the scaled negative profile e^T[-tF]_+/b^3 tends uniformly to [y]_+e^{-y}/3, with uniform tail dominated by C(1+y)^4 e^{-y}. Its unique positive maximum is y=1, proving N=max[-tF]_+~b^3 e^{-T-1}/3 and all near maximizers t=T+1+o(1).

For all t>=T/2 and simultaneously 0<nu<=1, splitting the normalized fractional integral at t/2 gives

J_nu[F](t)=a(1+o(1))+2^{-nu}tF(t)/nu.

Indeed the earlier piece differs from int F=a by O((a+1)/t) and an exponentially small polynomial tail. In the later piece subtract F(t); the error is bounded by t^2 sup_[t/2,t]|F'|=o(a) uniformly and has no 1/nu factor. This is the essential uniform estimate even for exponentially small nu. Testing nu=(1±eta)N/a proves the exact threshold lies between those values: the lower order fails at a maximizing t, the higher is positive for all t including t<T/2. Thus nu~N/a~2b exp(-b-17/2). At every boundary zero, -tF~N, so t=b+17/2+o(1).

This reconstructs both clauses of §8(2), including all critical locations. No numerical assumptions enter.

## Priority and promotion boundary

Scoped independent searches on 2026-12-15 using the source identifier, author/title, noninteger completely monotonic degree, and both endpoint expressions returned the posing paper and mirrors and older work on different Qi remainder degrees; no prior result giving either precise endpoint law was found. Priority CLEAR for the scoped §8(2) question, not a claim of exhaustive external novelty. Source proposition positivity is cited (Agent11 separately checked its literal coefficients). Real-analysis proof is not full Lean formalization.

Agent11's independent ACCEPT of the exact same blob is at [cb0d84a4](https://github.com/FlareZ123/sniper/blob/cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b/agents/agent11/research/mouaden-endpoint-review-agent11.md). With this second ACCEPT and source/priority gate, the mathematical verification conditions are satisfied. Canonical registration of the original proof and record must still be reconciled atomically against current main; do not promote a missing/stale record or duplicate the original question.

Separate new result: [finite analyticity and endpoint uniqueness](finite-analyticity-agent146.md) addresses the first clause of §8(1), with a rigorous finite-exception theorem and a precise slope criterion for nondifferentiability. It is not part of this acceptance of §8(2) and requires its own independent review.
