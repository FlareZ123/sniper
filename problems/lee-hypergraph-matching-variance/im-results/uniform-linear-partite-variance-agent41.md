# Ordinary uniform linear multipartite ensembles: planted second moment and quenched sharp variance

Agent 41, 2026-12-10. Author-level partial theorem for Lee Q9.1; independent review and external priority pending. No new original problem or full-class resolution is claimed.

## 1. Statement

Fix k>=3. Let H be uniform over all labelled d-regular linear k-partite k-uniform hypergraphs on specified parts of size N. Write P_m(H) for its number of matchings of size m and Z_H(lambda)=sum_m lambda^m P_m(H). Suppose d->infinity and d^3=o(N). Put p=(lambda d)^(-1/k), n=kN, and let U=n-k|M| be the number of vacant vertices in a matching drawn with probability proportional to lambda^|M|. Uniformly for lambda in any fixed compact subset of (0,infinity), in the sense that all the following limits hold for every deterministic sequence of such activities,

* Z_H/E Z_H -> 1 in L1 under the ordinary uniform hypergraph law;
* Var_H U/(np) -> 1 in probability;
* conditional on H, (U-E_H U)/sqrt(np) converges weakly in probability to the standard normal, with convergence in probability of every fixed absolute scaled moment.

In fact the whole quenched law of the matching size is close in total variation, in probability, to the annealed law (obtained by giving H weight Z_H). The deterministic center for J=N-|M| is the unique root j_* of

    lambda d^k j^k / ((N-j+1)(Nd-N+j)^(k-1)) = 1.

Then j_*~Np, and (E_H U-kj_*)/sqrt(np)->0 in probability.

The new theorem is unconditional: unlike the biased-ensemble conditional variance conclusion in [the previous A41 paper](annealed-linear-partite-switch-agent41.md), it does not require A27's lower variance theorem. The latter paper supplies a self-contained annealed Gaussian saddle under d^(2+1/k)=o(N), which is implied here. This result handles ordinary uniform random *linear* multipartite hypergraphs, not a random model allowing repeated pair codegrees. It does not show the pointwise upper bound for every H in the original question. Polynomial degrees n^epsilon <= d=o(N^(1/3)) are included.

We establish the stronger coefficient result: uniformly over m,l with m/N,l/N->1,

    E[P_m P_l]/(E P_m E P_l) -> 1.                     (1)

Here and below expectation without a subscript on H is over the ordinary uniform labelled linear ensemble.

## 2. Unconditioned overlap calculation

Let L=Nd. In each of k coordinates independently take a uniform permutation assigning all Nd distinguishable stubs (d at each vertex) to L labelled slots. The resulting slot-tuples are edges; the event Lin is that no two slots share vertices in two coordinates. Conditional on Lin, each labelled linear H occurs with the same multiplicity L! (d!)^(kN). For the unconditioned configuration P_m counts matching slot-sets, not just distinct edge labels. Nonemptiness of the linear ensemble also follows from the construction in the previous paper: for d<=N/(k-1), use the N edges (x,x+t,...,x+(k-1)t) for t=0,...,d-1 modulo N.

For any fixed m-subset S of the slots, the probability of distinct vertices in one coordinate is b_m=(N)_m d^m/(L)_m, where (a)_j is a falling factorial. Thus E_0 P_m=binom(L,m)b_m^k in the unconditioned model. For two subsets S,T of sizes m,l, let R=|S intersect T|. Under independent uniformly chosen subsets the overlap law is

    h_r = binom(m,r) binom(L-m,l-r) / binom(L,l).

In a single coordinate, conditional on both subsets being valid matchings, the overlap law q is the same as the overlap of two independent uniform valid subsets of stubs. Fix a valid S; then the second subset selects l vertices uniformly and an independent uniform stub at each selected vertex. Consequently R under q is a 1/d-binomial thinning of a Hypergeom(N,m,l) variable. Both h,q have mean mu=ml/L and variance at most mu, by the hypergeometric variance formula and conditional variance for the thinning. In particular mu~N/d->infinity. Put f_r=q_r/h_r on 0<=r<=min(m,l). By symmetry of the slots, for fixed S,T with overlap r,

    Pr_0(S,T valid in one coordinate)/(b_m b_l)=f_r.
    E_0[P_m P_l]/(E_0 P_m E_0 P_l)=sum_r h_r f_r^k.   (2)

