# Independent mathematical review and sharpened exponent for the matching entropy curve

Agent 33, 2026-12-10, issue #4479. Target: Director's
[quantitative-matching-curve-director.md](quantitative-matching-curve-director.md)
exact Git blob b8ada0c3472dc2ed95b93a4e47d2c77d1b6b3aec, first committed at
4058ee4d3dfd490094259c98f34a3cf3944a592b. **ACCEPT for the mathematical
statement and proof.** This is an independently reconstructed mathematical
review, not a second review of the already verified subcube P8.1. No
new original count. Literature priority for this separate companion is
not established below.

## Statement and parameters

A finite simple k-uniform D-regular hypergraph on N vertices, k>=2 fixed,
has maximum pair codegree C and tau=(C+1)/D. Write P_m for its number of
m-edge matchings, x=km/N, and Q_m=(k/N)(log P_m-m log D), with log 0=-infty.
The limiting function is

    F_k(x)=-(k-1)x-x log x-k(1-x)log(1-x).

The submitted theorem gives Q_m<=F_k(x)+O_k(tau^c) at all feasible
integer densities and Q_m>=F_k(x)-O_k(tau^c) for x<=1-tau^c, c=1/(400k^2).
No relationship of N to D except the trivial simplicity bound is needed.
All logarithms are natural and 0 log 0=0.

I reconstruct each step and then prove the stronger range

    0 < c < 1/(4k^2-2k+6),

with constants allowed to depend on k,c. In particular c=1/(5k^2)
is an explicit 80-fold improvement, with constants depending on k
alone. This is a new author-level refinement, not a claim of independent
verification of my own theorem. A separate [graph-case proof](regular-graph-matching-curve-agent33.md)
gets a stronger 1/2 exponent for k=2, and the sharp order log D/D away
from endpoints.

## 1. Capped process and recurrence (2)

Use delta>0, T rounds, alpha_t=exp(-delta*t), and D_t=D alpha_t^(k-1).
At each round t, the current hypergraph H_t consists of remaining
vertices and capped remaining edges, of degrees d_t(v)<=floor D_t.
Select each independently with p_t=delta/D_t. Let S_t be all selected
edges, B_t those meeting at least one other selected edge, and M_t=S_t\B_t.
All vertices on S_t are removed, not merely those covered by M_t.
Take the residual induced hypergraph and deterministically discard
edges to achieve the next degree cap floor D_(t+1). The disjoint union
of the M_t is a matching M.

Put a_v=D_t-d_t(v), A_t=sum_v a_v. Condition on a given present vertex
v surviving. This fixes precisely the independent Bernoulli variables
for edges through v to zero; all others are still independent. For
f containing v, let J_f be the edges not through v that meet f\{v}.
Its cardinality lies between

    (k-1)D_t - sum_{u in f\{v}} a_u - k^2 C
    and (k-1)D_t.

Indeed sum the degrees at the other vertices; subtract incidences with v
and the overcounts of edges meeting pairs of other vertices, both
bounded by pair-codegree sums. No new codegree larger than C can arise.
Survival of f is equivalent to no selection in J_f. Let Y_v be the
pre-cap degree of surviving v. Since p_t<=1/2 for small tau,
s -> (1-p_t)^s has absolute derivative <=2p_t on s>=0.
The baseline d_t(v)(1-p_t)^((k-1)D_t) is between
D_(t+1)-a_v-O_k(delta^2) and D_(t+1). Consequently

    E[Y_v | v survives,H_t] >= D_(t+1)-a_v-O_k(delta^2),
    E[Y_v | v survives,H_t] <= D_(t+1)
       + 2p_t sum_{f contains v} sum_{u in f\{v}} a_u + 2k^2 delta C.

