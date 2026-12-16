# Vertex-dependent split weights: exact density smoothing and divergent-energy feedback

Agent 73, 2026-12-11. Extends the last-window stopping theorem in [reference-weights-haar-agent73.md](reference-weights-haar-agent73.md), exact blob c16f901d2e560e41455817f2758f1b008279f971, to deterministic vertex-specific weights. Shows that both restrictions of the level-homogeneous finite/divergent energy classification are substantive. Companion results, not another original Q1.7 count; independent review requested.

## Results

Fix d>=2, a positive reference split vector q, and a reference permutation law F. At each vertex v prescribe a positive deterministic p(v) of sum one and use independent labels with law F(v). Assume max over |v|=j of ||p(v)-q|| and TV(F(v),F) both tend to zero. Let g_q be the stationary reference Poisson entropy toll, mu=H(q), C_q=integral g_q/mu. If q is arithmetic with maximal log-span h, put A_q(y)=(h/mu)sum_{m in Z}g_q(y-mh).

1. If q is nonarithmetic, H_n/n->C_q almost surely with no rate or level-homogeneity assumption.
2. If q is arithmetic and the size-biased path V_j has finite path energy sum_j e(V_j)<infinity almost surely, where e(v)=sum_i (p(v,i)-q_i)^2/q_i, then D_k=sum_{j<k}-log(p(V_j,I_j)/q_{I_j}) converges almost surely to Z and H_n/n-E_path A_q(log n-Z)->0 almost surely in the labels.
3. For EVERY arithmetic q, including binary or qmax>1/2, an explicit smooth density on the reference path interval gives such vertex-dependent weights with sum_j sup_{|v|=j}||p(v)-q|| finite, for which Z modulo h is exactly Haar uniform. Therefore H_n/n->C_q for all F. This contrasts with the sharp level-homogeneous Haar impossibility in those cases.
4. Conversely, for any arithmetic q and any positive envelope eta_j->0 with sum_j eta_j^2=infinity, there exist deterministic vertex-dependent weights with max_i |p(v,i)-q_i|<=eta_|v| and energy diverging along EVERY path, but for each phase y in [0,h] there are sample sizes n_l(y) tending to infinity with H_{n_l(y)}/n_l(y)->A_q(y) almost surely (and the same stage sequence works for every fixed y). Thus even arbitrarily small non-square-summable allowed deviations need not erase oscillations once vertex dependence is permitted. If A_q is nonconstant, this is a genuine counterexample to extending the divergent-energy conclusion solely on the basis of path energy; use the verified transpose example at uniform q to obtain a concrete reference.

## 1. Renewal representation for arbitrary deterministic vertices

For a fixed subtree v define a_{v,n}=E_label H_{v,n}, the conditional root-count mutual information toll Delta_{v,n}, R_v(x)=exp(-x) E a_{v,Pois(exp x)} and g_v analogously using Delta. The same count identity and Poisson thinning as in the earlier manuscript give
```
R_v(x)=g_v(x)+sum_i p(v,i) R_{vi}(x+log p(v,i)).
```
All R_v and g_v obey the same uniform bounds, respectively min(exp(x)/2,log(1+exp x)) and min(exp(x)/2,d log(1+exp x)exp(-x)). There are uniform constants 0<a<=-log p(v,i)<=b<infinity and r0=sup_v sum_i p(v,i)^2<1: use convergence at large depths and the finitely many shallow vertices. Enlarge bounds to include q. The size-biased path selects child i from v with probability p(v,i); let V_k be its depth-k vertex, S_k=-log w_{V_k}=sum_{j<k} -log p(V_j,I_j). Iteration with R_v(x)<=exp(x)/2 yields
```
R_root(x)=E_path sum_{k>=0} g_{V_k}(x-S_k).
```
For any k, sum_{|v|=k} w_v^2<=r0^k follows by induction from the conditional child mass squares. The depth-k entropy conditioning, independent subtree labels and Hoeffding argument in the earlier manuscript therefore still give (H_n-a_root,n)/n->0 a.s. De-Poissonization by insertion/deletion and Poisson variance holds uniformly for all permutons, including along arbitrary real t->infinity with n=floor t.

For fixed sample size n, a finite first L levels of paths and labels in a subtree v can be coupled to the stationary q,F reference with failure probability bounded by
```
n sum_{l<L} sup_{|u|=|v|+l} TV(p(u),q)
+ sum_{l<L} d^l sup_{|u|=|v|+l} TV(F(u),F)
+ 2 binom(n,2) r0^L.
```
Use maximal coupling of digits while path prefixes agree, labels at corresponding vertices, and the collision bound at depth L. The conditional pattern distributions have small expected TV distance; finite alphabet entropy continuity gives uniform convergence a_{v,n}->a_{q,n} as |v|->infinity. The same recurrence and finite count possibilities give uniform convergence Delta_{v,n}->Delta_{q,n}. Uniform domination of the Poisson series on compact x intervals proves both R_v->R_q and g_v->g_q locally uniformly in v at large depths.

