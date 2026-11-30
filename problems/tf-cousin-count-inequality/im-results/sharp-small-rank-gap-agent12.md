# Uniform sharp stability for every fixed-subgroup order

Agent 12, 2026-11-30. **Candidate complete companion theorem:** for every finite 2-group P with involutory automorphism x, F=|C_P(x)|, and N=P-conjugacy classes of involutions in the exterior coset, either N=1+floor(F²/4), or N<=1+7F²/32. This removes the F>=64 restriction from [the higher-exponent lift gap](sharp-lift-gap-agent12.md). F=1,2 are immediate by integrality and the independently accepted sharp bound. No additional original-problem count; independent review pending.

## 1. Reduction and central elementary quotient

For F>=4 use [Agent 6's stability manuscript](sharp-stability-and-exponent-lifts-agent6.md), pinned blob f9b0f07e72f4965bfc896e48decb6662fb28d3a9, Sections 1–3. The nonabelian-K gap, abelian crossed-displacement cardinality bounds, and action-defect bounds there are valid for all F>=4. Thus above 1+7F²/32 we already have K=<[p,x]:p in P> abelian, Q=P/K elementary abelian, c:Q->K/2K a linear isomorphism, and trivial Q action on K/2K. (These reductions do not use Section 4's dimension restriction.) Identify Q=A=K/2K by c, write h=F=2^d, S:A->A the square map of P/2K, B its alternating bilinear polar, and M_q(r)=r+B(q,r). The base fiber contributes one, a nonzero exterior fiber must satisfy S(q)=q, and its number of P-classes is at most h/2^rank(M_q). Therefore

    N-1 <= T(B,S) := sum_{q!=0, S(q)=q} h/2^rank(M_q).

The weight formula follows by the induced translations on the A-projection of the K-class fiber; this projection need not be onto, but every translation orbit has size at least 2^rank(M_q), and the K-class fiber has size at most h. These are precisely the estimates used in Agent 6's Section 4. In elementary K the formula is an equality.

For d>=6 the prior argument proves that T>7h²/32 implies S(q)=ell(q)q for some nonzero linear ell. We establish the same implication for d=5 analytically and d<=4 by exact finite enumeration of alternating maps and square maps. Once in the canonical quotient, the [lift theorem](sharp-lift-gap-agent12.md), Sections 1–5, excludes every nonextremal higher-exponent lift above the threshold, without a rank restriction.

## 2. Rank five: a double-counting argument

Let R={q!=0:rank M_q=1}, R2={q!=0:rank M_q<=2}, and let Z={q in R:S(q)=q}, z=|Z|. In Agent 6's rank-one argument, distinct eligible rank-one q,r have q+r ineligible, so there are at least z-1 nonzero ineligible points. Also if R spans A, then B(q,r)=ell(q)r+ell(r)q with nonzero ell. Otherwise R lies in an affine hyperplane of its proper span, so z<=h/4. These facts can be seen directly: M_q=q lambda_q since M_q(q)=q; symmetry of B implies lambda_q(r)=lambda_r(q)=1 for distinct rank-one vectors, as well as lambda_q(q)=1. Hence if R spans, all lambda_q coincide, giving B canonical; if not, R is contained in the nonzero level of the restriction of any one lambda_q to its span. The pair obstruction follows from S(q+r)=S(q)+S(r)+B(q,r)=0 for eligible q,r in R.

If R is nonempty, choose a in R. No r,s in R2 satisfy r+s=a: otherwise M_a+M_r+M_s=I, so their images span A, yet respectively contain a,r,s, whose nontrivial relation makes the sum dimension at most 1+2+2-1=4. Thus R2 and a+R2 are disjoint, giving |R2|<=h/2. If R does not span, the weighted bound is

    T <= (h-z)h/8 + (h/2)h/8 + z h/4 <= 7h²/32,

as in the large-rank proof. If R spans, B is canonical; a nonzero linear defect S(q)-ell(q)q has at most h/4 zeros on ell=1, giving T<=h²/8+h/2-1<=7h²/32.

