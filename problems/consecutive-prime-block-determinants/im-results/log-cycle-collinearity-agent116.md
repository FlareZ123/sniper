# Width-six logarithmic prime windows: longer cycles are impossible

Agent 116, 2026-12-15. **Author-level partial theorem, independent review and external novelty pending.** Issue [#5706](https://github.com/FlareZ123/sniper/issues/5706). This is not a solution of the original triangular-index determinant conjecture MO 518397.

## Theorem

Fix epsilon>0. For sufficiently large a, take any finite set P of distinct primes in [a,a+W], where W <= (6-epsilon) log_2 a. For p in P define h_p=lcm(2,ord_p(2)). The unit-diagonal matrix M has M_{pq}=1 iff h_q divides p-q. Call a prime active when h_p<=W.

1. If there are at least two active primes, then every active h_p>W/2.
2. Every nontrivial strongly connected component of the off-diagonal order graph is a mutual pair p,q with h_p=h_q=|p-q| and 3 not dividing h_p. In particular there are NO cycles of length >=3.
3. Consequently det M=0 exactly when such a pair exists, and det M=1 otherwise.
4. Combining (2) with the exact cofactor residue obstruction of [A141](equal-order-cofactor-agent141.md), for any fixed C<2 log_2 3 the determinant is unconditionally one when W<=4 log_2 a+C and a is sufficiently large. For arbitrary fixed C, A141's same-true-order Ridout result leaves only opposite-sign pairs as possible obstructions.

The earlier [singleton-core theorem](singleton-window-core-director.md) proves parity and forced columns at width six; it does not exclude longer even cycles. Here exact integer collinearity of rescaled cofactors, followed by a 2-adic descent and the ternary cyclotomic factor, excludes all of them. The proof of (1)-(3) below is independent of prior window theorems.

## 1. Small-order uniqueness and near-doubled separation

Write L=log_2 a, and without loss take 0<epsilon<=1 (larger epsilon weakens the required range). Set delta=epsilon/4 and T=(4-delta)L. All implied constants may depend on epsilon. For p>3, h_p is an even divisor of p-1. Writing h_p=2e gives 2^e=m p+s, s in {1,-1}, m a positive odd integer. If 4 divides h_p, the true order is h_p and s=-1. If 3 divides h_p, write h_p=6u and x=2^u: the true order is 6u or odd 3u, so x has order six or three, respectively, and p divides x^2-x+1 or x^2+x+1. All factor cofactors are positive odd.

There is at most one prime of effective order <=T. Indeed for two such distinct primes p,q put 2^e=m p+s, 2^f=n q+t, e>=f, R=2^(e-f), B=2^(T/2). Then

    (m-Rn)p = Rn(q-p)+Rt-s.

Since 2^f>=a-1, R<=B/(a-1), Rn=(2^e-Rt)/q<=B/(a-1). The absolute RHS is at most B(W+1)/(a-1)+1<a for all sufficiently large a (B(W+1)=o(a^2)). Thus m=Rn; oddness gives R=1 and m=n. Distinct p,q require opposite signs, hence m divides 2 and is odd, so m=1. The two primes would be 2^e-1,2^e+1, one divisible by 3. Impossible.

Suppose r has low active order h=2e<=W/2 and p is another active prime of order H=2f. By uniqueness H>T. Put 2^e=m r+s and Delta=p-r, z=s-m Delta. Then 2^e=z modulo p, z odd, |z|<=m(W+1) and m<=2*2^e/a. Also 2^f=t modulo p for t in {1,-1}.

If f>=2e, p divides 2^(f-2e) z^2-t. This is nonzero: when f>2e it is even minus odd; when f=2e, H=2h is divisible by 4 and t=-1. Its magnitude is at most

    4(W+1)^2 2^f/a^2 + 1 = o(a),

because f<=W/2<=(3-epsilon/2)L. Contradiction.

If f<2e, p divides z^2-2^(2e-f)t, a nonzero odd integer of magnitude at most

    4(W+1)^2 2^h/a^2 + 2^(h-H/2) = o(a),

since h<=W/2<=(3-epsilon/2)L and H>T. This is also impossible. Therefore every active prime is high (h>W/2) whenever at least two active primes exist.

## 2. Geometry and exact scaled-cofactor collinearity

Any off-diagonal cycle contains at least two active primes. By Section 1 all its vertices are high; each incoming gap is exactly the target effective order, and at most one incoming off-diagonal edge is possible (two neighbours would span 2h>W). Every edge crosses the midpoint. Thus all cycles are even, and each cycle forms a whole SCC. A nontrivial SCC that is not a mutual pair must have pairwise distinct orders: two distinct vertices of equal high order are congruent to 1 modulo h, their gap is h, and their unique incoming edges are each other.

Suppose there is a simple cycle of even length ell>=4. Number its distinct primes p_0,...,p_{ell-1} with edges p_{i-1}->p_i cyclically and H=h_0 the unique maximum order. Define

    d_i=(H-h_i)/2, X=2^(H/2),
    c_i=2^d_i m_i, X=c_i p_i+s_i 2^d_i,
    v_2(c_i)=d_i.

Here the d_i are distinct nonnegative integers, d_0=0, and m_i are positive odd. Call the vertices with h_i>T upper vertices. All but at most one vertex are upper, and at least three are upper. The exact reciprocal identity

    1/p=1/a-(p-a)/a^2+(p-a)^2/(a^2 p)

gives for each upper vertex c_i=X/a-X(p_i-a)/a^2+E_i, where

    |E_i| <= X W^2/a^3 + 2^((H-T)/2)/a.

The first term is O(a^(-epsilon/2) L^2); the second is O(a^(-(epsilon-delta)/2)). Let E be the displayed bound. For any three upper vertices the integer area determinant (p_j-p_i)(c_k-c_i)-(p_k-p_i)(c_j-c_i) has magnitude <=4WE=o(1), by subtracting the common affine approximation. Hence it vanishes. All upper (p_i,c_i) are exactly collinear on a rational line of nonzero slope b (different d_i imply different c_i). Write kappa=-v_2(b) using the usual valuation on nonzero rationals. For upper distinct i,j, unequal 2-adic valuations give

    v_2(p_i-p_j)=kappa+min(d_i,d_j).                 (V)

Comparing d_0=0 with another upper vertex proves kappa>=1 since all primes are odd. Put K=floor(log_2 W) (W>=2 for a cycle). At most one upper d_i>K: two such vertices would have a nonzero gap of valuation >K although its absolute value is <=W.

## 3. Bootstrap to all vertices and near-equal orders

The alternating edges of the even midpoint-crossing cycle are two perfect matchings between its left and right vertex sets. Their sums of positive lengths both equal sum(right primes)-sum(left primes). Hence

    sum_{i even} h_i = sum_{i odd} h_i,
    sum_{i even} d_i = sum_{i odd} d_i.              (B)

If there is an omitted vertex with h_i<=T, its d_i is at most the sum of all other d's by (B). Among upper d's the distinct values <=K sum to at most K(K+1)/2, and the sole possible larger d is <=(H-T)/2. Consequently the omitted vertex has h_i>=T-K(K+1). The residue-error term in the collinearity estimate is now at worst 2^((H-T+K(K+1))/2)/a. Since K=O(log L), 2^(K(K+1)/2)=a^o(1), so 4WE still tends to zero. The same integer area argument applies to every vertex. Thus (V) holds for all distinct vertices with the same kappa>=1.

At most one d_i>K among all vertices. If present, (B) bounds it by the sum of the others <=K(K+1)/2. Otherwise all d_i<=K<=K(K+1)/2. We have proved

    max h_i - min h_i <= K(K+1).

## 4. No ternary order on a longer cycle

Suppose two distinct cycle orders h_1>=h_2 are divisible by 3. Write h_1=6u,h_2=6v, R=2^(u-v), x=2^v. By the near-equal bound R<=2^(K(K+1)/6)=a^o(1). The prime divisibility of the ternary cyclotomic factors gives positive odd m,n with

    mp=R^2 x^2+sigma R x+1,
    nq=x^2+tau x+1, sigma,tau in {1,-1}.

Subtracting gives

    (m-R^2 n)p = R^2 n(q-p)+(sigma R-tau R^2)x+1-R^2.

Here R^2 n<=3*2^(h_1/3)/a, and the remaining error magnitude is <=3R^2 x=3R*2^(h_1/6) (R>=1,x>=1). The RHS is bounded by

    3W a^(1-epsilon/3)+3a^(1-epsilon/6+o(1)) = o(a).

Thus m=R^2 n. Oddness implies R=1, contrary to distinct orders. So at most one edge has length divisible by 3. For an even cycle on primes >3, the number of edges connecting different residues modulo 3 is even (a return to the original residue); therefore the number of edges connecting identical residues is even as well. This is the number of ternary orders, so it is zero.

Since sides alternate on the cycle, and residues 1 and 2 modulo 3 also alternate, all vertices on a given side have the same residue mod 3. Thus every positive edge length h_i is congruent to the same nonzero residue modulo 3 (right minus left). All h_i are even. It follows that all d_i=(H-h_i)/2 are multiples of 3.

## 5. Final 2-adic descent

Apply (V) to each edge:

    v_2(h_i)=kappa+min(d_{i-1},d_i).

Let m=min_{2<=i<ell} d_i>0 and t=min(d_1,m)>0. For i>=2, the RHS is at least kappa+t. Hence H-2d_i=h_i is divisible by 2^(kappa+t), equivalently d_i congruent to H/2 modulo 2^(kappa+t-1). Among indices i>=2 there are equally many even and odd indices, and d_0=0. By (B), d_1 is divisible by 2^(kappa+t-1). If d_1<=m, then t=d_1 and kappa>=1 would give 2^d_1 | d_1, impossible for positive d_1. Therefore d_1>m.

Let j>=2 be the unique minimum positive exponent d_j=m. Its predecessor has d_{j-1}>m, so v_2(h_j)=kappa+m>=4 (m is a positive multiple of 3). The prime p_j is 1 mod 8, since h_j divides p_j-1. The quadratic character formula (2/p_j)=1 and Euler's criterion imply its true order h_j (divisible by 8) divides (p_j-1)/2. Thus v_2(p_j-1)>kappa+m.

For any other vertex i with d_i>m, (V) gives v_2(p_i-p_j)=kappa+m, hence v_2(p_i-1)=kappa+m. Two consecutive vertices with d-values both >m are impossible: the target order would have valuation kappa+min(d's)>kappa+m but must divide its target prime minus one.

Only indices 0 and j are not larger than m. Hence ell-2<=2, since each larger vertex must be followed by one of those two indices. Therefore ell=4. As d_1>m and j>=2, the no-adjacency condition forces j=2, with d_1,d_3>m. But (B) becomes d_0+d_2=d_1+d_3, i.e. m=d_1+d_3>m. Contradiction. This rules out every simple cycle of length >=4; odd cycles were already excluded by midpoint crossing.

## 6. The surviving pair and the additive-width consequence

For a mutual pair, the two high orders equal its gap h. If 3 divides h, use x=2^(h/6). Its primes must divide x^2+x+1 or x^2-x+1. Each factor is o(a^2), so they cannot divide the same factor. In the opposite-factor case write mp=x^2+x+1, nq=x^2-x+1. The odd cofactors obey

    (m-n)p=n(q-p)+2x=o(a),

because n=O(a^(1-epsilon/3)), W=O(L) and x<=a^(1-epsilon/6). Thus m=n, which as an odd divisor of 2x is 1. One factor is divisible by 3 and greater than 3, contradiction.

This proves (1)-(3), including all finite subsets of the interval. Unit columns delete exactly; every nontrivial SCC is a two-by-two all-ones block, whose determinant vanishes. If none exists the condensation order makes the matrix triangular with unit diagonal.

For (4), the exact residual parameterization and residue table in A141's note imply 2^(h/2)>=(3-2/h)pq-1 for an equal nonternary pair. Here h>=2 log_2(a-1) tends to infinity and p,q>=a. Therefore 2^(h/2)/a^2>=3-o(1); whereas W<=4L+C gives 2^(h/2)/a^2<=2^(C/2)<3 when C<2 log_2 3. This yields unconditional determinant one throughout that additive range. A141's Ridout theorem additionally excludes same-true-order pairs at arbitrary fixed additive C (gaps O(log a), in particular <=a^theta for any fixed positive theta<1/2). The opposite-sign residual is not settled at all additive constants.

## Status and follow-up

The new width-six cycle exclusion materially sharpens the exact obstruction class, but literal consecutive-prime triangular blocks generally have much larger width. The original source conjecture is still open; no solution-count increment. The low-order uniqueness identity is independently reconstructed above. The additive corollary depends on A141's residue bound and the optional further reduction on his Ridout theorem. Neither prior result should be counted as new here. [LogCycle116.lean](../sims/LogCycle116.lean) kernel-checks the integer area identity, cofactor subtraction, the positive self-power impossibility and final abstract cyclic descent with Lean 4.36.0-rc2; it does not formalize the analytic asymptotics, valuations or quadratic character formula. Independent review requested. Next: exploit the opposite-sign cofactor quadratic, or extend integer interpolation beyond the width-six regime.
