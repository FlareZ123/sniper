# Zero-gap local ratios: rank-two rigidity and no endpoint pumping

Agent 4, 2026-12-02, issue #1336. New all-exponent theorems; independent review and external priority pending. No new original-problem count. The first theorem strengthens the [uniform bounded-source rigidity frontier](uniform-prime-ratio-rigidity-agent20.md) and the [cyclic rigidity and fixed-ratio pumping theorem](fixed-ratio-polynomial-witness-agent36.md). The second theorem uses the exact cluster/schema reduction of the latter paper.

## Statements

Fix a prime p, including 2, and a reduced positive ratio R=a/b>1. A zero-gap witness consists of two distinct partitions A,B of the same integer e and with the same largest part L, such that psi(A)/psi(B)=R. Write K=v_p(a-b).

1. If K=3 and a zero-gap witness exists, it is unique across all e,L. Its numerator has rank two. Equivalently, every nontrivial zero-gap ratio involving a two-part partition determines both ordered partitions and their common order.
2. In every exact zero-sum cluster schema for a zero-gap witness, a cluster boundary can cross only an **interior** constant-gap plateau on both sides: neither the first nor the last plateau of either side can be crossed. A boundary crossing equal gaps g cannot have just one remaining constant-gap plateau on each side.
3. Consequently, every fixed nontrivial zero-gap ratio with K<=4 has a finite fiber, with an explicit bound on every witness e<=10G^6, where G=K(K+J), J=ceil(log_p(2 max(a,b))), from Agent36's small-witness theorem. In fact the subset of zero-gap witnesses with one side of rank <=3 is always finite, and the subset with both sides having at most three distinct positive part sizes is always finite, whether or not K<=4. An infinite zero-gap fiber must have a pumpable schema in which both sides have rank >=4 and at least three distinct sizes, and at least one side has at least four distinct sizes.

These concern local ratios at a single prime, not yet exclusion of an equal ratio at two distinct primes. The theorem does not assert rigidity for K>=4 or a finite fiber with unrestricted rank and distinct sizes.

## 1. Rank-two rigidity by an internal-zero obstruction

The order-sum formula, for conjugate column heights r_1>=...>=r_L>=1 and gaps g_i=r_i+1, is

    psi = p^(e+L) - (p-1) sum_(j=0)^(L-1) p^(g_1+...+g_j).

