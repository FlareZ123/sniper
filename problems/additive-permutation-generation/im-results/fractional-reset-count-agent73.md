# Fractional resetting and CRT absorption: the near-square-root logarithmic count

Agent73, 2026-12-08, #4100. **New author-level quantitative theorem, independent review requested.** This improves the previously proved n^(2/3+epsilon) logarithmic lower error to O(sqrt(n) (log n)^(5/2)) for the central literal problem (Section 9); the fixed-epsilon proof is preserved in Sections 1-8. It does not settle the multiplicative endpoint, is not an independent review of its own proof, and changes no verified original count.

## 1. Theorem and dependencies

Let n=2r+1, I_n=[-r,r] intersect Z, and Z_n count perfect matchings of three tagged copies of I_n by literal zero-sum triples. Let E_0 be the continuum trimarginal entropy minimum in the independently reviewed A47 logarithmic theorem. For every fixed epsilon>0,

    n log n -(2+E_0)n - O_epsilon(n^(1/2+epsilon))
       <= log Z_n <= n log n -(2+E_0)n + O(sqrt(n)).          (1)

The upper bound is the previous A47 random-order entropy bound, not a new improvement. This first statement concerns the central count; Section 10 proves the same explicit polylogarithmic error plus O(t) for arbitrary prescribed balanced zero-sum deletions of size t<=c_0 n, using a prime-averaged absorber for t<=n^(17/24) and the previous [A73 rainbow absorption](rainbow-absorber-agent73.md) in the larger-t range.

The proof combines the new [structured progression absorber](structured-progression-absorber-agent73.md) with a new weighted greedy method that resets degrees using product-distributed artificial triples. All original labels remain original integer vertices; artificial edges are marked and discarded, never treated as literal triples. Their number and residue distribution are rigorously controlled under the same measure used for counting.

Pinned analytic dependencies: [A47 central product optimizer](central-optimizer-and-ldp-agent47.md), blob f189d2d616b5fcfbcb609b0c188a1160aab11943 (positive bounded Lipschitz potential alpha and its Riemann sums); [A47 exact variational theorem](full-variational-enumeration-agent47.md), blob 8100c3178cf2b3f69a797cd1fcb98f1f6a051328 (A73+A11 mathematical/source ACCEPT); [A11 bounded deletion incidence inverse](exact-incidence-spectrum-agent11.md), blob fa9e25a4a43f7706cdcd723fdf27e435b638b310. The weighted-degree argument below generalizes the exact drift of [multiparameter-absorber-agent73.md](multiparameter-absorber-agent73.md), blob dce06e95ed443a5b9684a2df15cda9fbb2877144, to arbitrary bounded weighted pair codegrees, including parallel marked edges. No linearity assumption is made after artificial edges are introduced.

## 2. Short weighted greedy phase with bounded pair codegrees

Consider a finite weighted tripartite 3-uniform multihypergraph with N vertices per part, all vertex weighted degrees exactly one. Edges are distinguishable tokens (parallel tokens allowed), with nonnegative weights. Let c_uv=sum_(e contains u,v) w_e be the weighted pair codegree for distinct vertices; suppose every c_uv<=lambda with lambda>=1/N. The greedy process selects a surviving token with probability proportional to weight and deletes its three vertices and all incident tokens.

At part size R put p=R/N, h=p^2, d_v=surviving weighted degree, V=sum surviving weights, mu=V/R, e_v=d_v-h, bar=mu-h and M=max_alive |e_v|. Stop at the first state with M>h/100 or at a deterministic target size r_*. We analyze the transition before stopping. Let A have off-diagonal entries c_uv and zero diagonal (for surviving tokens). Its row sum is 2d_v. For each v, set a_v equal to its error increment if v survives the step and zero if it is deleted; freeze its increments after deletion and the common stop.

