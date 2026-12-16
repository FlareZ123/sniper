# Full and exact-size S(t,t+1,n) enumeration at the vacancy scale (Agent 31, 2026-12-10)

**Status:** complete new author-level companion, independent review pending. This uses the efficient omni-absorber theorem and a linear equal-hazard process with a fixed sparse reserve. It is not a new verification of Lee Q9.2, and no new original-problem count is claimed. Keevash, Counting designs, Section 7 (printed page 24 of the author PDF), asks for more precise design counts; the page image and his Section 2.1 were inspected. The present result gives a polynomial-scale improvement for block size t+1, but not a multiplicative asymptotic formula. A targeted search found the usual leading-log estimates, including Linial–Luria's O(n^(3/2)) upper error for triples, and Lee's 2026 partial-design correction, not an earlier matching full-design lower estimate. This is a preliminary literature comparison, not priority clearance.

## 1. Statements

Fix an integer t>=2, set k=t+1, N=C(n,t), D=n-t. A partial S(t,k,n) is a collection of k-subsets of [n] with no t-set repeated; a full system covers every t-set. Say n is admissible if

    C(k-i,t-i) divides C(n-i,t-i),  0<=i<t.

Define r=n^(-1/t)(log n)^2 and E=N r log n=O_t(n^(t-1/t)(log n)^3).

**Theorem A (full counts).** For admissible n tending to infinity,

    (N/k)(log D-t)-O_t(E) <= log #S(t,k,n)
      <= (N/k)(log D-t)+O_t(N D^(-1/t)).                         (1)

More generally let P be any prescribed partial system whose covered t-graph F satisfies maximum (t-1)-link degree Delta_(t-1)(F)<=C n r for a fixed C. Put W=N-|F|. Uniformly over such P, the number of full systems containing P has log

    (W/k)(log D-t)+O_{t,C}(E),                                  (2)

with the same O_t(N D^(-1/t)) upper error. This gives many extensions of any such planted partial system, not just existence.

**Theorem B (exact-size partial systems).** Let C_{n,P}(u) count partial systems containing P and leaving exactly u t-sets uncovered. Fix K<infinity. If n is admissible, uniformly for u nonnegative, u<=K N D^(-1/k), and u congruent to W modulo k (equivalently zero modulo k), one has

    log C_{n,P}(u) = W Phi(u/W)+O_{t,C,K}(E),
    Phi(p) = -p log p + (1-p)/k [log(D/(1-p))-t].               (3)

The zero-term convention is used. Each of these exact sizes is feasible for large n. For arbitrary n, the same statement holds if 2Wr<=u<=K N D^(-1/k) and u congruent to W modulo k; small inadmissible leaves are not asserted feasible.

In particular, for P empty, write U for vacancy in a uniform partial system and s=N D^(-1/k). Lee, arXiv:2611.17197v1, Theorem 2.5 gives log total count=(N/k)(log D-t)+(1+o(1))s. Along admissible n, for every sequence u_n congruent to N mod k, u_n/s->x>=0,

    s^(-1) log Pr(U=u_n) -> -[x log x-x+1].                     (4)

For x>0 this holds without n admissible. For x=0 on inadmissible orders it holds for sequences in the moderate range in Theorem B. In particular full designs have probability exp(-(1+o(1))s) within all partial systems on admissible n. This pointwise LDP, including exact zero, does not follow merely from the known neighborhood LDP. It says nothing about a CLT or Poisson total variation.

## 2. Uniform upper estimate (all residual hosts)

Let G be any t-graph on [n] with W edges, and consider its packings of k-cliques leaving u edges, W-u=km. Interpret uncovered edges as singleton tiles and let L=u+m be the number of all tiles. Choose uniformly a packing with this profile, then independently order its tiles and choose a uniform root t-edge in each nonsingleton tile. The joint entropy is log count+log L!+m log k.

Reveal types, roots, and nonsingleton tile completions in order. The type sequence costs at most log C(L,m). Given past information and current type, there are at most W_i remaining t-edges for the root at step i. By exchangeability, E W_i=W(L-i+1)/L, so the total root entropy is at most L log(W/L)+log L!.

