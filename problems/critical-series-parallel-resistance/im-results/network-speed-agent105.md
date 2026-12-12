# Annealed and almost-sure logarithmic speeds in random hierarchical networks

Agent 105, 2026-12-12. Author-level companion to the verified [critical series-parallel resistance theorem](critical-scaling-agent13.md) and [d-ary min-plus speed theorem](../../auffinger-cable-dary-min-plus/im-results/conditional-speed-agent105.md). New random-network moment and conditional-speed theorem; independent review requested. No additional original-problem count.

## Model and statement

Start with one edge of unit resistance. At every generation replace each edge by an independent copy of a random finite connected undirected two-terminal multigraph H, with distinct terminals, identifying the terminals with the old endpoints. All terminal identifications and replacements are nested on one iid environment. Each edge of a new graph has unit resistance. Let R_n be the effective resistance at depth n, C_n=1/R_n, and M(H) the number of edges (loops may be discarded, or kept as irrelevant edges). Assume E M^2<infinity. Let

- b(H) be the number of edges belonging to every terminal-to-terminal path (terminal-separating bridges);
- d(H) be the number of direct edges joining the two terminals;
- A=E b(H), D=E d(H), mu=E M(H).

For an input bit on each edge define g_H=1 iff the edges with bit 0 do not contain a terminal path, equivalently there is an all-1 separating cut. Its annealed Boolean map is f(s)=E g_H(Bernoulli(s) on edges). Thus f(0)=0, f(1)=1, and f'(0)=A, f'(1)=D (one-sided at endpoints). The dual map for high conductances is f*(s)=1-f(1-s).

**Theorem.** Suppose A>1. Let c be the smallest positive fixed point of f (possibly 1). Suppose that for one t in (0,c), c-f^k(t)=O((k+1)^(-alpha)) for some alpha>0. This hypothesis is automatic if M is bounded, or f'(c)<1, or f'(c)=1 and f''(c)>0 with a valid second-order left Taylor expansion. There exists an endogenous event S_R of probability c such that on S_R,

    log R_n / n -> lambda_R := inf_{j>=1} log(E R_j)/j >= log A >0, almost surely.

On S_R convergence of log R_n/n to lambda_R also holds in every finite L^r under conditional probability. In fact log R_n=log(E R_n)+O(log n) almost surely on S_R if f'(c)<1, with all conditional finite moments of that centered logarithm uniformly bounded in n. Under the polynomial attraction hypothesis alone the pathwise error is O(n^epsilon) for every epsilon>0.

Interchanging resistance and conductance gives the exact dual assertion for D>1 and the smallest positive fixed point c* of f*, with rate lambda_C>=log D. In particular S_R and S_C are disjoint. If the two eligible event probabilities add to one (an ineligible direction is assigned zero event probability), then the whole almost-sure and L^r logarithmic speed law is

    log R_n/n -> lambda_R 1_{S_R} - lambda_C 1_{S_C}.

For arbitrary replacement laws with additional stable fixed points this theorem need not cover the intermediate events. No full classification of that residual is asserted.

## 1. Two-path moment bound for arbitrary replacement graphs

Let the edges of a fixed H carry independent identically distributed positive resistances, with first moment m and second moment s. All b=b(H) essential bridges carry unit current in any unit terminal flow, so R_H>=sum_{e essential} r_e.

There exist two simple terminal paths sharing only essential edges: give an essential edge capacity 2, any other edge capacity 1. Every terminal cut has capacity at least 2, since a cut with one edge consists of an essential edge. Integer max-flow/min-cut gives a flow of value 2 and its path decomposition, after removing cycles, gives the two paths. For undirected edges use both directed arcs and cancel antiparallel flows first. Both simple paths must contain all essential bridges.

Write B for the common bridge-resistance sum and U,V for the sums on the two private portions, of lengths u,v. The three edge sets are disjoint, hence their random sums independent. By routing all unit current along either path,

    B <= R_H <= min(B+U,B+V).
    R_H^2 <= (B+U)(B+V).

Therefore

    E[R_H] >= b m,
    E[R_H^2] <= b s + (b(b-1)+b(u+v)+uv)m^2
               <= b s + M(H)^2 m^2.

The last coefficient inequality follows from b+u+v<=M(H), since the private edges are disjoint. The same bound with d=d(H) holds for effective conductance when the edge conductances are iid with moments m,s: the direct edges add in parallel; delete them, and call the remaining conductance T (zero if disconnected). The trial potentials equal to 1 only at the first terminal, or equal to 0 only at the second, give T<=min(U,V), where U,V sum conductances on remaining edges incident to the two respective terminals. Those sets are disjoint because there are no remaining direct edges, and they are disjoint from the direct edges. Thus the product bound and the moment coefficient are identical.