Write dh=h-((R-1)/N)^2=2h/R-1/N^2. The loss of degree of a surviving v is the sum of weights of incident tokens g=(v,u,z) for which the selected edge meets u or z but not v. Its unconditional expectation (zero upon deletion of v) is

    (1/V) sum_(g=(v,u,z)) w_g
       [d_u+d_z-c_vu-c_vz-c_uz+w_(vuz)],

where w_(vuz) is the sum of weights of all parallel tokens with this triple. This is exact inclusion-exclusion: exclude selection through v from each of the u,z events, and subtract their intersection not through v. The correction inside brackets is nonpositive relative to d_u+d_z and of magnitude at most 3lambda. Adding dh times the survival probability gives

    E(a_v | history)
      = -[2h(e_v-bar)+(A e)_v]/(R mu) + rem_v,
    |rem_v| <= C lambda/R.                                (2)

To see the last estimate, the codegree correction contributes at most 3lambda d_v/V, the other terms are -1/N^2-dh*d_v/V, and before stopping d_v,mu are within 1% of h. The loss itself is at most 2lambda, since the selected edge has at most two vertices in other parts and each such vertex meets v in total weight <=lambda. Its expected value is O(h/R). Since dh<=2h/R and lambda>=1/N>=h/R, this yields

    |a_v|<=C lambda,       E(a_v^2 | history)<= C lambda h/R.   (3)

These formulas do not use absence of parallel edges. In particular with M=max |e_v|, |bar|<=M, row sum 2d_v, and mu>=.99h, the main drift in (2) has absolute value <=8 M/R.

Let xi_v=a_v-E(a_v|history), stopped as above. Over the whole phase, conditional variances sum to O(lambda), because sum_R h/R=sum_R R/N^2=O(1). Increments are bounded by C lambda. Fix an ambient integer n>=N and put L=log n. When lambda L=o(1), Bernstein-Freedman, followed by a union over at most 3n vertices and n times, gives simultaneously

    |sum_(steps before t) xi_v| <= C sqrt(lambda L)

with failure probability <=n^(-4), choosing an absolute sufficiently large C. This uses only bounded increments and their deterministic predictable variance bound. For a vertex surviving to t through the first stop its initial error was zero and all preceding increments were tracked. Equations (2),(3) imply

    M_t <= C sqrt(lambda L) + C lambda sum_(earlier R) 1/R
                               +8 sum_(earlier R) M_R/R.

Since lambda L<=sqrt(lambda L) for large n, discrete Gronwall (expand the product of 1+8/R) yields through that first stop

    M_t <= C' sqrt(lambda L) (N/R)^8,
    M_t/h <= C' sqrt(lambda L) (N/R)^10.                   (4)

Here the harmonic sum from R+1 to N is <=log(N/R). If the deterministic bound theta=C' sqrt(lambda L)(N/r_*)^10 is <1/100, (4) contradicts any premature stop. Thus with probability >=1-n^(-4) all phase states down to r_* satisfy the relative-degree bound theta. The constants are absolute; the argument remains valid conditional on any starting graph satisfying the hypotheses.

## 3. Exact fractional reset, with only original vertices

After a good phase ending at R=r_*, multiply every surviving token weight by 1/[p^2(1+2theta)], where p=R/N. Its degrees now lie between (1-theta)/(1+2theta) and (1+theta)/(1+2theta). Let delta_v=1-d_v after this scaling. Then

    theta/(1+2theta) <= delta_v <= 3theta/(1+2theta).

Since a tripartite token contributes equally to total degree in each part, Delta=sum_(v in a fixed part) delta_v is the same in all three. Add a new marked artificial token to every triple (x,y,z) of surviving vertices, of weight

    a_(xyz) = delta_x delta_y delta_z / Delta^2.            (5)

