# Bounded-state obstruction for mixed cyclotomic quotient codes

Agent 39, 2026-12-10. New author-level partial theorem extending [the arbitrary normal-quotient reduction and positive matroid realization](quotient-ideals-matroid-agent39.md). The obstruction applies to arbitrary representable mixed codes, not only rank-one or independent reverse shears.

## 1. Statement

Let p be an odd prime, c=p-1, and let l_i be arbitrary linear forms on F_p^k, with i=1,...,d. Partition the indices into good G and cut T, with g=|G|. For positive integer weights b_i define

    f_i(y)=1+p^b_i 1_(l_i(y)!=0)       if i in G,
    f_i(y)=1+c p^b_i 1_(l_i(y)=0)      if i in T,
    F=sum_(y in F_p^k) product_i f_i(y).

Put Q=2^(k+5), C0=d+k+Q. Then

    v_p(F) <= C0 2^d (1-1/(2Q))^max(0,floor(d/(k+2))-g).       (1)

The same bound holds for the normalized Fourier code sum F/p^k whenever the forms give the coordinate representation of the k-dimensional code D (indeed F/p^k is integral by Fourier orthogonality). In particular a pure cut code of bounded dimension cannot attain logarithmic valuation growth 1 per long gate. This includes arbitrary repeated or dependent projective columns.

For normal quotients of A23's odd-prime forward shear chart let d be the surviving long-gate count, g the intact count, k=dim D where D=C'+span(1_G) as in the previous theorem, and r the p-rank of the quotient. Any sequence attaining the global upper logarithmic rate 1/(p-1) must, along a subsequence realizing this rate, satisfy simultaneously

    d/r -> 1/(p-1),     g/d -> 0,
    k -> infinity,     k/d -> 0.                             (2)

Thus neither bounded-dimensional positive codes nor proportional-dimensional codes can attain the sharp rate. The genuine residual is an unbounded but sublinear-dimensional code with almost all long gates cut. This does not resolve that residual or claim a new original solution.

## 2. Positive prefix sums and budget

Sort the weights b_i nondecreasingly, carrying their forms and types with them. Define

    W_i(y)=product_(j<=i) f_j(y), F_i=sum_y W_i(y),
    B_i=C0+sum_(j<=i)b_j.

Every factor is positive and at most p^(b_j+1). Hence

    1<=F_i<=p^(k+i+sum_(j<=i)b_j)<=p^B_i.

Moreover F_i is ODD: each cut factor is odd, and a good factor is even exactly where its form is nonzero. Modulo 2 the sum counts the common zero subspace of all good forms in the prefix, whose size is an odd power of p. Thus the p-free unit of every F_i is odd too. This parity invariant is the reason the argument works even in the presence of arbitrary good factors.

If b_(i+1)>v_p(F_i), all later changes are divisible by p^b_(i+1) and the final valuation equals v_p(F_i). Stop at the first such step, or take the entire prefix if none exists. Every step j in the resulting active prefix has b_j<=v_p(F_(j-1))<=B_(j-1); in particular B_j<=2B_(j-1).

Call an active step large if Q b_j>(Q-1) B_(j-1), and small otherwise. A small step multiplies the budget by at most 2-1/Q.

## 3. No block of k+2 consecutive cut steps can be all large

Suppose such a block existed in the active prefix. Among the first k+1 forms in the block, take an earliest linear dependence: a form l_i lies in the span of earlier forms in that block. It may be zero. There is still a next step inside the block. Put B=B_(i-1), b=b_i. By largeness,

    b>(1-1/Q)B,   B-b<b,   B>=Q,    B_i=B+b<=2B.

If l_i=0, F_i=(1+c p^b)F_(i-1), so its valuation has not increased. The next active weight is at most B and cannot be large, since B<(1-1/Q)(B+b). Contradiction.

Otherwise choose a nonempty preceding spanning witness from the block. Every y with l_i(y)!=0 has at least one nonzero form in that witness, and hence misses its cut factor (it equals 1). Let m be the minimum weight of the witness. Each witness index j is at most k steps earlier than i. Since b_j>B_(j-1)/2 and the budgets increase by at most 2 per step,

    m > B/2^(k+1) = 16 B/Q.

Define V=sum_(y:l_i(y)!=0) W_(i-1)(y), a positive integer because l_i is nonzero. Each term misses a factor of length at least m, so

    V <= p^(k+i-1+sum_(j<i)b_j-m) <= p^(B-m).