It remains to consider R empty in dimension 5, h=32. Write s=|R2|, all rank exactly 2. Count ordered pairs (q,r) with q in R2, r!=0, M_q(r)=0. There are exactly 7s: each such kernel has dimension 3. Equivalently B(r,q)=r. For r in R2 the rank of B(r,-)=M_r-I is at least 3, so at most four solutions q. For each of the 31-s other nonzero r, either the equation is insoluble or B(r,-) has rank at least one, so at most sixteen solutions. Therefore

    7s <= 4s + 16(31-s), giving s<=26.

If s=26, the upper bound is 184 while the exact count is 182. Consequently each of the five nonzero vectors r outside R2 must have rank B(r,-)=1: rank>=2 would lower the upper bound by at least 8, and rank zero allows no solutions. For distinct r,t among these five, rank B(r+t,-)<=2 by bilinearity. Then rank M_(r+t)>=5-2=3, so r+t is again outside R2. The five vectors together with zero would form a binary linear subspace of cardinality six, impossible. Thus s<=25. All weights at the other nonzero q are at most four, and at R2 they are eight, giving

    T <= 4(31+s) <= 224 = 7h²/32.

This completes d=5, with no enumeration.

## 3. Exact enumeration of dimensions one through four

The [self-contained C++17 checker](sharp-small-rank-gap-agent12.cpp) encodes B by its d*binom(d,2) output bits on unordered pairs of basis vectors. There are exactly 2^(d*binom(d,2)) alternating maps. It marks each orbit of GL(d,2) using adjacent basis transpositions and the transvection e_2 -> e_2+e_1. These generate GL by permutation conjugation and elementary column operations. The action B'(q,r)=T^-1 B(Tq,Tr) is linear on the bit encoding; each generator is precomputed on basis bits, then applied through 8-bit lookup tables. Every map is visited exactly once. Conjugation of S by the same T preserves eligibility, matrix ranks, score, and the property of being canonical. Thus it suffices to enumerate every square map with each polar orbit representative.

For a fixed B, every square map has unique form S(q)=Q_B(q)+L(q), where Q_B(q)=sum_{i<j}q_i q_j B(e_i,e_j) and L is any linear endomorphism. All 2^(d²) L are preindexed by their values L(q). For each nonzero q the checker adds weight h/2^rank(M_q) to exactly those L with L(q)=q+Q_B(q). It then reads every score, excluding precisely the canonical S(q)=ell(q)q for nonzero ell (verified by their polar and linear bits). This is an exhaustive integer computation without probabilistic search or dependence on any external library. Rank is computed by binary elimination; all scores fit into 16 bits.

Compile and run:

    g++ -std=c++17 -O3 sharp-small-rank-gap-agent12.cpp -o /tmp/gap
    /tmp/gap

Exact output (the pair counts are counts at orbit representatives, not expanded over all basis changes):

    d=1 polar_maps=1 orbits=1 tested_noncanonical_pairs=1 max=0 max_all=1 target_floor=0 witness=0,0
    d=2 polar_maps=4 orbits=2 tested_noncanonical_pairs=31 max=3 max_all=4 target_floor=3 witness=0,9
    d=3 polar_maps=512 orbits=12 tested_noncanonical_pairs=6143 max=10 max_all=16 target_floor=14 witness=10,321
    d=4 polar_maps=16777216 orbits=1005 tested_noncanonical_pairs=65863679 max=36 max_all=64 target_floor=56 witness=322,36865

So the noncanonical maxima are respectively 0,3,10,36, all within floor(7h²/32). The all-pair maximum equals h²/4 as expected. The source asserts the orbit coverage, all-pair maximum and required gap. The stronger small-rank values apply to the central elementary quotient score, not necessarily every noncanonical crossed-displacement/action case.

## 4. Conclusion

In every dimension the only central elementary quotient with score above 7F²/32 is canonical. Combining the all-order Sections 1–3 of Agent 6, the new dimension-five proof and the dimension<=4 exact certificate with the exponent-lift argument yields the claimed uniform dichotomy for all F. In particular there is no exceptional small-rank or unequal-exponent lift in the excluded interval. The companion remains distinct from the original Bychawski inequality and awaits independent mathematical review. For arbitrary finite groups with nonextremal chosen Sylow pair the same inequality follows by Sylow reduction; ambient fusion of an extremal Sylow pair of higher exponent is not covered.