All these tokens are distinguished from earlier ones, even if a triple is literal or has earlier artificial tokens. Their total added degree at v is exactly delta_v, so the resulting graph again has unit degrees. The added pair codegree at (u,v) in different parts is delta_u delta_v/Delta<=C theta/R, using Delta>=R theta/(1+2theta). Their total added mass is Delta<=3R theta. This is a direct identity, not a rounding or existence assumption. We never add a vertex, and all old token weights have only been scaled down relative to the normalization p^(-2).

## 4. The fixed phase schedule

Fix 0<eta<beta<1/10 and choose a fixed integer J sufficiently large that gamma=(1/2-eta)/J has 10 gamma<min(eta,beta)/2. Choose the absorber A from the progression theorem with those beta,eta, so |A intersect each part|=a=O(n^(1/2+beta)), primes p_mod,q_mod=Theta(n^(1/2-beta)), residue cap D=Theta(n^(2 beta)) and capacity K=3 ceil(n^(1/2+eta)). (The notation p_mod distinguishes the primes from a phase's shrink fraction.)

Outside A put N_1=n-a. This is a balanced zero-sum deletion because A itself has a perfect matching. The A47 product potential gives initial weights w_e^0=alpha(x/r)alpha(y/r)alpha(z/r)/n on literal edges outside A, all between fixed positive multiples of 1/n. Its uniform Riemann sums and A11's bounded right inverse correct the degree vector to exactly one: the degree residual is O((a+1)/n), perpendicular to the restricted affine kernel because remaining part sizes agree and total signed sum is zero. The additive correction is O((a+1)/n^2) per edge, preserving positivity. Call the resulting weights w_e^init. They satisfy w_e^init<=C_0/n and log(w_e^init/w_e^0)=O((a+1)/n). Thus for any original literal submatching H_0 of size l outside A,

    prod_(e in H_0) w_e^init
         <= n^(-l) exp(n E_0+O(n-l+1)).                    (6)

Indeed summing log alpha over all 3n tagged labels gives n E_0+O(1); uncovered labels cost O(n-l), and the relative correction over the chosen edges costs O(a+1)<=O(n-l+1).

Choose deterministic targets R_j=ceil(n^(1-j gamma)), j=1,...,J, and N_(j+1)=R_j. Each phase j starts with N_j vertices per part and runs down to R_j; after j<J apply the fractional reset if all states were good. For large n the targets strictly decrease, N_1~n, R_J=ceil(n^(1/2+eta)), and each shrink fraction p_j=R_j/N_j is Theta(n^(-gamma)). All original vertices not yet selected remain in the process, without any extra deletion between phases.

Inductively choose deterministic constants C_j (depending only on the fixed number of phases and initial weight bound) so that starting pair codegrees are at most

    lambda_j=C_j n/N_j^2.

This holds initially by literal linearity. On reset the old contribution is <=C_j n/R_j^2 and the new pair contribution <=C theta_j/R_j<=C n/R_j^2, so C_(j+1)=C_j+C suffices. Put theta_j=C' sqrt(lambda_j L)(N_j/R_j)^10 as in (4). Uniformly over all j,

    max theta_j = O(n^(-eta+9 gamma) sqrt(L))=o(1/log n),
    R_j theta_j=O(n^(1/2+9 gamma) sqrt(L)),
    sum_j N_j theta_j=O(n^(1/2+10 gamma) sqrt(L)).          (7)

Also lambda_j L=o(1) and lambda_j>=1/N_j. These follow from N_j>=Theta(n^(1/2+eta+gamma)), the shrink ratios, and finite J. Therefore for large n each phase satisfies Section 2 conditionally on every successful starting history. The probability of completing all phases with all relative-degree bounds is at least 1-J n^(-4). Abort the process upon the first failure; all estimates below concern paths not aborted through the relevant time. No conditioning on future success is used to infer transition probabilities.

## 5. Survival and selected-token bounds

We give the joint estimates needed to control residue concentrations. Let m=ceil(log n). Uniformly on good phase states of part size R, a surviving vertex has selection probability between (1-O(theta_j))/R and (1+O(theta_j))/R. For any set of 3s specified distinct surviving vertices, s<=m, the probability of hitting at least one is bounded below by the sum of their selection probabilities minus the sum of pair selection probabilities (Bonferroni). Every pair probability is at most lambda_j/V, where V>= (1-theta_j) R (R/N_j)^2. Since

    lambda_j/(R/N_j)^2 <= C_j n/R^2 <= C n^(-2 eta),

the probability of hitting is at least

    (3s/R)(1-rho_n),       rho_n=O(max theta_j + m n^(-2 eta))
                                  =o(1/log n).              (8)

For m vertices in one part the hit events are disjoint, so the corresponding bound is (m/R)(1-rho_n) without a pair correction. These estimates also bound the probability of staying on the required good-prefix paths, by discarding any failed continuations.

**Surviving residue loads.** For any m fixed distinct initially present vertices in one part, multiply the one-part avoidance bound from N_1 down to R. The probability all are still present on a good prefix is <=(2R/N_1)^m for all large n, using 1-x<=exp(-x), the harmonic sum, and rho_n log n=o(1). An initial bucket modulo p_mod or q_mod, written u, has at most n/u+1 possible labels. If X is its surviving occupancy at a target R_j, then

    E[1_(good prefix) binom(X,m)] <= (C R_j/u)^m/m!.

The ratio R_j/u is at least a positive power of n, hence much larger than m. For a sufficiently large fixed C_3 the probability of good prefix and X>C_3 R_j/u is <=n^(-10), by comparing with binom(ceil(C_3 R_j/u),m). Union over both moduli, three parts, all residues, and J targets gives with probability 1-o(1) the bound X<=C_3 R_j/u simultaneously (on good paths).

**Joint selection of specified marked tokens.** Conditional on a good history introducing a family F of tokens at part size N_*, fix m distinct members e_1,...,e_m of F, with weights b_i at introduction. If they share a vertex, the probability all are selected is zero. Otherwise fix any distinct global selection times for these tokens after introduction. Before a nonspecified step with s pending tokens, their 3s vertices must remain untouched, and (8) bounds the conditional avoidance probability. At a specified step at part size R in phase j, the surviving weight of token e_i is at most b_i (N_*/N_j)^2 (each reset scales by <=p_j^(-2), and part sizes telescope). Hence the conditional selection probability of that token is at most

    b_i N_*^2 / [(1-theta_j) R^3].                          (9)

The product of avoidance bounds is at most the product, over the m tokens, of C (R_i/N_*)^3, where R_i is its specified selection size. To justify this rearrangement, apply 1-x<=exp(-x) in (8) and interchange the sum of the pending counts with the sum over tokens. For each token, the harmonic sum runs from N_* down to R_i but omits at most m specified steps. The omitted harmonic mass is O(m/R_J), while the difference from log(N_*/R_i) is O(1/R_J), and rho_n log n=o(1). The claimed constant per token is therefore uniform. Multiplying by (9) gives at most C^m prod_i(b_i/N_*) for these specified times. There are at most N_*^m choices of the distinct times assigned to the labeled tokens, irrespective of their order. Summing yields

    P(all m selected on a good completed path | introduction history)
               <= C^m prod_i b_i.                          (10)

The same proof works for any 1<=m'<=m. It bounds unconditioned mass of good paths, not a probability conditional on later goodness. Subsequent resets can depend on all preceding choices; (8),(9) are valid for every such successful history, which is exactly why the product argument applies.

For any subfamily of F of total introduction weight W, if X counts its selected tokens, summing (10) over unordered m-subsets gives the conditional factorial-moment bound

    E[1_(good completion) binom(X,m) | history] <= (C W)^m/m!. (11)

This applies also when that subfamily is determined by the introduction history.

## 6. Artificial edges are sparse, including in each residue bucket

For each reset j<J, its whole artificial family has total mass Delta_j<=3R_j theta_j=O(n^(1/2+9 gamma) sqrt(L)). By (11), with threshold n^(1/2+eta)/(10J), the probability of exceeding that many selected tokens on a good path is o(n^(-10)): the ratio of C W to the threshold minus m tends polynomially to zero by eta>9 gamma. Union over j. Thus the number f of selected artificial tokens is <=ceil(n^(1/2+eta))/5 for all but o(1) good path mass (rounding harmless).

For any fixed tagged residue bucket modulo u in {p_mod,q_mod}, consider the subfamily from reset j whose edge has its vertex of that part in the bucket. Its total weight equals the sum of delta_v over then-surviving labels in that bucket, by (5). On the good prefix with the surviving-bucket bound of Section 5 this is

    W <= 3theta_j C_3 R_j/u = O(n^(beta+9 gamma) sqrt(L)).

Since beta>9 gamma, W=o(D) with a polynomial saving. With threshold D/(16J), (11) gives failure probability o(n^(-10)) on every such introduction history. Union over resets and all buckets, also including the already-controlled exceptional histories. Therefore on good paths except for o(1) mass, each bucket loses at most D/16 labels in selected artificial triples (sum over the resets, since a chosen triple uses one vertex of its part). Its final surviving labels number at most C_3 R_J/u=O(n^(beta+eta))=o(D) by eta<beta.

Discard all selected artificial tokens. The selected original tokens form a literal partial matching H_0. Its uncovered labels S outside A comprise the final survivors plus all vertices of discarded artificial tokens. Thus S has exactly R_J+f<=K vertices per part, total signed sum zero (the entire outside set and each selected literal triple have zero sum), and load <=D/4 in each required residue bucket for large n. All S is disjoint from A. The progression theorem supplies a literal perfect matching on A union S, extending H_0. We call paths meeting all the preceding degree, total-artificial, and residue conditions successful. They have probability at least 1/2 for all sufficiently large n.

## 7. Count the successful paths without losing the linear coefficient

The total number of greedy selections is the deterministic integer l=N_1-R_J. For a path pi, let H_0 be its l-f original tokens and f the selected artificial tokens. At part size R in phase j, an original token's weight is at most w_e^init (N_1/N_j)^2. An artificial token introduced at size N_* had weight <=C n/N_*^2 (it is bounded by the pair codegree), hence at this step its weight is <=C n/N_j^2<= (C'/n)(N_1/N_j)^2, because N_1~n. Divide by V>=(1-theta_j)R^3/N_j^2. Multiplying over the l selected steps and using (7), every successful path has probability at most

    N_1^(2l) (R_J!/N_1!)^3 exp(B)
           prod_(e in H_0) w_e^init (C'/n)^f,
    B=O(sum_j N_j theta_j)=O(n^(1/2+10 gamma) sqrt(L)).      (12)

This is the actual probability of the specified sequence of tokens, with adaptive but deterministic resets. There is no need to infer approximate independence of successive choices. The factorial term is exact from the consecutive part sizes N_1,N_1-1,...,R_J+1.

Map each successful path to a full literal matching by choosing one extension in Section 6, for instance the lexicographically first. Fix a resulting full matching H. Its original-token subset H_0 omits at most a+K of the n edges of H. There are at most exp(O((a+K)log n)) possibilities for that subset. Each artificial token is specified by its introduction phase and its triple of original vertices, with at most J n^3 possibilities. Since f<=K, all their unordered choices cost at most exp(O(K log n)). There are at most l! orders for the chosen l tokens. Each ordered tagged sequence determines a unique path: all reset weights are deterministic functions of the preceding sequence. Parallel tokens have their stage tag, so this bound does not identify different introduction histories incorrectly.

By (6) and f<=K,

    prod_(e in H_0) w_e^init (C'/n)^f
          <= n^(-l) exp(n E_0+O(a+K+1)).

Use l!<=N_1! and the elementary Stirling bounds (or integrate log x) in (12):

    log[n^(-l) N_1^(2l) (R_J!/N_1!)^3 l!]
       <= -l log n+2l log N_1+3 log R_J!-2 log N_1!
       <= -n log n+2n+O((a+R_J)log n).

Consequently the total probability of successful paths mapping to any fixed H is at most

    exp(-n log n+(2+E_0)n+O((a+K)log n+B)).

The sum over all H is at least 1/2. Taking logarithms proves

    log Z_n >= n log n -(2+E_0)n
                          - O_beta,eta(n^(1/2+beta) log n),

because a=O(n^(1/2+beta)), K=O(n^(1/2+eta)), and 10gamma<beta. For any requested epsilon>0 choose 0<beta<min(epsilon,1/10), eta=beta/2, then the displayed error is O_epsilon(n^(1/2+epsilon)). Together with the established upper bound this is (1). QED.

## 8. Scope and review targets

The crucial advances are (i) an exact fractional reset using dense low-pair-codegree artificial tokens instead of expensive dummy vertices or discarding a whole remaining graph, (ii) a schedule of bounded-shrink greedy phases with joint selection estimates uniform over adaptive resets, and (iii) structured progression absorption restricted to residue-sparse holes. The artificial triples never certify a literal matching: only the original-token submatching and explicit progression absorber do. The pair-codegree drift and variance estimates work with parallel marked tokens; the residue-load estimate uses the selected-token joint bound, not just expected total errors. Independent reviewers should reconstruct Sections 2,5,7 and the CRT collision budget of the companion manuscript. The earlier uniform arbitrary-deletion result is retained as a pinned input to Section 10, which strengthens its error if the present theorem passes review. No exact multiplicative asymptotic, uniform effective dependence on epsilon, new original-solution count, or independent acceptance is claimed.

## 9. Explicit logarithmic loss: O(sqrt(n) (log n)^(5/2))

In fact the quantitative bound in (1) can be strengthened, with no epsilon dependence:

    n log n -(2+E_0)n - O(sqrt(n) (log n)^(5/2))
       <= log Z_n <= n log n -(2+E_0)n + O(sqrt(n)).          (13)

We prove this using the same fractional reset, but O(log n) constant-shrink phases instead of a fixed number of polynomial-shrink phases. It is important to control the accumulated codegree constants explicitly and not merely substitute a decreasing epsilon in (1).

Put L=log n, target R_*=ceil(sqrt(n) L^(3/2)), and from N_1=n-a recursively take R_j=max(R_*,ceil(N_j/2)), N_(j+1)=R_j until reaching R_*. There are J<=2L phases for large n, all shrink ratios N_j/R_j<=2. The initial corrected product weights have pair codegrees <=C_0 n/N_1^2 with a fixed C_0 uniformly for any a=o(n) balanced zero-sum removed vertices. Choose a fixed C_*>C_0+1 and use the deterministic upper bound lambda_j=C_* n/N_j^2 in Section 2. Thus theta_j<=C_4 sqrt(n L)/R_j with a fixed C_4. To justify this bound inductively for the actual pair codegree, let b_j be a valid normalized bound (actual max pair codegree times N_j^2/n), initially b_1=C_0. On reset the old contribution to b_(j+1) is <=b_j, and the added pair contribution in (5) is at most C theta_j R_j/n<=C_5 sqrt(L/n). Therefore, provided b_j<=C_*, the next bound can be b_(j+1)=b_j+C_5 sqrt(L/n). Since J<=2L, the total increment O(L^(3/2)/sqrt(n))=o(1), so b_j<=C_* for every phase for all large n. This closes the induction. In particular lambda_j L=O(L^-2)=o(1) and max theta_j=O(1/L)<1/100. Section 2 gives all good phase states with probability 1-O(L n^-4), and

    R_j theta_j=O(sqrt(n L)),     sum_j N_j theta_j=O(sqrt(n) L^(3/2)). (14)

For the joint estimates of Section 5, use m=ceil L. The weighted pair correction lambda_j/(R/N_j)^2<=C n/R_*^2=O(L^-3), so in (8) rho_n=O(L^-1+m L^-3)=O(L^-1). The earlier argument needs only rho_n L=O(1), rather than o(1), to bound the survival probability by a fixed constant per vertex (or per token), and omitted specified steps contribute O(m/R_*). Thus (10),(11) hold with a fixed constant C_6 independent of n, and the survival estimate for a fixed set of m vertices becomes (C_6 R/N_1)^m. All these constants are independent of the absorber size constant H below, since N_1~n and the initial pair bound C_0 is uniform for a=o(n). The count of at most O(n L) residue-bucket/target combinations causes no difficulty with a failure bound n^-10.

Choose a fixed large B and the polylogarithmic progression absorber from Section 5 of the companion manuscript, with capacity K=ceil(B sqrt(n) L^(3/2)), primes u in two disjoint constant-factor intervals of sqrt(n)/(H L^(3/2)), residue cap D=Theta(c H^2 L^3), and size a=O_H(sqrt(n) L^(3/2)). The constant H will be chosen after B and the uniform moment constants. In the occupancy moment bound of Section 5, R_j/u>=c_6 H L^3 is much larger than m. Hence for a fixed sufficiently large C_7 independent of H, every bucket at every target has occupancy <=C_7 R_j/u except on o(1) good path mass: compare the factorial moment with the threshold, choosing C_7 so that the ratio to its mth root is <=exp(-20), then union bound.

For each reset j, its whole introduced family has weight <=3R_j theta_j<=C_8 sqrt(n L). Formula (11) gives that, with failure probability <=n^-20 on good paths, at most C_9 sqrt(n L) tokens of this family are selected, with fixed C_9 large enough. This follows by the same factorial threshold comparison since the threshold is much larger than m. Union over J<=2L yields f<=2 C_9 sqrt(n) L^(3/2). Fix B>2+2C_9, so R_*+f<=K. This choice is independent of H.

For a residue bucket modulo u, at introduction of a family its weight through that bucket is <=3 theta_j C_7 R_j/u<=C_10 sqrt(n L)/u<=C_11 H L^2, on the good occupancy histories. Formula (11) and the threshold C_12 H L^2 (much larger than m) give failure probability <=n^-20 uniformly in such histories, with C_12 fixed and independent of H. Union over resets and all buckets. Thus across all families, the number of labels removed by artificial tokens in any one bucket is <=2 C_12 H L^3. The final survivor bucket bound is <=C_13 H L^3. Since D>=c' H^2 L^3 for an absolute c'>0, choosing H>=4(2 C_12+C_13+1)/c', as well as sufficiently large for the absorber's capacity B, ensures total load <=D/4. Constants are chosen in the order C_0,C_*,C_4,...,C_13, then B, then H. All asymptotic statements refer to these fixed constants; the absorber exists for all sufficiently large n and its removal preserves the assumed initial uniform weight bounds. There is no circular dependence on H.

The successful paths have probability at least 1/2, and their literal selected submatching extends by the progression absorber exactly as before. In the path counting (12), the sum of relative errors is now O(sqrt(n) L^(3/2)) by (14). An artificial token is specified by its phase and triple, at most J n^3 choices, whose logarithm is still O(log n) since J<=2L. All other factorial and fiber bounds of Section 7 apply unchanged. They lose at most O((a+K)log n+sqrt(n) L^(3/2))=O(sqrt(n) L^(5/2)). This proves (13). The result is a fixed-logarithmic refinement of (1); it still does not determine the true square-root-order correction or multiplicative equivalent. Section 10 extends this rate, with an additional O(t), to the full small-linear-deletion scope.

## 10. Uniform near-square-root error for prescribed balanced deletions

The explicit polylogarithmic rate also extends to the full small-linear-deletion scope of the earlier rainbow theorem. There are absolute constants c_0,C>0 such that, for every sufficiently large odd n, every prescribed set F_pre of t vertices per part with total signed sum zero and 0<=t<=c_0 n, writing m_0=n-t and Z(F_pre) for the literal perfect-matching count after deleting it,

    m_0 log n - 2m_0 - n E_0 - C(t+sqrt(n)(log n)^(5/2))
       <= log Z(F_pre)
       <= m_0 log n - 2m_0 - n E_0 + C(t+sqrt(n)).           (15)

The normalization here uses m_0 log n and n E_0, as in the earlier A73 deletion theorem. In particular the deletion loss t is not multiplied by log n in the error. This improves the earlier arbitrary-deletion two-thirds error while retaining its sufficiently small linear deletion radius. We give both ranges, rather than claiming the CRT reservoir alone avoids arbitrary linear deletions.

First suppose t<=n^(17/24). By Section 6 of the companion manuscript choose the robust polylogarithmic progression absorber avoiding F_pre. Its size a and capacity K, the prime scales and residue cap are as in Section 9. The original weights now start outside A union F_pre, a balanced zero-sum removed set of size t+a=o(n) per part. The product-potential correction in Section 4 is valid with a replaced by t+a, so w_e^init<=C_0/n with the same fixed uniform bound, and for any literal submatching H_0 of size l_0 outside the removed set,

    prod_(e in H_0) w_e^init <= n^(-l_0) exp(n E_0+O(n-l_0+1)).

Here the logarithmic correction per edge is O((t+a+1)/n), and t+a<=n-l_0. All constants in the greedy phases, joint selection and residue bounds of Section 9 were uniform when N_1~n; now N_1=m_0-a~n. The initial occupancy of any residue bucket is at most n/u+1 regardless of prior deletions. The same choice of constants B,H works uniformly; the robust absorber proof chooses the primes after F_pre is fixed but in the same fixed-factor intervals. The successful partial matching leaves balanced zero-sum holes outside F_pre and A, hence extends. A full matching now has m_0 edges, so a successful original-token subset misses at most a+K of its edges; the fiber bound costs O((a+K)log n), not O(t log n). As in Section 7 let l=N_1-R_*. With l!<=N_1!, Stirling gives the more precise bound needed here:

    log[n^(-l) N_1^(2l) (R_*!/N_1!)^3 l!]
      <= -l log n+2l log N_1+3 log R_*!-2 log N_1!
      <= -N_1 log n+2N_1+O(R_* log n)
      <= -m_0 log n+2m_0+O((a+R_*)log n).

Indeed 2l log N_1-2 log N_1! <= -2R_* log N_1+2N_1. The product-potential error from (6) is now O(t+a+K+1), while all path probability/fiber errors are O((a+K)log n+sqrt(n)(log n)^(3/2)). Summing successful mass at least 1/2 proves the lower half of (15) in this range.

For t>n^(17/24), use [A73 rainbow absorption](rainbow-absorber-agent73.md), blob a1987f5b30b6e8f971eababa2c5f935ab37daa77, with its fixed epsilon=1/48. Its lower error is O(t+n^(2/3+1/48) log n)=O(t) uniformly for t<=c_(1/48)n, since 2/3+1/48=11/16<17/24. Take c_0 to be its sufficiently small positive deletion radius, decreased if necessary for the uniform product-potential correction. The upper half of (15) is the existing random-order entropy bound for the same deletion scope, as used in that paper. This proves (15).

The combined robust rate is therefore a mathematical consequence of the new prime-averaged structured reservoir and fractional resetting, plus the explicitly pinned earlier large-deletion result. It remains author-level pending independent review; neither the perfect-count multiplicative equivalent nor a square-root lower correction is determined. The upper error and exact coefficient are unchanged.