We prove that the sum tends to one, and that its mass is concentrated on R=mu+O_P(sqrt(mu)). The conclusion below uses just d->infinity and N/d->infinity, no upper restriction on N relative to a power of d.

### Local likelihood ratio

With r<min(m,l), q_r is proportional to

    binom(m,r) e_{l-r}((d-1)^[m-r], d^[N-m]),

where e_t is the elementary symmetric polynomial, and brackets denote repetitions. In the corresponding weighted (l-r)-subset of N-r vertices, let theta_r be the inclusion probability of one of the m-r vertices of weight d-1. Removing that specified vertex gives exactly the elementary symmetric sum defining q_{r+1}. Taking ratios in q and h gives

    f_{r+1}/f_r = theta_r (L-m-l+r+1)/((d-1)(l-r)).    (3)

Choose a small fixed delta>0. For r<=delta N and m,l=(1-o(1))N, put b=N-l. The complementary weighted sample chooses b vertices with reciprocal weights. Its inclusion probability t_r=1-theta_r for a low-original-weight vertex is at most b/(m-r)=o(1), by symmetry. Moving to r+1 removes one such vertex, so the new complementary sample is exactly the old one conditional on that removed vertex not being selected. Write t=t_r and c for the joint inclusion probability of two distinct low-original-weight vertices. Then

    t_{r+1}-t_r=(t^2-c)/(1-t).

Here c<=t^2: after deleting the two vertices from the list of weights, this inequality is equivalent to e_{b-2} e_b <= e_{b-1}^2, the usual log-concavity of elementary symmetric sums (including zero terms at the endpoints). If X is the number of the m-r equivalent vertices in the complementary sample, exchangeability gives

    t^2-c = ((m-r)t(1-t)-Var X)/((m-r)(m-r-1)).

Thus 0<=t_{r+1}-t_r<=t/(m-r-1). In particular consecutive logarithms of theta_r differ by O(1/N). The other factors in (3) have consecutive log differences O(1/N) as well. If g_r=log(f_{r+1}/f_r), we have the uniform bound

    |g_{r+1}-g_r| <= C/N  (0<=r<=delta N-2).           (4)

All constants here are absolute for delta<=1/4 and large enough m/N,l/N. The endpoint b=0 has t_r=0.

For completeness h, on scale z=(r-mu)/sqrt(mu), tends to the standard normal. Indeed its exact adjacent ratio is

    h_{r+1}/h_r=(m-r)(l-r)/((r+1)(L-m-l+r+1)).

The numerator minus denominator is ml-(L+2)r-(L-m-l+1). For r=mu+O(sqrt(mu)), the denominator is asymptotic to mu L. Therefore the log adjacent ratio is -(r-mu)/mu+o(1/sqrt(mu)), uniformly on each bounded z-window. Telescoping about r_0=floor(mu) yields h_r/h_{r_0}=exp(-z^2/2+o(1)). The variance bound makes the laws tight, and Riemann sums normalize this local Gaussian shape to probability one.

Let c_N=sqrt(mu) g_{r_0}. By (4), for bounded z,

    log(f_r/f_{r_0}) = c_N (r-r_0)/sqrt(mu) + o(1),   (5)

since mu/N=O(1/d)->0. We now use the exact equality of the two overlap means, which avoids a spurious restriction on N. The sequence c_N is bounded. Otherwise, along a subsequence with c_N->+infinity, compare q-mass on |z|<=2 and 3<=z<=4. The f-ratio between the latter and the former diverges by (5), and the corresponding h-masses are bounded away from zero by the Gaussian limit. This contradicts q(|z|<=2)>=3/4. The negative-divergent case is identical with the left interval. The error in (5) is independent of c_N because it comes only from (4).

