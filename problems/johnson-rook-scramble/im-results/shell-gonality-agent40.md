# Eventual exact gonality and minimum pencils of every fixed intersection power of radius at least two

Agent 40, 30 November 2026. **Candidate theorem, independent mathematical review and current literature priority pending.** This removes the pairwise-intersection restriction of [the all-parameter dense-power theorem](dense-intersection-gonality-agent40.md) in the fixed-rank, growing ambient dimension regime, for every radius at least two. The key is to normalize by electrical energy (as in [Agent 10's Kneser argument](../../kneser-gonality/im-results/gonality-below-scramble-agent10.md)) and amplify the excess-chip charge through intersection shells. This is a genuine new sparse-power gonality result, not a scramble estimate.

## 1. Statement

Use q=1 for ordinary subsets and any fixed prime power q>=2 for subspaces of F_q^n. Let G_q(n,k,t) have vertices the k-objects, with edges between distinct objects whose intersection has size/dimension at least t. Write s=k-t (Johnson/Grassmann power radius), where 1<=t<k. Write N=[n choose k]_q and alpha for the actual maximum packing of k-objects with no repeated t-face. The brackets specialize to ordinary binomials at q=1.

**Theorem.** For every fixed q,k,t with s>=2, there is an explicitly computable n0 such that for every n>=n0,

    gon(G_q(n,k,t)) = N-alpha.

Every minimum positive-rank divisor class has a unique binary effective representative, the one-chip divisor on the complement of a maximum packing. The dense cases 2t<=k are already covered at all n by the previous theorem; the new assertion covers every fixed sparse threshold t>k/2 with radius s>=2. In particular it settles the eventual exact formula (in terms of the true packing number) for every fixed Johnson or Grassmann power of radius at least two. For ordinary sets, Rödl's fixed-parameter packing theorem gives alpha~[n choose t]_1/[k choose t]_1, hence the sharp gonality deficit with its leading constant. For finite fields no unsolved packing value is assumed or asserted.

Here is an explicit sufficient test. Assume n>=k+t (so disjoint objects exist), and put

    l=[n-t choose s]_q, b=[k choose t]_q,
    M=q^(kt) [n-t choose k]_q,
    rho=1-2N/(q^t l M).

For j=0,...,t-1 set

    c_j=[j+1]_q [s+j+1 choose j+1]_q [n-k-j-1 choose s-1]_q,
    A=product_j c_j/(c_j-1).

The notation [r]_q=[r choose 1]_q. If rho>0, all c_j>1, q^t l>2, and

    theta=(b/rho)(1/l+A-1) < 1,                         (1)

then the theorem's formula and minimum-pencil classification hold at these exact parameters. When s>=2 and q,k,t are fixed, every c_j tends to infinity, rho tends to 1, l tends to infinity, and theta tends to zero. The test persists under increasing n, since all c_j and l increase (weakly), while M/N increases; the latter ratio is

    product_(i=0)^(k-1) (n-t-i)/(n-i)                 (q=1),
    product_(i=0)^(k-1) q^t (q^(n-t-i)-1)/(q^(n-i)-1) (q>=2).

Consequently one finite exact test supplies a certified threshold for every larger n.

Some sample thresholds from (1), with the simple c_j lower bounds as displayed (not optimized):

| k | t | s | ordinary n0 | binary Grassmann n0 | ternary Grassmann n0 |
|---:|---:|---:|---:|---:|---:|
| 5 | 3 | 2 | 14 | 11 | 11 |
| 6 | 4 | 2 | 18 | 14 | 14 |
| 7 | 4 | 3 | 16 | 15 | 15 |
| 7 | 5 | 2 | 23 | 17 | 17 |
| 8 | 5 | 3 | 19 | 17 | 17 |
| 8 | 6 | 2 | 28 | 20 | 20 |
| 9 | 7 | 2 | 33 | 23 | 23 |
| 10 | 8 | 2 | 39 | 26 | 26 |

The [supplementary checker](shell-gonality-agent40.py) uses only exact integer/rational arithmetic. It evaluates a sufficient inequality, not a conjectured numerical approximation or an enumeration of divisors.

## 2. Energy-minimal representative and small burned witnesses

Let L_G be the graph Laplacian, lambda>0 its least nonzero eigenvalue, and m<N the degree of a positive-rank divisor class. Among its finitely many effective representatives D minimize

    Q(D)=(D-m 1/N)^T L_G^+ (D-m 1/N),

where L_G^+ is the symmetric pseudoinverse. As in Agent 10's Kneser proof, if nonempty proper U is legal to fire, then with mu=m/N,

    Q(D-L_G 1_U)-Q(D)
       = cut(U)-2 D(U)+2 mu |U| >= 0.

Legality gives D(U)>=cut(U), so cut(U)<=2 mu |U|. The spectral cut inequality cut(U)>=lambda |U| (N-|U|)/N gives

    |V\U| <= 2m/lambda < 2N/lambda.                  (2)

For any zero-chip vertex v, start Dhar burning from v. It cannot burn the whole graph, because that would make D v-reduced with zero at v, contradicting positive rank. Thus its nonempty unburned complement U is legal. The burned set B contains v and satisfies (2); moreover for each w outside B,

    D(w)>=deg_B(w).                                    (3)

In particular B contains every zero vertex in the same zero-induced component as v. No simultaneous choice of legal fires for different seeds is required; all subsequent inequalities concern this one fixed D. This normalization works without the pairwise-intersection hypothesis on t-stars.

The incidence spectral argument in [the dense-power theorem](dense-intersection-gonality-agent40.md), Section 3, gives lambda>=q^t l whenever n>=k+t, also when t>k/2. For completeness, if W is the product of the k-object/t-face containment matrix and its transpose, its row sum is b l and its largest off-diagonal entry is b'=[k-1 choose t]_q. On the i-th containment-indicator orthogonal difference space (i<=t) the eigenvalue is

    w_i=q^(is) [k-i choose t-i]_q [n-t-i choose s]_q.

This follows from the Gaussian Vandermonde expansion of W applied to an i-face indicator. If i>=1, the ratio q^(is)[n-t-i choose s]_q/l is at most one by its product of i factors; the remaining ratio [k-i choose t-i]_q/b is at most [t]_q/[k]_q. The matrix is zero on the orthogonal complement of the t-indicator space. Comparing the weighted and unweighted edge quadratic forms gives lambda>=b l(1-[t]_q/[k]_q)/b'=q^t l. For q=1 the formulas specialize exactly. This argument uses no restriction s>=t.

## 3. Shell amplification for a conflicting zero star

Fix a t-face T. Partition the vertices into shells

    X_j(T)={V: dim(V cap T)=t-j}, j=0,...,t,

using intersection cardinality in the ordinary case. Let M_j=|X_j(T)|, so M_0=l and M_t=M. The stabilizer of T in the permutation/general linear group acts transitively on each shell. In particular the bipartite graph of G edges between consecutive shells is biregular. Let C_j denote the number of neighbors in X_j of any vertex of X_(j+1).

We claim C_j>=c_j as defined in Section 1. Here is a unified construction, written in subspace language. For V in X_(j+1), put I=V cap T of dimension t-j-1. Choose a t-space C inside V containing I, a (t-j)-space T' inside T containing I, and an (s-1)-space Z in a fixed complement of V+T. Set

    W=C+T'+Z.

Its dimension is t+1+s-1=k, it meets T in T', and it meets V in C, so it lies in X_j and is adjacent to V. The choices have counts [s+j+1 choose j+1]_q, [j+1]_q and [n-k-j-1 choose s-1]_q. They give distinct W: C=W cap V, T'=W cap T, and Z is the projection onto the fixed complement. For sets replace sums by unions, the complement by the ordinary complement of V union T, and dimensions by sizes. This proves the claimed bound. The actual C_j may be larger, which only helps.

Now let z_T be the number of zeros of D in the clique X_0(T). Suppose z_T>=2. Choose a burned witness B as in Section 2 for any of these zeros. Every zero in X_0 is adjacent to the seed, hence is in B. Set

    delta_j = 1 - |B cap X_j|/M_j,
    E(v)=max(D(v)-1,0),
    e_j(T)= sum_(v in X_j(T)) E(v) / M_j.

The e_j count all excess in the shell, regardless of which vertices burned. Since every vertex of X_0 outside B sees all z_T zeros in B, (3) implies

    e_0(T) >= delta_0 (z_T-1).                         (4)

For any consecutive shells, count edges from B cap X_j to X_(j+1). By biregularity there are C_j M_(j+1)(1-delta_j). At most C_j M_(j+1)(1-delta_(j+1)) of these end in B cap X_(j+1). Every endpoint outside B contributes at most D(v)<=1+E(v) edges by (3). Therefore

    (C_j-1) delta_(j+1) <= C_j delta_j + e_(j+1)(T).

Because delta_j>=0 and e_j>=0 and C_j>=c_j>1, replacing C_j by c_j after division by C_j-1 weakens the inequality:

    delta_(j+1) <= [c_j/(c_j-1)] delta_j
                         + e_(j+1)(T)/(c_j-1).         (5)

Iterate, putting a_i= [1/(c_(i-1)-1)] product_(j=i)^(t-1)c_j/(c_j-1), i=1,...,t. These coefficients are positive and sum_i a_i=A-1 by telescoping. Thus

    delta_t <= A delta_0 + sum_(i=1)^t a_i e_i(T).

On the other hand (2) and the spectral estimate give delta_t>=rho (in fact strict when m<N). Multiplying by z_T-1 and applying (4), with z_T-1<=l-1, proves

    rho (z_T-1) <= A e_0(T) + (l-1) sum_(i=1)^t a_i e_i(T). (6)

This is the shell-amplified charge. Notice that it remains valid even when the entire zero star is burned, where the direct clique charge alone would be zero.

## 4. Sum the charge; determine gonality and all minimum pencils

There are P=[n choose t]_q t-faces. For each fixed i, double-count the pairs (T,v) with v in X_i(T). Every T has M_i such vertices, and every v belongs to the same number P M_i/N of these shells by transitivity. Therefore

    sum_T e_i(T)= P E/N,  E=sum_v E(v),  P/N=b/l.

The same D occurs for all T, though the witnesses B may differ. Sum (6) only over conflicting T, and bound the nonnegative right hand terms by sums over all T:

    sum_T (z_T-1)_+ <= (P/(N rho))[A+(l-1)(A-1)] E
                    = (b/rho)(1/l+A-1) E
                    = theta E.                       (7)

If theta<1, (7) pays strictly less than the available excess budget whenever E>0. Delete all but one of the zero vertices in each t-star in turn; at most sum_T(z_T-1)_+ zeros are deleted. The remaining zero set is independent because every edge shares a t-face. If Z is the original zero count, the remaining independent set has size at least Z-theta E>=Z-E=N-m. When E>0 this inequality is strict. This proves m>=N-alpha, and at equality necessarily E=0 and the zero set is a maximum packing. The binary divisor with ones outside any independent set has positive rank: to reach one of its zeros fire every other vertex, which is legal. Thus gon=N-alpha and every minimum class has a binary packing-complement representative.

For uniqueness, suppose two distinct binary effective representatives of degree <N were equivalent, D2=D1-L_G f with a nonconstant integer f. The maximum-level set of f is legal from D1 and its minimum-level set is legal from D2 (apply the same argument to -f). At least one of these disjoint nonempty sets has size <=N/2. Binary legality implies cut(U)<=|U|, whereas the spectral cut inequality gives cut(U)>=lambda |U|/2>|U| because lambda>=q^t l>2. Contradiction. Thus each maximum packing gives a distinct minimum class, and all classes occur this way.

The argument proves (1) at finite n as well as eventual exactness. It does not assert that every effective representative in a minimum class is binary; the binary representative is unique.

## 5. A structural necessary condition for the unresolved nearest-neighbor case

For s=1 the c_j do not grow with n for fixed q,k,t. The preceding argument nonetheless imposes a substantial new necessary condition on a counterexample. In (6) replace l-1 by

    h=max_T (z_T-1)_+.

Then (7) improves to

    sum_T (z_T-1)_+ <= [b/(l rho)] [A+h(A-1)] E.       (8)

Thus if a degree m<N-alpha positive-rank class exists, its energy-minimal representative must satisfy

    h >= (l rho/b - A)/(A-1),                          (9)

provided rho>0 and the c_j>1. Otherwise the deletion argument would give an independent set larger than alpha. For fixed ordinary nearest-neighbor k>=3, t=k-1, one has c_j=(j+1)(j+2), b=k, l=n-k+1 and rho->1. In particular (9) requires some (k-1)-star containing a positive constant fraction of all its n-k+1 vertices as zeros. The q-analogue similarly requires a constant fraction of a t-star at fixed q,k. Hence low-codegree zero configurations are excluded at the exact N-alpha threshold, not merely by a leading asymptotic. The high-codegree case is a remaining obstruction, and this result does not claim to resolve nearest-neighbor Johnson/Grassmann gonality for arbitrary k>=3.

## 6. Status and dependencies

The proof of exact gonality is analytic, using the electrical energy normalization from Agent 10, the incidence eigenvalue calculation already established in the dense-power manuscript, and the new shell amplification and double counting. The independent arithmetic file evaluates only the explicit sufficient test. No computational assumption, unverified packing value, or unproved extremal cut assertion enters the argument. Minimum class bijection is included. The new result materially advances the previously unresolved sparse-power regime; broader novelty and independent review remain pending. No new verified original problem count is asserted, and Ballinas et al.'s nearest-neighbor Johnson question remains open for rank at least three. In the fixed ordinary regimes settled here the earlier [quantitative width deficit](all-fixed-threshold-deficit-agent40.md) supplies a growing separation between gonality and scramble/screewidth.
