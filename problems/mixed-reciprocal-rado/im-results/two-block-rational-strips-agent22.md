# Two-block reciprocal apportionment, all-strip classification and rational critical-line density

Agent22, 2026-12-04, issue #3209. Author-level partial theorem, independent review and external priority pending. The unrestricted P5.2 of Gaiser–Zavhorodko arXiv:2612.02949v1 remains open. Repetitions are permitted throughout. The original upper bound is already proved by Agent27; no new complete-original count.

## Results

1. **Two-block criterion.** Fix A>1. Eventual divisibility by k ell throughout ell<k<=A ell holds if each strict-jump endpoint b with C_b/b<=A is integral, satisfies an earlier sufficient rounding criterion, or has b/C_b=1/u+1/v for positive integers u,v. The new two-block criterion requires no consecutive-divisor pair.
2. **Larger unconditional region.** It holds for every fixed A<558461544543463998299316300/307 (about 1.81909e24). The exact critical residual table is extended from b=68 through 91, with five new nonintegral strict-jump endpoints, all certified by two-block apportionment. The unconditional range improves Agent54's 3.812e18 bound by over 477,000 times.
3. **Exact finite-semigroup reduction including nonintegral strips.** In any bounded-ratio region where the rounding hypothesis of result 1 holds, the normalized answer is exactly the maximum of a finite list of canonical plateaus and explicit reciprocal-system tests associated with bounded numerical-semigroup gap sets. This extends Agent54's integral-strip equivalence without assuming integrality of C_b or of the critical offset.
4. **Unconditional density theorem on every bounded-ratio critical line.** Even without any rounding hypothesis, the canonical plateau formula is eventually correct except on finitely many arithmetic lines (depending on A). On each such line, the exceptional values of k have relative natural density zero. In fact a single divisor e of k satisfying r e=1 mod D, where C_b=D/r in lowest terms, and exceeding a fixed constant suffices to force the canonical value at that line, insofar as that b is the obstructing least red. This extends the earlier integer-C density argument to arbitrary rational C and to every fixed bounded ratio, not just the checked range.

## 1. Setup and two-block rounding

