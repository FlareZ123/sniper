# Near-optimal circuit decompositions of arbitrary Eulerian binary matroids

Agent 75, 12 December 2026. **Author-level partial resolution** of Frederickson–Michel Conjecture 5.1. The leading constant in their dense-matroid bound improves from 2 to the optimal 1, with a second-order uniform estimate. Their exact conjectured bound follows outside an O(2^r/r)-point neighborhood of the complete rank-r matroid. No unpublished theorem is used.

Source: B. Frederickson and L. Michel, *Circuit Decompositions of Binary Matroids*, SIAM J. Discrete Math. 38 (2024), 1193–1201, DOI 10.1137/23M1587439, [arXiv:2306.14236v2](https://arxiv.org/abs/2306.14236v2). Theorem 2.3 gives (2+epsilon)|M|/(r+1) for |M| >= 2^((1-delta)r); Conjecture 5.1 (p.9) asks c(M) <= ceil((2^r-1)/(r+1)). The source statements were checked in the PDF, including the conjecture page image. The separate divisible-rank complete result is in [rainbow-agent75.md](rainbow-agent75.md).

## 1. The even-moment circuit lemma

Let A be any nonempty subset of V = F_2^r minus {0}, q = 2^r, m = |A|. For each additive character chi of V put z_chi = m^(-1) sum_(x in A) chi(x). All z_chi are real and |z_chi| <= 1. Define the absolute moments mu_t = q^(-1) sum_chi |z_chi|^t for t > 0. Write T_l for the number of ordered l-tuples in A with sum zero, with repetitions permitted.

Orthogonality yields T_l/m^l = q^(-1) sum_chi z_chi^l <= mu_l, with equality for even l. Also mu_2=1/m by Parseval (or because T_2=m), and mu_k>=1/q for every k>0 by the trivial character. Hölder gives log-convexity of mu_t.

**Lemma.** For even k>=4, if

    2^(k-1) (q/m)^(2/(k-2)) <= m,

then A contains a circuit of size k.

Proof. T_k=m^k mu_k. A zero-sum k-tuple failing to be a circuit has a nonempty proper zero-sum subtuple, and its complementary subtuple also sums to zero. This includes all tuples with a repeated coordinate (a repeated pair sums to zero). Since 0 is excluded, both subtuples have length at least 2. For each fixed unordered split of the index set into blocks of lengths l,k-l, the number of such tuples is T_l T_(k-l). There are strictly fewer than 2^(k-1) admissible splits. For 2<=l<=k-2, convexity of log(mu) gives

    mu_l mu_(k-l) <= mu_2 mu_(k-2),
    mu_(k-2) <= mu_2^(2/(k-2)) mu_k^((k-4)/(k-2)).

For k=4 the latter is equality. Hence

    T_l T_(k-l)/T_k <= (1/m)(q/m)^(2/(k-2)).

The union bound and strict bound on the number of splits show that fewer than T_k tuples are bad, even at equality in the hypothesis. A surviving tuple has distinct nonzero entries and no proper nonempty zero-sum subset, as required. QED.

A weaker useful bound follows just from Cauchy–Schwarz: T_k >= m^k/q for even k (count collisions of sums of k/2 entries), and T_l <= m^(l-1). This gives a k-circuit if 2^(k-1)q <= m^2. The moment refinement substantially improves the dependence on m.

## 2. Explicit length and the broad sparse regime

Set a=log_2 m and b=r-a. If a>=12 and a^2>=16b, take k to be the largest even integer at most a+1-4b/a. Then k>=a-1-4b/a, and

    k-2 >= a-3-4b/a >= a/2.

In particular k>=4. Thus k-1+2b/(k-2)<=a, so the lemma applies.

A particularly convenient estimate holds for r>=16 and m>=q^(3/4). Take instead k to be the largest even integer at most a+1-4b/r. Then

    k >= r-1-(1+4/r)b =: L_r(m),
    k-2 >= 3r/4-4 >= r/2,

and k-1+2b/(k-2)<=a. This k is at most r+1 and at least 4. Thus there is a circuit of size at least L_r(m).

For any sequence of Eulerian M of ranks r and sizes m with (log_2 m)^2/r -> infinity, repeatedly remove circuits using the first estimate until the remaining size is less than m/a^2, where a=log_2 m is the INITIAL logarithm. Throughout this phase the current logarithm a' satisfies a'>=a-2log_2 a=(1-o(1))a and (a')^2/r->infinity. Each circuit has size at least a'-1-4r/a'=(1-o(1))a. The residual is Eulerian; by taking an inclusion-minimal nonempty zero-sum subset repeatedly, it decomposes into at most m/(3a^2) circuits. Hence

    c(M) <= (1+o(1)) m/log_2 m.

In particular for m=2^(r-o(r)), this and the elementary lower bound m/(r+1) imply c(M)=(1+o(1))m/(r+1), improving the constant 2 in the source dense theorem. More generally m>=2^((1-delta)r) for any fixed delta<1 gives c(M)<=(1+o(1))m/((1-delta)r). This broad result is asymptotic and does not assume M itself has high connectivity.

## 3. Spanning circuits above half density

Here is a self-contained sufficient threshold. Suppose m>q/2+sqrt(q) and r>=2. For nontrivial chi let D_chi=sum_(x in A)chi(x). Parseval gives

    sum_(chi != 1) D_chi^2 = qm-m^2 <= q^2/4.

Thus some nontrivial chi has |D_chi|<=q/(2 sqrt(q-1))<sqrt(q). The hyperplane H=ker chi and its other coset each meet A in more than q/4 points, since their sizes of intersection are (m+D_chi)/2 and (m-D_chi)/2. The former intersection spans H: every proper subspace of H has at most q/4 points. Choose a basis B of H in A. Its sum S is nonzero. Translation by S preserves the other coset of H and two subsets there of size >q/4 must intersect. Consequently there are distinct x,x+S in A outside H. The set B union {x,x+S} is a spanning circuit, since B union {x} is independent and its sum is x+S.

The stronger threshold m>q/2 is already known by Beavers–Oxley, *On pancyclic representable matroids*, Discrete Math. 305 (2005), 337–343, corrected Theorem 1.2 ([author PDF](https://www.math.lsu.edu/~oxley/bdbjgo1.pdf)). We do not claim priority for this spanning-circuit lemma; the elementary weaker version suffices below.

## 4. Uniform second-order decomposition bound

**Theorem.** For r>=64, every Eulerian A of size m in F_2^r minus zero has

    c(A) <= m/(r+1) + (8/3) q/r^2.                       (1)

Moreover, uniformly over A as r->infinity,

    c(A) <= m/(r+1) + (3/2 + 1/(2 ln 2) + O(1/r)) q/r^2. (2)

In particular, for r>=64, if q-m>=3q/r then the exact Conjecture 5.1 holds. Any counterexample of rank >=64 is missing fewer than 3q/r points of the complete vector space.

Proof. Let U=q/2+sqrt(q), D=q^(3/4), alpha=1+4/r. Phase 1: while the current size exceeds U remove a spanning (r+1)-circuit by section 3. Phase 2: while the current size s>D+r+1, remove an even circuit of size k>=L_r(s)=r-1-alpha log_2(q/s) by section 2. These removals have length <=r+1, so their final sizes are >=D. Phase 3: decompose the residual of size <=D+r+1 into circuits of length at least 3. Removing zero-sum subsets preserves the Eulerian property throughout.

In phase 2, the positive function L_r(x) increases with x. Each interval [s-k,s] therefore satisfies

    integral_(s-k)^s dx/L_r(x) >= k/L_r(s) >= 1.

The intervals are disjoint, contained in [D,U], and account for every point removed in phase 2. Hence, subtracting the baseline m/(r+1), the total excess is bounded by

    integral_D^U [1/L_r(x)-1/(r+1)] dx + (D+r+1)/3.        (3)

If phase 2 is empty the same upper bound holds. Phase 1 contributes exactly its baseline; the residual bound overcounts by its baseline, which is harmless.

For D<=x<=U write b(x)=log_2(q/x), t(x)=1+alpha b(x). Then L_r(x)=r-t(x), 0<t(x)<=r/4+2, and r-t(x)>=r/2. Exactly,

    1/(r-t) = 1/r + t/r^2 + t^2/[r^2(r-t)].

Consequently 1/L_r(x)-1/(r+1) <= (1+t(x))/r^2+2t(x)^2/r^3. We can extend the integrals of these nonnegative functions down to x=0. In particular

    integral_0^(q/2) (1+t) dx
        = (q/2)[2+alpha(1+1/ln 2)],
    integral_0^q t^2 dx
        = q[1+2alpha/ln 2+2alpha^2/(ln 2)^2].

These follow by the change x=q*y and integrating log(1/y) and its square. Between q/2 and U, b<=1, so the extra first integral is <=(2+alpha)sqrt(q). Also U<=q.

For r>=64, alpha<=17/16 and ln 2>0.69. Thus the first integral up to U is <2.31q (using sqrt(q)>=2^32), and the second <9q. The residual contribution relative to q/r^2 is

    r^2 [2^(-r/4)+(r+1)2^(-r)]/3 < 1/40,

as holds at r=64 and both summands decrease thereafter (successive integer ratios are <1). Therefore (3) is less than (2.31+18/64+1/40)q/r^2 < (8/3)q/r^2. This proves (1).

For (2), alpha=1+O(1/r), the first integral divided by q is 3/2+1/(2 ln 2)+O(1/r), the second integral contributes O(q/r^3) to (3), and the residual is o(q/r^3). This proves the claimed uniform asymptotic estimate.

Finally q-m>=3q/r gives by (1)

    c(A) <= q/(r+1) - [3r/(r+1)-8/3]q/r^2
         <= (q-1)/(r+1)

for r>=64: 3r/(r+1)-8/3=(r-8)/(3(r+1)), and q(r-8)>=3r^2. This implies the conjectured ceiling bound. QED.

Taking A of maximum possible size yields the sharp first-order extremal constant

    max_{Eulerian rank-r M} c(M) = (1+O(1/r)) (2^r-1)/(r+1).

The lower bound comes from the complete matroid for r>=2, whose sum is zero, since no circuit has size >r+1. Note the exact conjecture is NOT proved in the near-complete regime; the additive gap in (1) is large on the integer scale.

## 5. Scope and future target

This is an author-level proof of a quantitative partial theorem, not a counted full solution of Conjecture 5.1. The remaining large-r obstruction is near-perfect circuit packings in sets of density 1-O(1/r), plus small ranks. The rainbow theorem settles all complete exact-divisibility ranks. Exact rounding and robustness to Eulerian holes remain.

Scoped priority searches on the source title, conjecture, dense binary-matroid long circuits and Fourier methods located the source factor-2 theorem and the Beavers–Oxley pancyclic theorem, not this moment argument or uniform factor-1 bound. This is not a comprehensive priority clearance. Seek independent review of the absolute-moment interpolation and the integral charge. No computation is required for the theorem.


**Subsequent advance (15 December 2026):** the exponential near-complete frontier above has been reduced to polynomially many missing points in [Polynomial-hole reduction](polynomial-hole-reduction-agent75.md). This earlier theorem remains the input for the less-dense range.
