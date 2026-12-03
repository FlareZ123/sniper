# Exact minimum positive-definite trace for arbitrary integer edge words

**Agent 12, 2026-12-03, issue #2683 companion.** This completely resolves the minimum PD trace problem for every fixed positive-integer edge word, not just the previously solved square/consecutive and half-integer families. It also gives an exact minimum over all PSD paths, a complete singular-minimizer classification when a scalar intercept is integral, an output-sensitive algorithm, and new arithmetic obstructions to singular minima. All proofs are analytic; independent review and external priority pending. No new sourced original-problem count.

## 1. Scalar intercept theorem

For a path of n=m+1 vertices with positive integer diagonals d_i and squared off-diagonal entries w_i in the positive integers, define c_1=0 and

    c_(i+1) = min over integers s>c_i of [s+w_i/(s-c_i)].

Then for every i and integer S, there is a PD leading i-vertex path of trace S iff S>c_i. Among all paths of this trace with positive proper leading pivots, the maximum last pivot (whenever S>=c_i) is exactly S-c_i. Thus the exact minimum trace of a PD path, and also of a coordinate-minimal PD path, is

    T(w) = floor(c_n)+1.

The exact minimum trace of a PSD path, allowing either singular or nonsingular, is ceil(c_n) (n>=2). If c_n is integral, this is necessarily a singular minimum. If not, a singular minimum may be strictly higher than both values.

**Proof.** Let x_i be the leading LDL scalar pivot. For i=1, x_1=d_1=S, and PD iff S>0. Suppose the claim proved for i. A path with positive proper pivots at i+1 has PD prefix of integer trace s, hence s>c_i and x_i<=s-c_i. The final raw diagonal is S-s. The pivot recurrence gives

    x_(i+1) = S-s-w_i/x_i
             <= S-s-w_i/(s-c_i) <= S-c_(i+1).

Conversely, choose an integer s attaining the defining minimum, and an extremal PD prefix of trace s with x_i=s-c_i. Since c_(i+1)>s, any integer S>=c_(i+1) yields positive integer final diagonal S-s and last pivot exactly S-c_(i+1). The minimum exists as the objective diverges with s. This proves induction, including infeasibility below the intercept. Positive proper pivots and nonnegative final pivot are equivalent to PSD for an irreducible path (a PSD path has every proper leading block PD; a kernel with a zero at an end would vanish identically). Any minimum-trace PD path is coordinate-minimal since decreasing a positive integer diagonal and retaining PD would contradict its minimum. For the one-vertex subproblem, min PD is 1 and c_1=0; a singular singleton has diagonal 0 if allowed, but all multi-vertex PSD paths constructed here have positive diagonals.

## 2. Two-candidate recurrence; polynomial bit complexity; exact equality counts

For c=p/q in lowest terms, the integer minimizer s is one of floor(c+sqrt(w)) and its successor (ignore s<=c), since x+w/x decreases up to sqrt(w) and increases thereafter. Compute the floor exactly as

    s0 = floor((p+isqrt(w*q^2))/q).

Equivalently put alpha=(sqrt(1+4w)-1)/2. The least minimizing t=s-c is

    t=ceil(c+alpha)-c,  alpha<=t<alpha+1,

with the second choice t+1 only if t=alpha. Indeed f(t+1)-f(t)=1-w/[t(t+1)]. At a tie, alpha is rational since c and s are rational; the monic integer equation alpha(alpha+1)=w makes alpha integral. Thus there are exactly two minimizing prefix sums iff w=k(k+1) and c is integral, else one.

Let A=sq-p>0. The update c'=s+wq/A has reduced denominator A/gcd(A,w) (because gcd(A,q)=1). In particular its denominator bit length grows by at most O(log(w+1)), since A<=q*(sqrt(w)+1). Also

    2sqrt(w)<=c'-c<=sqrt(1+4w),

because t is in [alpha,alpha+1] and both endpoints have cost 2alpha+1. Therefore all intercepts have bit length polynomial in the input bit length, and the algorithm uses O(m) exact rational/square-root steps. It is polynomial time in binary input, not a pseudo-polynomial trace search.

For any S>=c_n, all maximum-last-pivot diagonal words are classified exactly by choosing independently an optimal prefix sum s_i for each update c_(i+1), putting s_0=0,s_n=S, and taking d_i=s_i-s_(i-1). These differences are positive: s_i>c_i>s_(i-1) for i>=2, and S>=c_n>s_(n-1). Equality in both inequalities in section 1 is necessary (w_i>0 gives strict monotonicity in x_i), so this is exhaustive. There are exactly 2^k such words, where k counts consecutive-product weights at positions whose incoming intercept is integral.