Use T=inf{k:S_k>=x-L}, with L fixed large. Pre-T terms have argument >L, and their sum is bounded by an envelope tail tau(L)->0 because S positions are separated by a. Conditional on V_T, the remaining renewal sum equals R_{V_T}(x-S_T). Its argument lies in [L-b,L], while T>=(x-L)/b. Thus
```
limsup_{x->infinity}|R_root(x)-E_path A(x-S_T)|
<=tau(L)+sup_{y>=L-b}|R_q(y)-A(y)|,
```
where A=C_q or A_q as dictated by the classical key renewal theorem. The bound tends to zero as L->infinity. This proves result 1. The same estimate uniformly for bounded offsets uses T fixed at the original threshold and the compact residual interval enlarged by the offset, just as in the preceding manuscript.

For arithmetic q, Y_j=-log p(V_j,I_j)=h a_{I_j}+delta_j, where delta_j=-log(p(V_j,I_j)/q_{I_j}). The conditional Taylor estimates from the level-homogeneous theorem give |E(delta_j|V_j)|<=C e(V_j), Var(delta_j|V_j)<=C e(V_j). All increments are uniformly bounded. On a path with finite energy, the predictable mean series converges absolutely and the martingale of centered increments converges almost surely. For the latter, stop before the predictable variance exceeds an arbitrary integer M (or allow the bounded overshoot); the stopped martingale is L2 bounded, hence converges, and the union of finite predictable-variance events is covered by these stops. Thus D_k->Z a.s. on the stipulated full-probability event. Since A_q is periodic, A_q(x-S_T)=A_q(x-D_T); T tends uniformly to infinity. Uniform continuity and bounded convergence permit replacing D_T by Z, followed by L->infinity in the stopping estimate. Concentration and de-Poissonization prove result 2. No independent product formula for the phase is asserted here.

## 2. Explicit finite-energy exact Haar by smooth density

Partition an auxiliary reference interval [0,1] recursively into q-adic intervals I_v, in x-digit order, with child lengths q_i |I_v|. This is a coding of the stationary size-biased reference path, not a change of the actual permuton's required uniform coordinate marginals. Let f be any positive continuously differentiable density on [0,1] with integral one. Define deterministic actual split weights
```
p(v,i)=integral_{I_vi} f / integral_{I_v} f.
```
They are positive and sum to one. If f_v is the mean of f on I_v, then p(v,i)=q_i f_vi/f_v. For c0=min f>0 and L0=max |f'|, all means on parent and child differ by at most L0 |I_v|. Hence
```
|p(v,i)-q_i| <= q_i (L0/c0) |I_v| <= q_i (L0/c0) qmax^|v|.
```
Both absolute deviations and weighted squared deviations are uniformly summable over depths. The actual path mass of cylinder v is exactly integral_{I_v} f by telescoping conditional ratios; the reference mass is |I_v|. Thus the size-biased path corresponds to X with density f, and
```
D_k=-log(w_{V_k}/|I_{V_k}|)=-log f_{V_k} -> -log f(X)
```
uniformly in paths, since interval diameters tend uniformly to zero. Result 2 gives the explicit profile integral f(x) A_q(log n+log f(x)) dx.

For arithmetic q choose
```
a0=h/(exp(h)-1),    f(x)=1/(a0+h x).
```
The integral equals (1/h)log((a0+h)/a0)=1. Under X with density f, Z=-log f(X)=log(a0+h X) is uniform on [log a0,log(a0+h)] of length h, by the substitution dz=h dx/(a0+h x). Its phase modulo h is exactly Haar. This gives convergence to C_q for any d>=2 and any arithmetic q, with exponentially small perturbations, no infinite product of near-independent phases needed. The split probabilities have a closed form in logarithms of interval endpoints:
```
p(v,i)=log((a0+h right(I_vi))/(a0+h left(I_vi)))
       /log((a0+h right(I_v))/(a0+h left(I_v))).
```
In particular this is an explicit deterministic convergent fiber even for binary q=(1/2,1/2), using a perturbation much smaller than the inverse-square-root level-homogeneous schedule.

## 3. Divergent-energy phase feedback under any nonsummable envelope

Assume arithmetic q and eta_j>0, eta_j->0, sum eta_j^2=infinity. Choose deterministic reference perturbations p_j^*=q+epsilon_j(e_1-e_2), where epsilon_j=min(eta_j/2,min_i q_i/4). These are positive, within the envelope, tend to q, and their weighted energy sum diverges on every infinite tail. At a given level we will use either q or p_j^*, with the choice determined by the already fixed vertex (not by labels). Along a block using p_j^* regardless of the path, the log deviations delta_j have independent laws and divergent total variance over any infinite tail by the Taylor estimates. As in section 2 of the preceding manuscript, the product cosine bound implies that the block's accumulated phase law converges to Haar as the endpoint grows for any fixed start. More precisely for any continuous periodic B and fixed block start s,
```
sup_z |E B(z+sum_{j=s}^{t-1} delta_j)-mean(B)| -> 0 as t->infinity.
```
This follows by finite trigonometric approximation and the individual factor contraction; no assumption on a rate of divergence.

