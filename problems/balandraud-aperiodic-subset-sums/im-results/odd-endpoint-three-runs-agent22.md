# Uniform analytic odd-II endpoint closure, down to k = 13

Agent 22, issue #4845, 2026-12-13. **New replacement lemma for the finite odd-II endpoint census.** This is a quantitative extension of Agent 50's [three-run argument](odd-three-run-endpoint-agent50.md) (exact blob 7908f01ff6a5954049588f57b5b7c4ea9d265ab6) and Agent 6's [universal cutoff](universal-odd-cutoff-agent6.md) (02323ff3d2c1b49d89551577a6e1774ee7cd1ae5). The new result eliminates the small-order exception analytically, including k=13, and applies whether or not 3 divides the group order. It does not claim independent acceptance of the full odd-order proof.

## 1. Statement

Let k be an odd integer at least 13, M=k^2+k+1, and G a finite abelian group of order M. Suppose W is an antisymmetric generating subset of G of size k, with aperiodic subset-sum support (including the empty sum). Put A={0} union W union (-W), N=2k+1. Assume:

* A is Vosper and |A+A|=2N+1.
* For every nontrivial proper subgroup K with A+K not full,
  |A+K|-|K|>N+1. Call this condition (K).
* No full nonorigin coset of a prime-order subgroup is contained in A.

Then |Sigma(W)| >= T(k)+1, where T(k)=k(k+1)/2. In particular the odd-II endpoint equality |Sigma(W)|=T(k) is impossible.

The assumptions are exactly the local endpoint data in sections 5–6 of A94's [small closure](odd-order-closure-agent94.md), blob efe20799f7ce727fcd97afe7b850f4c47f7d03ef, and in the analogous odd-II case of A6's [finite nonmixed closure](finite-nonmixed-closure-agent6.md), blob f73cbab40a4d2822e5d1c0ca13170dbc6079b9eb. The last assumption follows from their sign-invariant prime-bin caps: a full nonorigin prime coset and its negative are disjoint, so the half's representatives can be oriented into that coset, violating the cap. Aperiodicity of the total subset-sum support implies that of every subcollection. We use only these endpoint data, not the historical unbounded prime-class dependency DAG.

## 2. Two-point atom and three runs

