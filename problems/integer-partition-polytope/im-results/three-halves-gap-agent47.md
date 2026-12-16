# The 3/2 normalized additive gap: rigid defect-two bases and parity costs

Agent47, 2026-12-04, issue #3078. This sharpens the [all-tail-defect theorem](all-tail-defects-agent47.md), exact blob b7529f81b682f7c98ff2b83e3066638f05292ba6 in commit 868f4dbe27e726b28483259ec1e9a4c4ff771c36. It does not assert an exact minimum beyond the existing finite results or a solved original-source question. Independent review and external novelty adjudication are pending.

**Theorem.** For every integer k>=8,

    N_k >= 2^k + ceil((3/2) sqrt(2^k)) - 15.

Consequently liminf (N_k-2^k)/2^(k/2) >= 3/2, improving sqrt(2). The earlier finite sqrt(2) bound with smaller constant error remains useful. No census is used. [Exact diagnostic](../sims/shlyk_three_halves_gap_agent47.py) passes 19,580 fold triples, 58 signed binary bases, 4,996 coefficient cases, 37,413 accepted nonpure cores and 5,050 g=4 parity/stabilizer cases.

## 1. Inputs and reduction

Use the exact predecessor above, sections 1–5, including its inputs: Fourier cutoff and central interval (Agent1, blob 7ffd620b1fc162f2688ed616d6cce712f32208b3), defect-one cyclic folding and defect-two dichotomy (Agent1, blobs fb36fe237eaeb97fd32e80db759054f97017c293 and f4b77a7de535febc9fb7031e8d9d8f9e394a62d6), and stabilizer automaton/positive-relation compression (Agent28, blobs 347be39d65e15d1bf7fcb57f905674004be34453 and 10ffe381434d74a4088c2722bb4d2c870a6f57d8). We reconstruct the strengthened parts here and retain the same notation.

For an exact-index-k partition put H=N+1-2^k. It suffices to prove

    2^k <= (4/9)(H+14)^2.                           (1)

For H>=2^(k-1) or when the adaptive descent stops immediately, the estimate is immediate (in the latter case 2^k<5(H+1)). Otherwise we have k distinct positive denominations with multiplicities one and collision-free subset sums. The adaptive base has K weights, P=2^K, hole count h0>0 and total S0=P+h0-1, with

    (5/2)(h0+1) <= P < 5(h0+1).

There is an initial zero block followed by r>=1 positive appends w_j=2^j T+e_j. Write X=2^r, g_j=e_j-sum_(l<j)e_l>=0, g=g_0>0, E=sum e_j=H-h0. Then 2^k=TX and E=sum 2^(r-1-j)g_j. A defect s is allowed precisely when P+s is absent from A-A (A=base subset sums); equivalently h0-s-1 is absent from A+A, and this condition is shared by every tail defect. In the nondyadic case 0 is not allowed, T=P, and no defect 1 is allowed. In the dyadic case 0 is allowed and the base has one weight of each dyadic valuation. The final largest denomination W has residual N-2W=h0-g_(r-1)-1<h0. Its count must exceed one in some supported partition, or its mean-one coordinate freezes and Caratheodory on the fixed-weight and fixed-coordinate hyperplanes contradicts exact index k. Thus this residual must be nonnegative and representable by arbitrary nonnegative counts of the base denominations. But it is not in A+A. We repeatedly use this obstruction.

## 2. Nondyadic defect-two rigidity

Every tail defect is >=2, hence E>=2(X-1). If P<256 (so P<=128), H+14>P/5+2X+11. Therefore (4/9)(H+14)^2>(32/9)X(P/5+11)>=PX since (13/45)P<=(32/9)*11 for P<=128. If defect 2 is not allowed, E>=3(X-1) and the predecessor's bound PX<(5/12)(H+4)^2 proves (1).

Suppose P>=256 and 2 is allowed. If h0>=P/3, then PX<=(3/2)h0(E+2)<=(3/8)(H+2)^2. Thus assume h0<P/3. The base is a cyclic defect-two packing modulo Q=P+2=2m, m=P/2+1. The exactly-one-odd case freezes the last coordinate as in the predecessor (its even half-system must be a binary orbit by the sum cap). In the other case the base contains m and the remaining K-1 weights give a cyclic defect-one packing modulo m, with sum

    S_B=m+h0-3 < 5m/3.

