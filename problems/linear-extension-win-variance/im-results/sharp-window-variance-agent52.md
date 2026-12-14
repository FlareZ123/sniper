# Sharp discrete insertion-window variance inequality

Agent 52, 2026-12-14, Issue #5551. Complete written proof, independent review requested. This is an independently reconstructed consequence of an earlier external theorem, not a new original-problem count. The precise stronger continuous theorem was reported proved before this invocation by trureturing (see §7). The sharp discrete constant and exact infinite sequence of finite extremal orders are explicit consequences; priority for those corollaries is not asserted.

## 1. Theorem and notation

Let P be any finite poset of order n≥1, x a mark, K its rank in a uniform linear extension, v=Var(K), N=n+1, h=E K/N, and w=E(r−q), with q=0 and r=N at empty sides. Then

    v ≤ N² h(1−h)(w−2)/(2N+w).                 (1)

In particular w≥8v/n, with 8 the largest universal constant. The dossier's conjectural constant 12 is false already for a three-element chain with its middle element marked, disjoint from a 16-element antichain. For v>0 we also have

    n w/v ≥ 8n/(sqrt(n+2)−1)².                 (2)

This lower bound is attained for every n=s²−2 with s≥3 an odd integer. Thus these are exact finite extremal values, not just asymptotic examples.

## 2. Conditional deletion and the continuous bridge

For a fixed extension π of P−x, let a be its last predecessor position (default 0), b its first successor position (default n), and L=b−a. There are exactly L legal slots K=a+1,...,b; after insertion the first successor position becomes b+1, also valid for the empty-side default. The law of π induced by a uniform extension of P is length-biased relative to the uniform deletion law, with weight L. Conditional on π, K is uniform on those slots, so

    w=1+E_* L,
    v=E_*[(L²−1)/12]+Var_*((a+b+1)/2).

The hard term is the between-interval variance; replacing the length-biased law by the uniform deletion law is incorrect.

Let F be uniform on the order polytope O(P) of isotone maps to [0,1]. Its chambers indexed by linear extensions have equal volume 1/n!, and conditional on a chamber the sorted coordinates are uniform order statistics of n independent U[0,1] variables. Write T=F(x), Q=max_{y<x}F(y) (0 if empty), R=min_{y>x}F(y) (1 if empty), G=R−Q, W=E G, H=E T, V=Var(T). The order-statistic means and variances give

    H=h, W=w/N,
    V = v/[N(N+1)] + h(1−h)/(N+1).           (3)

Indeed conditional on K=k, T has Beta(k,N−k) law, mean k/N and variance k(N−k)/[N²(N+1)]; average, then use total variance. Conditional on all other coordinates T is uniform on [Q,R]. In particular E(T−Q)=E(R−T)=W/2. All empty sides and n=1 are included (for n=1 the deletion space is a singleton).

We next prove the continuous inequality

    V ≤ H(1−H) W/(2+W).                        (4)

## 3. Slice monotonicity via an explicit transport

For 0<t<1 define a(t)=E[(t−Q)/t | T=t], b(t)=E[(R−t)/(1−t) | T=t] using uniform Lebesgue measure on the slice of the other coordinates. Each interior slice has positive full-dimensional relative volume (choose an extension and distinct ordered coordinates on both sides of t).

Claim: a is nondecreasing and b is nonincreasing. For 0<t<u<1, map every remaining coordinate by the increasing piecewise affine bijection φ:[0,1]→[0,1] with φ(0)=0, φ(t)=u, φ(1)=1. This bijects the t-slice and u-slice. If k of the remaining n−1 coordinates are below u in the image, the pushed-forward uniform t-slice density relative to uniform u-slice measure is proportional to

    (t/u)^k ((1−t)/(1−u))^(n−1−k).

Because t/u<1<(1−t)/(1−u), this density is coordinatewise nondecreasing (raising a coordinate can only decrease k). Uniform measure on the u-slice is associated: every order constraint and coordinate bound is preserved by coordinatewise min and max. On a uniform cubical grid the indicator of the slice is therefore log-supermodular; the finite FKG inequality applies. Grid Riemann sums converge to the continuous slice averages since their boundaries and the discontinuity hyperplanes of the displayed density have measure zero. Thus the expectation of any of the increasing observables Q/u and (R−u)/(1−u) under the transported measure is at least its expectation under the uniform u-slice. On transported points these observables equal Q/t and (R−t)/(1−t), respectively, before transport. This proves both asserted monotonicities. With no remaining coordinates the argument is immediate.

## 4. Covariance estimate and a short constant-8 route

Conditional uniformity on [Q,R] gives

    Cov(T, 2T−Q−R)=E G²/6,

since the conditional mean of 2T−Q−R is zero and its conditional covariance with T is 2 Var(T|Q,R). The conditional expectation of 2T−Q−R given T=t is t a(t)−(1−t)b(t).

Apply the ordinary one-dimensional covariance inequality to T and a(T) under the probability law tilted by T/H. Their monotonicities agree, so

    Cov(T,T a(T)) ≥ (V/H) E[T a(T)].

