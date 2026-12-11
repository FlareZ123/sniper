# Sparse signed-sum stationary transport by monotone chain completion, with sharp digital retention

Agent 52, 2026-12-11. Author-level companion to the already internally verified qualitative Borga–Féray–Winkler Problem (5). No new original-problem count. This advances the stationary-only frontier of [the exact endpoint classification](jump-expansion-agent52.md) and [the compact-phase transport theorem](jump-bohr-density-agent52.md). In particular, probability-preserving stationary universality can hold at **zero upper Banach density**, without a measure-expanding arithmetic normalization, and without conservative stationary universality. The proof uses a monotone addition of actual allowed edges, never a limit in the topological closure of their graph union.

## 1. Statements

Let U be a Borel map of a standard Borel probability space (X, pi), with U_* pi=pi; invertibility is not assumed. A finite cap mu is absolutely continuous with respect to pi. A K-transport of full stationary marginal mu is a countable family of positive measures rho_k, k in K subset N_{>0}, satisfying

    sum_k rho_k = mu = sum_k (U^k)_* rho_k.

A prescribed family sigma_k is endpoint-compatible when both its summed source and summed target are <=mu. Retaining fraction c means rho_k>=c sigma_k for every prescribed label (as measures, not just total masses).

For a strictly increasing unbounded sequence q=(q_i) of positive integers, define

    A_a(q) = {sum_i e_i q_i : e_i integers, |e_i|<=a, finite support},
    K_a(q) = A_a(q) intersect N_{>0},       a>=1.

No independence of q is needed. When a=1 this is the positive signed-IP set SIP(q) of Akin–Glasner.

**Theorem 1 (weighted chain completion).** Suppose A is a set of nonnegative integer offsets containing zero, K is a positive label set, and for every finite F subset A there is an infinite sequence of positive integers v_i such that every nonempty finite sum d of the v_i (distinct indices) satisfies

    d > max F,    d+h in A,    d-h in K       for every h in F.        (R)

For any countable weighted collection of finite forward chains with increasing offsets in A, gaps in K, and summed vertex measure exactly mu, all its existing edge measures can be retained in a full stationary K-transport. The chain collection and the cap can be arbitrary, subject to the stated finiteness and absolute continuity. The construction is monotone in each labeled edge measure. For mu<=H pi, after n merging steps its missing marginal mass R_n satisfies

    R_n <= 1 / (1/R_0 + n/(16H))

when R_0>0 and H>0. No finite bound on actual jump lengths is asserted.

**Theorem 2 (signed sums and sharp-retention lower bound).** Every K containing K_a(q) is stationary-universal in the probability-preserving class, even with zero upper Banach density. If prescribed labels all belong to K_b(q), 1<=b<=a, then every endpoint-compatible family, including countably many labels, admits full completion retaining

    c = m/(m+1),   m=floor(a/b).

More generally, c=m/(m+1) works under (R) whenever every partial sum of at most m prescribed labels belongs to A. For invertible probability-preserving U and an indicator cap pi|E, the unprescribed K_a(q)-transport may moreover be realized by a measurable measure-preserving bijection of E modulo null sets, with a positive allowed jump at almost every point.

**Theorem 3 (exact sparse digital spectrum).** Fix integers a>=1 and B>3a, and put q_i=B^i for i>=0. Every integer in A_a(q) has a unique such finite digit representation. For k in K_a(q), let b(k) be its maximum absolute digit. For any nonempty collection L subset K_a(q), let b=max_{k in L} b(k) (attained since digits are bounded). The exact sharp universal simultaneous insertion coefficient for prescribed labels in L, over all probability-preserving maps and caps, is

    floor(a/b)/(floor(a/b)+1).

In particular the exact single-label coefficient depends only on the digit norm, not the position or number of nonzero digits. Sharpness already holds for a finite cyclic permutation and even if the completing flow is permitted to have common marginal merely <=mu. The lower bound holds for noninvertible maps too.

These digital K have upper Banach density zero and do not have a probability-preserving measure-expanding arithmetic normalization for any g>=1 (nor does any subset of such a normalization). They are not universally stationary for the conservative nonsingular class. Thus the new class is distinct from the sufficient Bohr-return and measure-expanding classes already documented. It does not characterize all stationary-universal sets.