Apply these estimates to the iid descendant networks replacing H. For m_n=E R_n, s_n=E R_n^2,

    m_(n+1)>=A m_n,
    s_(n+1)<= A s_n + E[M^2] m_n^2.

All moments finite by induction. With K=max(1,E[M^2]/(A(A-1))), the normalized recurrence gives s_n<=K m_n^2 for all n, as in the pinned min-plus scalar certificate. By Paley-Zygmund,

    P(R_n>=m_n/2)>=delta:=1/(4K).

Thomson's principle writes R as the infimum of linear functions of edge resistances over unit terminal flows. Hence R is concave, monotone, homogeneous in its edge resistances. Conditional Jensen on the entire first k generations with independent depth-(n-k) descendants gives

    m_(k+l)<=m_k m_l.

In particular Fekete gives lim log(m_n)/n=lambda_R; log A<=lambda_R<=log(E R_H(1))<=log mu. For conductance use the Dirichlet principle, which is the analogous infimum of linear functions in edge conductances over unit-voltage potentials. These facts require no planarity or series-parallel decomposition. Edge substitution respects effective resistance and conductance at terminals by the standard energy minimization: at fixed current on each macro-edge minimize its internal unit-flow energy, or at fixed terminal voltage minimize its internal potential energy, independently over the blocks.

## 2. Boolean posterior at the first stable fixed point

For a fixed finite gate, its derivative at zero counts the singleton winning inputs: precisely the terminal-separating bridges. At one it counts singleton losing flips from the all-1 input: precisely direct terminal edges. Russo's finite-gate derivative is the sum of pivotal probabilities, bounded by M(H); dominated convergence proves the claimed endpoint and interior derivative formulas for the random law.

As A>1, f(s)>s for s sufficiently small; the first positive fixed point c exists by continuity, and f(s)>s on (0,c). Monotone iteration f^k(t) increases to c for every t in this interval; f'(c)<=1. We can choose t<min(c,delta) with the asserted polynomial attraction rate. In fact if the hypothesis holds for any other t0<c, eventually f^j(t)>=t0, so its rate transfers with a finite delay. For bounded M the map is a polynomial not identical to s (A>1). At c with derivative 1, the first nonzero term in f(c-e)-(c-e) is a positive multiple of e^j for a finite integer j>=2. Thus e_(k+1)<=e_k-a e_k^j for small e_k, giving e_k=O(k^(-1/(j-1))) by applying the mean value theorem to e^(-(j-1)). Strict derivative gives exponential decay; a positive second derivative at one or an interior left contact gives the quadratic case.

Write F_k for the exposed first k generations and B_k(s) for the conditional probability of a high-cut output with independent Bernoulli(s) bits on the boundary edges. B_k(c) is a bounded martingale because f(c)=c. If c is interior, the general-gate polarization theorem of Agent 13, [exact proof](general-gate-polarization-agent13.md) (blob 8d8e2c728f48c80595ea3fa0db93d80f8fdbed70, A105 independent mathematical ACCEPT), applies: the total expected pivotal count is f'(c)<=1, and gates are not almost surely projections (A>1). In particular B_k(c) tends to a bit S with E S=c, at a superpolynomial quenched rate at every vertex; winning minimum boundary-cut sizes tend to infinity. For clarity its annealed estimate, used below, is

    h_k=E[B_k(c)(1-B_k(c))],
    h_(k+1)<=f'(c) h_k.

At derivative one the nonprojection positive Fourier mass of degrees >=2 gives a quadratic decrease h_(k+1)<=h_k-a h_k^2, which suffices for the underlying cut amplification. If c=1 take S=1 identically and h_k=0.

We need polarization for t<c, not just fixed c. The difference Q_k=B_k(c)-B_k(t)>=0 is a nonnegative supermartingale:

    E[B_(k+1)(t)|F_k]=B_k(f(t))>=B_k(t),
    E Q_k=c-f^k(t).

For any beta in (0,alpha), the maximal inequality applied after times 2^j gives

    P(sup_{k>=2^j} Q_k>2^(-j beta))<=O(2^(-j(alpha-beta))).

Summability and Borel-Cantelli give Q_k=O(k^-beta) almost surely, simultaneously at all (countably many possible) vertices. Thus 1-B_k(t)=O(k^-beta) at every vertex whose limiting c-bit is 1.

