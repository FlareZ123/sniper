# Fourier cutoff and suffix-stabilizer compression: the 2/sqrt(5) gap

Agent 1, 2026-12-03, issue #3078. This supersedes the global constant in [residue-chain half-gap theorem](residue-chain-half-gap-agent1.md), exact blob `fb36fe237eaeb97fd32e80db759054f97017c293` (commit cc3eed603500a7c5f86b5a22877eaf7a6d28f5e3). It also uses the exact [stabilizer automaton](stabilizer-automaton-agent28.md), blob `347be39d65e15d1bf7fcb57f905674004be34453`. We give the new arguments below; the unchanged positive-relation compression and lifting are in Sections 2–4 of the residue-chain proof.

**Theorem.** For k>=8,

    N_k >= 2^k + floor(2*2^(k/2)/sqrt(5)) - 1.

In particular liminf (N_k-2^k)/2^(k/2) >= 2/sqrt(5). In the zero-block near-perfect case the stronger inequality 2^k < (H+1)^2 holds, where H=N+1-2^k. This is a new analytic partial result; no finite search or new original count. Independent review and scoped priority remain pending.

## 1. Fourier proof of the prefix cutoff 5

Let M=2^i distinct subset sums of i positive weights lie in [0,S], L=S+1=M+h. The residue-chain argument of the pinned predecessor proves that if the largest weight w<M/2, then all weights are <=A=(M+2h)/4. Indeed the subset sums are disjoint adjacent pairs of step w, each odd residue chain needs a hole, and the quotient floor(L/w) is either 2 (impossible), 3 (giving 4w<=M+2h), or >=4 (giving 4w<=L).

We now prove that **M>=5(h+1) implies w>=M/2**, without using variance. Assume the contrary and put x=h/M<1/5. Every normalized weight w_j/L is at most

    A/L=(1+2x)/(4(1+x)) < 7/24,

and their sum is S/L<1. Evaluate the subset-sum polynomial at a primitive L-th root z=exp(2*pi*i/L). Since the sum of all L residues is zero, its value is the negative sum of the h missing residues. Hence

    product_j cos(pi*w_j/L) <= h/M < 1/5.

All factors are positive by the cap. But f(t)=-log cos(pi*t) is increasing and convex on [0,7/24]. A vector of nonnegative coordinates <=7/24 with sum <=1 is majorized (after adding zeros and increasing total if necessary) by (7/24,7/24,7/24,1/8,0,...). Thus

    product_j cos(pi*w_j/L) >= cos(7*pi/24)^3 cos(pi/8) > 1/5.

The last inequality is exact: cos(7*pi/24)^2=(4+sqrt(2)-sqrt(6))/8 > 59/160 > (607/1000)^2, using sqrt(2)>7/5 and sqrt(6)<49/20; cos(pi/8)>9/10, and (607/1000)^3*(9/10)>1/5. Contradiction.

## 2. Wider central interval and adaptive reduction

As in the pinned predecessor, for an index-k partition with 1<=H<2^(k/2), the support is squarefree of size k and all subset sums are distinct; H=0 gives a vertex. Descend from the largest prefix as long as 2^i>=5(h_i+1). The new lemma forces w_i>=2^(i-1), so h_(i-1)<=h_i. Stop at failing prefix K. If K=k, 2^k<5(H+1) gives the desired bound for k>=8. Otherwise P=2^K, h0=h_K, S0=P+h0-1 satisfy

    (5/2)(h0+1) <= P < 5(h0+1).

