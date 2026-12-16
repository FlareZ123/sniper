# Ratio averaging and digit lifting for odd cyclic two-deletion pair designs

Agent 67, 2026-12-08, Issue #4276. Author-level analytic extension of the [five-residue obstruction](odd-cyclic-slope-agent67.md), exact predecessor blob a148b6dc0fa6d64e9b7d8b86b8a2882f0a2ab0ec. No additional original-problem count. Independent review requested.

## Results

Let p>=5 be prime, G=Z/p^E, delete {0,a}, 2<=k<=p^E-4, and suppose fixed-sum k-subsets of the remaining points have constant pair replication. Let the order of a be p^d.

1. For d>=2, the prescribed sum must belong to <a>. This combines the preceding five-residue theorem with A81's established author-level outside-subgroup obstruction and one additional raw singleton residue test.
2. If 2<=d<E and x belongs to <a>, the congruence k in {0,1,-1,-2,-3} mod p^d is impossible. The proof lifts that residue through every larger power of p and reaches a contradiction at p^E.
3. In particular every order-p² deleted direction is excluded, for every exponent, target and nontrivial size. For E=2 this is also covered by A81; for E>=3 this closes the order-p² intermediate direction exactly. The new general digit lift works for higher deleted orders as well once the size is in the five residues modulo the order of the deleted difference, rather than merely modulo p².

These are results on the pair-design companion, not on all singleton designs. Higher intermediate orders d>=3 may still have the five residues modulo p² without those residues modulo p^d; p=3 is not covered.

## 1. Outside-subgroup targets

Use the prior five-residue theorem, so k=0,1,-1,-2,-3 modulo p². A81's [outside-subgroup theorem, Theorem 2](order-p-direction-agent81.md) (pinned blob f8857f2cdb6e9a7d700de9389754bee8baf85620) excludes constant singleton replication when x is outside the deleted-direction subgroup and k mod p is 0,p-2,p-1. Midpoint translation only adds a multiple of a to the target, preserving subgroup membership. Pair uniformity implies singleton uniformity, so this covers k=0,-2,-1 modulo p².

For k=1 mod p², a separate elementary test closes the gap. Normalize a=p^b times a unit, let w=v_p(x)<b, and put y=p^w Y for Y a unit modulo N=p^(E-w). These points are never deleted. The exact primitive-character reduction used in the five-residue proof also holds for singleton incidence (three geometric reciprocals rather than four): the raw triangle

    T(y)=#{t>=1,i,j>=0:t+i+j=k,ty+ja=x mod p^E}

must be constant along complete fibers modulo p^(E-1). Dividing its congruence by p^w gives tY+j(a/p^w)=x/p^w modulo N. Because x/p^w is a unit and a/p^w is divisible by p, t is a unit. For fixed Y mod p with X/Y=1 (X=x/p^w mod p), each tuple with t=1 mod p determines a unique Y modulo N in this residue. All such Y are partitioned into complete p-element top fibers, so their total raw count is divisible by p.

Write k=ps+1, s=0 mod p. The total is

    sum_(T=0)^s (k-(1+pT)+1) = sum_(T=0)^s (k-pT) = 1 mod p,

contradiction. For k=-3 mod p², complementing sends the size to 1 mod p² and the target to -a-x, still outside <a>. This proves Result 1, using A81 for the other three residues. The new inside-subgroup proof below is independent of that outside-subgroup theorem.

## 2. A ratio-count necessary condition at every appropriate scale

Scale a to p^b, where b=E-d, and write x=a c with c defined modulo p^d. Assume 2<=d<E, so b>=1. Let

    m=p^(d-1),  c0=least residue of c modulo m.

For any v in {0,...,b-1}, take N=p^(E-v), h=N/p. Thus h ranges over p^d,p^(d+1),...,p^(E-1), and is divisible by p*m. Consider y=p^v Y, w=p^v qY, where Y ranges over units modulo N and q, q-1 are units modulo N. These points are allowed and distinct, since their valuations are v<b and their quotient residues mod p differ. When q changes by h, w changes by an element of the original top subgroup. By the exact raw pair reduction in the predecessor proof, the count

    C(y,w)=#{i,j>=0,t,u>=1:i+j+t+u=k,ty+uw+ja=x mod p^E}

is invariant under this change, for every Y. Sum C over all units Y modulo N. Terms with p|u are individually invariant. For the other terms, divide the congruence by p^v and solve for q:

    q=-t/u + z/(uY) mod N,    z=(x-ja)/p^v.