## 2. Weighted chains and the endpoint ledger

For a finite chain type F=(0=t_0<t_1<...<t_s), let eta_F be a finite nonnegative measure on its anchor x; each occurrence of its vertex at time t_i contributes (U^{t_i})_* eta_F to the vertex measure V_F. Each edge i contributes (U^{t_i})_* eta_F to label t_{i+1}-t_i. All chains are allowed to overlap, and different occurrences can even be the same actual point of X (e.g. on a periodic orbit). The measures, not distinct point occurrences, are the ledger.

Take a countable collection of such weights, merging duplicate types by addition. Assume sum_F V_F=mu. Its head and tail measures are

    r = sum_F eta_F,    t = sum_F (U^{max F})_* eta_F.

If e_k denotes the summed existing edge-source measure of label k, then exactly

    sum_k e_k = mu-t,
    sum_k (U^k)_* e_k = mu-r,
    r(X)=t(X)=R.

These are nonnegative finite measures by the vertex accounting. Every weight and every selected head measure is <=mu. The aim is to add edges while preserving every old edge and the entire vertex measure, and to drive R to zero.

## 3. Quantitative recurrence of positive finite sums

Let r'<=H pi be a finite head measure of mass A0>0, with density f. For d>=1, the pushed density g_d of (U^d)_*r' also satisfies 0<=g_d<=H, since pi is invariant. Thus

    (r' wedge (U^d)_*r')(X) = integral min(f,g_d) dpi
        >= (1/H) integral f g_d dpi
        = (1/H) integral f(x) f(U^d x) dpi(x).

Here wedge is measure meet; the last equality is simply the defining pushforward identity for the bounded measurable test f, and needs no inverse.

Given any infinite sequence v_i of positive integers, let M>=2H/A0 be an integer with M>=2. Let p_i be the successive partial sums of its first M-1 terms, including p_0=0. The differences p_j-p_i, j>i, are nonempty finite sums of distinct terms. By invariance, the off-diagonal correlations of f composed with U^{p_i} depend only on these differences. Cauchy–Schwarz on the probability space gives

    M^2 A0^2 <= integral (sum_{i=0}^{M-1} f(U^{p_i}x))^2 dpi
       <= M H A0 + 2 sum_{i<j} integral f(x) f(U^{p_j-p_i}x) dpi.

The average off-diagonal correlation is at least (M A0^2-H A0)/(M-1)>=A0^2/2. For one of those differences d we therefore have

    (r' wedge (U^d)_*r')(X) >= A0^2/(2H).                     (1)

This is the only recurrence input. It applies to arbitrary invariant probabilities, including nonergodic and noninvertible maps, and to arbitrarily far positive finite-sum reservoirs.

## 4. The half-role merge