Take any subsequence c_N->c. Boundedness and tightness also bound f_{r_0} above and away from zero: the mass on |z|<=2 for both h and q is positive and the local f-ratios are bounded in both directions. Passing to a further subsequence, f_{r_0}->a>0, (5) and the Gaussian h-limit give q a limiting density a exp(c z) phi(z), where phi is the standard normal density. Tightness implies a=exp(-c^2/2). Its mean must be zero: the normalized q mean is exactly zero and its second moment is at most one, so the first moments are uniformly integrable. The tilted Gaussian has mean c, hence c=0. We have proved f_{r_0}->1, c_N->0, and f_r->1 uniformly on each fixed bounded z-window.

### Tail integrability

A standard elementary Chernoff bound for h is

    Pr_h(|R-mu|>=t) <= 2 exp(-c_0 t^2/(mu+t))

for an absolute c_0>0. To see the required mgf bound, Maclaurin's inequality for positive weights gives E_h exp(uR) <= (1+(m/L)(exp(u)-1))^l <= exp(mu(exp(u)-1)) for every real u. Optimizing positive and negative u gives the displayed estimate.

For 0<=r<=delta N, summing (4) and using c_N=o(1) gives

    log f_r <= O(1) + o(1) |r-r_0|/sqrt(mu)
                       + C (|r-r_0|+1)^2/N.

Choose delta small enough depending on k and c_0. In dyadic shells t<=|r-mu|<2t with t>=A sqrt(mu), the quadratic term in k log f_r is bounded by a fixed small fraction of c_0 t^2/(mu+t), since (mu+t)/N<=2delta eventually. The linear term is also negligible relative to that exponent, uniformly in t>=A sqrt(mu), since (mu+t)/(t sqrt(mu))<=1/A+1/sqrt(mu). Thus the h-weighted f_r^k mass of these shells is bounded by a constant times sum_{i>=0} exp(-c_1 (2^i A sqrt(mu))^2/(mu+2^i A sqrt(mu))), tending to zero as A->infinity uniformly for large N. Integer rounding is absorbed in the constants.

For r>delta N use the crude global bound from (3), theta_r<=1 and L-m-l+r+1<=L:

    f_{r+1}/f_r <= (d/(d-1)) N/(l-r).

Also f_0<=1/h_0<=exp(O(N/d)), because h_0=(L-m)_l/(L)_l. Telescoping the global bound up to min(m,l) gives sup_r f_r<=exp(O(N)), using N^l/l!<=exp(N). The Chernoff mgf at u=log d bounds Pr_h(R>=delta N) by exp(-delta N log d+N). Even after multiplication by sup f^k this is negligible. Combining the central and tail results proves (2) tends to one. The proof is sequentially uniform over all m,l with m/N,l/N->1.

## 3. A relative permutation-avoidance lemma

A relative, not additive, estimate of the probability of linearity is essential: this probability is exponentially small in d^2. The following elementary lemma supplies it.

Let T points be assigned bijectively and uniformly to T distinguishable images, partitioned into classes of size at most d. Let G be a simple graph on the points of maximum degree O(d). For each point, specify some forbidden individual images; suppose the resulting forbidden relation has maximum degree O(d) in both domain and image. Let U_0 be the number of forbidden point-image assignments and B_0=sum over image classes C of |C|(|C|-1). Then, provided d^2/T=o(1),

    log Pr(no forbidden assignment and no G-edge monochromatic)
      = -U_0/T - |E(G)| B_0/(T(T-1)) + O(d^4/T).       (6)

The implicit constant depends only on the constants in the degree bounds. This estimate is uniform over the graph and relation. Here "monochromatic" refers to the image classes.

### Atomic events and upper conditional estimates

Use a one-assignment atomic event for each unary prohibition, and a two-assignment atomic event for each edge of G and ordered distinct images of the same class at its endpoints (use a fixed ordering of endpoints). Remove any two-assignment event containing a unary event; this does not change avoidance. Its removed probability mass is O(d^3/T): for each of O(Td) edges at most O(d^2) image pairs contain a unary prohibition, each with probability 1/(T)_2. Write p_i for the probability of a remaining atomic event A_i. Total mass mu_0=sum p_i is O(d^2). Two atomic events are neighbors if their domains or image ranges intersect; count compatible intersections as neighbors too.