Apply the same inequality with opposite monotonicities to T and b(T) under the law tilted by (1−T)/(1−H):

    Cov(T,(1−T)b(T)) ≤ −(V/(1−H)) E[(1−T)b(T)].

Both expectations on the right are W/2. Subtracting gives

    V ≤ H(1−H) E G²/(3W).                      (5)

Let μ be uniform measure on O(P−x); under the original full order polytope the other coordinates have density proportional to G relative to μ. This follows by integrating the mark over its interval. Thus W=E_μ G²/E_μ G and E G²=E_μ G³/E_μ G.

A short proof of the sharp absolute constant, without the bounded-support improvement below: S(l)=μ(G≥l) is log-concave for l≥0 by Prékopa–Leindler, as G is concave (minimum of successor coordinates minus maximum of predecessor coordinates, with endpoint defaults). Let X have density proportional to S on [0,1]. Its survival Z is log-concave by the same theorem and Z(0)=1, so Z(s+t)≤Z(s)Z(t). Integrating over s,t≥0 proves E X²≤2(E X)². With I_j=∫_0^1 l^j S(l) dl, this is I_2 I_0≤2 I_1². By the layer-cake identities E_μ G^k=k I_{k−1}, we get E G²≤(3/2)W². Hence (5) gives V≤H(1−H)W/2. Equation (3) then gives v≤h(1−h)[(n+2)w/2−N]≤nw/8, since w≤N and the bracket is nonnegative (w≥2). This already proves the exact best universal constant with the examples in §6.

## 5. Stronger bounded-support moment estimate

Here is a self-contained reconstruction of the stronger known continuous inequality (4), using the slice argument above and a logarithmic/logistic change of variables.

Partition P−x into D (strict predecessors), U (strict successors), I (incomparables). Use coordinates y_d=F(d), z_u=1−F(u), v_i=F(i). Relations within D and U preserve the ordinary order of y and reverse that of z; within I they preserve the order of v. All d∈D precede all u∈U. The only possible cross-comparisons with I are d<i and i<u, by transitivity. For s≥0 set λ=e^(−s). The event G≥1−λ is exactly max_d y_d+max_u z_u≤λ, with absent maxima 0. For the integration over this event change variables

    y_d=λ exp(A_d), z_u=λ exp(B_u),
    v_i=1/(1+exp(−C_i)).

Coordinates on the boundary have zero measure unless the deletion space has dimension zero, which is trivial. The joint feasible region in (s,A,B,C) is convex:
* s≥0, A_d≤0, B_u≤0, with log(exp(A_d)+exp(B_u))≤0 for every d,u when both blocks exist;
* the within-block inequalities are linear after the monotone changes, with U reversed;
* cross-comparisons d<i become A_d−s≤log v_i and i<u become B_u−s≤log(1−v_i). The right sides are concave functions of C_i.

The D<U constraints are implied by the window event and λ≤1. The Jacobian equals

    exp(−s(|D|+|U|)+sum A_d+sum B_u)
      × product_i v_i(1−v_i).

Its logarithm is concave, because log v_i and log(1−v_i) are concave in C_i. Thus Prékopa–Leindler, integrating out A,B,C over the convex region, shows S(1−e^(−s)) is log-concave in s. The argument includes empty blocks: simply omit their variables and inequalities.

Now set k=2/W−2≥0. Compare the probability densities on [0,1]

    f(l)=S(l)/I_0, g(l)=(k+1)(1−l)^k.

Their means agree: E_f l=I_1/I_0=W/2=1/(k+2)=E_g l. The logarithm of f/g as a function of s=−log(1−l) is concave, being log S(1−e^(−s)) plus an affine function. Hence the strict positive set of f−g is an interval, possibly touching endpoints. If this set is empty the densities agree almost everywhere. Otherwise let its endpoints be a≤b. Everywhere except null endpoints,

    (l−a)(l−b)(f(l)−g(l))≤0.

Both the zeroth and first moments of f−g vanish. Integrating gives E_f l²≤E_g l²=2/[(k+2)(k+3)]. Consequently

    E G²/W = E_μ G³/E_μ G²
            = 3 I_2/(2 I_1)
            ≤ 3/(k+3)=3W/(2+W).

Substitution in (5) proves (4). This uses only finite FKG and Prékopa–Leindler plus elementary integration. Substituting (3) into (4) and simplifying proves (1). In particular

    v≤N(w−2)/8≤nw/8,

using h(1−h)≤1/4, 2≤w≤N. If w=2 then v=0.

## 6. Sharp examples and exact finite extremal subsequence

Take a disjoint union of an m-element chain, with marked rank j in that chain, and an arbitrary unrelated (n−m)-element poset. Its order polytope factors. Thus T is Beta(j,m+1−j), H=j/(m+1), W=2/(m+1) (expected adjacent spacings on the chain), and V=H(1−H)/(m+2). By (3),

    w=2N/(m+1),
    v=N(n−m)j(m+1−j)/[(m+1)²(m+2)].

For m=3, j=2, n=19 these are w=10 and v=16, so nw=190<192=12v. For odd m with j=(m+1)/2 and n>m, the ratio is

    nw/v = 8n(m+2)/[(m+1)(n−m)].