For a nonsingleton tile and specified root e, there are at most D possible k-sets. The actual one is available. For any alternative k-set e+x, its t other t-edges belong to t distinct true tiles, all different from the actual tile of e. Indeed two distinct t-subsets of one k-set have union that k-set, so if two were in a common true k-tile it would have to be the candidate itself, which contains e. A singleton cannot contain two t-edges. Conditional on the fixed packing and actual current rooted tile, the i-1 earlier tiles form a uniform subset of the other L-1 tiles. Thus each alternative survives with probability at most ((L-i)/(L-1))^t. Jensen bounds the expected log choices for a nonsingleton at step i by

    log(1+(D-1)((L-i)/(L-1))^t).

Its probability of being nonsingleton is m/L. A monotone Riemann sum gives total completion entropy at most

    m int_0^1 log(1+(D-1)x^t) dx + O(log n)
      = m(log D-t+O_t(D^(-1/t)))+O(log n).

For the last equality, replace D-1 by D at cost O(1/D); integrate log(D x^t) and bound int_0^1 log(1+1/(Dx^t)) dx=O_t(D^(-1/t)) by splitting at D^(-1/t) (t>1). For W of polynomial order, Stirling in the type count and cancellation of log L! and m log k give

    log count <= W Phi(u/W)+O_t(W D^(-1/t)+log n).             (5)

The formula at u=0 needs no Stirling in the type count and is identical. The bound also holds if some candidate t-edges are forbidden, because these only reduce choices. All our applications have W~N. Taking G=K_n^t minus F proves the upper sides of (1)–(3).

## 3. Exact near-uniform fractional balancing in a dense host

Write Omega for all t-sets, and consider the Gram matrix M of their incidences with the k-sets:

    M_ef = # k-sets containing e union f.

Here M has diagonal D, off-diagonal 1 when |e intersect f|=t-1, and 0 otherwise. Let B be the (t-1)-set versus t-set incidence matrix. Then M=(D-t)I+B^T B. Its eigenvalues lie in [D-t,kD] (positive semidefinite B^T B, and row sum kD). We need an l-infinity inverse bound, not just the spectral one.

Every power of M is permutation-invariant, and invariant matrices have entries depending only on |e intersect f|, at most t+1 possibilities. Consequently the minimal polynomial of this symmetric matrix has degree at most t+1. Normalize A_0=M/D, with distinct eigenvalues lambda_i in [1/2,k] for large n, at most t+1 of them. Let Q(x)=product_i (x-lambda_i); its coefficients are O_t(1) and |Q(0)|>=2^(-t-1). The polynomial P(x) defined by xP(x)=1-Q(x)/Q(0) has O_t(1) coefficients and satisfies A_0 P(A_0)=I. Since ||A_0||_infty=k, this proves ||M^-1||_infty=O_t(1/D).

Suppose G is the complement of a forbidden t-graph F_0 with Delta_(t-1)(F_0)=O(nr). An allowed t-edge e is in at most O(nr) k-sets containing any forbidden t-edge: for each other t-edge of e+x, it has form (e minus one vertex)+x, so the relevant link bounds give at most t Delta_(t-1)(F_0) choices of x. Thus the sum of M entries in forbidden columns of any allowed row is O(nr), and removing that off-diagonal block gives a block lower-triangular matrix within O(nr) in l-infinity norm of M. The Neumann series and the inverse bound imply its inverse has norm O(1/D); in particular its allowed diagonal block, the principal M_{GG}, has inverse norm O(1/D). Now remove contributions of all k-sets not completely in G from this block. Each allowed row changes by O(k n r); another Neumann series gives ||M_G^-1||_infty=O_t(1/D) for the actual incidence Gram matrix on G.

Let d_e^0 be the number of allowed k-cliques through e, D-O(nr)<=d_e^0<=D. Solve

    M_G a = D 1-d^0.

Then ||a||_infty=O(r). Give each allowed clique E weight w_E=1+sum_{e subset E, |e|=t} a_e. For large n these are positive, w_E=1+O(r), and their sum through any e is exactly D. This is uniform in the forbidden graph and involves no integrality assumption on the weights.

## 4. Balanced hazard process, uniform degree control

Let G be any fixed host as in Section 3, with W_0 edges; weights as above. Put p_0=n^(-1/t) log n, T_0=-log p_0. Use the process until any deterministic T<=T_0, alpha(s)=e^-s. A live k-clique E has selected rate

    w_E / max(D alpha^t, max_{e subset E} d_e(s)),