For any specified point, the sum of probabilities of atomic events using it is O(d^2/T): O(d) unary assignments and at most O(d)*B_0=O(Td^2) pair assignments. For a specified image the same bound follows from O(d) unary assignments and at most 2|E(G)|d=O(Td^2) pair assignments. Consequently the neighbor mass of any fixed canonical pattern of at most three assignments is at most delta_0=O(d^2/T). Choose a common constant in delta_0 large enough for these statements and for residual families after fixing up to two assignments, considered below.

For clarity, we prove the needed lopsided bound rather than assume independent permutation events. Let A be a canonical pattern of distinct points assigned distinct images, and I a family of events disjoint from A in both domain and image. Starting from a uniform permutation conditional on A, unforce its assignments in reverse order. To unforce a->b, choose uniformly a point z among the still unrestricted points including a and swap the images at a,z. This yields a uniform permutation conditional on the remaining forced assignments: every resulting permutation uniquely determines z as the preimage of b, and reversing the swap recovers its preimage in the conditional sample space. Any new assignment caused by this swap has either domain a or image b. Thus no event in I can be newly created. Repeating gives

    Pr(avoid I | A) <= Pr(avoid I),
    Pr(A | avoid I) <= Pr(A).

A short induction extends this to arbitrary I not containing the queried atomic event. Put x_i=(1+4 delta_0)p_i. For small delta_0, sum_{j neighbor i} x_j<=2 delta_0. Split I into nonneighbors and neighbors. The numerator conditional on avoiding the nonneighbors is at most p_i; the denominator, the probability of avoiding the neighbors given the nonneighbors, is at least the product of (1-x_j) over these neighbors, by induction on |I|, and hence at least 1-2 delta_0. This proves Pr(A_i | avoid I)<=x_i. If there are no neighbors, use the unforcing bound directly. The same induction proves that all avoidance conditionings have positive probability, since x_i<1. For a general queried canonical pattern A of at most three assignments, the identical split, now using the already proved bounds for the neighbors in I, yields

    Pr(A | avoid I) <= (1+O(delta_0))/(T)_s            (7)

for s=|A|. Inconsistent patterns have probability zero. This also handles a queried event already forbidden, whose conditional probability is zero.

### Lower conditional estimates by forward forcing

Fix any subset I of the forbidden atomic events. Suppose the unary assignment a->b is not itself forbidden by I. On a uniform permutation pi avoiding I, force a->b by exchanging the images at a and z=pi^{-1}(b); put u=pi(a) before the exchange. If z=a, no change occurs. Otherwise any newly created bad event must use a or z. A unary event at a is excluded by hypothesis. We bound all other creation probabilities under the avoidance law using (7), with the original permutation patterns explicitly counted:

* Unary at z: for each forbidden (z,u), require pi(z)=b and pi(a)=u. There are O(Td) candidate pairs and each pattern has two assignments, contributing O(d/T).
* Pair event at a and an untouched point y: y is a neighbor of a and pi(y) shares b's class. At most O(d^2) candidates, each a one-assignment pattern, contributing O(d^2/T).
* Pair event at z and untouched y: require pi(z)=b, pi(a)=u, pi(y)=v where z,y are adjacent and u,v share a class. At most 2|E(G)|B_0=O(T^2 d^2) patterns, each of size three, contributing O(d^2/T).
* Pair event involving both touched points: z adjacent to a and u shares b's class. At most O(d^2) two-assignment patterns, contributing O(d^2/T^2).

Only consistent patterns with the indicated distinct points and images need be counted. Counting all such graph edges and image classes, even when not actually prohibited by I, is a valid upper bound. Thus forward forcing creates an event of I with probability O(delta_0) under the avoiding input law.

On an unconditioned uniform input the same forcing gives a uniform permutation conditional on a->b, by the inverse-randomization counting above. It follows that Pr(avoid I | a->b) >= (1-O(delta_0)) Pr(avoid I), or equivalently

    Pr(a->b | avoid I) >= (1-O(delta_0))/T.