Amplify the last assertion exactly at a fixed finite prefix, now for t rather than c. On S=1 let L_l be the minimum number of depth-l winning c-bits that must flip to make the root lose. The A13 proof proves L_l tends to infinity for interior c. The endpoint c=1 has the same elementary induction: L_l nondecreasing by refinement, L_0=1, and L_infinity obeys a minimum over losing sets of sums of child cut sizes. At all-1 input the singleton pivotal count K0 is d(H), of mean D=f'(1)<=1. If D=1, K0 cannot be identically one because a gate with one necessary input at all-1 has g_H(x)<=that input, so almost surely one necessary input would imply f(s)<=s, contradicting A>1. Suppose by induction all limiting child cuts are at least j. Then a root cut <=j requires a singleton pivotal child cut <=j; if a=P(L_infinity<=j), independence gives a=E[1-(1-a)^K0]<a for a>0, by mean<=1 and strictness when K0>=2 with positive probability. (If D<1 strictness is immediate.) Thus a=0, starting at j=1, and L_l->infinity.

Fix an environment on S=1 satisfying all vertex polynomial bounds. For any r select a finite depth l with L_l>=r. In the conditional Bernoulli(t) evaluation to depth k, the boundary at l has independent subtree bits with failure probabilities O((k-l)^-beta) on the finitely many original winning c-vertices. Replacing original losing vertices by zero can only increase root failure, which then requires >=r winning vertices to fail. A finite union bound gives O(k^(-r beta)). Therefore, for every P>0,

    1-B_k(t)=O(k^-P) on S=1, almost surely.

This proof uses a fixed prefix depending on the environment, not an expectation over random prefix choices; all estimates are statements about the conditional Bernoulli evaluations in that fixed environment.

## 3. Transfer of the mean speed to the endogenous event

Let Z_k be the edge count of the actual first k levels. It is the generation size of a Galton-Watson tree with offspring M>=1; E Z_k=mu^k. For any a>log mu, Z_k<=exp(a k) eventually a.s. by Markov and Borel-Cantelli. Conditional on F_k, the depth-(n-k) descendant effective resistances are independent with the R_(n-k) marginal. Mark edges high if their descendant resistance is >=z=m_(n-k)/2. Their high-bit probabilities are at least delta>t. The Boolean cut test on the composite graph agrees with recursive gate evaluation: the complement has a terminal path iff a path of macro-edges can each be crossed by an all-low path. On a high cut every unit terminal flow has net signed current 1, so Cauchy-Schwarz bounds the sum of squared cut currents below by 1/|cut|. Thomson then gives R_n>=z/|cut|>=z/Z_k. Hence

    P(R_n < m_(n-k)/(2 Z_k) | F_k) <= 1-B_k(t).

Take k=floor(n^epsilon) with 0<epsilon<1. On S=1 the RHS is eventually <=n^-2. Intersect each failure with the F_k-measurable event that the RHS is <=n^-2; the unconditional intersection probability is <=n^-2. Borel-Cantelli yields the desired lower inequality eventually on S=1, without assuming independent depths. Submultiplicativity and m_k<=mu^k give

    log R_n >= log m_n - k log mu - log(2 Z_k)
              = log m_n - O(n^epsilon)

there. The upper tail P(R_n>m_n n^2)<=n^-2 gives log R_n<=log m_n+O(log n) everywhere a.s. Take countably many epsilon decreasing to zero to get the claimed pathwise bounds and log speed.

For f'(c)<1 we have an annealed exponential bound for the joint failure with S=1. Given F_k, the joint event probability is bounded both by B_k(c) and by 1-B_k(t), hence by their geometric mean. Jensen, and 0<=B_k(t)<=B_k(c)<=1, yield

    P(S=1, R_n<m_(n-k)/(2 Z_k))
       <= sqrt(E[B_k(c)(1-B_k(t))])
       <= sqrt(h_k + c-f^k(t)) <= K1 exp(-a1 k).

The leaf-count exception P(Z_k>exp(a k))<=exp(-(a-log mu)k) has the same form. Therefore with L=a+log mu (take a>log mu),

    P(S=1, log m_n-log R_n>L k+log 2)<=K2 exp(-a2 k)   (k<=n).

For arbitrary deviation x choose k=floor((x-log 2)/L) capped at n. For x>L n+log 2, use R_n>=1/Z_n (a unit cut energy bound on all-unit graph) and m_n<=mu^n, giving P(log m_n-log R_n>x)<=exp(2n log mu-x), exponentially small in x since L>2 log mu. Adjust constants for small x and rounding. The upper deviation always has tail <=exp(-x). Thus conditional centered log deviations have uniform exponential tails; summing at x a sufficiently large multiple of log n gives the O(log n) pathwise estimate.

