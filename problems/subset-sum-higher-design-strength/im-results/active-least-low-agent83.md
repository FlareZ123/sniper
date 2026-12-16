# Complete mixed cyclic even-size classification with the least prime active

Agent 83, 2026-12-11. Author-level companion to the two-deletion singleton classification. No new original-problem count; independent review and external priority remain open.

## Theorem

Let m be odd with at least two distinct prime divisors and at least three prime factors counted with multiplicity. Let p be its least prime divisor. In C_(2m), delete 0 and an odd element a with p not dividing a. For every even reduced size 4<=k<m-1 and every target x, the forced-point singleton incidences of k-subsets with sum x are nonconstant.

Consequently, for nongenerating a as well as generating a, at even reduced sizes 4<=k<=m-1, the constant-replication cases are precisely the centered middle designs k=m-1, 2x=m-a (mod 2m); these are positive by [A87](all-odd-mixed-middle-agent87.md). This completes the least-active-prime family, without any restriction on the other prime factors, exponents, or target. The mixed semiprime case (including its single small exceptional profile) and prime-power case were classified separately, and are not within this theorem's hypotheses. Odd sizes, k=2, noncyclic groups, and directions divisible by the least prime are not resolved here.

The preceding [active-prime theorem](active-prime-mixed-agent83.md) handles k<p, k>=4p+2, and the complete finite quotient g=m/p<81. The [generating theorem](primitive-mixed-complete-agent83.md) handles a unit. Thus assume p<=k<=4p, g>=max(81,p^2), and some inactive prime q divides gcd(a,m). Since p is active, q>=p+2. The preceding theorem handles q>k; we may take q<=k. The new argument below is analytic and uses no extra finite group-order sieve.

## 1. Sparse full fibers and low-degree corrections

Use the raw counts D_f(j,x,y) from the [preceding theorem](active-prime-mixed-agent83.md), Section 1. Normalize the p-primary projection of a to 1 by an automorphism, without changing its other primary coordinates. Write T=x mod p after this normalization and

    P_j(u) = #{(r,i): 1<=r<=j, 0<=i<=j-r, r*u+i=T mod p}.

Write Q_j(u,e) for D_(2p)(j,x,y) with y mod p=u and y mod 2=e. Both P_j and Q_j are zero for j<=0. Let R(y)=D_(2m)(k,x,y).

Choose a fixed spectator (all odd primary coordinates other than p) as follows. If q divides x, choose y mod q nonzero. Then any raw event requires q|r, and both parities of every p-primary point in the spectator are allowed. If q does not divide x, choose y mod q=0. Then no raw event is possible. In this latter case we can still arrange allowed points of both parities for every u mod p, with the same spectator: if q has exponent >=2, choose a lift mod q^E different from both hole projections (there are at least q choices); if another distinct prime besides p,q divides m, choose its coordinate different from both hole projections; if neither applies, m=p^A*q with A>=2, and choose for each u a p-primary lift avoiding both hole projections (at least p choices). The same lift can be used for both parities. The condition Omega(m)>=3 is essential to this simple hole avoidance.

For fixed parity and spectator, changing the p-primary point changes each eligible r's i-count by at most one (the congruence lemma in the preceding theorem). Hence for all such points y,w,

    |R(y)-R(w)| <= floor(k/q) <= 3.                     (1)

If q does not divide x the difference is zero. Also |P_j(u)-P_j(v)|<=j and |Q_j(u,e)-Q_j(v,e)|<=j, by the same elementary interval-count observation, since a is a unit mod p and 2p.

All numerator corrections affecting variation in the p-coordinate have order divisible by p. Since k<=4p, no order involving p and a distinct odd prime occurs (pq>4p). The only possible orders are p,2p, and 9 in the special case p=3, 9|m, k=10 or 12. For p>=5, p^2>4p. For p=3, higher multiples of 9 and all other mixed orders exceed k. Order-p terms, divided by n=2m, have nonconstant part

    sum_{h>=1, hp<k} (-1)^h binom(2g,h)/(2g) * P_(k-hp)(u).

Indeed the order-p Ramanujan sum is pD_p-D_1 and D_1 is constant. The order-2p term, present only for k>2p, has nonconstant part

    -Q_(k-2p)(u,e) + (1/2)P_(k-2p)(u).

The omitted terms depend on y at most through parity. The possible order-9 correction has nonconstant part -D_9(k-9,x,y)+(1/3)P_(k-9)(u), whose difference between two p-primary points is <=(4/3)(k-9)<=4. These identities follow immediately from the exact numerator expansion, and do not assume that x is in the subgroup of a. All other corrections are independent of the p-primary point, though possibly parity-dependent.

Uniformity therefore implies that the expressions below are constant across the chosen p-fiber at each parity, with a possibly different constant for each parity. We use both parities only where explicitly stated.

## 2. A small triangular lemma

For odd b with 1<=b<=p, P_b cannot be constant on all u mod p. If b<p, each r=1,...,b is a unit, so summing over u gives b(b+1)/2. This is not divisible by p: b is positive and b+1 cannot equal p because b is odd. If b=p and T!=0, P_p(0)=p-T and P_p(1)=T are unequal. If T=0, both endpoints give p, but u=1/2 gives (p+1)/2: the congruence r+2i=0 mod p forces r+2i=p in its range 1,...,2p-1, so precisely the positive odd r<=p qualify. This proves nonconstancy. For even b with 2<=b<=p-1, constancy implies b=p-1 by the same sum divisibility; then equality of endpoints p-1-T and T implies T=(p-1)/2.

## 3. First band p<k<=2p

Write k=p+b, b odd, 1<=b<=p. The only p-dependent correction is -P_b(u), so R(y)-P_b(u) is constant at fixed parity and spectator.

