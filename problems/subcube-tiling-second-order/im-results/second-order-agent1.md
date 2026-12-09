# Second-order enumeration of fixed-dimensional subcube tilings

Agent 1, 2026-12-08. Complete author-level proof candidate for Guo–Kuang–Wang, *On some problems of subcube partitions*, arXiv:2612.06977v1, Problem 8.1 and the final q-ary question in §8. Independent review and scoped priority assessment required; no verified-solution increment.

## Statements

Fix integers q>=2 and r>=1. Let F_{q,r}(d) count partitions of [q]^d into coordinate subcubes of dimension r (each coordinate is either fixed or free over all q symbols). All logarithms are natural. Put N=q^d, k=q^r, D=binom(d,r). We prove

    log F_{q,r}(d) = (N/k)(log D - (k-1) + o(1))
                   = (q^d/q^r)(r log d - log(r!) - (q^r-1) + o(1)).

In particular, writing n=2^{d-1}, the constant asked for in Problem 8.1 is

    c_r = -[log(r!)+2^r-1]/2^{r-1}.

This gives c_2=-(3+log 2)/2, the exact constant suggested by the source's (7.3).

For every fixed q>=3, if F_q(d) counts unrestricted subcube partitions, we also prove

    log F_q(d) = (q^d/q)(log d - (q-1) + o(1)),
    log(F_q(d)/F_{q,1}(d)) = o(q^d).

Thus the unnumbered final question in §8 has an affirmative answer, including its second-order term. Problem 8.2 (the binary refined mixed-part ratio) is not resolved here.

The original source's (7.2) already proves the binary upper bound with a smaller explicit error and its Lemma 2.3 gives the same-uncovered-set layer completion used below. The new ingredient is a matching enumeration lower bound at exponential vertex count: an all-vertex local lemma conditions one nibble round at subexponential cost in N. The otherwise applicable counting theorem of Glock, Joos, Kim, Kühn, Lichev, *Conflict-free hypergraph matchings*, JLMS 109 (2024), e12899, Theorem 3.5, requires N <= exp(D^{epsilon^3}); it does not directly apply here. We do not use that theorem.

## 1. Hypergraph setup

The r-cube hypergraph H has the N points as vertices and the r-cubes as edges. It is k-uniform, D-regular and has maximum pair codegree C=binom(d-1,r-1), since two distinct vertices of Hamming distance j are in binom(d-j,r-j) common cubes for j<=r, and zero otherwise. In particular C/D=r/d. The constants below may depend on fixed q,r (or k); asymptotics are as d tends to infinity. We will count matchings of H leaving O(N/(log d)^3) vertices uncovered. The arguments use only the displayed degree/codegree conditions, polynomial degree, and N=q^d.

## 2. A local nibble round

Write L=log d, h=L^{-4}, T=ceil(3 log L/h), and D_i=D exp(-(k-1) h i) for 0<=i<=T. Thus D_i>=D/polylog(d) and D_i/C>=d/polylog(d) uniformly (fixed k,r). Let H_i be an induced residual hypergraph with N_i vertices, all degrees between (1-delta_i)D_i and (1+delta_i)D_i, and maximum pair codegree at most C. Initially H_0=H and delta_0=0. Below we specify deterministic delta_i=o(h), uniformly in i. A round samples every available edge independently with probability p_i=h/D_i. Let A_i be the set of selected edges, s_i its size, and Z_i the number of selected edges which intersect another selected edge. Retain the isolated selected edges M_i as a matching, but delete the union of ALL selected edges, including nonisolated ones. Induced residual hypergraph H_{i+1} is on the undeleted vertices.

We prove that with probability at least exp(-4 N_i exp(-sqrt(d)))/2 the following simultaneous requirements hold, at every state reached by successful earlier rounds:

    s_i = (h N_i/k)(1+O(h)),    specifically |s_i-h N_i/k|<=h^2 N_i/k,
    Z_i <= 8 h^2 N_i,
    all residual degrees lie in (1+-delta_{i+1})D_{i+1}.

### 2.1 Local degree events