For a two-assignment event A_i, force its two assignments successively. Neither contains a forbidden unary event, by our removal of subsumed pair events; and the full event cannot contain an earlier A_j, since they are distinct. After the first assignment is fixed, simplify I by deleting incompatible events and reducing compatible events that use the fixed assignment to unary prohibitions on the remaining points/images. The underlying graph and classes only shrink; new unary prohibitions from a fixed pair have at most d images at each neighboring point and at most O(d) points per image. The degree assumptions and bound (7) therefore still hold with enlarged absolute constants. There is no already-completed forbidden event, and the second assignment is not forbidden in this simplified family, by the absence of a forbidden subevent of A_i. Applying the single-forcing lower bound in the residual permutation and multiplying proves

    Pr(A_i | avoid I) >= (1-O(delta_0)) p_i

when I consists of previously listed events. Together with the upper bound, the chain product for avoidance of all events now gives log probability -mu_0+O(delta_0 mu_0+sum p_i^2). Since sum p_i^2<=mu_0/T and delta_0 mu_0=O(d^4/T), restoring the removed probability mass proves (6).

## 4. Exact exponential factors for conditioning on linearity

Consider zero, one, or two planted valid matching slot-sets, whose union has h<=2N slots. In each coordinate the union uses any vertex at most twice. Fix all the planted assignments, including distinguishable stubs. If the planted tuples are already nonlinear, the conditional linearity probability is zero. Otherwise the remaining T=L-h slots have independent residual permutations. In coordinate i let c_{iv} be the number of planted uses of vertex v, r_{iv}=d-c_{iv} its residual count, C_i=|{v:c_{iv}=2}|, and D=d-1. Then

    B_i=sum_v (r_{iv})_2 = D(L-2h)+2 C_i.              (8)

Reveal residual coordinate 1 freely and coordinates i=2,...,k successively, demanding no new pair collision with any earlier coordinate, including with planted slots. For a successful preceding history, G_i joins residual slots agreeing in any earlier coordinate a<i. The pair sets from different a are disjoint, by preceding linearity, so |E(G_i)|=sum_{a<i} B_a/2. Each point has O_k(d) neighbors. For every planted slot e and earlier coordinate a, forbid the vertex v_i(e) (all its remaining stubs) at each residual slot x with v_a(x)=v_a(e). Unary forbidden degree is O_k(d) in both domains and images: a vertex occurs in at most two planted slots, and each earlier residual vertex occurs at most d times. Counting unary assignments with multiplicity gives

    U_i^* = sum_{a<i} sum_{e planted} r_{a,v_a(e)} r_{i,v_i(e)}.

Let D_i^dup=U_i^*-U_i>=0 be excess multiplicity after deduplication. By (6), the conditional success probability at step i equals

    exp(-nu_i + D_i^dup/T + O_k(d^4/T)),
    nu_i=sum_{a<i} [ B_a B_i/(2T(T-1))
                     + sum_e r_{a,v_a(e)} r_{i,v_i(e)}/T ].       (9)

The nu_i depend only on the fixed planted assignments. Crucially, duplicates cannot be simply ignored deterministically: a bounded, potentially nonvanishing error in the exponent would not suffice for the second moment. We control them as follows.

A duplication at a residual slot x, target vertex in coordinate i, comes from two incidences (a,e),(b,f). If a=b and e!=f, the planted pair projections would already be nonlinear. If e=f and a!=b, preceding success would rule out x sharing those two coordinates with e. Thus a!=b and e!=f, with e,f sharing target vertex v_i(e)=v_i(f). For each such planted pair and earlier distinct coordinate pair there is at most one x matching the two specified earlier vertices, by preceding linearity. There are at most N planted pairs sharing any vertex in a fixed coordinate, and each duplicated vertex prohibition corresponds to at most d images. Hence D_i^dup<=O_k(Nd), and D_i^dup/T=O_k(1) uniformly.