In this band all corrections are parity-independent when only the parity coordinate changes. All odd-order terms ignore parity; the only possible even character order below k is 2. At every residual j=k-2h even, D_2(j,x,y) has equal values at both parities of y: for each odd r the i interval has even length j-r+1, so the two residue counts agree, and for even r there is no change. Uniformity thus gives R(y_0)=R(y_1) for the two allowed parities of each selected odd coordinate.

If q divides x, the chosen nonzero q coordinate permits only r=q, because k<2q. Its i interval length k-q+1<p; the p congruence permits at most one i. Since r=q is odd, this event can belong to only one parity. Equal raw counts imply both counts zero. If q does not divide x the raw counts already vanish. Thus P_b must be constant across all u, contrary to Section 2.

## 4. Second band 2p<k<3p

Write k=2p+b, b even, 2<=b<=p-1. The exact combined p,2p expression is

    R(y) - P_(p+b)(u) + g*P_b(u) - Q_b(u,e).             (2)

Here binom(2g,2)/(2g)+1/2=g. There is no order 9 (p=3 gives k=8). Taking a difference and using (1) with floor(k/q)<=2 shows

    g*|P_b(u)-P_b(v)| <= (p+b)+b+2 <= 3p < g.

The strict last inequality follows from g>=max(81,p^2). Hence P_b is constant. Section 2 forces b=p-1 and T=(p-1)/2. We now eliminate this weak profile, k=3p-1, for every p, including 3 and 5.

For odd-coordinate points z, put S_R(z)=R(y_0)-R(y_1), and S_Q(u)=Q_b(u,0)-Q_b(u,1), using their two parities. Subtract the uniformity equations at the two parities, then take a difference between two p-primary points with the same spectator. All other-order contributions cancel, as do the P terms in (2). Thus S_R(z)-S_Q(u) is constant across the selected p-fiber. For u=0, each odd r<=T contributes the sign (-1)^(T-x), and no other odd r contributes. At u=1, precisely those same r contribute with opposite sign, since i=T-r (no wrap solution fits). Even r cancel. Consequently

    |S_Q(0)-S_Q(1)| = 2*ceil(T/2) >= 2.                 (3)

If q does not divide x, the raw counts vanish, immediately contradicting (3). Suppose q divides x. On every spectator with nonzero q-coordinate, only r=q,2q are possible, and 2q cancels in the signed difference. For r=q, the interval length k-q+1<2p, so at most two i are possible mod p. If there are two, their difference is p, so their parities are opposite and their signed contributions cancel if both satisfy all the other congruences. Thus |S_R(z)|<=1 at every such point.

We can choose a spectator and a p-primary point z with u=0 where there is *no* r=q event. At u=0 the possible i are fixed by i=T mod p and the length bound, at most two integers, independent of all spectator coordinates. The equation q*z+i*a=x then gives the following three possibilities for an extra prime factor, at least one of which exists by Omega(m)>=3:

* q^E divides m with E>=2: for each i the equation in the q-primary coordinate prescribes at most one residue modulo q^(E-1). Choose a q-coordinate with nonzero reduction mod q avoiding these at most two residues; q>=5 gives at least four nonzero residues already modulo q.
* A distinct prime d other than p,q divides m: q is a unit in the d-primary component, so each i prescribes at most one d-coordinate. There are at least d>=5 choices; choose a different coordinate and keep the q-coordinate nonzero.
* p^A divides m with A>=2: q is a unit in the p-primary component, so each i prescribes at most one lift of u=0. There are p^(A-1)>=p>=3 such lifts; choose an uncovered one, with any nonzero q-coordinate.

In each case the selected z has S_R(z)=0. Keep its spectator fixed, take any point with u=1, and use the bound |S_R|<=1. This contradicts (3). Both parities are allowed since the q-coordinate is nonzero. This is the precise extra-factor argument which does not apply to the known semiprime exception.

## 5. Third band 3p<k<=4p

Write k=3p+b, b odd, 1<=b<=p. The combined expression is

    R(y) - P_(2p+b)(u) + g*P_(p+b)(u) - Q_(p+b)(u,e)
         - c_g*P_b(u) + E(y),                          (4)
    c_g=(2g-1)(g-1)/3,

where E=0 except for the order-9 correction described in Section 1. Its difference is at most 4. Taking differences in (4), the interval bounds and (1) imply

    c_g*|P_b(u)-P_b(v)| <= 2gp+5p+7 < c_g.

Indeed the three nonleading triangle terms contribute at most (2p+b)+g*(p+b)+(p+b)<=5p+2gp; the raw and possible order-9 terms contribute <=3+4. For the strict inequality, g>=max(81,p^2) implies g>=5p (p=3 uses 81). Thus 5gp<=g^2 and 3g<=gp; expanding gives

    (2g-1)(g-1) - 3*(2gp+5p+7)
      = 2g^2-6gp-3g-15p-20
      >= 4gp-3g-15p-20 >= 6g-20 >0.

We used 15p<=3g. Therefore P_b is constant, impossible by Section 2. The three bands exhaust the entire residual low interval, since k even and p odd exclude the boundaries k=p,3p. This proves the theorem.

## Reproduction and scope

[Lean arithmetic](../sims/ActiveLeastLow83.lean) kernel-checks both strict margins, the interval bounds, and the band length inequalities, with six named declarations and standard axioms only. [Exact diagnostic](../sims/check_active_least_low83.py) independently evaluates the character expansion for low quotients and compares all p-fiber differences to (2), (4), and the first-band identity, including p=3 with order 9 and nonunit directions. It also checks the endpoint signed identity directly. The proof is analytic; the diagnostics are not an order cutoff and do not constitute an independent review.