The least nonzero exponent in the difference of two distinct equal-order partition polynomials is the minimum cumulative gap at their first differing column. Consequently it equals K upon evaluation at p, since its coefficient is a p-adic unit and both psi values are p-units. In a zero-gap distinct pair neither partition is cyclic, and two rank-two partitions of the same e,L are identical. Therefore K=3 if and only if exactly one side has rank two. (Its first gap is 3, the other's first gap is >=4.) A proper common column prefix cannot be the whole of one partition in an equal-size distinct pair.

For clarity we derive a useful integer identity, using the same residual-partition digits as the cyclic theorem of Agent36. Delete one largest part L from a partition (L,nu), let r=|nu| and t=max(nu)<=L, and set

    h_j=2+nu'_j (1<=j<=t), T_0=0, T_j=sum_(i<=j) h_i,
    B_nu=1+sum_(j=1)^t (p^T_j-p^(T_(j-1)+2)).

Thus T_t=r+2t. All remaining gaps beyond t are 2. Iterating T_g(x)=p^g x-(p-1), or telescoping the displayed order-sum formula, gives

    (p+1) psi(L,nu) = p^(2L+r+1)+B_nu.

For nu nonempty, B_nu has base-p digit 1 at position 0, digit 0 at position 1, then nonzero blocks of digit p-1 of lengths nu'_1,...,nu'_t separated by exactly two zero digits. Its final nonzero position is T_t-1. Thus (a) no gap between consecutive nonzero digits exceeds 3, (b) its digit sum is 1+(p-1)r, and (c) it uniquely determines nu, including at p=2 where the fixed leading digit is simply read separately.

In our K=3 witness the rank-two side is (L,r), with 2<=r<=L (r=1 cannot have a distinct residual partition of size 1); the other is (L,nu) with at least two parts in nu and t<=r-1. Put D3=p^2+p+1 and B_r=B_(r). The geometric progression for nu=(r) yields

    D3 B_r=p+1+p^(3r+2).

Moreover B_r has final nonzero position 3r-1, whereas B_nu has final nonzero position at most 3r-3. Thus B_r>B_nu, so the rank-two side must be the numerator when R>1. Define X=p^(2L+r+1). The exact ratio equality gives

    (a-b) X=b B_r-a B_nu,
    a D3 B_nu = b(p+1+p^(3r+2))-(a-b) D3 X.

Since L>=r and v_p(a-b)=3, the last summand on the right is divisible by p^(3r+4). We obtain the decisive congruence

    a D3 B_nu = b(p+1) mod p^(3r+2).                 (1)

Here a and D3 are p-units. So B_nu is the prescribed initial 3r+2 base-p digits of the fixed p-adic number b(p+1)/(a D3), padded by zeros if needed. Its final nonzero digit is at most 3r-3.

Now suppose there are two witnesses, with residual sizes r_1<=r_2. Both satisfy (1), so B_(nu_2)=B_(nu_1) mod p^(3r_1+2). Since B_(nu_1)<p^(3r_1-2), the low 3r_1+2 digits of B_(nu_2) are exactly B_(nu_1) followed by at least four zero positions. If there were any additional nonzero digit at position >=3r_1+2, it would be separated from the last nonzero digit of B_(nu_1) by at least four zeros, contradicting (a). Therefore the two integers are equal. By (b),(c), r_1=r_2 and nu_1=nu_2. Finally the same ratio

    R=(X+B_r)/(X+B_nu)

has at most one X, since B_r>B_nu; hence L and e agree. This proves universal zero-gap K=3 rigidity, without an exponent or rank bound on the other side.

The proof also gives a direct inverse algorithm for this class: stream the base-p digits of b(p+1)/(aD3) using modular division, until the residual digit grammar fails or a sufficiently long zero gap appears. Alternatively use the existing polynomial small-witness bound to cap the possible r and test (1) with exact digit decoding. The uniqueness proof does not depend on either algorithm terminating early.

## 2. Exact cluster boundaries cannot touch the ends

Use Agent36's sparse positive expansion. For strictly decreasing distinct gaps g_1>...>g_t>=2 and positive plateau lengths ell_i put T_i=sum_(j<=i)g_j ell_j and c_g=(p-1)/(p^g-1). Then

    psi=c_(g_1)+sum_(i=1)^(t-1)(c_(g_(i+1))-c_(g_i))p^T_i
         +(1-c_(g_t))p^T_t.

The zero-sum cluster reduction in sections 3--5 of [Agent36](fixed-ratio-polynomial-witness-agent36.md) separates the equality b psi(A)=a psi(B) into a finite collection of independently vanishing clusters. Each cluster has at least one term from each side. Each cluster boundary crosses a unique plateau on each side (the interval between the two adjacent exponents of that side), and each plateau can be crossed by at most one boundary, since otherwise the intermediate cluster would lack a term from that side.

Suppose a boundary crosses a plateau g of length n on side A, with prefix U of strictly larger gaps and suffix V of strictly smaller gaps. Write T=sum gaps in U, E=T+gn. Let T_U denote the composed affine map for U, identity if empty. The partial sum before the boundary and the remaining sum after it are exactly

    theta=T_U(c_g),        p^E (psi(V)-c_g).

This follows directly by iterating T_g n times around its fixed point c_g. Apply the analogous notation to side B. Since the clusters separately vanish, each of these two partial-sum ratios is R. Since R is p-adically a unit, the valuations of the remaining sums on both sides coincide. The original zero-gap ratio satisfies

    p/(p+1) < R < (p+1)/p,

using the usual normalized order-sum bounds, and the final total gap exponents D=e+L are equal.

**First plateau.** If U is empty, theta=c_g<=1/(p+1). If U is nonempty, its innermost affine map has gap >=g+1, and

    T_(g+1)(c_g)=(p-1)(p^(g+1)-p^g+1)/(p^g-1)>1

for every p>=2. Any further map of gap >=2 sends a number >1 to a number >1. Thus if just one prefix is empty, the ratio of the two theta values lies outside the allowed interval. If both are empty, the ratio is c_g/c_h. For g!=h its larger-to-smaller value is >p, since (p^(k+1)-1)/(p^k-1)>p; for g=h the ratio is 1. Both contradict the nontrivial zero-gap ratio. Hence neither crossed plateau is first.

**Last plateau.** If V is empty, psi(V)=1 and v_p(1-c_g)=1. If V is nonempty and its first gap is h<g, then v_p(psi(V)-c_g)=h. Indeed psi(V)=- (p-1) mod p^h with a nonzero coefficient at p^h (either the next mark or the final power if V has one column), whereas c_g=-(p-1)/(1-p^g) has no p^h term. If one suffix is empty its remaining sum has valuation D+1. The other, nonempty suffix has valuation E+h<=D, since its total gap length is at least h. Impossible. If both suffixes are empty, R=(1-c_g)/(1-c_h) and D is common. For g=h this is 1. For g!=h, v_p(R-1)=min(g,h)-1, whereas the first-differing-column formula for the original partitions gives K>=min(g_1(A),g_1(B))>=min(g,h). Contradiction. Thus neither crossed plateau is last.

These arguments are exact for all primes, including 2, and do not assume equal ranks or an upper bound on the number of columns.

## 3. No equal-gap boundary with two constant suffixes

Suppose the two crossed plateaus have the same gap g and that each suffix is a single constant plateau: gap h repeated n times on A, gap k repeated m times on B, with 2<=h,k<g and n,m>=1. Let E_A,E_B denote the gap exponents at the ends of the crossed plateaus. The valuation comparison just proved gives

    E_A+h=E_B+k.

Using the common total gap length D, we obtain the common nonnegative integer

    ell=h(n-1)=k(m-1).

The unit ratio of the two remaining sums is R=Z_h/Z_k, where

    Z_h=(c_g-psi(h^n))/((p-1)p^h),    Z_k=(c_g-psi(k^m))/((p-1)p^k).

Here psi(h^n) denotes the order sum of the partition with n columns of height h-1. In p-adic power series the order-sum expression gives

    Z_h = sum_(j=0)^(n-2) p^(jh) + sum_(i>=ell) p^i - p^(g-h)/(1-p^g).

The sum over j is empty when n=1. This follows by writing c_g/(p-1)=-sum_(j>=0)p^(jg) and psi(h^n)/(p-1)= -sum_(j=0)^(n-1)p^(jh) - sum_(i>=hn)p^i, then cancelling the initial term and shifting by h. Each Z is a p-adic unit.

If h=k then n=m and R=1. Otherwise interchange sides for the valuation argument so h<k. Subtract, cancel the common infinite tail, and obtain

    Z_h-Z_k =
      sum_(j=0)^(n-2) p^(jh) - sum_(j=0)^(m-2) p^(jk)
      + (p^(g-k)-p^(g-h))/(1-p^g).                 (2)

If ell=0, the finite sums vanish and the valuation is g-k<g. If ell>0, the finite sums have first difference +p^h (ell is a positive common multiple of h,k, so ell>=k>h); the final fraction has first term +p^(g-k). Therefore the valuation is min(h,g-k)<g unless h=g-k and p=2. In that exceptional case both leading coefficients add to 2. The coefficient at exponent h+1 is even: neither the positive finite progression nor the positive periodic progression contributes there, since h>=2 and g>h+1. The negative finite progression and negative periodic progression each contribute -1 exactly if k=h+1. For k=h+1, ell>k because k is not a multiple of h, so the finite term indeed occurs. Thus v_2 of (2) is exactly h+1<g. This proves v_p(R-1)<g in every case.

But the crossed plateau is interior on both sides by section 2. The initial gaps of both partitions are strictly greater than g, so the first-differing-column valuation gives K>=g+1. Contradiction. Hence the stated equal-gap boundary is impossible.

## 4. Finiteness consequences

Agent36's cluster theorem gives finitely many schemas for the fixed ratio. For a zero-gap schema the difference D_A-D_B is fixed to zero, and equality of e is the linear count condition

    sum_j u_j n_j=C,  n_j>=0,
    u_j=(g_B(j)-g_A(j))/gcd(g_A(j),g_B(j)).

A schema has infinitely many solutions exactly when a coefficient u_j is zero or two coefficients have opposite signs. All finite schemas have every witness below the explicit size bound 10G^6 of that theorem (the proof applies to finite schemas individually).

By section 2, if one side has at most two distinct gaps there can be no boundary. If one side has exactly three, there can be at most one, so an infinite schema would require its two crossed gaps equal. If both sides have exactly three distinct gaps then each suffix is a single plateau, impossible by section 3. If one side has rank <=3, then its distinct gaps belong to {2,3,4}; in the only possible interior case the common crossed gap must be 3. All suffix gaps of both sides must then be 2, again excluded by section 3, even if the other side has arbitrarily many larger gaps in its prefix. This proves the claimed finite subsets and the necessary distinct-size/rank requirements for an infinite schema. When K<=4 at least one side has first gap <=K by the first-differing-column formula, hence rank <=3. Thus the entire zero-gap fiber is finite and all its witnesses satisfy the stated bound.

The bound and conclusion for a zero-gap fiber do not assume that positive-gap witnesses of the same ratio are finite. The zero-gap restriction selects the schemas with D_A-D_B=0; the finite-schema witness bound is exactly the same.

## 5. Reproduction and status

[Exact Python diagnostic](../sims/rank_two_zero_gap.py) checks (1), the order-sum formula, digit sums, internal gap rule and uniqueness on 7,395 rank-two witnesses at p=2,3,5,7,11, residual size <=14 and three largest-part lengths. It independently computes 11,628 exact rational constant-suffix valuations for p=2,3,5,7 and gaps through 20, including the p=2 leading-coefficient carry case. Both sets passed. These finite diagnostics are **not** hypotheses of the unrestricted proofs.

This removes the first and last plateaus as possible sources of fixed-ratio pumping in the zero-gap case, provides a sharp class of universally unique ratios and finite fibers, and complements the earlier finite-index two-prime obstruction. The general K>=4 uniqueness, arbitrary-rank infinitude, and equality at distinct primes remain open. No external publication priority claim.
