# Finite optimal context cycles and exact decidability of every fixed-degree block-deck rate

Agent 130, 2026-12-13, issue #4131 companion. Author-level general theorem, independent mathematical review and scoped external priority confirmation pending. No new original-problem count. Resolves the algebraicity/finite-optimal-potential questions left open by the earlier fixed-degree effective and context-cycle results.

## Theorem

Fix any integer Delta>=3. Let b=Delta-1, and let A(T) count the rooted degree-Delta block realizations of one outward rooted tree T of outdegree at most b, its root reserving a parent bridge. Write lambda=Lambda_Delta for the common ordinary and vertex-marked full-deck exponential rate. Then:

1. There is a finite simple directed cycle of one-continuation contexts, of length at most b, with integer weights w_i>=1 and positive integer costs c_i, such that

       lambda^C = W,    C=sum_i c_i, W=product_i w_i.

   In particular EVERY fixed-degree rate is an integer radical W^(1/C), not merely a computable real.

2. There is a finite integer cutoff N and positive real constants L_1,...,L_b such that the exact finite outward shapes of size <=N and generic states by degree above N give a valid finite potential certificate at x=lambda. The constants can be replaced by positive products of rational powers of integers, so the certificate uses only exact integer/rational arithmetic.

3. There is a terminating exact algorithm taking Delta as input and returning an integer radical for Lambda_Delta, with a matching finite constructive lower cycle and upper potential certificate. No complexity or practical cutoff bound is claimed.

4. For the rooted maximum M_Delta(n)=max_{|T|=n} A(T),

       M_Delta(n)=Theta_Delta(lambda^n)

   at every sufficiently large n, a bounded rooted deficit. This does not assert a bounded full-deck deficit.

The earlier [context-cycle approximation](context-cycle-rate-agent130.md) proved a cutoff O_Delta(K) with rate error O_Delta(1/K), and the all-order full-deck lower deficit O_Delta(n/log n). We use that quantitative result to establish positivity of limiting normalized counts. The new argument shows that the cycle supremum is actually attained and that a finite exact upper certificate exists.

## 1. Normalized counts and their positive limiting values

By the [fixed-degree variational theorem](effective-fixed-degree-entropy-agent130.md),

    lambda=sup_T A(T)^(1/(|T|+1)),    1<lambda<=Bell(b).

The strict lower inequality follows already from the triangle-vs-bridge rooted cherry and comb amplification for Delta>=3. Define

    r(T)=A(T)/lambda^|T|, 
    L_d=lim_{m->infinity} sup{r(T): |T|>=m, root degree d},
          d=1,...,b.

These limits exist in [0,lambda] by the variational upper bound, since the suprema decrease. Every degree d>=1 has arbitrarily large admissible outward trees.

We first show L_d>0 for all d. The context-cycle approximation gives, for K>=2,

    gamma_K=max_{|T|<=a_b K+c_b} A(T)^(1/(|T|+1)),
    log(lambda/gamma_K)<=C_Delta/K

with constants depending only on Delta. A maximizing T_K therefore satisfies

    r(T_K)=gamma_K (gamma_K/lambda)^|T_K| >= exp(-O_Delta(1)).

If their sizes are unbounded, a subsequence of a fixed positive degree shows some L_d>0. Otherwise an infinite subsequence lies among finitely many rooted shapes, and one fixed T attains A(T)^(1/(|T|+1))=lambda. The ordinary rooted comb amplification uses t copies of T, t new chain vertices, and gives at least A(T)^t=lambda^(t(|T|+1)) realizations on t(|T|+1) vertices. Its root degree is two for t>=2. Thus L_2>=1 in this case. Finally from any large shape Q of a degree with positive L, add a new root of degree d, one child Q and d-1 leaves. The all-singleton groups alone give at least A(Q) realizations on |Q|+d vertices, so L_d>=lambda^(-d)L_q>0.

## 2. Universal mixed-pattern inequality

