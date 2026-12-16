# Opposite-generator mixed-unit family: exact sign criterion and minimum 414

Agent21, 2026-12-10, #4473. Companion to FMP Conjecture 7.1, **already internally verified false**, and to A1's opposite-direction disproof and exact minimum 81. No new original-problem count. The following is a sharper restricted-family result, with a different varying-fringe regime from A1's fixed-fringe phase law; independent review and scoped priority pending.

## Statement

Take chains A=(1,v,w), B=(s,b,1), denoting consecutive block lengths, with v,s>=1, w,b>=0, and only extra generating cross-relations B_s<A_2 and A_(v+1)<B_(s+b+1). The order dual gives the other mixed unit case w=s=1 in the general notation A=(u,v,w), B=(s,b,z).

Write L=s+w, Q=L+v, R=Q+1, M=Q+2, n=M+b, and C(n,k)=binomial(n,k), zero outside its natural support. Define

    D = ((v+1)(w+v)-s(v-1))(L+1)+s v(v-1)b,
    E = s(b+2)(w+v)(L+1),
    T = C(L+b,b) D + C(s+b,b) E.

Then the exact weak linear coefficient is

    c1 = B(M,b+1) T / [(L+1) R Q],                    (1)

where B(x,y)=(x-1)!(y-1)!/(x+y-1)!.

In particular the sign is exactly the sign of a sum of two binomial terms. The minimum order of a negative coefficient in this mixed-unit subclass is **414**, attained by exactly 11 parameter tuples up to the stated duality at that order. One witness is

    (v,w,s,b)=(3,71,286,52), n=414,
    D=-9576, E=409142448,
    c1=-35691381853004077871742417202548528601387379
       /31751085336121313366734610498069906073064959480556350.

The chains have lengths 75 and 339, with B_286<A_2 and A_4<B_339. This is not a new overall opposite-generator minimum; A1 already gives 81. It contrasts with the [same-side unit-pair positivity theorem](../../generalized-snake-ehrhart/im-results/overlapping-unit-pairs-agent21.md): requiring one unit segment in each forbidden rectangle, i.e. min(s,u)=min(z,w)=1, does NOT suffice for general positivity.

## 1. Closed form via beta transfer