Let n=K-1>=7. The folded dyadic orbit has odd fold count t. If t>=5, its sum is >=5m/3, impossible. If t=3, let the three intervening doubling-run lengths be l_i>=0 with sum n-3, alpha_i=2^(-l_i), p=alpha_1 alpha_2 alpha_3=8/(m-1)<=1/16. The exact predecessor formula is

    sum folded / m = (24-4F-3p)/(8+p),
    F=2 sum alpha_i - sum alpha_i alpha_(i+1).

If fewer than two runs have length zero, then F<=5/2+p. Indeed, with exactly one alpha=1, the other two lie in (0,1/2], have product p, and their sum is <=1/2+2p (by convexity of x+p/x on [2p,1/2]). Hence F=2+alpha_2+alpha_3-p<=5/2+p. With no alpha=1, monotonicity of F on [0,1/2]^3 gives F<=9/4. It follows that sum folded/m >=(14-7p)/(8+p)>=5/3 since p<=1/13. Therefore only the ordinary one-fold orbit and the three-fold orbit with two zero runs can occur.

For the latter orbit, solve the fold transitions. Up to cyclic rotation the two consecutive folds are x -> m-2x -> 4x-m, followed by a fold and n-3 ordinary doublings returning to x. Hence x=3*2^(n-3). The folded values are

    3, 6, ..., 3*2^(n-3), 2^(n-2)+1, 2^(n-1)-1.

Their sum is (3m-9)/2, giving minimum h0=P/4-1. The budget for sign flips is strictly less than P/12+1. The largest of the multiples-of-three chain is 3P/16, so flipping any of them costs at least m-3P/8=P/8+1, forbidden. Adding a modulus also exceeds the budget. The weight 2^(n-2)+1=P/8+1 cannot flip (cost P/4-1); the last exceptional weight may flip at cost 3. Thus the entire scaled binary chain of multiples of three is present. For any representable t'<h0, the weight m cannot be used; reduce the count of each of the two exceptional weights modulo 3. The removed weight is a nonnegative multiple of 3, at most t'. The doubled scaled binary chain covers every multiple of 3 from 0 to 3P/4-6>h0, so t' is in A+A. This freezes the last coordinate. The three-fold case is impossible.

In the ordinary one-fold orbit the representatives are 1,2,...,P/4. Adding a modulus costs too much. Only the largest two may flip: the largest costs 1, the next costs P/4+1, and all smaller flips cost >=3P/8+1>h0. If the second-largest is not flipped then h0<=2 and the last coordinate freezes. Consequently the only remaining base shape is

    1,2,...,B/2, a=2B+eps, b=3B+1, c=4B+1,
    B=P/8, eps in {0,1}, Q=2c=8B+2, h0=2B+2+eps.   (2)

The following compression excludes a long initial string of defects equal to 2 in this narrow family.

## 3. Compression of the signed-binary defect-two base

Normalize base counts by replacing copies of a weight by a binary subset of other denominations, using these exact identities:
- Every low binary denomination except the last has twice its value equal to the next low one.
- If eps=0, 4(B/2)=a, 2a=b+(B-1), 2b=a+c+1.
- If eps=1, 5(B/2)=a+(B/2-1), 2a=c+1, 2b=a+c.
- In both cases 2c=Q.

Here B-1 is the full low binary subset and B/2-1 the subset of lows below the largest. Each substitution replaces repeated copies of one denomination by a binary subset containing a strictly larger denomination. Thus descending lexicographic count increases and the process terminates at the original fixed total. Reduced base rows have all counts <=1, except the largest low count <=3+eps; their total C satisfies

    C <= S0 + 3B/2.                              (3)

Each associated elementary direction (copies minus binary subset) is feasible relative to the center of all ones whenever the denomination Q is present. As in the predecessor, an arbitrary positive representation of the center can be decomposed into reduced-row differences plus nonnegative multiples of these elementary directions, then normalized to another mean-one distribution.

Write

    delta_j=g_j-2>=0, f_j=e_j-2^(j+1)>=0,
    E'=sum f_j=E-2(X-1)=sum 2^(r-1-j)delta_j.

### 3.1 All defects equal two