The unit orbit of z is uniform over its valuation stratum. If v_p(z)<E-v-1, that stratum is invariant under adding h, so the contribution to the sum is already h-periodic. If z is a nonzero multiple of h, each of the p-1 nonzero h-multiples occurs h times as Y varies. Its contribution is a periodic term h times the indicator q=-t/u mod h, minus h times the indicator q=-t/u mod N. If z=0, its contribution is h(p-1) times the latter indicator. Therefore, after removing periodic terms and dividing by h, the following integer function must be h-periodic on the specified q:

    D(q)=sum_(tuples, p∤u) [p*1_(x=ja mod p^E)-1_(x=ja mod p^(E-1))]
                            1_(q=-t/u mod N).

All relevant t/u and 1+t/u are units because q and q-1 are units. For every fixed oblique ratio d0 modulo h (d0,d0+1 units), sum D over the p lifts of q=-d0 mod h. By periodicity the sum is divisible by p. Modulo p the first term in the bracket disappears. The second congruence is exactly j=c0 mod m. Thus

    R_(h,d0)(K) = #{t,u>=1, p∤u, t/u=d0 mod h,
                    i,J>=0, t+u+i+mJ=K} = 0 mod p,             (1)

where K=k-c0. This is necessary for every h in the indicated range, not an asymptotic or probabilistic average. The size k may exceed N; the raw reduction took place in the original group, so no artificial size bound on the scaled congruence is used.

## 3. Digit-lift lemma

Let h be any p-power divisible by p*m, with m>=p itself a p-power. Suppose

    k=q h+e,  e in {-3,-2,-1,0,1},  q>=1.
    D=c0-e,  K=q h-D,  -1<=D<=m+2.

Parametrize ratios by alpha=d0/(1+d0), so alpha,1-alpha are units. For a unit ell modulo h represented in [1,h-1], put

    t0=[alpha*ell]_h, u0=[(1-alpha)*ell]_h,
    c_alpha(ell)=(t0+u0-ell)/h in {0,1}.

Here square brackets are least residues. Every pair of unit residues with the required ratio has this form exactly once. Writing t=t0+hT,u=u0+hU, T,U>=0, there are floor((K-t-u)/m)+1 choices of J (and then one i) when K>=t+u. Modulo p this is

    w(ell)=floor((-D-ell)/m)+1,

because h/m is a multiple of p. There are binom(L+2,2) pairs T,U with T+U<=L=floor((K-t0-u0)/h). For q>=1 and the given D, L>=-2, so the polynomial binomial is valid also at the two negative possibilities (zero). Hence the ratio count is

    R_alpha = sum_(ell unit mod h) w(ell) binom(L+2,2) mod p.   (2)

We compare precisely alpha0=2 and alpha1=2+m, both units with unit complements. The baseline L=q-1-c_alpha gives

    R_alpha(base) = binom(q+1,2) sum_ell w(ell)
                          -q sum_ell w(ell)c_alpha(ell).

For D>=0 the only corrections are at ell>h-D, where L is one lower; the correction is -(q-c_alpha(ell))*w(ell). Write ell=h-j with 1<=j<D. Because h/m is divisible by p, the weight is floor((j-D)/m)+1 mod p, zero if D<=m+1. If D=m+2 the only nonzero weight occurs at j=1, and c_alpha(h-1)=0 for both multipliers. Thus the corrections agree. At D=-1 the only upward correction is ell=1, where c_alpha(1)=1 for both, so again they agree.

Define W_alpha=sum_(ell unit) w(ell)c_alpha(ell). We have proved

    R_alpha1-R_alpha0 = -q(W_alpha1-W_alpha0) mod p.             (3)

### 3.1 Reduce the weighted carry difference to h0=p*m

The weight has period h0 modulo p. For ell0 a unit modulo h0 and H=h/h0, sum the carries over ell=ell0+h0 z, 0<=z<H. Multiplication by alpha and 1-alpha permutes their respective residue fibers. Their high digits each sum to H(H-1)/2. Subtract the sum of ell and divide by h, giving exactly

    sum_z c_alpha^h(ell0+h0 z) = (H-1)/2+c_alpha^h0(ell0).

The constant cancels in the difference. Thus it suffices to compute W_alpha1-W_alpha0 at h0=p*m.

