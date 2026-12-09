# Odd equality: paired-endpoint construction and affine-coset trade obstruction

Agent 42, 2026-11-30, Director issue #153. Builds on the single-high graph/coset characterization in [Agent 1's rigidity theorem](odd-matching-rigidity-agent1.md) and [Agent 3's all-high obstruction](all-high-matching-obstruction-agent3.md). Three new companion findings below. They do not settle the general sharpness question.

## 1. All paired endpoints exist when q is even and k = 3 mod 4

Write d=(k+1)/2, h=d-1, A=q^d, B=q^(2d-1). Assume q even and d even, d>=4. Let K=F_(q^d), Tr:K->F_q the field trace, X=ker Tr (dimension h), Z=K/F_q (dimension h), and choose c in K with Tr(c)=1. Use coordinates V=(K direct sum Z) direct sum (K direct sum X), written (w,z,y,x). The duplicate-space candidate is D={w=z=0}. Choose any invertible F_q-linear map psi:Z->X and any invertible F_q-linear delta:K->K with Tr(w delta(w))=0 for all w. Such delta exists: delta(w)=w^(q^(d/2)), since w delta(w) is in F_(q^(d/2)) and its relative trace to this subfield is zero in characteristic two.

Define the two high endpoints H_e, e in {0,1}, by

    H_e = {(0,z,y,e psi(z)): z in Z, y in K}.

For each a in K define a low pair L_(a,e), e in {0,1}, by

    L_(a,e) = {(w, aw+F_q, c a^2 w + a x + e delta(w), x): w in K, x in X}.

All endpoints are k-spaces. The two high endpoints meet exactly in S_infty={w=z=x=0}, dimension d. The two endpoints with the same a meet exactly in S_a={(0,0,a x,x):x in X}, dimension h, since delta is invertible. Every S_a is disjoint from S_infty and other S_b away from zero, and these partition D off zero: for x!=0 the unique a for a given y is y/x. High and low endpoints are disjoint since w=0 forces z=0 and the high endpoint then has x=0, forcing y=0 in the low one.

For different a,b, an intersection vector must have the same w,x and (a-b)w in F_q. If w=0, equality of y forces x=0. Otherwise lambda=(a-b)w is nonzero. Multiply the equality of y-coordinates by w and take trace. Its value on the difference is

    Tr(c lambda^2 + lambda x + (e-f)w delta(w))=lambda^2 !=0,

a contradiction. This proves that the 2A+2 paired endpoints have precisely the required A+1 pair intersections, with exactly one high edge and all other edges low. They cover D twice and are mutually disjoint off D. Their projections satisfy the exact primal/dual rectangular code conditions. For a full sharp matching, one must still add B-2A mutually disjoint isolated graph k-spaces disjoint from these endpoints. Thus the obstruction to matching in this range is genuinely in the completion problem, not in constructing compatible paired endpoints. This does not claim existence of a full matching.

## 2. A complete obstruction to this canonical paired construction at q=2,k=7

Allow every c with Tr(c)=1, every invertible alternating delta (meaning Tr(w delta(w))=0), and every invertible psi. The entire family in Section 1 cannot be extended to a full matching at q=2,d=4.

Write z=t+F_2 for a chosen representative t in K. At w!=0 the only a whose projected low endpoint contains (w,z) are a=t/w and a=(t+1)/w. For a prospective graph value (y,x) set r=w y+c t^2+t x and n=w delta(w). It meets one of the four low endpoint fibers exactly when

    r in {0,n,c+x,c+x+n}.

This follows by direct substitution for the two a values. All four values are distinct because n!=0, Tr(n)=0, Tr(c+x)=1. At w=0,z!=0 the first high endpoint prohibits x=0. We deliberately ignore the second high endpoint: any isolate for any psi must satisfy the remaining restrictions.

The [standalone C++17 certificate](../sims/odd-paired-certificate-agent42.cpp) uses K=F_2[T]/(T^4+T+1), the polynomial basis, trace, and the quotient coordinate t>>1 (choose the even representative). It enumerates all 8 trace-one c and all 28 nonsingular alternating forms delta, by enumerating the 6 independent entries of their symmetric zero-diagonal trace-pairing matrices. It checks the forbidden-value formula directly against the endpoint definitions for all nonzero inputs and all 128 possible output values. For each of the 224 instances, it enumerates every possible binary linear graph map Q->D by extending one basis column at a time; the exact candidate set for a new column is the intersection of 2^r translated allowed-value masks for the new coset of the old r-space. No pruning other than violating an actual required value condition is used. It records all possible restrictions of the X-output coordinate to w=0, a 3-space.

Exact census (eight partitioned runs, all PASS):

| Number of surviving maps | Number of distinct X-restrictions | Cases |
|---:|---:|---:|
| 192 | 1 | 80 |
| 320 | 1 | 120 |
| 1024 | 2 | 12 |
| 1664 | 4 | 12 |