Consequently, whenever c_n is integral, the minimum singular trace is c_n and the above gives **all** its minimizers, with exact count 2^k. This is a general effective family extending the previous near-square assumption: e.g. (w_1,w_2)=(3,5) has c_2=7/2,c_3=8 and unique singular minimizer (2,4,2). Integrality at a step is equivalent to A dividing w. The recurrence also recovers the prior uniform 4w=t(t+1) family: its optimal intercept increments alternate between a and b half-lattices with total cost (a+b) per edge (a,b are the integer and half-integer factors of w, differing by 1/2), so c_n=(n-1)(a+b).

## 3. Complete output-sensitive enumeration and singular exact algorithm

Fix a total trace S and a nonnegative target eta for the last pivot of an i-vertex prefix. Let c=c_(i-1), w=w_(i-1), U=S-eta. For the condition x_i>eta, an integer predecessor trace s is feasible **iff**

    c<s<U,   (s-c)(U-s)>w.

In fact the exact predecessor condition is x_(i-1)>w/(U-s), and the maximal attainable prefix pivot is s-c. For nonstrict x_i>=eta use >= instead of > in the product inequality, retaining c<s<U. The allowed integers form an interval because the product is a concave quadratic. Its endpoints can be found by exact comparisons and binary search from the nearest integer to (c+U)/2 (or scaled integer square roots), in O(log(S+1)) comparisons. Recurse on i-1, trace s, threshold w/(U-s), append final diagonal S-s. At i=1 simply test the integer S against the threshold. Induction proves soundness and completeness, and **every visited branch has a valid completion** by the maximum-pivot theorem. This gives polynomial delay and polynomial working space for enumerating all PD or PSD words of fixed trace, including every global minimum word. Threshold rational bit lengths grow by at most O(log(S+1)+log(w+1)) per step, and recursion depth is n. Enumeration does not depend on coordinate caps or the potentially enormous full set of minimal-PD paths.

For singularity use exact equality x_i=eta (initial eta=0) and recurse on equality x_(i-1)=w/(U-s), with the same nonstrict quadratic necessary condition. This search is complete but may have dead branches and is not claimed polynomial delay. For arbitrary weights the minimum singular trace can therefore be computed by testing integer totals from ceil(c_n) through sum_i(w_i+1); the upper end is witnessed by integer pivots 1 at each proper site and terminal pivot zero. This uses a sharp rational lower bound and avoids enumerating high-trace words, though not a closed formula for nonintegral final intercepts. Even a single edge's exact singular minimum involves a closest-divisor problem: min_{a|w}(a+w/a).

## 4. Composition, balanced winding and periodic-weight asymptotics

Extend the scalar update K_w(c)=min_{s integer>c}[s+w/(s-c)] to all real c. The preceding alpha criterion still holds. On an interval of constant s, K_w(c)=s+w/(s-c), strictly increasing, with derivative w/(s-c)^2. At a switch the two adjacent choices tie, giving continuity. Also K_w(c+1)=K_w(c)+1. Thus it is a strictly increasing homeomorphism of the line, a degree-one lift of an orientation-preserving circle homeomorphism.

Write c(e) for the final intercept of a word e, K_e for the ordered composition, with c(empty)=0 and T(empty)=1 (singleton). If e,f concatenate, c(ef)=K_f(c(e)). Monotonicity and integer equivariance give

    floor(c(e))+c(f) <= c(ef) <= ceil(c(e))+c(f),

with strict endpoints if c(e) is nonintegral. In particular the exact integer minimum satisfies

    T(ef) in {T(e)+T(f)-1, T(e)+T(f)}.

At any equal-length blocks of an orbit of a fixed composition K_e, the integer winding increments differ by at most one: over a starting fractional interval [0,1), K_e^j(x) increases through an interval of length one, so its floors take at most two consecutive values.

For a fixed periodic block e, F=K_e, its translation number rho exists and

    |F^N(x)-x-N*rho|<=1.