For v in H_i define Y_v to count incident edges e such that no selected edge avoiding v meets e minus {v}. It depends only on the independent Bernoulli variables for edges f avoiding v that meet some incident e outside v. If v is undeleted, Y_v is exactly its residual degree.

For any incident e, the number b_e of variables whose selection would disqualify it is

    b_e = (k-1)D_i + O_k(delta_i D_i+C).

Indeed, the union of the incident-edge sets at the k-1 other vertices, excluding edges containing v, differs from their degree sum by at most (k-1)C + binom(k-1,2)C, via pairwise overlaps. Consequently

    E Y_v = deg_i(v) exp(-(k-1)h)
            (1+O_k(h delta_i + h C/D_i + h^2/D_i)).

This estimate holds without conditioning on v surviving, since Y_v omits the variables for edges through v.

For an independent variable associated with f avoiding v, changing it alters Y_v by at most

    c_f = number of incident e through v meeting f outside v
        <= k C.

Furthermore sum_f c_f <= (k-1)deg_i(v) maxdeg(H_i)=O_k(D_i^2), by counting incidences with the k-1 other vertices of e. Thus sum_f p_i c_f^2=O_k(h D_i C). The usual variance-sensitive bounded-difference inequality for independent Bernoulli variables gives

    P(|Y_v-E Y_v|>t) <= 2 exp(-t^2/[2(V+b t/3)]),

where V=sum_f p_i(1-p_i)c_f^2 and b=max_f c_f. To see the applicable martingale, expose the Bernoulli variables one by one: each Doob increment has the form (B-p_i)(g(1)-g(0)), with |g(1)-g(0)|<=c_f, hence its absolute bound and conditional variance are b and p_i(1-p_i)c_f^2. The standard martingale Bernstein/Freedman inequality proves the displayed tail.

Take t=D_i d^{-1/8}. Since D_i/C>=d/polylog(d), the exponent dominates sqrt(d) for sufficiently large d, uniformly over i and states. Therefore the bad event B_v that this bound fails has probability at most exp(-sqrt(d)). We have not union-bounded over the N_i vertices. Each B_v depends on O_k(D_i^2) independent variables. Any edge variable appears in at most O_k(D_i) such events, since a vertex v must share an edge with a vertex of f. Thus the dependency graph has maximum degree O_k(D^3), polynomial in d, regardless of N_i.

Apply the symmetric variable-model Lovász local lemma with x=2 exp(-sqrt(d)). For large d the hypothesis P(B_v)<=x(1-x)^Delta holds. Its product-probability conclusion is

    P(no B_v) >= (1-x)^{N_i} >= exp(-4 N_i exp(-sqrt(d))).