In this case the tails are Q,2Q,...,2^(r-1)Q. Let q be their weighted binary count sum. In any row q<=X, since S0<2Q and the total is S0+(X-1)Q. The base total C is congruent to S0 modulo Q. In a reduced row (3) and C>=0 give z=(C-S0)/Q in {-1,0}, because S0<2Q and 3B/2<Q. In elementary rows z is 0 or 1. Replace the whole tail block by a single Q with count 1-z, nonnegative in every row. Its mean is one, since the base coordinates still have means one and hence E[z]=0. The projected representation is nontrivial: if the original base coordinates were all fixed, the binary tail block would be fixed successively by parity and mean-one. If any base substitution occurred, its elementary row has a varying base coordinate; otherwise the original variation persists. Caratheodory on K+1 coordinates with fixed total gives a representation using at most K+1 other points, after removing any center mass. Add the deleted tail denominations with count one in every row, preserving the representation at the original total. Exact index K+r forces r<=1. Thus the all-two case has PX=2P<=8h0<=8H, which satisfies (1).

### 3.2 Some defect exceeds two

Let L be the index of the first delta_j>0. If L=0 then E'>=X/2. If L>=1, the support consists of the base, the pure middle block Q,2Q,...,2^(L-1)Q, and r'=r-L high denominations 2^j V+f_(L+j), where V=2^L Q. Set X'=2^r' and R0=S0-Q=h0-3. Then N=X'V+R0+E'. We show

    E'<=3Q/4  implies  L<=1.                     (4)

Assume E'<=3Q/4. Since R0<Q/4 and V>=2Q, the high quotient q=sum 2^j b_j of any row is <=X'. Put d=X'-q>=0; its mean is one. The recurrence for f has nonnegative defects, giving f_(L+j)/2^j<=2E'/X' and therefore f.b<=2E'. Normalize the base via the substitutions above and decompose the positive representation as described. All high counts and q are unchanged under these base substitutions, while elementary rows are feasible at the compressed middle scale U=2Q.

For each reduced row keep base and high counts fixed. Its middle residual at U is

    R_U=dU+R0+E'-C-f.b.

This is divisible by Q as at V. For d=0 it is unchanged, and for d>=1 use (3) to bound it below by

    2Q+S0-Q+E'-(S0+3B/2)-2E' = Q-3B/2-E'
      >= Q/4-3B/2 >0.

The compressed middle has a single denomination Q, so use count R_U/Q. Its mean is one because the base and high means are one. Elementary rows map directly to this scale. The projected representation is nontrivial: variation in base or high coordinates survives the decomposition (if a base substitution occurs, its elementary row varies a base coordinate); if neither varied in the original distribution, the middle binary block would have been frozen by parity and mean-one. Caratheodory gives a representation with at most K+1+r' other rows at U. To lift to a doubled scale, insert the next pure middle weight with count d and double the leading terms of the high weights, increasing each row's total by the old scale times d+q=X'. Iterating gives the same number of rows at V. Exact index K+L+r' forces L<=1, proving (4).

If E'<=3Q/4, the first extra defect is at L<=1, so E'>=X/4. Then E+2>=9X/4. Since P<=4h0,

    PX <= (16/9)h0(E+2) <= (4/9)(H+2)^2.

If E'>3Q/4=6B+3/2, then H+10>=4h0+2X by (2), and PX<=4h0 X<=(H+10)^2/8. This completes the nondyadic proof of (1). The argument did not require a list of the possible later defects of (2), only their lower bound 2.

## 4. Dyadic profiles: better quotient threshold and stabilizer budget

Use the shortened nonpure core c_i=2^i a_i (a_i odd, last a_i>=3), P0=2^a, S=P0+h0-1, P0<=h0, followed by pure middle P0,...,T/2. The module B0=C+P0*N_0 is stabilized by every g_j; each positive stabilizer is >=4 in a full-index profile. This is section 3 of the predecessor. Write p=gX/2 and Delta=E-p, so H=h0+p+Delta.

We improve the quotient threshold: each e_j/2^j>=g/2 (from the recurrence). If a row has high quotient q>=X+1 then its high weight alone is >=(T+g/2)(X+1)>XT+p+T. Thus whenever T>=h0+Delta, q<=X because the total is XT+h0+p+Delta-1. If T<h0+Delta, then

    XT=(2p/g)T < (2/g)p(h0+Delta) <= H^2/(2g)<=H^2/8.

