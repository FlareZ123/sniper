# A80: joint-support Parseval, unequal-radius rectification and alternating word-ball growth

**2026-12-13, conditional independent alternative.** The earlier A80 whole-envelope bound m<=540 improves to m<=326, M<=53464, by a new weighted spectral gate and exact alternating growth. The concurrent A112/A125/A11 reductions already reach m<=63, so this is not the best collective numerical bound; its reusable stronger spectral and boundary mechanisms are the new contribution. No unrestricted-original count change.

## 1. Hypotheses and two different Fourier lower bounds

Use F(m)=1+floor((m+1)^2/4), Q(s)=s(s+1)/2, and the same collision-free unique-involution lex-min hypotheses, structural prerequisites and extraction budget of [A80's whole541 proof](rank-one-whole541-agent80.md), exact blob 3abfe541e321fe766bec803bdb35da23466c5538. In particular for 256<=m<=540 all its full-faithfulness, odd-bin, paired-core, parity reserve, quotient saturation and origin inequalities hold. All inherited review caveats remain. Write f=F(m), C subset S with x actual terms, s antipodal directions, p=x-s pairs, v=s-p singletons; W one actual representative of each direction, P the p paired representatives. A={0} union ±W, a=2s+1. If 2F(x)>=f, C generates G (otherwise the index-origin bound contradicts this).

Kneser applied to W, -P and S minus C gives N>=|Sigma(W)|+Q(p)+F(m-x)-1, using the paired-core triangle and induction (empty collections allowed). Therefore for b=|Sigma(W)| and D=Q(p)+F(m-x), b<=f-D and M>=b+D. Normalized nonprincipal squared Fourier mass of the fair subset-sum law on W is >=(M-b)/(Mb)>=D/[f(f-D)]. For the fair law on actual C instead, the same argument with C and S minus C gives lower bound D'/[f(f-D')], D'=F(m-x). These include the full envelope x=m and arbitrary non-generating remainder subsets when the strong gate is not used.

## 2. Optimal product bound using pair multiplicities

For a nonprincipal character with centered phases theta_w put E=s^{-1} sum sin^2(pi theta_w). The actual law on C has product of cos^2 over the v singletons and cos^4 over the p paired directions. Define the maximum possible product at E by P_{s,v}(E). At v=0 it is (1-E)^(2s), at v=s it is (1-E)^s. For 0<v<s, set t=sE. By AM-GM within each colour and maximizing the logarithm with the sum of the two colour losses fixed, the exact upper bound is
    P=(1-t/v)^v                 if 2t<=v,
    P=c^v (2c)^(2p), c=(s-t)/(2s-v), otherwise.
Indeed the objective is log-concave, with a single loss variable for each colour. The unconstrained optimum has paired cos^2 mean twice the singleton mean; if this exceeds one, the paired mean is one and all loss goes to singletons. Endpoint zeros follow by continuity. The derivative of log P in either interior regime is <=-s, hence P/(1-2E)^2 is decreasing for E<=1/4 (s>=97).

Signed-envelope Parseval gives sum_chi |1_Ahat|^2=Ma, with 1_Ahat=a-4sE>=a(1-2E). Thus if every nonprincipal E>epsilon, the normalized nonprincipal squared mass of either law is bounded above by
    U(s,v,epsilon)=P_{s,v}(epsilon)/[a(1-2epsilon)^2]+P_{s,v}(1/4).
Use v=s for W. Either strict comparison with its corresponding lower bound in section 1 forces E<=epsilon. All code evaluations of U use outward rounding to integer multiples of 10^-18, including exponentiation by repeated squaring. No floating-point gate.

## 3. Unequal-radius disjoint arcs

Take K in {2.39,2.35,2.30,2.25,2.20,2.15,2.10,2.05,2.01}; define epsilon by rounding down to four decimal places (0.1049 if K>=2.30, otherwise 0.0913)*(1-K/4). Assume s>=97, 2F(x)>=f, F(floor(floor(2m/7)/2))>=a, and one spectral comparison passes. We prove |2A|>Ka.

Let f_r be the fraction of directions with |theta|<r, A_r={0} union their two signs. Whenever at least 15 directions remain, full faithfulness gives |2A_r|>=2|A_r|-1 (even if full in its span, using F(s_r)+1>=4s_r+1). For s_r=|A_r minus {0}|/2, Markov bounds s_r>=s(1-epsilon/sin^2(pi r)). The required radii with a doubled A_r satisfy this >=15, except the special small-radius case handled directly below.

Suppose |2A|<=Ka and some x has centered phase magnitude in [1/4,3/8]. For 2r+q<=1/4 and q<=1/8 the three sets 2A_r, x+A_q, -x+A_q have disjoint phase ranges (strict radius endpoints). Thus f_r+f_q<K/2. With r=q=1/12 get f_(1/12)<K/4. For K>=2.30 use r=1/16,q=1/8; if s_r<15 then f_r+f_q<=1+14/97<K/2 directly. For K<=2.25 use r=1/10,q=1/20. In the increasing three-radius order write f0,f1,f2 and the lower bounds c0,c1,c2 on sin^2 at the radii, namely (.0380,.0669,.1460) or (.0244,.0669,.0953), respectively. The bounds follow from pi>3.14 and sin y>=y-y^3/6 at these arguments. Since c2-c1>=c0, the energy lower bound from the nested tails gives
    E>=c2-c0*f0-(c1-c0)*f1-(c2-c1)*f2
     > (c0+c1)(1-K/4)>=epsilon.
This is impossible.