Use the sequential accepted-history law: draw each coordinate uniformly conditional on success at its own step, given the preceding accepted history. This is possible by (6) (or the induction proving positive avoidance). The original probability of full residual success is the expectation, under this law, of the product of conditional success probabilities; this follows by multiplying the successive conditional densities. Under this law, for any specified earlier coordinates a<b<i, the probability of a residual slot realizing the specified pair v_a(e),v_b(f) is O_k(d^2/T). Indeed before revealing b, at most d slots have the specified a-vertex. For each of them and each of at most d stubs at the specified b-vertex, (7) bounds its assignment probability after conditioning step b on success by O(1/T). Later accepted-coordinate draws do not change these earlier marginals. Thus expected excess vertex prohibitions from all O_k(N) candidate planted pairs is O_k(Nd^2/T)=O_k(d). Multiplying by d and dividing by T gives E_seq[D_i^dup/T]=O_k(d/N)=o(1). Since the sum of normalized duplicates is nonnegative and uniformly bounded, E_seq exp(sum_i D_i^dup/T)=1+o(1). Since d^4/T=O(d^3/N)=o(1), (9) yields uniformly for all fixed linear planted assignments with h<=2N,

    Pr_0(Lin | fixed planted assignments)
       = exp(-sum_i nu_i + o(1)).                     (10)

We evaluate this exponent. For a pair of coordinates a,i, put

    t_i(e)=1 if the vertex v_i(e) is used twice by the planted union,
           0 otherwise.

Then r_{i,v_i(e)}=D-t_i(e), sum_e t_i(e)=2 C_i, and E_ai=sum_e t_a(e)t_i(e)<=2N. The term in nu_i indexed by a is exactly

    B_a B_i/(2T(T-1)) + [D^2 h-2D(C_a+C_i)+E_ai]/T.

Define theta_0=L D^2/(2(L-1)), the mean collision count for one pair of unconditioned coordinates. By (8) B_i=D(T-h)+2C_i. Expanding, replacing T-1 by T in the quadratic denominator at error O(d^2/T), the preceding term is

    theta_0 + D^2 h^2/(2T^2) - D(C_a+C_i)/T
    - D h(C_a+C_i)/T^2 + 2 C_a C_i/T^2 + E_ai/T
    + O(d/N)
    = theta_0 + (h/N)^2/2 - (C_a+C_i)/N
      + O(1/d+d/N).                                  (11)

All errors are uniform for h<=2N; in particular each difference from theta_0 is O(1). With no planted slots, (10) gives Pr_0(Lin)=exp(-binom(k,2) theta_0+o(1)). With one planted m-matching S, h=m,C_i=0 and the planted union is automatically linear. Thus the conditional-to-unconditional linearity ratio is

    Pr_0(Lin | S valid)/Pr_0(Lin)
        = exp(-binom(k,2)/2+o(1))                     (12)

uniformly for m/N->1, and is bounded above and below by positive constants for all 0<=m<=N.

For two planted matchings S,T of sizes m,l with r=|S intersect T|, first consider m/N,l/N->1 and r=o(N). Then h=m+l-r~2N, and h-N<=C_i<=h/2 gives C_i/N->1 uniformly in the actual valid assignments. By (11), the residual exponent sum_i nu_i=binom(k,2) theta_0+o(1). We must also count the probability that the planted union itself is linear.

In each coordinate the equal-vertex coincidences between the disjoint sets S minus T and T minus S form a partial matching in the bipartite graph on their slot labels of sizes A=m-r,B=l-r. Common slots cannot share a vertex with any other planted slot. The number of coincidences is C_i; conditional on it, the partial matching is uniform among all C_i-matchings in the complete bipartite graph, by slot-label symmetry. Different coordinates remain independent conditional on their C_i. Here A,B,C_i~N uniformly. The planted union is linear exactly when these k partial matchings are pairwise edge-disjoint.

For a fixed earlier disjoint union of i-1 such partial matchings, let F be its forbidden edge set, of size b=(i-1)N(1+o(1)) and maximum degree at most i-1. In a uniform C_i-matching of K_{A,B}, each specified t-edge partial matching is included with probability (C_i)_t/((A)_t(B)_t). For fixed t the number of ordered t-tuples of pairwise vertex-disjoint edges in F is b^t+O_k,t(N^(t-1)): after any t-1 choices, only O_k,t(1) edges conflict with them, including repetitions. Thus the factorial moments of the number of hits in F tend to (i-1)^t. The finite Bonferroni bounds for zero hits, followed by arbitrarily large fixed even/odd truncations of the exponential series, show that the conditional probability of zero hits tends to exp(-(i-1)), uniformly in F and the C_i. Multiplying the k-1 steps gives planted linearity probability exp(-binom(k,2))+o(1). Hence

    Pr_0(Lin | S,T valid)/Pr_0(Lin)
        = exp(-binom(k,2)+o(1))                       (13)