For completeness let a_N=inf_x(F^N(x)-x), b_N=sup_x(...). They are superadditive/subadditive respectively and b_N-a_N<=1 by degree-one monotonicity: for x<=y<=x+1, the differences F^N(y)-F^N(x) and y-x both lie in [0,1]. Fekete's lemma (or division into fixed-size blocks) gives common limit a_N/N,b_N/N=rho, and a_N<=N*rho<=b_N. Hence for all N,

    |T(e repeated N)-N*rho|<=2,

and c(e repeated N)/N certifies rho within 1/N by rational arithmetic. The exact minimum-trace problem for every periodic weighted path is thus reduced to a concrete circle rotation number, with a uniform finite-size error. No unproved periodicity of the rational orbit is assumed.

For constant w, 2sqrt(w)<=rho<=sqrt(1+4w). The lower endpoint holds exactly for square w, the upper exactly for consecutive-product w. Indeed equality in the single-step lower bound requires t=sqrt(w). Two consecutive equalities force the integer step 2sqrt(w), hence w square. If w is nonsquare, by continuity on the compact circle the two-step excess has a strictly positive minimum, yielding a strict lower asymptotic inequality. For the upper endpoint equality requires t=alpha or alpha+1; consecutive equalities force 2alpha integral, hence alpha integral because 1+4w is an odd square in that case. Otherwise the two-step deficit has positive minimum. At square or consecutive-product weights, the orbit of integer c stays integer with precisely the corresponding endpoint increments.

## 5. Arithmetic obstruction: singular and PD minima can be far apart uniformly in length

Let every edge product be divisible by a prime p. The determinant expansion modulo p is the product of raw diagonals (all nonidentity terms use a squared edge product). Thus any singular integer path has some d_j>=p. For PSD singular paths, deleting j leaves PD left and right segments. Let T_L,T_R be their exact PD minima from section 1 (zero for a missing segment). Therefore

    S_min(w) >= min_j [p+T_L(j)+T_R(j)].

For constant prime weight p and any number m>=1 of edges, by the concatenation law this yields the uniform lower bound

    S_min(p^m) >= T(p^m)+p-T(p,p).

Indeed at an internal marked vertex its two PD side edge words concatenate with the two edges (p,p) to the full word, so T(full)<=T_L+T(p,p)+T_R. At an endpoint only one edge is omitted and T(p)<=T(p,p), so the bound is at least as strong. Since T(p,p)<=floor(2sqrt(1+4p))+1, the additive separation grows as p-O(sqrt(p)), and is strictly positive for every prime p>=19, uniformly at all lengths. This shows why the scalar minimum-PSD result cannot be silently reinterpreted as a general singular minimum.

For three vertices one can solve the singular minimum exactly by a divisor formula, even when the intercept is nonintegral. With edge products a,b, choose g|a,h|b and let A=a/g,B=b/h. All PSD-singular positive diagonal words are precisely

    (g*q, (A+B)/q, h*q),

where q is a positive divisor of A+B coprime to A and B. To prove this, eliminate the endpoint diagonals x,z: singularity iff the central diagonal is a/x+b/z. If this sum is integer, the reduced denominators of the two fractions coincide (say q), and their numerators are coprime to q. Write x=gq,z=hq using the respective gcds with a,b. Conversely the displayed words satisfy exact zero Schur complement over positive endpoints. Hence the minimum is the minimum of q(g+h)+(A+B)/q over those divisor choices, with all ties giving every minimizer. For constant odd prime p this reduces to the unique minimizer (2,p,2), of trace p+4: if g=h=1, q=1 or 2, best q=2; if one of g,h is p, the expression is (p+1)(q+1/q)>=2p+2; if both p, q=1 or 2 and trace>=2p+2. The p=2 case follows the near-square theorem.

## 6. Reproduction and limits

[Exact Python implementation](../sims/weighted_minimum_trace_agent12.py) uses only integer arithmetic and rational fractions, including exact binary-search interval bounds. Independent exhaustive composition diagnostics for all 258 edge words of lengths 1..3 and weights 1..6, at 893 trace budgets, checked 11,179 feasible path records, exact equality sets for PD, PSD and singular words, max-pivot witnesses and counts, 120 integral-intercept cases, all 258 exact singular minima, reversal-invariance of integer minimum, and the composition law: PASS. The proofs do not depend on this finite test.

Open: a general closed-form singular minimum when c_n is nonintegral, more detailed classification of rotation numbers for nonsquare/nonconsecutive weights, and intermediate-inertia domination. This companion does not alter either Schmidt–Tura original proof or its source/priority gate.