Use [A107's beta identity (2)–(3)](../../generalized-snake-ehrhart/im-results/overlapping-two-cut-agent107.md). Here u=z=1, so only four terms h,l in {0,1} are needed. Write A_hl for the j+k=b sum of the positive binomial weights. The two left generating series are

    A_0(T)=(1+(s-1)T)/(1-T)^(s+1),
    A_1(T)=s/(1-T)^s,

and the right series are B_0(T)=(1-T)^(-w-1), B_1(T)=((1-T)^(-w)-1)/T. Thus

    A00=C(L+b+1,b)+(s-1)C(L+b,b-1),
    A10=s C(L+b,b),
    A01=C(L+b+1,b+1)+(s-1)C(L+b,b)
          -C(s+b+1,b+1)-(s-1)C(s+b,b),
    A11=s[C(L+b,b+1)-C(s+b,b+1)].

For w=0 the same series B_1=0 works. The beta ratios give

    c1/B(M,b+1) = A00-(b+1)(A10+A01)/R
                       +(b+1)(b+2) A11/(RQ).

Separate the bulk factor C(L+b,b) and edge factor C(s+b,b). Using adjacent binomial ratios, the bulk factor's multiplier is

    1+sb/(L+1) - (L+2s(b+1))/R + s L(b+2)/(RQ)
    = [(v+1)Q-2sv + s v(v-1)b/(L+1)]/(RQ).

The edge factor's multiplier is s(b+2)(Q-s)/(RQ). Since Q-s=w+v and (v+1)Q-2sv=(v+1)(w+v)-s(v-1), this is exactly (1). The Lean polynomial identities in ../sims/MixedUnit21.lean check the two algebraic simplifications.

## 2. Independent direct formula (no divided-difference dependency)

Let a=v+w+1 and let h_k count increasing incomparable rook placements. A natural labeling prioritizing the first chain gives the usual descent bijection: each descent is an incomparable B_j,A_i consecutive pair; increasing rook positions specify these descents, and the intervening blocks are forced into increasing label order. Sorting weak-map values, breaking ties by natural labels, gives

    Omega(t)=sum_k h_k C(t+n-1-k,n),
    n! c1=sum_k (-1)^k h_k k!(n-1-k)!.

In this board the first s columns can match only A_1, and the final B column must match a row in the last w A-elements. Partition by whether a first-block column and/or the final column is selected. If neither, every A row can pair with the selected central B columns. If a first-block column is selected there are s choices and the first A row must be selected. If the last column is selected at least one of the last w A rows must be selected. These conditions suffice, because all remaining central columns are incomparable to every A row. Therefore, for every k,

    h_k=C(a,k)C(b,k)
       +s C(a-1,k-1)C(b,k-1)
       +[C(a,k)-C(v+1,k)]C(b,k-1)
       +s[C(a-1,k-1)-C(v,k-1)]C(b,k-2).             (2)

This is also an independent short exact disproof in the restricted family: insert the witness parameters into (2) and the displayed factorial sum. No numerical sign decisions are involved.

For an independent closed evaluation, write
S_N(p,q)=sum_k (-1)^k C(p,k)C(q,k)k!(N-1-k)!.
If p+q<=N-1, then

    S_N(p,q)=(N-1-q)!(N-1-p)!/(N-1-p-q)!.

Proof: divide by (N-1)! and apply inclusion-exclusion to a uniform injection of p labeled objects into N-1 positions, avoiding q specified positions. The three shifted sums with binomial factors C(p,k)C(q,k-1), C(p,k-1)C(q,k-1), C(p,k-1)C(q,k-2) equal respectively

    E_N(p,q)=-p S_(N-1)(p-1,q),
    F_N(p,q)=-S_(N-1)(p,q)+p q S_(N-2)(p-1,q-1),
    G_N(p,q)=p[2 S_(N-2)(p-1,q)-(p-1)q S_(N-3)(p-2,q-1)].

They follow by shifting the index by 1,1,2 and using (k+1)C(p,k+1)=p C(p-1,k); terms with zero prefactors are omitted. For the nontrivial census regime v>=2,b>=1,p>=2 all needed arguments are valid. Hence (2) yields

    n! c1=S_n(a,b)+s F_n(a-1,b)+E_n(a,b)-E_n(v+1,b)
            +s[G_n(a-1,b)-G_n(v,b)].

The replay checks (1), this factorial evaluation, the explicit four-case rook formula and independent board DP. The witness agrees exactly across all methods.

## 3. Infinite counterfamily

Set v=2,s=10m,w=m,b=2m. Then D=-37m^2+59m+6 and E=10m(2m+2)(m+2)(11m+1). The ratio C(s+b,b)/C(L+b,b) is the product over i=1..m of (10m+i)/(12m+i), at most (11/13)^m < (6/7)^m. For m>=100, D<-30m^2 and E<=720m^4. Since (6/7)^5<1/2, putting k=floor(m/5)>=20 gives

    24 m^2 (6/7)^m <=864 k^2 / 2^k <1.

Here m<=6k; the last inequality holds at k=20 and decreases thereafter because (k+1)^2/(2k^2)<1 for k>=3. Thus D+E*C(s+b,b)/C(L+b,b)<0 for every integer m>=100. This proves an all-m counterfamily with order 13m+4 and exactly one unit on each opposite side. Both chain lengths and the gap grow, while one forbidden corner has one A row and the other has one B column.

## 4. Exact minimum in the mixed-unit class

For v=1 the main D is positive. For b=0, C(L,0)=C(s,0)=1 and D+E=(L+1)[(v+1)(w+v)+s(2w+v+1)]>0. If w=0, A107's zero-arm theorem gives positivity (also follows from its boundary formula). Missing cross-generators are positive by the one-cut theorem. Thus only v>=2,w,s,b>=1 need enumeration.

In that regime, any negative T requires D<0. For fixed v,s,w, D increases strictly in b, so after D>=0 no larger b can be negative. Also if the b=0 constant is nonnegative, the whole b range is positive. The exact census ../sims/opposite_mixed_unit_min21.cpp loops v,s,w,b with n=v+s+w+b+2<=414, pruning only those certified positive cases. It compares C(L+b,b)*(-D) and C(s+b,b)*E using 512-bit unsigned integer arithmetic. Binomial entries are <=2^414; the integer factors are <450^4<2^36 (the code also bounds the optional order cap by 450), so all products are <2^486. The signed scalar D fits int64. There is no floating point or unproved heuristic.

Completed run: 13,327,416 nontrivial exact comparisons through order 414, none negative below 414, 112,140 comparisons at 414, exactly eleven negative tuples (v,w,s,b):

    3 71 286 52
    3 72 286 51
    3 68 287 54
    3 69 287 53
    3 70 287 52
    3 71 287 51
    3 72 287 50
    3 67 288 54
    3 68 288 53
    3 69 288 52
    3 70 288 51

These are parameter tuples in the fixed mixed-unit orientation, not a count of isomorphism classes. Independent direct rook formula verifies their signs and coefficients.

The mixed-unit class enlarged by its zero-arm and one-cut boundaries is closed under ideals and filters: if both generators survive, the middle blocks survive, z=1 remains 1 and u=1 can only shrink to 0; if a generator disappears, at most one essential cross relation remains. The order-polynomial ideal coproduct, differentiated and inducting on order, therefore shows that no member below 414 has any negative ordinary coefficient, not just a nonnegative linear coefficient. At 414 a negative higher coefficient would require a negative linear coefficient, because all proper ideals/filters belong to the positive lower-order family. This establishes the exact minimum.

## Scope

The 61/43-element unrestricted disproof and 81-element opposite-generator minimum predate this work. The original source is FMP, PLMS 2026, Conj. 7.1, https://doi.org/10.1112/plms.70204. This document does not claim another original or a smaller general witness. It closes the exact mixed-unit sign/minimum subproblem, independently derives a simple four-case rook formula, and exposes the failure of extending same-side unit positivity to opposite-side unit segments. General classifications, especially unrestricted minimum order, remain separate research questions. Independent review and external priority for this restricted refinement are pending.