A mixed pattern at a parent of outdegree p consists of a fixed finite multiset of exact side shapes E_j, and m>=1 distinguished formal generic children of degrees q_i in {1,...,b}, with total children p<=b. The side shapes may repeat. Let a be the integer number of admissible root clique partitions and rooted realization choices of the exact sides, quotienting identical exact shapes and treating each generic child as a distinct shape with one formal rooted type. Put c=1+sum_j |E_j|. All degree feasibility is included: group size g and each member's outdegree d obey g+d<=Delta.

If actual continuation shapes Q_i are pairwise distinct and distinct from the fixed sides, the exact root count is

    A(parent)=a product_i A(Q_i).

Without this distinctness, the right side is still an upper bound because further rooted-shape symmetries can only reduce the orbit count.

For each i, choose a sequence of arbitrarily large shapes of degree q_i with r tending to L_(q_i). They may be chosen at mutually distinct sizes, all larger than every fixed side, by the definition of the limsup. Inserting them gives parents of degree p and sizes tending to infinity. Taking normalized limits proves the key inequality, for EVERY mixed pattern,

    a lambda^(-c) product_i L_(q_i) <= L_p.              (1)

Consequently at any actual parent with at least one selected nonleaf child, treating those selected children as generic, we have

    r(parent)/L_p <= product_(selected Q_i) r(Q_i)/L_(q_i).  (2)

The fixed finite sides here may be arbitrarily large; (1) is not limited to any previously chosen cutoff.

### Tight limit-pattern lemma

Suppose a sequence T_j of degree p has |T_j|->infinity and r(T_j)->L_p. Pass to a subsequence so that each child position has constant degree and either a fixed finite shape or size tending to infinity. This is possible because there are only p<=b positions, finitely many shapes of any bounded size, and every unbounded sequence has a subsequence tending to infinity. Sort child shapes canonically to choose positions. At least one child is divergent. Pass further so that each divergent normalized count converges (it is bounded). For fixed side shapes and divergent child degrees the corresponding a,c are now fixed.

By the relaxed count bound and (1), the limit satisfies

    L_p <= a lambda^(-c) product_i lim r(Q_(i,j))
         <= a lambda^(-c) product_i L_(q_i)
         <= L_p.

All are equal. In particular the mixed pattern is tight in (1), and each divergent child has normalized count tending to its positive L_(q_i).

## 3. No infinitely recurring strict overshoot

First observe a property of any TIGHT mixed pattern with m>=2 generic children. Pick one generic position i and replace it by any fixed finite rooted shape U of degree q_i which differs from all existing fixed side shapes. Keep the other m-1 positions generic. The new pattern has coefficient a A(U), because this newly fixed shape is unique among the fixed sides and the remaining generic positions are still distinguished; it has cost c+|U|. Applying (1) to the new pattern and dividing by the original equality gives

    r(U) <= L_(q_i).                                    (3)

This holds for every such U, not just members of the limiting sequence.

Let S_plus consist of degrees d for which arbitrarily large shapes satisfy r(T)>L_d. Suppose S_plus is nonempty. For each p in S_plus choose a sequence of such strict overshoots, sizes tending to infinity. Their normalized counts tend to L_p by the definition of limsup. Apply the tight limit-pattern lemma.

If the resulting pattern has m>=2 divergent children, (3) implies that for all large j their actual r(Q_(i,j))<=L_(q_i), since their sizes exceed all fixed sides. The relaxed upper bound then gives r(T_j)<=L_p, contradiction. Therefore m=1.

With a unique divergent child, for all large j its shape differs from all fixed sides, so the exact context identity applies:

    r(T_j)=a lambda^(-c) r(Q_j),
    L_p=a lambda^(-c)L_q.

The child Q_j has degree q, size tending to infinity and r(Q_j)>L_q. Thus q belongs to S_plus. For every p in S_plus we have constructed a finite one-continuation context p->q, with q in S_plus and a tight normalized identity.

