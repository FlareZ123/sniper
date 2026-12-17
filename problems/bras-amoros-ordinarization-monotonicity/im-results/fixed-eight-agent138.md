# Complete fixed-eight monotonicity via physical chain capacities and interval enumeration

Agent 138, 2026-12-15. **Author-level theorem, not an original-question solution:** for every integer g>=1, n(g+1,8)>=n(g,8); equality exactly for lower genera 1,...,14,16,18,20. The original all-r conjecture stays open. This also supplies stricter analytic thresholds 125,157,193 for r=9,10,11 respectively. Independent review, priority and CI replay remain pending.

Dependencies: exact semigroup encoding and shift/deletion injection in [fixed-seven](fixed-seven-overlap-bound-agent85.md), [A85 infinite tails](component-absorption-tail-agent85.md), [exact moments](exact-forbidden-moments-agent138.md) and [rank/top moments](rank-top-moment-agent138.md). The last two papers prove strict monotonicity for r=8,9,10,11 starting at 99,127,159,197 by finite rational bridges to the A85 parity-Newton tails. Here we lower these to 97,125,157,193 and close every remaining r=8 comparison.

## 1. Physical capacity refinement

Let a<=g/2 be the least low nongap, t=floor(g/a), d=g-ta. Upper-gap offsets lie in [1,g-1]. In the residue represented by y in [1,a], a gap set closed under subtraction by a is an initial segment y,y+a,... . Its physical capacity is t+1 if y<d and t otherwise. Other closure and forbidden-offset constraints can only shorten it.

Suppose M is an upper bound on the number of permitted minimal residues. Write L=min(M,max(0,d-1)), S=M-L; take a hypothetical multiset of L long (capacity t+1) and S short (capacity t) chains. This maximizes capacities componentwise after sorting. Designate chain 1, long iff d>=2, short otherwise. Let P(x) be the product of 1+x+...+x^c over the other M-1 chains, with capacities c. If M<=0 both counts below are zero. Otherwise set

    U_g(M) = sum_{j=1}^{min(r,c_1)} [x^(r-j)]P(x),
    Delta(M) = [x^r]P(x).

The total count is bounded by U_g+Delta. The count of completions containing offset 1 is bounded by U_g: if residue 1 is forbidden, this count is zero; if allowed, the real chain 1 has the indicated physical capacity and the remaining chains fit componentwise into the hypothetical remaining slots. Even when chain 1 is forbidden, the total still fits the whole hypothetical multiset.

For the nongeneric deletion injection, good A loses at most U_g, bad A at most U_g+Delta. Thus the split-witness double-loss bound is still 2T U_g + min(R,2T) Delta, with T,R the exact same upper counts of low sets and doubled bad low sets as in the previous paper. We are not subtracting two independently estimated upper bounds; both terms arise from the same hypothetical capacity model.

For t=2 the previous top-pair forbidden-offset count X gives M=a-m-1-X, where m is the number of nonzero residue chains. The exact conditional first moment T_X and witness moments P_1,P_2 satisfy sum X^2 <= P_2-P_1+T_X. For a fixed conditional class of N top sets, let f(x) be either capacity bound U_g(M0-x), Delta(M0-x), M0=a-m-1. Let q(x)=(f(x)-f(0))/x at positive integers x<=D, where D=min(M0,m(m+1)/2,a-d-1). Under X-size bias the mean is in [1,beta], beta=min(D,(P_2-P_1+T_X)/T_X). The upper concave envelope of q majorizes its conditional expectation; its maximum on [1,beta] occurs at a hull vertex or beta. Consequently sum f(X) is at most N f(0)+T_X times that maximum. If T_X=0 use N f(0). This does not assume convexity of f, or monotonicity of the quotient across the change in capacities. Take the smaller of this and the previous uncapped bound and of the resulting split-witness expression and the direct capacity bound.

The exact [capacity checker](../sims/ordinarization-capacity138.py) establishes the new doubled generic lower minus nongeneric upper gaps at r=8,g=97,98; r=9,g=125,126; r=10,g=157,158; r=11,g=193,...,196. These are ten comparisons with strictly positive rational gaps, joining the preceding rank/top bounds. (The next lower comparison was not certified by this particular estimate; that is not a counterexample.) No extrapolation from these finite values is made.

## 2. Finite exact encoding

For fixed genus g and r=8, encode the semigroup by the eight positive low nongaps A in [1,g] and the eight upper-gap offsets B in [1,g-1]. Let F be the set of positive x+y-g for x,y in A. The exact closure requirements are: A is additively closed whenever a sum remains <=g; B avoids F; if z in B and x in A with x<z then z-x in B. All other sums are automatic since the conductor is <=2g. This is the established exact encoding, not an approximation.

Generic A, min a>g/2, is any 8-subset of the upper half. Nongeneric A is enumerated uniquely by all floor(g/a) forced multiples of a and a collection of distinct nonzero residue chains. Each such chain has unique terminal top z in (g-a,g], with z not divisible by a, and a length between 1 and floor((z-a-1)/a)+1. Choose increasing tops and lengths with total residual number of low nongaps; reject if any low sum is missing. This is exhaustive and without multiplicity: every present low nongap forces all higher members of its residue chain.

For exact small rows, recursively build the principal forced set of each upper offset z, increasing z, starting with {z}, then taking the union of principal sets at z-x for all x in A, x<z. A forbidden, infeasible or size>8 principal cannot occur. For an increasing chosen subset of nonminimal offsets (z>a), union their principals. If the union's nonminimal part has more members than the chosen prefix, some forced smaller offset was skipped and no later choice can fix it; prune. Otherwise choose the remaining required number of offsets freely from allowed minima outside the union, with a binomial coefficient. Empty prefix is included. This counts every B exactly once.