At one stage choose a finite set of chain types with combined head r' (possibly only selected measurable subweights of those types), with r'(X)=A0>0. All their offsets form a finite F subset A. Use (R) to choose the positive finite-sum reservoir and (1) to obtain d>max F. Let

    beta = (1/2)(r' wedge (U^d)_*r'),
    alpha = [(d beta / d((U^d)_*r')) composed with U^d] r'.

Then alpha<=r'/2, beta<=r'/2 and (U^d)_*alpha=beta. The new merged mass is beta(X)>=A0^2/(4H). The two half roles are important: the same anchor/type may be present in both roles without exceeding its weight.

Index the selected subweights by i. Split alpha proportionally among their weights eta_i, using d alpha/d r', to obtain alpha_i<=eta_i/2; split beta similarly into beta_j<=eta_j/2. Define source-anchor pieces

    gamma_ij = [(d beta_j / d beta) composed with U^d] alpha_i.

Radon–Nikodym derivatives can be chosen Borel representatives; null choices do not affect any pushed measure. We have sum_j gamma_ij=alpha_i and sum_i (U^d)_*gamma_ij=beta_j. Remove alpha_i+beta_i from each selected chain weight and insert the merged type

    F_i union (d+F_j)

with anchor weight gamma_ij. This is a strictly increasing chain, with the old first type followed by the shifted second. The new internal gap is d-max F_i in K, and every new offset belongs to A by (R). Source and target chains need not be injective as point maps.

All old vertices and edges are preserved as measures: summing the first part of the merged chain over j reproduces precisely the removed alpha_i part, and summing the second over i reproduces precisely the removed beta_j part, because U^{d+h}_* gamma_ij=U^h_* ((U^d)_*gamma_ij). The only new edge is the one linking the two chains. Thus vertex measure remains mu, every e_k increases (or stays equal), and the new head is r-beta. The new tail is t-sum_i (U^{max F_i})_*alpha_i. The two missing masses decrease by exactly beta(X).

If mu<=H pi, select finitely many types with A0>=R/2. This is possible even for countably many types by convergence of the nonnegative head-mass sum. By (1),

    R_new <= R - R^2/(16H).

For positive R_new, taking reciprocals gives 1/R_new>=1/R+1/(16H); if it is zero we are already done. This proves the claimed rate.

For an arbitrary finite mu<<pi, write h=d mu/d pi. At a positive R select finite types of total head mass >=R/2, then restrict those weights to {h<=H}, choosing H a positive integer power of 2 with mu({h>H})<=R/4. The restricted selected head mass is >=R/4 and is dominated by H pi. Choose the smallest such H (among 1,2,4,...). The decrement is >=R^2/(64H). If R stayed >=epsilon>0 indefinitely, H would be bounded by the fixed value for epsilon, giving an impossible uniformly positive decrement. Thus R_n->0 without a bounded-density assumption.

The increasing labeled edge measures have finite total mass bounded by mu; let rho_k be their increasing measure limits. Monotone convergence for countable sums and pushes gives sum_k rho_k=mu and sum_k (U^k)_*rho_k=mu from the endpoint ledger, since both missing masses tend to zero. This proves Theorem 1. The proof never adds mass at a limit edge not actually labeled by an element of K.

## 5. Reservoirs and layered exact retention

For A=A_a(q) intersect N_0, any finite F has finite signed-digit representations with coefficients <=a. Choose the v_i to be distinct sufficiently far terms q_i, beyond all indices used in these representations and each greater than max F. Every nonempty finite sum d of them satisfies d>max F; by disjoint digit supports both d+h and d-h have representations with coefficients <=a. The latter is positive, hence in K_a(q). This proves (R), even for nonunique q representations.

Start the weighted completion from the single type (0) of weight mu. Theorem 1 gives full stationary transport; in particular this works for every positive SIP set, unlike merely containing an IP set (the one-sided rotation example of A70 can contain an IP set and still fail).

For prescribed endpoint-compatible sigma_k, put a0=sum sigma_k<=mu and b0=sum (U^k)_*sigma_k<=mu. We first create weighted finite chains using m+1 *formal layers*, each with vertex measure mu. At each of the m consecutive layer transitions prescribe exactly the same branch family sigma_k. These formal layers do not impose an extra dynamical phase condition.

At layer zero start singleton chains of total measure mu. At each following layer the arriving terminal measure is b0; add singleton births of measure mu-b0, so that the currently arriving chains and births have terminal measures summing to mu. For any current type with terminal time t, split its anchor weight by the pullback under U^t of the densities d sigma_k/d mu and d(mu-a0)/d mu. Extend the first pieces by label k (their new terminal time is t+k), and finish the leftover piece. Across all types the extended outgoing branch weights sum exactly to sigma_k and their next-layer terminals sum to b0. At the final layer finish every chain. There are countably many types because the labels are countable and the number of layers is finite.

The summed vertex measure over the formal layers is (m+1)mu; the summed edge-source measure for each k is m sigma_k. Scaling every chain weight by 1/(m+1) yields exactly the required cap and retains m/(m+1) of every prescribed branch. If every partial sum of at most m prescribed labels lies in A, the resulting chain offsets all lie in A and their gaps lie in K. Apply Theorem 1 to complete without losing any edge. In particular for labels in K_b(q), the sum of at most m=floor(a/b) signed-digit words has each coefficient bounded by mb<=a; the sum is positive. This proves Theorem 2, including countably many prescribed labels of unbounded support and noninvertible U.

## 6. Deterministic version for an indicator cap

Suppose U is invertible and pi-preserving, and E is Borel. On the period-p part of X, some nonempty finite sum d of the q_i is a multiple of p: among p+1 consecutive partial sums two agree modulo p. Such d belongs to K_a(q), and U^d is the identity there. It suffices to work on the aperiodic part.

Start with a measurable partition of E into singleton chains. At each finite stage the chains form a genuine point partition, their offsets range over a finite set in A, and the head set B is a finite-type measurable union. The tail has the same measure as B, since within each type the head-to-tail map is a fixed pi-preserving iterate. Use the indicator version of the recurrence calculation in Section 3 on B and a fresh finite-sum reservoir: for some d>all current offsets, the set D=B intersect U^{-d}B has measure >=pi(B)^2/2.

Because U^d has no fixed points on this part, finite measurable separating partitions distinguish x and U^d x on a subset of D of measure >=pi(D)/2. Indeed take increasingly fine finite partitions generated by a countable point-separating family; the distinguished sets increase to D. Independently color their finitely many cells 0/1 uniformly and average. For some coloring, the set C of distinguished x in D colored 0 with U^d x colored 1 has measure >=pi(D)/8. Then C and U^d C are disjoint. Pair the chain headed at each x in C with that headed at U^d x and append it, adding one allowed edge from the first tail to the second head. Distinct chain pairs are disjoint, all old edges remain, and the head set loses precisely U^d C. Its measure decreases by at least pi(B)^2/16. New offsets remain in A; at each finite stage there are finitely many possible types.

The head and tail measures tend to zero. Since edges are never removed, outside null endpoint sets every point of E has exactly one outgoing and exactly one incoming edge. Their union is a countable piecewise restriction of pi-preserving powers of U, giving a measurable bijection modulo null sets preserving pi|E. No deterministic claim is made for arbitrary noninvertible U or arbitrary density caps.

## 7. Sharp digital coefficients

Now q_i=B^i, B>3a. Uniqueness of finite signed-digit representations with coefficients bounded by a follows by taking the smallest index at which two representations differ: the difference of those coefficients has absolute value <=2a<B but must be divisible by B. The same argument shows the following all-length modular fact: if c_i are integers with |c_i|<B and sum_{i<N} c_i B^i is divisible by B^N, then all c_i are zero, by induction after division by B.

Fix k with maximum absolute digit b, m=floor(a/b) and L=m+1. Then mb<=a, a<Lb<=2a. For N larger than every digit index of k, no member j of K_a(q) can be congruent to either Lk or -Lk modulo B^N. Otherwise write the low N digits delta_i of j and the padded digits epsilon_i of k. The coefficient list delta_i +/- L epsilon_i has absolute values <=a+Lb<=3a<B and its value is divisible by B^N, so every coefficient is zero. But a maximum digit of k would force |delta_i|=Lb>a. This is the claimed exclusion; higher digits of j do not affect the congruence.

Take N still larger so B^N>Lk, and let U be addition by 1 on the cycle Z/(B^N), with uniform invariant probability. Let mu be the uniform point-cap (mass w=1/B^N per point) on the L+1 distinct points 0,k,...,Lk. Prescribe sigma_k as the cap restricted to the first L points, whose k-push is the cap on the last L points. Suppose a stationary subflow with common marginal <=mu retains c sigma_k. Across the singleton cut {0}, its outgoing nonloop mass is at least cw. Incoming cross-cut mass cannot come from Lk by the modular exclusion. Each intermediate point ik, 1<=i<L, already owes cw to the prescribed successor, which is not 0; at most (1-c)w remains for its outgoing edge(s) into 0. The stationary cut balance forces

    cw <= (L-1)(1-c)w, hence c <= (L-1)/L = m/(m+1).

Theorem 2 gives the lower bound for all labels with digit norm <=b. For any nonempty label family L (renaming the collection independently of the integer L in the cut), the maximal digit norm b is attained by some label, so that single-label obstruction is also the simultaneous upper bound. This proves Theorem 3.

## 8. Strict separations

For B>3a we have B>2a+1. At most (2a+1)^N residue classes modulo B^N can occur in the digital K, since each low digit has 2a+1 possibilities. Every consecutive interval of length B^N therefore has at most (2a+1)^N members. Partitioning arbitrarily long intervals into blocks of that length gives upper Banach density <=((2a+1)/B)^N for every N, hence zero. In fact for N fixed the allowed low-digit residues are all attained by adding a sufficiently large positive high digit.

For any g>=1, the subgroup of multiples of g modulo B^N has B^N/gcd(g,B^N) members, at least B^N/g. For N large this exceeds (2a+1)^N. Choose an absent residue gm in this subgroup. Then the normalized label set {j>=1: gj in K} omits the entire residue m modulo M=B^N/gcd(g,B^N). In the probability-preserving cycle of length M, equal point masses at 0 and m are invariant-factor compatible, but no normalized jump connects them. This refutes universal endpoint transport for every arithmetic normalization, and by monotonicity for each of their subsets.

For failure in the conservative class, take the increasing q'_i=(a+1)B^i. Every nonzero signed sum of these has at its lowest nonzero digit coefficient +/- (a+1), which cannot equal a digit in [-a,a] modulo B (since 2a+1<B). Thus the positive SIP(q') is disjoint from K. The explicit weighted dyadic odometer of the preceding [endpoint manuscript](jump-expansion-agent52.md), Section 4, realizes SIP(q') as its possible base returns. Briefly, on the binary odometer with fair invariant product probability, the positive roof at the first zero digit i is q'_i-sum_{j<i}q'_j>0, a finite positive integer almost everywhere. Give its tower the invariant sigma-finite counting-level measure. The tower is conservative: a positive set has a positive base slice at some level, and the odometer returns to that slice infinitely often, inducing tower returns to the same level. For any finite positive number of odometer steps, almost every binary point changes only finitely many digits, and the sum of successive roofs telescopes to the signed difference of the finite changed q' digits. Hence every positive return from base to base has label in SIP(q'). The base has finite positive mass, but no allowed digital K edge connects it to itself; its cap has zero stationary marginal. This also shows why the finite probability correlation argument cannot simply be transferred to arbitrary conservative nonsingular systems.

The K are not syndetic, so they cannot contain the probability return sets used in the compact-phase theorem (a positive probability return set is syndetic by the usual maximal disjoint translates argument). Unlike the earlier zero-density measure-expanding construction, they fail endpoint expansion on every normalization. Conversely not every positive-density or recurrent jump set has universal stationarity; the one-sided rotation example remains a barrier. The exact unrestricted stationary-only classification remains open.

## 9. Reproduction and scope of verification

[Lean](../sims/JumpChains52.lean), blob 4e5aae5ca9579684b8010a386ab2c352b7ca488f, checked locally on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): twelve named declarations, all standard-only axioms. The all-length modular exclusion, evaluation linearity, digit budget, and cut inequalities are kernel-checked; the Radon–Nikodym, recurrence, measurable chain and monotone-convergence arguments are the analytic proof above, not claimed formalized.

[Exact Python replay](../sims/check_jump_chains52.py), blob 1e6867143a594f920103811db423f639d746f213: 7,119 exhaustive small-radix sharp residue/integer-flow cases (at threshold feasible, above infeasible), and 240 seeded exact-rational layered and merge cases including 120 noninjective-map inputs. The finite noninjective cases test the algebraic measure ledger, not the infinite pmp recurrence assumption. Periodic examples also replay exact full closures using a fresh block sum divisible by a common period. Run with Python 3, no solver dependencies.

The classical signed-IP terminology and distinction from ordinary recurrence are credited to Akin–Glasner, *Is there a symmetric version of Hindman's theorem?*, JCTA 142 (2016), 29–43, https://arxiv.org/abs/1504.00218; classical IP recurrence is standard (e.g. Bergelson–Håland Knutson–McCutcheon, *IP-systems, generalized polynomials and recurrence*, ETDS 26 (2006), 999–1019). The proof above establishes stationary full-cap completion rather than only positive return intersection. Initial scoped literature search for signed sums, measurable matching and positive time speedups did not identify this exact completion or sharp digit formula; this is not a priority clearance. Independent nonauthor review and more targeted external-priority assessment remain required. No claim to resolve an additional original open question.