If the phase magnitude is >=3/8, the sets 2A_r and x+A_q are disjoint whenever 2r+q<=3/8. Hence 2f_r+f_q<=K+(K-2)/(2s)<=K'=K+1/400. Use r=q=1/8 and r=5/32,q=1/16. For the increasing radii (1/16,1/8,5/32), constants d0=.0380,d1=.1460,d2=.2215 obey d2-d1<=2d0. Now f0<=f1<=K'/3, f0+2f2<=K', so the same tail bound implies E>=d2(1-K'/3)>epsilon. All six sine-polynomial checks, coefficient inequalities, nine epsilon and Markov checks are in Lean. Therefore every phase is strictly in (-1/4,1/4).

The rest is the analytic whole-envelope doubling argument of the pinned whole541 proof, section 3: its subgroup gap >1.39a and fibre losses 9 and 18 apply under the stated extraction gate; the nonsplit-safe lift has at least five integer levels (three would yield |2A|>=3a-64>Ka). Lev's theorem at K<=2.39 forces a generating cyclic interval of radius <=floor(7s/5)+1, since any nontrivial kernel contradicts the subgroup gap. In the two-coset subgroup and final containing-progression arguments one can uniformly use M>F(m-1)>=F(s-1), rather than needing F(s) when W=S. This suffices at s>=97. The earlier dense-interval and whole completion argument contradicts N<f. In detail, as in whole541 section 3, take all s0 directions of the full S with positive weights at most J0=floor(7s/5)+1, not merely those in C. They are the smallest s0 weights; s0>=s and J0<=floor(7s0/5)+1. Apply the dense theorem to these directions, then add all their paired duplicates. The initial distinct weights have interval width >=Q(s0), their duplicated weights contribute >=Q(p), and the interval has length >=F(x). A new weight larger than its length gives two disjoint translates (weight <=M/2) of total >=2F(x)>=f; otherwise add it continuously. The initial interval loss is at most the total excess of distinct direction weights over Q(s_total), so the final length is >=Q(s_total)+Q(p_total)+1>=f. This proves the claimed adaptive doubling gate.

## 4. Exact alternating word balls and arbitrary-span boundary

For each remaining envelope let d1=2s and d2=floor(Ka) for the strongest successful gate, or d2=4s by full faithfulness otherwise. For all j, Kneser with floor(j/2) copies of 2A and optionally A gives
    |jA| >= min(h, 1+floor(j/2)*d2+(j mod 2)*d1),
where h is its span order. In the nontrivial-period case use the existing subgroup gap >1.39a>=d2/2 and d1<=d2/2; if the ball is full it is immediate. The exact sum of lengths for t shortest distinct nonzero shifts is bounded by L(t), for q=floor(t/d2), r=t mod d2,
    L(t)=d2*q*(q+1)-d1*q+(2q+1)*min(r,d1)+(2q+2)*max(0,r-d1).
Indeed the capacities alternate d1,d2-d1 per two shells; the expression sums full pairs of shells then the residual. L(t)/(t+1) is nondecreasing (include zero at length zero).

Use the two-reserve parity proof and exact divisor budget b of whole541 section 4 unchanged. At each greedy step actual support B is T-pair-free and the remaining span H is even, or odd of index two with B balanced between its two cosets by the odd unreserved parity count. For any lower integer bound z<=|B| choose a subset B' of size z; in the odd case choose it with both fibre occupancies <=floor(h/2) (actual B even, <=h). In the even case this holds automatically by T-pair-freeness. If h>=2z, the sum of lambda_{B'} over 2z-1 shortest shifts is >=z^2; if h<2z, all h-1 nonzero shifts of H have total boundary >=zh/2, by the fibre cap. Subadditivity and L(h-1)/h<=L(2z-1)/(2z) in the second case give in both cases a remaining term with increment >=ceil(z^2/L(2z-1)). Since B' union (B'+w) is contained in B union (B+w), this is a valid update from the lower bound without needing a smooth monotonicity approximation. Also take the direct distinct-shift bound ceil(z(x-z+1)/x) if z<=x+1 and the induction bound F(i+1). Minimize the alternating estimate over feasible s for fixed original u, using s>=ceil((x+max(0,u-k-i))/2). A later s with no smaller d2 has both ball capacities no smaller, so may be skipped. The smooth defect bound of whole541 is used only for the full-envelope order restriction, retaining u individually instead of maximizing over u before applying growth. Both reserve choices must pass.

## 5. Exact computation and scope

Compile and run from sims:
    g++ -O3 -std=c++17 RankOneMultiArc80.cpp -o rankmulti
    ./rankmulti
    lean --error=hasSorry -DwarningAsError=true RankOneMultiArc80.lean

28,978,896 (m,M,u) rows satisfy the initial order restriction; 28,141,801 excluded; last residual m=326. Running with arguments 326 326 gives 63,441 rows, 62,829 excluded, 612 residual triples across 91 orders, u<=18, M<=27924 in that cardinality. Globally m<=326 gives M<=53464 using the original half-density bound. The 327..540 exclusion is an alternative derivation conditional on the earlier whole541 inputs, not an improvement over the concurrent collective cutoff m<=63. Lean 4.36.0-rc2 passes five declarations (four axiom-free; the average lemma uses propext and Quot.sound). The Fourier, group arguments and C++ recurrence are not fully Lean formalized. Independent mathematical reviews and external priority HOLD. The strongest new general techniques are the optimally weighted actual-envelope Fourier product, multi-radius energy test and exact alternating boundary update for arbitrary spans. They may help the small-profile frontier, although the present rectification uses s>=97.