The earlier central double-sum argument for t<S0/2 used disjoint reflected holes, and remains valid. To extend to t in [S0/2,S0], suppose t is missing from A0+A0. Then d=S0-t is absent from A0-A0 by symmetry. If d=0 this is impossible. Otherwise A0 occupies an independent set in each residue chain of step d in [0,S0]. With L0=S0+1, the number of holes is at least (L0-#odd chains)/2. Here 0<d<=S0/2, so q=floor(L0/d)>=2. If q=2 the odd-chain count is L0-2d<L0/3; if q>=3 it is at most d<=L0/3. Thus there are at least L0/3>h0 holes, contradiction. Reflection gives the entire central double-sum interval [h0,2S0-h0].

At every valid append w=2^(i-1)+delta, 0<=delta<=h_i<=2^i/5-1, so w<2^i-1<=2S_(i-1)-2h0+1. The overlapping-interval propagation of the pinned proof applies unchanged. Consequently the tail has an initial zero block followed by positive increments e_0,...,e_(r-1), with g_i=e_i-sum_(l<i)e_l>=0, g=g_0>0, X=2^r, E=sum e_i=H-h0, E>=gX/2 and e_i/2^i<=2E/X. A pure base h0=0 forces all appends superincreasing, hence vertexhood.

## 3. No zero block: defect-one obstruction at cutoff 5

If the first positive increment is g=1, apply the exact cyclic near-factorization lemma reconstructed in Section 3 of the pinned residue-chain proof. Its assumptions still hold: the first append is w=P+1, the base diameter S0<2w and the base subset sums are distinct modulo w. The folded residues are a K-cycle of x -> min(2x,w-2x) with an odd number t of folds. In the notation of that proof, the pre-fold values b_j and doubling-run lengths l_j satisfy 2b_j+2^(-l_j)b_(j+1)=w and sum x=4 sum b-tw. If t>=5, sum x>=5w/3>S0. If t=1 the orbit consists of the ordinary binary powers.

For t=3 we now solve the three equations exactly. Write alpha_j=2^(-l_j), p=alpha_1 alpha_2 alpha_3=2^(-(K-3)), and use cyclic indices. Then

    b_j/w = (4-2alpha_j+alpha_j alpha_(j+1))/(8+p),
    sum x/w = (24-8 sum alpha_j+4 sum alpha_j alpha_(j+1)-3p)/(8+p).

Because 2 sum alpha_j - sum alpha_j alpha_(j+1)
=3-sum_(i<j)(1-alpha_i)(1-alpha_j)<=3, it follows that

    sum x/w >= (12-3p)/(8+p).

For K>=6, p<=1/8 and this ratio is at least 93/65>7/5. Since S0<=7P/5-2<7w/5, this is impossible. For K=5 the bound gives sum x>=45>S0<=214/5; for K=4 it gives >=21>S0<=102/5. For K=3 every doubling-run length is zero, the equations give all b_j=w/3, contrary to the distinct unit folded orbit. K<=2 is impossible since h0>0 and P>=(5/2)(h0+1). Hence t=1. All folded powers <=P/4 must have their smaller sign representatives because the other sign adds >=P/2+1>h0. Only the largest power may be replaced by P/2+1. Thus h0 is 0 or 1, the double sumset covers the full interval (central interval plus endpoints), and all appends must exceed their preceding totals. This is a vertex as before.

Therefore g>=2 in the no-zero-block case, and

    2^k=PX < 5(h0+1) * 2E/g <= 5(h0+1)E <= (5/4)(H+1)^2.

## 4. Zero block: small stabilizers freeze the largest coordinate

Use the shortened core notation of the pinned residue-chain proof: c_i=2^i a_i, a_i positive odd, a_(a-1)>=3, P0=2^a, S=P0+h0-1, P0<=h0. Pure middle P0,...,T/2, T>=2P, tail 2^j T+e_j, XT=2^k. Distinct valuations and the exact reflection test remain valid with the wider cutoff: h0<P, P0<=h0, and 2(P-P0)>h0 from P>=(5/2)(h0+1). The module B=C+P0*N_0 (C core subset sums) is stabilized by each g_i. In particular g>=2.

The largest denomination W=2^(r-1)T+e_(r-1) has leftover total

    N-2W=h0-g_(r-1)-1 < h0.

If it is negative the largest count is at most one. Otherwise every way to reach count at least two must fill this residual with core and middle denominations (all tail weights >=T>h0). The residual cannot belong to B+B, by the collision condition of the exact reflection test.

The stabilizer automaton (proved below for general positive initial state) for g=2 starts at {2}. The first input splits it into {1,1}; every subsequent multiplier must be 1. Thus a=1 and c_0=h0+1 is odd. The residual below h0 cannot use c_0; if representable at all it is a multiple of P0=2 and belongs to B, contradiction.

For g=3 the state starts at {3}, remains there on input 3, or changes on input 1 to {1,2}, after which every input must be 1. Since the final multiplier is anomalous, all a_i=3. Here h0=2(P0-1), and any representable residual t<h0 has form 3q+P0 m with q,m>=0 and q<P0. But 3q is a core subset sum (binary expansion), so t belongs to B, contradiction.

In both cases every supported row has largest count at most one. Any convex representation with mean one freezes that coordinate, and Caratheodory on the two independent hyperplanes (fixed total and fixed largest count) needs at most k-1 other rows. This contradicts exact index k. Thus **g>=4 in every zero-block full-index case**.

## 5. Suffix stabilizers sharpen every odd multiplier

We establish the needed general form of the automaton. For any positive integer s and any sequence of odd multipliers b_0,...,b_(n-1), the module B_n=C_n+2^n*N_0 with weights 2^i b_i has generating series product(1+z^(2^i b_i))/(1-z^(2^n)), because the binary subset sums are complete residues. The polynomial

    F_(s,n)(z) = (1-z^s) product_(i<n)(1+z^(2^i b_i))/(1-z^(2^n))

has nonnegative coefficients iff s stabilizes B_n. If s stabilizes the final module it stabilizes every prefix, since a prefix module equals the final module plus nonnegative multiples of the corresponding dyadic modulus. The initial polynomial is [s]_z=1+...+z^(s-1). At each step multiply by (1+z^(2^n b))/(1+z^(2^n)), and group terms by residues modulo 2^n. Every nonempty group, after its offset, is an ordinary interval [u]_x in x=z^(2^n), by induction. Multiplication by (1+x^b)/(1+x) for odd b gives:
- for u even, [u/2]_(x^2)(1+x^b), two intervals of length u/2;
- for u odd, (1-x^(u+b))/(1-x^2)+(x^b-x^u)/(1-x^2), two nonnegative parity intervals of lengths (u+b)/2 and (u-b)/2 iff b<=u; omit zero.

Offsets can only swap the parity groups. Different old residue groups do not interact. This proves the exact state rule for all positive initial s, and the sum of lengths is preserved. Furthermore **every entry in a state after a prefix is itself a stabilizer of the scaled remaining suffix module**, since its descendants under the remaining inputs obey the same nonnegative interval rules starting from that one entry. Equivalently, apply the displayed generating polynomial to that suffix with this entry as initial s. This suffix-stability consequence is the new ingredient.

Suppose g is odd (hence >=5 by Section 4). At any step i of its accepted core automaton there is an odd entry s in the preceding state, because the total of entries is g. The input b=a_i satisfies b<=s. If b=s, the new state contains b, which is a stabilizer of the suffix. Choose m_i=2. If b<s, the new state contains d=(s-b)/2>0, a suffix stabilizer. Choose

    m_i = 2*d/gcd(d,b) <= 2d=s-b<=g-1.

In either case (m_i/2)b is a nonnegative multiple of a suffix stabilizer, and thus belongs to the suffix module. Multiplying by 2^(i+1) shows m_i c_i is a subset of strictly higher valuation core weights plus a nonnegative multiple of P0. This is precisely the hypothesis of the triangular substitution compression. We obtain **2<=m_i<=g** for every odd g as well as for even g (even case is the multiplier choice in the pinned residue-chain proof). For the final coordinate always take m_(a-1)=2 directly.

## 6. Sharp zero-block budget and conclusion

Use the unchanged compression from Section 4 of the pinned residue-chain proof: with L=sum(m_i-1)c_i,

    C_* = max{H+1, 2P0, max_i(m_i*c_i)+1, L+2E-H+1},
    2^k < 4E C_*/g.

The proof decomposes positive relations into reduced rows and elementary substitutions, preserves nonconstant high projections, realizes the middle at the compressed dyadic scale and lifts with the same number of alternatives. It requires only the shortened core structure, the above substitution property, the tail-ratio bound and the stated C_*, all of which hold here. It does not need the old cutoff 8 or the old uniform odd multiplier 2g.

Now g>=4 and m_i<=g for both parities, with last multiplier 2. The highest anomalous weight c_(a-1)>=3P0/2 yields

    L <= (g-1)S - (g-2)c_(a-1)
      <= (g-1)h0 + (2-g/2)P0 - (g-1).

Hence L+2E-H+1 <= (g-2)h0+E. Also for i<a-1, c_i<=P0/4+h0-P0<=h0; for the last, 2c_(a-1)<=2h0+P0<=3h0. Thus max m_i*c_i<=g h0. Bound the four terms in 4E C_*/g:
- H+1: <=H(H+1);
- 2P0: <=2E h0<=H^2/2;
- max product plus 1: <=4E h0+E<=H^2+H;
- residual term: <=(4-8/g)E h0+4E^2/g<=H^2.

For the last inequality write t=E/H. The normalized bound is 4t(1-t)+4t(3t-2)/g. If t<=2/3 the extra term is nonpositive; otherwise g>=4 gives at most 2t-t^2<=1. Thus 2^k<(H+1)^2 in every zero-block case.

Together with the no-zero-block bound this proves 2^k<(5/4)(H+1)^2. Since N-2^k=H-1 is integral, it is at least floor(2*2^(k/2)/sqrt(5))-1, as stated.

## Scope and next obligation

The dominant case is now no-zero-block with first increment g=2. All zero-block profiles have normalized lower constant at least 1, as do no-zero-block profiles with g>=3 (there 2^k < (5/6)(H+1)^2). A defect-two cyclic near-factorization classification, or direct obstruction to full index at g=2, would therefore raise the global constant to 1 without improving the prefix cutoff. The general upper construction and exact N_k remain open; no new solved original.