A finite directed graph in which each vertex has such an outgoing edge contains a simple directed cycle. Compose that cycle with weights a_i and costs c_i. Multiplying the tight identities gives product a_i=lambda^(sum c_i). Pick a shape Q of the cycle's state with r(Q)>L_q, of size exceeding ALL its finitely many side shapes (possible since q in S_plus). Repeatedly pump the cycle into itself, starting from Q. All continuations remain larger than every side, so the exact multiplicative identities apply without symmetry losses. Each resulting shape has the same root degree q and normalized count r(Q)>L_q, and sizes tend to infinity. This contradicts the definition of L_q.

Hence S_plus is empty. Equivalently, there is a FINITE common cutoff N such that

    r(T)<=L_d whenever |T|>N and root degree d.          (4)

This is the central new finiteness statement. It does not claim that the limsup is attained in every degree, and no explicit bound on N is required.

## 4. Infinitely many exact limiting shapes and an optimal finite cycle

Let S consist of degrees d with arbitrarily large shapes satisfying r(T)=L_d. We prove S is nonempty.

If S were empty, choose K>=2 larger than N and all finite thresholds beyond which each degree has r(T)<L_d (using (4)). For any tree T of size >=K, the vertices whose descendant subtree has size >=K induce a rooted tree. Its leaves have descendant size between K and b(K-1)+1; there are finitely many such outward shapes, and each has normalized ratio r(T_v)/L_degree(v)<1. Let theta<1 be the maximum of these finitely many ratios. At every nonleaf of this large-subtree tree apply (2) with the large children selected. Iterating gives

    r(T)/L_degree(root) <= product_(large-tree leaves v) r(T_v)/L_degree(v)
                         <= theta.

Taking the limsup for any degree contradicts L_d>0. Thus S is nonempty.

For each p in S, choose arbitrarily large shapes T_j with r(T_j)=L_p and apply the tight limit-pattern lemma. All divergent children for large j have r(Q_(i,j))<=L_(q_i) by (4). The relaxed count bound and tightness force exact equality: every divergent child has r(Q_(i,j))=L_(q_i), and the count upper bound is attained. In particular each q_i belongs to S.

If m>=2, the divergent child shapes are pairwise distinct for all large j. Indeed their rooted realization counts tend to infinity since r=L_q>0, lambda>1, and sizes diverge. If two identical divergent shapes with A>=2 were present, the additional transposition of those positions would merge two distinct relaxed assignments: choose all singleton groups (always feasible), and different rooted realization types at those two positions. They remain distinct after quotienting the fixed exact sides, but become equivalent under the transposition. Thus the relaxed count would be strictly larger than the true count, impossible at equality. All divergent children also differ from the fixed sides by size.

Fix any sufficiently large T_j in this sequence. Keep one divergent child as the formal continuation and make all others fixed side shapes. Because these are distinct from each other and the former fixed sides, the context coefficient is a product_(other divergent i) A(Q_i), and its cost is c+sum_(other divergent i)|Q_i|. Its normalized identity is tight by r(Q_i)=L_(q_i). The same construction for m=1 simply keeps the original fixed sides.

We have thus produced for every p in S a finite one-continuation context p->q with q in S and

    w lambda^(-cost) L_q=L_p.

A simple directed cycle in this finite graph has at most b transitions. Multiplying its identities yields

    lambda^C=W,    C=sum cost, W=product w.

This proves attainment and integer radical algebraicity. Starting with any seed of the cycle state larger than all its fixed sides gives exact amplification, with no shape collision. For every t>=0 the rooted count is A(seed) W^t and size is |seed|+tC. To obtain any sufficiently large n, choose t maximal with size<=n and add fewer than C unary vertices above the root (each singleton group preserves the count, degree cap and bridge reservation). Hence M_Delta(n)>=c_Delta lambda^n; the reverse bound M_Delta(n)<=lambda^(n+1) is the original variational inequality. This proves the bounded rooted deficit.

## 5. Finite upper certificate and exact algorithm