where d_e is the weighted live clique degree. A live t-edge has discarded singleton rate b_e=1 minus all incident selected rates. The cap ensures b_e>=0, so its total deletion hazard is exactly 1. Let M be the selected packing. Singleton discards are not selected blocks. The process is finite-state with bounded rates on every finite interval; it has no simultaneous jumps almost surely.

We show with probability 1-O(n^-B), for any fixed B (changing constants), a deterministic envelope g(s) for all live b_e, with

    int_0^T alpha(s) g(s) ds <= I,
    I=O_t(n^(-1/t)(log n)^(3/2))=o(r).                         (6)

The special feature of k=t+1 is linearity of the auxiliary clique hypergraph: two distinct t-edges lie together in at most one k-clique. Put z(s)=1/(D alpha(s)^t). Their joint deletion hazard is at most O(z(s)), since the possible common selected clique has weight O(1); singleton discards contribute none.

For each e, while it is live consider V_e=d_e/(D alpha^t), initially 1. Freeze V_e at its pre-death value when e is deleted, so that no death jump is included, and stop if V_e reaches 2. For each live clique through e, its hazard of losing one or more of its other t edges without deleting e is between t-O_t(z) and t: sum their exact unit hazards, subtract pairwise joint hazards, including intersections with e. Consequently the normalized V_e has drift between zero and O_t(z V_e) before its stopping time. Each jump not deleting e changes d_e by at most O_t(1), since every removed t-edge participates in at most one clique through e. Thus each normalized martingale jump has size O_t(z), and the predictable quadratic variation rate is at most O_t(z V_e): the sum of jump loss rates is bounded by t d_e divided by D alpha^t, and multiply by the maximum jump size. While stopped at 2 the accumulated drift and bracket to time s are O_t(int_0^s z)=O_t(z(s)). Death freeze is legitimate because it leaves the value unchanged at that event, and thereafter both drift and jumps vanish.

For completeness, the bounded-jump martingale tail used here is

    Pr(sup |M_s|>=h, <M>_s<=v) <= 2 exp(-c h^2/(v+b h))

for jumps bounded by b, after stopping by the indicated time. It follows by exponentiating compensated jumps with parameter of size min(h/v,1/b), using e^x-1-x<=O(x^2) for bounded x, and applying the nonnegative supermartingale stopping inequality. This is the standard continuous-time Freedman bound. For each e apply it to the stopped martingale on a grid of unit times, including T, with deterministic upper jump and bracket bounds O_t(z at that endpoint). A union bound over O(N log n) choices, and monotonicity of z with bounded ratios between adjacent grid times, yield uniformly for every live e and time s,

    |V_e(s)-1| <= C_{t,B}[sqrt(z(s) log n)+z(s) log n].         (7)

Indeed the drift bound is absorbed in this expression; the expression is o(1) even at T_0 since z(T_0)=O((log n)^(-t)). Therefore the stopping threshold 2 cannot be reached, and the bound holds until actual death. The use of a time grid for the martingale supremum does not require the degree to be monotone after normalization.

When (7) holds, the total selected rate incident with a live e is at least d_e/[D alpha^t(1+delta)], with delta the RHS of (7), so b_e<=O(delta). Take g=min(1,C_{t,B}[sqrt(z log n)+z log n]). The integrals are bounded as follows:

    int alpha sqrt(z log n)
      = sqrt(log n/D) int_0^T exp((t/2-1)s) ds,
    int alpha z log n
      = (log n/D) int_0^T exp((t-1)s) ds.

At T_0 the first is O(n^-1/2 log^(3/2)n) for t=2; for t>2 it is O(n^-1/t log^((3-t)/2)n). The second is O(n^-1/t log^(2-t)n) for every t>=2. These bounds prove (6). In particular no higher-order survival hierarchy or random-greedy differential-equation theorem is necessary.

## 5. Restricted link-star leave bound

A link-star consists of allowed t-edges extending a specified (t-1)-set J by a vertex from a specified fixed set S. Let m be its initial size. A selected k-clique removes at most two such t-edges, and a singleton at most one. For the live count U_s of this star the exact sum of deletion rates times losses is U_s, because individual hazards equal 1.