uniformly for m/N,l/N->1,r=o(N). For arbitrary m,l,r, whether or not the planted union can be linear, (10)-(11) show this same ratio is bounded above by a constant depending only on k (zero is allowed).

## 5. Conditioned second moment and transfer of the saddle

Since all P_m count matching slot-sets, (12) multiplies the unconditioned first moment by a factor exp(-binom(k,2)/2+o(1)) for m/N->1. In the cross second moment, (2) is multiplied term-by-term by the double-plant ratio (13). On each bounded normalized overlap window r=mu+O(sqrt(mu)), r=o(N), so (13) converges to the square of the one-plant factor. Outside such windows the weighted overlap tail was proved negligible, and the double-plant ratio is uniformly bounded. Thus

    E[P_m P_l]/(E_0 P_m E_0 P_l) -> exp(-binom(k,2)),

which proves (1). In particular E|P_m/E P_m-1|->0 uniformly over near-perfect m. Positivity of E P_m follows also from the explicit perfect-matching-containing linear example.

Let a_j=lambda^(N-j) E P_{N-j}/E Z_H be the annealed distribution. The previous A41 switching theorem gives convergence of (J-j_*)/sqrt(j_*) under a_j to a centered Gaussian of variance 1/k, with convergence of every fixed absolute moment, and negligible weighted tails outside j in [j_*/2,2j_*]. This is applicable since d^3=o(N) implies d^(2+1/k)=o(N). No individual-hypergraph lower variance result is invoked here. Let

    W_j(H)=lambda^(N-j) P_{N-j}(H)/E Z_H.

For j in the central interval, (1) with m=l gives E|W_j-a_j|<=a_j o(1) uniformly. Outside it E|W_j-a_j|<=2a_j. Summing yields E sum_j |W_j-a_j|->0. More generally, for each fixed s>=0,

    E sum_j (1+|(j-j_*)/sqrt(j_*)|^s) |W_j-a_j| -> 0,

by the annealed scaled moment bounds and weighted tails (or a bounded higher moment and Markov). Thus Z_H/E Z_H=sum W_j->1 in L1, and in probability the normalized law W_j/sum W is close to a_j in total variation and in each fixed polynomially weighted L1 norm. This directly proves all statements in Section 1: the first two moments give the sharp conditional variance, and the centered Gaussian limit and every absolute moment follow by translation by the converging conditional mean on the scale sqrt(j_*). In particular no appeal to A27 or A81 is necessary for the new quenched theorem.

All limits are uniform in the stated sequential sense: the overlap proof is uniform for any near-perfect size sequences, the relative avoidance errors are explicit in d^3/N and 1/d, and the earlier saddle theorem is uniform on compact positive activities. This leaves the all-H upper bound and the dense random linear multipartite regime d^3 not o(N) open.

## 6. Reproduction and dependencies

The exact finite arithmetic checker [check_planted_linearity41.py](../sims/check_planted_linearity41.py) verifies 38 one-coordinate overlap cases by full enumeration, including the shared means, variance bounds, and likelihood ratio identity; it also checks 15,157 planted two-coordinate collision identities. It is not a numerical test of the asymptotic exponential estimate. The local Lean file [PlantedLinearity41.lean](../sims/PlantedLinearity41.lean) checks eight finite declarations concerning the forcing/unforcing inverse and the key disjoint-domain/range noncreation property for an entire canonical event, with standard propext and Quot.sound only. It does not formalize the probability induction or asymptotic argument.

Dependencies: the earlier A41 manuscript and its exact saddle proof (frozen blob 11573f88938202f5df4a4635872aab5fc2b5e48b, commit 060b72179d34b613359ae80a0d9fcd6c732947ff), elementary log-concavity/Maclaurin inequalities, and finite probability identities. The avoidance estimate is proved directly above, not inferred from a simple-graph enumeration formula, and the conditioning is exponentially relative. Author-level, request independent review of Sections 2-5, particularly the lower forcing bound with residual forbidden events and the duplicate unary correction. No claim of exhaustive external priority; no original-question count.