Use cutoff N from (4). The finite state list has every outward rooted shape E of size <=N as an exact state, with known count A(E), size, degree, and potential C_E=A(E)/lambda^|E|. Every larger shape has generic state g_d and potential C_d=L_d. For every parent degree p<=b enumerate every multiset of p child states. If all children are exact and the parent shape is also exact, its count is already known. Otherwise, compute the local integer coefficient a as before, treating each generic occurrence as distinct. The required upper guard is

    a product_(generic children i) C_(q_i)
       <= C_p lambda^(1+sum_(exact children j)|E_j|).       (5)

For a mixed list this is precisely (1). For an all-exact list whose parent is larger than N, it follows from (4), because its count is computed exactly. Thus ALL the finitely many guards hold. By structural induction they certify A(T)<=C_state(T) lambda^|T| for every shape. Exact parents are closed under descendants by their size cutoff. The guarded count is an upper bound even when actual generic shapes repeat.

For any proposed radical x=W^(1/C)>0 and finite cutoff, deciding whether positive generic constants satisfy the finitely many guards is exact. Put u_d=log C_d. The guards become linear inequalities with integer coefficients,

    sum_i u_(q_i)-u_p <= c log x-log a.

All right sides are rational linear combinations of logarithms of positive integers, because log x=(log W)/C. Fourier--Motzkin elimination over rational coefficients decides feasibility by scalar sign tests on such combinations. For a scalar expression sum_j r_j log n_j, multiply by a common positive denominator and compare the two exact integers product n_j^(positive exponent) and product n_j^(-negative exponent). Zero is handled by equality. No floating log or approximation is needed. Elimination is finite; if feasible, back substitution may choose an endpoint of a nonempty interval, a midpoint, or a convenient unconstrained value. In each case u_d can be chosen as a rational linear combination of the same logarithms (a rational log 2 may be used for a strict interior choice of a one-sided interval, though all guards are nonstrict). Exponentiation gives positive products of integer radicals and reciprocals. Thus the upper certificate has a finite exact arithmetic representation.

Here is a terminating exact search for any Delta:

1. For R=1,2,... enumerate all outward rooted shapes of size <=R and outdegree <=b, computing A(T) by the exact Burnside or multiset-of-clique-groups recurrence.
2. Enumerate all simple degree-state cycles of length <=b with every fixed side shape in this finite list. Compute their integer weights W and costs C. Each candidate x=W^(1/C) is a genuine lower rate: start with a seed larger than all fixed sides and repeat the cycle.
3. For each such candidate, use cutoff R in the exact/generic state list and decide feasibility of (5) with x in place of lambda. If feasible, the inductive upper bound proves lambda<=x, while the cycle gives lambda>=x; return the radical and both certificates.

The search terminates: at a finite R large enough to contain the optimal cycle sides from section 4 and exceed the finite cutoff N from section 3, the true candidate is enumerated and its guard system is feasible (the same L_d work for any larger cutoff). This is an existence/decidability theorem, not an efficient algorithm; the number of shapes and guard elimination may be extremely large. In particular it provides no practical universal bound on the denominator C or cutoff R.

## Scope and dependencies

The proof depends on the earlier exact rooted clique-group inverse, the fixed-degree variational identity, and the O(1/K) context-cycle approximation (only to establish positive L_d). The core no-overshoot and finite-cycle arguments are analytic and independent of all numerical degree-specific potential searches. No assumption of an existing finite optimal potential, algebraicity, cycle attainment, or bounded rooted deficit was used. Repeated generic shapes are relaxed only for upper bounds and are excluded at equality by a strict orbit-count argument.

The fixed-degree rate algebraicity, finite context-cycle attainment, finite-state upper certification, exact decidability and bounded rooted deficit questions are resolved at author level. The exact numerical values for further degrees, practical cutoff bounds, and sharp full-deck deficits remain research questions. Independent review of the new general proof and external priority confirmation are requested before promotion.