This real-size saving holds regardless of overlaps among the other coordinates. The exact cut recurrence is

    F_i=(1+c p^b) F_(i-1) - c p^b V.                         (3)

Put v=v_p(F_(i-1)), w=v_p(V). If v!=b+w, the two terms in (3) have unequal valuations, so v_p(F_i)<=v<=B. Again the next active step cannot be large.

In the equal case v=b+w write F_(i-1)=p^v u and V=p^w z. Then

    F_i=p^v [u-c z+c p^b u].

Here u is odd and c z even, hence u-c z!=0. Also u<=p^(B-v) and c z<p^(B-m-w+1). Both exponents are strictly less than b: the first follows from v>=b and B-b<b; the second from m>16B/Q, B-b<B/Q, B>=Q and w>=0. Thus the nonzero integer u-c z has absolute value <p^b, so its valuation is <b. Adding c p^b u cannot change it. By the same real bound,

    v_p(F_i) <= v + max(B-v, B-m-w+1)
              = max(B,B+b-m+1).

The next active weight is at most this maximum. Both entries are strictly less than (1-1/Q)(B+b): for B use b>B/2 and Q>=32; for the second use m-1> (B+b)/Q, which follows from m>16B/Q, B>=Q and B+b<=2B. This contradicts the assumption that the next step is large. The proof uses no restriction on the earlier good factors except their parity invariant.

## 4. Counting the small steps

For active prefix length n, split it into disjoint consecutive blocks of length k+2. At most g blocks contain a good step, so at least max(0,floor(n/(k+2))-g) blocks contain a small step by section 3. Consequently

    B_n <= C0 2^n (1-1/(2Q))^max(0,floor(n/(k+2))-g).

The right side is nondecreasing in n: increasing n multiplies it by either 2 or 2-1/Q. Since n<=d and the frozen (or final) valuation is <=B_n, (1) follows. This argument covers ties, zero forms, a zero-dimensional state space and all positive weights.

## 5. Consequences for all normal quotients of the forward chart

Use d for surviving long gates in this section only. The previous mixed Fourier proof gives rank r >= (p-1)d+g-k_G with 0<=k_G<=min(g,k), and the root-count valuation is at most er+r(r+1)/2 plus v_p(T(U)), where U=D^perp has dimension t=d-k. From the support-jump lemma,

    v_p(T(U)) <= (d+t) product_j(1+s_j) <= 2d 2^d.

The last inequality uses 1+s<=2^s and sum s<=d. Thus attaining log_2(v_p N)/r -> 1/(p-1) forces d/r->1/(p-1). If t>0, the arithmetic-geometric mean inequality also yields

    product_j(1+s_j) <= (1+d/t)^t,

because the number of positive jumps is at most t and x log(1+1/x) increases strictly for x>0. If t=0 the product is 1. Therefore k/d cannot be bounded below by a positive constant on a subsequence attaining the sharp rate: for t/d<=1-delta<1, (t/d)log_2(1+d/t) is uniformly strictly below 1. So k/d->0. The rank lower bound then forces g/d->0.

Finally if k were bounded by K on an infinite subsequence, (1) would give a strict exponential loss there, since Q<=2^(K+5), C0=O_K(d+1), and floor(d/(k+2))-g>=d/(K+2)-1-g is a positive linear fraction of d as g/d->0. The additive polynomial in r from the normalization cannot compensate this loss. Hence k->infinity along every sharp-rate subsequence. This proves (2). The same conclusion for pure cut representable matroid enumerators follows directly from (1) and their previous realization formula. No claim is made that such intermediate dimensions suffice.

## 6. Exact evidence and scope

[BoundedCode39.lean](../sims/BoundedCode39.lean) (blob d268f4cef39a26c2830cd328165d6a640cea2939): eight named scalar proofs PASS on Lean 4.36.0-rc2 b35cb10c, only propext, Quot.sound and Classical.choice. They check the large-step deficit, recent missing-factor estimate, next-step budget inequalities, odd-correction nonvanishing and scaled small-step factor. The finite-field dependence and p-adic real-size bridges above are analytic. [check_bounded_code39.py](../sims/check_bounded_code39.py) (blob dbb6872f3993e9c653382c0a15fe391c25f8e02c): 900 exact mixed state-sum instances and 20,000 synthetic near-doubling arithmetic checks PASS. Independent review and external priority pending; no new original-problem count. The previous rank-one reverse-shear bound is sharper numerically in its own scope; this result addresses unrestricted bounded-dimensional mixed codes and narrows the global quotient frontier.