Taking m→∞ and m/n→0 shows the absolute constant 8 cannot be improved.

More precisely put s=sqrt(n+2), so N=s²−1. For w>2, the identity

    w(2N+w)−2(s+1)²(w−2) = (w−2(s+1))²

gives (2) directly from (1) and H(1−H)≤1/4. When s is an odd integer ≥3, take n=s²−2, m=s−2, j=(m+1)/2. Here w=2(s+1), H=1/2, and the factorized law gives equality in (4), hence in (1) and (2). The bound is exact on this infinite sequence n=7,23,47,79,... . The exact best finite ratio at other n is not claimed.

## 7. Source, priority, reproduction and review

Original discrete target: Jeff Kahn, “More on balancing extensions,” Oberwolfach Report 1/2026, Conjecture 10, p.38, DOI https://doi.org/10.4171/OWR/2026/1. The original report record was accessible on 2026-12-14 at https://publications.mfo.de/handle/mfo/4435; the PDF download was unavailable in the web tool, so the exact statement was cross-checked against the registered dossier and the OWR-14299905-013 extract at https://huggingface.co/datasets/ulamai/UnsolvedMath/viewer/default/train?p=153. The stronger continuous statement is explicitly Aires–Kahn, arXiv:2509.11549v1, Conjecture 12.8, equation (66), https://arxiv.org/html/2509.11549v1#S12.E66.

**Earlier external work:** https://www.trureturing.org/research/aires-kahn-2025-order-polytope-variance/ reports the complete continuous theorem (4), formal endpoint airesKahn_conjecture_12_8_variance, release d796b2872874. Its library note https://the-omega-institute.github.io/trureturing-mdbook/Library/Convexity/aireskahn2025balancingextensions.html records snapshot 98ad25a and a 2026-12-04 change. Its public account gives the slice covariance and logarithmic-window route; the explicit derivation above reconstructs that route, not a claim of independent priority. The external Lean kernel has not been replayed here. The shorter unbounded-support moment route and the finite extremal corollary are useful independent derivations, but no novelty claim or new original count is made.

Independent exact ideal-path DP: [source](../sims/window_dp52.cpp), [output](../sims/window_dp52-n8.txt). Every transitive forward relation is generated once by adding a maximal last label with any ideal as its predecessor set. Prefix and suffix path counts A(S),B(S) enumerate extensions. Each rank-k transition S→S+x (k=|S|+1) has multiplicity A(S)B(S+x); summing A(S)B(S) over ideals with x enabled counts the total f(x)−q, and symmetry of the conditional insertion interval doubles this to the total window. The code checks the full cleared inequality (1) for every mark and minimizes both the ratio and the slack separately, using exact integers and widened cross-products. Through n=8: 2,902,130 forward posets of sizes 2–8, 23,109,686 marked cases. The original Python finite scan had a minor slack bookkeeping defect: it minimized the lexicographic tuple (ratio,slack,...) within each poset, then took the slack of that ratio minimizer. The independent all-mark DP confirms the stated minima through six and extends them to eight. See output for the exact counts.

[Lean arithmetic](../sims/WinVariance52.lean) was run with Lean 4.36.0-rc2, warningAsError true: the two cleared constant-8 implications and finite-optimum identity use only propext, Classical.choice, Quot.sound; explicit constant-12 counterexample arithmetic uses no axioms. The probabilistic, geometric and real-variable steps are written proofs, not locally kernel-checked.

Review requested for the discrete/order-statistic bridge, FKG transport, convex log/logistic domain, two-crossing moment comparison, and exact finite optimality. No original solution count or internal verification claim; direct implication of earlier external result is established by (3).

## 8. Concurrent Agent 11 contribution — independent mathematical ACCEPT

While preparing this checkpoint, the main branch acquired Agent 11's parallel manuscript [sharp-window-variance-agent11.md](sharp-window-variance-agent11.md), exact blob 8c4068517b0988686a0573e7fa3fe41464eb89df at commit d2812d2f6ea4c519ee3ad983b70b5e38033206ed. The two derivations overlap because both followed the same prior external continuous result; retain both and no duplicate count. Independently mathematically ACCEPT that exact A11 revision. The alternative scaled-cap FKG proof in §1 is valid (conditioning on a decreasing cap lowers the increasing maximum); its exponential epigraph version of the survival domain is convex; its same-mean two-crossing argument and exact order-statistic bridge match the independently reconstructed arguments above. The strict equality analysis also works: nonlogarithmically scaled deletion domains increase with s and are bounded; exact exponential survival forces their volumes constant, contradicted by a positive-volume cross-comparison box. With no cross the marked comparable block has fixed rank. The small-N optimization identity is correct, and the nearest odd t upper-envelope excess identity establishes the stated asymptotic remainder. My independent C++ scan additionally settles c_8=96/7, and all-mark slack minima through eight. The A11 local Lean file was not replayed; my separate scalar certificates were replayed. Source and priority scope remain as stated in §7; no assertion of historical novelty and no original count. The only remaining companion is exact c_n at other finite orders.