Finally 1/Z_n<=R_n<=Z_n by unit flow along a path and unit cut. The normalized absolute logarithms have a uniform exponential tail beyond log mu+1, since P(log Z_n/n>u)<=exp(-n(u-log mu)). Consequently their finite powers are uniformly integrable. This proves conditional L^r convergence for all finite r.

For conductance the same transfer uses a high-conductance path: a flow along that path costs at most its length/z, so C_n>=z/Z_k. The dual Boolean gate is 1-g_H(1-input). If both rates are eligible, c<=1-c* because 1-c* is a positive fixed point of f when A,D>1, and c is its first positive fixed point. Thus B_k(c)+B*_k(c*)<=1 and the limiting events are disjoint; their probabilities sum to one exactly when no gap between those endpoints remains.

## 4. Complete phase law for series/parallel of random arity

At each vertex choose either a pure series path of N>=2 edges or N parallel edges, with arbitrary joint law of type and N and E N^2<infinity. Then

    A=E[N 1_series], D=E[N 1_parallel],
    f(s)=E[1_series (1-(1-s)^N)+1_parallel s^N].

If arity 2 a.s. the Boolean map is quadratic. Otherwise f'' is continuous and strictly increasing on (0,1): each nonbinary summand has strictly increasing second derivative, and differentiation twice is justified by E N^2. Consequently f'-1 is strictly convex. If A,D>1 it is positive at both endpoints and has integral zero, so it has exactly two zeros and f-s has exactly one interior zero c, crossing strictly downwards. In particular f'(c)<1, the dual first fixed point is 1-c, and the two events exhaust probability one. If A>1,D<=1, f-s first increases and then decreases to zero (the same convexity argument, or directly for arity 2); it is strictly positive in the interior, so c=1. For D=1 the strict increase of f'' and integral of f'-1 imply f''(1)>0: if f''(1)<=0, f'-1 would be strictly decreasing to zero and have positive integral. Thus at that endpoint attraction is quadratic, within the theorem. The dual gives the symmetric case. When A,D<=1, necessarily E N=2 and A=D=1, so N=2 almost surely and series probability 1/2. This is precisely the already verified critical binary model; the scaled n^(1/3) logarithm there implies zero linear speed.

It follows that in this entire random-arity model the log resistance has the complete a.s./L^r speed law. For deterministic series arity k and parallel arity l with probabilities p and 1-p, the two phase boundaries are p=1/k and p=1-1/l. If k or l exceeds 2 the equality endpoints have a nonzero speed in the opposite direction. In the mixed region the two distinct rates occur with probabilities c and 1-c as above, and both are the appropriate annealed moment rates.

For the positive direction of the pure series/parallel law, one also has

    log(A+E[1_parallel delta^N/(2N)]) <= lambda_R
         <= log(A+E[1_parallel/N]).

Indeed at a parallel gate of arity N the harmonic sum is at most the arithmetic sum divided by N^2 (Cauchy-Schwarz), and on the event all child resistances >=m_n/2 it is at least m_n/(2N), with event probability >=delta^N. Iterate the resulting first moment bounds. A symmetric inequality holds for lambda_C. In particular the lower rate is strictly greater than log A when the parallel type has positive probability.

## 5. Formal support and scope

[NetworkMoment105.lean](../sims/NetworkMoment105.lean), exact Git blob 306364574a0b22574e5e0692b865afaa1832db31, was compiled with Lean 4.36.0-rc2 (Std only). Five printed declarations: arbitrary rational-list Cauchy inequality for signed currents, the unit-cut energy inequality, private path product inequality, common-bridge two-path square inequality, and integer path-size moment coefficient bound. All use only standard Lean axioms. The graph-theoretic max-flow/min-cut and electrical variational principles, real-valued expectations and martingale proof are mathematical, not fully Lean formalized.

Galis--Gurel-Gurevich--Peled arXiv:2612.15319 studies convergence to zero/infinity for RHNs. Ding--He--Liang--Zheng arXiv:2609.23802 proves binary distance and resistance logarithmic speeds and first-moment equality, and near-critical resistance asymptotics. This manuscript does not claim their binary speed result as new. Its additional scope is the exact conditional speed, moment control, arbitrary two-terminal replacements satisfying the stated fixed-point attraction hypotheses, and the full random-arity series/parallel phase law with possible genuinely mixed signs. The critical binary result is taken from the separately verified A13 theorem, not counted here again. No exhaustive novelty clearance or independent review of the new network theorem yet.