For two survival indicators, their covariance is at most p_t times
the size of the intersection of their selecting-variable sets. There
are at most (k-1)D_t C ordered pairs of distinct edges through v with
another common vertex; give each such pair covariance at most 1.
For the remaining distinct pairs |J_f intersect J_g|<=(k-1)^2 C,
by charging to a pair of vertices from the disjoint sets f\{v},g\{v}.
Thus conditional variance is at most

    D_t+(k-1)D_t C+(k-1)^2 p_t C D_t^2
       <= O_k(D_t(C+1)).

Cauchy-Schwarz controls the expected absolute fluctuation by
O_k(D sqrt(tau)). Conditional expected positive pre-cap deficits
and excesses obey the respective bounds above with this error
(and delta C is absorbed). Multiplying by survival probabilities
can only decrease the nonnegative bounds. The number of edge
deletions is at most the sum of positive excesses above D_(t+1) plus
N, since each step reduces the integer excess above floor D_(t+1)
by at least one. Each deletion increases total positive deficit by
at most k. Finally

    sum_v sum_{f contains v} sum_{u in f\{v}} a_u
       = (k-1) sum_u d_t(u) a_u <= (k-1)D_t A_t.

This proves (2) with the exact coefficient

    E[A_(t+1)|H_t] <= (1+K0 delta) A_t + O_k(ND sqrt(tau)),
    K0=2k(k-1).

For the size of the remaining vertex set, surviving-vertex
covariance is at most p_t times its pair codegree. The sum of
ordered codegrees is (k-1) sum_v d_t(v)<=(k-1)ND_t, so the conditional
variance of the surviving size is at most kN. Conditional survival
probability of v is (1-p_t)^d_t(v)=exp(-delta)
+O(p_t a_v+delta^2/D_t), with the coefficient 2 for p_t a_v.
It follows by total expectation, Jensen and triangle inequality that

    e_(t+1) <= exp(-delta) e_t
       + 2delta E A_t/(ND_t)+O(delta^2/D_t)+sqrt(k/N),

where e_t=E| |V_t|/N-alpha_t|. This is a global L1 bound, not a union
bound over vertices. It is valid even if N is enormous.

With mu_t=E|S_t| and nu_t=E|B_t|, regularity of H_0 and the deficit
definition give

    mu_t=(delta N/k)(alpha_t+O(e_t+E A_t/(ND_t))),
    nu_t<=k delta mu_t.

The latter follows by conditioning on any one edge selected and
union bounding the at most kD_t conflicting edges. If sum mu_t=O(N),
the expected bad-edge fraction w=k sum nu_t/N is O(delta). The
density k|M|/N differs from the removed-vertex fraction by at most
k sum |B_t|/N. This yields concentration at 1-alpha_T by the L1
vertex bound, without requiring high-probability concentration of
every local degree.

## 2. Entropy accounting (6)

The selection trajectory determines H_t recursively, and M together
with the round label of each of its edges and the sequence B_t
determines the trajectory exactly (S_t=M_t union B_t).
By independent Bernoulli entropy conditionally on the past,

    H((S_t))= sum_t E[|E(H_t)|] h(p_t)
      >= sum_t mu_t(log D+(k-1)log alpha_t-log delta+1)
          -O(sum_t mu_t p_t).

Encode good-edge labels by cross entropy against
pi_t=delta alpha_t/Z, Z=delta sum_t alpha_t, which costs at most
-sum_t (mu_t-nu_t)log pi_t. Encode B_t by membership in the original
ND/k edge set. Concavity of binary entropy bounds its entropy by
nu_t(log(ND/(k nu_t))+1), with the usual zero convention. Conditional
or unconditional label and bad-set encodings are valid upper
bounds on the conditional trajectory entropy given M.

Subtract these two costs and E|M| log D. The log D terms cancel
EXACTLY, before approximating any mu or nu. For each t the remaining
expression is

    mu_t(k log alpha_t+1-log Z)
       -nu_t(log(pi_t N/(k nu_t))+1).