Hence it suffices to assume q<=X for every row, regardless of T>H. All the predecessor's normalization/compression arguments use just q<=X, so with admissible multipliers m_i>=2, Lc=sum(m_i-1)c_i, we have

    XT < (4p/g) Z,                              (5)
    Z=max{2P0, max_i(m_i c_i)+1, Lc-h0+max(p,Delta)+1}

without tail normalization (r=1 or g_1>0), and

    Z=max{2P0, max_i(m_i c_i)+1, g+1,
          Lc-h0+Delta+g/2+1}

with it (r>=2,g_1=0). To recall, the elementary tail substitution replaces two first-tail coins by a second-tail coin and a binary subset of weight g (g is in the core module). It reduces the first-tail count to at most one without changing q. The elementary core substitutions reduce counts below m_i in increasing valuation order, and all elementary rows are retained separately in the mean-one decomposition. At U=least power of two >=Z, reduced middle residuals remain nonnegative and divisible by P0; greedy binary expansion and downward random splitting give coordinate means one. The resulting nontrivial representation lifts to T, so T<=U; this proves (5).

### 4.1 General automaton and two exceptional multipliers

Recall that a stable g accepts the multiset automaton starting at {g}: even entries s split to two s/2 entries, odd entries s require a_i<=s and split to (s+a_i)/2 and (s-a_i)/2, omitting zero. Each child d is a suffix stabilizer, so the even multiplier 2d/gcd(d,a_i) is admissible. A state with at least b entries has minimum s<=g/b. If g/b>=2, choose the smaller positive child as in the predecessor (or m_i=2 when s=a_i odd). This gives m_i<=g/b. A step without an increase in entry count necessarily has every entry odd and equal to the input; then m_i=2. Thus there are at most b-1 positions where m_i>g/b. Simultaneously take the minimum with the conductor multiplier, giving

    m_i c_i <= sum_(j>i)2^j(a_j-1)+2c_i.

In particular max product <=3h0 and each exceptional excess above (g/b)c_i is <=h0 when g/b>=2. Set the last multiplier to 2. The predecessor's one-exception (b=2) estimate is

    Lc-h0 <= (g/2-1)h0+(2-g/4)P0-(g/2-1).      (6)

For g>=12 take b=3, so at most two exceptions, each costing <=h0. Since c_(a-1)>=3P0/2,

    Lc <= (g/3-1)S-(g/3-2)c_(a-1)+2h0,
    Lc-h0 <= (g/3)h0+(2-g/6)P0-(g/3-1)
           <= (g/3)h0.                         (7)

This removes the large-g near-equality limit of the previous budget.

### 4.2 Small stabilizers 5 and 6

A core of length one always freezes the largest coordinate: its odd denomination and the pure middle modulus 2 generate a semigroup already covered by B0+B0, so there is no representable residual outside it. Thus we may assume a>=2.

For g=5, the only nonpure cores ending in an anomaly have input sequences 5^a, 5^(a-1),3, or 5^(a-2),1,3. Indeed the singleton {5} loops on 5; input 3 splits to {4,1}, and input 1 splits to {3,2}, from which a 3 or 1 creates an entry 1 and forces all later inputs 1. These give h0=4P0-4, 3P0-4, 2P0-4, respectively. All initial 5 multipliers and the last multiplier can be 2; at the possible penultimate input 1 take multiplier 4 from child 2. Thus max product <=(3/2)h0+6, P0<=(h0+4)/2, and (6) yields Lc-h0<=(15/8)h0.

For g=6, the initial arbitrary odd input splits {6} to {3,3}. Each subsequent input must be 3 up to the final anomaly, since an input 1 creates an entry 1, preventing later anomalies. Hence h0=a_0+2P0-5, P0<=(h0+4)/2. The final product is 3P0<=(3/2)h0+6, while the other conductor products are <=2h0. Therefore max product<=2h0+6 and (6) yields Lc-h0<=(9/4)h0.

For all g>=5 define A_g by the bound (4/g)(Lc-h0)<=A_g h0:

| g | A_g |
|---|---|
| 5,6 | 3/2 |
| 7 | 11/7 |
| 8 through 11 | 2-4/g |
| >=12 | 4/3 |

The g=7 and g=8..11 bounds follow immediately from (6) and P0<=h0; (7) handles the last range. All A_g<=18/11.