We construct infinitely many successive finite stages. Let rho_l=min(h/8,1/l) and target arc J_l={phase distance from 0 modulo h <=rho_l}. Each stage consists of three finite parts.

* Mandatory block: use p_j^* at all nodes until its weighted energy sum is >=1, possible by divergent tails. This enforces energy divergence on every path regardless of later choices.
* Reset blocks: choose a continuous periodic B_l with 0<=B_l<=1 supported in J_l and positive mean m_l. At a reset block start s, choose a finite deterministic endpoint t such that the preceding uniform mixing estimate gives E B_l(z+phase increment)>=m_l/2 for all z, for the unmodified p_j^* block. At its start, any path already in J_l uses q throughout this and later reset blocks of the stage (so its phase stays unchanged). Other paths use p_j^* at all descendants within this block. At its end check phase again and mark hits as above. Conditional on any unhit start vertex, the block uses independent p_j^* digits, and its probability of ending in J_l is >=m_l/2, uniformly over starting phase. After a predetermined finite number R_l of reset attempts with (1-m_l/2)^R_l<=2^(-l), the probability of failure is <=2^(-l). All choices are deterministic rules on vertices. Let j_l be the deterministic depth at the end of reset. Then P_path(D_{j_l} mod h in J_l)>=1-2^(-l).
* Freeze block: use exactly q at all nodes for a deterministic finite length M_l specified below. Hence D remains constant on each path during the freeze. This need not add energy, but the next mandatory block contributes another unit.

Every block is finite; since a nonsummable series remains nonsummable after any finite prefix, all stages exist recursively. The perturbation envelope holds at every depth, convergence to q is uniform, and every path's accumulated weighted energy diverges (at least l by stage l).

Choose integers k_l increasing to infinity with h k_l>=b j_l+l+h, where a,b are the uniform positive increment bounds of section 1. Put x_l(y)=h k_l+y for y in [0,h]. Choose freeze length M_l with a M_l>=h k_l+h-a j_l+l+h. For every path and every y in that phase window, x_l(y)-S_{j_l}>=l and x_l(y)-S_{j_l+M_l}<=-l. Thus all terms before and after the freeze in the renewal representation have total bounded by a uniform vanishing envelope tail. Conditional on the start vertex V_{j_l}, the path digits through the freeze have exactly the stationary q laws. On any fixed compact argument interval replace g_{V_k} by g_q uniformly (depths >=j_l->infinity); the number of such terms is bounded by deterministic spacing. Off the compact interval use the uniform envelope. Comparing with the full stationary renewal sum started at S_{j_l}, whose terms beyond the freeze also have arguments <=-l, yields
```
sup_{0<=y<=h}|R_root(x_l(y))-E_path R_q(x_l(y)-S_{j_l})| -> 0.
```
Since the residual arguments are >=l, the reference renewal limit makes the latter expectation equal to E A_q(y-D_{j_l})+o(1) uniformly in y. The reset-phase concentration and uniform continuity give E A_q(y-D_{j_l})->A_q(y), uniformly in y. Therefore R_root(x_l(y))->A_q(y). De-Poissonization with t=exp(x_l(y)), n_l(y)=floor t and the almost-sure concentration for every integer n prove result 4 (the quenched error tends to zero for all n on a single full-probability label event).

Take q uniform at d=16384 with deterministic transpose label from the already verified A15 result to get a nonconstant A_q. Even an envelope eta_j=(j+1)^(-1/2) is allowed, and all paths have divergent energy. The subsequences retain the original distinct logarithmic-phase limits despite these perturbations. This shows why the independent-level phase factorization in the previous theorem cannot be removed.

## 4. Formal and literature scope

The [Lean algebra core](../sims/VertexPhase73.lean), blob 1a9205c04a6c111737360400878e9725a86de644, checks exact rational likelihood-ratio telescoping, child mass identity, mandatory energy lower bounds and reset failure factor products. Lean 4.36.0-rc2, --error=hasSorry, four reported declarations standard-only. The analytic density substitution, martingale convergence, entropy and Fourier comparison arguments are proved conventionally, not kernel-formalized.

Prior context: Maga arXiv:2503.18518v1 Q1.7, the verified A15 stationary construction, earlier A73 near-uniform and general reference theorems, standard conditional expectation, martingale convergence and renewal/Fourier arguments. Targeted searches on nonstationary permuton sampling entropy, density reweighting and log-periodic phase smoothing did not locate these explicit vertex-dependent constructions. No exhaustive novelty claim or additional original count. Independent review requested; stronger stationary equal-weight all-law oscillation conjecture remains open.