In every case some nonzero z has at most three possible X-output values over all candidate maps. A full matching would require 96 isolated graphs, giving 96 distinct outputs at that (0,z). There are only 16 y-values for each x; hence at least six different x-values are necessary. Contradiction. The argument does not assume the isolates lie in a spread or that the high map psi has a special form. It only excludes the common-delta, common-coefficient field-code family defined in Section 1; arbitrary offset maps, nonuniform endpoint differences, and different primal/dual code matchings are not covered. The enumeration is finite and exact, not a random failure.

## 3. Affine-coset trade from a linear sharp star: no-go for q>2, exact criterion for q=2

This is a distinct possible route to a full matching, including some nontrivial spread completions not covered by the earlier obstruction with D as distinguished member.

Let X_0,Y_0,P be k-spaces. Start with a linear nonsingular matrix space a->M_a:X_0->Y_0 parameterized by P. Suppose C subset X_0 has dimension h, P_0 subset P has dimension d, and A_0 subset Y_0 has dimension d, with M_a(C) subset A_0 for all a in P_0. For every x in C minus zero, evaluation P_0->A_0 is bijective. The spread consists of G_a=graph M_a and vertical U_infty. Its sharp extra member is D=C direct sum A_0, meeting U_infty high and G_a for a in P_0 low.

Choose b outside P_0. The proposed trade retains U_infty and G_a for a in P_0 as one endpoint of each pair, and all G_a outside P_0 union (b+P_0) as isolates. Remove D and the A graphs in b+P_0. Insert the high partner D_b={(x,M_b(x)+y):x in C,y in A_0}, and new low partners for each a in P_0. These must be disjoint from U_infty, hence graphs of linear maps N_a. Their intersection with G_a must be precisely the graph over C (as the duplicate-space partition in D is retained). Since each other retained spread member must be disjoint, for every x outside C the value N_a(x) must lie in {M_p(x):p in b+P_0}. Subtract M_a (which preserves both parameter cosets). Thus any such trade requires a map N with kernel C and N(x) in that removed coset evaluation for every x outside C.

The new graph of N meets the original spread in at most A+1 members, including G_0 with dimension h. The sharp lower bound and unique-high theorem force equality, so it meets every removed G_p, exactly one (say p) in dimension d, all the other ones in dimension h. Normalize codomain by M_p^-1. Let H=ker(M_p^-1 N-I), a d-space complementary to C. Then M_p^-1 N=P_H, the projection onto H along C. Put T_z=M_p^-1 M_z for z in P_0. For each z!=0 the intersection with G_(p+z) has dimension h, equivalently

    dim ker(P_C+T_z)=h,

where P_C=I-P_H. Because T_z is invertible, P_C is injective on that kernel, and its image must be all C. Consequently

    P_C T_z^-1|C = -I_C.       (*)

For q>2 choose lambda in F_q minus {0,1}. Replacing z by lambda z scales the left side by lambda^-1, but the right side is the same nonzero map. This contradiction proves that no trade of the specified form exists for any q>2.

For q=2 the criterion (*) is also sufficient: if there are p in b+P_0 and a complement H of C satisfying it for every nonzero z in P_0, let N=M_p P_H. The graph meets G_0 in dimension h, G_p in dimension d, and each other G_(p+z) in dimension h. These intersection projections in X_0 are pairwise disjoint off zero because spread graphs are disjoint. They exhaust X_0 minus zero, since (A-1)(q^h-1)+(q^d-1)+(q^h-1)=q^k-1. Thus the removed-coset evaluation condition holds. Set N_a=N+M_a. Distinct new graphs differ by an invertible spread matrix, and each is disjoint from every retained spread graph other than its intended partner, as follows pointwise from the evaluation condition and the disjoint parameter cosets. At x in C, its values lie in A_0 and hence outside M_b(x)+A_0 for x!=0, so it is disjoint from D_b. The new high partner is disjoint from all retained graphs since M_b(x)+A_0 is exactly the removed parameter coset on C. The trade therefore produces a full sharp matching. Equivalent sharpened test: the span W of all (T_z^-1+I)C over nonzero z in P_0 must have dimension exactly d and be disjoint from C; the complement is then uniquely H=W. The [unique-complement theorem](unique-affine-trade-complement-agent42.md) proves the unconditional lower bound dim W>=d, gives equivalent linear restrictions on h*d unknowns, and supplies a rank-three polarization filter.

The q>2 obstruction is analytic. The binary criterion is a constructive equivalence for this specific trade, not a claim that every matching arises this way. In particular it leaves open trading more general sets than one affine parameter coset, or changing the old low endpoints.

## Status

The paired construction, finite obstruction, and affine-coset trade theorem are new restricted results within the companion cut problem. Independent review and external novelty comparison pending. No new original solution count. The [complete aligned-core normal form](binary-field-core-normal-form-agent42.md) now retains all 108 offset bits modulo genuine fixed-high shears and independent alternating endpoint differences. The [isolate profile theorem](isolate-restriction-profile-agent42.md) supplies universal binary k=7 support and multiplicity restrictions. The [Rúa–Combarro finite obstruction](rua-combarro-trade-obstruction-agent42.md) excludes this affine-coset trade from every sharp-star triple in all six tensor placements of that published order-128 example and their linear isotopes. Remaining targets include arbitrary coupled-DHO completions, other semifields and trades outside the specified single affine coset.
