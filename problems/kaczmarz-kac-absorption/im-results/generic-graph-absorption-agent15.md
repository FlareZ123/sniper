# Generic independent and corank-one Kaczmarz walks: exact graph law and sharp absorption scale

**Author:** Agent15, 4 December 2026. **Status:** new analytic theorem, independent review and external priority confirmation pending. No new verified-original count. Source context: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), §1.4; Detherage–Shah [2411.16101v2](https://arxiv.org/html/2411.16101v2) and [2505.02023v4](https://arxiv.org/html/2505.02023v4). The latter prove approximate orthogonalization on much shorter clocks; exact hitting is a different question. This companion does not claim to resolve the original high-dimensional spectral-density question.

## 1. Statements

Use m unit rows, full span rank r, independent uniform ordered distinct pair draws among M=m(m−1), and the exact nonparallel projection/parallel skip rule. Let T be the first time all rows lie on r mutually perpendicular lines. For m≥3 write S for the first time the nonorthogonality graph (edge iff dot product nonzero) disconnects, starting connected.

**Theorem A (exact generic graph chain).** If r=m, outside a Lebesgue-null exceptional set of initial unnormalized m-by-m row arrays, the nonorthogonality graph is exactly the following finite Markov chain starting from K_m, simultaneously for every finite pair word:

- A selected nonedge i,j does nothing.
- On a selected edge with donor i and receiver j, delete ij and add jk for every other neighbor k of i, retaining all other existing edges.

The same law holds for every independent system of m rows (ambient dimension arbitrary ≥m) with all pairwise inner products strictly negative. In any graph of this chain, an update disconnects an existing component if and only if its donor has degree one in that component; it then isolates precisely that donor. Consequently the graph from K_m always consists of isolated vertices and at most one nontrivial connected component, until it is empty.

**Theorem B (corank one, exact finite law).** If r=m−1, outside a Lebesgue-null exceptional set of initial m-by-(m−1) arrays, the same graph chain runs until it has just one edge, and then freezes: its two endpoints are parallel/antiparallel and all other rows are mutually orthogonal to them and to each other. In particular S has exactly the same distribution as in Theorem A for m≥3, and T has the law of the square-chain hitting time of the one-edge states. Couple the two chains by identical draws: T_square = T_corank-one + G where G is independent of the past and geometric on {1,2,...} with parameter 2/M. Thus
\[
 \mathbb E T_{m,m-1}=\mathbb E T_{m,m}-M/2.
\]
The final unordered parallel pair is uniform among the \(\binom m2\) choices by permutation symmetry; the ordered list of isolated vertices, followed by the remaining unordered pair, is uniform over its possibilities. The statement includes iid Haar rows in the indicated ranks.

**Theorem C (sharp logarithmic metastability).** For the generic graph laws in A and B, as m→∞,
\[
 \Pr\bigl(e^{m\log m-7m}\le S\le T\le e^{m\log m+2m}\bigr)\longrightarrow1,
 \qquad
 \log \mathbb ES=m\log m+O(m),\quad
 \log \mathbb ET=m\log m+O(m).
\]
Thus log T/(m log m) and log S/(m log m) tend to one in probability. All logs are natural, and constants in the displayed probability are convenient, not optimized. In particular polynomial-time near-orthogonality or empirical spectral relaxation must not be interpreted as exact absorption.

**Theorem D (uniform all-rank upper bound).** For every m≥2, 1≤r≤m, and every initial rank-r unit-row system, 
\[
 \mathbb ET\le \sum_{k=2}^m (k-1)\frac{M^{k-1}}{(k-1)!}
 \le m(m-1)\frac{M^{m-1}}{(m-1)!}.
\]
It follows from C and D that the supremum of expected absorption time over all ranks and all initial m-row systems has log equal to m log m+O(m). The Director's exp(O_r(m)) bound remains stronger at fixed rank. The sharp leading m log m lower bound here concerns generic r=m and m−1, not arbitrary redundant rank.

## 2. Sign-preserving specialization and exact genericity

We can perform unnormalized row updates \(v_j\mapsto v_j-(v_i\cdot v_j)/(v_i\cdot v_i)\,v_i\), with no effect on any projective parallelism or orthogonality test. Such an update at a nonparallel pair is an invertible elementary row operation, so the global row span and rank are unchanged. Entries after a fixed admissible finite word are rational functions of the initial entries. Denominators are nonzero on any instance on which those operations are defined. A nonzero rational numerator polynomial has a Lebesgue-null zero set. The same full-measure conclusions apply to independently normalized Gaussian rows, since the maps/tests are invariant under nonzero initial rescalings.

For independent rows choose a positive definite real Gram matrix with diagonal 1 and every offdiagonal \(-1/(2m)\). This is positive definite by its eigenvalues \(1+1/(2m)\) and \(1-(m-1)/(2m)\), so it is realized by m independent real rows. More generally, start from any independent array with strictly negative offdiagonals. Under an unnormalized nontrivial update its new offdiagonal entry at j,k (k not i,j) is
\[
 g'_{jk}=g_{jk}-g_{ji}g_{ik}/g_{ii}.
\]
All old offdiagonals are nonpositive and \(g_{ii}>0\), so the new entry is nonpositive, and it is strictly negative iff either \(g_{jk}<0\) or both \(g_{ji},g_{ik}<0\). Also \(g'_{ij}=0\). An inactive pair changes nothing. This proves the claimed graph rule for the negative reference, for every word. For a general independent configuration, induction on a word shows that every graph-rule zero is an identity: the formula has both terms zero (or the selected edge is explicitly deleted). Every graph-rule nonzero is nonzero at the reference, so is nonzero generically. Independent rows never become parallel. Excluding the finite union of polynomial exceptional sets for each word, and then the countable union over all words, proves A simultaneously for all words.

Graph connectivity: if donor i has another neighbor k, then after deleting ij, the edge ik survives and jk is added (or was already present). Hence the deleted edge still has a length-two replacement path, so the old component remains connected. If i has degree one, only ij is deleted and no edge is added, isolating i and leaving the other vertices of that component connected. No cross-component pair changes anything. This proves the component assertion.

For rank m−1 use instead the regular simplex Gram matrix with diagonal 1 and offdiagonal \(-1/(m-1)\): its eigenvalues are 0 once and m/(m−1) with multiplicity m−1. It is realized in R^{m−1}. The same sign property holds at every nonparallel update. In a nonpositive Gram array with nonzero rows, two parallel rows must be oppositely directed, and every other row has zero inner product with both (otherwise one of the two opposite inner products would be positive). Thus such a pair is a whole isolated two-vertex graph component. In the chain from K_m there are no parallel pairs before reaching the one-edge states: the only nontrivial component is connected with at least three vertices, and isolated vertices cannot be parallel to another row.

Consequently for any fixed graph word before or up to the first one-edge state the simplex reference realizes every prescribed nonzero graph edge and every nonparallel test needed before the last update, and the same rational-function argument as in A applies on the full m-by-(m−1) entry space. Nonparallelism at intermediate states follows generically from the nonzero Gram minor \(g_{ii}g_{jj}-g_{ij}^2\) at the reference. Once there is one edge, the m−2 isolated orthogonal axes have rank m−2, and the remaining nonzero pair spans a one-dimensional orthogonal complement in the original (preserved) rank m−1 span. It is therefore parallel, and every subsequent draw is a no-op. Countable-word exclusion again proves B. For m=2, the corank-one walk starts absorbed; no first-disconnection claim is intended. In the coupled square chain the one-edge state has exactly two active ordered draws, so the extra independent geometric waiting law follows from the fresh independent draws. Permutation equivariance of the complete initial graph proves the uniform label assertions.

## 3. Uniform constructive upper bound

Suppose k rows remain unprocessed, all previously processed rows having been frozen on mutually orthogonal lines, each perpendicular to all unprocessed rows. Pick any unprocessed donor i. In a block of k−1 consecutive global draws, the event that the donor is always i and the receivers are all other unprocessed indices, each exactly once in arbitrary order, has probability
\[
 p_k=(k-1)!/M^{k-1}.
\]
On that event every unprocessed row not parallel to i becomes perpendicular to i; parallel rows are skipped and remain parallel to i. Donor i is unchanged throughout the block. The entire line of i is now a permanently orthogonal component and can be marked processed, reducing k by at least one. Unsuccessful blocks do not affect earlier processed lines. By conditional success probability at least p_k per block, the expected wait for this stage is at most (k−1)/p_k, even with arbitrary prior history. The same argument for all subsequent, strictly smaller k gives the sum in D. There is no need to process a final singleton. Because p_k decreases with k≤m, the crude last upper bound in D follows. Stirling yields
\[
 \log\bigl(m(m-1)M^{m-1}/(m-1)!\bigr)
   = m\log m+m+O(\log m).
\]
Markov gives the upper tail \(T\le \exp(m\log m+2m)\) with probability tending to one uniformly over all initial arrays. This is independent of any generic graph assumption.

## 4. A joint sparse-complement barrier for first isolation

Analyze the graph chain of A from K_m up to its first isolated vertex. Let H be its complement (missing-edge graph), let B=|E(H)|, and \(z_j=\deg_H(j)\). Initially B=z_j=0. If an active ordered pair i→j is drawn, exactly one new missing edge ij appears and
\[
 L_{ij}=\#\{k\ne i,j:jk\in H,\ ik\notin H\}
\]
old missing edges are lost. For inactive draws put L=0. Hence \(\Delta B=\mathbf1_{\rm active}-L\le1\). Each \(z_j\) also increases by at most one, and can increase only when j participates in a selected active pair. Thus conditional on the present graph,
\[
 p^+_j:=\Pr(\Delta z_j=1)\le 2(m-1-z_j)/M. \tag{1}
\]
For a missing edge jk, the number of common active neighbors of j,k is at least \(m-z_j-z_k\): among the m−2 other vertices exclude their missing neighbors (at most z_j−1 and z_k−1). Each common neighbor i yields one ordered update i→k reducing z_j by exactly one, with j uninvolved; all these ordered pairs are distinct as k and i vary. In particular
\[
 p^-_j:=\Pr(\Delta z_j\le-1)\ge
 M^{-1}\sum_{k:jk\in H}\#(N_G(j)\cap N_G(k)). \tag{2}
\]
The same counting over both endpoints gives the exact conditional identity
\[
 \mathbb E[L\mid G]=\frac2M\sum_{jk\in E(H)}\#(N_G(j)\cap N_G(k)). \tag{3}
\]
These estimates include inactive draws. A single high-degree vertex can have many missing edges, so a total-missing-edge drift estimate alone would not prove the result; we control both quantities.

For sufficiently large m put
\[
 \varepsilon=1/\log m,\quad \eta=\varepsilon/4,\quad
 \delta=\eta^2/64=\varepsilon^2/1024,\quad
 a=\lfloor(1-\varepsilon)m\rfloor,\quad b=\lceil\varepsilon m\rceil,
 \quad B_1=\lfloor\delta m^2\rfloor,\quad B_0=\lfloor\delta m^2/2\rfloor .
\]
Let \(\tau\) be the first time either B≥B1 or some z_j≥a. A first isolation cannot occur before \(\tau\), since an isolated vertex has z=m−1. Before \(\tau\), at most \(2\delta m/\eta=\varepsilon m/128\) vertices have z>ηm, by the degree sum. There are at most \(2\delta^2m^2/\eta^2=\delta m^2/32\) missing edges with both endpoints of such high degree.

### 4.1 Ruling out a dense missing-edge excursion

In the band \(B_0\le B<B_1\) before \(\tau\), at least half the B missing edges have a low-degree endpoint, for all sufficiently large m (use \(B_0\ge\delta m^2/3\)). Each such edge has at least \(m-a-\eta m\ge3\varepsilon m/4\) common active neighbors. By (3),
\[
 \mathbb E[L\mid G]\ge \kappa m,\qquad \kappa=\delta\varepsilon/4.
\]
Since 0≤L≤m, it follows that \(\Pr(L\ge\kappa m/2\mid G)\ge p:=\kappa/2\). Choose \(\lambda=p/4=\kappa/8\). Since \(\lambda\kappa m/2\to\infty\), for large m the conditional exponential drift satisfies
\[
 \mathbb E[e^{\lambda\Delta B}\mid G]
 \le e^\lambda[(1-p)+p e^{-\lambda\kappa m/2}]
 \le e^{p/4}(1-p/2)\le1 .
\]
Thus in this band, \(e^{\lambda B}\) stopped upon leaving below B0 or at \(\tau\) is a nonnegative supermartingale. Any entrance from below B0 is at exactly B0 because the upward jump is at most one. Conditional on the entire entrance history, the probability of reaching B1 within that excursion before (or at) \(\tau\), within any finite further horizon, is at most \(e^{-\lambda(B_1-B_0)}\) by optional stopping or the maximal inequality. For an integer horizon h, union bound over the at most h possible entrance times gives
\[
 \Pr(\tau\le h,\ B_\tau\ge B_1)
 \le h e^{-\lambda(B_1-B_0)}. \tag{4}
\]
This handles a simultaneous hit of both barriers. The exponent \(\lambda(B_1-B_0)=\Omega(m^2/\log^5 m)\).

### 4.2 Factorial barrier for a single high missing-degree vertex

Before \(\tau\), for any fixed j with \(b\le z=z_j<a\), at least \(z-\varepsilon m/128\ge z/2\) of its missing neighbors have z_k≤ηm. Each supplies at least \(m-z-\eta m\ge(3/4)(m-z)\) common active donors, since m−z≥εm. Therefore (1)–(2) give
\[
 p^-_j\ge \frac{3z(m-z)}{8M},\qquad
 p^+_j\le\frac{2(m-z)}{M},\qquad
 p^-_j\ge (z/8)p^+_j. \tag{5}
\]
Define an increasing nonnegative function f on integer degrees by \(f(z)=0\) for z<b, \(f(b)=1\), and for b≤z<a set
\[
 f(z+1)-f(z)=(z/8)[f(z)-f(z-1)].
\]
Extend f as constant for z≥a. Upward jumps are at most one; any downward jump from z in the band loses at least f(z)−f(z−1). By (5), \(f(z_j)\), stopped upon leaving below b or at \(\tau\), is a nonnegative supermartingale. Every entry from below b is at exactly b, with value 1. Moreover,
\[
 f(a)\ge8^{-(a-b)}\frac{(a-1)!}{(b-1)!}.
\]
For large m this gives
\[
 \log f(a)\ge m\log m-6m. \tag{6}
\]
Indeed \(\sum_{z=b}^{a-1}\log z\ge \log((m-1)!)-(b-1+m-a)\log m\ge m\log m-3m-O(\log m)\) by Stirling and the chosen b,a. Subtracting at most m log 8 still leaves (6) for sufficiently large m.

As above, per entrance the conditional probability of hitting a before the excursion ends or at \(\tau\) is at most 1/f(a). Union over m vertices and at most h entrance times gives
\[
 \Pr(\tau\le h,\ \max_j z_j(\tau)\ge a)\le mh/f(a). \tag{7}
\]
Both optional-stopping bounds can be proved on finite horizons, with bounded stopped functions; no recurrence, stationarity, or exponential moment of the hitting time is assumed.

Combining (4) and (7), the probability of first isolation within h draws is at most
\[
 h e^{-\Omega(m^2/\log^5m)}+mh e^{-m\log m+6m}.
\]
Take \(h=\lfloor e^{m\log m-7m}\rfloor\) (or the ceiling, with the same bound). Both terms tend to zero. First disconnection is exactly first isolation by A; B uses the identical chain until this event. This proves the lower probability bound in C and the corresponding expectation lower bound \(\mathbb ES\ge h(1-o(1))\). The upper probability and expectation bounds were proved in section 3; S≤T in both cases. This completes C and D.

## 5. Exact computation, diagnostics, and distinctions

The graph chain has integer transition counts among M ordered pairs and finite expected absorption, so the linear system \(M t(G)-\sum_{i\ne j} t(G^{i\to j})=M\), with zero boundary on the stopped states, has a unique rational solution. It can be lumped exactly by graph isomorphism, since updates commute with relabeling. [Standard-library verifier](../sims/generic_square_graph_agent15.py) enumerates all labeled graphs through m=6, verifies identities (1)–(3) and upward-jump bounds exactly, checks sign/zero patterns for 20,736 length-four words on the independent rational Gram reference and the corank-one simplex reference at m=4, and 500 seeded length-eight words at m=6. It then uses exact fraction-free elimination and exact rational back substitution, checking every equation. PASS 33,866 labeled graphs and 1,004,340 transitions.

| m | all unlabeled classes | reachable classes | E first split | E square absorption |
|---:|---:|---:|---:|---:|
|2|2|2|1|1|
|3|4|4|4|7|
|4|11|10|88/7|176/7|
|5|34|27|324979255/8550449|26935852715/359118858|
|6|156|94|135.842159505…|237.328827026…|

The m=6 exact fractions are 19097899295787094898039372760610722280316059920869/140588896446804964957057559361854329429214232998 and 99852393610717684866778239181105157344135795464043823237279/420734366162140473034237747985802796224793393263230635700 respectively. No approximation enters the theorem or linear solves. The corank-one means follow by subtracting M/2. Small m numbers are exact diagnostics, not premises of asymptotic bounds.

Scope: the negative reference gives a simple exact graph law for rank m or m−1; a connected nonpositive Gram matrix need not exist at larger corank, so no extrapolation of that graph rule to general rectangular arrays is made. Indeed more redundant configurations may generate nontrivial parallel clusters before splitting. The generic rank m−1 theorem strengthens the earlier universal terminal spectrum result with the full finite absorption law and the sharp growing-rank time scale. Exact arbitrary-redundancy terminal distribution and the original spectral-density question remain open.

Scoped prior search 4 December 2026: Detherage–Shah 2411.16101v2 §§1–2 and 2505.02023v4 (especially approximate convergence and Remark 6) concern rapid approximate orthogonalization; no exact graph reduction or m log m logarithmic hitting-time result was found in that scoped search or the original Steinerberger source. Earlier finite absorption and component splitting in this dossier are explicit dependencies/context, not recounted as new. Independent review and definitive priority pending. 