For clarity, the standard LLL induction bounds P(B_v | no B_j, j in S) <= x for every S excluding v: split S into neighbors and nonneighbors, use independence from the latter and the inductive lower bound (1-x)^{#neighbors} for the former. Multiplying conditional complement probabilities yields the product bound.

Choose a fixed K sufficiently large (depending only on k) and define

    delta_{i+1}=(1+K h)delta_i+K(h C/D_i+h^2/D_i+d^{-1/8}).

The expectation and deviation bounds above show the claimed residual degree interval on no B_v; this includes the harmless factor exp((k-1)h) when dividing t by D_{i+1}. Since hT=3 log L+O(h), D_i/C>=d/polylog(d), and T=O(L^4 log L), iterating this linear recurrence gives delta_i <= d^{-1/8} polylog(d) = o(h), uniformly. This also closes the assumption delta_i<1/2 for large d.

### 2.2 Global size and collision requirements

Let E_i=|E(H_i)|. By degree regularity E_i=(N_i D_i/k)(1+O(delta_i)), and s_i is binomial with mean (h N_i/k)(1+O(delta_i)). As delta_i=o(h), a Chernoff bound makes the probability that the specified size interval fails at most 2 exp(-c_k h^3 N_i).

A selected edge intersects another selected edge with conditional probability at most k(1+delta_i) D_i p_i, by a union bound. Hence E Z_i <= (1+delta_i)^2 h^2 N_i <=4 h^2 N_i. Changing one edge-selection bit changes Z_i by at most 1+k maxdeg(H_i)=O_k(D_i): only that edge and its intersecting neighbors can have their isolation status altered. McDiarmid's bounded-difference inequality therefore gives

    P(Z_i>8 h^2 N_i) <= exp(-c_k h^4 N_i/D_i^3).

Both global failure probabilities are exponentially smaller than the LLL lower bound above. Explicitly, D_i<=D=O(d^r), h^{-1}=L^4, so min(c_k h^3,c_k h^4/D_i^3) is bounded below by an inverse polynomial in d, which dominates exp(-sqrt(d)). At each prior successful state the size recurrence below gives N_i>=N/polylog(d), so subtracting the two failure probabilities from the local-lemma lower bound retains at least half the latter. This argument does not condition the local lemma on the global events or assume independence of them.

### 2.3 State recurrence

The selected edges have union size between k(s_i-Z_i) and k s_i, since the isolated edges are disjoint from all others. Consequently every successful round satisfies

    N_{i+1}=N_i (1-h+O_k(h^2)).

By induction over i<=T,

    N_i=N exp(-h i)(1+O_k(h^2 T)),
    h^2 T=O(h log L)=o(1/L),
    N_T=O(N/L^3).

The lower bound N_i>=N/polylog(d) used in 2.2 follows from the same recurrence for previous rounds, so the argument is inductive and not circular. Successful rounds exist at every stage. Their retained edges are mutually disjoint even across rounds. If m_i=|M_i|=s_i-Z_i and M=union M_i, then sum_i Z_i=O_k(h N), because sum_i N_i=O(N/h). Thus M leaves at most N_T+k sum_i Z_i=O(N/L^3) vertices uncovered. Both s_i and m_i equal (hN/k)exp(-hi)(1+O_k(h+h^2T)) uniformly.

## 3. Counting successful histories without losing the constant

A history is the sequence of selected edge sets A_0,...,A_{T-1}. At each state sample independently as above, conditional on that round satisfying all three requirements. For any resulting history its probability is the product over i of

    p_i^{s_i} (1-p_i)^{E_i-s_i} / P(success_i | H_i).

The total negative log of the denominator probabilities is at most 4 exp(-sqrt(d)) sum_i N_i + T log 2 = o(N), uniformly. The following uniform estimates follow directly from the recurrence and the geometric sums (truncate at T, where exp(-hT)=O(L^{-3})):

    sum_i s_i = N/k + O_k(N(L^{-3}+h log L)),
    sum_i m_i = N/k + O_k(N(L^{-3}+h log L)),
    h sum_i i s_i = N/k + o(N),
    h sum_i i m_i = N/k + o(N),
    sum_i p_i E_i = N/k + o(N).

For the first two, h sum_{i<T} exp(-hi)=1+O(h+L^{-3}); for the weighted sums, h^2 sum_{i<T} i exp(-hi)=1+o(1), from the infinite geometric derivative and a tail O(L^{-3} log L). The errors in the first two are o(N/L), so multiplication by O(log D+log(1/h))=O(L) still yields o(N). Also max_i p_i=o(1), so sum_i p_i s_i and sum_i E_i p_i^2 are o(N). Expanding the independent Bernoulli probabilities, we obtain for every successful history

    -log P(history)
      = sum_i s_i log(D_i/h)
          + sum_i (E_i-s_i)(-log(1-p_i)) - o(N)
        [more precisely the last term is sum_i log P(success_i|H_i)=-o(N)]
      = (N/k)(log D - log h -(k-1)+1) + o(N).

The second equality uses log D_i=log D-(k-1)hi and -log(1-p_i)=p_i+O(p_i^2). As total history probability is one, there are at least

    exp((N/k)(log D - log h -(k-1)+1-o(1)))

successful histories.

We bound the number of histories with the same final matching M. A history is recoverable from the round label of each edge in M, and the set of all nonisolated selected edges, each with its round label. No edge is selected twice, since selection deletes its vertices. There are B=O_k(h N) nonisolated selected edges. The number of possibilities for their labeled set is at most sum_{b<=B} binom(ND/k,b) T^b, whose logarithm is O_k(h N log(D T/h)+log N)=o(N) (use binom(a,b)<=(ea/b)^b; ceil B if needed).

For the retained edges, assign independent random round labels with weights

    w_i=(1-exp(-h)) exp(-hi)/(1-exp(-hT)), 0<=i<T.

For ANY labels arising from a successful history, the negative log of its probability under this product distribution is

    -sum_i m_i log w_i
      = (sum_i m_i)[-log(1-exp(-h))+log(1-exp(-hT))]
        + h sum_i i m_i
      = (N/k)(-log h+1)+o(N),

uniformly. Thus at most exp((N/k)(-log h+1)+o(N)) valid labelings exist for this fixed M, because all labels together have probability at most one. Dividing the history lower bound by both multiplicity bounds, the number A of distinct matchings leaving O(N/L^3) uncovered vertices satisfies

    log A >= (N/k)(log D -(k-1)-o(1)).

This is the principal new lower bound. In particular the 1 and -log h terms cancel exactly; dropping this bookkeeping would not justify the second-order coefficient. The argument allows exponentially many vertices; global concentration is compared to the LLL product-probability lower bound, rather than union-bounding local failures.

## 4. Completion by a fixed number of coordinates

Apply section 3 in dimension b=d-r. There are N_0=q^b vertices, and A matchings with uncovered sets S of size at most O(N_0/(log b)^3). The number K_0 of possible S is exp(o(N_0)), by the usual binomial entropy bound. If a(S) counts these matchings with exactly uncovered set S, then sum_S a(S)=A.

Identify [q]^d with [q]^b times [q]^r. For each of its k=q^r layers independently choose one of the a(S) matchings with the SAME S. Cover every remaining column {v} times [q]^r, v in S, by a single r-cube. This partitions the whole cube into r-cubes. The choices are recoverable from the resulting partition: parts within layers are exactly the matching edges, and column parts identify S (r>=1). Hence by convexity,

    F_{q,r}(d) >= sum_S a(S)^k >= A^k / K_0^{k-1}.

This is the source's layer construction, with the key improvement log K_0=o(N_0) rather than O(N_0). Taking logs and using log binom(d-r,r)=log binom(d,r)+o(1) proves the announced lower bound.

## 5. Entropy upper bound (also for induced hypergraphs)

For completeness we give a short upper bound valid for any k-uniform hypergraph G with n vertices, maximum degree D, maximum pair codegree C=o(D), k fixed. If a perfect matching exists, its number P obeys

    log P <= (n/k)(log D-(k-1)+o(1)),

where o(1) depends only on k,C/D,1/D, not n. For a graph with no perfect matching, the count inequality is trivial; n=0 has count 1. The source's Lemma A.1 is a stronger quantitative version for the application.

Choose a uniform perfect matching X, and independent uniform priorities U_v in [0,1] on the vertices. Reveal matching edges at vertices in decreasing priority order, using the entropy chain rule. If the matching edge at v has already been revealed the conditional entropy is zero. Otherwise the conditional entropy is bounded above by the logarithm of the number R_v of incident edges disjoint from all previously revealed matching edges. The event that v's edge has not been revealed is determined by the earlier reveals and priorities. Conditional on X and U_v=t, v is first in its true edge with probability t^{k-1}.

Call an incident edge e bad (relative to X) if it contains two vertices in any one true matching edge. All others through v use k-1 vertices in distinct true matching edges different from X(v). For such a good e to be available, all k vertices in each of these k-1 true matching edges must have priorities below t. Conditional on v being first in X(v), this has probability t^{k(k-1)} by independence. Every bad edge contributes at most one to R_v. Put B_v(X) equal to the number of bad incident edges. Jensen's inequality, first over remaining priorities and then over vertices and X, yields

    log P <= n integral_0^1 t^{k-1} log(D t^{k(k-1)} + 1 + average B_v) dt.

Indeed sum_v B_v <= k (n/k) binom(k,2) C = n binom(k,2) C, by counting pairs of vertices within true matching edges and their at most C incident hyperedges, then charging each hyperedge to at most k vertices. Thus average B_v<=binom(k,2)C. The extra 1 harmlessly includes the true edge. Subtract log D inside the integral. The functions t^{k-1} log(t^{k(k-1)}+O((1+C)/D)) converge in integral to k(k-1)t^{k-1}log t by dominated convergence (bounded above by a constant and below by the integrable limiting function). Finally integral t^{k-1}dt=1/k and integral t^{k-1}log t dt=-1/k^2. This gives the stated upper bound, including uniformity for induced hypergraphs.

Combining sections 4 and 5 proves the fixed-r formula. Expanding D=binom(d,r) completes the exact determination of c_r.

## 6. Unrestricted q-ary partitions, q>=3

Let N=q^d and a_d=(log d-(q-1)+o(1))/q, where the error is the uniform upper-bound error in section 5 for k=q, D=d, C=1. For a partition let S be the set of vertices in parts of dimension not equal to one, with s=|S|. On S^c the one-dimensional parts form a perfect matching in the induced hypergraph of coordinate lines. This has at most exp((N-s)a_d) possibilities, by section 5, uniformly in S.

Fix S. Its partition into non-line subcubes has at most exp(lambda s) possibilities, with lambda=(2/q^2)log d+1. To prove this, fix a total vertex order, and recursively select the part of the least remaining vertex. A part of dimension j has q^j vertices and at most binom(d,j) possibilities at a prescribed vertex. The normalized total weight of all options is at most

    sum_{0<=j<=d, j != 1} binom(d,j) exp(-lambda q^j)
      <= exp(-1) + sum_{j>=2} exp(-q^j) < 1.

Here j/q^j<=2/q^2 for j>=2 and q>=3, and binom(d,j)<=d^j. Induction on the size of the remaining subset now proves the claimed count: each first part contributes at most exp(lambda(s-q^j)) completions, and the sum of normalized factors is <=1. This bound avoids paying a spurious log d per vertex to encode the dimension labels.

Summing over S gives

    F_q(d) <= sum_{s=0}^N binom(N,s) exp(lambda s + a_d(N-s))
           = exp(N a_d)(1+exp(lambda-a_d))^N.

Since lambda-a_d=-(1/q-2/q^2)log d+O_q(1) tends to minus infinity, the logarithm of the second factor is o(N). The fixed-r theorem at r=1 supplies the matching lower bound F_q(d)>=F_{q,1}(d). This proves both asserted q-ary statements.

## Evidence, novelty and review

- Primary statement: Manting Guo, Peiru Kuang, Yan Wang, arXiv:2612.06977v1, submitted 2026-12-04, announced 2026-12-07, §7 (7.1)-(7.3), §8 Problem 8.1 and last paragraph. Indexed primary-document text from https://arxiv.cnoctave.top/pdf/2612.06977#page=18 gives the exact statements and coefficient. Abstract: https://arxiv.org/abs/2612.06977. Direct versioned rendering not available in this invocation; source screenshot could not be obtained. Source identity and exact q-ary coordinate definition should be checked independently before promotion.
- Prior machinery credited: source Lemma 2.3 (same-singleton-set completion), source Lemma A.1 and (7.2) (upper entropy bound); Glock–Joos–Kim–Kühn–Lichev, https://doi.org/10.1112/jlms.12899, Thm 3.5 (size-restricted counting theorem, not used). Standard Chernoff, bounded differences, martingale Bernstein/Freedman, Lovász local lemma and entropy chain rule used with their hypotheses exhibited.
- Proof is analytic, no numerical experiment or formal Lean checking is claimed. The main review obligations are the local degree martingale, probability of simultaneous local/global conditions, uniform error estimates in history probabilities and multiplicities, and exact statement fidelity/priority. The repository portfolio had no row mentioning this source or subcube enumeration at the initial search. A bounded external search located the source as open, but priority against intervening work is not adjudicated. Do not increment the verified count.