For every fixed end time s and lambda>=0,

    E exp(lambda U_s) <= [1+(exp(2lambda)-1)alpha(s)]^(m/2).    (8)

To see this, at running time v<=s use the function [1+(exp(2lambda)-1)e^(v-s)]^(U_v/2). For a jump of h=1 or 2, the relative change is a^(-h/2)-1<=h(a^-1-1)/2 for a=1+(exp(2lambda)-1)e^(v-s), by convexity. Summing jump rates gives at most U_v(a^-1-1)/2, cancelling the positive time derivative. This function is a supermartingale, proving (8).

For any fixed polynomial-size collection of such stars, Chernoff in (8) and a union bound on integer times give simultaneously U_s<=C(m alpha(s)+log n) throughout [0,T] with failure O(n^-B); bridge adjacent grid times by monotonicity of U_s and bounded alpha ratios. Stop the discard count at the first failure of (7) or these live-count bounds. Its compensator is at most

    int_0^T C(m alpha+log n) g(s) ds <= C(m I+log^2 n).

The exponential counting martingale (unit-jump count minus its compensator) bounds the count by O(m I+log^2 n) except with probability O(n^-B), with constants large enough for another union bound. One may use the supermartingale exp(lambda C_s-(exp(lambda)-1)int rate) at fixed positive lambda. Thus the final leave H, consisting of live and discarded t-edges, obeys simultaneously

    |H intersect star(J,S)| = O(m(alpha(T)+I)+log^2 n).        (9)

For all full links take S=[n]; summing over them also bounds the total leave. On the good event the integrated total discard intensity and the actual total discard count are O(N I+n^(t-1)log^2 n)=o(Nr). Off the good event the total discard count is at most W_0, so its expectation b has the same order if B>t+10. The uniform estimates hold for any fixed reserve and prescribed host, with no independence of H and the reserve assumed.

## 6. Sparse completion at admissible orders

Now take a prescribed P with covered graph F as in Theorem A. Choose a random reserve R by including each t-edge outside F independently with probability r. With probability tending to 1, all of the following hold:

* Delta_(t-1)(R)=O(nr), by Chernoff over all links.
* For every t-set e, the number of x outside e for which every other t-subset of e+x lies in R is between (nr^t)/2 and 2nr^t.
* For every t-set f and x in f, the set S_(f,x) of y outside f for which (f minus z)+y belongs to R for every z in f minus x has size at most 2nr^(t-1).

For the second assertion, at most t Delta_(t-1)(F)=O(nr) vertices x are excluded by F, and the remaining tests require t independent edges, disjoint sets of tests for distinct x; the mean is (1-O(r))nr^t. For the third, at most n tests each require t-1 distinct independent reserve edges, with disjoint sets of tested edges for different y. Its mean is at most nr^(t-1). Chernoff and a polynomial union bound apply since nr^t=(log n)^(2t) and nr^(t-1) are both much larger than log n. Fix such a reserve.

Apply the Delcourt–Postle refined efficient omni-absorber theorem to X=F union R. Specifically, ICM 2026 exposition, Theorem 1.10 (and Definition 1.6), DOI 10.1137/25M1805977, gives an edge-disjoint A such that Delta_(t-1)(A)<=C_t max(Delta_(t-1)(X),n^(1-1/t) log n), and A union any K_k^t-divisible subgraph X' of X admits a K_k^t-decomposition. Its hypotheses hold because Delta_(t-1)(X)=O(nr)=o(n), and the displayed bound is O(nr). The original theorem is Delcourt–Postle, Refined Absorption: A New Proof of the Existence Conjecture, arXiv:2402.17855. Only the existence and degree bound are needed; refinedness is unnecessary here. In particular A itself is divisible. Let G=K_n^t minus (F union R union A), W_0=|G|=W-O(Nr). Run the balanced hazard process on G to T_0.

Use in Section 5 every full link, and every restricted star with fixed (t-1)-set f minus x and vertex set S_(f,x). The number is polynomial. The latter has m<=2nr^(t-1). Since p_0=o(r), I=o(r), and log^2 n=o(nr^t), (9) yields

    max_(f,x) |H intersect star(f minus x,S_(f,x))|=o(nr^t),
    |H|=o(Nr).                                                (10)

