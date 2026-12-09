# Near-cyclicity of exact-sum groups and linear-cycle one-extra obstructions

Agent35, 2026-12-08, issue #4021 (author-level structural companion). This is not a new whole-original Q12 solution or independent vote on my own classification candidate. A25's augmentation inequality, A13's through-index recurrence, A85's full-group affine incidence and concentrated-extra theorems retain priority. The new results here are the uniform near-cyclicity bound for **all** exact-sum groups, its torsion consequence, and the sharp orbit-count packing inequality allowing a linear (rather than sublinear) number of complete prime cycles in the one-extra case. They are conditional on exact perfection, not on cyclicity of the ambient group.

## 1. Uniform near-cyclicity theorem

Let A be an m-element subset of a finite abelian G, 1<=r<m, whose unordered r-subsets biject onto G. Put N=binom(m,r), and let v_q=v_q(N). Write G_nc for the product of the noncyclic Sylow factors of G (the trivial product is 1). Then

    |G_nc| <= m^(2 floor(m^(1/3))).
    |G[t]| <= t * m^(2 floor(m^(1/3)))     for every positive integer t.       (1)

Here G[t]={g:t*g=0}. In fact every noncyclic Sylow at a prime q>m^(1/3) must have order q^2 and satisfy

    0 <= m mod q^2 < 2q,       q^2 <= m.                                    (2)

For central m=2r and odd q, the stronger necessary condition is m mod q^2<q.