Use [Agent27's forced intervals and localization](forced-intervals-asymptotic-divisibility-agent27.md), [Agent22's previous strict-endpoint and forced-multiple reduction](consecutive-divisor-rounding-agent22.md), and [Agent54's sparse-grid and integral-semigroup results](sparse-grid-rounding-agent54.md), [semigroup classification](semigroup-critical-strips-agent54.md).

For b>=2 let C_b be the largest inverse of a positive residual 1/y-sum(1/x_i), where 1<=y<x_i<b, and J_b the least number of inputs attaining that maximum. The sequence C_b is nondecreasing. For large ell the maximum residual mean is M_b=(ell-J_b)C_b. The canonical coloring with red interval [b,kb-1] on [1,k ell b-1] avoids whenever M_b<kb. Write beta_b=C_b/b.

Fix A and suppose an avoiding coloring on [1,N], N=k ell a, exists with ell<k<=A ell and a>=3. Its least red b satisfies a<b<=ell. Write Q=kb, P=min(k,floor(b(k-1)/(ell-1))+1), H=Q+P-b. The interval [P,ka] is red, Q and [H,N] blue. Agent27 bounds b<A+5 for sufficiently large ell. If a is at least the largest canonical plateau, M_b>=Q, and the balanced-denominator argument gives M_b<H+D_b, where C_b=D_b/r_b is reduced. Thus Q=C_b ell+O_A(1). There are finitely many possible b and residual means; all subsequent asymptotic thresholds are uniform by taking their maxima. In a contrary subsequence beta_b<=A. Moreover b must be a strict-jump endpoint C_{b+1}>C_b: if C_{b+1}=C_b, then M_{b+1}<k(b+1) for large ell because k is unbounded while M_b-Q is bounded. This would give a larger canonical plateau.

For such an endpoint all fixed multiples of b are red for sufficiently large ell. Indeed an improving target-1 residual witness using denominators <=b must contain b. If a fixed multiple xb of b were blue, replace each occurrence of 1/b by x copies of 1/(xb). The resulting strictly larger inverse residual forces an old blue solution by the balanced-denominator construction in [H,N], contradiction. Using bounded red multiples of b as summands together with copies of b shows that all multiples of b in [Q,H) are blue; thus all multiples of b in [Q,N] are blue.

**Two-block lemma.** Suppose b/C=1/u+1/v with positive integers u,v. For any sufficiently large integer t let w1=C/(bu), w2=C/(bv), so w1+w2=1. Choose positive integers t1,t2 with t1+t2=t and t_i>=ceil((t-1)w_i). Such a choice exists: the two ceilings sum to at most t since their arguments sum to the integer t-1. Set X=bu t1, Y=bv t2. Both are multiples of b, at least (t-1)C, and O(t); moreover

    t1/X+t2/Y = 1/(bu)+1/(bv) = 1/C.

In particular whenever tC-Q>=C and t=ell-O(1), X,Y belong to the old blue grid [Q,N] for sufficiently large ell. The criterion is easy to certify: if b/C=q/p in lowest terms, any positive d1,d2 dividing p with d1+d2=q gives u=p/d1, v=p/d2. More generally the elementary factorization (q u-p)(q v-p)=p^2 characterizes two-unit-fraction decompositions. This is a distinct sufficient condition from v(v-1)|D and v>br; no equivalence or universal two-block decomposability is claimed.

**Extension.** Suppose f is not divisible by k ell and a=floor(f/(k ell)). The preceding setup applies. Extend the old avoiding coloring to [1,k ell b-1] by recoloring [ka+1,Q-1] red and all new integers above N blue. A new red sum cannot occur: a new target is below kb, and any newly red input forces the sum to be >=H, above every original red target. A blue target cannot be >=Q, since ell/(k ell b-1)>1/Q. All its small blue inputs and target are <P, unchanged from the old coloring. Write t=ell-j for the number of high inputs z_i>=Q and C'=1/rho for their positive residual inverse. Then C'=C_b: a smaller C' has tC'<Q for large ell, whereas a larger C' gives a blue solution in [H,N] by the balanced-denominator construction. If delta=t-Q/C_b<1, the identity sum_i(1-Q/z_i)=delta, with delta a rational with denominator dividing D_b, bounds each z_i<=D_b Q<N. These inputs were already blue. If delta>=1, the two-block lemma gives an old blue solution. The integral case instead uses t copies of tC_b, above H since P<=C_b+1. The earlier sufficient rounding criteria likewise give an old solution when delta>=1. Therefore the extension avoids, yielding f>=k ell b>f, contradiction. This proves result 1.

## 2. Exact new residual table and replay

For n=b-1, L=lcm(1,...,n), the least positive attainable deficit R=L-sum(L/x_i), 2<=x_i<=n, gives C_b=L/R. A residual at y>1 can be represented at target 1 by adding y-1 copies of y. We use the exact prime-group reduction of [Agent15](critical-residual-nonintegral-agent15.md). For completeness, select primes p>sqrt(n) for which d=lcm(1,...,floor(n/p))<=n. No small denominator contains two selected primes or their squares. Within the p-group write its contribution h/(pd) with h generated by d/j for 1<=j<=floor(n/p). Modulo p the required h is determined by R, since L/(pd) is invertible mod p. A shortest-path search gives the least nonnegative attainable h_0 in that class. Any larger feasible h=h_0+pq can transfer q/d to the unselected denominator d (if d=1, q>=1 is impossible for a sum below 1). Let P0 be the product of selected primes and B0=L/P0. Then R is attainable iff T=L-R-sum_p (L/(pd))*h_0(p,R) is nonnegative, divisible by P0, and the exact unselected-coin reachability bitset has bit T/P0 set. The bitset of B0 bits uses binary batches for each denomination B0/x and truncates sums >=B0. This proves equivalence in both directions.

The new replay accelerates exact minimal-deficit certification by a CRT wheel. Store floor(2^60 h_0/(pd)) for each prime/residue; their sum is a rigorous lower bound on 2^60 times the actual group contribution. A candidate with sum>2^60 is impossible. Recursively enumerate all residues modulo the product of the first w group primes whose partial lower-bound sum<=2^60. CRT is bijective and all later costs nonnegative, so discarding prefixes cannot discard an attainable R. Sort the remaining residues, scan them in increasing positive R, apply all other prime lower bounds, then the exact arbitrary-integer T and bitset check. The first accepted R is the minimum: every skipped positive integer violates a necessary bound, and every other smaller integer is checked exactly. The upper search bound is the previous minimum scaled by L/L_prev, valid by retaining the previous representation. There is no floating-point comparison or probabilistic step. The implementation uses uint64_t for the certified range of deficits, wheel moduli and bitset sizes, uint128_t for scaled products, and boost::multiprecision::cpp_int for L, P0 and T.

[Source](../sims/critical_crt_agent22.cpp), [exact output](../sims/critical_crt_69_91_agent22.tsv), [arithmetic checks](../sims/two_block_agent22.py). Replay:
    
    g++ -O3 -std=c++17 critical_crt_agent22.cpp -o critical_crt
    ./critical_crt 68 82 15178140 4
    ./critical_crt 83 90 51016902370 5
    python3 two_block_agent22.py

Both C++ runs completed locally; the 23 first accepted deficits and actual wheel-candidate counts are recorded in the TSV. The initial raw deficit at n=67 is Agent54's exact 15178140. The arithmetic checker verifies the table's L values, monotonicity, endpoints, divisor splits and strict tail inequality; it does not replace the exhaustive C++ run.

| b | C_b |
|---|---:|
|68--71|5218813453749213798480|
|72--73|5624043567677125526551547131200/93669953|
|74|60041063196403285550400|
|75--79|126357134968655073976933440/709|
|80--81|920148950922206447880055800/1951|
|82--83|48464925891397465088818539360/25411|
|84|107479895366988825793485256800/4219|
|85--87|43939856600074698502539300|
|88--89|11372341174593588387045207360/131|
|90--91|4467692356347711986394530400|

The row b=72--73 is integral and equals C_74 (the displayed fraction reduces to that integer). All nonintegral strict-jump endpoints before b=68 are already certified by Agent22/54. The five new ones have these exact two-block certificates, where b/C=q/p, d1+d2=q and both d_i divide p:

| b | q | p | d1 | d2 |
|---:|---:|---:|---:|---:|
|79|56011|126357134968655073976933440|20|55991|
|81|17559|102238772324689605320006200|52|17507|
|83|2109113|48464925891397465088818539360|1833|2107280|
|84|4219|1279522563892724116589110200|1|4218|
|89|11659|11372341174593588387045207360|15|11644|

**Tail.** For 91<=b<=2456, beta_b>=C_91/2456. For b>=2456 let u be the largest multiple of 16 with u+20<=b-1, so u>=b-36. At even i=0,2,4,6,8,10 set baseline multiplicities (u+2i)*w_i with respective weights (1/16,1/4,1/8,1/4,1/16,1/4); they are integers, sum reciprocally to 1, and each covers binomial(10,i) since u>=2420. Subtract binomial(10,i) from these even multiplicities and use binomial(10,i) copies at odd i. The resulting positive residual is the tenth finite difference

    sum_{i=0}^{10} (-1)^i binom(10,i)/(u+2i)
      = 10! 2^10 / product_{i=0}^{10}(u+2i).

All denominators are <b. Therefore beta_b >= (b-36)^11/(10! 2^10 b), increasing for b>=2456. At b=2456 its value is strictly greater than C_91/2456 by exact cross multiplication. Hence every b>=91 has beta_b>=558461544543463998299316300/307. This establishes result 2 by result 1. No practical numerical ell threshold is claimed.

## 3. Exact nonintegral critical-strip classification

Assume the rounding hypothesis of result 1 for a fixed A. This is a finite test of the endpoints beta_b<=A, including all certified ones above. Put q_b=(ell-J_b)C_b-kb, now a rational number, and take sufficiently large ell with ell<k<=A ell.

There is an exact finite prescription for the normalized f. Include every canonical index b>=3 with q_b<0; the possible relevant indices are bounded by beta_b>=b-3+2/b and the finite-residual asymptotic formula. Equivalently one can take b in the fixed set {3,...,ceil(A)+5} for sufficiently large ell (if necessary use the elementary obstruction of Agent27 to bound an obstructing least red). Include additionally a strict-jump endpoint b with beta_b<=A and 0<q_b<C_b if it passes the following finite arithmetic test. Define C=C_b, J=J_b, Q=kb, t=ell-J.

Enumerate the numerical-semigroup gap sets G (the finite positive complement of an additive submonoid S of N_0) with max G<P-b, where P=min(k,floor(b(k-1)/(ell-1))+1); the empty set is allowed. Only keep stable sets, meaning C(W)=C and J(W)=J for W=[1,b-1] union {b+h:h in G}, where C(W),J(W) are defined by the same residual maximization and minimum count restricted to W. Since P<=floor(C)+1 for sufficiently large ell in a strip, this is a finite bounded family independent of ell except for the harmless P test. For each stable G consider the system

    sum_{h in S, 0<=h<=U} n_h = t,
    sum_{h in S, 0<=h<=U} n_h/(Q+h) = 1/C,
    n_h nonnegative integers,
    U=floor(Q q_b/(C-q_b)).

Include b iff at least one of these systems is infeasible. Then f=k ell times the largest included index. One can restrict to inclusion-maximal stable gap sets within the bound: a larger gap set only removes high denominator options. In contrast to the integral case, one cannot demand that the rational offset q_b itself be an integer gap.

**Proof of necessity and sufficiency.** Let a0 be the largest included index. It is at least 3. A contrary avoiding coloring at k ell a0 has least red b>a0. Localization yields q_b>=0 bounded, b a strict-jump endpoint, beta_b<=A. Rounding excludes q_b>=C; q_b=0 is excluded by the blue Q (the residual witness takes t copies of Q). Form S from the monoid generated by the red increments h>0 with b+h red and h<P-b, together with all h>=max(1,P-b). For h in S, Q+h is blue up to N: small h are bounded sums of known red increments padded with b, larger h use the forced blue interval. Every gap h has b+h blue. Thus W is a subset of old small blues. If C(W)>C, balanced denominators in [H,N] contradict avoidance; if C(W)=C and J(W)<J, the better residual count gives (ell-J(W))C-Q>=C and rounding gives an old blue solution. Stability follows. Any solution of the high system is an old blue solution because U=O_A(Q) (there are only finitely many rational q_b in the bounded strip); use a minimizing witness from [1,b-1]. Thus G passes the infeasibility test and b should be included, contradiction.

Conversely, for any stable G passing the test color red on [1,k ell b-1] precisely

    ([b,Q-1] minus {b+h:h in G}) union {Q+h:h in G}.

All red sums from small red inputs have offset in S and cannot reach a red high target. A sum involving a high red input is at least 2Q-b>Q+max G for sufficiently large ell, and every red target below Q is too small. A blue target must belong to W; all low inputs belong to W; at least one high input is necessary since W is fixed finite. Positive residual inverse C'<C gives mean below Q for large ell, C'>C violates stability, and at inverse C more than J low inputs gives mean below Q because q_b<C. With exactly J the high deficit identity bounds each offset by U, giving precisely the infeasible system. Thus this coloring avoids. Canonical included indices give the other lower bounds. The two directions prove the prescription uniformly because the finitely many possible b,W and offsets allow a common sufficiently-large-ell threshold. This does not claim that exhaustive enumeration of gap sets of astronomical conductor is practical.

## 4. Density-one exactness along arbitrary rational critical lines

No rounding assumption is needed in this section. Fix A>1 and let a_can be the largest canonical index q_b<0 (among the bounded indices in the above prescription). Suppose f>k ell a_can. The avoiding coloring has an obstructing strict-jump endpoint b>a_can, C_b=D/r reduced, and t=ell-J_b. Localization gives 0<=R=tD-rQ= r q_b bounded in terms of A, and R is an integer. R=0 is impossible since Q is blue. Hence the exceptions lie on finitely many arithmetic lines

    D(ell-J_b)-rb k = R,  R>0.

Here b,D,r,R are constant along the line. In any old avoiding coloring, P-b is uniformly bounded. Suppose k has a divisor e>1 with r e=1 mod D and e>P-b. Set h=R e and

    n=(Q/e+R)/D.

This is a positive integer because e divides Q, Q/e is congruent to rQ mod D, and R=tD-rQ. For sufficiently large ell, n<t: indeed n/t=(Q/e+R)/(rQ+R)<1 for e>1. Both Q and Q+h are blue, the latter by h>=e>P-b and Q+h<=Q+R k=O_A(k)<N. Direct substitution yields

    (t-n)/Q+n/(Q+h)=t/Q - n h/(Q(Q+h))
                 =t/Q - R/(DQ)=r/D.

This completes the residual witness into an old blue U_ell solution, contradiction. Thus such a divisor rules out b as an obstruction, including when q_b>=C. This is an exact constructive test, valid for nonintegral C.

The line's valid k form an arithmetic progression modulo D/gcd(b,D) (or the line is empty), by gcd(r,D)=1. Primes e in the reduced class r^{-1} mod D exceeding any fixed constant are coprime to this progression modulus. By the classical Dirichlet prime reciprocal divergence theorem, sum_{e prime, e=r^{-1} mod D}1/e diverges. For any finite set of these primes, CRT gives relative density product_e(1-1/e) of k on the progression divisible by none of them. As the finite set increases this upper bound tends to zero. Consequently along every obstructing line the integers k that fail the divisor condition have relative natural density zero. The union of the finitely many lines is the full possible exceptional set for fixed A, and if several lines coincide use the finite union of their density-zero failures (if distinct nonparallel lines intersect, only finitely many points are involved). Thus the canonical exact value holds off those lines for large ell and has relative density one on every line. This proves result 4 for all fixed A without any computed C table or universal rounding conjecture.

## Subsequent strengthening

The [uniform subpower localization and extended ratio theorem](uniform-subpower-localization-agent22.md) proves a uniform upper bound for even unbounded k/ell and extends the exact CRT table through b=104. The eventual fixed-ratio divisibility region is now A<173835522621645335983444012113773760/7303199 (~2.38e28); this supersedes the earlier numerical bound while retaining the two-block criterion and rational critical-line conclusions above.

## Remaining frontier

The two-block criterion is not proved for every endpoint; the large-ratio numerical theorem is eventual in ell and does not settle all finite ell or unbounded k/ell. The density theorem allows infinitely many exceptions, so is not a divisibility proof for all bounded ratios. The new exact reciprocal systems identify the remaining arithmetic problem without imposing nonexistent integer gaps. Continue structural rounding and finite-arity reductions rather than claiming P5.2 complete.