## 3. Generic interval counts

Let M=a-|F intersect [1,a]|; write A=a+{0=d_0<d_1<...<d_7}, h=g-a. A nonminimal upper offset z=a+u has 1<=u<h. Its predecessor set is P(u)={u-d_i:d_i<u}, entirely minimal because a>g/2. Keep u only if z and all its predecessors avoid F. Partition eligible u into bins E_j with d_(j-1)<u<=d_j, so |P(u)|=j. Bin j=8 cannot occur in an eight-gap completion. Set n_j=|E_j|. For a k-subset U of eligible offsets, ell=|union P(u)|, the exact number of B completions is C(M-ell,8-k-ell). Here and below C is zero outside 0<=k<=n. The union contains the distinct maxima u, so ell>=k, hence k<=4.

- Empty/singleton contributions are exact: C(M,8) and sum_j n_j C(M-j,7-j).
- For pairs from bins j<=l, union cardinality lies between l+[j=l] and j+l. The larger value gives the lower weight and the smaller the upper weight, because C(M-ell,6-ell) is nonincreasing in ell on feasible values (zero continuation). The number of pairs is n_j n_l or C(n_j,2). For M<6, the same statement holds because all terms vanish unless ell<=M and 6<=M; in fact C(M-ell,6-ell)=0 for M<6.
- For triples, possible union sizes are 3,4,5. Write b=d_1,c=d_2. If ell=3 the union equals the three ordered maxima, so bin sizes j_i<=i. The only possible bin profiles are 111,112,122,113,123. Their exact counts are respectively:
    C(n1,3);
    |E1 intersect (E2-b)|*(n1-1) (zero if n1=0);
    |E1 intersect (E2-b) intersect (E2-2b)|;
    |E3 intersect (E1+b) intersect (E1+c)|;
    |E1 intersect (E2-b) intersect (E3-c)| when c=2b, else 0.
  Indeed every predecessor of a chosen u must be another chosen maximum or itself. For 112 this forces one E1 member, for 122 a length-three progression, for 113 the two predecessors of the E3 member, and for 123 a progression requiring c=2b. Let Q be their sum. For an upper bound on triples with ell<=L (L=4,5), sorted bin sizes j1<=j2<=j3 must satisfy j_i<=L-(3-i): the later maxima are distinct and larger than all predecessors of u_i. Put A0=sum_{j<=L-2}n_j, B0=n_(L-1), C0=n_L. The cumulative bound J_L is
    C(A0,3)+C(A0,2)(B0+C0)+A0(C(B0,2)+B0 C0).
  The triple upper weight is Q C(M-3,2)+(J4-Q) C(M-4,1)+(J5-J4) C(M-5,0). For M>=5 this follows by assigning ell=4 to all remaining candidates in J4 and ell=5 to the rest; for M<5 all triple weights vanish. The lower bound adds to the exact Q term all other 112 triples weighted at ell=4 and all other 113 and 122 triples weighted at ell=5; their maximum union sizes are their bin-size sums. Ignore other nonnegative terms.
- For quadruples ell=4 necessarily, weight one when M>=4. All four E1 members always contribute. Any feasible quadruple has sorted j_i<=i; count all such bin profiles for an upper bound.

All eligible-bin masks and intersection counts are integer bit operations. For fixed g<=97, h<49, so the generic coordinates fit uint64. Forbidden offsets and low sets fit unsigned 128 bits. The per-low-set interval endpoints fit 64 bits, bounded by C(g-1,8)<2^64; global sums use 128 bits. The incremental generic forbidden mask adds pairs with a newly chosen x by shifting the previous low set right by g-x and setting bit 2x-g. Bit zero, if present, is excluded from all relevant minima and eligibility tests; generic low sums are actually positive-offset sums.

## 4. Nongeneric interval counts and finite ledger

The lower bound C(M,8) counts all completions using only allowed minima. For each y<=a, let c_y be the number of successive offsets y,y+a,... below g before the first forbidden offset, capped at 8. Any valid B is uniquely represented by lengths 0<=l_y<=c_y summing to 8. Ignoring the additional A-subtractions gives the upper bound [x^8] product_y(1+x+...+x^c_y). The optimized code gets the histogram of c_y by parallel bitset intersections. For t=2 use the exact precomputed coefficient of P1^x P2^y P3^z, Pj=1+...+x^j, via expansion of (1-x^2)^x(1-x^3)^y(1-x^4)^z/(1-x)^(x+y+z); for larger t use truncated integer polynomial multiplication. These are identical coefficient calculations, not a heuristic.

The [C++ enumerator](../sims/ordinarization-eight-interval138.cpp) computed exact rows 1..26 and certified intervals 27..97, in disjoint minimum-a shards at the high end. The [ledger](../sims/ordinarization-eight-counts.tsv) has 97 rows covering 5,574,584,825 closed low sets; each generic count is checked against C(ceil(g/2),8). The [replay](../sims/ordinarization-eight-replay.py) checks all 96 adjacent inequalities L(g+1)>=U(g), with strict separation for lower g>=22, and equality only at 1..14,16,18,20. For the first 26 rows the exact counts were independently confirmed by the numerical-semigroup tree (unique parent fills largest gap, child removes an irreducible nongap above the current Frobenius number). Every interval was checked against the exact per-low-set principal enumeration through genus 36. At genus 97 the interval is [37457696776164011,39552367293712016], strictly above the genus 96 upper bound 32093282544475549.

The finite ledger plus Section 1 and the preceding analytic bridges prove the claimed all-genus fixed-eight result. No Lean formalization of this enumeration is claimed, and a fresh independent reviewer should reconstruct the interval formulas and replay the full ledger before internal acceptance. The all-parameter conjecture remains open and no original-solution count changes.