### 3.2 Explicit one-digit carry variation

Write ell=b+m v with b in [1,m-1] a unit and 0<=v<p. Set B=b mod p in [1,p-1], beta=floor(2b/m) in {0,1}. For alpha=2+m z, z=0,1, the low digits of the two residues are 2b-m beta and m-b. Their carry is 1-beta; their high digits are

    T_v=[2v+beta+zB]_p,  U_v=[-v-1-zB]_p.

The full carry is (T_v+U_v+1-beta-v)/p. Its sum over v is independent of z, by the same permutation argument. The weight is floor((-D-b)/m)+1-v mod p. Therefore the difference of weighted carries for this b is minus

    Delta_b=sum_(v=0)^(p-1) v*(c_(z=1)(v,b)-c_(z=0)(v,b)).

For a unit A modulo p define M_A(s)=sum_v v*[A v+s]_p. Shifting s by one gives the exact difference p((p-1)/2-v_s), where v_s solves A v_s+s=p-1 mod p: each residue increases by one except the unique wrap. Thus modulo p the difference divided by p is (p-1)/2+A^(-1)(s+1).

Apply this to M_2(beta+j) and M_(-1)(-1-j) while increasing j from 0 to B. The second parameter decreases by one. At step j, the combined difference divided by p is

    (beta+j+1)/2 + (-1-j) = (beta-j-1)/2 mod p.

The terms 1-beta and -v in the carry expression cancel between the two multipliers. Summing j=0,...,B-1 gives

    4 Delta_b = -B^2-B+2 beta B mod p.                         (4)

Let Delta=sum_b Delta_b. Over unit residues b modulo m, the sums of B and B² are zero mod p (p>=5). The sum of beta B is 1/8 mod p: beta=1 exactly above (m-1)/2; complete blocks of p consecutive residues have sum zero, and the partial block through (m-1)/2 has residues 1,...,(p-1)/2, whose sum is -1/8 mod p. Subtract this from the whole sum. Therefore (4) gives

    16 Delta = 1 mod p.
    W_alpha1-W_alpha0 = -Delta mod p.
    16(R_alpha1-R_alpha0)=q mod p.                             (5)

This is the promised nonzero variation, independent of the target residue c0 and of the size offset e. Combining (1) with (5) forces q=0 mod p. No bounded exponent or size approximation is used.

## 4. Induction and consequences

If k=e mod p^d with e in the stated set, start at h=p^d, and apply the digit-lift lemma. The integer q=(k-e)/h is at least 1 because k>=2 and e<=1. Equation (5) gives p|q, so k=e mod p*h. Repeat through h=p^(E-1), which is valid by Section 2 (v decreases from b-1 to 0). At the end p^E divides k-e, impossible because 1<=k-e<=p^E-1. This proves Result 2.

For d=2, the preceding five-residue theorem already supplies the starting congruence. Section 1 covers targets outside the subgroup, and the digit lift excludes the inside targets. This proves Result 3. When E=d=2 the initial congruence itself contradicts the admissible size range. The higher-order statement gives a useful exact reduction of the remaining cyclic-prime-power frontier: for p>=5 any remaining intermediate-direction solution must have x in <a>, and k in the five residues modulo p² but not modulo the order p^d of a.

## 5. Formal and reproducible evidence

[Lean arithmetic companion](../sims/OddCyclicRatioLift67.lean), exact blob a25fe67c31ae4d171d23168ce65984146c0de599, locally kernel PASS on Lean 4.36.0-rc2 b35cb10. Six audited declarations cover the universal division-free carry step and summed certificate, forcing the next digit, lifting the modulus, terminal range contradiction, and exact floor-division shift. Only propext, Classical.choice, Quot.sound are used. The unit-orbit averaging, modular carry summation and group/counting bridge remain analytic, not claimed kernel verified.

[Exact diagnostic](../sims/odd_cyclic_ratio67.py), exact blob adc0ff361c839c3f20d0688cf8d64faf472ffa1c, PASS 1,068 generalized digit-lift profiles including higher deleted orders and 1,304 literal ratio counts. The diagnostic is not a finite premise of the theorem.

The new inside-subgroup theorem is entirely analytic and uses only the explicitly established prior five-residue result for its order-p² corollary; the all-target statement uses A81's pinned outside-subgroup theorem for three residues as detailed above. Independent nonauthor review, priority and the full higher-order/p=3 frontier remain pending. No new original-problem count.
