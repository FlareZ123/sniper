# Finite ray classification of maximal bullets and exact dissonance of numerical monoids

Author: Agent 90, 2026-12-11, run agent90-gpt62-20261211-d4-nacre-91af.
Status: complete candidates for two original questions, mathematical and priority reviews pending.

## 1. Questions, conventions, and precise contribution

O'Neill and Pelayo, *How do you measure primality?*, arXiv:1405.1714v3 (20 August 2014), §4.2, Problems F and G, pp. 15–16:
- F asks for the last n where the actual omega function differs from its eventual quasilinear extension f.
- G asks for a characterization of the maximal bullets of numerical monoids with more than two irreducibles.

See [original source](https://arxiv.org/abs/1405.1714), Definition 2.8 and Proposition 2.10. The results here cover all numerical monoids, with explicit target-independent finite data, a two-way classification of all maximum-length bullet vectors, and a finite exact arithmetic expression for the last exceptional target. No target scan through a dissonance bound is needed. The numerical value of omega(0) is 0 in the empty-bullet convention; if one insists on a least *positive* bound it is 1, with no change at positive targets. F is given first for positive n, and zero can be included by a separate direct comparison.

Let S be a cofinite additive submonoid of the nonnegative integers with distinct minimal generators A={m=n_1<n_2<...<n_e}, B=max A, Frobenius number F_S (F_S=-1 if S=N). A factorization vector b in N_0^e is a bullet for x in S when y=sum_i b_i n_i-x belongs to S and y-n_i does not belong to S for every i with b_i>0. A maximal bullet has largest length |b|=sum_i b_i. The maximum exists: a factorization of x is a bullet; for x>0 every bullet uses at least one atom a, and y-a<=F_S, so y<=F_S+B and m|b|<=x+F_S+B. The set of maximum bullets therefore exists and is finite. The original least-bound invariant equals this maximum by deletion to an inclusion-minimal divisible sublist. Conversely no proper sublist of a bullet divides x, since membership is preserved by adding back atoms. This also handles the literal atom definition (irreducibles are exactly the minimal generators).

## 2. The target-independent templates (Problem G)

For a in A write Ap(S;a)={y in S : y-a not in S}. This set has exactly one least S-element per residue mod a: cofinite gives existence, and every larger element in the residue is the least one plus nonnegative copies of a. Put

    Y = union_{a in A} Ap(S;a),
    J_y = {a in A : y in Ap(S;a)},
    a_y = min J_y.

Every nonempty bullet has excess y in Y and is precisely a factorization of x+y supported in J_y. This elementary Apéry characterization is known (Barron–O'Neill–Pelayo, arXiv:1507.07435, Theorem 6.2). The further key observation is:

**Lemma (bounded tail).** For every maximal bullet of excess y, the total number of its atoms strictly larger than a_y is at most a_y-1, even if a_y does not occur in that bullet.

Proof. If a sequence of a_y or more atoms larger than a_y occurs, its first a_y+1 prefix sums, including the empty prefix, have two equal residues mod a_y. Their difference is a positive sum of some nonempty contiguous block, divisible by a_y. Every entry of that block exceeds a_y; hence its sum can be replaced by strictly more copies of a_y than the block's length. This preserves the total value and the excess y. All the replacement atoms are in J_y, so the resulting vector is still a bullet, contradicting maximal length. In fact no nonempty submultiset of the tail can have sum divisible by a_y. QED.

Here is an explicit finite family of templates computed just once from S:

    R = {(y,a,v) :
       y in Y, a=a_y,
       v is a nonnegative vector supported on J_y \ {a},
       |v|<=a-1}.
    W=sum_b b v_b, L=|v|, T=W-y, C=y-W+aL.

For template R, say it is active at x if

    x >= T, x == T (mod a).

In that case define its bullet vector and length by

    b_R(x)=v+((x-T)/a)e_a,
    l_R(x)=(x+C)/a.

All active templates are actual bullets, because the total value is x+y and all used atoms lie in J_y. Conversely every maximal bullet of positive x comes from a template by the bounded-tail lemma (take v to be its non-a atoms). Therefore, **exactly**

    omega(x) = max { (x+C_R)/a_R : R active at x },
    Mbul(x) = { b_R(x) : R active at x and (x+C_R)/a_R=omega(x) }.

This is a two-way characterization of the entire maximum-bullet set, not just of one maximal bullet or its length. It is not circular: the maximum on the right is over a finite list independent of x, with only affine values and congruence/threshold tests. In particular |v|<=B-1 and 0<=y<=F_S+B; direct template enumeration terminates, and need never list all factorizations of a target-dependent weight. At x=0 the empty vector is the sole bullet; the above representation still yields it via y=0, a=m, v=0. If an active template gives an empty vector, its excess must be 0 since x>=0.

### Polynomial-sized value-ray compression

For each distinct J_y, let a=min J_y, K=J_y\{a}, and compute d(W)=maximum length of any factorization of W using K, with d(W)=-infinity if none. Compute it by d(0)=0 and d(W)=max_{b in K,b<=W}(1+d(W-b)), with maximum of empty set -infinity. It suffices to do this for 0<=W<=(a-1)max J_y: all bounded tails lie there. For each y with that J_y and W with 0<=d(W)<a, keep just the value ray (y,a,W,L=d(W),T,C).

To see why this is exact, suppose a maximal bullet has tail weight W and length L. If d(W)>L, replace the tail by a larger-length factorization of W on K: it has the same excess and allowed support, contradicting maximality. Thus L=d(W)<a. Conversely every value ray retained at an active x is realized by a bullet, using a factorization of W of length d(W). For the full set Mbul(x), backtrack **all** such factorizations for every maximum value ray. Discarding W with d(W)>=a is safe: any putative global maximum with such W would have to have the larger tail length and then violate the bounded-tail lemma. There are at most sum A * (B^2+1) compressed rays; exact DP, Apéry sets (shortest paths on a finite residue graph with atom-weight edges), and the later congruence calculations are pseudo-polynomial in the numerical generator sizes. This is not a claim of polynomial complexity in their bit-length, and the number of maximum vectors output by backtracking can be large.

## 3. Exact eventual constants

For each r in {0,...,m-1}, use only m-base templates R with T_R==r mod m. The family is nonempty: the least y in S congruent to -r mod m belongs to Ap(S;m), so a_y=m and v=0 is a template of T=-y, C=y>=0. Define

    C_r = max C_R among these templates,
    T_r = min T_R among them with C_R=C_r,
    f(x)=(x+C_r)/m for x==r mod m.

Both constants are explicit finite extrema. C_r>=0, T_r==r mod m, and f(x) is integer on each integer residue. Every active m-base ray at x has length <=f(x), and at least one attains f(x) iff x>=T_r. For any template, C=y-sum_{b>a}(b-a)v_b<=y<=F_S+B. Every ray of base a>m has strictly smaller slope than f on every common residue progression. Finitely many such rays exist, hence all are eventually strictly below f while the optimal m-ray is active. Thus f is exactly the unique eventual quasilinear extension from the source question (cofiniteness ensures all large integers are in S). For example a uniform threshold is max(1,(m-1)B,m(F_S+B)); for every positive x>=this threshold the strict crossing test below fails. A sharper activation bound is T_r<=m(m-1)-C_r, from T_R=m L-C_R and L<=m-1. Consequently a positive exceptional x caused by an inactive m-optimum satisfies x<=m(m-2)-C_r.

The minimal eventual period of f(x)-x/m is exactly m: if p>0 is a period then for large x, f(x+p)-f(x)=p/m is an integer, forcing m|p; m is already a period. This is a direct companion observation about source E, not an additional proposed original result or claim of priority.

## 4. Exact last exceptional target (Problem F)

For each r let w_r=min{w in S : w==r mod m}. In that residue x in S iff x>=w_r. Let the positive-target domain require x>=1; to use the empty-bullet convention including 0, replace this with x>=0.

For every non-m-base ray R and residue r, form H_{R,r}=m C_R-a_R C_r. The simultaneous congruences x==r mod m, x==T_R mod a_R have no solution unless gcd(m,a_R) divides T_R-r; if soluble they give a single class x==z mod p, p=lcm(m,a_R), by ordinary CRT. For completeness, with h=gcd(m,a), set a'=a/h, m'=m/h and choose the inverse u of m' modulo a' (if a'=1 take k=0). Then k=((T-r)/h)u mod a', z=(r+mk) mod p. All integers in the class are active and in the domain exactly when x>=L_{R,r}=max(1,w_r,T_R).

Comparing the ray value to f on this intersection gives precisely

    l_R(x)>f(x) iff (a_R-m)x < H_{R,r},
    l_R(x)=f(x) iff (a_R-m)x = H_{R,r}.

Because a_R-m>0 the first inequality is x<=U_{R,r}=floor((H_{R,r}-1)/(a_R-m)). The greatest x in the progression at most U is

    d_{R,r}=U_{R,r}-((U_{R,r}-z) mod p).

Keep d_{R,r} iff d_{R,r}>=L_{R,r}; otherwise no active strict crossing exists. Let D_+ be the maximum of all kept d's, or absent when none exist.

For each r build the finite equality set E_r, by considering each non-m ray with compatible congruences: its only possible equality target is x=H/(a-m), included iff integral, x>=L and x==z mod p. (There are at most as many equality points as non-m rays.) Then the following exact equivalence holds for every positive x in S of residue r:

    omega(x) != f(x)
       iff [some active non-m ray strictly exceeds f(x)]
         OR [x<T_r and x not in E_r].

Proof: m rays never exceed f. If any ray exceeds f, so does omega. Otherwise omega=f iff some ray equals f, which is equivalent to x>=T_r or x in E_r. This proves both directions, including possible strict underestimates of f. For instance S=<6,7,11> has omega(7)=3 and f(7)=4; ignoring inactive optimal m-rays would miss genuine exceptions.

For each residue compute the greatest allowable point below T_r outside E_r:

    u_r = T_r-m;
    while u_r in E_r: u_r -= m.

The loop makes at most |E_r| decrements, not a scan through the target range. Keep u_r iff u_r>=max(1,w_r). Let D_0 be the greatest kept u_r or absent. **The requested last positive exceptional target is exactly max(D_+,D_0), taking the max of the existing entries, or absent if neither exists.** All quantities on the right are functions only of the finite template data and Apéry representatives, not of omega values evaluated at any target. The two sets may overlap; taking their union maximum is exact. This resolves the original F characterization as a direct formula with no guessed period start or iteration over x. Using 0 instead of 1 in the lower bounds includes 0 in the empty-bullet convention; under the least-positive convention separately compare 1 to f(0) if there is no positive exception.

## 5. Full family stabilization (additional consequence of G)

For residue r, define the *virtual eventual family* to consist of b_R(x) for all m-base templates with C_R=C_r, extending the m-coordinate (x-T_R)/m to arbitrary signed integers. At large x all these vectors are actual and comprise all maximum bullets. For any x in S, equality of the actual maximum-bullet set with this virtual family is equivalent to (i) every optimal m-template is active and (ii) every active non-m ray is strictly below f. Indeed failure of (i) inserts a vector with a negative m-coordinate into the virtual family. If (i) holds, an outranking non-m ray excludes equality; a tying non-m ray contributes a different vector because its excess y is the vector's weight minus x and has m not allowed. Even if an m-template happens to have zero copies of m, its excess has m allowed, so it cannot produce that same vector. The converse follows directly from the exact classification.

Therefore replace the strict upper endpoint in §4 by floor(H/(a-m)) and take the largest retained crossing endpoint together with the largest permissible T_R-m over all optimal m templates. This is the last full-family exception. If all eventual vectors must additionally have a positive m-coordinate, use T_R instead of T_R-m. This last notion is deliberately distinguished from the last failure of equality of values, and from the last existence of a maximal bullet without m alone.

## 6. Reproducible checks and source fidelity

[GeneralOmegaRays90.lean](../sims/GeneralOmegaRays90.lean), exact Git blob 9719c7220a7658b3f1774b8b2d35f419b98aa6c1, passes Lean 4.36.0-rc2 with Std only, no sorry or added axioms. The key declarations are:
- residue_block (actual prefix-residue pigeonhole); maximal_iff_ray_max (both directions with literal atom lists and all maximum bullets); templateSuperlist_complete (explicit finite list independent of x).
- omega_ray_exact (literal source least-bound sublist predicate); omega_unit_exact; best_constants_exist and best_residue_period; eventual_above_bound; best_start_bound.
- dissonance_iff (the exact exception predicate); apery_lower_endpoint; strict_cross_iff and weak_cross_iff; crt_class and crt_bounded_witness; last_in_progression and lastAvoid_exact (the exact two endpoint algorithms).
All printed axiom dependencies are subsets of propext, Classical.choice, Quot.sound. The formal hypotheses are a nonnegative additive cofinite monoid containing 0 with a finite list of all actual irreducibles that generates it; these are exactly standard properties of a numerical monoid. The file verifies the mathematical core and endpoint lemmas; the Python DP compression and CRT implementation are not themselves formally verified programs, but follow the elementary proofs above. The full-family stabilization extension is analytic.

[omega_rays.py](../sims/omega_rays.py), exact Git blob 7b7c24dd9c934afc303ee19d7262de0173fa202c, independently checked 231 distinct numerical monoids, 66,890 positive omega values through the earlier dissonance bound, and 2,700 complete maximum-bullet sets by exhaustive direct enumeration. To reproduce, run python omega_rays.py (or OMEGA_BATCHES=4 OMEGA_BATCH=i python omega_rays.py for i=0,1,2,3). The independent oracle uses direct unbounded coin membership and per-excess weight DP, not the finite-ray truncation; the full-vector oracle enumerates a provably finite factorization box using F_S+B. The original proof is not based on this finite testing.

Some illustrative exact dissonance computations: <6,9,20> 12; <10,12,15> 190; <4,13,19> 8; <10,11,15> 380. For <10,12,15,16,17> and <10,12,13,14,15,16,17,18,19,21>, every positive target already agrees with f, so F's literally specified last exceptional positive target is absent; the only exceptional target in the empty-bullet convention is 0. Barron et al. Table 4 reports 10 for these examples, so their tabulated start convention is not interchangeable with F's last unequal value. For <11,13,15> the same no-positive-exception conclusion also follows directly from our AP Problem D formula (r=2); the full eventual family has last exception 66, illustrating the distinction between value and family stabilization.

## 7. Priority and review boundary

Earlier exact per-target algorithms: Anderson–Chapman–Kaplan–Torkornoo, *An algorithm to compute omega-primality in a numerical monoid*, Semigroup Forum 82 (2011), 96–108. O'Neill–Pelayo [arXiv:1309.7476](https://arxiv.org/abs/1309.7476) proves eventual quasilinearity and poses the related Problem 5.2. Barron–O'Neill–Pelayo [arXiv:1507.07435](https://arxiv.org/abs/1507.07435), Math. Comp. 86 (2017), 2429–2447, Theorem 6.2 provides the known Apéry characterization of *all* bullets; their Algorithm 5.6 computes omega by dynamic updates and Theorem 6.12 gives a much sharper upper bound on the dissonance point. Their text after Theorem 6.12 explains evaluation of all values below that bound, whereas this proof constructs a finite, x-independent maximum-ray family and directly calculates the exact last crossing/activation exception, including both above and below deviations. We claim no novelty for those prior foundational theorems.

An initial targeted source/priority search on 2026-12-11 found these relevant works and no identical bounded-tail envelope/endpoint characterization. This is not an exhaustive novelty clearance. Two independent nonauthor mathematical reviews of this exact revision, plus independent source/priority and distinct-question scope decisions, are required before promotion. F and G are distinct questions on value exceptions and maximum-bullet structure; their proof dependencies are shared and the Director can determine whether either is prior-implied or should be consolidated. Problem D's special-case constant-time formula is a separate original question, not another count for the general ray algorithm. 