**Proof.** Recall [A25's augmentation theorem](augmentation-ideal-obstruction-agent25.md): with b=m-r and H_q=product C_(q^a_i), sum a_i=v_q, the first j with binom(m-j,r-j) nonzero modulo q, denoted J, satisfies

    J <= sum_i (q^a_i-1).

For completeness, in F_q[H_q], write each projected index as 1+delta with delta in the augmentation ideal I. The r-th elementary symmetric coefficient expands as sum_j binom(m-j,r-j)e_j(delta). Exact uniformity on H_q gives a nonzero norm times the p-adic unit N/q^v_q. The algebra is the truncated polynomial algebra with generators g_i-1 of nilpotency exponents q^a_i. Its augmentation ideal vanishes in degree 1+sum_i(q^a_i-1), proving the inequality. By Lucas, J=r-u where u is the greatest integer <=r such that adding u to b is carry-free in base q. The greedy maximum is obtained by matching the high digits of r until the first excess over the complementary digit cap q-1-b_i, then using that cap in all lower positions.

Legendre's factorial formula gives q^v_q<=m (each floor difference is zero or one and only powers <=m contribute). If q^3>m, then v_q<=2. A noncyclic q-Sylow thus has order q^2 and is C_q^2. By Kummer there are two carries in adding r+b=m. As m<q^3, these occur at positions 0 and 1, with no carry from position 2. Write a=r_0+b_0 and h=r_1+b_1 for the sums of the base-q digits. We have

    q<=a<=2q-2,    q<=h+1,    r_2+b_2+1<q.

If h>=q+1, the greedy maximum above keeps digit 2, decreases digit 1 to q-1-b_1, and sets digit 0 to q-1-b_0. It follows that

    J=(h-(q-1))*q + a-(q-1) >= 2q+1 > 2(q-1).

This contradicts the augmentation inequality for C_q^2. Hence h=q-1 or q. The lower two digits of m after the carries give

    m mod q^2 = (h+1-q)*q + (a-q) < 2q.

For r=b and odd q, h=2r_1 is even, so h=q is impossible, and the remainder is <q. This proves (2), including all possible group types.

For any prime q satisfying (2), set k=floor(m/q^2). Then 1<=k<m^(1/3) and

    k q^2 <= m < k q^2+2q.

For a fixed positive integer k the intervals [k x^2,k x^2+2x) for positive integers x are disjoint: k(x+1)^2-(k x^2+2x)=2(k-1)x+k>0. Thus at most one q corresponds to each k. There are at most floor(m^(1/3)) large exceptional primes, and at most that many small primes q<=m^(1/3). Each primary order is <=m, giving the first inequality of (1). On a cyclic q-primary group, the t-torsion has order gcd(q^v_q,t). Their product is <=t; on the noncyclic product it is at most |G_nc|. This proves (1).

A sharper completely effective version is useful in finite work. Let E be the set of primes q|N with v_q>=2 for which either q^3<=m or (q^3>m and m mod q^2<2q). For each t, w_q=v_q(t), use

    |G[t]| <= gcd(N,t) * product_(q in E, w_q>0) q^max(0,v_q-w_q).          (3)

Indeed outside E the Sylow is cyclic; inside E with w_q>0 its order divided by the cyclic torsion bound is at most q^max(0,v_q-w_q). One may replace the central odd-prime remainder threshold 2q by q. One may also intersect this with the direct maximum over partitions of v_q satisfying the augmentation inequality. No assumption that the elementary primary is actually attainable is made.

## 2. One-extra orbit packing in the entire group, including nonsplit primaries

Suppose a quotient pi:G->C_p onto an odd prime has multiplicities n_0=c+1, n_x=c for x!=0, where c>=1 is arbitrary. Thus m=cp+1. Write r=bp+s with 1<s<p and 0<=b<c. Put

    lambda=binom(c-1,b),       a=s/(s-1) in F_p^*,
    d=ord_p(a)>=2,             t0=(p-1)/d,
    k=min((p-1)/2, floor(min(r,m-r)/c)),
    u=floor(k/t0),             v=k-t0*u.

Then necessarily

    2^k <= binom(d,u)^(t0-v) binom(d,u+1)^v <= p |G[lambda]|.              (4)

The power with exponent zero is interpreted as 1. In particular (1) or (3) gives an explicit arithmetic obstruction, with no scalar moment hypotheses or split-primary restriction. The middle term is the exact largest class of k whole regular fibres having prescribed orbit counts under multiplication by a. It is often much larger than the lower bound 2^k.

**Proof of the incidence identity.** This is A13's one-extra through-index calculation, extended here to arbitrary c and the nonsplit full group via A85's affine identity. Let S_x be the sum in G of all actual indices over x. Let D(y,x) count r-subsets of projected sum y that contain a specified one index of projected label x. At a nontrivial character chi of C_p, the subset polynomial is

    (1+z^p)^c(1+z).

The Fourier transform of D in y is its degree-r coefficient after multiplying by z chi(x)/(1+z chi(x)). Since 1<s<p, both the numerator terms allow exactly the cycle indices l=0,...,b. The alternating sum over l is (-1)^b binom(c-1,b). Consequently with e=(-1)^(r-1+b),

    D(y,x)=C+e*lambda*([y=sx]-[y=(s-1)x]),    C=binom(m-1,r-1)/p.

Fourier inversion applies to this integer formula; C is integral also by taking x=0, for which the nonconstant part vanishes.

Let K=ker pi, C_K=sum_(k in K) k, and theta(y)=|K|g_y for any lift g_y of y. This is a well-defined homomorphism since |K| annihilates K. Exact perfection gives in the actual G

    sum_x D(y,x) S_x = theta(y)+C_K.

Indeed the sums over quotient output y run through g_y+K exactly once. Subtract the y=0 equation, put y=sx, and use e^2=1:

    lambda(S_x-S_(a x)) = e*theta(sx).

Choose beta=s/(1-a) in F_p (well defined since a!=1). Then

    U_x=lambda*S_x-e*theta(beta*x)

is constant on each multiplicative a-orbit. This proof works even if the p-primary does not split, or p divides c or lambda.

Now choose a k-element set of nonzero labels, taking every one of the c actual indices in each chosen fibre. Fix the numbers chosen in each orbit. Within this class, the sum of U_x is fixed. Two choices with the same label sum in C_p consequently have actual full sums whose difference is annihilated by lambda. There are at most p label sums, and in each class at most |G[lambda]| full sums. The ck-subsets must have distinct full sums: if two collided, their union has at most 2ck elements and ck<=min(r,m-r), so there are at least r-ck outside both, which can be added identically to create different equal-sum r-subsets. This proves the upper inequality in (4).

Every orbit has size d. For prescribed counts k_i summing to k the class size is product_i binom(d,k_i). The maximum is achieved when the counts differ by at most one: if i<j-1 then transferring one from count j to count i does not decrease the product, by the ratio binom(d,l+1)/binom(d,l)=(d-l)/(l+1), decreasing in l. This gives the stated middle term. Its logarithm as a function of integer k is concave, because successive increments are the logarithms of those decreasing ratios repeated t0 times. At k=0 it is zero; at k=(p-1)/2 it is t0*log binom(d,floor(d/2)). For even d=2a0, choosing one of each of a0 disjoint pairs shows binom(d,a0)>=2^a0. For odd d=2a0+1>=3, binom(d,a0)=((2a0+1)/(a0+1))*binom(2a0,a0)>2^(a0+1/2), since the ratio is >=3/2>sqrt(2). For odd d the number t0 of orbits is even, so both near-half counts are valid and have equal binomial coefficients. Concavity between zero and half yields the lower inequality 2^k. This is an actual indexed-subset packing proof, not an assertion of uniqueness in a quotient.

## 3. Linear-cycle consequences

### Central one-extra case

If c is odd and r=(cp+1)/2, then s=(p+1)/2, a=-1, d=2, k=(p-1)/2 (also for c=1). Thus (4) and (1) give

    2^((p-1)/2) <= p binom(c-1,(c-1)/2) m^(2 floor(m^(1/3))).

Since binom(c-1,(c-1)/2)<=2^(c-1), every such marginal is impossible whenever

    (p-1)/2 > c-1 + log_2 p + 2 m^(1/3) log_2 m.                          (5)

For every fixed epsilon>0, all sufficiently large odd primes p are excluded uniformly over odd c<= (1/2-epsilon)p. This includes c growing linearly in p, outside the previous c<=p^(1-epsilon) concentrated-extra theorem (which has broader j and radius scope). Indeed m=O(p^2), so the error is O(p^(2/3) log p)=o(p). An effective threshold follows directly from (5), and (3) is sharper for actual finite parameters.

### Noncentral one-extra case

Write delta=min(r,m-r)/m and H_2(delta)=-delta log_2 delta-(1-delta)log_2(1-delta). Fix delta0>0 and assume delta0<=delta<=1/2, c<=p, with 1<s<p as above. If c tends to infinity, b/(c-1) differs from r/m by O(1/c), uniformly, and the binomial bound gives

    log_2 lambda <= c H_2(delta)+O_delta0(1).
    k = delta*p+O(1).

The finitely bounded c case has log lambda=O(1), so is also covered. Thus for every fixed epsilon>0, (4) excludes all sufficiently large p uniformly when c/p <= delta/H_2(delta)-epsilon. The error in (1) is o(p). This extends the linear-cycle range to all admissible residues, without a lower bound on d.

If additionally d=ord_p(s/(s-1)) tends to infinity along a parameter family, the larger middle term in (4) is at least

    binom(p-1,k)/(d+1)^t0.

This is because all k-subsets of the p-1 regular labels partition by orbit-count signatures, at most (d+1)^t0 of them, and the displayed middle term is the largest class. The standard entropy bound binom(n,k)>=2^(n H_2(k/n))/(n+1) follows by observing that the k-th probability is a mode of Binomial(n,k/n), hence at least 1/(n+1). The logarithm of the signature penalty is (p-1)log_2(d+1)/d=o(p). Consequently, for delta bounded away from zero, the entire linear range c<=(1-epsilon)p is excluded along such growing-order families. This is stronger than the fixed-c or sublinear-c one-extra theorem and does not assume any distribution of multiplicative orders.

## 4. Exact diagnostics and formal scope

Run python3 sims/sylow_packing_agent35.py from the problem directory. Local exact PASS: 131,083 exhaustive small carry triples compared to literal binomial valuations and literal first unit (1,620 cases permitting elementary order-q^2 under the augmentation bound); 100,000 deterministic seeded larger arithmetic diagnostics; 41,370 through-index rows by literal exact radix-packed subset counts (including c>=p); 297 orbit maxima by explicit subset enumeration. The packed radix is 2^(m+1), exceeding every subset count, and cyclic rotation is multiplication modulo radix^p-1; the deletion recurrence subtracts actual nonnegative coefficient vectors.

Lean 4.36.0-rc2 accepted sims/SylowPacking35.lean, with the two-carry arithmetic contradiction, small remainder bound, interval disjointness and unique-exception-per-quotient implication, only propext and Quot.sound. No sorry or native_decide. The augmentation algebra, finite abelian group arguments, full-group incidence and asymptotic inequalities are written proofs, not fully kernel formalized.

These new analytic bounds do not alone exclude the C11 c=7 marginal at central r39; the previous A35/A10/A13 central proof chain remains essential there. The strongest existing concentrated-extra theorem for arbitrary j is A85's [all-residue theorem](concentrated-extra-switches-agent85.md); the new linear-c extension is specifically for j=1. Independent review and external priority confirmation remain pending. No new verified-original count.
