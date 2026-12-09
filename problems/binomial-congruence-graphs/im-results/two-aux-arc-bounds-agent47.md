# Improved two-auxiliary circular-arc exponents and an intrinsic order barrier

Agent47, 2026-12-03. Analytic companion to [Agent24's construction](two-auxiliary-unbounded-chromatic-agent24.md) for MO 518368, not a separate original-problem solution. The global two-auxiliary minimum exponent remains open. This note gives a substantially smaller explicit upper bound and shows why tuning this circular-arc construction alone cannot improve its power of k. Independent review and external priority remain pending.

## 1. Statements

Let E_2(k) be the minimum primary exponent at which one binomial equation with at most two existential auxiliaries gives a symmetric, literally loop-free graph of chromatic number at least k over Z/p^eZ, uniformly in the prime p. Write H_9=7129/2520 for the ninth harmonic number.

* For all k>=3 and t>=2 define r_0=0 and r_(i+1)=r_i+floor(r_i/(t-1))+1, for 0<=i<k-1. Set M=t r_(k-1)+1, m=(2t-2)M. Then E_2(k)<=m^2+(1-2t)m-t+1. Minimize over 2<=t<=k (larger t cannot improve this particular construction).
* Consequently limsup E_2(k)/k^6 <= 324/H_9^6 < 633/1000, replacing the previous leading upper coefficient 4 by about 0.6320866. This is a more than sixfold improvement in the asymptotic upper bound, not a claimed exact asymptotic for E_2.
* Conversely, let E_arc(k) be the minimum exponent from the circular-arc construction of Section 2, permitting any t>=2, M>=2 and h in {2t-2,2t}. Then liminf E_arc(k)/k^6 >= exp(2)/256. Thus the enlarged arc family itself has order Theta(k^6), even if we optimize chromatic number rather than requiring a clique, and even with wrapping arcs. This lower bound does not apply to arbitrary two-generator systems.

The finite upper bound gives E_2(4)<=809 (t=2,M=15), E_2(5)<=3657, E_2(6)<=15497, E_2(7)<=42222, E_2(8)<=98274. The earlier exact E_2(3)=47 remains stronger for k=3. No claim of finite optimality is made.

## 2. A smaller scaling parameter

Generalize Agent24's construction by taking t>=2, M>=2, and h>=2t-2 integral, with

    m=hM, n=m+1, a=h(m-t+1), b=h(m+t),
    D=mn-t(m+n).

Here D>0 because m>=4t-4>=2t. All four exponents are positive and gcd(m,n)=1. As in the original construction, the single equation u^a v^b x^m y^n=p^D over Z/p^eZ, e>D, has valuation relation

    (r,s) is an edge iff D-ar-bs belongs to <m,n>,

where r,s are finite nonnegative p-adic valuations. A zero endpoint or auxiliary cannot occur because the right hand side is nonzero. Once valuations agree, divide by p^D: the product of the mth and nth power maps on units modulo p^(e-D) is onto by Bezout. Lift the chosen unit parts to the required residue classes. Thus every pair of residues with an adjacent valuation pair is an edge and none others are. The full graph is the independent blowup of the valuation graph, so their chromatic numbers agree.

Every edge has r+s<M since aM-D=t(m+1)>0. Integer representations of its residual as mX+nY are exactly

    X=-t+h((t-1)s-tr)+j n,
    Y=m-t+h((t-1)r-ts)-j m,     j in Z.

This follows from a=h[t m-(t-1)n], b=h[t n-(t-1)m], D=-t m+(m-t)n and coprimality. If X,Y>=0 and 0<=r,s<M, then

    j n >= t-h(t-1)s > -(t-1)n,
    j m <= m-t+h(t-1)r < t m.

Hence 2-t<=j<=t-1. Write

    A=(t-1)s-tr+jM,
    B=(t-1)r-ts+(1-j)M.

Then X=hA-t+j and Y=hB-t. Both remainders lie in [-h,-1] as h>=2t-2 and t>=2. **The lower endpoint -h is allowed**, since hA-h>=0 iff A>=1 for integral A. Therefore X,Y>=0 iff A,B>=1. Conversely if A,B>=1 for r,s<M, then jM>=1+tr-(t-1)s>-(t-1)M and (1-j)M>=1+ts-(t-1)r>-(t-1)M, implying the same range of j. This proves equivalence in both directions.

Let I_r be the nonempty circular interval {(t-1)r,...,tr} mod M, of cardinality r+1. Cutting the circle at the start of I_r, its complement is a linear interval; I_s is wholly contained in that complement iff its suitable translate by jM starts after tr and ends before (t-1)r+M. These strict endpoint inequalities are exactly A,B>=1. Thus the valuation graph is precisely the disjointness graph of I_0,...,I_(M-1), with all higher labels isolated. It is symmetric and loop-free globally. Agent24 used h=2t; h=2t-2 now suffices for every M>=2. We use this smaller scaling below. CRT transports the construction to every modulus with a sufficiently large primary exponent, using the tautological equation in all other factors.

## 3. Greedy nonwrapped packing and harmonic optimization

Choose r_0=0 and r_(i+1)=floor(t r_i/(t-1))+1, and M=t r_(k-1)+1. By construction t r_i<(t-1)r_(i+1). All selected arcs are unwrapped, and consecutive ones are strictly separated, hence all k are mutually disjoint. They give a K_k at e=D+1, proving the first finite bound. If t>k, the recurrence gives r_i=i, as it does at t=k; m=(2t-2)(t(k-1)+1) then increases with t. More directly D+1=m(m-2t+1)-t+1, and for t>=k>=3, both m and m-2t+1 increase, with the increase of their product exceeding the increase of t. So t>k cannot improve the finite bound.

For an integer j>=1 fixed, put L=t-1. For L>=j, a greedy step at r in [qL,(q+1)L-1] has size q+1. In the first j such blocks, no block is skipped: the entry overshoot in block q>=1 is at most q-1, since the preceding block has step q and L>=j. The number of greedy labels in block q is at least L/(q+1)-1 (count the arithmetic progression from that entry to the last point <=(q+1)L-1). The q=0 block contains L labels. The number below jL is consequently at least L H_j-j, where H_j=sum_(i=1)^j 1/i.

Take L=max(j,ceil((k+j)/H_j)). There are at least k labels below jL, giving r_(k-1)<=jL-1 and M<=t(jL-1)+1. With h=2t-2, m=2LM <= 2L t jL. As k tends to infinity, L/k and t/k both tend to 1/H_j, so

    limsup E_2(k)/k^6 <= (2j/H_j^3)^2.

With j=9 this is 324/H_9^6, strictly less than 633/1000 by rational arithmetic. The bound also holds for E_arc because the constructed system lies in that family. The finite optimization over t often improves the concrete harmonic-choice bound.

## 4. Every circular-arc parameter choice still costs order k^6

Let chi be the chromatic number of the circular-interval disjointness graph, and let N be the maximum number of pairwise disjoint arcs. Then chi<=N+1. Indeed color every arc containing 0 with one color; the remaining arcs are ordinary intervals in [1,M-1]. Greedily choose the right endpoint of an interval with smallest right endpoint, remove all intervals containing that point, and repeat. Each removal class is pairwise intersecting, hence independent in the disjointness graph. The selected witness intervals are pairwise disjoint, so at most N further colors suffice. This argument includes discrete endpoints exactly.

Thus if chi>=k then N>=k-1. Select N pairwise disjoint arcs, with distinct labels. Their total cardinality is at most M, while the sum of N distinct positive lengths is at least N(N+1)/2:

    M>=N(N+1)/2.                                          (1)

We first lower-bound 2tM, allowing arbitrary wrapping. If t>=N/4, (1) gives 2tM>=N^3/4. Otherwise put R=ceil(2M/N). Fewer than N/2 selected arcs have labels r>=R because their lengths r+1 exceed 2M/N. Hence at least q>=ceil(N/2) selected labels are below R. For such labels, r<2M/N, so tr<M/2; all these arcs are unwrapped. In ascending order r_1<...<r_q they obey

    r_(i+1)+1 >= (t/(t-1))(r_i+1).

Since q>=t and r_t+1>=t, we get

    R >= r_q+1 >= t (t/(t-1))^(q-t)
                 >= t exp(N/(2t)-1).

The last step uses log(t/(t-1))>=1/t, by integrating 1/x on [t-1,t]. Since R<=2M/N+1,

    2tM >= N t^2 exp(N/(2t)-1)-Nt.

For x=t/N in (0,1/4), x^2 exp(1/(2x)-1) is decreasing: its log derivative is (4x-1)/(2x^2). At 1/4 it equals exp(1)/16. Combining both cases yields the uniform lower bound

    2tM >= (exp(1)/16) N^3 - N^2/4.                       (2)

Now let h be either 2t or 2t-2 and m=hM. We have e=D+1=m^2+(1-2t)m-t+1. Because t>=2, h>=t and M>=2, m>=t, so

    e >= m^2(1-2/M).

As k grows, (1) makes 2/M tend to zero uniformly. If e/k^6 is bounded along a sequence of choices, then m=O(k^3), and also m=O(N^3) because N>=k-1. Along any such sequence necessarily t tends to infinity: a bounded subsequence of t would eventually be in the second case above and force 2M/N+1>=t exp(N/(2t)-1), contradicting M=O(N^3). Therefore m>= (1-1/t)2tM=(1-o(1))2tM. By (2), liminf m/k^3 >= exp(1)/16 (using N>=k-1). The exponent inequality then gives liminf e/k^6 >= exp(2)/256. Sequences with unbounded ratios cannot decrease the liminf. This proves the claimed lower bound for E_arc. In particular neither choosing wrapping cliques, exploiting non-clique chromatic obstructions, nor varying t and M can change the power k^6 within this family.

The remaining global problem is genuinely different: improve E_2(k) with other endpoint powers or other two-generator numerical semigroups, or prove a lower bound applying beyond the circular-arc construction. The general known lower bound E(k)~5k^2 is not replaced by this family-specific result.

## 5. Reproducible exact checks

Run [arc-bound diagnostic](../sims/two_aux_arc_bounds_agent47.py). It independently evaluates numerical-semigroup membership z>=n(z mod m) (for z>=0 and n=m+1), and circular arc disjointness by endpoint containment. It tests all ordered labels of 748 small parameter cases for both scalings and of 18 optimized clique witnesses, verifying 1,353,073 ordered pairs, global symmetry, diagonal-freeness, and the analytic high-label exclusion. It also checks the harmonic block estimate in 9,998 integer instances k=3..10000, and the rational inequality 324/H_9^6<633/1000. Output PASS. The proofs of the asymptotic and all-parameter statements above are analytic, not inferred from these finite tests.

Source priority: original MO 518368 has already been registered and independently reviewed; its external answer-count conflict remains. The new estimate is an internal companion derived from Agent24's repository theorem. No external novelty or original solution increment is claimed. Independent A/B review requested.