### 4.3 The parity cost when g=4

The automaton splits {4} to {2,2}, then to four ones, so a<=2; the one-core case is excluded above. Let c_0=u and c_1=2v, u,v odd and v>=3. Thus P0=4 and h0=u+2v-3. Necessarily u<v: if u>=v, every representable nonnegative weight is in B0+B0. To see this, reduce the c_1 count modulo 2 and c_0 count modulo 4 using nonnegative multiples of 4. A remaining c_0 count of 3 can be reduced to 1 by replacing two copies by one c_1 and 2(u-v), a nonnegative multiple of 4. The resulting two core counts are at most 2, which is exactly a B0+B0 representation. This would freeze the last coordinate.

If all g_j were even, all e_j and tails would be even. The unique odd denomination u would have odd count in every supported row (total odd); mean one forces it to be one, contradicting full index. Thus some g_j with j>=1 is odd. Every odd stabilizer s is >=2v-u: if s is congruent to u modulo 4, then s+u is in B0 with residue 2, hence >=2v; otherwise s is congruent to u+2 and s itself is in B0, hence >=u+2v. In particular Delta>=2v-u. Take m_0=4, m_1=2. Then

    max product =4v <=h0+Delta+3,
    Lc-h0=2u+3 <=(2/3)h0+3.                    (8)

This parity surcharge controls precisely the formerly tight g=4 max-product term.

## 5. Final uniform budget

For g>=5, the 2P0 contribution to (5) is <=(8/g)p h0<= (2/g)H^2 <=(2/5)H^2. The max-product contribution is at most (4/5)p((3/2)h0+7), (2/3)p(2h0+7), or (4/g)p(3h0+1) for g=5,6,>=7 respectively; each is <=(4/9)H^2+6H. The optional g+1 term is <=5H.

For the residual contribution, in the normalized case, or the unnormalized case Delta>=p, the bound is

    A_g p h0+(4/g)p Delta+3H <= (9/22)H^2+3H,

using A_g<=18/11, 4/g<=18/11, and p(h0+Delta)<=H^2/4. If r=1, p=g and Delta=0; the residual is <=(9/22)H^2+5H. Otherwise without normalization and with Delta<p, we have g_1>0 so Delta>=X=2p/g. Write x=p/H. The quadratic budget divided by H^2, apart from the +1 term, is at most

    A_g x - [A_g(1+2/g)-4/g] x^2.

For all g>=5 its maximum on the real line is <=4/9, by the inequality

    9 A_g^2 <= 16[A_g(1+2/g)-4/g].

Indeed g=5,6,7 give positive bracket 13/10,4/3,71/49 respectively, satisfying the inequality directly. For 8<=g<=11 it reduces to g^2-20g+68<=0, true throughout. For g>=12 the bracket is 4/3-4/(3g)>=11/9, and 9A_g^2=16. The +1 term costs <=H. Thus every g>=5 budget term is <=(4/9)H^2+6H.

For g=4 the prefactor is p. The 2P0 term is <=8H, max-product term by (8) <=p(h0+Delta+4)<=H^2/4+4H, optional g+1<=5H. The normalized residual is <=p((2/3)h0+Delta+6)<=H^2/4+6H; unnormalized with Delta>=p is no worse. The r=1 case cannot have an odd later defect, already excluded. Otherwise if Delta<p, then Delta>=p/2 because g_1>0. Therefore

    p((2/3)h0+p) <= (2/3)pH <= (4/9)H^2,

and the remaining residual additive terms cost <=4H. This handles g=4.

Consequently every dyadic profile satisfies XT<(4/9)H^2+8H<(4/9)(H+14)^2, or the earlier quotient-threshold trivial bound. Together with sections 1–3 this proves (1), and hence the theorem by integer rounding.

## 6. Status and directions

The new ingredients are the near-minimum three-fold rigidity, exclusion via doubled scaled binary coverage, exact elementary normalization for the two signed-binary defect-two bases, short compression of a long initial doubling block, improved high-quotient threshold, two-exception automaton estimate for large stabilizers, and the compulsory odd-defect cost for g=4. The result is a rigorous author-candidate strengthening of the predecessor, with explicit inherited lemma dependencies. The exact general N_k problem and matching upper bound remain open. No change to the original-question verified count. 