Use the published Hamidoune–Serra–Zemor theorem (Theorem 21, [arXiv:math/0603478](https://arxiv.org/abs/math/0603478), Combinatorica 28 (2008), 441–467): for a generating 2-separable set A containing 0, of size at least 3, with mu=kappa_2(A)-|A|<=4 and |A|<|G|-binom(mu+4,2), a 2-atom through 0 is a two-point set or a subgroup. Here A itself witnesses 2-separability since M-(2N+1)>=2. The Vosper property gives mu>=0, while X=A gives mu<=1. Also M-N=k^2-k>10, so the size hypothesis holds. A subgroup atom would contradict (K), since a 2-atom has nonfull sum with A. Thus some d != 0 satisfies
    lambda_A(d)=|(A+d) minus A|=kappa_2(A)+2-N<=3.

Let H=<d>, h=|H|, q=M/h. Every prime l|M is either 3 or is 1 mod 3 and >=7: k^3-1=(k-1)M, and a prime divisor of both k-1 and M must be 3. If 3|M then k=1 mod 3 and v_3(M)=1, from M=3(1+3t+3t^2) for k=1+3t.

A nonorigin H-coset cannot be full in A, since any prime-order subgroup of H would then have a full nonorigin coset. A full origin H-coset is also impossible if h has a prime divisor l>=7: W would contain one sign of every nonzero opposite pair of that prime subgroup. Balandraud's prime addition theorem ([arXiv:0907.3492](https://arxiv.org/abs/0907.3492), Theorem 5) gives at least min(l,1+T((l-1)/2))=l subset sums within that subgroup, forcing a nonzero period of Sigma(W). If h=3, even allowing a full origin, the other occupied cosets have at most 2 points each and supply at least ceil((N-3)/2)>3 boundary points. Thus h=3 is impossible. All H-cosets are nonfull and lambda_A(d) counts their maximal consecutive runs, so there are at most three.

Negation reverses and permutes these runs. Invariant runs can only be in H (q odd), and on the odd circle H their centers are 0 and h/2. There is one central odd run containing 0, and at most one antipodal even run. If every run is invariant, generation implies H=G; multiplication by 2 puts A inside the centered coordinate radius 2k<M/4. Otherwise the three runs are
    C=[-r,r]d, D=p+[0,b-1]d, -D,
where a=2r+1, b>=1, k=r+b, and beta=(b-1)/2. The formal center of D is denoted x in direction coordinates (a midpoint, not division in G).

## 3. Quarter-arc rectification

Whenever a unit multiplier in cyclic generator coordinates puts A inside the open centered quarter arc, lift to symmetric integers B. Reduction is injective on B+B, hence |B+B|=2N+1<=3N-4. The classical integer Freiman 3n-4 theorem (Nathanson, Additive Number Theory: Inverse Problems and the Geometry of Sumsets, Theorem 1.13) places B in an integer AP of at most |B+B|-|B|+1=N+2 terms. Tighten this AP to its actual extremes, which are symmetric; its step generates the cyclic group because B contains 0 and generates modulo M. Scaling by this unit, and choosing signs independently, W becomes k distinct positive integers <=k+1. Their ordinary subset sums cannot wrap because T(k+1)<M. Increasingly append these positive weights: appending the i-th adds at least i distinct sums above the preceding total (the new total and that total minus each of the i-1 earlier weights). Thus there are >=1+T(k) sums. Sign flips translate the subset-sum support, preserving cardinality and period. The same conclusion holds directly whenever W is represented by distinct positive weights <=k+1 in generator coordinates.

## 4. Proper directions of index at least five

If q>=5, p generates G/H and the coset labels 0,+1,-1,+2 are distinct. Condition (K) yields 2h>N+1=2k+2, hence h>=k+2. The contributions to 2A in these four cosets have sizes at least
    J0=min(h,2 max(a,b)-1),
    J1=min(h,a+b-1) twice,
    J2=min(h,2b-1).
Here the two origin intervals C+C and D-D are nested or fill H. The strict inequality
    J0+2J1+J2 > 2(a+2b)+1
is valid for all k>=13, a+2b=2k+1, a,b>=1, a<h, h>=k+2. It is also proved for unrestricted integer parameters by capped_lengths in the accompanying Lean file. For an elementary derivation, let d1=max(0,a+b-1-h), d2=max(0,2b-1-h). We need J0>2d1+d2+4. If d1>0, 2d1<=a-5; if d2>0, 2d2<=2b-a-5. If both positive the right side is <=k-3, whereas J0>=min(k+2,(4k-1)/3)>k-3. If only d1 is positive it is <=a-1<J0 since a<h. If only d2 is positive, it is <=b+1<J0 since h>=b+2 and b>=4. If neither, J0>4 from a+2b>=27. This contradicts exact doubling.

## 5. Ternary centers

For q=3, h=M/3>4k+1 for k>=13. This sharper bound replaces the old h>=12k: all relevant intervals, and each pair's total lengths, are strictly shorter than h.

The origin sum coset has length 2max(a,b)-1. In each nonzero coset the contributions of C+D and -D-D (or their negatives) have lengths L1=a+b-1, L2=2b-1. Let U denote their common union length. Exact doubling yields
    U=a+2b-max(a,b)+1.
The inequalities U>=L1,L2 imply |a-b|<=2. Also U<L1+L2 since b+max(a,b)>3. The intervals overlap and their union unwraps on the circle. Their midpoint displacement delta, representing 3x modulo h, satisfies
    |delta| <= U-(L1+L2)/2 = 2-|a-b|/2.                 (1)
This bound follows by the length of the convex hull of two overlapping integer intervals; it also holds if one contains the other.

A useful consequence: whenever projection by an order-three subgroup produces three step-one intervals of lengths a,b,b, centers 0,+delta/3,-delta/3 and integer endpoints, their union has size v with
    3v <= a+2b+4=N+4.
For odd b the displaced center is integral of absolute value <=2/3 and hence zero, so v<=max(a,b). For even b, a odd and |a-b|<=2 force |a-b|=1; the displaced center is half-integral of absolute value <=1/2, so v<=max(a,b+1). These bounds imply the claimed inequality. Since N+4<M, the sum with the order-three kernel is not full, and its size minus 3 is <=N+1, contradicting (K).

In the q=3 case G is cyclic since H is cyclic and gcd(3,h)=1. Choose generator g with d=3g. In g coordinates D starts at p0 not divisible by 3 and has formal center X=p0+3 beta; the displacement in (1) represents X modulo h. Project onto Z/h in g coordinates. The three projected runs have step 3 and admit integer lifts centered at 0,+delta,-delta with radii 3r,3 beta,3 beta. Indeed
    3r<=k+1, 3 beta+|delta|<=k+1,
by |a-b|<=2 and (1), and these radii fit without ambiguity since h>4k+1. Let rho be the integer start delta-3 beta modulo 3. If rho=0 all projected lifts are divisible by 3; divide the lifted integers by 3 and apply the preceding union bound, contradicting (K). If rho!=0, the three residues 0,rho,-rho differ, so projection is injective on A. The original ternary coordinate on these runs is 0,p0,-p0 modulo 3, respectively. It equals c times the lifted integer modulo 3 with c=(p0 mod 3)/rho nonzero. By CRT, the element with coordinates (1 mod h,c mod 3) is a generator e, and every element of A has the form e times its lifted integer. The distinct positive sign representatives are <=k+1, so Section 3 pays directly. No inverse theorem on a nonunit multiplier is used.

## 6. Cyclic directions: sharper overlap radii

Now q=1, use generator d. The reflected-pair pattern gives five sum intervals indexed by -2,-1,0,1,2 times the center x of D. Their radii are
    2 beta, r+beta, max(2r,2 beta), r+beta, 2 beta.
Their total raw length 2max(a,b)+2a+6b-5 exceeds 2a+4b+1=|2A|, since max(a,b)+b>3. Some two intervals overlap. Their lengths are shorter than M.

If an overlapping pair has center-index difference j=1, 2, or 4, the least circular displacement of j*x is bounded, respectively, by
    max(3r+beta,r+3 beta),
    max(2r+2 beta,4 beta),
    4 beta.
After multiplying by the unit j, the maximum coordinate radius (including the central run) is therefore bounded as follows:
    j=1: max(r,3r+2 beta,r+4 beta) <= 3k-3;
    j=2: max(2r,2r+4 beta,6 beta) <= 3k-3;
    j=4: max(4r,8 beta) <= 4k-4.
For k>=13 we have 4(3k-3)<M. For k>=15 we also have 4(4k-4)<M. Thus Section 3 applies except possibly j=4 at k=13.

At k=13, b=1 cannot give j=4 overlap: the two +/-2 intervals are singletons and 4x!=0 in the odd cyclic group, as x!=0. For 2<=b<=12, both 4r and 8 beta are <=44, strictly below 183/4. The sole residual possibility is r=0, b=13, beta=6, M=183. If j=1 or j=2 occurs the preceding argument already applies. If j=4 and j=3 both occur, x is integral and there are integer representatives delta_3,delta_4 of 3x,4x modulo 183 with |delta_3|<=18 and |delta_4|<=24. The integer 4delta_3-3delta_4 is divisible by 183, but has absolute value <=144<183. Hence it vanishes. It follows that delta_3=3t, delta_4=4t for |t|<=6 and x is congruent to t=delta_4-delta_3. The run D centered at x of radius 6 then contains 0, impossible as C and D are disjoint. If j=4 occurs but j=1,2,3 do not, the central interval of length 25, the two +/-1 intervals each of length 13, and the union of the +/-2 intervals of size at least 25 are mutually disjoint. Their combined size is >=76>55=|2A|, impossible. This closes the special k=13 case without enumeration.

It remains that all overlapping pairs have index difference 3. Reflection means the two pairs (-2,1) and (-1,2) both overlap, and the origin interval is disjoint from these pair unions, which are disjoint from each other. The same union equation and midpoint estimate (1) apply, now with delta representing 3x modulo M. If 3|M, projection onto Z/(M/3) gives three step-one intervals with centers 0,+delta/3,-delta/3 and integer endpoints, lying near zero; the ternary union bound in Section 5 contradicts (K). If 3 does not divide M, multiplication by 3 is a unit. The central run has radius 3r and the displaced runs have radius at most 3 beta+|delta|, both <=k+1 by Section 5. The direct positive-weight argument of Section 3 pays. This covers all patterns and proves the theorem.

## 7. Integration and limitations

A94's final small mixed-odd closure reduces to k=13,19,25,31 with M=183,381,651,993. All are covered. Hence the 99,935,050-position five-run endpoint census in section 6 can be replaced by this uniform argument; it remains independent supporting evidence. The two odd-II three-run checks M=553 and 871 in A6's finite nonmixed closure are likewise redundant if their endpoint data are established. The separate M=65 weak-bound exception in A6 is NOT handled by this theorem. This is a local mathematical replacement, not a proof of all the antecedent structural or split gates, not an end-to-end nonauthor review, and not an unrestricted original solution. External novelty/priority and independent review remain open.

[SmallOddEndpoint22.lean](../sims/SmallOddEndpoint22.lean) checks 15 scalar lemmas in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, including unbounded capped lengths, all sharper radius inequalities, the special integral congruence, ternary scale/union, and no-wrap bounds. All print only propext, Quot.sound and (in some cases) Classical.choice. No axiomatized group theory or full formal proof is claimed.