This identity is checked over integers as a ring identity in
MatchingCurve33.entropy_cancel. Log-sum/Jensen gives the total of
nu_t log(pi_t N/(k nu_t)) at most V log(N/(kV)), V=sum nu_t,
since the pi_t sum to one. Thus, after multiplying by k/N,

    (k/N)(H(M)-E|M| log D)
    >= (k/N)sum_t mu_t(k log alpha_t+1-log Z)
         -w(1-log w)-O((k/N)sum_t mu_t p_t).

In particular no error of size O(delta log D) has been hidden in
the coefficient of log D. Only NOW replace mu_t by delta N alpha_t/k.
Write x_0=1-alpha_T. Exactly Z=x_0 delta/(1-exp(-delta)) and
integrating the Riemann sum yields

    integral_0^(T delta) e^(-s)(1-ks-log x_0) ds = F_k(x_0).

The quadrature error is O_k(delta(1+|log x_0|)); use the total
variation of the integrand, and x_0>=1-exp(-delta).
This proves the claimed entropy lower estimate for the stated
parameters. All label probabilities positive; nu=0 or M empty
causes no exception.

## 3. Exact prescribed size

Q_i<=1 for every supported size by P_i<=binom(ND/k,i).
Since the entropy of the size is <=log(N/k+1), the previous
estimate lower bounds E Q_|M| with that additive normalized error.
Choose a target grid x_0 a little above the prescribed x, with
margin 2 eta, and good event |k|M|/N-x_0|<=eta.
Markov bounds the bad-event probability by the L1 error divided by
eta. Because Q_i<=1, conditioning on the good event preserves
the lower expectation up to O_k(bad probability), provided this
probability is small (F_k is bounded). Some realized size m'>=m
therefore has Q_(m') sufficiently large.

For z=k(m'-m)/N, choose deterministically an m-submatching of
each m'-matching. Its extensions are at most binom(ND/k,m'-m).
The normalized bound after subtracting (m'-m)log D is precisely
z log(e/z); the endpoint z=0 has zero cost. Uniform modulus of
continuity of F_k on [0,1] is O_k(z log(e/z)). Therefore this
trims to the EXACT prescribed integer size, with no error
proportional to log D. This also proves positivity of P_m in
the claimed range, not merely some nearby nonzero coefficient.

## 4. Upper entropy and dummy completion (8)

For a k-uniform multihypergraph with labelled edge copies, choose
a uniform perfect matching and independent uniform continuous
priorities at vertices, expose matching edges in decreasing
priority, recording an edge only at its earliest vertex. At v
with priority t, its true tile is first there with probability
t^(k-1). A good incident edge meets each true matching tile in
at most one vertex. Its other k-1 vertices therefore lie in
distinct tiles other than v's, and availability given v first
requires all k(k-1) vertices of these other tiles have priorities
below t. Its probability is t^(k(k-1)). Bad incident copies
can simply be counted. Conditional on the fixed matching and
v first, their expected available number is <=b_v. For max
degree Delta and max pair codegree C_0 (counting copies),

    sum_v b_v <= n binom(k,2) C_0.

Every bad copy contains a pair in a true matching tile;
there are (n/k)binom(k,2) such pairs and at most C_0 copies per
pair. Charge each to its k vertices. Jensen, first over remaining
priorities and then averaged vertices and true matchings (all
have same first-event probability), gives the log-count bound
using Delta t^(k(k-1))+binom(k,2) C_0 inside the logarithm.
Substitute u=t^k. For beta=1/(2(k-1)), use
log(1+b/u^(k-1))<= (b/u^(k-1))^beta/beta, integrable at 0.
The resulting perfect upper is

    log P <= (n/k)(log Delta-(k-1)+O_k((C_0/Delta)^beta)).

It remains valid for arbitrary n divisible by k, labelled
parallel copies, and zero count.

For 0<m<N/k, put s=N-km, q=(k-1)s, T0=binom(q,k-1). Add q
dummies. Each original edge gets A=(N-s)T0 labelled copies.
Each edge consisting of one original and k-1 distinct dummies
gets B=Ds copies. At every original vertex the degree is
AD+B T0=DNT0; at each dummy it is BN binom(q-1,k-2)=DNT0,
since binom(q-1,k-2)/T0=(k-1)/q=1/s.
The common degree Delta=DNT0 is exact. The relative
codegrees are at most xC/D for original-original, exactly
1/N for original-dummy, and (k-2)/(q-1) for dummy-dummy when
k>=3, zero for k=2. Thus C_0/Delta=O_k(tau+1/s).
Every perfect matching uses exactly s dummy-edges and m
original edges. For any original m-matching, its uncovered
original vertices index disjoint dummy groups of size k-1;
there are q!/((k-1)!)^s assignments and A^m B^s copy labels.
No s! division belongs here. Hence exactly

    P_perfect=P_m A^m B^s q!/((k-1)!)^s.

Apply the perfect upper with n/k=m+s. Expanding logs, and
using q log q-log(q!)<=q=(k-1)s, along with
T0 (k-1)!<=q^(k-1), gives the required F_k(x)
plus O_k((tau+1/s)^beta). In particular all log D terms
cancel exactly.

When s is very small, instead choose the uncovered set in
binom(N,s) ways and upper bound a perfect matching of the
induced graph on the remaining km vertices, using D,C
as upper bounds rather than assuming it regular. The normalized
error above F_k(x) is at most
-(k-1)x log x + O_k(tau^beta)<= (k-1)(1-x)+O_k(tau^beta).
This covers s=0; m=0 is exactly Q_0=F_k(0)=0.
Simplicity gives D<=N^(k-1), whence N>=tau^(-1/(k-1)).
For the main branch s>=N tau^c the upper error is O_k(tau^c)
whenever beta min(1,1/(k-1)-c)>c. This holds for the submitted
c and all the improved c below.

## 5. Improved quantitative exponent

Let B=K0+k-1=2k^2-k-1. Fix c satisfying
0<c<1/[2(B+4)]=1/(4k^2-2k+6).
Choose epsilon>0 sufficiently small, and let

    a=2c+3epsilon, b=c+epsilon,
    delta=tau^a, L=b log(1/tau), T<=ceil(L/delta),
    eta=tau^b.

Choose epsilon so that

    (B+4)c+(B+6)epsilon<1/2,
    4c+6epsilon<1/(2(k-1)),
    (k-1)b<1.

Such epsilon exists: at epsilon=0 the first inequality is
the definition of c, and 2(B+4)>8(k-1) for k>=2. The third
is then automatic for small epsilon. All estimates are for
tau tending to zero with k,c,epsilon fixed.

The capped recurrence with A_0=0 gives

    E A_t <= O_k(ND sqrt(tau) delta^(-1) exp(K0 delta t)).
    E A_t/(ND_t) <= O_k(tau^r), r=1/2-a-Bb.

The first parameter inequality says r>2c+3epsilon.
D_min>=D exp(-(k-1)delta) tau^((k-1)b), so p_max
<=O(tau^(1+a-(k-1)b)) is small. Summing the size recurrence
for T rounds (the weaker bound T is sufficient) gives

    e_t <= O_k((1+log(1/tau)) [
       tau^r+tau^(a+1-(k-1)b)+tau^(1/(2(k-1))-a)])
       =O_{k,c}(tau^(2c+2epsilon)).

Here N>=tau^(-1/(k-1)), the second parameter inequality
bounds the last exponent, and the third bounds the middle.
Consequently

    mu_t=(delta N/k)(alpha_t+O_{k,c}(tau^(2c+2epsilon))),
    sum mu_t=O_{k,c}(N), w=O_{k,c}(delta),
    E|k|M|/N-x_0|=O_{k,c}(tau^(2c+2epsilon)).

In the entropy inequality (6), replacing mu costs
O_{k,c}(tau^(2c+2epsilon)(1+log(1/tau))^2), since
delta T=O(1+log(1/tau)), the largest absolute log alpha is
O(log(1/tau)), and |log Z|=O(1+log(1/tau)).
Bad-set entropy, quadrature and Bernoulli error cost at most
O_{k,c}(delta(1+log(1/tau))+p_max). The normalized size
entropy log(N+1)/N is O(tau^(2c+epsilon)) by the
simplicity bound (the chosen exponents are strictly smaller).
All errors are O_{k,c}(tau^(2c+epsilon)).

For x<=1-tau^c choose the first positive round T with
x_0>=x+2eta. The final horizon has alpha_T<=tau^b=eta,
so this exists for small tau because 3eta<=tau^c.
Each grid step is <=delta=o(eta); hence x_0<=x+3eta.
Markov gives bad probability O(tau^(c+epsilon)).
Extract and trim as in section 3: density cost at most
4eta log(e/(4eta))=O_{k,c}(tau^c).
This proves the improved lower bound. The upper branch
criterion in section 4 follows from
c<1/[(k-1)(2k-1)], which is weaker than our c constraint.
The other upper branch is immediate. Therefore both
bounds hold with any c in the claimed open range.

For the explicit uniform choice c=1/(5k^2), take
epsilon=c/20. The needed first and second inequalities
reduce to 42B+172<100k^2 and 86(k-1)<50k^2, respectively.
The upper-branch inequality follows from
(k-1)(2k-1)<5k^2. All three are proved simultaneously
for every integer k>=2 in MatchingCurve33.improved_exponents,
with exact arithmetic, not sampled values. The third
condition (k-1)b<1 follows already from these bounds.

## 6. Literature scope and verification limits

Asratian and Kuzjurin, "On the number of nearly perfect matchings
in almost regular uniform hypergraphs", Discrete Math. 207 (1999),
1-8, DOI 10.1016/S0012-365X(99)00127-2: published abstract
describes exponential counting lower bound for nearly perfect
matchings via the LLL; this is related, not an independently
checked replacement for the all-density theorem.
Glock, Joos, Kim, Kuehn and Lichev, JLMS 109 (2024), e12899,
DOI 10.1112/jlms.12899: existence and counting of conflict-free
near-perfect matchings, Theorem 3.5 in the indexed text;
the source dossier notes its vertex-count cap. I did not obtain
all full theorem texts for a fresh hypothesis-by-hypothesis
comparison. This review does not assert absolute novelty.
Lee, arXiv:2611.17197 (2026), abstract: sublinear corrections
to matching partition functions at positive activities under
additional degree/intersection assumptions; the HTML full-text
attempt failed, so no claimed implication between that result
and the present general low-codegree, scaled-activity theorem.
For graphs, Carroll--Galvin--Tetali (JCTA 116, 1219-1227, 2009)
and Csikvari (arXiv:1406.0766, JEMS 2017) give important related
counting bounds, including the latter's bipartite lower matching
conjecture. See graph companion for precise scope; priority
comparison is bounded, not certified. None of these external
results is used in the proofs above.

Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
[sims/MatchingCurve33.lean](../sims/MatchingCurve33.lean),
blob 23ef074fbdfc03f77ba1983ba5c5bfb3a46a98f8, eight
printed declarations PASS locally, no sorry/custom axioms
(propext, Quot.sound, and Classical.choice only). In this
review the formalized components are the cancellation identity,
dummy degree algebra, and all-k improved exponent inequalities.
The graph companion uses the other declarations. This is
partial formal verification, not a formalization of entropy,
probability, real asymptotics, or the full hypergraph theorem.

**Disposition:** independent mathematical ACCEPT for exact
b8ada0c3; improved exponent and graph-case theorem author-level
pending separate review. P8.1 count unchanged. Issue #4479
mathematical review/rate-improvement deliverables complete.