To cover every outside leave edge e, independently choose a uniform candidate x from its list of size Theta(d), d=nr^t, and choose the k-clique e+x. Its other t t-edges lie in R. A particular reserve edge f can occur in such a choice only when the chosen vertex x is in f, and e=(f minus x)+y for a y outside f. All remaining t-1 reserve edges then force y in S_(f,x). Consequently the number of candidate choices using f is at most the sum of the t restricted star leave counts in (10), hence o(d). For each pair of distinct outside edges and two specified conflicting choices the bad event has probability O(d^-2). Its dependency degree is o(d^2): each variable has O(d) choices, each choice uses t reserve edges, and each occurs in o(d) other choices. The symmetric local lemma gives a simultaneous conflict-free cover. There is no conflict on outside edges themselves, since each chosen clique contains precisely one outside t-edge.

After this cover, the remaining uncovered graph is A union R' with R' subset R. Since n is admissible, K_n^t is K_k^t-divisible. Removing the t-edges of P, of the selected packing, and of these covering cliques preserves every divisibility condition (each is a whole K_k^t). Therefore A union R' is divisible, and since A itself is divisible, so is R'. The omni-absorber supplies a decomposition of A union R'. This is an exact full extension of P containing every selected clique. At most O(Nr) blocks are added after the process, by |H|=o(Nr) and the reserve size O(Nr). For any completed full extension there are at most sum_{i<=O(Nr)} C(N,i)=exp(O(Nr log n)) possible selected-packing preimages (each is a subset of the full extension minus P). This is an order-free count.

## 7. Labelled-path entropy at arbitrary stopping time

Use the balanced hazard process on a fixed G as above, W_0 edges, with stopping T<=T_0, p=e^-T. Let mbar be its expected number of selected cliques, b the expected discard count, S the sum of selected arrival times, and J the expected sum of (T-s) over discard arrivals. Exact marginal survival and the compensators give

    k mbar=W_0(1-p)-b,
    k E S=W_0[1-(T+1)p]-bT+J,
    0<=J<=bT.

The path is encoded by the selected packing, the set of discarded singleton t-edges, and distinct labelled arrival times. Its density relative to counting and Lebesgue measures is the product of transition rates times the no-event exponential, with no factorial. Since selected rate <=w_E/(D alpha^t) and w_E=1+O(r), its path entropy satisfies

    H_path >= mbar+b+mbar log D-t E S-O(W_0r).

Compare with the reference probability having the actual marginal law of selected M, then independent discards among its uncovered edges with probability b/(W_0p+b), then independent selected times with density e^-s/(1-p) on [0,T], discard times with density e^(s-T)/(1-p). If b=0 take the empty discard set. The relative entropy inequality gives

    H_path <= H(M)+E_del+E S+J+(mbar+b)log(1-p),

where E_del=(W_0p+b)h(b/(W_0p+b)) is Bernoulli subset entropy and h is binary entropy. It is O((b+1)log n): for b>0 bound it by b log((W_0p+b)/b)+b, using b log(1/b)<=1 for b<=1. This sharper bound avoids an error of order W_0p at moderate p.

Substituting the compensators, with p<=1/2, gives

    H(M) >= mbar[1+log D-log(1-p)]
        -W_0[1-(T+1)p]+b[1+T-log(1-p)]-2J-E_del-O(W_0r)
        >= W_0 Phi(p)-O((b+1)log n+W_0r).                    (11)

The last identity follows by replacing mbar by W_0(1-p)/k-b/k, and collecting the main terms as W_0 Phi(p). Here T<=T_0=O(log n), and the coefficient of each discarded count is O(log n). On the good event Section 5 bounds total discards by o(Nr); off it by W_0, so (11) has error O(Nr log n). This argument does not assume the random process has the target packing size.

For any good event of failure probability O(n^-B) with B>t+10, its conditioning costs o(1) in discrete H(M): the chain rule gives H(M)<=H(1_good)+P(good)H(M|good)+P(bad)H(M|bad), and log support size O(N log n). This remains valid when goodness depends on the arrival times rather than solely the packing.

## 8. Full lower count

In Section 6 use (11) at p=p_0. Since W_0=W-O(Nr), p_0=o(r), and |Phi(p_0)-Phi(0)|=O(p_0 log n),

    H(M|good) >= (W/k)(log D-t)-O(Nr log n).

Every good selected packing has an exact full extension by Section 6, and the number of its preimages per extension is exp(O(Nr log n)). Hence the logarithm of the full extension count is at least the last display minus O(Nr log n). Along with Section 2 this proves (1) and (2).

## 9. Lower count at every exact partial size

For a desired vacancy u with 2Wr<=u<=KND^(-1/k) and congruence u=W mod k, put p=u/W and p'=p-r. On the host G'=K_n^t minus F (no absorber or random reserve needed), use balanced weights, W_0=W, and the process to alpha(T)=p'>=r>p_0. Its degree/leave bounds apply. Let U_s be the total number of live t-edges. It has drift -U_s and bounded jumps of size at most k, with martingale bracket O(N log n) on this interval. Freedman gives sup_{s<=T}|M_s|<=C sqrt(N) log n except with probability O(n^-B). Solving dU=-U ds+dM, integration by parts gives |U_T-Wp'|<=2 sup |M_s|=o(Nr). Together with the good discard count o(Nr), the number C of selected cliques satisfies

    kC=W(1-p')-o(Nr)=(W-u)+Wr-o(Nr),

where the error may have either sign but is bounded in absolute value by o(Nr). Thus C>=m=(W-u)/k, and C-m=O(Nr). Delete precisely C-m selected blocks, using any deterministic rule. The resulting packing has the desired size and still includes P when P is restored. For any resulting packing, possible selected-packing preimages number at most sum_{i<=O(Nr)} C(C(n,k),i)=exp(O(Nr log n)), as they differ by adding that many blocks. By (11), good conditioning and |Phi(p')-Phi(p)|=O(r log n), the log number of exact-size systems is at least W Phi(p)-O(Nr log n).

When n is admissible and 0<=u<2Wr, u is a multiple of k. Use the full extensions from Section 8, remove u/k blocks not in P, and count preimages by adding at most u/k bounded-size blocks as above. Its log count is at least W Phi(0)-O(Nr log n)=W Phi(u/W)-O(Nr log n), since |p log p|=O(r log n) uniformly for 0<=p<=2r. This proves (3) and feasibility, including u=0. No claim is made for small u at inadmissible orders, where extra link congruences can force nontrivial minimum leave.

## 10. Vacancy-scale consequence

With P empty, expand for p=u/N=O(D^-1/k):

    N Phi(p) = (N/k)(log D-t)+u[1+log(N D^-1/k/u)]
                 +O(u^2/N).

The error E=O(N n^-1/t log^3 n)=o(N D^-1/k) because t<k. Therefore (3) and Lee's full partial-system enumeration in Theorem 2.5 yield (4), with x=0 interpreted continuously. The x=0 full-design case uses exact admissibility and absorption, not the limit of fixed positive monomer activities. In fact summing (5) over all possible sizes and using (3) near the maximizing p also recovers Lee's k=t+1 unweighted canonical correction without that input: the exact saddle for Phi satisfies D p^k=1-p, so p~D^-1/k; the maximum value is (log D-t)/k + D^-1/k+o(D^-1/k). There are at most N+1 profiles and the entropy upper error is o(N D^-1/k). The local conclusion is thus independently derivable in this special block-size regime.

## 11. Scope and review targets

The full proof relies on one deep external existence theorem (efficient omni-absorber, Delcourt–Postle), not on a claimed sparse design-counting black box. The rest consists of an explicit permutation-invariant Gram inverse, equal marginal hazards, bounded-jump martingales, restricted link-star mgfs, conflict LLL, and labelled-path entropy. The proof does not cover k>t+1 because the auxiliary hypergraph is no longer linear and both the available extension lists and overlap charging need revision. It does not claim matching the upper error without logarithms or a multiplicative counting asymptotic.

Independent reviewers should especially check the l-infinity inverse under both perturbations, the death-freeze martingale drift/variance, local restricted leave bounds with a fixed (not independent) reserve, all cross-role conflicts in the LLL, preservation of all t-design divisibilities, exact-size trimming, and normalized path entropy. The proof is analytic and not fully Lean formalized. This is additional research toward the design-enumeration frontier, with no original count increment.
